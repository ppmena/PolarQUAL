# Verify replacement protects open work and library projects restore analysis.
app <- source("app.R")$value
shiny::testServer(app$serverFuncSource(), {
  session$setInputs(m=5,threshold=1.96)
  session$setInputs(example_complete=1)
  stopifnot(length(unique(rv$d$sequence))==6, nrow(rv$d)==84, !is.null(rv$result))
  original <- rv$d; original_result <- rv$result
  session$setInputs(demo=1)
  stopifnot(identical(rv$d,original), !is.null(rv$pending), identical(rv$result,original_result))
  session$setInputs(cancel_replace=1)
  stopifnot(identical(rv$d,original), is.null(rv$pending))
  session$setInputs(demo=2)
  session$setInputs(confirm_replace=1)
  stopifnot(length(unique(rv$d$sequence))==4, nrow(rv$d)==240, is.null(rv$result))
  session$setInputs(example_complete=2)
  session$setInputs(confirm_replace=2)
  stopifnot(identical(rv$d,original), !is.null(rv$result))
  session$setInputs(new_project=1)
  session$setInputs(confirm_new_project=1)
  stopifnot(is.null(rv$d),is.null(rv$book),is.null(rv$result))
})
cat("Navigation and replacement checks passed\n")

# A browser keeps the old selection briefly when a new corpus arrives.
# This must not terminate the session while Shiny updates the selectors.
shiny::testServer(app$serverFuncSource(), {
  session$setInputs(m=5,threshold=1.96,demo=1)
  session$setInputs(sequence="SIM1",unit="1",focal="ANS",target="APO",trace_lag=1)
  session$setInputs(example_complete=1)
  session$setInputs(confirm_replace=1)
  stopifnot(nrow(rv$d)==84L,!is.null(rv$result))
  session$setInputs(sequence="entrevista_01",unit="1",focal="ANS",target="APO")
  stopifnot(grepl("Desde que cambiaron",output$fragment,fixed=TRUE))
  session$setInputs(demo=2)
  session$setInputs(confirm_replace=2)
  stopifnot(nrow(rv$d)==240L,is.null(rv$result))
  session$setInputs(sequence="SIM1",unit="1")
  stopifnot(output$fragment=="Unidad sintetica 1")
})
cat("Changing examples with an active interview passed\n")

# Interview preview must never expose category columns, even in a coded project.
shiny::testServer(app$serverFuncSource(), {
  session$setInputs(m=5,threshold=1.96,demo=1)
  preview <- output$preview
  stopifnot(grepl("sequence",preview,fixed=TRUE),grepl("unit",preview,fixed=TRUE),
            !grepl(">ANS<",preview,fixed=TRUE),!grepl(">APO<",preview,fixed=TRUE))
  session$setInputs(help_corpus=1,help_general=1)
  stopifnot(nrow(rv$d)==240L)
})
stopifnot(file.exists("www/i18n.js"))
cat("Interview preview and contextual help checks passed\n")
