# SPDX-License-Identifier: GPL-3.0-or-later
# Every dimension has consistent rules; empty dimension = independent code.
normalize_book <- function(b) {
  stopifnot(is.data.frame(b),nrow(b)>0,all(c("code","definition") %in% names(b)))
  for(n in c("dimension","exclusive","exhaustive")) {
    if(!n %in% names(b)) b[[n]] <- if(n=="dimension") "" else FALSE
  }
  b <- b[c("code","definition","dimension","exclusive","exhaustive")]
  for(n in c("code","definition","dimension")) b[[n]] <- trimws(as.character(b[[n]]))
  stopifnot(!anyNA(b),!anyDuplicated(b$code),all(grepl("^[A-Za-z][A-Za-z0-9_]*$",b$code)),
            !any(b$code %in% c("sequence","unit","text")),
            all(nzchar(b$definition)),
            !any(grepl("[|\r\n]",b$definition)),!any(grepl("[|\r\n]",b$dimension)))
  for(n in c("exclusive","exhaustive")) {
    x <- tolower(as.character(b[[n]]))
    stopifnot(all(x %in% c("0","1","false","true")))
    b[[n]] <- x %in% c("1","true")
  }
  if(any(!nzchar(b$dimension)&(b$exclusive|b$exhaustive)))
    stop("Las reglas requieren una dimensión identificada")
  for(g in unique(b$dimension[nzchar(b$dimension)])) {
    z <- b[b$dimension==g,]
    if(length(unique(z$exclusive))!=1||length(unique(z$exhaustive))!=1)
      stop(paste("Reglas inconsistentes en dimensión",g))
  }
  b
}
parse_book <- function(text) {
  lines <- strsplit(text,"\n",fixed=TRUE)[[1]]
  lines <- lines[nzchar(trimws(lines))]
  parts <- lapply(strsplit(lines,"|",fixed=TRUE),trimws)
  if(!length(parts)||any(!lengths(parts) %in% c(2,5)))
    stop("Formato: CODIGO | definición [| dimensión | 0/1 exclusividad | 0/1 exhaustividad]")
  b <- do.call(rbind,lapply(parts,function(p) {
    if(length(p)==2) p <- c(p,"","0","0")
    data.frame(code=p[1],definition=p[2],dimension=p[3],exclusive=p[4],exhaustive=p[5])
  }))
  normalize_book(b)
}
format_book <- function(b) {
  b <- normalize_book(b)
  paste(vapply(seq_len(nrow(b)),function(i) {
    x <- b[i,]
    if(!nzchar(x$dimension)) paste(x$code,x$definition,sep=" | ") else
      paste(x$code,x$definition,x$dimension,as.integer(x$exclusive),as.integer(x$exhaustive),sep=" | ")
  },""),collapse="\n")
}
check_dimensions <- function(d,book) {
  book <- normalize_book(book)
  stopifnot(all(book$code %in% names(d)))
  for(g in unique(book$dimension[nzchar(book$dimension)])) {
    b <- book[book$dimension==g,]
    v <- as.matrix(d[,b$code,drop=FALSE])
    count <- rowSums(v==1,na.rm=TRUE)
    reviewed <- rowSums(is.na(v))==0
    bad <- (b$exclusive[1]&count>1)|(b$exhaustive[1]&reviewed&count==0)
    if(any(bad)) {
      i <- which(bad)[1]
      stop(sprintf("Dimensión %s: regla incumplida en %s / unidad %s",g,d$sequence[i],d$unit[i]))
    }
  }
  invisible(TRUE)
}
