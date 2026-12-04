# Independent checks of the exploratory binary pair implementation.
source("R/engine.R")

near <- function(actual, expected) {
  stopifnot(isTRUE(all.equal(unname(actual), unname(expected), tolerance=1e-10)))
}

# Compare adjusted residuals with R's independently implemented chi-square test.
set.seed(20261204)
for (i in seq_len(100)) {
  counts <- matrix(sample(5:100, 4), nrow=2)
  x <- rep(c(1,1,0,0), times=c(counts[1,1],counts[1,2],counts[2,1],counts[2,2]))
  y <- rep(c(1,0,1,0), times=c(counts[1,1],counts[1,2],counts[2,1],counts[2,2]))
  reference <- suppressWarnings(chisq.test(counts, correct=FALSE))
  result <- residual_stats(x,y)
  near(result$expected, reference$expected[1,1])
  near(result$z, reference$stdres[1,1])
}
cat("100 contingency tables match chisq.test expected counts and standardized residuals\n")

# Enumerate valid pairs independently, including gaps and sequence boundaries.
d <- data.frame(sequence=c("B","A","A","B","A","B","A","B"),
                unit=c(3,1,2,1,4,2,5,5))
reference_pairs <- function(data, lag) {
  result <- character()
  for (i in seq_len(nrow(data))) for (j in seq_len(nrow(data))) {
    if (data$sequence[i] != data$sequence[j] || data$unit[j]-data$unit[i] != lag) next
    interval <- seq(min(data$unit[i],data$unit[j]),max(data$unit[i],data$unit[j]))
    if (all(interval %in% data$unit[data$sequence==data$sequence[i]]))
      result <- c(result,paste(i,j,sep=":"))
  }
  sort(result)
}
for (lag in -4:4) {
  pairs <- event_pairs(d,lag)
  actual <- if (nrow(pairs)) sort(paste(pairs$i,pairs$j,sep=":")) else character()
  stopifnot(identical(actual,reference_pairs(d,lag)))
}
cat("Pair enumeration matches an independent reference for lags -4 through +4\n")

# Verify polar transformation using hand-computed coordinates and angle.
v <- polar_vector(c(1,2,3,4),c(-2,-2,-2,-2),threshold=6)
near(v$prospective,5); near(v$retrospective,-4)
near(v$radius,sqrt(41)); near(v$angle,360-atan(4/5)*180/pi)
stopifnot(v$quadrant=="IV", v$above_threshold)
cat("Polar transformation matches hand-calculated coordinates\n")
