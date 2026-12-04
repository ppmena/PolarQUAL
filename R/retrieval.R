# SPDX-License-Identifier: GPL-3.0-or-later
retrieve_pairs <- function(d,codes,focal,target,k) {
  stopifnot(focal %in% codes,target %in% codes)
  d <- validate_events(d,codes)
  if(!"text" %in% names(d)) d$text <- rep("",nrow(d))
  p <- event_pairs(d,k)
  x <- d[[focal]][p$i]; y <- d[[target]][p$j]
  # Retain all eligible pairs, including absences and unknowns, for audit.
  cell <- ifelse(is.na(x)|is.na(y),"missing",
    ifelse(x==1,ifelse(y==1,"a","b"),ifelse(y==1,"c","d")))
  data.frame(sequence=d$sequence[p$i],unit_focal=d$unit[p$i],
    unit_target=d$unit[p$j],lag=rep(k,nrow(p)),focal=rep(focal,nrow(p)),
    target=rep(target,nrow(p)),focal_value=x,target_value=y,cell=cell,
    text_focal=d$text[p$i],text_target=d$text[p$j],stringsAsFactors=FALSE)
}
