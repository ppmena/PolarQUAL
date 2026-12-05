# SPDX-License-Identifier: GPL-3.0-or-later
# Readiness messages and precise identification of uncoded units.
app <- source("app.R")$value
shiny::testServer(app$serverFuncSource(), {
  session$setInputs(m=1,threshold=1.96,ack=FALSE)
  stopifnot(grepl("Añada entrevistas",output$analysis_readiness$html,fixed=TRUE))
  session$setInputs(seq="E01",raw="Primera\nSegunda\nTercera",add=1)
  stopifnot(grepl("Importe o aplique categorías",output$analysis_readiness$html,fixed=TRUE))
  session$setInputs(book="X | Primera\nY | Segunda",apply_book=1)
  pending <- pending_coding()
  stopifnot(nrow(pending)==3L,identical(pending$Unidad,1:3),
    all(pending[["Categorías sin revisar"]]=="X, Y"))
  stopifnot(grepl("3 unidades pendientes",output$analysis_readiness$html,fixed=TRUE))
  session$setInputs(sequence="E01",unit="1",present="X",mark=1)
  stopifnot(identical(pending_coding()$Unidad,2:3))
  # Partially missing values identify only the categories that are unknown.
  updated <- rv$d; updated$X[2] <- 1L; rv$d <- updated
  pending <- pending_coding()
  stopifnot(pending[["Categorías sin revisar"]][1]=="Y",pending$Fragmento[1]=="Segunda")
  session$setInputs(unit="2",present="Y",mark=2)
  stopifnot(grepl("1 unidad pendiente",output$analysis_readiness$html,fixed=TRUE))
  session$setInputs(unit="3",present="X",mark=3)
  stopifnot(nrow(pending_coding())==0L,grepl("codificación está completa",output$analysis_readiness$html,fixed=TRUE))
  session$setInputs(ack=TRUE,run=1)
  stopifnot(!is.null(rv$result),grepl("Pulse Calcular",output$analysis_readiness$html,fixed=TRUE))
  session$setInputs(unknown=1)
  stopifnot(is.null(rv$result),nrow(pending_coding())==1L)
})
cat("Analysis readiness and uncoded unit reporting passed\n")
