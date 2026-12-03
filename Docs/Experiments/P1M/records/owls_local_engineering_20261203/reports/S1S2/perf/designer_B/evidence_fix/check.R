# Run from designer_B. Compare replayed output-layer execution with frozen outputs.
frozen <- "../../../../ext/smcbvs_core@7100bb3b"
base <- new.env(); source(file.path(frozen,"v3_run.R"), local=base)
variant <- new.env(); source("evidence_fix/core/v3_run.R",local=variant)
check <- function(raw, ref, bound, status="completed", lower=raw+log(.05)) {
  m0 <- raw-ref
  x <- list(status=status,log_Z=raw,log_Z_rel_m0=ref,log_m0=m0,log_Z_lower95=lower)
  lf <- list(log_Z_list=bound)
  a <- base$v3_add_list_fields(x,lf)
  b <- variant$v3_add_list_fields(x,lf)
  stopifnot(identical(a,b[names(a)]))
  expected <- if (status=="completed" && is.finite(bound)) max(raw,bound) else raw
  stopifnot(identical(b$log_Z_report,expected))
  expected_lower <- if (is.finite(bound)) max(lower, bound) else lower
  stopifnot(identical(b$log_Z_lower95_report, expected_lower))
  c(lower=lower, lower_report=b$log_Z_lower95_report,raw=raw,report=b$log_Z_report,gap=b$evidence_raw_gap)
}
check(-10,0,NA_real_);check(-10,0,-11,"exact");check(-10,0,-9)
stopifnot(identical(variant$v3_add_list_fields(list(status="resource_limit"),list()),list(status="resource_limit")))
fields <- c("log_Z_report", "log_Z_report_rel_m0", "log_Z_lower95_report")
guarded <- variant$v3_unavailable_estimates(as.list(setNames(rep(1,3),fields)))
stopifnot(all(fields %in% variant$V3_ESTIMATE_FIELDS), all(is.na(unlist(guarded[fields]))))
files <- Sys.glob("../../../../runs/S1S2/smcbvs/S[12]_*/rep_*.rds")
cells <- split(files,dirname(files))
rows <- do.call(rbind,parallel::mclapply(cells,function(ff) do.call(rbind,lapply(ff,function(f) {
  x<-readRDS(f); e<-x$extra
  r<-check(e$log_Z,e$log_Z_rel_m0,e$log_Z_list, lower=e$log_Z_lower95)
  c(r,bound=e$log_Z_list,core_sec=x$wall_sec_harness+x$diag_sec)
})),mc.cores=4))
flag <- rows[,"gap"]>1
stopifnot(nrow(rows)==13600,sum(flag)==269,all(rows[,"report"]>=rows[,"bound"]))
print(c(n=nrow(rows),flagged=sum(flag),adjusted=sum(rows[,"report"]>rows[,"raw"]),
  lower_adjusted=sum(rows[,"lower_report"]>rows[,"lower"]), lower_below_list=sum(rows[,"bound"]>rows[,"lower_report"]),lower_above_point=sum(rows[,"lower_report"]>rows[,"report"]), remaining=sum(rows[,"bound"]>rows[,"report"]),rerun_core_h=sum(rows[flag,"core_sec"])/3600))
