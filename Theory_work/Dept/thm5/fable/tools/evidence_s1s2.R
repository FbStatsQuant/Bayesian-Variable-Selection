# evidence_s1s2.R -- THM5-Fable F2: one row per S1/S2 data set of START_MASS §1 (20 data sets).
# Reads the stored fits (read-only) and regenerates each data set with the harness generator to compute design floors.
# No SMC fit is run. Nothing is written outside the output directory.
#
# usage (from the worktree root):
#   export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
#   Rscript Theory_work/Dept/thm5/fable/tools/evidence_s1s2.R <harness_dir> <out_dir>
# <harness_dir> holds generate.R and settings.tsv extracted from origin/exp/P1M (commit bdddcb3c):
#   git show origin/exp/P1M:Experiments/S1S2/harness/generate.R > <harness_dir>/generate.R
#   git show origin/exp/P1M:Experiments/S1S2/specs/settings.tsv > <harness_dir>/settings.tsv
#
# Fields and sources:
#   fit record  RUNS/<setting>/rep_<rrr>.rds : success, selected (MPM), pip (= pip_primary), extra$hpm, extra$budgets,
#               extra$N_particles, extra$islands, extra$tier, extra$stage_table, extra$log_Z, extra$log_Z_r,
#               extra$log_Z_list, extra$top_models (top 50, weight_list = weight over the whole stored list),
#               extra$pip_list (PIPs renormalised over the whole stored list), extra$flags, diag_post, diag_data.
#   regenerated data (gen_data, recorded seed): sample correlations and eigenvalues (design floors).
#   identity check of the regenerated data: lambda_min_S0 and max_abs_corr_null_true recomputed with the harness
#   definitions (diagnostics.R diag_dataset) and compared with the values stored in the record (computed on NOTS).
args <- commandArgs(TRUE)
HARN <- args[1]; OUT <- args[2]
RUNS <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs"
source(file.path(HARN, "generate.R"))
st <- read_settings(file.path(HARN, "settings.tsv"))
jobs <- data.frame(setting = rep(c("S1_02", "S1_03", "S1_04", "S1_06", "S1_07", "S2_030", "S2_070", "S2_089", "S2_090", "S2_120"), each = 2),
                   rep = rep(1:2, 10), stringsAsFactors = FALSE)
NJ <- 20L
key <- function(m) paste(sort(as.integer(m)), collapse = ",")
lam_min <- function(X, idx) min(eigen(stats::cor(X[, idx, drop = FALSE]), symmetric = TRUE, only.values = TRUE)$values)

