#!/usr/bin/env Rscript
# p1_run.R -- per-fit P1 quantities from regenerated data. NO fits, NO engine edits.
# Rscript p1_run.R --tag NAME --subset all|priority|rest|sample [--nsample 20] [--cores 16] [--score 1] [--ids file.rds]
#   --score 1: also call the engine scorer v3_score (validation gate 2) on S0 and HPM and compare with the stored diag_post.
Sys.setenv(OPENBLAS_NUM_THREADS = "1", OMP_NUM_THREADS = "1", GOTO_NUM_THREADS = "1")
suppressMessages(library(parallel))
args <- commandArgs(TRUE); getarg <- function(k, d) if (length(i <- which(args == k))) args[i + 1] else d
tag <- getarg("--tag", "run"); subset <- getarg("--subset", "all"); cores <- as.integer(getarg("--cores", "16"))
nsample <- as.integer(getarg("--nsample", "20")); doscore <- getarg("--score", "0") == "1"
TC <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/theory_checks"
H <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
source(file.path(H, "harness/generate.R")); source(file.path(TC, "scripts/p1_lib.R"))
if (doscore) {   # engine scorer: files v3.R/v3_setup.R/v3_preprocess.R and cpp/ are byte-identical to P1M core; this copy has a compiled cache
  CORE <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/ext/smcbvs_core@7100bb3b"
  suppressPackageStartupMessages(library(Rcpp)); source(file.path(CORE, "v3.R"))
}
st <- read.delim(file.path(H, "specs/settings.tsv"), colClasses = c(setting_id = "character", beta_type = "character"))
recs <- readRDS(file.path(TC, "cache/records.rds"))
meta <- st[match(vapply(recs, `[[`, "", "setting_id"), st$setting_id), ]
prio <- (meta$suite == 1 & meta$snr >= 2) | (meta$suite == 2 & meta$nu >= 2.07)
sel <- switch(subset, all = seq_along(recs), priority = which(prio), rest = which(!prio),
              sample = { set.seed(20261127); idx <- c(sample(which(meta$suite == 1), nsample %/% 4), sample(which(meta$suite == 2), nsample - nsample %/% 4)); idx })
if (file.exists(getarg("--ids", ""))) sel <- readRDS(getarg("--ids", ""))
cat(sprintf("[%s] subset=%s: %d fits, cores=%d, score=%s\n", tag, subset, length(sel), cores, doscore))

fit_one <- function(i) {
  r <- recs[[i]]; row <- st[st$setting_id == r$setting_id, ]
  t0 <- proc.time()[["elapsed"]]; d <- gen_data(row, r$rep); S0 <- d$support; n <- d$meta$n; p <- d$meta$p; s0 <- length(S0)
  stopifnot(identical(as.integer(S0), as.integer(r$support)), d$data_seed == r$data_seed)
  X <- d$X; Xs <- scale(X); sd_j <- attr(Xs, "scaled:scale"); attr(Xs, "scaled:center") <- NULL; attr(Xs, "scaled:scale") <- NULL
  b0 <- d$beta[S0]; sig2 <- d$sigma2; rho <- as.numeric(row$rho)
  # validation of regenerated data against stored diag_data
  lam <- min(eigen(crossprod(Xs[, S0, drop = FALSE]) / n, symmetric = TRUE, only.values = TRUE)$values)
  bmin <- min(abs(b0))
  # E1(a)
  t2 <- e1_partial_t2(Xs, d$y, S0, sig2); t2p <- e1_pop_t2(S0, b0, rho, n, sig2)
  pr <- e1_price(n, p, s0)
  mu <- drop(Xs[, S0, drop = FALSE] %*% (b0 * sd_j[S0]))
  Sbad <- list(mpm = r$mpm, hpm = r$hpm, rival = if (is.na(r$best_rival)) NULL else if (r$best_rival == "(empty model)") integer(0) else as.integer(strsplit(r$best_rival, ",")[[1]]))
  marg <- vapply(c("mpm", "hpm", "rival"), function(k) if (is.null(Sbad[[k]]) && k == "rival") NA_real_ else e1_margin(Xs, mu, Sbad[[k]], S0, sig2, n), 0)
  # E2
  T <- sort(unique(c(S0, r$top_union)))
  A <- log(p) / log(n); m1 <- min(2L * s0, n - 1L); m2 <- min(as.integer(ceiling(2 * (A + 1) * s0 + 2)), n - 1L)
  path <- greedy_sparse_lmin(Xs, max(m1, m2))
  out <- data.frame(setting_id = r$setting_id, rep = r$rep, n = n, p = p, s0 = s0, A = A,
    min_t2 = min(t2), argmin_t2 = S0[which.min(t2)], argmin_pos = which.min(t2), median_t2 = median(t2),
    min_t2_pop = min(t2p), argmin_t2_pop = S0[which.min(t2p)], median_t2_pop = median(t2p),
    price = pr, ratio_min_t2_price = min(t2) / pr, gt2price = min(t2) > 2 * pr, gt2price_pop = min(t2p) > 2 * pr,
    margin_mpm = marg[["mpm"]], margin_hpm = marg[["hpm"]], margin_rival = marg[["rival"]],
    size_T = length(T), lmin_T = lmin_cor(Xs, T), lmin_S0 = lmin_cor(Xs, S0),
    m1 = m1, lmin_greedy_m1 = path[m1], m2 = m2, lmin_greedy_m2 = path[m2],
    pi_S0 = r$pi_S0, pi_ratio = (1 - r$pi_S0) / sqrt(log(n) / n),
    lambda_min_S0_regen = lam, lambda_min_S0_stored = r$lambda_min_S0_stored, beta_min_regen = bmin, beta_min_stored = r$beta_min_stored,
    rel_err_lambda = abs(lam - r$lambda_min_S0_stored) / abs(r$lambda_min_S0_stored), rel_err_bmin = abs(bmin - r$beta_min_stored) / abs(r$beta_min_stored),
    stringsAsFactors = FALSE)
  if (doscore) {
    pre <- v3_preprocess(d$X, d$y, dup_components = FALSE)
    ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
    F0 <- v3_score(ctx, S0)$F; Fh <- v3_score(ctx, r$hpm)$F
    out$F_S0_regen <- F0; out$F_S0_stored <- r$logpost_S0; out$F_hpm_regen <- Fh; out$F_hpm_stored <- r$logpost_hpm
    out$abs_err_F_S0 <- abs(F0 - r$logpost_S0); out$abs_err_F_hpm <- abs(Fh - r$logpost_hpm)
  }
  out$cpu_sec <- proc.time()[["elapsed"]] - t0
  out
}
t0 <- Sys.time()
res <- mclapply(sel, function(i) tryCatch(fit_one(i), error = function(e) { message("ERROR fit ", i, ": ", conditionMessage(e)); NULL }),
                mc.cores = cores, mc.preschedule = FALSE)
ok <- !vapply(res, is.null, TRUE)
cat(sprintf("[%s] %d/%d ok, wall %.0f s, summed per-fit time %.0f s (+gen_data not included in cpu_sec)\n", tag, sum(ok), length(res),
            as.numeric(difftime(Sys.time(), t0, units = "secs")), sum(vapply(res[ok], function(x) x$cpu_sec, 0))))
D <- do.call(rbind, res[ok]); saveRDS(list(D = D, idx = sel, wall = as.numeric(difftime(Sys.time(), t0, units = "secs"))), file.path(TC, sprintf("cache/p1_part_%s.rds", tag)))
