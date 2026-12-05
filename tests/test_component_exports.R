# SPDX-License-Identifier: GPL-3.0-or-later
# Separate exports preserve round-trip data and distinguish display-only formats.
app <- source("app.R")$value
shiny::testServer(app$serverFuncSource(), {
  session$setInputs(seq="E01",raw="Primera\n\nTercera",add=1)
  session$setInputs(meta_seq="E01",meta_edit="Entrevistador: Ana",save_metadata=1)
  session$setInputs(edit_seq="E01",interview_export_format="txt")
  txt <- output$export_interview
  imported <- read_interview(txt,"E01.txt")
  stopifnot(identical(imported$unit,c(1L,3L)),identical(imported$text,c("Primera","Tercera")),
            attr(imported,"interview_metadata")$value=="Ana")
  session$setInputs(interview_export_format="md")
  md <- output$export_interview
  stopifnot(identical(read_interview(md,"E01.md")$text,imported$text))
  session$setInputs(book="ANS | Ansiedad | Emoción | 1 | 1\nCAL | Calma | Emoción | 1 | 1",apply_book=1)
  session$setInputs(book_export_format="md")
  book <- output$export_book
  restored <- parse_markdown_book(paste(readLines(book,encoding="UTF-8"),collapse="\n"))
  stopifnot(identical(restored,rv$book))
  session$setInputs(book_export_format="txt")
  stopifnot(file.exists(output$export_book))
  session$setInputs(sequence="E01",unit="1",present="ANS",mark=1)
  session$setInputs(coding_export_format="csv")
  csv <- output$save
  restored <- read_event_matrix(csv,"coding.csv",rv$book)
  stopifnot(identical(restored$ANS,rv$d$ANS),identical(restored$text,rv$d$text))
  session$setInputs(coding_export_format="txt")
  stopifnot(all(c("sequence","unit","text") %in% names(read.csv(output$save,check.names=FALSE))))
  session$setInputs(coding_export_format="md")
  md <- readLines(output$save,encoding="UTF-8")
  stopifnot(any(grepl("| sequence | unit | text | ANS | CAL |",md,fixed=TRUE)),
            any(grepl("| E01 | 1 | Primera | 1 | 0 |",md,fixed=TRUE)))
})
tmp <- tempfile(fileext=".txt")
events <- data.frame(sequence="P",unit=1L,text="---",stringsAsFactors=FALSE)
write_interview_text(tmp,events,empty_interview_metadata(),"P")
stopifnot(identical(read_interview(tmp,"P.txt")$text,"---"))
events$unit <- 3L; events$text <- "Unidad tercera"
meta <- data.frame(sequence="P",field="Entrevistador",value="Ana")
write_interview_text(tmp,events,meta,"P")
stopifnot(identical(read_interview(tmp,"P.txt")$unit,3L))
events$text <- "primera\nsegunda"
stopifnot(inherits(try(write_interview_text(tmp,events,empty_interview_metadata(),"P"),silent=TRUE),"try-error"))
events$text <- "a|b\n<c>"
write_coding_markdown(tmp,events)
stopifnot(any(grepl("a\\|b<br>&lt;c&gt;",readLines(tmp),fixed=TRUE)))
unlink(tmp)
cat("Separate interview, category and coding export checks passed\n")
