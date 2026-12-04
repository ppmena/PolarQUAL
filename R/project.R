# SPDX-License-Identifier: GPL-3.0-or-later
# Project archives contain a SQLite snapshot and are not encrypted.
save_project_sqlite <- function(path, events, book) {
  book <- normalize_book(book)
  events <- validate_events(events,book$code)
  check_dimensions(events,book)
  if(!"text" %in% names(events)) events$text <- rep("",nrow(events))
  stopifnot(is.character(events$text),!anyNA(events$text),!file.exists(path))
  con <- DBI::dbConnect(RSQLite::SQLite(),path)
  success <- FALSE
  on.exit({DBI::dbDisconnect(con); if(!success) unlink(path)},add=TRUE)
  DBI::dbWithTransaction(con,{
    DBI::dbWriteTable(con,"codebook",book)
    DBI::dbWriteTable(con,"segments",events[c("sequence","unit","text")])
    coding <- do.call(rbind,lapply(book$code,function(code)
      data.frame(sequence=events$sequence,unit=events$unit,code=code,value=as.integer(events[[code]]))))
    DBI::dbWriteTable(con,"coding",coding)
    DBI::dbWriteTable(con,"manifest",data.frame(schema_version=2L))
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
  stopifnot(nrow(manifest)==1,length(manifest$schema_version)==1,as.integer(manifest$schema_version) %in% c(1L,2L))
  book <- DBI::dbReadTable(con,"codebook")
  book <- normalize_book(book)
  d <- DBI::dbReadTable(con,"segments")
  stopifnot(identical(names(d),c("sequence","unit","text")),is.character(d$text),!anyNA(d$text))
  coding <- DBI::dbReadTable(con,"coding")
  stopifnot(identical(names(coding),c("sequence","unit","code","value")),
    !anyNA(coding[c("sequence","unit","code")]),
    !anyDuplicated(coding[c("sequence","unit","code")]),
    all(coding$code %in% book$code),nrow(coding)==nrow(d)*nrow(book))
  d <- validate_events(add_codes(d,book$code),book$code)
  for(code in book$code) {
    z <- coding[coding$code==code,,drop=FALSE]
    z <- z[order(z$sequence,z$unit),,drop=FALSE]
    stopifnot(identical(as.character(z$sequence),as.character(d$sequence)),
      identical(as.numeric(z$unit),as.numeric(d$unit)))
    d[[code]] <- z$value
  }
  d <- validate_events(d,book$code)
  check_dimensions(d,book)
  list(events=d,book=book)
}

save_project <- function(path, events, book) {
  stopifnot(length(path)==1,!file.exists(path))
  dir <- tempfile("polarqual-project-")
  dir.create(dir)
  on.exit(unlink(dir,recursive=TRUE),add=TRUE)
  save_project_sqlite(file.path(dir,"project.sqlite"),events,book)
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
