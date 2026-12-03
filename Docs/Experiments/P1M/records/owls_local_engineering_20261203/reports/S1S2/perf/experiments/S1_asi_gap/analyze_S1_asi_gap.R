#!/usr/bin/env Rscript
# analyze_S1_asi_gap.R -- Post-hoc diagnosis of SMC-BVS's S1 gap to ASI (0 fits).
# Run with single-thread BLAS env vars under `nice -n 19`.

suppressPackageStartupMessages({
  library(parallel)
  library(Rcpp)
})

ENG  <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
H    <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
CORE <- file.path(ENG, "ext/smcbvs_core@7100bb3b")
RUNS <- file.path(ENG, "runs/S1S2")
OUT  <- file.path(ENG, "reports/S1S2/perf/experiments/S1_asi_gap")
dir.create(OUT, recursive = TRUE, showWarnings = FALSE)

source(file.path(H, "harness/generate.R"))
source(file.path(CORE, "v3.R"))

`%||%` <- function(a, b) if (is.null(a)) b else a
parse_model <- function(s) {
  if (is.na(s) || !nzchar(s) || s == "(empty model)") integer(0)
  else sort(as.integer(strsplit(s, ",")[[1]]))
}
fmt_set <- function(v) {
  v <- sort(as.integer(v))
  if (!length(v)) "(empty)" else paste(v, collapse = ",")
}
fmt_pips <- function(vars, vec) {
  vars <- sort(as.integer(vars))
  if (!length(vars)) return("")
  paste0(vars, ":", sprintf("%.4f", vec[vars]), collapse = ",")
}
same_set <- function(a, b) identical(sort(as.integer(a)), sort(as.integer(b)))
hamming_dist <- function(a, b) length(setdiff(a, b)) + length(setdiff(b, a))

# Exact ASI target log-posterior from ASI_sampler.m (g = 9, gprior = 0, h = 10/p, sigmasqalpha = sigmasqbeta = 0)
# Input: Xs = scale(X), yc = as.numeric(scale(y, scale = FALSE)), p = ncol(Xs), S = 1-based sorted indices.
asi_score <- function(Xs, yc, S, g = 9, h = 10 / ncol(Xs)) {
  n <- nrow(Xs); p <- ncol(Xs); k <- length(S)
  log_prior <- k * log(h) + (p - k) * log(1 - h)
  yty <- sum(yc^2)
  if (k == 0L) {
    # datastar = 1_n, det = n, XTy = sum(yc) = 0
    logdet_term <- -0.5 * log(n)
    Q_asi <- yty
    fit_term <- -0.5 * n * log(0.5 * Q_asi)
    log_m <- logdet_term + fit_term
    return(list(F = log_m + log_prior, log_m = log_m, log_prior = log_prior,
                occam = logdet_term, fit = fit_term, Q = Q_asi))
  }
  XS <- Xs[, S, drop = FALSE]
  G <- crossprod(XS)
  M <- G
  diag(M) <- diag(M) + 1 / g
  L <- chol(M)  # upper triangular: t(L) %*% L = M
  ldM <- 2 * sum(log(diag(L)))
  z <- drop(crossprod(XS, yc))
  w <- backsolve(L, z, transpose = TRUE)
  quad <- sum(w^2)
  Q_asi <- yty - quad
  occam <- -0.5 * k * log(g) - 0.5 * (log(n) + ldM)
  fit_term <- -0.5 * n * log(0.5 * Q_asi)
  log_m <- occam + fit_term
  list(F = log_m + log_prior, log_m = log_m, log_prior = log_prior,
       occam = occam, fit = fit_term, Q = Q_asi)
}

# Exact SMC Occam vs data-fit decomposition (matching v3_score.h)
smc_score_full <- function(ctx, Xe, ye, pre_kept, S) {
  S <- sort(as.integer(S))
  sc <- v3_score(ctx, S)
  n <- ctx$n; a0 <- 0.01; b0 <- 0.01; nu <- a0 + n / 2
  logCn <- a0 * log(2 * b0) + lgamma(nu) - (n / 2) * log(pi) - lgamma(a0)
  k <- length(S)
  if (k == 0L) {
    occam <- 0
  } else {
    Sint <- match(S, pre_kept)
    XS <- Xe[, Sint, drop = FALSE]
    G <- crossprod(XS)
    H <- (n + 1) * G; diag(H) <- diag(H) + 1
    A <- G; diag(A) <- diag(A) + 1
    ldH <- 2 * sum(log(diag(chol(H))))
    ldA <- 2 * sum(log(diag(chol(A))))
    occam <- -0.5 * (ldH - ldA)
  }
  fit_term <- logCn - nu * log(2 * b0 + sc$Q)
  # verify decomposition matches sc$log_m to machine precision
  err_decomp <- abs((occam + fit_term) - sc$log_m)
  stopifnot(err_decomp < 1e-10)
  list(F = sc$F, log_m = sc$log_m, log_prior = sc$log_prior,
       occam = occam, fit = fit_term, Q = sc$Q, route = sc$route)
}

