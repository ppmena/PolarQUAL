source("R/engine.R")
source("R/corpus.R")
source("R/dimensions.R")
source("R/project.R")
eq <- function(a,b) stopifnot(isTRUE(all.equal(a,b,tolerance=1e-10,check.attributes=FALSE)))
book <- parse_book("X | First\nY | Second")
d <- data.frame(sequence=rep(c("S1","S2"),each=12),unit=rep(1:12,2),
  text=paste("Unit",1:24),X=rep(c(1,0,1,1,0,0),4),Y=rep(c(0,1,1,0,1,0),4))
result <- analyze_polar(d,book$code,m=2,threshold=2.45)
agreement <- data.frame(code=c("X","Y"),n=c(20,20),agreement=c(.9,.85),kappa=c(.8,.7))
path <- tempfile(fileext=".pq")
save_project(path,d,book,result=result,settings=list(m=2,threshold=2.45),agreement=agreement)
loaded <- load_project(path)
eq(loaded$events,d); eq(loaded$book,book); eq(loaded$settings,list(m=2L,threshold=2.45))
eq(loaded$result$lags,result$lags); eq(loaded$result$vectors,result$vectors)
eq(loaded$result$matrices,result$matrices); eq(loaded$result$configuration,result$configuration)
eq(loaded$agreement,agreement)

# Relative output paths must remain relative to the caller, not the ZIP staging directory.
relative_dir <- tempfile(pattern="polarqual-relative-",tmpdir=".")
dir.create(relative_dir)
relative_path <- file.path(relative_dir,"relative.pq")
save_project(relative_path,d,book,result=result)
stopifnot(file.exists(relative_path))
eq(load_project(relative_path)$result$vectors,result$vectors)
unlink(relative_dir,recursive=TRUE)

# Non-estimable results (NA) must survive storage as well.
degenerate <- d; degenerate$X <- 1L
degenerate_result <- analyze_polar(degenerate,book$code,m=2,threshold=2.45)
degenerate_path <- tempfile(fileext=".pq")
save_project(degenerate_path,degenerate,book,result=degenerate_result)
degenerate_loaded <- load_project(degenerate_path)
eq(degenerate_loaded$result$lags,degenerate_result$lags)
eq(degenerate_loaded$result$vectors,degenerate_result$vectors)

# Parameters must also persist when no analysis has been run.
without_result <- tempfile(fileext=".pq")
save_project(without_result,d,book,settings=list(m=3,threshold=2.7))
plain <- load_project(without_result)
stopifnot(is.null(plain$result),is.null(plain$agreement))
eq(plain$settings,list(m=3L,threshold=2.7))

# Existing SQLite files remain readable and contain no fabricated analysis.
legacy <- tempfile(fileext=".sqlite")
save_project_sqlite(legacy,d,book)
con <- DBI::dbConnect(RSQLite::SQLite(),legacy)
DBI::dbExecute(con,"UPDATE manifest SET schema_version=2")
DBI::dbDisconnect(con)
old <- load_project(legacy)
stopifnot(is.null(old$result),is.null(old$settings),is.null(old$agreement))
eq(old$events,d)
legacy_dir <- tempfile(); dir.create(legacy_dir)
file.copy(legacy,file.path(legacy_dir,"project.sqlite"))
legacy_zip <- tempfile(fileext=".pq")
zip::zipr(legacy_zip,"project.sqlite",root=legacy_dir)
eq(load_project(legacy_zip)$events,d)
stopifnot(is.null(load_project(legacy_zip)$result))

# Reject inconsistent inputs and incomplete stored analysis rather than dropping it.
bad <- tempfile(fileext=".pq")
stopifnot(inherits(try(save_project(bad,d,book,result=result,
  settings=list(m=3,threshold=2.45)),silent=TRUE),"try-error"),!file.exists(bad))
broken <- tempfile(fileext=".sqlite")
save_project_sqlite(broken,d,book,result=result)
con <- DBI::dbConnect(RSQLite::SQLite(),broken)
DBI::dbExecute(con,"DROP TABLE analysis_vectors")
DBI::dbDisconnect(con)
stopifnot(inherits(try(load_project(broken),silent=TRUE),"try-error"))

# Restored input updates must not discard the restored result; a later edit must.
app <- source("app.R")$value
shiny::testServer(app$serverFuncSource(), {
  session$setInputs(m=5,threshold=1.96)
  session$setInputs(project_load=data.frame(name="saved.pq",size=file.info(path)$size,
    type="application/zip",datapath=path))
  stopifnot(!is.null(rv$result),!is.null(rv$agreement))
  session$setInputs(m=2,threshold=2.45)
  stopifnot(!is.null(rv$result),is.null(rv$restore_target))
  eq(rv$result$lags,result$lags)
  downloaded <- output$project_save
  saved_again <- load_project(downloaded)
  eq(saved_again$result$vectors,result$vectors)
  eq(saved_again$settings,list(m=2L,threshold=2.45))
  session$setInputs(threshold=2.5)
  stopifnot(is.null(rv$result),!is.null(rv$agreement))
})
unlink(c(path,without_result,legacy,legacy_zip,broken,degenerate_path))
unlink(legacy_dir,recursive=TRUE)
cat("Project analysis, settings, agreement, compatibility and restoration passed\n")
