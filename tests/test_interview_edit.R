# SPDX-License-Identifier: GPL-3.0-or-later
# Edit manually entered interview text without losing other data or stale results.
app <- source("app.R")$value
shiny::testServer(app$serverFuncSource(), {
  session$setInputs(m=1,threshold=1.96,seq="E01",raw="Primera\nSegunda\nTercera\nCuarta",add=1)
  session$setInputs(meta_seq="E01",meta_edit="Entrevistador: Ana",save_metadata=1)
  session$setInputs(edit_seq="E01",edit_unit="2",edit_text="Segunda corregida",save_interview_text=1)
  stopifnot(rv$d$text[2]=="Segunda corregida",identical(rv$d$unit,1:4),rv$metadata$value=="Ana")
  partial <- load_project(output$project_save)
  stopifnot(partial$events$text[2]=="Segunda corregida",partial$metadata$value=="Ana")
  session$setInputs(book="X | Primera\nY | Segunda",apply_book=1)
  for(i in 1:4) session$setInputs(sequence="E01",unit=as.character(i),present=if(i%%2) "X" else "Y",mark=i)
  session$setInputs(ack=TRUE,run=1)
  stopifnot(!is.null(rv$result))
  before <- rv$d
  session$setInputs(edit_seq="E01",edit_unit="2",edit_text="Otra corrección",save_interview_text=2)
  stopifnot(!is.null(rv$edit_pending),identical(rv$d,before),!is.null(rv$result))
  session$setInputs(cancel_interview_edit=1)
  stopifnot(is.null(rv$edit_pending),identical(rv$d,before),!is.null(rv$result))
  session$setInputs(save_interview_text=3)
  stopifnot(!is.null(rv$edit_pending))
  session$setInputs(confirm_interview_edit=1)
  stopifnot(rv$d$text[2]=="Otra corrección",all(is.na(rv$d[2,c("X","Y")])),
            identical(rv$d[-2,],before[-2,]),is.null(rv$result),is.null(rv$agreement),rv$metadata$value=="Ana")
  edited <- load_project(output$project_save)
  stopifnot(edited$events$text[2]=="Otra corrección",all(is.na(edited$events[2,c("X","Y")])),
            edited$metadata$value=="Ana",is.null(edited$result))
  session$setInputs(edit_text="   ",save_interview_text=4)
  stopifnot(rv$d$text[2]=="Otra corrección")
  # A pending edit must not overwrite data modified before confirmation.
  session$setInputs(sequence="E01",unit="2",present="Y",mark=5)
  session$setInputs(edit_text="Cambio obsoleto",save_interview_text=5)
  stopifnot(!is.null(rv$edit_pending))
  session$setInputs(unit="2",present="X",mark=6,confirm_interview_edit=2)
  stopifnot(rv$d$text[2]=="Otra corrección",rv$d$X[2]==1,rv$d$Y[2]==0)
})
cat("Interview editing, review safeguards and project persistence passed\n")
