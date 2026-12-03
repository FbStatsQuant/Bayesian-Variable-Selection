#!/usr/bin/env Rscript
# bt2_diagnostic.R -- S2 beta-type 2 diagnostic (owner GO via HQ 2026-11-27; LOG-ONLY: reads existing SMC-BVS rds, no fits).
# Settings: beta-type 2 (support = first s, a contiguous block) and, as a control, beta-type 1 (equally spaced), at
# rho in {0.35, 0.7}, all nu, both n. Per rep, from runs/S1S2/smcbvs/<setting>/rep_RRR.rds:
#   failure type (none / statistical / search, harness/diagnostics.R: search = our own score F prefers S0 to the MPM);
#   |S-hat| (MPM) vs s; PIPs of the S0 members and of their adjacent non-S0 neighbours (j-1, j+1 not in S0, within 1..p);
#   logpost(S0) > logpost(MPM) under our posterior (F = log prior + log marginal, engine scorer); rank of S0 among the
#   engine's stored top-50 models by F (exact when S0 is in the list or beats its 50th entry; otherwise ">50");
#   HPM (highest F among visited models) and whether HPM = S0; whether a selected false positive is an S0 neighbour.
#   Rscript bt2_diagnostic.R [--cores 16]
suppressMessages(library(parallel))
args <- commandArgs(TRUE); cores <- if (length(i <- which(args == "--cores"))) as.integer(args[i + 1]) else 16L
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
RUNS <- file.path(E, "runs/S1S2/smcbvs"); OUT <- file.path(E, "reports/S1S2/diagnostics"); dir.create(OUT, FALSE, TRUE)
st <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv")
st <- st[st$suite == 2 & st$rho %in% c(0.35, 0.7), c("setting_id", "n", "p", "s0", "rho", "nu", "beta_type")]
fmt <- function(v) paste(formatC(v, format = "f", digits = 3), collapse = ",")
one <- function(f, s) {
  x <- readRDS(f); dp <- x$diag_post; S0 <- sort(x$support); p <- x$p; sel <- sort(x$selected)
  pip <- x$pip; hpm <- sort(x$summary$hpm)
  nb <- setdiff(sort(unique(c(S0 - 1L, S0 + 1L))), S0); nb <- nb[nb >= 1 & nb <= p]
  tm <- x$extra$top_models; key0 <- paste(S0, collapse = ",")
  lp0 <- dp$logpost_S0; lpm <- dp$logpost_selected; lph <- dp$logpost_hpm
  in_list <- which(vapply(strsplit(tm$model, ","), function(m) identical(sort(as.integer(m)), S0), TRUE))
  rank <- if (length(in_list)) as.character(in_list[1]) else if (is.finite(lp0) && lp0 > min(tm$F)) as.character(1L + sum(tm$F > lp0)) else ">50"
  fp <- setdiff(sel, S0); fn <- setdiff(S0, sel)
  data.frame(setting_id = s$setting_id, n = s$n, rho = s$rho, nu = s$nu, beta_type = s$beta_type, s = length(S0), rep = x$rep,
    status = x$status, success = isTRUE(x$success), failure_type = x$failure_type,
    size_mpm = length(sel), size_minus_s = length(sel) - length(S0), TP = length(intersect(sel, S0)), FP = length(fp), FN = length(fn),
    FP_adjacent = sum(fp %in% nb), FN_with_selected_neighbour = sum(vapply(fn, function(j) any(c(j - 1L, j + 1L) %in% fp), TRUE)),
    pip_S0_min = min(pip[S0]), pip_S0_mean = mean(pip[S0]), n_S0_pip_gt_half = sum(pip[S0] > 0.5),
    pip_nb_max = if (length(nb)) max(pip[nb]) else NA_real_, n_nb_pip_gt_half = sum(pip[nb] > 0.5),
    pip_null_max_nonadjacent = max(pip[-c(S0, nb)]),
    logpost_S0 = lp0, logpost_MPM = lpm, logpost_HPM = lph, S0_beats_MPM = is.finite(lp0) && is.finite(lpm) && lp0 > lpm + 1e-9,
    rank_S0_top50 = rank, size_hpm = length(hpm), HPM_eq_S0 = identical(hpm, S0), HPM_eq_MPM = identical(hpm, sel),
    pi_S0 = dp$pi_S0, pip_S0 = fmt(pip[S0]), pip_neighbours = fmt(pip[nb]), neighbours = paste(nb, collapse = ","),
    hpm = paste(hpm, collapse = ","), mpm = paste(sel, collapse = ","), stringsAsFactors = FALSE)
}
t0 <- Sys.time()
rows <- mclapply(seq_len(nrow(st)), function(i) {
  s <- st[i, ]; fs <- list.files(file.path(RUNS, s$setting_id), "^rep_[0-9]+\\.rds$", full.names = TRUE)
  do.call(rbind, lapply(fs, one, s = s))
}, mc.cores = cores)
d <- do.call(rbind, rows); d <- d[order(d$beta_type, d$n, d$rho, d$nu, d$rep), ]
write.table(d, file.path(OUT, "bt2_diagnostic_per_rep.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
cat(sprintf("%d reps from %d settings in %.0f s\n", nrow(d), nrow(st), as.numeric(difftime(Sys.time(), t0, units = "secs"))))
