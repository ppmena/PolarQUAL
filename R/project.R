# SPDX-License-Identifier: GPL-3.0-or-later
# Project archives contain a SQLite snapshot and are not encrypted.
validate_analysis_settings <- function(settings) {
  if(!is.list(settings) || length(settings$m)!=1L || length(settings$threshold)!=1L ||
     !is.numeric(settings$m) || !is.finite(settings$m) || settings$m<1 ||
     settings$m>100 || settings$m!=floor(settings$m) ||
     !is.numeric(settings$threshold) || !is.finite(settings$threshold) || settings$threshold<0)
    stop("Parametros de analisis invalidos")
  list(m=as.integer(settings$m),threshold=as.numeric(settings$threshold))
}

restore_analysis <- function(lags,vectors,configuration,codes,settings=NULL) {
  conf <- validate_analysis_settings(configuration)
  if(length(configuration$method)!=1L || !is.character(configuration$method) ||
     is.na(configuration$method) || !nzchar(configuration$method)) stop("Metodo de analisis invalido")
  if(!is.null(settings) && (!identical(conf$m,settings$m) || conf$threshold!=settings$threshold))
    stop("Los parametros no coinciden con el analisis guardado")
  lag_names <- c("focal","target","lag","n","missing","a","b","c","d","expected","p_cond","p_marginal","z","sparse")
  vector_names <- c("focal","target","prospective","retrospective","radius","angle","quadrant","above_threshold")
  if(!is.data.frame(lags)||!is.data.frame(vectors)||!identical(names(lags),lag_names)||
     !identical(names(vectors),vector_names)) stop("Columnas de resultados invalidas")
  expected_pairs <- expand.grid(focal=codes,target=codes,stringsAsFactors=FALSE)
  pair_key <- function(d) paste(d$focal,d$target,sep="\r")
  if(nrow(vectors)!=length(codes)^2L || anyDuplicated(pair_key(vectors)) ||
     !setequal(pair_key(vectors),pair_key(expected_pairs))) stop("Vectores incompletos o invalidos")
  expected_lags <- expand.grid(focal=codes,target=codes,lag=seq.int(-conf$m,conf$m),stringsAsFactors=FALSE)
  lag_key <- function(d) paste(d$focal,d$target,d$lag,sep="\r")
  if(nrow(lags)!=nrow(expected_lags) || anyDuplicated(lag_key(lags)) ||
     !setequal(lag_key(lags),lag_key(expected_lags))) stop("Retardos incompletos o invalidos")
  lag_num <- c("lag","n","missing","a","b","c","d","expected","p_cond","p_marginal","z")
  vector_num <- c("prospective","retrospective","radius","angle")
  valid_numeric <- function(x) is.numeric(x) && all(is.na(x)|is.finite(x))
  if(!all(vapply(lags[lag_num],valid_numeric,logical(1))) ||
     !all(vapply(vectors[vector_num],valid_numeric,logical(1)))) stop("Valores numericos invalidos")
  if(!all(is.na(lags$sparse)|lags$sparse %in% c(0,1)) ||
     !all(is.na(vectors$above_threshold)|vectors$above_threshold %in% c(0,1)) ||
     !all(is.na(vectors$quadrant)|vectors$quadrant %in% c("I","II","III","IV","Axis")))
    stop("Indicadores de resultados invalidos")
  lags$sparse <- as.logical(lags$sparse)
  vectors$above_threshold <- as.logical(vectors$above_threshold)
  fields <- c("prospective","retrospective","radius","angle","quadrant","above_threshold")
  matrices <- setNames(lapply(fields,function(field) {
    a <- matrix(NA,nrow=length(codes),ncol=length(codes),dimnames=list(codes,codes))
    a[cbind(match(vectors$focal,codes),match(vectors$target,codes))] <- vectors[[field]]
    a
  }),fields)
  rownames(lags) <- NULL; rownames(vectors) <- NULL
  list(lags=lags,vectors=vectors,matrices=matrices,
       configuration=list(m=conf$m,threshold=conf$threshold,method=configuration$method))
}

validate_agreement <- function(agreement,codes) {
  if(!is.data.frame(agreement) || !identical(names(agreement),c("code","n","agreement","kappa")) ||
     anyDuplicated(agreement$code) || !setequal(agreement$code,codes) ||
     !all(vapply(agreement[c("n","agreement","kappa")],function(x)
       is.numeric(x) && all(is.na(x)|is.finite(x)),logical(1))))
    stop("Resultados de acuerdo invalidos")
  rownames(agreement) <- NULL
  agreement
}