st <- read.delim(file.path(H, "specs/settings.tsv"),
                 colClasses = c(setting_id = "character", beta_type = "character"))
rec <- read.delim(file.path(ENG, "reports/S1S2/S1_comparison_final_records.tsv"),
                  stringsAsFactors = FALSE)

smc_rec <- rec[rec$method == "smcbvs" & rec$shared, ]
asi_rec <- rec[rec$method == "asi" & rec$shared, ]
paired <- merge(smc_rec, asi_rec, by = c("setting_id", "rep"), suffixes = c("_smc", "_asi"))
paired <- merge(paired, st[, c("setting_id", "n", "p", "s0", "snr")], by = "setting_id")
paired <- paired[order(paired$setting_id, paired$rep), ]
rownames(paired) <- NULL

cat(sprintf("Total shared S1 fits: %d\n", nrow(paired)))

# ---------------------------------------------------------------------------
# Part 1: Evaluate Option 1 (HPM and mpm_list) across ALL 1,600 shared S1 fits
# ---------------------------------------------------------------------------
t0 <- Sys.time()
opt1_all <- mclapply(seq_len(nrow(paired)), function(i) {
  sid <- paired$setting_id[i]; rep_i <- paired$rep[i]
  x <- readRDS(file.path(RUNS, "smcbvs", sid, sprintf("rep_%03d.rds", rep_i)))
  a <- readRDS(file.path(RUNS, "asi",    sid, sprintf("rep_%03d.rds", rep_i)))
  S0 <- sort(as.integer(x$support))
  mpm <- sort(as.integer(x$selected))
  hpm <- sort(as.integer(x$extra$hpm))
  ml  <- sort(as.integer(x$extra$mpm_list))
  asi <- sort(as.integer(a$selected))
  data.frame(
    setting_id = sid, rep = rep_i,
    n = paired$n[i], p = paired$p[i], snr = paired$snr[i],
    exact_mpm = same_set(mpm, S0),
    exact_hpm = same_set(hpm, S0),
    exact_mpm_list = same_set(ml, S0),
    exact_asi = same_set(asi, S0),
    ham_mpm = hamming_dist(mpm, S0),
    ham_hpm = hamming_dist(hpm, S0),
    ham_mpm_list = hamming_dist(ml, S0),
    ham_asi = hamming_dist(asi, S0),
    fp_mpm = length(setdiff(mpm, S0)), fn_mpm = length(setdiff(S0, mpm)),
    fp_hpm = length(setdiff(hpm, S0)), fn_hpm = length(setdiff(S0, hpm)),
    fp_ml  = length(setdiff(ml, S0)),  fn_ml  = length(setdiff(S0, ml)),
    fp_asi = length(setdiff(asi, S0)), fn_asi = length(setdiff(S0, asi)),
    stringsAsFactors = FALSE
  )
}, mc.cores = 8)
opt1_df <- do.call(rbind, opt1_all)
cat(sprintf("Part 1 (all 1600 fits Option 1 sweep) done in %.1f s\n",
            as.numeric(difftime(Sys.time(), t0, units = "secs"))))

# Sanity check against S1_comparison_final_records.tsv
stopifnot(
  identical(opt1_df$exact_mpm, paired$exact_smc),
  identical(opt1_df$exact_asi, paired$exact_asi),
  identical(opt1_df$ham_mpm, as.integer(paired$hamming_smc)),
  identical(opt1_df$ham_asi, as.integer(paired$hamming_asi))
)

# ---------------------------------------------------------------------------
# Part 2: Deep post-hoc analysis on all 200 Hamming-loss fits (includes all 15 exact losses)
# ---------------------------------------------------------------------------
loss_idx <- which(paired$hamming_smc > paired$hamming_asi)
exact_loss_idx <- which(!paired$exact_smc & paired$exact_asi)
stopifnot(length(loss_idx) == 200L, length(exact_loss_idx) == 15L, all(exact_loss_idx %in% loss_idx))

cat(sprintf("Analyzing %d Hamming-loss fits (%d exact losses) with v3_score + ASI scorer...\n",
            length(loss_idx), length(exact_loss_idx)))

t1 <- Sys.time()
tol <- 1e-10