rows <- list()
for (i in seq_len(nrow(jobs))) {
  sid <- jobs$setting[i]; rp <- jobs$rep[i]
  f <- readRDS(sprintf("%s/%s/rep_%03d.rds", RUNS, sid, rp))
  e <- f$extra; dp <- f$diag_post; dd <- f$diag_data
  row <- st[st$setting_id == sid, ]; stopifnot(nrow(row) == 1)
  S0 <- sort(as.integer(f$support)); p <- f$p; n <- f$n
  pip <- as.numeric(f$pip); null <- setdiff(seq_len(p), S0)
  # ---- fit-side fields
  stg <- e$stage_table
  fin <- stg[stg$phase == "final_bridge", ]
  T_isl <- tapply(fin$stage, fin$island, max)
  mpm <- sort(as.integer(f$selected)); hpm <- sort(as.integer(e$hpm))
  tm <- e$top_models
  mods <- lapply(strsplit(tm$model, ","), as.integer)
  sup <- vapply(mods, function(m) all(S0 %in% m), TRUE)
  at0 <- tm$model == key(S0)
  ordn <- order(pip[null], decreasing = TRUE)
  # list PIPs (renormalised over the whole stored list). With A_j = {models of the list containing j}:
  #   1 - sum_{j in S0} (1 - pip_list_j) <= list weight of the supersets of S0 <= min_{j in S0} pip_list_j.
  pl <- numeric(p); pl[as.integer(names(e$pip_list))] <- as.numeric(e$pip_list)
  last <- do.call(rbind, lapply(split(fin, fin$island), function(z) z[which.max(z$stage), ]))   # stage T of each island
  # ---- design-side fields (regenerated data)
  d <- gen_data(row, rp)
  stopifnot(identical(sort(as.integer(d$support)), S0), d$data_seed == f$data_seed)
  X <- d$X; y <- d$y
  Xs <- scale(X[, S0, drop = FALSE])
  lam_S0_harness <- min(eigen(crossprod(Xs) / n, symmetric = TRUE, only.values = TRUE)$values)
  cnt <- abs(stats::cor(X[, S0, drop = FALSE], X[, null, drop = FALSE]))     # |S0| x |null|
  maxc_nt <- max(cnt)
  cy <- abs(drop(stats::cor(X[, null, drop = FALSE], y)))
  Jy <- null[order(cy, decreasing = TRUE)[seq_len(NJ)]]                       # nulls most correlated with the response
  ct <- apply(cnt, 2, max)
  Jt <- null[order(ct, decreasing = TRUE)[seq_len(NJ)]]                       # nulls most correlated with some truth
  Jp <- null[ordn[seq_len(NJ)]]                                               # nulls with the largest fitted PIP
  rows[[i]] <- data.frame(
    suite = if (f$suite == 1) "S1" else "S2", dataset = sprintf("%s rep %d", sid, rp), engine = "v3.1.1",
    success = isTRUE(f$success), n = n, p = p, s0 = length(S0),
    design = sprintf("AR(1) rho=%s; %s", row$rho, if (f$suite == 1) sprintf("truths 1..10, SNR %s", row$snr) else
                     sprintf("beta-type %s, nu %s", row$beta_type, row$nu)),
    K = e$budgets$K, B = e$budgets$B, N = e$N_particles, Rp = e$islands, tier = e$tier, escalated = isTRUE(e$escalated),
    T = paste(unique(T_isl), collapse = "/"), L = e$budgets$L, Hm = 4L, ell = e$budgets$ell,
    logPi_S0_est = dp$logpost_S0 - e$log_Z, logPi_S0_bound = dp$logpost_S0 - e$log_Z_list,
    min_true_pip = min(pip[S0]), argmin_true = S0[which.min(pip[S0])],
    max_null_pip = max(pip[null]), argmax_null = null[which.max(pip[null])],
    n_null_gt_half = sum(pip[null] > 0.5), n_true_le_half = sum(pip[S0] <= 0.5),
    pip_check = max(abs(c(min(pip[S0]) - dp$min_true_pip, max(pip[null]) - dp$max_null_pip))),
    mpm_eq_S0 = identical(mpm, S0), mpm_fn = length(setdiff(S0, mpm)), mpm_fp = length(setdiff(mpm, S0)),
    hpm_eq_S0 = identical(hpm, S0), hpm_fn = length(setdiff(S0, hpm)), hpm_fp = length(setdiff(hpm, S0)),
    F_hpm_minus_F_S0 = e$hpm_F - dp$logpost_S0,
    logZ_r_sd = stats::sd(e$log_Z_r), logZ_r_range = diff(range(e$log_Z_r)),
    E1 = isTRUE(e$flags$E1), E2 = isTRUE(e$flags$E2), E3 = isTRUE(e$flags$E3),
    final_local_limit = isTRUE(e$flags$final_local_limit), local_certified = isTRUE(e$local_certified),
    ls0_improved = isTRUE(e$flags$ls0_improved), ls0_hpm_changed = isTRUE(e$flags$ls0_hpm_changed),
    ls0_local_limit = isTRUE(e$flags$ls0_local_limit),
    list_n = e$top_store_n, top50_weight = sum(tm$weight_list),
    top50_superset_weight = sum(tm$weight_list[sup]), top50_S0_weight = sum(tm$weight_list[at0]),
    S0_rank_top50 = if (any(at0)) tm$rank[at0][1] else NA_integer_,
    list_superset_lower = max(0, 1 - sum(1 - pl[S0])), list_superset_upper = min(pl[S0]),
    ess_min_over_N = min(fin$ess_over_N), distinct_last_min_over_N = min(last$distinct_moved) / e$N_particles,
    acc_indep_last_max = max(last$acc_indep), acc_nswap_last_min = min(last$acc_nswap),
    lam_S0 = lam_min(X, S0), lam_S0_Jy = lam_min(X, c(S0, Jy)), lam_S0_Jt = lam_min(X, c(S0, Jt)),
    lam_S0_Jp = lam_min(X, c(S0, Jp)), lam_S0_Jall = lam_min(X, unique(c(S0, Jy, Jt, Jp))),
    max_corr_null_truth = maxc_nt, max_corr_null_y = max(cy),
    id_lam_S0_absdiff = abs(lam_S0_harness - dd$lambda_min_S0), id_maxcorr_absdiff = abs(maxc_nt - dd$max_abs_corr_null_true),
    stringsAsFactors = FALSE)
  cat(sprintf("%s rep %d done (identity diffs %.2e, %.2e)\n", sid, rp, rows[[i]]$id_lam_S0_absdiff, rows[[i]]$id_maxcorr_absdiff))
}
tab <- do.call(rbind, rows)
dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
utils::write.table(tab, file.path(OUT, "evidence_s1s2.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
cat("wrote", file.path(OUT, "evidence_s1s2.tsv"), "\n")
