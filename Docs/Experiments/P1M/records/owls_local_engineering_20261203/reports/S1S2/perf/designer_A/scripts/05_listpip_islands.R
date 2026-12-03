# 05_listpip_islands.R -- stored records only. (a) the engine's list-PIP MPM (mpm_list: PIPs renormalised over the top store)
# as a selection rule; (b) where MPM != S0 but HPM == S0: is it island disagreement (log Z spread) or posterior spread?
suppressMessages(library(parallel))
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; a <- commandArgs(TRUE); D <- a[1]; nc <- as.integer(a[2])
T <- read.delim(file.path(D, "out/fit_table.tsv")); T <- T[T$suite == 1 & T$snr >= 1 | T$suite == 2 & T$nu >= 2, ]
one <- function(i) { r <- readRDS(sprintf("%s/runs/S1S2/smcbvs/%s/rep_%03d.rds", E, T$setting_id[i], T$rep[i])); S0 <- as.integer(r$support)
  ml <- as.integer(r$extra$mpm_list); pl <- as.numeric(r$extra$pip_list); pp <- as.numeric(r$pip); lz <- r$extra$log_Z_r
  tm <- r$extra$top_models; w1 <- if (NROW(tm)) tm$weight_list[1] else NA
  data.frame(setting_id = T$setting_id[i], rep = T$rep[i], mpml_exact = identical(sort(ml), S0), mpml_TP = sum(ml %in% S0), mpml_FP = sum(!ml %in% S0),
    maxdiff_pip = if (length(pl) == length(pp)) max(abs(pl - pp)) else NA, logZ_range = diff(range(lz)), logZ_list_minus_logZ = (r$extra$log_Z_list %||% NA) - r$extra$log_Z,
    top_w = w1, store_n = r$extra$top_store_n %||% NA, store_full = isTRUE(r$extra$top_store_full)) }
`%||%` <- function(a, b) if (is.null(a) || length(a) == 0) b else a
R <- do.call(rbind, mclapply(seq_len(nrow(T)), function(i) tryCatch(one(i), error = function(e) NULL), mc.cores = nc))
X <- merge(T, R); X$hpmS0 <- abs(X$logpost_S0 - X$logpost_hpm) < 1e-8
X$grp <- with(X, ifelse(suite == 1, paste0("S1 SNR", snr), paste0("S2 n", n, " nu", nu)))
cat("== exact recovery: MPM (SMC PIPs) vs list-MPM vs HPM ==\n"); print(aggregate(cbind(mpm = success, mpm_list = mpml_exact, hpm = hpmS0) ~ grp, X, sum))
cat("\n== max |pip_list - pip_smc| quantiles; logZ_list - logZ ==\n"); print(aggregate(maxdiff_pip ~ grp, X, function(x) round(quantile(x, c(.5, .9, .99)), 3))); print(aggregate(logZ_list_minus_logZ ~ grp, X, function(x) round(quantile(x, c(.01, .1, .5, .9, .99)), 3)))
cat("\n== HPM = S0 but MPM != S0: island spread ==\n"); L <- X[X$hpmS0 & X$success == 0, ]
print(table(grp = L$grp, logZ_range_gt1 = L$logZ_range > 1)); cat("list-MPM exact among them:", sum(L$mpml_exact), "of", nrow(L), "\n"); print(summary(L$top_w)); print(summary(L$maxdiff_pip))
cat("\n== all high-signal fits: logZ_range > 1 vs outcome ==\n"); print(with(X, table(grp, big = logZ_range > 1, mpm_ok = success)))
cat("\n== big island spread: |pip_list - pip| ==\n"); print(aggregate(maxdiff_pip ~ I(logZ_range > 1) + suite, X, function(x) round(quantile(x, c(.5, .9)), 3)))
write.table(X[, c("setting_id", "rep", "mpml_exact", "mpml_TP", "mpml_FP", "maxdiff_pip", "logZ_range", "logZ_list_minus_logZ", "top_w", "store_n", "store_full")], file.path(D, "out/listpip_per_fit.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