analyze_one <- function(idx) {
  sid <- paired$setting_id[idx]; rep_i <- paired$rep[idx]
  row <- st[st$setting_id == sid, ]
  x <- readRDS(file.path(RUNS, "smcbvs", sid, sprintf("rep_%03d.rds", rep_i)))
  a <- readRDS(file.path(RUNS, "asi",    sid, sprintf("rep_%03d.rds", rep_i)))

  # Regenerate data & validate
  d <- gen_data(row, rep_i)
  S0 <- sort(as.integer(d$support))
  stopifnot(
    identical(S0, sort(as.integer(x$support))),
    identical(S0, sort(as.integer(a$support))),
    d$data_seed == x$data_seed,
    d$data_seed == a$data_seed,
    identical(x$data_md5, a$data_md5)
  )

  pre <- v3_preprocess(d$X, d$y, dup_components = FALSE)
  ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
  Xe <- pre$X; ye <- pre$y

  # Validate v3_score against stored top_models$F
  tm <- x$extra$top_models
  tm_models <- lapply(tm$model, parse_model)
  F_re <- vapply(tm_models, function(S) v3_score(ctx, S)$F, 0.0)
  max_abs_dF_top50 <- max(abs(F_re - tm$F))

  mpm <- sort(as.integer(x$selected))
  hpm <- sort(as.integer(x$extra$hpm))
  ml  <- sort(as.integer(x$extra$mpm_list))
  asi <- sort(as.integer(a$selected))

  # Score all 5 models under OUR posterior
  sc_S0  <- smc_score_full(ctx, Xe, ye, pre$kept, S0)
  sc_MPM <- smc_score_full(ctx, Xe, ye, pre$kept, mpm)
  sc_HPM <- smc_score_full(ctx, Xe, ye, pre$kept, hpm)
  sc_ML  <- smc_score_full(ctx, Xe, ye, pre$kept, ml)
  sc_ASI <- smc_score_full(ctx, Xe, ye, pre$kept, asi)

  # Cross-check against stored diag_post
  err_F_S0  <- abs(sc_S0$F  - x$diag_post$logpost_S0)
  err_F_MPM <- abs(sc_MPM$F - x$diag_post$logpost_selected)
  err_F_HPM <- abs(sc_HPM$F - x$diag_post$logpost_hpm)

  # Score all 5 models under ASI's exact posterior
  Xs <- scale(d$X)
  yc <- as.numeric(scale(d$y, scale = FALSE))
  as_S0  <- asi_score(Xs, yc, S0)
  as_MPM <- asi_score(Xs, yc, mpm)
  as_HPM <- asi_score(Xs, yc, hpm)
  as_ML  <- asi_score(Xs, yc, ml)
  as_ASI <- asi_score(Xs, yc, asi)

  # Differences to best among {S0, MPM, HPM, ASI}
  F_best <- max(sc_S0$F, sc_MPM$F, sc_HPM$F, sc_ASI$F)

  # Presence in top store / top_models
  pi_S0 <- x$diag_post$pi_S0 %||% NA_real_
  S0_in_store <- !is.na(pi_S0) && pi_S0 > 0
  s0_hits <- which(vapply(tm_models, same_set, logical(1), b = S0))
  S0_in_top50 <- length(s0_hits) > 0L
  S0_top50_rank <- if (S0_in_top50) tm$rank[s0_hits[1]] else NA_integer_
  S0_top50_weight <- if (S0_in_top50) tm$weight_list[s0_hits[1]] else 0.0

  asi_hits <- which(vapply(tm_models, same_set, logical(1), b = asi))
  ASI_in_top50 <- length(asi_hits) > 0L
  ASI_top50_rank <- if (ASI_in_top50) tm$rank[asi_hits[1]] else NA_integer_
  ASI_top50_weight <- if (ASI_in_top50) tm$weight_list[asi_hits[1]] else 0.0

  # Missed and extra variables + PIPs
  pip_smc  <- x$pip
  pip_list <- x$extra$pip_list
  pip_asi  <- a$pip
  stopifnot(length(pip_smc) == d$meta$p, length(pip_list) == d$meta$p, length(pip_asi) == d$meta$p)

  smc_missed <- setdiff(S0, mpm)
  smc_extra  <- setdiff(mpm, S0)
  asi_missed <- setdiff(S0, asi)
  asi_extra  <- setdiff(asi, S0)
  # Variables where SMC and ASI differ (symmetric difference)
  in_asi_not_smc <- setdiff(asi, mpm)
  in_smc_not_asi <- setdiff(mpm, asi)

  # Classification flags (pre-stated rule)
  is_exact_loss <- (!same_set(mpm, S0)) && same_set(asi, S0)
  hpm_eq_S0  <- same_set(hpm, S0)
  hpm_eq_ASI <- same_set(hpm, asi)
  ml_eq_S0   <- same_set(ml, S0)
  ml_eq_ASI  <- same_set(ml, asi)

  S0_beats_HPM  <- sc_S0$F  > sc_HPM$F + tol
  ASI_beats_HPM <- sc_ASI$F > sc_HPM$F + tol

  cond_R <- hpm_eq_S0 || hpm_eq_ASI || ml_eq_S0 || ml_eq_ASI
  cond_S <- S0_beats_HPM || ASI_beats_HPM
  cond_P <- (!cond_R) && (!cond_S) && (sc_HPM$F >= sc_S0$F - tol) && (sc_HPM$F >= sc_ASI$F - tol)

  # Check priority if cond_R and cond_S ever overlap
  cls <- if (cond_S && !cond_R) {
    "S"
  } else if (cond_R && !cond_S) {
    "R"
  } else if (cond_S && cond_R) {
    "S_and_R"  # inspect explicitly!
  } else if (cond_P) {
    "P"
  } else {
    "Other"
  }

  # Sub-description for S or R
  cls_detail <- if (cls == "R") {
    parts <- c(
      if (hpm_eq_S0) "HPM=S0",
      if (hpm_eq_ASI) "HPM=ASI",
      if (ml_eq_S0) "mpm_list=S0",
      if (ml_eq_ASI) "mpm_list=ASI"
    )
    paste(unique(parts), collapse = ";")
  } else if (cls == "S" || cls == "S_and_R") {
    parts <- c(
      if (S0_beats_HPM) sprintf("F(S0)>F(HPM) by %.3f (S0_in_store=%s,S0_in_top50=%s)", sc_S0$F - sc_HPM$F, S0_in_store, S0_in_top50),
      if (ASI_beats_HPM) sprintf("F(ASI)>F(HPM) by %.3f (ASI_in_top50=%s)", sc_ASI$F - sc_HPM$F, ASI_in_top50)
    )
    paste(parts, collapse = "; ")
  } else if (cls == "P") {
    sprintf("dF(HPM-ASI)=%.3f [dlogm=%.3f,dlogp=%.3f]; dF_asi(HPM-ASI)=%.3f [dlogm=%.3f,dlogp=%.3f]",
            sc_HPM$F - sc_ASI$F, sc_HPM$log_m - sc_ASI$log_m, sc_HPM$log_prior - sc_ASI$log_prior,
            as_HPM$F - as_ASI$F, as_HPM$log_m - as_ASI$log_m, as_HPM$log_prior - as_ASI$log_prior)
  } else {
    "check"
  }

  data.frame(
    setting_id = sid, rep = rep_i,
    n = row$n, p = row$p, snr = row$snr,
    is_exact_loss = is_exact_loss,
    class = cls,
    class_detail = cls_detail,
    cond_R = cond_R, cond_S = cond_S, cond_P = cond_P,
    # Selections
    S0 = fmt_set(S0),
    MPM = fmt_set(mpm),
    HPM = fmt_set(hpm),
    mpm_list = fmt_set(ml),
    ASI = fmt_set(asi),
    size_MPM = length(mpm), size_HPM = length(hpm), size_mpm_list = length(ml), size_ASI = length(asi),
    # Hamming & exact
    ham_MPM = hamming_dist(mpm, S0),
    ham_HPM = hamming_dist(hpm, S0),
    ham_mpm_list = hamming_dist(ml, S0),
    ham_ASI = hamming_dist(asi, S0),
    exact_MPM = same_set(mpm, S0),
    exact_HPM = hpm_eq_S0,
    exact_mpm_list = ml_eq_S0,
    exact_ASI = same_set(asi, S0),
    hpm_closes_ham = hamming_dist(hpm, S0) <= hamming_dist(asi, S0),
    ml_closes_ham  = hamming_dist(ml, S0)  <= hamming_dist(asi, S0),
    # SMC log-posterior F, log_m, log_prior, occam, fit
    F_S0 = sc_S0$F, F_MPM = sc_MPM$F, F_HPM = sc_HPM$F, F_mpm_list = sc_ML$F, F_ASI = sc_ASI$F,
    dF_S0_best  = sc_S0$F  - F_best,
    dF_MPM_best = sc_MPM$F - F_best,
    dF_HPM_best = sc_HPM$F - F_best,
    dF_ASI_best = sc_ASI$F - F_best,
    logm_S0 = sc_S0$log_m, logm_MPM = sc_MPM$log_m, logm_HPM = sc_HPM$log_m, logm_ASI = sc_ASI$log_m,
    logp_S0 = sc_S0$log_prior, logp_MPM = sc_MPM$log_prior, logp_HPM = sc_HPM$log_prior, logp_ASI = sc_ASI$log_prior,
    occam_S0 = sc_S0$occam, occam_HPM = sc_HPM$occam, occam_ASI = sc_ASI$occam,
    fit_S0 = sc_S0$fit, fit_HPM = sc_HPM$fit, fit_ASI = sc_ASI$fit,
    # SMC margins HPM vs S0 and HPM vs ASI
    dF_HPM_S0 = sc_HPM$F - sc_S0$F,
    dlogm_HPM_S0 = sc_HPM$log_m - sc_S0$log_m,
    dlogp_HPM_S0 = sc_HPM$log_prior - sc_S0$log_prior,
    dF_HPM_ASI = sc_HPM$F - sc_ASI$F,
    dlogm_HPM_ASI = sc_HPM$log_m - sc_ASI$log_m,
    dlogp_HPM_ASI = sc_HPM$log_prior - sc_ASI$log_prior,
    doccam_HPM_ASI = sc_HPM$occam - sc_ASI$occam,
    dfit_HPM_ASI = sc_HPM$fit - sc_ASI$fit,
    # ASI exact posterior margins HPM vs ASI and S0 vs ASI
    F_asi_S0 = as_S0$F, F_asi_MPM = as_MPM$F, F_asi_HPM = as_HPM$F, F_asi_ASI = as_ASI$F,
    dF_asi_HPM_ASI = as_HPM$F - as_ASI$F,
    dlogm_asi_HPM_ASI = as_HPM$log_m - as_ASI$log_m,
    dlogp_asi_HPM_ASI = as_HPM$log_prior - as_ASI$log_prior,
    doccam_asi_HPM_ASI = as_HPM$occam - as_ASI$occam,
    dfit_asi_HPM_ASI = as_HPM$fit - as_ASI$fit,
    # Store / top_models presence
    pi_S0 = pi_S0,
    S0_in_store = S0_in_store,
    S0_in_top50 = S0_in_top50,
    S0_top50_rank = S0_top50_rank,
    S0_top50_weight = S0_top50_weight,
    ASI_in_top50 = ASI_in_top50,
    ASI_top50_rank = ASI_top50_rank,
    ASI_top50_weight = ASI_top50_weight,
    top_store_n = x$extra$top_store_n %||% NA_integer_,
    top_store_full = isTRUE(x$extra$top_store_full),
    best_rival = x$diag_post$best_rival %||% NA_character_,
    failure_type = x$failure_type %||% NA_character_,
    # Variable-level PIPs
    smc_missed_n = length(smc_missed),
    smc_extra_n  = length(smc_extra),
    asi_missed_n = length(asi_missed),
    asi_extra_n  = length(asi_extra),
    smc_missed_pip_smc  = fmt_pips(smc_missed, pip_smc),
    smc_missed_pip_list = fmt_pips(smc_missed, pip_list),
    smc_missed_pip_asi  = fmt_pips(smc_missed, pip_asi),
    smc_extra_pip_smc   = fmt_pips(smc_extra,  pip_smc),
    smc_extra_pip_list  = fmt_pips(smc_extra,  pip_list),
    smc_extra_pip_asi   = fmt_pips(smc_extra,  pip_asi),
    asi_missed_pip_smc  = fmt_pips(asi_missed, pip_smc),
    asi_missed_pip_list = fmt_pips(asi_missed, pip_list),
    asi_missed_pip_asi  = fmt_pips(asi_missed, pip_asi),
    asi_extra_pip_smc   = fmt_pips(asi_extra,  pip_smc),
    asi_extra_pip_list  = fmt_pips(asi_extra,  pip_list),
    asi_extra_pip_asi   = fmt_pips(asi_extra,  pip_asi),
    diff_in_asi_not_smc = fmt_set(in_asi_not_smc),
    diff_in_smc_not_asi = fmt_set(in_smc_not_asi),
    diff_in_asi_pip_smc  = fmt_pips(in_asi_not_smc, pip_smc),
    diff_in_asi_pip_list = fmt_pips(in_asi_not_smc, pip_list),
    diff_in_asi_pip_asi  = fmt_pips(in_asi_not_smc, pip_asi),
    diff_in_smc_pip_smc  = fmt_pips(in_smc_not_asi, pip_smc),
    diff_in_smc_pip_list = fmt_pips(in_smc_not_asi, pip_list),
    diff_in_smc_pip_asi  = fmt_pips(in_smc_not_asi, pip_asi),
    # Validation
    max_abs_dF_top50 = max_abs_dF_top50,
    err_F_S0 = err_F_S0,
    err_F_MPM = err_F_MPM,
    err_F_HPM = err_F_HPM,
    stringsAsFactors = FALSE
  )
}

