tab <- function(file) read.delim(file,check.names=FALSE,na.strings=c("","NA"),quote="",comment.char="")
j <- tab("census_json.tsv"); r <- tab("census_rds.tsv")
if (file.exists("asi_refresh_json.tsv")) j <- rbind(j[j$method!="asi",],tab("asi_refresh_json.tsv"))
stopifnot(!anyDuplicated(j[c("setting","rep","method")]), !anyDuplicated(r[c("setting","rep","method")]))
z <- merge(j,r,by=c("setting","method","rep"),suffixes=c("","_r"),all=TRUE)
if (file.exists("asi_refresh_rds.tsv")) {
  r <- rbind(r[r$method!="asi",],tab("asi_refresh_rds.tsv"))
  z <- merge(j,r,by=c("setting","method","rep"),suffixes=c("","_r"),all=TRUE)
}
key <- c("setting","rep")
ref <- subset(j,method=="smcbvs",select=c(setting,rep,md5,exact,tp,fp,fn))
z <- merge(z,ref,by=key,suffixes=c("","_ref"),all.x=TRUE)
cells <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv")
z <- merge(z,cells,by.x="setting",by.y="setting_id",all.x=TRUE)
cat("joined",nrow(z),"json only",sum(is.na(z$status_r)),"rds only",sum(is.na(z$status)),"mismatch md5",sum(z$md5!=z$md5_ref,na.rm=TRUE),"missing md5",sum(is.na(z$md5)),"rds status and md5 mismatches",sum(z$status!=z$status_r,na.rm=TRUE),sum(z$md5!=z$md5_r,na.rm=TRUE),"exact disagreements",sum(z$exact!=z$m.exact & z$status=='ok',na.rm=TRUE),"fn/fp disagreements",sum((z$fp!=z$m.fp | z$fn!=z$m.fn) & z$status=='ok',na.rm=TRUE),"\n")
z$fn[is.na(z$fn) & !is.na(z$status) & z$status!="ok"] <- z$s0[is.na(z$fn) & !is.na(z$status) & z$status!="ok"]
z$ham <- z$fp+z$fn
z$ham_ref<-z$fp_ref+z$fn_ref
z$f1 <- 2*z$tp/(2*z$tp+z$ham)
for(g in split(z,interaction(z$suite,z$method))) {
  paired <- subset(g,status=="ok" & md5==md5_ref)
  cat(unique(g$suite),unique(g$method),nrow(g),sum(g$status=="ok",na.rm=TRUE),sum(g$exact,na.rm=TRUE),
      round(mean(g$f1,na.rm=TRUE),3),round(mean(g$ham,na.rm=TRUE),3), round(median(g$rt,na.rm=TRUE),2),
      round(sum(g$wall,na.rm=TRUE)/3600,1),"paired",nrow(paired),"exact W/L",sum(paired$exact>paired$exact_ref),sum(paired$exact<paired$exact_ref),"Hamming W/L",sum(paired$ham<paired$ham_ref),sum(paired$ham>paired$ham_ref),"\n")
}
smc <- subset(z,method=="smcbvs")
for(g in split(smc,smc$suite)){
  cat("suite",unique(g$suite),"cal/total",sum(g$cal)/sum(g$total),"stage rows",sum(g$stages),"gibbs",sum(g$gibbs),"change rate",sum(g$changes)/sum(g$gibbs),"spread",quantile(g$spread,c(.5,.95)),"prior count",sum(g$gap>=-1e-7),sum(g$gapB>=-1e-7),"\n")
  for(rule in c("h","q")){
   v <- g[[paste0(rule,".exact")]]; fp <- g[[paste0(rule,".fp")]]; fn<-g[[paste0(rule,".fn")]]
   print(c(w=sum(v>g$exact),l=sum(v<g$exact),f1=mean(g[[paste0(rule,".f1")]]),hamming=mean(fp+fn),fp=mean(fp),fn=mean(fn)))
  }
}
for(g in split(subset(z,status=="ok"),interaction(subset(z,status=="ok")$method,subset(z,status=="ok")$suite))){
 cat(unique(g$suite),unique(g$method),"\n")
 for(k in c("converged","n_effects_with_prior_var_gt_tol","var_ratio","rank_deficient","n_unique_models_stored","lambda_min_at_path_end","cv_min_in_nonconvex_region","max_iter_reached","n_selected_lambda_1se","n_selected_lambda_min","rhat_logpost","accept_final","sampler_sec","octave_startup_io_sec")){
   v<-g[[k]];if(all(is.na(v)))next
   cat(k,"mean median q95",round(c(mean(v,na.rm=T),quantile(v,c(.5,.95),na.rm=T)),3),"\n")
 }
}
a<-tab("census_sacct.tsv"); a$method<-ifelse(grepl("bm_",a$JobName),sub(".*bm_(asi|bas_mc3|susie|scad|lasso_cv)_.*","\\1",a$JobName),"smcbvs")
print(aggregate(a$CPUTimeRAW/3600,list(a$method),sum))
print(table(a$method,a$State))
print(table(smc$eflag,smc$tier))
smc$hgain<-smc$h.exact-smc$m.exact
smc$qgain<-smc$q.exact-smc$m.exact
print(aggregate(cbind(hgain,qgain)~snr,smc,sum))
print(aggregate(cbind(hgain,qgain)~nu,smc,sum))
print(aggregate(cbind(ess,spread,mintrue,maxnull,corr,lambda_min)~suite+exact,smc,median))
print(aggregate(cbind(rt,cal,total)~suite+tier,smc,median))
print(aggregate(cbind(ess,spread)~suite+eflag,smc,median))
# Derive design-cell outcomes and account for terminal failure stubs with empty action.
z$fn[is.na(z$fn)&!is.na(z$status)&z$status!="ok"]<-z$s0[is.na(z$fn)&!is.na(z$status)&z$status!="ok"]
z$ham<-z$fp+z$fn
z$f1<-2*z$tp/(2*z$tp+z$ham)
cellsum <- do.call(rbind,lapply(split(z,interaction(z$method,z$setting,drop=TRUE)),function(g){
 data.frame(setting=g$setting[1],method=g$method[1],available=sum(!is.na(g$status)),
 ok=sum(g$status=="ok",na.rm=TRUE),exact=sum(g$exact,na.rm=TRUE),tp=mean(g$tp,na.rm=TRUE),fp=mean(g$fp,na.rm=TRUE),fn=mean(g$fn,na.rm=TRUE),f1=mean(g$f1,na.rm=TRUE),rt_median=median(g$rt,na.rm=TRUE),rt_max=max(g$rt,na.rm=TRUE))
}))
write.table(cellsum,"cell_census.tsv",sep="\t",quote=FALSE,row.names=FALSE)

asi <- subset(z,method=="asi" & md5==md5_ref)
asi$exgain <- asi$exact-asi$exact_ref
asi$hgain <- asi$ham-asi$ham_ref
print(aggregate(cbind(exgain,hgain)~snr,asi,sum))
print(aggregate(cbind(exgain,hgain)~nu,asi,sum))
print(aggregate(cbind(exgain,hgain)~beta_type+rho,subset(asi,suite==2),sum))
print(aggregate(cbind(cal,total)~suite+tier,smc,sum))
print(aggregate(cbind(m.exact,q.exact,h.exact,m.f1,q.f1,h.f1)~nu,smc,mean))
