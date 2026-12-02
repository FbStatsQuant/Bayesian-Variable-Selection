# x4_ident.R <new_records_root> <old_records_root> <pairs_tsv(setting_id,rep; header)> [ignore_new_extra_fields, comma list, e.g. top_store] -- identity check: every non-volatile field of rds and json equal.
# Same comparison as x1_samecheck.R (volatile = timings/host/resources/paths). Exit status 0 = all identical, 1 = any difference.
a <- commandArgs(TRUE); new <- a[1]; old <- a[2]; pairs <- read.delim(a[3], stringsAsFactors = FALSE)
ign <- if (length(a) >= 4 && nzchar(a[4])) strsplit(a[4], ",")[[1]] else character()
vol <- "seconds|timings|runtime|wall_sec|host|peak_memory|started|finished|slurm|core_dir|diag_sec|elapsed|total_sec|_sec$|time"
dd <- function(x, y, pre = "") {
  if (is.list(x) && is.list(y) && identical(names(x), names(y)) && length(x) == length(y))
    unlist(Map(function(n, u, v) dd(u, v, paste0(pre, "/", n)), if (is.null(names(x))) seq_along(x) else names(x), x, y))
  else if (identical(x, y)) NULL else pre }
allok <- TRUE; nvol <- list()
for (i in seq_len(nrow(pairs))) {
  s <- pairs[i, 1]; r <- as.integer(pairs[i, 2]); stem <- file.path("smcbvs", s, sprintf("rep_%03d", r))
  fa <- file.path(old, paste0(stem, ".rds")); fb <- file.path(new, paste0(stem, ".rds"))
  if (!file.exists(fb) || !file.exists(fa)) { cat("MISSING", s, r, "\n"); allok <- FALSE; next }
  A <- readRDS(fa); B <- readRDS(fb)
  if (!identical(B$status, "ok") || !identical(A$status, "ok")) { cat("STATUS", s, r, A$status, B$status, "\n"); allok <- FALSE; next }
  Ae <- A$extra[setdiff(names(A$extra), ign)]; Be <- B$extra[setdiff(names(B$extra), ign)]
  d <- c(dd(A[setdiff(names(A), "extra")], B[setdiff(names(B), "extra")]), dd(Ae, Be, "extra"))
  keep <- d[!grepl(vol, d, ignore.case = TRUE)]
  ja <- jsonlite::fromJSON(file.path(old, paste0(stem, ".json")), simplifyVector = FALSE); jb <- jsonlite::fromJSON(file.path(new, paste0(stem, ".json")), simplifyVector = FALSE)
  dj <- dd(ja, jb); dk <- dj[!grepl(vol, dj, ignore.case = TRUE)]
  extra_added <- setdiff(names(B$extra), names(A$extra)); extra_removed <- setdiff(names(A$extra), names(B$extra))
  ok <- length(keep) == 0 && length(dk) == 0 && identical(names(ja), names(jb)) && identical(names(A), names(B)) && all(extra_added %in% ign) && length(extra_removed) == 0 &&
        identical(A$data_md5, B$data_md5) && identical(A$method_seed, B$method_seed) && identical(A$selected, B$selected) && identical(A$extra$hpm, B$extra$hpm) && identical(A$extra$log_Z, B$extra$log_Z)
  cat(sprintf("%-8s rep %3d  %s | non-volatile rds diffs %d, json diffs %d | volatile diffs %d | extra added: %s\n", s, r,
      if (ok) "IDENTICAL" else "*** DIFFERENT ***", length(keep), length(dk), length(d) - length(keep), paste(extra_added, collapse = ",")))
  if (length(keep)) print(keep); if (length(dk)) print(dk)
  allok <- allok && ok
}
cat("OVERALL:", if (allok) "PASS" else "FAIL", " (", nrow(pairs), "fits)\n"); quit(status = if (allok) 0 else 1)
