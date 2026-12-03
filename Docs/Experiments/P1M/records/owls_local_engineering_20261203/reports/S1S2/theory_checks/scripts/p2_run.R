#!/usr/bin/env Rscript
# p2_run.R -- per-fit P2 quantities (E4, E5, E6), LIST VIEW. Rscript p2_run.R --tag NAME --subset all|priority|rest|sample [--nsample 20] [--cores 16]
# Thread env vars (OPENBLAS/OMP/FLEXIBLAS_NUM_THREADS=1) must be set IN THE SHELL before starting R.
suppressMessages(library(parallel))
args <- commandArgs(TRUE); getarg <- function(k, d) if (length(i <- which(args == k))) args[i + 1] else d
tag <- getarg("--tag", "run"); subset <- getarg("--subset", "all"); cores <- as.integer(getarg("--cores", "16")); nsample <- as.integer(getarg("--nsample", "20"))
TC <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/theory_checks"
H <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"; RUNS <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs"
source(file.path(H, "harness/generate.R")); source(file.path(TC, "scripts/p2_lib.R"))
CORE <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/ext/smcbvs_core@7100bb3b"
suppressPackageStartupMessages(library(Rcpp)); source(file.path(CORE, "v3.R"))
st <- read.delim(file.path(H, "specs/settings.tsv"), colClasses = c(setting_id = "character", beta_type = "character"))
recs <- readRDS(file.path(TC, "cache/records.rds"))
meta <- st[match(vapply(recs, `[[`, "", "setting_id"), st$setting_id), ]
prio <- (meta$suite == 1 & meta$snr >= 2) | (meta$suite == 2 & meta$nu >= 2.07)
sel <- switch(subset, all = seq_along(recs), priority = which(prio), rest = which(!prio),
              sample = { set.seed(20261127); c(sample(which(meta$suite == 1), nsample %/% 4), sample(which(meta$suite == 2), nsample - nsample %/% 4)) })
cat(sprintf("[%s] subset=%s: %d fits, cores=%d\n", tag, subset, length(sel), cores))
INCL_MIN <- 1e-3

