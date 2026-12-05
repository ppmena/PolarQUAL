# SPDX-License-Identifier: GPL-3.0-or-later
# Exploratory binary event-pair engine; not yet benchmarked against HOISAN.
validate_events <- function(d, codes) {
  stopifnot(is.data.frame(d), is.character(codes), !anyDuplicated(codes),
            all(c("sequence","unit",codes) %in% names(d)),
            !anyDuplicated(names(d)), nrow(d)>0,
            !anyNA(d$sequence), all(nzchar(as.character(d$sequence))),
            is.numeric(d$unit), all(is.finite(d$unit)),
            all(d$unit>=1 & d$unit==floor(d$unit)),
            !anyDuplicated(d[c("sequence","unit")]),
            !any(codes %in% c("sequence","unit","text")))
  for (code in codes) {
    stopifnot(is.numeric(d[[code]]) || is.logical(d[[code]]),
              all(is.na(d[[code]]) | d[[code]] %in% c(0,1)))
  }
  d[order(d$sequence,d$unit),,drop=FALSE]
}
event_pairs <- function(d,k) {
  stopifnot(length(k)==1,is.finite(k),k==as.integer(k))
  groups <- split(seq_len(nrow(d)),d$sequence)
  out <- lapply(groups,function(i) {
    j <- match(d$unit[i]+k,d$unit[i])
    ok <- !is.na(j)
    # Do not bridge gaps in the original sequence.
    if (k!=0) for (s in seq_len(abs(k))) {
      ok <- ok & ((d$unit[i]+sign(k)*s) %in% d$unit[i])
    }
    data.frame(i=i[ok],j=i[j[ok]])
  })
  do.call(rbind,out)
}
residual_stats <- function(x,y) {
  stopifnot(length(x)==length(y),all(is.na(x)|x %in% 0:1),all(is.na(y)|y %in% 0:1))
  ok <- !is.na(x)&!is.na(y)
  x <- x[ok]; y <- y[ok]; n <- length(x)
  a <- sum(x==1 & y==1); b <- sum(x==1 & y==0)
  c <- sum(x==0 & y==1); d <- sum(x==0 & y==0)
  px <- if(n) (a+b)/n else NA_real_
  py <- if(n) (a+c)/n else NA_real_
  expected <- if(n) n*px*py else NA_real_
  den <- sqrt(expected*(1-px)*(1-py))
  z <- if(is.finite(den)&&den>0) (a-expected)/den else NA_real_
  data.frame(n=n,missing=sum(!ok),a=a,b=b,c=c,d=d,
    expected=expected,p_cond=if(a+b>0) a/(a+b) else NA_real_,
    p_marginal=py,z=z,
    sparse=if(n) min(expected,n*px*(1-py),n*(1-px)*py,n*(1-px)*(1-py))<5 else TRUE)
}
polar_vector <- function(zp,zr,threshold=1.96) {
  stopifnot(is.numeric(zp),is.numeric(zr),length(zp)>0,length(zp)==length(zr),length(threshold)==1,is.finite(threshold),threshold>=0)
  x <- if(all(is.finite(zp))) sum(zp)/sqrt(length(zp)) else NA_real_
  y <- if(all(is.finite(zr))) sum(zr)/sqrt(length(zr)) else NA_real_
  r <- sqrt(x*x+y*y)
  angle <- if(is.finite(r)&&r>0) (atan2(y,x)*180/pi)%%360 else NA_real_
  q <- if(!is.finite(r)) NA_character_ else if(x==0||y==0) "Axis" else
    if(x>0) {if(y>0) "I" else "IV"} else {if(y>0) "II" else "III"}
  data.frame(prospective=x,retrospective=y,radius=r,angle=angle,
             quadrant=q,above_threshold=r>threshold)
}
analyze_polar <- function(d,codes,m=5,threshold=1.96) {
  stopifnot(length(codes)>0)
  stopifnot(length(m)==1,is.finite(m),m>=1,m==as.integer(m),m<=100, length(threshold)==1,is.finite(threshold),threshold>=0)
  d <- validate_events(d,codes)
  lags <- c(seq.int(-m,-1),0L,seq_len(m))
  lag_rows <- list(); vectors <- list(); cache <- lapply(lags,function(k) event_pairs(d,k))
  for(f in codes) for(t in codes) {
    rows <- do.call(rbind,lapply(seq_along(lags),function(h) {
      p <- cache[[h]]
      cbind(data.frame(focal=f,target=t,lag=lags[h]),
            residual_stats(d[[f]][p$i],d[[t]][p$j]))
    }))
    lag_rows[[length(lag_rows)+1L]] <- rows
    vectors[[length(vectors)+1L]] <- cbind(data.frame(focal=f,target=t),
      polar_vector(rows$z[rows$lag>0],rows$z[rows$lag<0],threshold))
  }
  v <- do.call(rbind,vectors)
  fields <- c("prospective","retrospective","radius","angle","quadrant","above_threshold")
  matrices <- setNames(lapply(fields,function(field) {
    a <- matrix(NA,nrow=length(codes),ncol=length(codes),dimnames=list(codes,codes))
    a[cbind(match(v$focal,codes),match(v$target,codes))] <- v[[field]]
    a
  }),fields)
  list(lags=do.call(rbind,lag_rows),vectors=v,matrices=matrices,
       configuration=list(m=m,threshold=threshold,method="pooled binary pair residuals; unvalidated"))
}
plot_polar <- function(v,focal,threshold=1.96,language="es") {
  v <- v[v$focal==focal & is.finite(v$radius),,drop=FALSE]
  lim <- max(c(2.5,threshold,v$radius))*1.18
  plot(0,0,type="n",xlim=c(-lim,lim),ylim=c(-lim,lim),asp=1,
       xlab=if(identical(language,"en")) "Prospective Zsum" else "Zsum prospectivo",
       ylab=if(identical(language,"en")) "Retrospective Zsum" else "Zsum retrospectivo",main=focal)
  abline(h=0,v=0,col="grey70")
  theta <- seq(0,2*pi,length.out=361)
  lines(threshold*cos(theta),threshold*sin(theta),lty=2,col="grey50")
  if(nrow(v)) {
    cols <- ifelse(v$above_threshold,"#156B72","#888888")
    ok <- v$radius>0
    if(any(ok)) arrows(0,0,v$prospective[ok],v$retrospective[ok],length=.08,col=cols[ok],lwd=2)
    text(v$prospective,v$retrospective,labels=v$target,pos=3,cex=.8)
  }
  invisible(v)
}
