# 13_thchecks_rules.R -- (a) TH-CHECKS cache (theory_checks/cache/p1_part_priority.rds, in progress): beta-min margin
# min_t2 / price against the oracle and the HPM outcome; (b) PIP-threshold rules by regime vs BAS/ASI. usage: Rscript 13_thchecks_rules.R <D>
options(width = 230); D <- commandArgs(TRUE)[1]; E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
S <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv")[, c("setting_id", "suite", "rho", "snr", "nu", "beta_type")]
reg <- function(d) with(d, ifelse(suite == 1, ifelse(snr >= 2, "S1 SNR2-3", ifelse(snr == 1, "S1 SNR1", "S1 SNR0.5")),
  ifelse(nu < 1, "S2 nu<=0.71", ifelse(nu < 3, "S2 nu1.22-2.07", paste0("S2 nu", nu, ifelse(beta_type == 2 & rho > 0, " bt2 rho>0", " bt1|rho0"))))))
tf <- function(x) as.character(x) %in% "TRUE"
sink(file.path(D, "out/13_thchecks_rules.txt"), split = TRUE)
T <- merge(readRDS(file.path(E, "reports/S1S2/theory_checks/cache/p1_part_priority.rds"))$D, S); T$reg <- reg(T)
X <- rbind(read.delim(file.path(D, "out/screen_S1.tsv")), read.delim(file.path(D, "out/screen_S2.tsv"))); X <- X[X$size_prior == "BB(1,p)" & X$slab == "g=n", c("setting_id", "rep", "orc_exact", "v3_hpm_exact", "v3_mpm_exact")]
T <- merge(T, X); for (v in c("orc_exact", "v3_hpm_exact", "v3_mpm_exact")) T[[v]] <- tf(T[[v]])
cat("== (a) TH-CHECKS E1 margin (cache in progress:", nrow(T), "fits). ratio = min over S0 of partial t^2 / price, price = log((2p-1-s0)/s0) + 0.5 log(n+1)\n")
print(aggregate(cbind(fits = 1, oracle = orc_exact, hpm = v3_hpm_exact, ratio_gt1 = ratio_min_t2_price > 1, ratio_gt2 = ratio_min_t2_price > 2) ~ reg, T, sum))
print(aggregate(cbind(ratio_min_t2_price, price, min_t2, margin_hpm) ~ reg, T, function(z) round(median(z, na.rm = TRUE), 2)))
T$bin <- cut(T$ratio_min_t2_price, c(-Inf, 0.5, 1, 1.5, 2, 3, 5, Inf)); cat("\n-- outcome by margin bin (all cached fits; S1 and S2 separately)\n")
print(aggregate(cbind(fits = 1, oracle = orc_exact, hpm = v3_hpm_exact, mpm = v3_mpm_exact) ~ bin + suite, T, sum))
# ---------------- (b) rules by regime
R <- merge(read.delim(file.path(D, "out/rules_per_fit.tsv")), read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv")[, c("setting_id", "suite", "rho", "snr", "nu", "beta_type")]); R$reg <- reg(R)
R$FN <- R$s0 - R$TP; R$ham <- R$FP + R$FN; R$exact <- R$ham == 0; R$F1 <- ifelse(2 * R$TP + R$FP + R$FN > 0, 2 * R$TP / (2 * R$TP + R$FP + R$FN), 0)
cat("\n== (b) SMC-BVS rules by regime, reps 1-100: exact / mean Hamming / F1 / TP / FP\n")
for (r in c("S1 SNR1", "S1 SNR2-3", "S2 nu3.52 bt1|rho0", "S2 nu3.52 bt2 rho>0", "S2 nu6 bt1|rho0", "S2 nu6 bt2 rho>0")) { d <- R[R$reg == r & R$rule %in% c("pip>0.50", "pip>0.40", "pip>0.30", "pip>0.20", "pip>0.10", "hpm", "hpm_or_mpm"), ]
  g <- merge(aggregate(exact ~ rule, d, sum), aggregate(cbind(ham, F1, TP, FP) ~ rule, d, function(z) round(mean(z), 3))); cat(r, "\n"); print(g, row.names = FALSE) }
sink()
