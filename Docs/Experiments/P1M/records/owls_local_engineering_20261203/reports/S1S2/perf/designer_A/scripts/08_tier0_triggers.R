# 08_tier0_triggers.R -- stored records only. The records keep the calibration triggers of the LAST tier only, so for
# escalated fits the tier-0 triggers are partly reconstructed from the stage table: grid_unconverged (tier-0 rebuild
# iterations == ell) and E2 (SD over the 4 diagnostic islands of the final cum_log_Z, last tier-0 iteration, > 1 nat).
# E1, E3, forced pilot steps and local_limit at tier 0 are NOT recoverable. Usage: Rscript 08_tier0_triggers.R <D> <ncores>
suppressMessages(library(parallel)); options(width = 200)
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; a <- commandArgs(TRUE); D <- a[1]; nc <- as.integer(a[2])
T <- read.delim(file.path(D, "out/fit_table.tsv")); T <- T[T$escalated == 1, ]
one <- function(i) { r <- readRDS(sprintf("%s/runs/S1S2/smcbvs/%s/rep_%03d.rds", E, T$setting_id[i], T$rep[i])); st <- r$extra$stage_table
  dg <- st[st$phase == "diag" & st$tier == 0, ]; it <- sort(unique(dg$iter)); sds <- vapply(it, function(k) { d <- dg[dg$iter == k, ]; sd(tapply(seq_len(nrow(d)), d$island, function(ix) d$cum_log_Z[ix][which.max(d$stage[ix])])) }, 0)
  data.frame(setting_id = T$setting_id[i], rep = T$rep[i], it0 = length(it), ell = r$extra$budgets$ell, sd_last = if (length(sds)) sds[length(sds)] else NA, sd_max = if (length(sds)) max(sds) else NA) }
R <- do.call(rbind, mclapply(seq_len(nrow(T)), function(i) tryCatch(one(i), error = function(e) NULL), mc.cores = nc))
X <- merge(T, R); X$unconv0 <- X$it0 >= X$ell; X$E2_0 <- X$sd_last > 1; X$only_unconv <- X$unconv0 & !(X$E2_0 %in% TRUE)
sink(file.path(D, "out/08_tier0_triggers.txt"), split = TRUE)
cat("== escalated fits: reconstructed tier-0 triggers (grid_unconverged, E2 on the last diagnostic iteration) ==\n")
g <- aggregate(cbind(esc = 1, unconv0 = unconv0, E2_0 = E2_0 %in% TRUE, unconv_no_E2 = only_unconv, neither = !unconv0 & !(E2_0 %in% TRUE), coreh_esc = total / 3600, coreh_unconv_no_E2 = only_unconv * total / 3600) ~ grp, X, function(z) round(sum(z), 1))
print(g); cat("\ntotals:"); print(colSums(g[, -1])); sink()
write.table(X[, c("setting_id", "rep", "it0", "ell", "sd_last", "sd_max", "unconv0", "E2_0")], file.path(D, "out/tier0_triggers.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
