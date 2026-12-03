x <- read.delim("screen.tsv")
stopifnot(nrow(x)==1360, sum(is.finite(x$beaten))==680)
x$any <- x$beaten>0
x$win0 <- x$gap >= -1e-7
x$win1 <- x$newgap >= -1e-7
ms <- c("any","beaten","m.exact","q.exact","h.exact","m.f1","q.f1","h.f1","m.fp","q.fp","m.fn","q.fn","win0","win1")
for(key in c("snr","nu","suite")){
 print(round(aggregate(x[ms],x[key],mean,na.rm=TRUE),3))
}
for(g in split(x,x$suite)) print(c(cal_share=sum(g$cal)/sum(g$total),quantile(g$sdZ,c(.5,.95))))
g <- subset(x,nu==6 & beta_type=="2")
print(aggregate(g[c("gap","newgap","beaten","m.f1","q.f1")],g[c("n","rho")],median,na.rm=TRUE))