res_list <- mclapply(loss_idx, analyze_one, mc.cores = 8, mc.preschedule = FALSE)
bad <- vapply(res_list, function(z) inherits(z, "try-error") || is.null(z), logical(1))
if (any(bad)) stop("Errors in analyze_one: ", sum(bad))
df <- do.call(rbind, res_list)
cat(sprintf("Part 2 (200 fits scored & validated) done in %.1f s\n",
            as.numeric(difftime(Sys.time(), t1, units = "secs"))))

# Write per-fit TSV
tsv_path <- file.path(OUT, "S1_asi_gap_per_fit.tsv")
write.table(df, tsv_path, sep = "\t", row.names = FALSE, quote = FALSE)
cat("Wrote:", tsv_path, "\n")

# ---------------------------------------------------------------------------
# Print comprehensive diagnostic summary to stdout
# ---------------------------------------------------------------------------
cat("\n=== VALIDATION GATES ===\n")
cat(sprintf("Max |F_rescored - top_models$F| across all 200 fits (10,000 models): %.3e\n", max(df$max_abs_dF_top50)))
cat(sprintf("Max |F_S0 - diag_post$logpost_S0|:       %.3e\n", max(df$err_F_S0)))
cat(sprintf("Max |F_MPM - diag_post$logpost_selected|: %.3e\n", max(df$err_F_MPM)))
cat(sprintf("Max |F_HPM - diag_post$logpost_hpm|:     %.3e\n", max(df$err_F_HPM)))

