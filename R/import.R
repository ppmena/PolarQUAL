# SPDX-License-Identifier: GPL-3.0-or-later
parse_interview_header <- function(lines, sequence) {
  empty <- data.frame(sequence=character(),field=character(),value=character(),stringsAsFactors=FALSE)
  if(length(lines)) lines[1] <- sub("^\ufeff", "", lines[1])
  if(!length(lines) || trimws(lines[1]) != "---") return(list(lines=lines,metadata=empty))
  end <- which(trimws(lines[-1]) == "---")
  if(!length(end)) stop("Cabecera de entrevista sin cierre ---")
  end <- end[1]+1L
  fields <- if(end>2L) lines[2:(end-1L)] else character()
  fields <- fields[nzchar(trimws(fields))]
  if(any(!grepl("^[^:]+:",fields))) stop("Cada campo de la cabecera debe tener el formato Campo: valor")
  name <- trimws(sub(":.*$","",fields))
  value <- trimws(sub("^[^:]+:","",fields))
  if(any(!nzchar(name)) || anyDuplicated(tolower(name))) stop("Nombres de campos de cabecera vacíos o duplicados")
  metadata <- data.frame(sequence=rep(sequence,length(name)),field=name,value=value,stringsAsFactors=FALSE)
  body <- if(end<length(lines)) lines[(end+1L):length(lines)] else character()
  while(length(body) && !nzchar(trimws(body[1]))) body <- body[-1]
  list(lines=body,metadata=metadata)
}
read_interview <- function(path,filename=basename(path),sequence=tools::file_path_sans_ext(basename(filename))) {
  ext <- tolower(tools::file_ext(filename))
  if(ext %in% c("txt","md")) {
    lines <- readLines(path,encoding="UTF-8",warn=FALSE)
  } else if(ext=="docx") {
    doc <- officer::docx_summary(officer::read_docx(path),preserve=TRUE)
    if(any(doc$content_type!="paragraph"))
      stop("DOCX con tablas u otros elementos: convierta a texto y revise el orden antes de importar.")
    lines <- as.character(doc$text)
    lines[is.na(lines)] <- ""
    # Preserve paragraph-level units, including internal line breaks.
    return(segment_units(lines,sequence))
  } else stop("Formato de entrevista no admitido")
  parsed <- parse_interview_header(lines,sequence)
  d <- segment_units(parsed$lines,sequence)
  attr(d,"interview_metadata") <- parsed$metadata
  d
}
read_event_matrix <- function(path,filename=basename(path),book,sheet=1) {
  ext <- tolower(tools::file_ext(filename))
  d <- if(ext=="csv") {
    read.csv(path,colClasses="character",check.names=FALSE,na.strings=NULL,
             fileEncoding="UTF-8",strip.white=FALSE)
  } else if(ext=="xlsx") {
    as.data.frame(readxl::read_excel(path,sheet=sheet,col_types="text",.name_repair="minimal"),
                  stringsAsFactors=FALSE)
  } else stop("Formato de matriz no admitido")
  stopifnot(!anyDuplicated(names(d)),all(c("sequence","unit",book$code) %in% names(d)))
  if(!"text" %in% names(d)) d$text <- rep("",nrow(d))
  d$text[is.na(d$text)] <- ""
  u <- trimws(d$unit)
  if(anyNA(u)||any(!grepl("^[0-9]+$",u))) stop("unit debe contener enteros positivos")
  d$unit <- as.numeric(u)
  for(code in book$code) {
    v <- trimws(d[[code]])
    v[!is.na(v)&v %in% c("","NA")] <- NA_character_
    if(any(!is.na(v)&!v %in% c("0","1"))) stop(paste("Codigo no binario:",code))
    d[[code]] <- as.integer(v)
  }
  d <- validate_events(d[c("sequence","unit","text",book$code)],book$code)
  check_dimensions(d,book)
  d
}
