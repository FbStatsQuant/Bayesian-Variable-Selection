x <- subset(read.delim("../designer_A/out/calibration_per_fit.tsv"),logZ_list_minus>1)
result <- t(vapply(seq_len(nrow(x)), function(i) {
  a <- readRDS(sprintf("../../../../runs/S1S2/smcbvs/%s/rep_%03d.rds", x$setting_id[i],x$rep[i]))$extra
  z <- a$log_Z_r
  t <- a$top_models
  stopifnot(!anyDuplicated(t$model), all(is.finite(t$F)), length(z)==4)
  top50 <- max(t$F)+log(sum(exp(t$F-max(t$F))))
  c(pool_error=abs(max(z)+log(mean(exp(z-max(z))))-a$log_Z),
    list_error=abs(t$F[1]-log(t$weight_list[1])-a$log_Z_list),
    top50_gap=top50-a$log_Z, hpm_gap=max(t$F)-a$log_Z)
},numeric(4)))
print(c(n=nrow(x), max_pool_error=max(result[,1]), max_list_error=max(result[,2]),
        top50_gap_gt1=sum(result[,3]>1), single_model_gap_gt1=sum(result[,4]>1)))
