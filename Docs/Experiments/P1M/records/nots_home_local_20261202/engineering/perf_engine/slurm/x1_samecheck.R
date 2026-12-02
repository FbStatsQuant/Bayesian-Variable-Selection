# x1_samecheck.R <new_records_root> <campaign_root> -- same-platform check: new export-harness record vs the STORED campaign record
a <- commandArgs(TRUE); new <- a[1]; old <- a[2]
pairs <- Filter(function(p) file.exists(file.path(new, "smcbvs", p[1], sprintf("rep_%03d.rds", as.integer(p[2])))), list(c("S1_03",42), c("S2_081",93), c("S2_010",5)))
vol <- "seconds|timings|runtime|wall_sec|host|peak_memory|started|finished|slurm|core_dir|diag_sec|elapsed|total_sec|_sec$|time"
newf <- c("pip_r","final_models","max_size_visited","triggers_by_tier")
dd <- function(x, y, pre = "") {
  if (is.list(x) && is.list(y) && identical(names(x), names(y)) && length(x) == length(y))
    unlist(Map(function(n, u, v) dd(u, v, paste0(pre, "/", n)), if (is.null(names(x))) seq_along(x) else names(x), x, y))
  else if (identical(x, y)) NULL else pre }
allok <- TRUE
for (p in pairs) {
  s <- p[1]; r <- as.integer(p[2]); stem <- file.path(s, sprintf("rep_%03d", r))
  A <- readRDS(file.path(old, "smcbvs", paste0(stem, ".rds"))); B <- readRDS(file.path(new, "smcbvs", paste0(stem, ".rds")))
  cat("\n==", s, "rep", r, " campaign host", A$host, "/", A$R_version, " | new host", B$host, "/", B$R_version, "\n")
  f <- list(data_md5 = identical(A$data_md5, B$data_md5), hpm = identical(A$extra$hpm, B$extra$hpm), selected = identical(A$selected, B$selected),
            pip = identical(A$pip, B$pip), log_Z = identical(A$extra$log_Z, B$extra$log_Z), log_Z_list = identical(A$extra$log_Z_list, B$extra$log_Z_list),
            top_models = identical(A$extra$top_models, B$extra$top_models))
  cat("key fields identical():", paste(names(f), unlist(f), sep = "=", collapse = "  "), "\n")
  cat("top-level names identical:", identical(names(A), names(B)), "| extra names added:", paste(setdiff(names(B$extra), names(A$extra)), collapse = ","),
      "| removed:", paste(setdiff(names(A$extra), names(B$extra)), collapse = ","), "\n")
  Ae <- A$extra[setdiff(names(A$extra), newf)]; Be <- B$extra[setdiff(names(B$extra), newf)]
  d <- c(dd(A[setdiff(names(A), "extra")], B[setdiff(names(B), "extra")]), dd(Ae, Be, "extra"))
  keep <- d[!grepl(vol, d, ignore.case = TRUE)]
  cat("differing paths in the whole rds (excl. new fields):", length(d), " of which non-volatile:", length(keep), "\n")
  if (length(keep)) print(keep)
  cat("volatile paths differing (all):", paste(d[grepl(vol, d, ignore.case = TRUE)], collapse = " "), "\n")
  ja <- jsonlite::fromJSON(file.path(old, "smcbvs", paste0(stem, ".json")), simplifyVector = FALSE)
  jb <- jsonlite::fromJSON(file.path(new, "smcbvs", paste0(stem, ".json")), simplifyVector = FALSE)
  dj <- dd(ja, jb); dk <- dj[!grepl(vol, dj, ignore.case = TRUE)]
  cat("json keys identical:", identical(names(ja), names(jb)), " summary keys identical:", identical(names(ja$summary), names(jb$summary)), " non-volatile json diffs:", length(dk), "\n")
  if (length(dk)) print(dk)
  ok <- all(unlist(f)) && length(keep) == 0 && length(dk) == 0 && identical(names(ja), names(jb)) && identical(names(A), names(B))
  cat("VERDICT", s, r, if (ok) "BIT-IDENTICAL (scientific fields)" else "*** NOT IDENTICAL -> STOP ***", "\n"); allok <- allok && ok
}
cat("\nOVERALL:", if (allok) "PASS" else "FAIL", "\n")
