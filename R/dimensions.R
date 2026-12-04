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

# Import a Markdown codebook, not coded interview units.
parse_markdown_book <- function(text) {
  stopifnot(is.character(text),length(text)==1L,!is.na(text))
  lines <- trimws(strsplit(text,"\n",fixed=TRUE)[[1]])
  lines <- sub("\r$","",lines)
  split_row <- function(line) {
    line <- trimws(line)
    line <- sub("^\\|", "", line)
    line <- sub("\\|$", "", line)
    trimws(strsplit(line,"|",fixed=TRUE)[[1]])
  }
  separator <- function(line) {
    fields <- split_row(line)
    length(fields)>=2L && all(grepl("^:?-{3,}:?$",fields))
  }
  sep <- which(vapply(lines,separator,logical(1)))
  if(length(sep)>1L) stop("El Markdown debe contener una unica tabla de codigos")
  normalize_heading <- function(x) {
    x <- iconv(x,from="UTF-8",to="ASCII//TRANSLIT",sub="")
    gsub("[^a-z]","",tolower(x))
  }
  flag <- function(x) {
    raw <- tolower(trimws(x))
    if(raw %in% c("0","1")) return(raw)
    x <- normalize_heading(x)
    ifelse(x %in% c("si","yes","true"),"1",
      ifelse(x %in% c("no","false"),"0",x))
  }
  if(length(sep)==1L) {
    if(sep[1]<=1L) stop("La tabla necesita encabezados")
    headers <- normalize_heading(split_row(lines[sep[1]-1L]))
    standard <- list(code=c("codigo","code"),definition=c("definicion","descripcion","definition"),
                     dimension=c("dimension"),exclusive=c("exclusividad","exclusive"),
                     exhaustive=c("exhaustividad","exhaustive"))
    indexes <- vapply(standard,function(names) {
      hits <- which(headers %in% names)
      if(length(hits)>1L) stop("Encabezados duplicados en la tabla")
      if(length(hits)) hits else NA_integer_
    },integer(1))
    if(anyNA(indexes[c("code","definition")])) stop("La tabla requiere columnas Codigo y Definicion")
    if(any(!is.na(indexes[c("dimension","exclusive","exhaustive")])) &&
       anyNA(indexes[c("dimension","exclusive","exhaustive")]))
      stop("Incluya las tres columnas Dimension, Exclusividad y Exhaustividad")
    after <- if(sep[1]<length(lines)) seq.int(sep[1]+1L,length(lines)) else integer()
    take <- character()
    for(i in after) {
      if(!nzchar(lines[i])||!grepl("|",lines[i],fixed=TRUE)) break
      take <- c(take,lines[i])
    }
    if(!length(take)) stop("La tabla no contiene categorias")
    parts <- lapply(take,split_row)
    if(any(lengths(parts)!=length(headers))) stop("Una fila tiene un numero de columnas incorrecto")
    records <- lapply(parts,function(p) {
      code <- gsub("^`|`$","",p[indexes["code"]])
      if(is.na(indexes["dimension"])) c(code,p[indexes["definition"]],"","0","0") else
        c(code,p[indexes["definition"]],p[indexes["dimension"]],
          flag(p[indexes["exclusive"]]),flag(p[indexes["exhaustive"]]))
    })
  } else {
    candidates <- lines[nzchar(lines) & !grepl("^#",lines) & grepl("|",lines,fixed=TRUE)]
    candidates <- sub("^[-*+]\\s+","",candidates,perl=TRUE)
    if(!length(candidates)) stop("No se encontraron categorias en el Markdown")
    records <- lapply(candidates,function(line) {
      p <- split_row(line)
      if(!length(p) %in% c(2L,5L)) stop("Cada categoria debe tener 2 o 5 campos")
      p[1] <- gsub("^`|`$","",p[1])
      if(length(p)==2L) c(p,"","0","0") else c(p[1:3],flag(p[4]),flag(p[5]))
    })
  }
  values <- do.call(rbind,records)
  colnames(values) <- c("code","definition","dimension","exclusive","exhaustive")
  normalize_book(as.data.frame(values,stringsAsFactors=FALSE))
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
