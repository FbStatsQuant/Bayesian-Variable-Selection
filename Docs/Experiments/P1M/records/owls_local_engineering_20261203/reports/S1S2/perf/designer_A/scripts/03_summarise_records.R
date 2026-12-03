# 03_summarise_records.R -- regime summaries from out/*.tsv (stored records only; seeds 1-100 = diagnosis seeds)
D <- commandArgs(TRUE)[1]
S <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv", colClasses = c(setting_id = "character", beta_type = "character"))
R <- read.delim(file.path(D, "out/rules_per_fit.tsv")); T <- read.delim(file.path(D, "out/timing_per_fit.tsv"))
J <- read.delim(file.path(D, "out/smcbvs_records.tsv"), quote = "")
R <- merge(R, S[, c("setting_id", "suite", "n", "p", "rho", "snr", "nu", "beta_type")])
R$FN <- R$s0 - R$TP; R$exact <- R$FP == 0 & R$FN == 0; R$ham <- R$FP + R$FN; R$F1 <- ifelse(R$TP == 0, 0, 2 * R$TP / (2 * R$TP + R$FP + R$FN))
R$regime <- with(R, ifelse(suite == 1, ifelse(snr <= 1, paste0("S1 SNR", snr), "S1 SNR2-3"),
                    ifelse(nu < 1, "S2 nu<=0.71", ifelse(nu < 3, "S2 nu1.22-2.07", paste0("S2 nu", nu, " bt", beta_type, ifelse(rho > 0 & beta_type == "2", " rho>0", ""))))))
agg <- function(d, by) { a <- aggregate(cbind(exact, ham, F1, TP, FP, FN) ~ ., d[, c(by, "exact", "ham", "F1", "TP", "FP", "FN")], mean); n <- aggregate(exact ~ ., d[, c(by, "exact")], length); a$n <- n$exact; a$exact_n <- round(a$exact * a$n); a }
cat("\n== selection rules, by suite (all fits) ==\n")
a <- agg(R, c("suite", "rule")); a <- a[order(a$suite, -a$exact), ]; print(format(a[, c("suite", "rule", "n", "exact_n", "ham", "F1", "TP", "FP", "FN")], digits = 3), row.names = FALSE)
cat("\n== selection rules, by regime ==\n")
a <- agg(R, c("regime", "rule")); keep <- c("pip>0.50", "pip>0.30", "pip>0.20", "pip>0.10", "hpm", "topk_sumpip", "bfdr0.2", "hpm_or_mpm")
a <- a[a$rule %in% keep, ]; a <- a[order(a$regime, match(a$rule, keep)), ]
print(format(a[, c("regime", "rule", "n", "exact_n", "ham", "F1", "TP", "FP")], digits = 3), row.names = FALSE)
write.table(agg(R, c("setting_id", "rule")), file.path(D, "out/rules_by_setting.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
# paired exact: MPM vs HPM
w <- reshape(R[R$rule %in% c("pip>0.50", "hpm"), c("setting_id", "rep", "suite", "rule", "exact", "ham")], idvar = c("setting_id", "rep", "suite"), timevar = "rule", direction = "wide")
cat("\n== MPM vs HPM paired exact (rows MPM, cols HPM) ==\n"); print(table(suite = w$suite, mpm = w[["exact.pip>0.50"]], hpm = w$exact.hpm))
cat("Hamming: HPM better / tie / worse than MPM by suite\n"); print(table(w$suite, sign(w[["ham.pip>0.50"]] - w$ham.hpm)))
# timing
T <- merge(T, S[, c("setting_id", "suite", "n", "p", "rho", "snr", "nu", "beta_type")]); T <- merge(T, J[, c("setting_id", "rep", "success", "failure_type", "escalated", "eflags", "logpost_S0", "logpost_hpm", "logpost_sel", "N", "n_stages")])
T$grp <- with(T, ifelse(suite == 1, paste0("S1 p", p, " SNR", snr), paste0("S2 n", n, ifelse(nu < 1, " nu<1", ifelse(nu < 3, " nu1-2", " nu>=3.5")))))
cat("\n== core-h by group: total, share calibration, share final; escalated; diag iterations ==\n")
g <- do.call(rbind, lapply(split(T, T$grp), function(d) data.frame(grp = d$grp[1], fits = nrow(d), core_h = sum(d$total) / 3600, calib_share = sum(d$calib) / sum(d$total), final_share = sum(d$final) / sum(d$total),
  esc = sum(d$escalated), core_h_esc = sum(d$total[d$escalated == 1]) / 3600, med_sec_esc = median(d$total[d$escalated == 1]), med_sec_noesc = median(d$total[d$escalated == 0]),
  diag_iter_med = median(d$n_diag_iter), diag_iter_max = max(d$n_diag_iter), stages_med = median(d$n_final), success = sum(d$success))))
print(format(g, digits = 3), row.names = FALSE)
cat("\ntotal core-h S1, S2:", tapply(T$total, T$suite, sum) / 3600, " calibration share:", tapply(T$calib, T$suite, sum) / tapply(T$total, T$suite, sum), "\n")
cat("\n== escalation triggers (fits escalated) ==\n"); tr <- unlist(strsplit(T$triggers[T$escalated == 1], "|", fixed = TRUE)); print(sort(table(tr), decreasing = TRUE)); print(table(suite = T$suite, esc = T$escalated))
cat("\n== does escalation change the outcome? success / failure type by escalated ==\n"); print(with(T, table(suite, escalated, failure_type)))
cat("\n== E-flags vs outcome ==\n"); T$ef <- T$eflags != ""; print(with(T, table(suite, ef, failure_type)))
cat("\n== island log Z sd: quantiles by suite and p ==\n"); print(aggregate(logZ_sd ~ suite + p + n, T, function(x) round(quantile(x, c(.5, .9, .99, 1)), 3)))
cat("logZ_sd > 1 by outcome:\n"); print(with(T, table(suite, big = logZ_sd > 1, failure_type)))
cat("\n== search failures: F(S0) - F(HPM) and F(S0)-F(MPM) ==\n"); sf <- T[T$failure_type == "search", ]; print(summary(sf$logpost_S0 - sf$logpost_hpm)); print(summary(sf$logpost_S0 - sf$logpost_sel)); print(table(sf$suite, hpm_is_S0 = abs(sf$logpost_S0 - sf$logpost_hpm) < 1e-8)); print(table(sf$grp))
cat("\n== statistical failures: gap F(S0) - F(HPM) quantiles by regime ==\n")
T$regime <- with(T, ifelse(suite == 1, paste0("S1 SNR", snr), paste0("S2 n", n, " bt", beta_type, " rho", rho, " nu", nu)))
st <- T[T$failure_type == "statistical" & (T$suite == 1 | T$nu >= 2), ]
print(aggregate(I(logpost_S0 - logpost_hpm) ~ regime, st, function(x) round(c(n = length(x), quantile(x, c(.1, .5, .9))), 1)))
write.table(T, file.path(D, "out/fit_table.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