empty_interview_metadata <- function() data.frame(sequence=character(),field=character(),value=character(),stringsAsFactors=FALSE)
validate_interview_metadata <- function(metadata,events) {
  if(is.null(metadata)) return(empty_interview_metadata())
  if(!is.data.frame(metadata) || !identical(names(metadata),c("sequence","field","value"))) stop("Cabeceras de entrevista invalidas")
  for(n in names(metadata)) metadata[[n]] <- as.character(metadata[[n]])
  if(anyNA(metadata) || any(!nzchar(trimws(metadata$sequence))) ||
     any(!nzchar(trimws(metadata$field))) || any(grepl("[:\r\n]",metadata$field)) ||
     any(grepl("[\r\n]",metadata$value)) ||
     anyDuplicated(data.frame(sequence=metadata$sequence,field=tolower(trimws(metadata$field)))) ||
     (nrow(metadata)>0 && (is.null(events) || !all(metadata$sequence %in% events$sequence))))
    stop("Cabeceras de entrevista invalidas o sin entrevista correspondiente")
  rownames(metadata) <- NULL
  metadata
}

save_project_sqlite <- function(path, events, book, result=NULL, settings=NULL, agreement=NULL, metadata=NULL) {
  if(!is.null(book)) book <- normalize_book(book)
  codes <- if(is.null(book)) character() else book$code
  if(!is.null(events)) {
    events <- validate_events(events,codes)
    if(!is.null(book)) check_dimensions(events,book)
    if(!"text" %in% names(events)) events$text <- rep("",nrow(events))
    stopifnot(is.character(events$text),!anyNA(events$text))
  }
  metadata <- validate_interview_metadata(metadata,events)
  if((!is.null(result) || !is.null(agreement)) && (is.null(book) || is.null(events))) stop("Los resultados requieren corpus y categorias")
  stopifnot(!file.exists(path))
  if(is.null(settings) && !is.null(result)) settings <- result$configuration[c("m","threshold")]
  if(!is.null(settings)) settings <- validate_analysis_settings(settings)
  if(!is.null(result)) result <- restore_analysis(result$lags,result$vectors,result$configuration,book$code,settings)
  if(!is.null(agreement)) agreement <- validate_agreement(agreement,book$code)
  con <- DBI::dbConnect(RSQLite::SQLite(),path)
  success <- FALSE
  on.exit({DBI::dbDisconnect(con); if(!success) unlink(path)},add=TRUE)
  DBI::dbWithTransaction(con,{
    stored_book <- if(is.null(book)) data.frame(code=character(),definition=character(),dimension=character(),exclusive=logical(),exhaustive=logical()) else book
    segments <- if(is.null(events)) data.frame(sequence=character(),unit=numeric(),text=character()) else events[c("sequence","unit","text")]
    DBI::dbWriteTable(con,"codebook",stored_book)
    DBI::dbWriteTable(con,"segments",segments)
    coding <- if(!is.null(events) && length(codes)) do.call(rbind,lapply(codes,function(code)
      data.frame(sequence=events$sequence,unit=events$unit,code=code,value=as.integer(events[[code]])))) else
      data.frame(sequence=character(),unit=numeric(),code=character(),value=integer())
    DBI::dbWriteTable(con,"coding",coding)
    DBI::dbWriteTable(con,"interview_metadata",metadata)
    DBI::dbWriteTable(con,"manifest",data.frame(schema_version=4L))
    if(!is.null(settings)) DBI::dbWriteTable(con,"analysis_settings",data.frame(m=settings$m,threshold=settings$threshold))
    if(!is.null(result)) {
      DBI::dbWriteTable(con,"analysis_configuration",data.frame(m=result$configuration$m,
        threshold=result$configuration$threshold,method=result$configuration$method))
      DBI::dbWriteTable(con,"analysis_lags",result$lags)
      DBI::dbWriteTable(con,"analysis_vectors",result$vectors)
    }
    if(!is.null(agreement)) DBI::dbWriteTable(con,"agreement_results",agreement)
  })
  success <- TRUE
  invisible(path)
}
load_project_sqlite <- function(path) {
  stopifnot(file.exists(path))
  con <- DBI::dbConnect(RSQLite::SQLite(),path,flags=RSQLite::SQLITE_RO)
  on.exit(DBI::dbDisconnect(con),add=TRUE)
  DBI::dbExecute(con,"PRAGMA trusted_schema=OFF")
  types <- DBI::dbGetQuery(con,"SELECT name,type FROM sqlite_master")
  stopifnot(all(c("codebook","segments","coding","manifest") %in% types$name[types$type=="table"]))
  manifest <- DBI::dbReadTable(con,"manifest")
  stopifnot(nrow(manifest)==1,length(manifest$schema_version)==1,as.integer(manifest$schema_version) %in% c(1L,2L,3L,4L))
  book <- DBI::dbReadTable(con,"codebook")
  if(nrow(book)) book <- normalize_book(book) else book <- NULL
  codes <- if(is.null(book)) character() else book$code
  d <- DBI::dbReadTable(con,"segments")
  stopifnot(identical(names(d),c("sequence","unit","text")),is.character(d$text),!anyNA(d$text))
  coding <- DBI::dbReadTable(con,"coding")
  stopifnot(identical(names(coding),c("sequence","unit","code","value")),
    !anyNA(coding[c("sequence","unit","code")]),
    !anyDuplicated(coding[c("sequence","unit","code")]),
    all(coding$code %in% codes),nrow(coding)==nrow(d)*length(codes))
  if(nrow(d)) d <- validate_events(add_codes(d,codes),codes) else d <- NULL
  if(!is.null(d)) for(code in codes) {
    z <- coding[coding$code==code,,drop=FALSE]
    z <- z[order(z$sequence,z$unit),,drop=FALSE]
    stopifnot(identical(as.character(z$sequence),as.character(d$sequence)),
      identical(as.numeric(z$unit),as.numeric(d$unit)))
    d[[code]] <- z$value
  }
  if(!is.null(d)) {
    d <- validate_events(d,codes)
    if(!is.null(book)) check_dimensions(d,book)
  }
  tables <- types$name[types$type=="table"]
  if(as.integer(manifest$schema_version)==4L && !"interview_metadata" %in% tables) stop("Faltan las cabeceras del proyecto")
  metadata <- if("interview_metadata" %in% tables) validate_interview_metadata(DBI::dbReadTable(con,"interview_metadata"),d) else empty_interview_metadata()
  analysis_tables <- c("analysis_configuration","analysis_lags","analysis_vectors")
  if(any(analysis_tables %in% tables) && !all(analysis_tables %in% tables))
    stop("El analisis guardado esta incompleto")
  settings <- if("analysis_settings" %in% tables) validate_analysis_settings(DBI::dbReadTable(con,"analysis_settings")) else NULL
  result <- if(all(analysis_tables %in% tables)) {
    configuration <- DBI::dbReadTable(con,"analysis_configuration")
    restore_analysis(DBI::dbReadTable(con,"analysis_lags"),DBI::dbReadTable(con,"analysis_vectors"),
                     configuration,book$code,settings)
  } else NULL
  agreement <- if("agreement_results" %in% tables) validate_agreement(DBI::dbReadTable(con,"agreement_results"),book$code) else NULL
  list(events=d,book=book,result=result,settings=settings,agreement=agreement,metadata=metadata)
}

