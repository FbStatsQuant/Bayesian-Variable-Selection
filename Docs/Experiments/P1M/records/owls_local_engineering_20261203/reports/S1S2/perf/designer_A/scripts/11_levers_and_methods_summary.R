# 11_levers_and_methods_summary.R -- summaries of out/levers_S{1,2}.tsv (script 10) and out/all_methods_records.tsv (script 09).
# usage: Rscript 11_levers_and_methods_summary.R <D>
options(width = 230); D <- commandArgs(TRUE)[1]
S <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv")[, c("setting_id", "suite", "n", "p", "s0", "rho", "snr", "nu", "beta_type")]
reg <- function(d) with(d, ifelse(suite == 1, ifelse(snr >= 2, "S1 SNR2-3", ifelse(snr == 1, "S1 SNR1", "S1 SNR0.5")),
  ifelse(nu < 1, "S2 nu<=0.71", ifelse(nu < 3, "S2 nu1.22-2.07", paste0("S2 nu", nu, ifelse(beta_type == 2 & rho > 0, " bt2 rho>0", " bt1|rho0"))))))
tf <- function(x) as.character(x) %in% c("TRUE", "True")
sink(file.path(D, "out/11_levers_methods.txt"), split = TRUE)
# ---------------- (a) theory-cheap levers
X <- merge(rbind(read.delim(file.path(D, "out/levers_S1.tsv")), read.delim(file.path(D, "out/levers_S2.tsv"))), S); X$reg <- reg(X)
X$prior <- paste(X$size_prior, X$slab, sep = " | "); for (v in c("A_exact", "B_exact", "orc_exact", "v3_hpm_exact")) X[[v]] <- tf(X[[v]])
X$A_FP <- X$A_k - X$A_TP; X$A_ham <- X$A_FP + (X$s0 - X$A_TP)
cat("== (a) THEORY-CHEAP LEVERS, reps 1-100. A+ = local-search proxy (starts: empty, v3 HPM, v3 MPM, BAS/ASI/SuSiE models); B = A+ plus a start at S0 (upper bound)\n")
a <- aggregate(cbind(A_exact, B_exact, A_FP, A_ham) ~ prior + suite, X, function(z) if (all(z %in% 0:1)) sum(z) else round(mean(z), 3))
w <- reshape(a, idvar = "prior", timevar = "suite", direction = "wide"); print(w, row.names = FALSE)
cat("\n-- by regime: exact under proxy A+ / B\n")
for (r in c("S1 SNR1", "S1 SNR2-3", "S2 nu<=0.71", "S2 nu1.22-2.07", "S2 nu3.52 bt1|rho0", "S2 nu3.52 bt2 rho>0", "S2 nu6 bt1|rho0", "S2 nu6 bt2 rho>0")) { d <- X[X$reg == r, ]
  g <- aggregate(cbind(A_exact, B_exact, A_FP, A_ham) ~ prior, d, function(z) if (all(z %in% 0:1)) sum(z) else round(mean(z), 2))
  cat(sprintf("%s (fits %d, oracle %d, v3 HPM %d)\n", r, nrow(d) / 8, sum(d$orc_exact) / 8, sum(d$v3_hpm_exact) / 8)); print(g, row.names = FALSE) }
# ---------------- (b) search check with the benchmarks' models
B <- X[X$prior == "BB(1,p) | g=n", ]; fm <- grep("^Feng_minus_hpm_", names(B), value = TRUE)
cat("\n== (b) benchmark-selected models scored with the exact engine posterior: F(model) - F(v3 HPM) > 1e-6 (a model our sampler never scored that beats its HPM)\n")
print(sapply(fm, function(v) c(scored = sum(is.finite(B[[v]])), beats_hpm = sum(B[[v]] > 1e-6, na.rm = TRUE), equals_hpm = sum(abs(B[[v]]) <= 1e-6, na.rm = TRUE))))
bb <- B[rowSums(sapply(fm, function(v) B[[v]] > 1e-6), na.rm = TRUE) > 0, c("setting_id", "rep", fm)]; if (nrow(bb)) print(bb, row.names = FALSE, digits = 4)
# ---------------- (c) all methods on every regime
A <- read.delim(file.path(D, "out/all_methods_records.tsv"), quote = ""); A <- merge(A, S); A$reg <- reg(A); A$ok <- A$status == "ok"
R <- read.delim(file.path(D, "out/rules_per_fit.tsv")); cat("\nrules_per_fit columns:", names(R), "\n")
A$ham <- A$FP + A$FN; A$F1 <- ifelse(2 * A$TP + A$FP + A$FN > 0, 2 * A$TP / (2 * A$TP + A$FP + A$FN), 0); A$exact <- tf(A$success)
O <- B[, c("setting_id", "rep", "orc_exact")]; A <- merge(A, O, all.x = TRUE)
cat("\n== (c) all methods, reps 1-100 (ASI: S1 1-100, S2 1-25). Failed fits are counted as not exact and left out of the means\n")
m <- aggregate(cbind(fits = 1, ok, exact = exact & ok) ~ method + reg, A, sum)
mm <- aggregate(cbind(ham, F1, TP, FP, runtime_sec) ~ method + reg, A[A$ok, ], function(z) round(mean(z), 3)); md <- aggregate(runtime_sec ~ method + reg, A[A$ok, ], median); names(md)[3] <- "rt_med"
m <- merge(merge(m, mm), md); m <- m[order(m$reg, -m$exact), ]; print(m, row.names = FALSE)
cat("\n-- exact recovery inside the oracle-recoverable data sets (orc_exact), by regime\n")
print(aggregate(cbind(fits = 1, exact = exact & ok) ~ method + reg, A[A$orc_exact %in% TRUE, ], sum))
cat("\n-- same 25 reps as ASI in S2 (reps 1-25), feasible regimes\n")
d <- A[A$suite == 2 & A$rep <= 25 & A$nu > 3, ]; g <- merge(aggregate(cbind(fits = 1, exact = exact & ok) ~ method + reg, d, sum), aggregate(cbind(ham, F1, TP, FP) ~ method + reg, d[d$ok, ], function(z) round(mean(z), 3))); print(g[order(g$reg, -g$exact), ], row.names = FALSE)
cat("\n-- S2 nu>=3.52 by n (reps 1-100; ASI reps 1-25)\n"); d <- A[A$suite == 2 & A$nu > 3, ]; d$cell <- paste0("n", d$n, " nu", d$nu)
g <- merge(aggregate(cbind(fits = 1, exact = exact & ok) ~ method + cell, d, sum), aggregate(cbind(ham, F1, TP, FP) ~ method + cell, d[d$ok, ], function(z) round(mean(z), 3))); print(g[order(g$cell, -g$exact), ], row.names = FALSE)
cat("\n-- runtime (s) by suite and p/n: median and 95th centile\n"); A$cls <- paste0("S", A$suite, " n", A$n, " p", A$p)
print(aggregate(runtime_sec ~ method + cls, A[A$ok, ], function(z) paste(round(quantile(z, c(.5, .95))), collapse = " / ")))
sink()
