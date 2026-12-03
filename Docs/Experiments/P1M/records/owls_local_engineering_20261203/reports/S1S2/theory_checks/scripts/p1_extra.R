# p1_extra.R -- extra summaries quoted in P1.md (threshold scan, within-setting association, bt1 vs bt2 margins, eigen floors, E3). Prints; writes p1_extra_*.tsv
TC <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/theory_checks"; options(width = 230)
D <- read.delim(file.path(TC, "p1_per_fit.tsv"), colClasses = c(beta_type = "character", setting_id = "character")); D$bt <- ifelse(D$suite == 1, "griffin", D$beta_type)
auc <- function(score, y) { r <- rank(score); n1 <- sum(y); n0 <- sum(!y); (sum(r[y]) - n1 * (n1 + 1) / 2) / (n1 * n0) }
cat("== threshold scan: exact ~ (min t2 / price > c); accuracy / Youden J\n")
sc <- do.call(rbind, lapply(c(0.5, 1, 1.5, 2, 3, 4, 6), function(cc) do.call(rbind, lapply(list(all = D, S1 = D[D$suite == 1, ], S2 = D[D$suite == 2, ], S2bt1 = D[D$bt == "1", ], S2bt2 = D[D$bt == "2", ]), function(g) {
  a <- g$ratio_min_t2_price > cc; y <- g$success; data.frame(c = cc, acc = mean(a == y), sens = mean(a[y]), spec = mean(!a[!y]), ppv = if (any(a)) mean(y[a]) else NA)
})) |> (\(z) cbind(group = rownames(z), z))()))
rownames(sc) <- NULL; print(sc[sc$c %in% c(1, 2, 4), ], digits = 3); write.table(sc, file.path(TC, "p1_extra_threshold_scan.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
cat("\n== AUC of log(min t2/price) and of margin_mpm (neg) for exact recovery\n")
for (g in c("all", "S1", "S2", "bt1", "bt2")) { h <- switch(g, all = D, S1 = D[D$suite == 1, ], S2 = D[D$suite == 2, ], bt1 = D[D$bt == "1", ], bt2 = D[D$bt == "2", ])
  cat(sprintf("%-4s AUC min_t2/price = %.3f  AUC -margin_hpm... margin_rival(neg)= %.3f\n", g, auc(h$ratio_min_t2_price, h$success), auc(-h$margin_rival, h$success))) }
cat("\n== within-setting association (settings where predictor is mixed: 0 < share < 1 and 0 < exact < 1)\n")
sp <- split(D, D$setting_id); mix <- Filter(function(g) mean(g$gt2price) > 0 & mean(g$gt2price) < 1, sp)
cat("settings with mixed predictor:", length(mix), "of", length(sp), "; fits:", sum(vapply(mix, nrow, 1L)), "\n")
M <- do.call(rbind, lapply(mix, function(g) c(a = sum(g$gt2price & g$success), b = sum(g$gt2price & !g$success), c = sum(!g$gt2price & g$success), d = sum(!g$gt2price & !g$success), n = nrow(g))))
tot <- colSums(M); print(tot); cat("pooled within-mixed-setting: exact | pred yes =", tot["a"] / (tot["a"] + tot["b"]), " exact | pred no =", tot["c"] / (tot["c"] + tot["d"]), "\n")
mh <- sum(M[, "a"] * M[, "d"] / M[, "n"]) / sum(M[, "b"] * M[, "c"] / M[, "n"]); cat("Mantel-Haenszel common odds ratio over mixed settings:", mh, "\n")
cat("\n== E1(c) bt1 vs bt2 (S2): among failures, median margins; by rho x nu, n=100 and n=50\n")
F <- D[D$suite == 2, ]
agg <- do.call(rbind, lapply(split(F, list(F$n, F$rho, F$nu, F$bt), drop = TRUE), function(g) data.frame(n = g$n[1], rho = g$rho[1], nu = g$nu[1], bt = g$bt[1], exact = mean(g$success), n_fail = sum(!g$success),
  med_min_t2 = median(g$min_t2), med_min_t2_pop = median(g$min_t2_pop), med_margin_mpm_fail = if (any(!g$success)) median(g$margin_mpm[!g$success]) else NA, med_margin_hpm_fail = if (any(!g$success)) median(g$margin_hpm[!g$success]) else NA,
  med_margin_rival_fail = if (any(!g$success)) median(g$margin_rival[!g$success], na.rm = TRUE) else NA, med_size_mpm_fail = if (any(!g$success)) median(g$size_mpm[!g$success]) else NA, s0 = g$s0[1])))
rownames(agg) <- NULL; write.table(agg, file.path(TC, "p1_extra_bt_margin.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
w <- merge(agg[agg$bt == "1", ], agg[agg$bt == "2", ], by = c("n", "rho", "nu"), suffixes = c(".bt1", ".bt2"))
print(w[w$nu %in% c(0.71, 2.07, 6), c("n", "rho", "nu", "exact.bt1", "exact.bt2", "med_min_t2_pop.bt1", "med_min_t2_pop.bt2", "med_min_t2.bt1", "med_min_t2.bt2", "med_margin_mpm_fail.bt1", "med_margin_mpm_fail.bt2", "med_margin_rival_fail.bt1", "med_margin_rival_fail.bt2")], digits = 3)
cat("\nOverall (S2 failures only): median margin_mpm by bt and rho\n"); print(aggregate(margin_mpm ~ bt + rho, F[!F$success, ], median), digits = 3)
cat("S2 failures: median(margin_mpm), share margin_mpm>0 by bt:\n"); print(aggregate(cbind(margin_mpm, margin_mpm > 0) ~ bt, F[!F$success, ], median), digits = 3)
cat("\n== 'margin vs price': margin_mpm * log(n) / price among failures (median), by suite/bt\n")
D$mrg_price <- D$margin_mpm * log(D$n) / D$price; print(aggregate(mrg_price ~ bt, D[!D$success, ], median), digits = 3)
print(aggregate(cbind(margin_mpm, margin_hpm, margin_rival) ~ bt + failure_type, D[D$failure_type != "none", ], median), digits = 3)
cat("\n== E2 eigen floors by suite/n/rho\n")
D$g <- paste0("S", D$suite, " n=", D$n, " rho=", D$rho)
e2 <- do.call(rbind, lapply(split(D, D$g), function(g) data.frame(group = g$g[1], s0 = g$s0[1], med_size_T = median(g$size_T), share_T_ge_n = mean(g$size_T >= g$n), med_lmin_T = median(g$lmin_T), q10_lmin_T = quantile(g$lmin_T, .1), min_lmin_T = min(g$lmin_T),
  med_lmin_S0 = median(g$lmin_S0), pop_floor = (1 - g$rho[1]) / (1 + g$rho[1]), m1 = g$m1[1], med_greedy_m1 = median(g$lmin_greedy_m1), min_greedy_m1 = min(g$lmin_greedy_m1), m2 = g$m2[1], med_greedy_m2 = median(g$lmin_greedy_m2), min_greedy_m2 = min(g$lmin_greedy_m2), n_cap = g$n[1] - 1)))
rownames(e2) <- NULL; print(e2, digits = 3); write.table(e2, file.path(TC, "p1_extra_eigen_floors.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
cat("\n== E3: (1-pi)/sqrt(log n/n), medians\n")
print(aggregate(pi_ratio ~ suite + n + p + snr, D[D$suite == 1, ], median), digits = 3)
D$bin <- cut(D$pi_S0, c(-Inf, 0, 0.1, 0.5, 0.9, 1)); print(table(D$suite, D$bin))
cat("pi_S0 among exact recoveries (S1/S2): "); print(tapply(D$pi_S0[D$success], D$suite[D$success], summary))
cat("pi_ratio among exact recoveries by suite/n:\n"); print(aggregate(pi_ratio ~ suite + n, D[D$success, ], median), digits = 3)
cat("S2 exact: pi_ratio by n,rho,bt (median, n fits)\n"); print(aggregate(pi_ratio ~ n + rho + bt, D[D$success & D$suite == 2, ], function(x) c(med = median(x), n = length(x))), digits = 3)