cat("\n=== CLASS COUNTS: 15 EXACT LOSSES ===\n")
df15 <- df[df$is_exact_loss, ]
print(table(df15$class))
print(df15[, c("setting_id","rep","n","p","snr","class","size_MPM","size_HPM","size_mpm_list","size_ASI",
               "exact_HPM","exact_mpm_list","dF_HPM_S0","dlogm_HPM_S0","dlogp_HPM_S0","dF_asi_HPM_ASI",
               "S0_in_store","S0_in_top50","S0_top50_rank","smc_extra_pip_smc","smc_extra_pip_list","smc_extra_pip_asi")])

cat("\n=== CLASS COUNTS: ALL 200 HAMMING LOSSES ===\n")
print(table(df$class))
cat("\nBy SNR:\n")
print(table(df$snr, df$class))
cat("\nBy (n, p, snr):\n")
print(table(paste0("n=", df$n, ",p=", df$p, ",SNR=", df$snr), df$class))

cat("\n=== INSPECT ANY S, R, S_and_R, Other IN 200 ===\n")
nonP <- df[df$class != "P", ]
cat("Non-P count:", nrow(nonP), "\n")
if (nrow(nonP) > 0) {
  print(nonP[, c("setting_id","rep","snr","is_exact_loss","class","class_detail",
                 "ham_MPM","ham_HPM","ham_mpm_list","ham_ASI",
                 "dF_HPM_S0","dF_HPM_ASI","S0_in_store","S0_in_top50","ASI_in_top50")])
}

