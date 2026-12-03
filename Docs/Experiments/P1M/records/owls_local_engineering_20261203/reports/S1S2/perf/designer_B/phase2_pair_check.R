root <- "../../../../runs/S1S2/smcbvs"
cells <- Sys.glob(file.path(root,"S[12]_*"))
scan_cell <- function(cell) {
 counts <- matrix(0,4,8,dimnames=list(c("all","evidence_gap","other","S2_nu6"),
      c("n","R0","R1","R2","R2winR1","R2loseR1","R2winR0","R2loseR0")))
 for(file in Sys.glob(file.path(cell,"rep_*.rds"))) {
   x <- readRDS(file); e <- x$extra
   a <- isTRUE(x$success); b <- setequal(x$support,e$hpm); c <- setequal(x$support,e$mpm_list)
   ev <- e$log_Z_list-e$log_Z > 1
   ids <- c(1,if(ev) 2 else 3, if(x$suite==2 && x$cell%%10==0) 4)
   for(i in ids) counts[i,] <- counts[i,]+c(1,a,b,c,c>b,c<b,c>a,c<a)
 }
 counts
}
print(Reduce('+',parallel::mclapply(cells,scan_cell,mc.cores=4)))