save_project <- function(path, events, book, result=NULL, settings=NULL, agreement=NULL, metadata=NULL) {
  stopifnot(length(path)==1,!file.exists(path))
  # zip::zipr changes its working directory to root, so its output must be absolute.
  path <- file.path(normalizePath(dirname(path),mustWork=TRUE),basename(path))
  dir <- tempfile("polarqual-project-")
  dir.create(dir)
  on.exit(unlink(dir,recursive=TRUE),add=TRUE)
  save_project_sqlite(file.path(dir,"project.sqlite"),events,book,result,settings,agreement,metadata)
  success <- FALSE
  on.exit(if(!success && file.exists(path)) unlink(path),add=TRUE)
  zip::zipr(zipfile=path,files="project.sqlite",root=dir)
  success <- TRUE
  invisible(path)
}

load_project <- function(path) {
  stopifnot(length(path)==1,file.exists(path))
  con <- file(path,"rb")
  signature <- tryCatch(readBin(con,"raw",n=16),finally=close(con))
  sqlite_signature <- c(charToRaw("SQLite format 3"),as.raw(0))
  if(identical(signature,sqlite_signature)) return(load_project_sqlite(path))
  if(length(signature)<4L || !identical(signature[1:4],as.raw(c(0x50,0x4b,0x03,0x04))))
    stop("El archivo no es un proyecto PQ o SQLite compatible")
  entries <- utils::unzip(path,list=TRUE)
  if(nrow(entries)!=1L || entries$Name[1]!="project.sqlite" ||
     is.na(entries$Length[1]) || entries$Length[1]>100*1024^2)
    stop("El archivo PQ debe contener una unica base project.sqlite de hasta 100 MB")
  dir <- tempfile("polarqual-load-")
  dir.create(dir)
  on.exit(unlink(dir,recursive=TRUE),add=TRUE)
  utils::unzip(path,files="project.sqlite",exdir=dir)
  load_project_sqlite(file.path(dir,"project.sqlite"))
}