fit_one <- function(i) {
  r <- recs[[i]]; row <- st[st$setting_id == r$setting_id, ]; t0 <- proc.time()[["elapsed"]]
  x <- readRDS(file.path(RUNS, r$setting_id, sprintf("rep_%03d.rds", r$rep)))
  stopifnot(identical(x$setting_id, r$setting_id), x$rep == r$rep)
  base <- data.frame(setting_id = r$setting_id, rep = r$rep, n = r$n, p = r$p, s0 = r$s0, status = r$status, stringsAsFactors = FALSE)
  tm <- x$extra$top_models
  if (!identical(x$extra$status, "ok") || !is.data.frame(tm) || !nrow(tm)) { base$note <- "no top_models (fit not ok)"; return(list(fit = base, models = NULL, bbar = NULL)) }
  d <- gen_data(row, r$rep); S0 <- d$support; n <- d$meta$n; p <- d$meta$p
  stopifnot(identical(as.integer(S0), as.integer(r$support)), d$data_seed == r$data_seed)
  pre <- v3_preprocess(d$X, d$y, dup_components = FALSE)
  ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
  Xe <- pre$X; ye <- pre$y; K <- min(length(pre$kept), n %/% 2)
  sd_y <- sqrt(var(d$y)); sd_j <- pre$col_sd * pre$col_max     # column SD on the raw scale: v3_standardise divides by max|x| first
  # engine's y SD on raw scale: s_y = y_max * sd (preprocess); check against sd(y)
  stopifnot(abs(pre$s_y / sd_y - 1) < 1e-10)
  sig_true <- d$sigma2; beta_true <- d$beta               # raw scale
  models <- lapply(tm$model, parse_model)
  Fre <- numeric(nrow(tm)); Ee <- Er <- Qr <- numeric(nrow(tm)); Qerr <- numeric(nrow(tm)); bstr_e <- bstr_s <- character(nrow(tm))
  Bsum <- numeric(length(pre$kept))                              # sum_S w_S beta*_S  (internal positions, engine scale)
  Isum <- numeric(length(pre$kept))                              # sum_S w_S 1{j in S}
  w <- tm$weight_list / sum(tm$weight_list); cover <- sum(tm$weight_list)
  for (m in seq_along(models)) {
    S <- models[[m]]; Sint <- match(S, pre$kept); stopifnot(!anyNA(Sint))
    sc <- v3_score(ctx, S); Fre[m] <- sc$F
    pm <- p2_post_model(Xe, ye, Sint, n, Q = sc$Q)
    Qerr[m] <- if (length(S)) abs(sc$Q - pm$Q_closed) / sc$Q else 0
    Ee[m] <- pm$Esig2; Er[m] <- pm$Esig2 * var(d$y) / (sum(ye^2) / (n - 1))
    bstr_e[m] <- fmt_sparse(S, pm$beta); bstr_s[m] <- fmt_sparse(S, sd_y * pm$beta)
    if (length(S)) { Bsum[Sint] <- Bsum[Sint] + w[m] * pm$beta; Isum[Sint] <- Isum[Sint] + w[m] }
  }
  # ---- E4 per fit ----
  Esig_eng <- sum(w * Ee); Esig_raw <- sum(w * Er)
  bbar_eng <- numeric(p); bbar_eng[pre$kept] <- Bsum; incl <- numeric(p); incl[pre$kept] <- Isum
  bbar_std <- sd_y * bbar_eng                                      # scale() scale (P1): beta_std = sd_y beta*
  sdfull <- rep(NA_real_, p); sdfull[pre$kept] <- sd_j
  bbar_raw <- bbar_std / sdfull                                    # raw coefficient scale
  sdall <- apply(d$X, 2, sd); btrue_std <- beta_true * sdall      # true coefficient on the scale() scale
  err_std <- sum((bbar_std - btrue_std)^2); err_raw <- sum((replace(bbar_raw, is.na(bbar_raw), 0) - beta_true)^2)
  err_std_S0 <- sum((bbar_std[S0] - btrue_std[S0])^2); err_std_off <- err_std - err_std_S0
  keep <- which(incl > INCL_MIN)
  pip <- x$pip
  bb <- if (length(keep)) data.frame(setting_id = r$setting_id, rep = r$rep, j = keep, incl_list = incl[keep], pip_stored = pip[keep],
         betabar_eng = bbar_eng[keep], betabar_std = bbar_std[keep], betabar_raw = bbar_raw[keep], in_S0 = keep %in% S0, beta_true_std = btrue_std[keep]) else NULL
  U <- sort(unique(unlist(models)))
  # ---- E6: MPM ----
  mpm <- sort(as.integer(x$selected)); sig_mpm_raw <- NA_real_
  if (length(mpm) <= K && all(mpm %in% pre$kept)) { sm <- v3_score(ctx, mpm); sig_mpm_raw <- (0.01 + sm$Q / 2) / (0.01 + n / 2 - 1) * var(d$y) / (sum(ye^2) / (n - 1)) }
  sh_stored <- x$diag_post$sigma_hat$value %||% NA_real_
  # ---- E5 ----
  szm <- x$extra$list_size_mass; szs <- tm$size; pos <- szm$mass > 0
  maxpos <- if (any(pos)) max(szm$size[pos]) else NA_integer_
  fit <- cbind(base, data.frame(K = K, sigma2_true = sig_true, n_top = nrow(tm), top50_coverage = cover,
    # E4
    Esig2_list_eng = Esig_eng, Esig2_list_raw = Esig_raw, ratio_Esig2_list = Esig_raw / sig_true,
    err2_betabar_std = err_std, err2_betabar_std_S0 = err_std_S0, err2_betabar_std_off = err_std_off, err2_betabar_raw = err_raw,
    norm2_beta_true_std = sum(btrue_std^2),
    n_incl_gt_1e3 = length(keep), n_union_top50 = length(U), n_pip_gt_1e3 = sum(pip > INCL_MIN), pip_gt_1e3_outside_union = sum(pip[-U] > INCL_MIN),
    max_pip_outside_union = if (length(U) < p) max(pip[-U]) else 0, sum_pip_outside_union = sum(pip[-U]),
    # E5
    max_size_top50 = max(szs), max_size_pos_mass = maxpos, mass_size_ge_Km2 = sum(szm$mass[szm$size >= K - 2]), mass_size_eq_K = sum(szm$mass[szm$size == K]),
    cap_binds_top50 = any(szs == K), cap_binds_store = isTRUE(maxpos == K), top_store_full = isTRUE(x$extra$top_store_full), top_store_n = x$extra$top_store_n,
    store_mass_total = sum(szm$mass),
    # E6
    sigma_mpm_raw_recomputed = if (is.na(sig_mpm_raw)) NA_real_ else sqrt(sig_mpm_raw), sigma_hat_stored = sh_stored,
    sigma2_mpm_raw = if (is.na(sig_mpm_raw)) NA_real_ else sig_mpm_raw, ratio_sigma2_mpm = sig_mpm_raw / sig_true,
    size_mpm = length(mpm), size_hpm = length(x$summary$hpm), exact = isTRUE(x$success),
    # validation
    max_abs_dF = max(abs(Fre - tm$F)), max_rel_dQ = max(Qerr), n_models_scored = nrow(tm),
    abs_err_sigma_hat = abs(sqrt(sig_mpm_raw) - sh_stored), stringsAsFactors = FALSE))
  fit$cpu_sec <- proc.time()[["elapsed"]] - t0
  mod <- data.frame(setting_id = r$setting_id, rep = r$rep, rank = tm$rank, size = tm$size, F_stored = tm$F, F_rescored = Fre, weight_list = tm$weight_list,
                    weight_renorm_top50 = w, model = tm$model, Esig2_S_eng = Ee, Esig2_S_raw = Er, beta_eng = bstr_e, beta_scale = bstr_s, stringsAsFactors = FALSE)
  list(fit = fit, models = mod, bbar = bb)
}
`%||%` <- function(a, b) if (is.null(a)) b else a
t0 <- Sys.time()
res <- mclapply(sel, function(i) tryCatch(fit_one(i), error = function(e) { message("ERROR fit ", i, ": ", conditionMessage(e)); NULL }), mc.cores = cores, mc.preschedule = FALSE)
ok <- !vapply(res, is.null, TRUE)
wall <- as.numeric(difftime(Sys.time(), t0, units = "secs"))
fits <- do.call(rbind, lapply(res[ok], function(z) { f <- z$fit; if (!"note" %in% names(f)) f$note <- NA_character_; f }))
cat(sprintf("[%s] %d/%d ok, wall %.0f s, summed per-fit time %.0f s\n", tag, sum(ok), length(res), wall, sum(fits$cpu_sec, na.rm = TRUE)))
saveRDS(list(fits = res[ok] |> lapply(`[[`, "fit"), models = lapply(res[ok], `[[`, "models"), bbar = lapply(res[ok], `[[`, "bbar"), idx = sel, wall = wall),
        file.path(TC, sprintf("cache/p2_part_%s.rds", tag)))
