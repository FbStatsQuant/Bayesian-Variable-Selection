root <- "../../../../runs/S1S2/smcbvs"
g <- read.delim("../designer_A/out/17_evidence_gap_per_fit.tsv")
read_cell <- function(ids) do.call(rbind,lapply(ids,function(i){
  x <- readRDS(file.path(root,g$setting_id[i],sprintf("rep_%03d.rds",g$rep[i])))
  e<-x$extra; a<-e$stage_table
  last<-a[a$phi==1,,drop=FALSE]
  diag_gap<-function(tier){
    v<-last[last$phase=="diag" & last$tier==tier,,drop=FALSE]
    if(!nrow(v)) return(NA_real_)
    y<-v$cum_log_Z[v$iter==max(v$iter)]
    e$log_Z_list-max(y)-log(mean(exp(y-max(y))))
  }
  f<-last[last$phase=="final_bridge",,drop=FALSE]
  stopifnot(nrow(f)==4, max(abs(f$cum_log_Z-e$log_Z_r[f$island]))<1e-8)
  # Upper bound on size of union of supports immediately AFTER the final bridge move.
  d<-sum(f$distinct_moved); w<-sort(e$top_models$weight_list,decreasing=TRUE)
  upper_mass<-sum(head(w,d))+max(0,d-length(w))*tail(w,1)
  c(gap0=diag_gap(0),gap1=diag_gap(1),ess=x$summary$min_ess_over_N,
    unrepresented_lb=max(0,1-upper_mass),distinct=d,
    max_topw=e$top_models$weight_list[1],
    # If an island never scored within one nat of its best and only the HPM meets that cutoff,
    # it could not have occupied the HPM in the final run.
    topdiff=if(length(w)>1) log(w[1]/w[2]) else Inf)
}))
y<-do.call(rbind,parallel::mclapply(split(seq_len(nrow(g)),g$setting_id),read_cell,mc.cores=4))
g<-g[unlist(split(seq_len(nrow(g)),g$setting_id),use.names=FALSE),]
g<-cbind(g,y);g$flag<-g$gap>1
print(with(subset(g,startsWith(setting_id,"S2")),table(tier,flag)))
print(with(subset(g,str=="S2 n100 nu 6"),table(tier,flag)))
for (x in list(g,subset(g,str=="S2 n100 nu 6"),subset(g,setting_id=="S2_080"))) {
 print(aggregate(cbind(ess,gap)~tier+flag,x,median))
}
s<-subset(g,tier==1)
print(with(s,table(tier0_cal=gap0>1,tier1_cal=gap1>1)))
print(with(s,table(tier0_cal=gap0>1,final_gap=flag)))
print(with(subset(s,flag),table(tier0_cal=gap0>1,tier1_cal=gap1>1)))
q<-subset(g,flag);print(summary(q$unrepresented_lb));print(sum(q$unrepresented_lb>0))
print(subset(g,setting_id=="S2_080"& rep%in%c(48,80),select=c(rep,tier,N,ess,gap0,gap1,gap,topdiff,E1,distinct,unrepresented_lb)))
write.table(g,"evidence_fix/cause_by_fit.tsv",row.names=FALSE,quote=FALSE,sep="\t")
