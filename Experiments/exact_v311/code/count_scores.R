# count_scores.R -- how many scores each fit computed. Added after the results were read; not part of the protocol.
#   Rscript count_scores.R --root ROOT --out DIR        writes DIR/scores_computed.csv
# Two counts for each fit, both from fit.rds. A score read from the cache is in neither.
#   final_run : sum(fit$score_counts$fresh), the scores computed by the final run, with the block tables. Calibration is not in it.
#   whole_fit : sum of chol, chol_refactor and qr in fit$numerical_routes, every score computed from start to end.
# Both contain repeats. The cache is emptied when it holds 500p models, and the same model is then computed again; calibration
# and the final run have separate caches. So a count, and its share of all models, is an upper bound on the distinct models.
sd0 <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
source(file.path(sd0, "common.R"))
a <- args_list(); root <- need(a, "root"); out <- need(a, "out")

read_fit <- function(f) {
  x <- readRDS(f); z <- rev(strsplit(f, "/")[[1]]); cal <- x$calibration; r <- x$numerical_routes
  final <- sum(x$score_counts$fresh); tab <- sum(x$score_counts$fresh["table", ])
  whole <- r$chol + r$chol_refactor + r$qr
  # models already known and scored once more: the candidate sets of the grid, and the models handed to the final run
  again <- length(x$frozen$inherited$models) + sum(sapply(cal$tiers, function(t) sum(sapply(t$snapshots, function(s) length(s$models)))))
  # the block tables are scored once but stand in both ledgers
  stopifnot(final == x$cache[["misses"]] + tab, whole == final + sum(cal$ledger$fresh) - tab + again)
  data.frame(arm = z[5], id = z[4], s = z[3], p = x$p, K = x$budgets$K, final_run = final, whole_fit = whole,
             clears_final = x$cache[["clears"]], clears_all = x$cache[["clears"]] + cal$cache[["clears"]])
}
files <- Sys.glob(file.path(root, "fits", "*", "*", "s*", "attempt_*", "fit.rds"))
d <- do.call(rbind, lapply(files, read_fit))
stopifnot(!anyDuplicated(d[c("arm", "id", "s")]))
d$group <- ifelse(d$arm == "main", paste0("main p", d$p), paste("arm", d$arm))
want <- c("main p18" = 500, "main p20" = 500, "arm T" = 100, "arm P" = 100)
stopifnot(setequal(d$group, names(want)), table(d$group)[names(want)] == want)

rows <- list()
for (g in names(want)) for (count in c("final_run", "whole_fit")) {
  z <- d[d$group == g, ]; p <- unique(z$p); K <- unique(z$K); stopifnot(length(p) == 1, length(K) == 1)
  models <- sum(choose(p, 0:K)); v <- z[[count]]; q <- c(median(v), quantile(v, 0.95, names = FALSE), max(v))
  rows[[length(rows) + 1]] <- data.frame(group = g, p = p, K = K, fits = nrow(z), all_models = models, count = count,
    median = q[1], q95 = round(q[2], 1), max = q[3],
    share_median = round(q[1] / models, 4), share_q95 = round(q[2] / models, 4), share_max = round(q[3] / models, 4),
    fits_above_all_models = sum(v > models),
    fits_cache_never_emptied = sum(z[[if (count == "final_run") "clears_final" else "clears_all"]] == 0))
}
res <- do.call(rbind, rows)
write.csv(res, file.path(out, "scores_computed.csv"), row.names = FALSE, quote = FALSE)
print(res)
