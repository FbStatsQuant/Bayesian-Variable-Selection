root <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2"
methods <- c("smcbvs","asi","bas_mc3","susie","scad","lasso_cv")
if ("asi" %in% commandArgs(TRUE)) methods <- "asi"
files <- unlist(lapply(methods,function(m) Sys.glob(file.path(root,m,"S[12]_*","rep_*.rds"))))
get1 <- function(a,k) if(length(a[[k]])==1) a[[k]] else NA
keys <- c("converged","n_effects_with_prior_var_gt_tol","rank_deficient","n_unique_models_stored","lambda_min_at_path_end","cv_min_in_nonconvex_region","max_iter_reached","n_selected_lambda_1se","n_selected_lambda_min","rhat_logpost","accept_final","sampler_sec","octave_startup_io_sec","sum_pip")
extract <- function(file) {
 x <- readRDS(file)
 e <- x$extra
 summary <- x$summary
 truth <- x$support
 metric <- function(s) {
   tp<-sum(s %in% truth)
   c(exact=as.integer(setequal(s,truth)),fp=length(s)-tp,fn=length(truth)-tp,f1=2*tp/(length(s)+length(truth)))
 }
 a <- as.list(c(method=x$method,setting=x$setting_id,rep=x$rep,status=sub(":.*","",sub("[\r\n].*","",x$status)),md5=x$data_md5))
 b <- lapply(keys,function(k)get1(e,k)); names(b)<-keys
 b$var_ratio<-if(is.numeric(e$sigma2)&&length(e$sigma2)==1)e$sigma2/x$sigma2 else NA
 s <- e$stage_table
 sc <- x$method=="smcbvs"
 t <- e$top_models
 shift <- function(k) lbeta(k+1,x$p-k+x$p/4)-lbeta(k+1,2*x$p-k)
 extra <- list(stages=if(sc)nrow(s) else NA, gibbs=if(sc)sum(s$gibbs,na.rm=TRUE) else NA,
 changes=if(sc)sum(s$gibbs_state_changes,na.rm=TRUE) else NA,cal=get1(e$timings,"calibration"),
 total=get1(e$timings,"total"),spread=get1(summary,"log_Z_r_sd"),ess=get1(summary,"min_ess_over_N"),
 tier=get1(summary,"tier"),eflag=get1(x,"eflag_any"),
 gap=if(sc)x$diag_post$logpost_S0-max(t$F) else NA,
 gapB=if(sc)x$diag_post$logpost_S0+shift(length(truth))-max(t$F+shift(t$size)) else NA,
 mintrue=get1(x$diag_post,"min_true_pip"), maxnull=get1(x$diag_post,"max_null_pip"),
 lambda_min=get1(x$diag_data,"lambda_min_S0"),corr=get1(x$diag_data,"max_abs_corr_null_true"),
 snr_real=get1(x$diag_data,"snr_realised"),rss=get1(e,"peak_memory_kb"))
 r <- lapply(list(m=x$selected,h=if(sc)summary$hpm,q=if(sc)which(x$pip>0.25)),metric)
 c(a,b,extra,as.list(unlist(r)),list(rt=get1(x,"runtime_sec"),diag=get1(x,"diag_sec")))
}
run_chunk <- function(ff) {
 rows <- lapply(ff,extract)
 as.data.frame(do.call(rbind,lapply(rows,function(a) unlist(a))),stringsAsFactors=FALSE)
}
chunks<-split(files,ceiling(seq_along(files)/200))
out <- parallel::mclapply(chunks,run_chunk,mc.cores=5)
stopifnot(!any(vapply(out,inherits,logical(1),"try-error")))
write.table(do.call(rbind,out),if(length(methods)==1)"asi_refresh_rds.tsv" else "census_rds.tsv",sep="\t",row.names=FALSE,quote=FALSE)
