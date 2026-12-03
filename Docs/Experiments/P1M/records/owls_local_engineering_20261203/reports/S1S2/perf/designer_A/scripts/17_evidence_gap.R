# 17_evidence_gap.R -- stored records only, all 13,600 SMC-BVS fits. The fits where the SMC evidence log Zhat is below the list
# sum log_Z_list (a deterministic lower bound on Z): is it a bug, an estimator property, or an artifact of the bound?
# Per fit: gap = log_Z_list - log_Z; the same per island; duplicates and F order in the stored top-50; LS0 flags; tier; stage table.
# Usage: Rscript 17_evidence_gap.R <designer_A dir> <cores>
suppressMessages(library(parallel))
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; a <- commandArgs(TRUE); D <- a[1]; nc <- as.integer(a[2])
files <- sort(Sys.glob(file.path(E, "runs/S1S2/smcbvs/S*/rep_*.rds")))
lse <- function(x) max(x) + log(sum(exp(x - max(x))))
one <- function(f) { r <- readRDS(f); e <- r$extra; tm <- e$top_models; fl <- e$flags; lz <- as.numeric(e$log_Z_r); S0 <- as.integer(r$support)
  st <- e$stage_table; fin <- if (!is.null(st)) st[st$phase == "final_bridge", , drop = FALSE] else NULL
  # final run: per island, the largest single log increment and the stage (phi) where it happens; min ESS/N
  big <- if (!is.null(fin) && nrow(fin)) { o <- which.max(fin$log_increment); c(fin$log_increment[o], fin$phi[o], min(fin$ess_over_N, na.rm = TRUE), length(unique(fin$stage))) } else rep(NA, 4)
  key0 <- paste(sort(S0), collapse = ",")
  data.frame(setting_id = basename(dirname(f)), rep = r$rep, n = r$n, p = r$p, s0 = length(S0), tier = e$tier, N = e$N_particles[1],
    log_Z = e$log_Z, log_Z_list = e$log_Z_list %||% NA, lz_min = min(lz), lz_max = max(lz), n_isl = length(lz),
    isl_low1 = sum((e$log_Z_list %||% NA) - lz > 1), isl_high = sum(lz - (e$log_Z_list %||% NA) > 0),
    hpm_F = e$hpm_F, top50_lse = if (NROW(tm)) lse(tm$F) else NA, top50_dup = if (NROW(tm)) anyDuplicated(tm$model) > 0 else NA,
    top_w = if (NROW(tm)) tm$weight_list[1] else NA, hpm_size = length(e$hpm), hpm_is_S0 = setequal(as.integer(e$hpm), S0),
    S0_in_top50 = if (NROW(tm)) key0 %in% vapply(strsplit(tm$model, ","), function(v) paste(sort(as.integer(v)), collapse = ","), "") else NA,
    store_n = e$top_store_n %||% NA, store_full = isTRUE(e$top_store_full),
    ls0_improved = isTRUE(fl$ls0_improved), ls0_hpm_changed = isTRUE(fl$ls0_hpm_changed), E2 = isTRUE(fl$E2), E1 = isTRUE(fl$E1), E3 = isTRUE(fl$E3),
    low_ess = isTRUE(fl$low_empirical_ESS), escalated = isTRUE(fl$escalated), eflag_any = isTRUE(r$eflag_any),
    mpm_exact = isTRUE(r$success), max_inc = big[1], phi_max_inc = big[2], min_ess_frac = big[3], n_stage = big[4]) }