cat("\n=== OPTION 1 ON THE 15 EXACT LOSSES ===\n")
cat(sprintf("HPM closes exact:      %d / 15\n", sum(df15$exact_HPM)))
cat(sprintf("mpm_list closes exact: %d / 15\n", sum(df15$exact_mpm_list)))

cat("\n=== OPTION 1 ON THE 200 HAMMING LOSSES ===\n")
cat(sprintf("HPM closes (ham_HPM <= ham_ASI):      %d / 200 (strictly improves vs MPM: %d, worsens vs MPM: %d)\n",
            sum(df$hpm_closes_ham), sum(df$ham_HPM < df$ham_MPM), sum(df$ham_HPM > df$ham_MPM)))
cat(sprintf("mpm_list closes (ham_ml <= ham_ASI):  %d / 200 (strictly improves vs MPM: %d, worsens vs MPM: %d)\n",
            sum(df$ml_closes_ham), sum(df$ham_mpm_list < df$ham_MPM), sum(df$ham_mpm_list > df$ham_MPM)))
cat("Option 1 closing 200 Hamming losses by SNR:\n")
for (s in sort(unique(df$snr))) {
  sub <- df[df$snr == s, ]
  cat(sprintf("  SNR=%g (n=%d): HPM closes %d (improves %d, worsens %d); mpm_list closes %d (improves %d, worsens %d)\n",
              s, nrow(sub), sum(sub$hpm_closes_ham), sum(sub$ham_HPM < sub$ham_MPM), sum(sub$ham_HPM > sub$ham_MPM),
              sum(sub$ml_closes_ham), sum(sub$ham_mpm_list < sub$ham_MPM), sum(sub$ham_mpm_list > sub$ham_MPM)))
}

