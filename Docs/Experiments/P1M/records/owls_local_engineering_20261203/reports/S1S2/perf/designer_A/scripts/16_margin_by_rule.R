# 16_margin_by_rule.R -- TH-CHECKS E1 margin (../../theory_checks/p1_per_fit.tsv, all 13,600 fits) against the three reported-model
# rules of out/15_rules_per_fit.tsv (R0 pooled-PIP MPM, R1 HPM, R2 list-PIP MPM). Stored tables only, no fit, no data regeneration.
# Usage: Rscript 16_margin_by_rule.R <designer_A dir>
D <- commandArgs(TRUE)[1]
P <- read.delim(file.path(D, "../../theory_checks/p1_per_fit.tsv")); R <- read.delim(file.path(D, "out/15_rules_per_fit.tsv"))
X <- merge(P[, c("setting_id", "rep", "suite", "n", "p", "rho", "snr", "nu", "beta_type", "ratio_min_t2_price", "gt2price", "margin_mpm", "margin_hpm", "pi_S0")], R)
for (k in 0:2) X[[paste0("e", k)]] <- X[[paste0("tp", k)]] == X$s0 & X[[paste0("fp", k)]] == 0
X$str <- with(X, ifelse(suite == 1, ifelse(snr >= 2, "S1 SNR 2-3", "S1 SNR <=1"), ifelse(nu > 5, "S2 nu 6", ifelse(nu > 3, "S2 nu 3.52", "S2 nu <=2.07"))))
X$bin <- cut(X$ratio_min_t2_price, c(-Inf, 1, 2, 3, 5, Inf), labels = c("<=1", "1-2", "2-3", "3-5", ">5"))
sink(file.path(D, "out/16_margin_by_rule.txt"))
cat("fits:", nrow(X), "\n\n== exact recovery by rule, given the Theory predictor (min t2 > 2 x price) ==\n")
f <- function(x, lab) cat(sprintf("%-34s n %5d | pred yes %5d: R0 %4d R1 %4d R2 %4d (%.3f %.3f %.3f) | pred no %5d: R0 %3d R1 %3d R2 %3d\n", lab, nrow(x), sum(x$gt2price),
  sum(x$e0 & x$gt2price), sum(x$e1 & x$gt2price), sum(x$e2 & x$gt2price), mean(x$e0[x$gt2price]), mean(x$e1[x$gt2price]), mean(x$e2[x$gt2price]),
  sum(!x$gt2price), sum(x$e0 & !x$gt2price), sum(x$e1 & !x$gt2price), sum(x$e2 & !x$gt2price)))
f(X, "all"); f(X[X$suite == 1, ], "S1"); f(X[X$suite == 2, ], "S2")
for (s in c("S1 SNR 2-3", "S2 nu 6", "S2 nu 3.52", "S1 SNR <=1", "S2 nu <=2.07")) f(X[X$str == s, ], s)
for (s in c("S2 nu 6", "S2 nu 3.52")) { for (nn in c(50, 100)) f(X[X$str == s & X$n == nn & (X$beta_type == 1 | X$rho == 0), ], sprintf("%s n=%d bt1|rho0", s, nn))
  f(X[X$str == s & X$beta_type == 2 & X$rho > 0, ], paste(s, "bt2 rho>0")) }
cat("\n== exact recovery by rule and ratio bin (min t2 / price) ==\n")
for (s in c("S1 SNR 2-3", "S2 nu 6", "S2 nu 3.52")) { x <- X[X$str == s, ]
  a <- aggregate(cbind(fits = 1, R0 = e0, R1 = e1, R2 = e2) ~ bin, x, sum); cat("\n", s, "\n"); print(a, row.names = FALSE) }
cat("\n== median ratio by stratum ==\n"); print(aggregate(ratio_min_t2_price ~ str, X, function(v) round(quantile(v, c(.1, .5, .9)), 2)))
sink()