`%||%` <- function(a, b) if (is.null(a) || length(a) == 0) b else a
R <- do.call(rbind, mclapply(files, function(f) tryCatch(one(f), error = function(e) NULL), mc.cores = nc))
R$gap <- R$log_Z_list - R$log_Z; R$gap_best <- R$log_Z_list - R$lz_max; R$single <- R$hpm_F - R$log_Z
id <- as.integer(sub("S[12]_", "", R$setting_id)); s1 <- substr(R$setting_id, 1, 2) == "S1"; nu <- ifelse(s1, NA, ((id - 1) %% 10) + 1)
R$str <- ifelse(s1, ifelse(((id - 1) %% 4) >= 2, "S1 SNR 2-3", "S1 SNR <=1"), paste0("S2 n", R$n, ifelse(nu == 10, " nu 6", ifelse(nu == 9, " nu 3.52", " nu <=2.07"))))
write.table(R, file.path(D, "out/17_evidence_gap_per_fit.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
sink(file.path(D, "out/17_evidence_gap.txt"))
cat("fits read:", nrow(R), " with a list sum:", sum(!is.na(R$gap)), "\n")
cat("\n== (1) is the bound on the same scale? gap = log_Z_list - log_Z, quantiles by stratum ==\n")
print(do.call(rbind, lapply(split(R, R$str), function(x) c(n = nrow(x), round(quantile(x$gap, c(.01, .1, .5, .9, .99, 1), na.rm = TRUE), 3), gt1 = sum(x$gap > 1, na.rm = TRUE), gt0 = sum(x$gap > 0, na.rm = TRUE)))))
cat("\n== (2) is the bound itself an artifact? ==\n")
cat("top-50 lists with a duplicated model:", sum(R$top50_dup, na.rm = TRUE), "of", sum(!is.na(R$top50_dup)), "\n")
cat("log_Z_list below the sum over its own top 50 (must be 0):", sum(R$log_Z_list < R$top50_lse - 1e-9, na.rm = TRUE), "\n")
cat("fits where ONE stored model alone exceeds the SMC evidence (hpm_F > log_Z):", sum(R$single > 0), "; by more than 1 nat:", sum(R$single > 1), "\n")
G <- R[which(R$gap > 1), ]
cat("among the", nrow(G), "fits with gap > 1: one model alone exceeds log_Z in", sum(G$single > 0), "; by more than 1 nat in", sum(G$single > 1), "\n")
cat("\n== (3) the", nrow(G), "fits with gap > 1 ==\n"); print(table(G$str)); cat("\ngap quantiles:\n"); print(round(quantile(G$gap, c(0, .25, .5, .75, .9, 1)), 2))
cat("\nislands below the bound by > 1 nat (of 4):\n"); print(table(G$isl_low1)); cat("islands above the bound:\n"); print(table(G$isl_high))
cat("gap of the BEST island > 1:", sum(G$gap_best > 1), "; best island within 1 nat of the bound or above:", sum(G$gap_best <= 1), "\n")
cat("tier:\n"); print(table(tier = G$tier)); cat("flags among them: E2", sum(G$E2), " E1", sum(G$E1), " E3", sum(G$E3), " low_ESS", sum(G$low_ess), " any E flag", sum(G$eflag_any), " ls0_improved", sum(G$ls0_improved), " ls0_hpm_changed", sum(G$ls0_hpm_changed), "\n")
cat("HPM = S0:", sum(G$hpm_is_S0), " MPM = S0:", sum(G$mpm_exact), " top list weight of the HPM (median):", round(median(G$top_w), 3), " median HPM size:", median(G$hpm_size), " median s0:", median(G$s0), "\n")
cat("\n== (4) same stratum, gap > 1 against gap <= 1 ==\n")
for (s in c("S2 n100 nu 6", "S2 n100 nu 3.52", "S2 n50 nu 6")) { x <- R[R$str == s, ]; x$g <- x$gap > 1
  cat(sprintf("%-16s gap>1: n %3d  HPM=S0 %.2f  MPM=S0 %.2f  top_w %.2f  island range %.2f  tier1 %.2f  ls0_changed %.2f  min ESS/N %.3f  stages %.0f | gap<=1: n %4d  HPM=S0 %.2f  MPM=S0 %.2f  top_w %.2f  island range %.2f  tier1 %.2f  ls0_changed %.2f  min ESS/N %.3f  stages %.0f\n", s,
    sum(x$g), mean(x$hpm_is_S0[x$g]), mean(x$mpm_exact[x$g]), median(x$top_w[x$g]), median((x$lz_max - x$lz_min)[x$g]), mean(x$tier[x$g] >= 1), mean(x$ls0_hpm_changed[x$g]), median(x$min_ess_frac[x$g], na.rm = TRUE), median(x$n_stage[x$g], na.rm = TRUE),
    sum(!x$g), mean(x$hpm_is_S0[!x$g]), mean(x$mpm_exact[!x$g]), median(x$top_w[!x$g]), median((x$lz_max - x$lz_min)[!x$g]), mean(x$tier[!x$g] >= 1), mean(x$ls0_hpm_changed[!x$g]), median(x$min_ess_frac[!x$g], na.rm = TRUE), median(x$n_stage[!x$g], na.rm = TRUE))) }
cat("\n== (5) unbiasedness check: E[Zhat/Z] = 1 and Z >= Z_list, so the mean of Zhat/Z_list over fits must be >= 1 up to noise ==\n")
for (s in sort(unique(R$str))) { x <- R[R$str == s & !is.na(R$gap), ]; v <- exp(-x$gap); b <- replicate(2000, mean(sample(v, replace = TRUE)))
  cat(sprintf("%-18s n %5d  mean Zhat/Z_list %.3f  (bootstrap 95%% %.3f to %.3f)  median %.3f  max %.2f  share < 1/e %.3f\n", s, nrow(x), mean(v), quantile(b, .025), quantile(b, .975), median(v), max(v), mean(v < exp(-1)))) }
sink()
