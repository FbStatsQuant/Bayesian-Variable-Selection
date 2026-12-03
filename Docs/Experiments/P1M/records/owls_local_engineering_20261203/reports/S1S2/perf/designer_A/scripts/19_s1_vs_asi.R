# 19_s1_vs_asi.R -- stored records only. S1, reps 1-100: ASI against the three SMC-BVS reported-model rules (R0 = MPM,
# R1 = HPM, R2 = list-PIP MPM; out/15_rules_per_fit.tsv), paired by fit; the fits ASI recovers and the MPM does not.
# Usage: Rscript 19_s1_vs_asi.R <designer_A dir> <cores>   (after 15)
suppressMessages(library(parallel)); options(width = 200)
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; a <- commandArgs(TRUE); D <- a[1]; nc <- as.integer(a[2])
R15 <- read.delim(file.path(D, "out/15_rules_per_fit.tsv")); R15 <- R15[substr(R15$setting_id, 1, 2) == "S1", ]
A <- do.call(rbind, mclapply(seq_len(nrow(R15)), function(i) { f <- sprintf("%s/runs/S1S2/asi/%s/rep_%03d.rds", E, R15$setting_id[i], R15$rep[i]); if (!file.exists(f)) return(NULL)
  r <- readRDS(f); sel <- as.integer(r$selected); S0 <- as.integer(r$support); data.frame(setting_id = R15$setting_id[i], rep = R15$rep[i], tpA = sum(sel %in% S0), fpA = sum(!sel %in% S0)) }, mc.cores = nc))
M <- merge(R15, A); id <- as.integer(sub("S1_", "", M$setting_id)); M$snr <- c(0.5, 1, 2, 3)[((id - 1) %% 4) + 1]; M$p <- ifelse(((id - 1) %/% 4) %% 2 == 0, 500, 5000)
ex <- function(tp, fp) tp == M$s0 & fp == 0; ham <- function(tp, fp) (M$s0 - tp) + fp
M$eA <- ex(M$tpA, M$fpA); M$hA <- ham(M$tpA, M$fpA); for (r in 0:2) { M[[paste0("e", r)]] <- ex(M[[paste0("tp", r)]], M[[paste0("fp", r)]]); M[[paste0("h", r)]] <- ham(M[[paste0("tp", r)]], M[[paste0("fp", r)]]) }
FT <- read.delim(file.path(D, "out/fit_table.tsv"))[, c("setting_id", "rep", "logpost_S0", "logpost_hpm", "max_null_pip")]; M <- merge(M, FT)
sink(file.path(D, "out/19_s1_vs_asi.txt"), split = TRUE)
cat("S1 fits paired with ASI:", nrow(M), " exact: ASI", sum(M$eA), " R0", sum(M$e0), " R1", sum(M$e1), " R2", sum(M$e2), "\n")
for (r in 0:2) { e <- M[[paste0("e", r)]]; h <- M[[paste0("h", r)]]
  cat(sprintf("R%d against ASI: exact W/T/L %d/%d/%d ; Hamming W/T/L %d/%d/%d ; mean Hamming %.3f against %.3f\n", r, sum(e & !M$eA), sum(e == M$eA), sum(!e & M$eA), sum(h < M$hA), sum(h == M$hA), sum(h > M$hA), mean(h), mean(M$hA))) }
L <- M[!M$e0 & M$eA, ]; cat("\nfits where ASI is exact and the MPM is not:", nrow(L), "\n"); print(table(p = L$p, snr = L$snr))
cat("HPM exact in", sum(L$e1), "; list-PIP MPM exact in", sum(L$e2), "; MPM error: false positives only", sum(L$tp0 == L$s0 & L$fp0 > 0), ", false negatives only", sum(L$fp0 == 0), ", both", sum(L$fp0 > 0 & L$tp0 < L$s0), "\n")
L$F_hpm_minus_F_S0 <- round(L$logpost_hpm - L$logpost_S0, 2); print(L[, c("setting_id", "rep", "tp0", "fp0", "tp1", "fp1", "tp2", "fp2", "F_hpm_minus_F_S0", "max_null_pip")], row.names = FALSE)
cat("\nby p and SNR: mean FP and FN (MPM against ASI), Hamming wins and losses of the MPM, and what the losses are\n")
print(do.call(rbind, lapply(split(M, list(M$p, M$snr)), function(z) c(n = nrow(z), FP_smc = round(mean(z$fp0), 3), FP_asi = round(mean(z$fpA), 3), FN_smc = round(mean(z$s0 - z$tp0), 3), FN_asi = round(mean(z$s0 - z$tpA), 3),
  ham_W = sum(z$h0 < z$hA), ham_L = sum(z$h0 > z$hA), L_more_FN = sum(z$h0 > z$hA & (z$s0 - z$tp0) > (z$s0 - z$tpA)), L_more_FP = sum(z$h0 > z$hA & z$fp0 > z$fpA)))))
sink()
