# SPDX-License-Identifier: GPL-3.0-or-later
segment_lines <- function(text,sequence) {
  stopifnot(length(sequence)==1,nzchar(sequence),!is.na(sequence))
  lines <- strsplit(paste(text,collapse="\n"),"\n",fixed=TRUE)[[1]]
  segment_units(lines,sequence)
}
parse_codebook <- function(text) {
  lines <- strsplit(text,"\n",fixed=TRUE)[[1]]
  lines <- lines[nzchar(trimws(lines))]
  parts <- strsplit(lines,"|",fixed=TRUE)
  stopifnot(length(parts)>0,all(lengths(parts)>=2))
  out <- data.frame(code=vapply(parts,function(p) trimws(p[1]),""),
                    definition=vapply(parts,function(p) trimws(paste(p[-1],collapse="|")),""))
  stopifnot(all(grepl("^[A-Za-z][A-Za-z0-9_]*$",out$code)),!anyDuplicated(out$code),
            !any(out$code %in% c("sequence","unit","text")),all(nzchar(out$definition)))
  out
}
add_codes <- function(d,codes) {
  for(code in codes) if(!code %in% names(d)) d[[code]] <- rep(NA_integer_,nrow(d))
  d
}
cohen_binary <- function(x,y) {
  stopifnot(length(x)==length(y))
  ok <- complete.cases(x,y); x <- x[ok]; y <- y[ok]
  if(!length(x)) return(data.frame(n=0,agreement=NA,kappa=NA))
  stopifnot(all(x %in% 0:1),all(y %in% 0:1))
  po <- mean(x==y); px <- mean(x); py <- mean(y)
  pe <- px*py+(1-px)*(1-py)
  data.frame(n=length(x),agreement=po,kappa=if(pe<1) (po-pe)/(1-pe) else NA_real_)
}

segment_units <- function(lines,sequence) {
  stopifnot(length(sequence)==1,!is.na(sequence),nzchar(sequence),is.character(lines),!anyNA(lines))
  keep <- nzchar(trimws(lines))
  if(!any(keep)) stop("La entrevista no contiene unidades de texto")
  data.frame(sequence=rep(sequence,sum(keep)),unit=which(keep),text=lines[keep],stringsAsFactors=FALSE)
}
