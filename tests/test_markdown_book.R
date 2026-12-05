source("R/engine.R")
source("R/corpus.R")
source("R/dimensions.R")
source("R/import.R")
source("R/project.R")
eq <- function(a,b) stopifnot(isTRUE(all.equal(a,b,check.attributes=FALSE)))
table <- paste(c("# Ejemplo", "| Código | Definición | Dimensión | Exclusividad | Exhaustividad |",
  "| --- | --- | --- | --- | --- |", "| X | Ansiedad | Emoción | sí | 1 |",
  "| Y | Calma | Emoción | no | 0 |"),collapse="\n")
stopifnot(inherits(try(parse_markdown_book(table),silent=TRUE),"try-error"))
table <- sub("\\| no \\| 0 \\|","| sí | 1 |",table)
b <- parse_markdown_book(table)
stopifnot(nrow(b)==2L,all(b$exclusive),all(b$exhaustive),all(b$dimension=="Emoción"))
simple <- parse_markdown_book("# Lista\n- `AAA` | Primera\n- BBB | Segunda")
stopifnot(identical(simple$code,c("AAA","BBB")),!any(simple$exclusive))
stopifnot(inherits(try(parse_markdown_book("# Sin categorias"),silent=TRUE),"try-error"))
stopifnot(inherits(try(parse_markdown_book("A | Uno\nA | Dos"),silent=TRUE),"try-error"))
stopifnot(inherits(try(parse_markdown_book("| Código | Definición | Dimensión |\n| --- | --- | --- |\n| X | Uno | D |"),silent=TRUE),"try-error"))

# Exercise actual Shiny observers, including preservation of already coded data.
app <- source("app.R")$value
shiny::testServer(app$serverFuncSource(), {
  session$setInputs(book="ANS | Ansiedad\nAPO | Apoyo\nCAL | Calma",
    seq="S1",raw="Primera unidad\nSegunda unidad",add=1)
  stopifnot(!is.null(rv$d),nrow(rv$d)==2L,is.null(rv$book),!"ANS" %in% names(rv$d))
  f <- tempfile(fileext=".md")
  writeLines("- X | Primera\n- Y | Segunda",f,useBytes=TRUE)
  session$setInputs(book_md=data.frame(name="libro.md",size=file.info(f)$size,
    type="text/markdown",datapath=f))
  stopifnot(identical(rv$book$code,c("X","Y")),all(is.na(rv$d$X)),!"ANS" %in% names(rv$d))
  session$setInputs(sequence="S1",unit="1",present="X",mark=1)
  stopifnot(rv$d$X[1]==1,rv$d$Y[1]==0)
  project <- tempfile(fileext=".pq")
  save_project(project,rv$d,rv$book)
  eq(load_project(project)$book,rv$book)
  eq(load_project(project)$events,rv$d)
  f2 <- tempfile(fileext=".md"); writeLines("- Z | Otra",f2,useBytes=TRUE)
  session$setInputs(book_md=data.frame(name="otra.md",size=file.info(f2)$size,
    type="text/markdown",datapath=f2))
  stopifnot(identical(rv$book$code,c("X","Y")),rv$d$X[1]==1,rv$d$Y[1]==0)
  unlink(c(f,f2,project))
})
interview <- tempfile(fileext=".txt")
writeLines(enc2utf8("Día de tensión y compañía"),interview,useBytes=TRUE)
stopifnot(identical(read_interview(interview,filename="ejemplo.txt")$text,
                    "Día de tensión y compañía"))
unlink(interview)
cat("Markdown codebooks and preservation of coded data passed\n")
