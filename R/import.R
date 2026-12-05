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
  # One blank line separates the header from the body; additional blank lines
  # are unit-number gaps and must survive an export/import round trip.
  if(length(body) && !nzchar(trimws(body[1]))) body <- body[-1]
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

# A TXT line is exactly one unit. Preserve numbered gaps and reject text that
# cannot be represented without changing segmentation on re-import.
write_interview_text <- function(path,events,metadata,sequence) {
  if(is.null(events) || length(sequence)!=1L || is.na(sequence) || !nzchar(sequence))
    stop("Seleccione una entrevista para descargar.")
  rows <- events[events$sequence==sequence,,drop=FALSE]
  if(!nrow(rows)) stop("Seleccione una entrevista para descargar.")
  rows <- rows[order(rows$unit),,drop=FALSE]
  if(any(!nzchar(trimws(rows$text))) || any(grepl("[\r\n]",rows$text)))
    stop("El TXT requiere unidades no vacías sin saltos de línea. Corrija las unidades antes de exportar.")
  if(any(!is.finite(rows$unit)) || any(rows$unit<1) || any(rows$unit!=floor(rows$unit)) ||
     anyDuplicated(rows$unit) || max(rows$unit)>1000000)
    stop("La numeración de unidades no se puede exportar a TXT.")
  body <- rep("",max(rows$unit)); body[rows$unit] <- rows$text
  fields <- validate_interview_metadata(metadata,events)
  fields <- fields[fields$sequence==sequence,,drop=FALSE]
  header <- if(nrow(fields)) c("---",paste0(fields$field,": ",fields$value),"---","") else character()
  # Avoid confusing an interview starting with --- with an unclosed header.
  if(!length(header) && trimws(body[1])=="---") header <- c("---","---","")
  writeLines(enc2utf8(c(header,body)),path,useBytes=TRUE)
}

# A human-readable report; CSV remains the supported matrix interchange format.
write_coding_markdown <- function(path,events) {
  escape <- function(x) {
    x <- ifelse(is.na(x),"NA",as.character(x))
    x <- gsub("&","&amp;",x,fixed=TRUE)
    x <- gsub("<","&lt;",x,fixed=TRUE)
    x <- gsub(">","&gt;",x,fixed=TRUE)
    x <- gsub("\\","\\\\",x,fixed=TRUE)
    x <- gsub("|","\\|",x,fixed=TRUE)
    gsub("\r\n|\r|\n","<br>",x)
  }
  row <- function(x) paste0("| ",paste(escape(x),collapse=" | ")," |")
  lines <- c("# Codificación", "",row(names(events)),
             row(rep("---",ncol(events))),
             vapply(seq_len(nrow(events)),function(i) row(unlist(events[i,,drop=FALSE],use.names=FALSE)),""))
  writeLines(enc2utf8(lines),path,useBytes=TRUE)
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