cat("\n=== OPTION 1 GLOBAL IMPACT ACROSS ALL 1,600 S1 FITS ===\n")
for (nm in c("mpm", "hpm", "mpm_list", "asi")) {
  ex <- opt1_df[[paste0("exact_", nm)]]
  hm <- opt1_df[[paste0("ham_", nm)]]
  ex_w <- sum(ex & !opt1_df$exact_asi); ex_l <- sum(!ex & opt1_df$exact_asi)
  hm_w <- sum(hm < opt1_df$ham_asi);    hm_l <- sum(hm > opt1_df$ham_asi)
  cat(sprintf("  %-8s: exact=%4d/1600 (vs ASI W/L=%d/%d); mean_ham=%.4f (vs ASI W/L=%d/%d)\n",
              nm, sum(ex), ex_w, ex_l, mean(hm), hm_w, hm_l))
}
cat("Global Option 1 changes vs MPM on exact recovery (all 1600):\n")
cat(sprintf("  HPM vs MPM:      gains=%d, losses=%d (net=%+d)\n",
            sum(opt1_df$exact_hpm & !opt1_df$exact_mpm),
            sum(!opt1_df$exact_hpm & opt1_df$exact_mpm),
            sum(opt1_df$exact_hpm) - sum(opt1_df$exact_mpm)))
cat(sprintf("  mpm_list vs MPM: gains=%d, losses=%d (net=%+d)\n",
            sum(opt1_df$exact_mpm_list & !opt1_df$exact_mpm),
            sum(!opt1_df$exact_mpm_list & opt1_df$exact_mpm),
            sum(opt1_df$exact_mpm_list) - sum(opt1_df$exact_mpm)))
cat("Global Option 1 changes vs MPM on Hamming (all 1600):\n")
cat(sprintf("  HPM vs MPM:      better=%d, worse=%d, mean_dham=%+.4f\n",
            sum(opt1_df$ham_hpm < opt1_df$ham_mpm),
            sum(opt1_df$ham_hpm > opt1_df$ham_mpm),
            mean(opt1_df$ham_hpm - opt1_df$ham_mpm)))
cat(sprintf("  mpm_list vs MPM: better=%d, worse=%d, mean_dham=%+.4f\n",
            sum(opt1_df$ham_mpm_list < opt1_df$ham_mpm),
            sum(opt1_df$ham_mpm_list > opt1_df$ham_mpm),
            mean(opt1_df$ham_mpm_list - opt1_df$ham_mpm)))

cat("\n=== P-CLASS PRIOR VS MARGINAL-LIKELIHOOD DECOMPOSITION ===\n")
for (grp_name in c("15_exact_P", "SNR0.5_P", "SNR1_P", "all_200_P")) {
  sub <- switch(grp_name,
    "15_exact_P" = df[df$is_exact_loss & df$class == "P", ],
    "SNR0.5_P"   = df[df$snr == 0.5 & df$class == "P", ],
    "SNR1_P"     = df[df$snr == 1   & df$class == "P", ],
    "all_200_P"  = df[df$class == "P", ]
  )
  if (!nrow(sub)) next
  cat(sprintf("\n-- %s (n=%d) --\n", grp_name, nrow(sub)))
  cat(sprintf("  size_HPM - size_ASI: median=%.1f, range=[%d, %d]\n",
              median(sub$size_HPM - sub$size_ASI), min(sub$size_HPM - sub$size_ASI), max(sub$size_HPM - sub$size_ASI)))
  cat(sprintf("  SMC dF(HPM-ASI):      median=%.3f [q10=%.3f, q90=%.3f, max=%.3f]\n",
              median(sub$dF_HPM_ASI), quantile(sub$dF_HPM_ASI, 0.1), quantile(sub$dF_HPM_ASI, 0.9), max(sub$dF_HPM_ASI)))
  cat(sprintf("    SMC dlogm(HPM-ASI): median=%.3f (doccam=%.3f, dfit=%.3f)\n",
              median(sub$dlogm_HPM_ASI), median(sub$doccam_HPM_ASI), median(sub$dfit_HPM_ASI)))
  cat(sprintf("    SMC dlogp(HPM-ASI): median=%.3f\n", median(sub$dlogp_HPM_ASI)))
  cat(sprintf("  ASI dF(HPM-ASI):      median=%.3f (frac < 0, i.e. ASI prefers ASI: %d/%d)\n",
              median(sub$dF_asi_HPM_ASI), sum(sub$dF_asi_HPM_ASI < 0), nrow(sub)))
  cat(sprintf("    ASI dlogm(HPM-ASI): median=%.3f (doccam=%.3f, dfit=%.3f)\n",
              median(sub$dlogm_asi_HPM_ASI), median(sub$doccam_asi_HPM_ASI), median(sub$dfit_asi_HPM_ASI)))
  cat(sprintf("    ASI dlogp(HPM-ASI): median=%.3f\n", median(sub$dlogp_asi_HPM_ASI)))
  # Relative shift: (SMC - ASI) on (HPM - ASI)
  shift_tot  <- sub$dF_HPM_ASI - sub$dF_asi_HPM_ASI
  shift_logm <- sub$dlogm_HPM_ASI - sub$dlogm_asi_HPM_ASI
  shift_logp <- sub$dlogp_HPM_ASI - sub$dlogp_asi_HPM_ASI
  shift_occ  <- sub$doccam_HPM_ASI - sub$doccam_asi_HPM_ASI
  shift_fit  <- sub$dfit_HPM_ASI - sub$dfit_asi_HPM_ASI
  cat(sprintf("  Shift (SMC - ASI) favoring HPM over ASI: total=%.3f = prior %.3f + logm %.3f (occam %.3f + fit %.3f)\n",
              median(shift_tot), median(shift_logp), median(shift_logm), median(shift_occ), median(shift_fit)))
}

