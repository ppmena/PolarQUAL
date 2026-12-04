# SPDX-License-Identifier: GPL-3.0-or-later
# Local SQLite snapshots; not encrypted.
save_project <- function(path, events, book) {
  stopifnot(identical(names(book),c("code","definition")))
  book <- parse_codebook(paste(book$code,book$definition,sep=" | ",collapse="\n"))
  events <- validate_events(events,book$code)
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
    DBI::dbWriteTable(con,"manifest",data.frame(schema_version=1L))
  })
  success <- TRUE
  invisible(path)
}
load_project <- function(path) {
  stopifnot(file.exists(path))
  con <- DBI::dbConnect(RSQLite::SQLite(),path,flags=RSQLite::SQLITE_RO)
  on.exit(DBI::dbDisconnect(con),add=TRUE)
  DBI::dbExecute(con,"PRAGMA trusted_schema=OFF")
  types <- DBI::dbGetQuery(con,"SELECT name,type FROM sqlite_master")
  stopifnot(all(c("codebook","segments","coding","manifest") %in% types$name[types$type=="table"]))
  manifest <- DBI::dbReadTable(con,"manifest")
  stopifnot(nrow(manifest)==1,identical(as.integer(manifest$schema_version),1L))
  book <- DBI::dbReadTable(con,"codebook")
  stopifnot(identical(names(book),c("code","definition")))
  book <- parse_codebook(paste(book$code,book$definition,sep=" | ",collapse="\n"))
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
  list(events=validate_events(d,book$code),book=book)
}
