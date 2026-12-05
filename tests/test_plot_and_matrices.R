# SPDX-License-Identifier: GPL-3.0-or-later
# Plot generation without a selected focal category, repeated calculation,
# and displaying multiple matrices from one analysis.
app <- source("app.R")$value
original_plot <- plot_polar
plot_calls <- 0L
plot_polar <- function(...) { plot_calls <<- plot_calls + 1L; original_plot(...) }
shiny::testServer(app$serverFuncSource(), {
  session$setInputs(.clientdata_output_polar_width=600,.clientdata_output_polar_height=500)
  session$setInputs(m=1,threshold=1.96,ack=TRUE,demo=1)
  session$setInputs(ack=TRUE,field=c("prospective","retrospective"),run=1)
  stopifnot(!is.null(rv$result),identical(focal_display(),"ANS"))
  first <- output$polar
  stopifnot(!is.null(first),plot_calls>=1L)
  n <- plot_calls
  session$setInputs(run=2)
  second <- output$polar
  stopifnot(!is.null(second),plot_calls>n)
  html <- output$matrices$html
  stopifnot(grepl("matrix_prospective",html,fixed=TRUE),grepl("matrix_retrospective",html,fixed=TRUE),
    !grepl("matrix_radius",html,fixed=TRUE))
  session$setInputs(field=c("radius","angle"))
  html <- output$matrices$html
  stopifnot(grepl("matrix_radius",html,fixed=TRUE),grepl("matrix_angle",html,fixed=TRUE))
  session$setInputs(focal="CAL")
  stopifnot(identical(focal_display(),"CAL"),!is.null(output$polar))
})
plot_polar <- original_plot
cat("Plot refresh and multiple matrix selection passed\n")
