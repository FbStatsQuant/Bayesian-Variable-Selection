# 14_evidence_vs_price.R -- per data set (out/screen_S{1,2}.tsv, reps 1-100): total evidence for S0 against the empty
# model, lbf(s0, R2_S0) with g = n, against the total BB(1,p) price log C(2p-1, s0). Delta0 = F(S0) - F(empty) (pure
# g-prior form, as in script 04). Also the population value at R2 = nu/(1+nu) for S2. usage: Rscript 14_evidence_vs_price.R <D>
options(width = 200); D <- commandArgs(TRUE)[1]
S <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv")[, c("setting_id", "suite", "rho", "snr", "nu", "beta_type")]
X <- rbind(read.delim(file.path(D, "out/screen_S1.tsv")), read.delim(file.path(D, "out/screen_S2.tsv"))); X <- merge(X[X$size_prior == "BB(1,p)" & X$slab == "g=n", ], S)
lbf <- function(k, R2, n) ((n - k) / 2) * log1p(n) - (n / 2) * log1p(n * (1 - R2))
X$lik <- lbf(X$s0, X$R2_S0, X$n); X$price_size <- lchoose(2 * X$p - 1, X$s0); X$d0 <- X$lik - X$price_size
X$cell <- with(X, ifelse(suite == 1, paste0("S1 n", n, " p", p, " SNR", snr), paste0("S2 n", n, " nu", nu, ifelse(beta_type == 2 & rho > 0, " bt2 rho>0", " bt1|rho0"))))
for (v in c("orc_exact", "v3_hpm_exact")) X[[v]] <- as.character(X[[v]]) == "TRUE"
sink(file.path(D, "out/14_evidence_vs_price.txt"), split = TRUE)
cat("== F(S0) - F(empty) = evidence for S0 (g = n Bayes factor, incl. the slab cost) minus the BB(1,p) size price; cells with nu >= 1.22 or SNR >= 1\n")
d <- X[(X$suite == 1 & X$snr >= 1) | (X$suite == 2 & X$nu > 1), ]
g <- aggregate(cbind(fits = 1, S0_beats_empty = d0 > 0, oracle = orc_exact, hpm = v3_hpm_exact) ~ cell, d, sum)
g <- merge(g, aggregate(cbind(evidence = lik, price = price_size, delta0 = d0, per_var_short = pmax(-d0, 0) / s0) ~ cell, d, function(z) round(median(z), 1))); print(g, row.names = FALSE)
cat("\n-- population values, S2: R2 = nu/(1+nu)\n")
P <- expand.grid(n = c(50, 100), nu = c(1.22, 2.07, 3.52, 6)); P$s0 <- P$n / 10; P$evidence <- round(lbf(P$s0, P$nu / (1 + P$nu), P$n), 1); P$price <- round(lchoose(1999, P$s0), 1); P$delta0 <- P$evidence - P$price
P$nu_break_even <- vapply(seq_len(nrow(P)), function(i) uniroot(function(v) lbf(P$s0[i], v / (1 + v), P$n[i]) - lchoose(1999, P$s0[i]), c(0.1, 100))$root, 0); print(P, row.names = FALSE, digits = 3)
sink()
