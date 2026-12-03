# 23_failure_decomposition.R -- remaining failures in the feasible cells by d = F(S0) - F(HPM) (Opus v4, change 7).
# Stored campaign records (reps 1-100). d >= 0: the best stored model is S0 (a selection or weighting loss);
# -1 < d < 0: near-tie; d <= -1: the posterior prefers another model. Also the direction of the HPM's error.
# Usage: Rscript 23_failure_decomposition.R <cores>
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; nc <- as.integer(commandArgs(TRUE)[1])
S <- read.delim(file.path(E, "perf_engine/harness_pilot/specs/settings.tsv"))
keep <- S$setting_id[(S$suite == 1 & S$snr >= 2) | (S$suite == 2 & S$nu > 3)]
f <- unlist(lapply(keep, function(s) sort(Sys.glob(file.path(E, "runs/S1S2/smcbvs", s, "rep_*.rds")))))
one <- function(x) { r <- readRDS(x); S0 <- as.integer(r$support); h <- as.integer(r$extra$hpm); sel <- as.integer(r$selected)
  data.frame(setting_id = r$setting_id, rep = r$rep, ex0 = setequal(sel, S0), exh = setequal(h, S0),
    d = r$diag_post$logpost_S0 - r$diag_post$logpost_hpm, h_miss = sum(!S0 %in% h), h_fp = sum(!h %in% S0), m_miss = sum(!S0 %in% sel), m_fp = sum(!sel %in% S0)) }
R <- do.call(rbind, parallel::mclapply(f, one, mc.cores = nc)); R <- merge(R, S[, c("setting_id", "suite", "n", "p", "snr", "nu", "beta_type")])
R$stratum <- with(R, ifelse(suite == 1, sprintf("strong S1 p=%d", p), sprintf("S2 nu=%s bt%s", nu, ifelse(nu > 5, beta_type, "all"))))
write.table(R, file.path(E, "reports/S1S2/perf/designer_A/out/23_failure_decomposition_per_fit.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
tab <- function(x) { fl <- x[!x$ex0, ]
  cat(sprintf("%-22s fits %5d | R0 exact %4d | failures %4d: d >= 0 %4d | -1 < d < 0 %4d | d <= -1 %4d (d <= -3 %4d) || among failures with d < 0: HPM only misses %4d, only adds %4d, both %4d\n",
    x$stratum[1], nrow(x), sum(x$ex0), nrow(fl), sum(fl$d >= -1e-9), sum(fl$d < -1e-9 & fl$d > -1), sum(fl$d <= -1), sum(fl$d <= -3),
    sum(fl$d < -1e-9 & fl$h_miss > 0 & fl$h_fp == 0), sum(fl$d < -1e-9 & fl$h_miss == 0 & fl$h_fp > 0), sum(fl$d < -1e-9 & fl$h_miss > 0 & fl$h_fp > 0))) }
for (s in sort(unique(R$stratum))) tab(R[R$stratum == s, ])
x <- R[R$suite == 1, ]; x$stratum <- "strong S1 all"; tab(x); x <- R[R$suite == 2 & R$nu > 5, ]; x$stratum <- "S2 nu=6 all"; tab(x)
cat("\nS2 nu=6 beta-type 1 by n: d >= 0 failures:", with(R[R$suite == 2 & R$nu > 5 & R$beta_type == 1 & !R$ex0 & R$d >= -1e-9, ], paste(names(table(n)), table(n), collapse = ", ")), "\n")
