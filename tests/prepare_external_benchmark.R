# Reproducible, mutually exclusive event sequences for external comparison.
# Run from the repository root: Rscript tests/prepare_external_benchmark.R
source("R/engine.R")
out <- file.path("work", "validacion-externa", "caso-eventos")
dir.create(out, recursive=TRUE, showWarnings=FALSE)
sequences <- list(
  S1 = strsplit("A A B A C B A B B C A C B A A C B C A B A A B C C A B A C B A B C A A B C B A C", " ")[[1]],
  S2 = strsplit("B C A B A C A B C A A B C B A C A B B A C B A C B A A C B B A C B A C A B C A B", " ")[[1]]
)
events <- do.call(rbind, lapply(names(sequences), function(id) {
  x <- sequences[[id]]
  data.frame(sequence=id,unit=seq_along(x),A=as.integer(x=="A"),
             B=as.integer(x=="B"),C=as.integer(x=="C"))
}))
write.csv(events,file.path(out,"eventos_polarqual.csv"),row.names=FALSE,na="")
# This SDIS event file was compiled in GSEQ 5.1.23 for the documented case.
lines <- c("Event", "($Behavior = A B C);", unlist(lapply(names(sequences), function(id)
  c(paste0("<",id,">"),paste(sequences[[id]],collapse=" "),"/"))))
writeLines(lines,file.path(out,"eventos_gseq_borrador.sds"),useBytes=TRUE)
result <- analyze_polar(events,c("A","B","C"),m=5)
write.csv(result$lags,file.path(out,"polarqual_retardos.csv"),row.names=FALSE,na="")
write.csv(result$vectors,file.path(out,"polarqual_vectores.csv"),row.names=FALSE,na="")
cat("Two sessions, 40 events each; lags -5 to +5.\n")
cat("SDIS and PolarQUAL outputs written to",out,"\n")
