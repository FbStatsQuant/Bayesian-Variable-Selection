#!/usr/bin/env Rscript
# bas_s2_failures.R -- S2 bas_mc3 failure census per setting (HQ ruling option A, 2026-11-27): fits memory-killed at 16G
# (rc=137 stubs replaced by the single 64G pass of each batch: _superseded/<pull ts of b<K>m>/), BAS numeric errors and
# BAS computational failures (rc=137 at 64G) in the final records, plus k-hat for ok fits. Read-only on inputs.
suppressMessages(library(jsonlite))
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; R <- file.path(E, "runs/S1S2")
sup <- file.path(R, "_superseded", c(b1 = "20261127T045335Z", b2 = "20261127T051515Z", b3 = "20261127T053526Z"), "bas_mc3")
oom16 <- unlist(lapply(sup, function(d) list.files(d, "^rep_[0-9]+\\.json$", recursive = TRUE)))
oom16 <- data.frame(setting_id = dirname(oom16), rep = as.integer(sub("rep_([0-9]+)\\.json", "\\1", basename(oom16))))
st <- read.delim(file.path("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv"))
st <- st[grepl("^S2_", st$setting_id), ]
rows <- lapply(st$setting_id, function(s) {
  fs <- list.files(file.path(R, "bas_mc3", s), "^rep_[0-9]+\\.json$", full.names = TRUE)
  j <- lapply(fs, function(f) fromJSON(f, simplifyVector = TRUE))
  status <- vapply(j, function(x) as.character(x$status), "")
  k <- vapply(j, function(x) if (identical(x$status, "ok")) length(x$selected) else NA_real_, 0)
  data.frame(setting_id = s, n_records = length(fs), ok = sum(status == "ok"),
             oom16 = sum(oom16$setting_id == s),
             numeric_error = sum(status != "ok" & !grepl("rc=137", status)),
             computational = sum(grepl("rc=137", status)),
             khat_median = median(k, na.rm = TRUE), khat_max = suppressWarnings(max(k, na.rm = TRUE)))
})
d <- merge(st, do.call(rbind, rows), by = "setting_id")
out <- file.path(E, "reports/S1S2/final/bas_mc3_S2_failures")
write.table(d, paste0(out, ".tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
cat("columns:", names(st), "\n")
cat("totals: records", sum(d$n_records), "ok", sum(d$ok), "oom16", sum(d$oom16), "numeric", sum(d$numeric_error), "computational", sum(d$computational), "\n")
print(aggregate(cbind(n_records, ok, oom16, numeric_error, computational) ~ n, d, sum))
