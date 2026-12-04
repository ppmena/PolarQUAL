# Compare GSEQ's tab-delimited cell-statistics export with a PolarQUAL baseline.
# Usage: Rscript tests/compare_gseq.R EXPORT_FILE LAG [BLOCK_NUMBER]
args <- commandArgs(trailingOnly=TRUE)
if (!(length(args) %in% 2:3) || is.na(suppressWarnings(as.integer(args[2]))))
  stop("Usage: Rscript tests/compare_gseq.R EXPORT_FILE LAG [BLOCK_NUMBER]")
lag <- as.integer(args[2])
gseq <- read.delim(args[1],dec=",",check.names=FALSE,stringsAsFactors=FALSE)
needed <- c("session","Given","Target","JNTF","EXPF","ADJR")
stopifnot(all(needed %in% names(gseq)), all(gseq$session=="pooled"))
baseline <- read.csv(file.path("work","validacion-externa","caso-eventos",
                                "polarqual_retardos.csv"),stringsAsFactors=FALSE)
baseline <- baseline[baseline$lag==lag,]
if (length(args)==3) {
  block <- suppressWarnings(as.integer(args[3]))
  stopifnot(!is.na(block),block>=1,nrow(baseline)>0,
            nrow(gseq) %% nrow(baseline)==0,block<=nrow(gseq)/nrow(baseline))
  gseq <- gseq[seq.int((block-1)*nrow(baseline)+1,block*nrow(baseline)),]
}
stopifnot(!anyDuplicated(gseq[c("Given","Target")]))
stopifnot(nrow(gseq)==nrow(baseline),
          setequal(paste(gseq$Given,gseq$Target),paste(baseline$focal,baseline$target)))
m <- merge(gseq,baseline,by.x=c("Given","Target"),by.y=c("focal","target"))
stopifnot(all(is.finite(m$JNTF)),all(is.finite(m$EXPF)),all(is.finite(m$ADJR)),
          all(m$JNTF==m$a),all(abs(m$EXPF-m$expected)<=0.005001),
          all(abs(m$ADJR-m$z)<=0.005001))
cat("Compared",nrow(m),"pooled cells for requested lag",lag,"\n")
cat("Maximum difference: expected",max(abs(m$EXPF-m$expected)),
    "; adjusted residual",max(abs(m$ADJR-m$z)),"\n")
cat("The export does not itself establish its lag or other run settings.\n")
