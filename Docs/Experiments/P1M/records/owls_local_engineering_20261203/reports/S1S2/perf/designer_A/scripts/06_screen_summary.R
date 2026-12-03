# 06_screen_summary.R -- summaries of out/screen_S{1,2}.tsv (diagnosis seeds 1-100; proxies, not claims)
D <- commandArgs(TRUE)[1]; options(width = 250)
S <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv", colClasses = c(setting_id = "character", beta_type = "character"))
X <- rbind(read.delim(file.path(D, "out/screen_S1.tsv")), read.delim(file.path(D, "out/screen_S2.tsv")))
X <- merge(X, S[, c("setting_id", "suite", "rho", "snr", "nu", "beta_type")])
X$regime <- with(X, ifelse(suite == 1, paste0("S1 SNR", snr), paste0("S2 nu", formatC(nu, format = "f", digits = 2), ifelse(beta_type == "2" & rho > 0, paste0(" bt2 rho", rho), " bt1|rho0"))))
X$prior <- paste(X$size_prior, X$slab, sep = " | ")
B <- X[X$prior == "BB(1,p) | g=n", ]
cat("identity check: max |F(S0) recomputed - stored| =", max(abs(B$id_err)), " over", nrow(B), "data sets\n")
cat("\n== (A) ORACLE ceiling vs v3, by regime: n fits; size-oracle best subset == S0; S0 swap-optimal; forward-stepwise(s0)==S0; v3 HPM==S0; v3 MPM==S0; median min|t| in S0 OLS ==\n")
a <- do.call(rbind, lapply(split(B, B$regime), function(d) data.frame(regime = d$regime[1], fits = nrow(d), oracle = sum(d$orc_exact), swapopt = sum(d$S0_swapopt), fwd = sum(d$fs_exact),
  v3_hpm = sum(d$v3_hpm_exact), v3_mpm = sum(d$v3_mpm_exact), oracle_pct = round(100 * mean(d$orc_exact), 1), hpm_pct = round(100 * mean(d$v3_hpm_exact), 1), tmin_med = round(median(d$tmin_S0), 2), oracle_TP = round(mean(d$orc_TP), 2), s0 = d$s0[1])))
print(a, row.names = FALSE)
cat("\nby suite: oracle / v3 HPM / v3 MPM exact: \n"); print(aggregate(cbind(orc_exact, v3_hpm_exact, v3_mpm_exact) ~ suite, B, sum))
cat("S2 by n: \n"); print(aggregate(cbind(orc_exact, v3_hpm_exact, v3_mpm_exact) ~ n + nu, B[B$suite == 2 & B$nu > 1, ], sum))
cat("\noracle-recoverable data sets (orc_exact) that the v3 HPM misses, by regime; and among them S0 is a local mode of the engine posterior / S0 beats the v3 HPM (search miss)\n")
m <- B[B$orc_exact & !B$v3_hpm_exact, ]; print(aggregate(cbind(n_missed = 1, S0_localmode = S0_localmode, S0_beats_hpm = B_exact) ~ regime, m, sum))
cat("\n== (B) SEARCH MISSES under the engine prior (exact engine score): proxy beats the best model the sampler ever scored ==\n")
cat("non-oracle starts (empty / v3 HPM / v3 MPM) gain > 1e-6:", sum(B$eng_gain_A > 1e-6), "   with the S0 start:", sum(B$eng_gain_B > 1e-6), " of", nrow(B), "\n")
print(B[B$eng_gain_B > 1e-6, c("setting_id", "rep", "eng_gain_A", "eng_gain_B", "A_k", "B_k", "v3_hpm_k", "B_exact")], row.names = FALSE)
cat("\n== (C) PRIOR SCREEN: per regime x prior.  B = oracle-assisted proxy (upper bound on alt-HPM == S0); A = non-oracle proxy ==\n")
X$A_FP <- X$A_k - X$A_TP; X$A_ham <- X$s0 - X$A_TP + X$A_FP; X$A_F1 <- ifelse(X$A_TP == 0, 0, 2 * X$A_TP / (X$A_TP + X$A_k + X$s0 - X$A_TP))
X$A_F1 <- ifelse(X$A_TP == 0, 0, 2 * X$A_TP / (2 * X$A_TP + X$A_FP + (X$s0 - X$A_TP)))
pr <- unique(X$prior)
tab <- function(d) do.call(rbind, lapply(pr, function(q) { e <- d[d$prior == q, ]; data.frame(prior = q, fits = nrow(e), B_exact = sum(e$B_exact), A_exact = sum(e$A_exact), S0_localmode = sum(e$S0_localmode),
  A_k = round(mean(e$A_k), 2), A_TP = round(mean(e$A_TP), 2), A_FP = round(mean(e$A_FP), 2), A_ham = round(mean(e$A_ham), 2), A_F1 = round(mean(e$A_F1), 3)) }))
X$big <- with(X, ifelse(suite == 1, paste0("S1 SNR", snr), ifelse(nu < 1, "S2 nu<=0.71 (7,200)", ifelse(nu < 3, "S2 nu 1.22-2.07 (2,400)", paste0("S2 nu", nu, ifelse(beta_type == "2" & rho > 0, " bt2 rho>0", " other"))))))
for (g in sort(unique(X$big))) { cat("\n--", g, "--   [v3 HPM exact", sum(B$v3_hpm_exact[B$regime %in% unique(X$regime[X$big == g])]), ", v3 MPM exact", sum(B$v3_mpm_exact[B$regime %in% unique(X$regime[X$big == g])]), ", oracle", sum(B$orc_exact[B$regime %in% unique(X$regime[X$big == g])]), "]\n"); print(tab(X[X$big == g, ]), row.names = FALSE) }
cat("\n== totals by suite ==\n"); for (s in 1:2) { cat("suite", s, "\n"); print(tab(X[X$suite == s, ]), row.names = FALSE) }
cat("\n== validation of the proxy at the engine prior: A model == v3 HPM? ==\n")
J <- read.delim(file.path(D, "out/smcbvs_records.tsv"), quote = "", colClasses = c(hpm = "character")); B2 <- merge(B, J[, c("setting_id", "rep", "hpm")]); B2$hpm[is.na(B2$hpm)] <- ""; B2$A_model[is.na(B2$A_model)] <- ""
cat("A == v3 HPM in", sum(B2$A_model == B2$hpm), "of", nrow(B2), "; greedy-from-empty alone reaches the A model in", sum(abs(B2$from_empty_F_minus_A) < 1e-9), "\n")
print(table(suite = B2$suite, A_is_hpm = B2$A_model == B2$hpm))
write.table(a, file.path(D, "out/oracle_by_regime.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
