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
