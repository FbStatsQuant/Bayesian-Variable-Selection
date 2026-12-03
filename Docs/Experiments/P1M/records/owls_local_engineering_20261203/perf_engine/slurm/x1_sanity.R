# x1_sanity.R <records_root> <campaign_runs_root>: sanity of fresh X1 records: json keys == campaign json keys of the same setting; new rds fields present
a <- commandArgs(TRUE); new <- a[1]; old <- a[2]
fs <- list.files(file.path(new, "smcbvs"), pattern = "\\.json$", recursive = TRUE, full.names = TRUE)
bad <- character(); nok <- 0; need <- c("pip_r", "final_models", "max_size_visited", "triggers_by_tier")
for (f in fs) {
  j <- jsonlite::fromJSON(f, simplifyVector = FALSE); st <- j$status
  s <- basename(dirname(f)); ref <- list.files(file.path(old, "smcbvs", s), pattern = "\\.json$", full.names = TRUE)[1]
  jr <- jsonlite::fromJSON(ref, simplifyVector = FALSE); r <- readRDS(sub("json$", "rds", f))
  ok <- identical(st, "ok") && identical(names(j), names(jr)) && identical(names(j$summary), names(jr$summary)) && all(need %in% names(r$extra)) &&
    length(r$extra$final_models) == 4 && is.list(r$extra$triggers_by_tier) && j$rep >= 141 && j$rep <= 200
  if (ok) nok <- nok + 1 else bad <- c(bad, paste(s, basename(f), st))
}
cat("records:", length(fs), " sane:", nok, " not sane:", length(bad), "\n"); if (length(bad)) print(bad)