cat("\n=== PATTERN OF MISSED / EXTRA VARIABLES (200 HAMMING LOSSES) ===\n")
for (s in sort(unique(df$snr))) {
  sub <- df[df$snr == s, ]
  pat <- paste0("SMC(FP=", sub$smc_extra_n, ",FN=", sub$smc_missed_n, ") vs ASI(FP=", sub$asi_extra_n, ",FN=", sub$asi_missed_n, ")")
  cat(sprintf("\nSNR=%g (n=%d):\n", s, nrow(sub)))
  cat(sprintf("  size_MPM - size_ASI: median=%.1f, table:\n", median(sub$size_MPM - sub$size_ASI)))
  print(table(sub$size_MPM - sub$size_ASI))
  cat(sprintf("  FP_smc=%d total, FN_smc=%d total; FP_asi=%d total, FN_asi=%d total\n",
              sum(sub$smc_extra_n), sum(sub$smc_missed_n), sum(sub$asi_extra_n), sum(sub$asi_missed_n)))
  # Extract PIPs of discordant variables (in ASI not SMC, and in SMC not ASI)
  extract_vals <- function(strs) {
    v <- unlist(strsplit(strs[nzchar(strs)], ","))
    if (!length(v)) return(numeric(0))
    as.numeric(sub("^[^:]+:", "", v))
  }
  p_asi_only_smc  <- extract_vals(sub$diff_in_asi_pip_smc)
  p_asi_only_list <- extract_vals(sub$diff_in_asi_pip_list)
  p_asi_only_asi  <- extract_vals(sub$diff_in_asi_pip_asi)
  if (length(p_asi_only_smc)) {
    cat(sprintf("  Vars in ASI but NOT SMC (count=%d): SMC pip med=%.3f [%.3f,%.3f]; list pip med=%.3f; ASI pip med=%.3f [%.3f,%.3f]\n",
                length(p_asi_only_smc), median(p_asi_only_smc), min(p_asi_only_smc), max(p_asi_only_smc),
                median(p_asi_only_list), median(p_asi_only_asi), min(p_asi_only_asi), max(p_asi_only_asi)))
  }
  p_smc_only_smc  <- extract_vals(sub$diff_in_smc_pip_smc)
  p_smc_only_list <- extract_vals(sub$diff_in_smc_pip_list)
  p_smc_only_asi  <- extract_vals(sub$diff_in_smc_pip_asi)
  if (length(p_smc_only_smc)) {
    cat(sprintf("  Vars in SMC but NOT ASI (count=%d): SMC pip med=%.3f [%.3f,%.3f]; list pip med=%.3f; ASI pip med=%.3f [%.3f,%.3f]\n",
                length(p_smc_only_smc), median(p_smc_only_smc), min(p_smc_only_smc), max(p_smc_only_smc),
                median(p_smc_only_list), median(p_smc_only_asi), min(p_smc_only_asi), max(p_smc_only_asi)))
  }
}
