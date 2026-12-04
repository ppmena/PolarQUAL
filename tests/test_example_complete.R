if(.Platform$OS.type=="windows" && identical(Sys.getlocale("LC_CTYPE"),"C"))
  suppressWarnings(try(Sys.setlocale("LC_CTYPE",".UTF-8"),silent=TRUE))
source("R/engine.R")
source("R/corpus.R")
source("R/dimensions.R")
source("R/import.R")
source("R/project.R")
base <- "examples/caso_completo"
book <- parse_markdown_book(paste(readLines(file.path(base,"codificacion.md"),
                                           encoding="UTF-8",warn=FALSE),collapse="\n"))
events <- read_event_matrix(file.path(base,"matriz_codificada.csv"),book=book)
paths <- sort(list.files(file.path(base,"entrevistas"),pattern="\\.txt$",full.names=TRUE))
originals <- do.call(rbind,lapply(paths,read_interview))
loaded <- load_project(file.path(base,"proyecto_ejemplo.pq"))
stopifnot(length(paths)==6L,nrow(events)==84L,nrow(book)==8L,
          identical(originals$sequence,events$sequence),
          identical(as.numeric(originals$unit),as.numeric(events$unit)),
          identical(originals$text,events$text),!anyNA(events[book$code]),
          isTRUE(all.equal(loaded$events,events,check.attributes=FALSE)),
          isTRUE(all.equal(loaded$book,book,check.attributes=FALSE)),
          !is.null(loaded$result),loaded$settings$m==5,loaded$settings$threshold==1.96)
recomputed <- analyze_polar(events,book$code,m=5,threshold=1.96)
exported_lags <- read.csv(file.path(base,"resultados","retardos.csv"),check.names=FALSE)
exported_vectors <- read.csv(file.path(base,"resultados","vectores.csv"),check.names=FALSE)
stopifnot(isTRUE(all.equal(loaded$result$lags,recomputed$lags,tolerance=1e-10,check.attributes=FALSE)),
          isTRUE(all.equal(loaded$result$vectors,recomputed$vectors,tolerance=1e-10,check.attributes=FALSE)),
          isTRUE(all.equal(exported_lags,loaded$result$lags,tolerance=1e-10,check.attributes=FALSE)),
          isTRUE(all.equal(exported_vectors,loaded$result$vectors,tolerance=1e-10,check.attributes=FALSE)))
cat("Complete example: source texts, codebook, matrix and saved results verified\n")
