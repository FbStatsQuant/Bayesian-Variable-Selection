files <- Sys.glob("../../../../perf_engine/verify/fits/patched/*.rds")
key <- function(s) paste(sort(s),collapse=",")
summaries <- lapply(files,function(file){
  f <- readRDS(file)$fit
  keys <- vapply(f$top_store$models,key,"")
  used <- unique(unlist(lapply(f$final_models,function(x)vapply(x$models,key,""))))
  weights <- exp(f$top_store$value-f$log_Z_list)
  stopifnot(abs(sum(weights)-1)<1e-9)
  c(gap=f$log_Z_list-f$log_Z, absent=sum(weights[!keys%in%used]))
})
t<-do.call(rbind,summaries)
print(c(n=nrow(t),flagged=sum(t[,1]>1),quantile(t[,2],c(0,.5,1))))
