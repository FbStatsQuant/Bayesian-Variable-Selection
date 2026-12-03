#!/usr/bin/env Rscript
# x2_analysis.R -- SMC-PERF X2 decision analysis (R1 and R2 against R0, plus all "Also reported" items).
# Implements JOINT_PLAN.md §3 X2 mechanically without modifying any pre-declared definition.
#
# Usage:
#   OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19 \
#     Rscript x2_analysis.R --records-dir DIR --reps 141-160 --tranches a,b,c --out-dir OUTDIR
#
# Options:
#   --records-dir DIR   Records directory (<setting>/rep_<RRR>.rds) or verify patched fits dir (<setting>_rep<RRR>.rds)
#   --reps SPEC         Rep range/list (e.g. "141-160", "1-100", "1,2,5-10") or "all" [default: 141-160]
#   --tranches SPEC     Comma-separated X1 tranches among a,b,c,d (optional)
#   --settings SPEC     Comma-separated setting IDs or "all" (optional; if neither tranches nor settings given, uses a,b,c)
#   --out-dir DIR       Output directory for X2_RESULT.md and TSV tables [default: .]
#   --cores N           Parallel cores for reading/E1 regeneration [default: 4]
#   --boot-B N          Paired within-cell bootstrap resamples [default: 10000]
#   --boot-seed N       RNG seed for paired bootstrap [default: 20261127]
#   --settings-tsv FILE Path to specs/settings.tsv
#   --skip-e1           If present, skip data regeneration for Theory E1 predictor (min t^2 > 2 * price)

Sys.setenv(
  OMP_NUM_THREADS = "1",
  OPENBLAS_NUM_THREADS = "1",
  MKL_NUM_THREADS = "1",
  BLIS_NUM_THREADS = "1",
  VECLIB_MAXIMUM_THREADS = "1"
)
suppressPackageStartupMessages(library(parallel))
options(width = 200, scipen = 6)

`%||%` <- function(a, b) if (is.null(a) || length(a) == 0L) b else a

ENG_DEFAULT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
SETTINGS_TSV_DEFAULT <- file.path(ENG_DEFAULT, "perf_engine/harness_pilot/specs/settings.tsv")
GENERATE_R_DEFAULT <- file.path(ENG_DEFAULT, "perf_engine/harness_pilot/harness/generate.R")

# Pre-declared X1 tranches from JOINT_PLAN.md §3 X1
TRANCHES <- list(
  a = c("S2_010", "S2_020", "S2_030", "S2_040", "S2_050", "S2_060",
        "S1_03", "S1_04", "S1_11", "S1_12"),
  b = c("S2_070", "S2_080", "S2_090", "S2_100", "S2_110", "S2_120"),
  c = c("S2_009", "S2_019", "S2_029", "S2_039", "S2_049", "S2_059",
        "S2_069", "S2_079", "S2_089", "S2_099", "S2_109", "S2_119"),
  d = c("S2_006", "S2_056")
)

parse_args <- function(args) {
  opt <- list(
    records_dir = NULL,
    reps = "141-160",
    tranches = NULL,
    settings = NULL,
    out_dir = ".",
    cores = 4L,
    boot_B = 10000L,
    boot_seed = 20261127L,
    settings_tsv = SETTINGS_TSV_DEFAULT,
    generate_r = GENERATE_R_DEFAULT,
    skip_e1 = FALSE
  )
  i <- 1L
  while (i <= length(args)) {
    k <- args[i]
    if (k == "--skip-e1") {
      opt$skip_e1 <- TRUE
      i <- i + 1L
    } else if (grepl("^--", k)) {
      if (i + 1L > length(args)) stop("Missing value for ", k)
      key <- gsub("-", "_", sub("^--", "", k))
      val <- args[i + 1L]
      if (!key %in% names(opt)) stop("Unknown option: ", k)
      if (key %in% c("cores", "boot_B", "boot_seed")) val <- as.integer(val)
      opt[[key]] <- val
      i <- i + 2L
    } else {
      stop("Unexpected positional argument: ", k)
    }
  }
  if (is.null(opt$records_dir)) stop("--records-dir is required")
  opt
}

parse_reps <- function(x) {
  x <- gsub("[[:space:]]", "", as.character(x))
  if (tolower(x) == "all") return(NULL)
  if (!grepl("^[0-9]+(-[0-9]+)?(,[0-9]+(-[0-9]+)?)*$", x)) {
    stop("--reps: expected LO-HI, comma list, or 'all', got '", x, "'")
  }
  r <- unlist(lapply(strsplit(x, ",")[[1]], function(t) {
    b <- as.integer(strsplit(t, "-")[[1]])
    if (length(b) == 2L) {
      if (b[1] > b[2]) stop("--reps invalid range: ", t)
      seq.int(b[1], b[2])
    } else {
      b
    }
  }))
  sort(unique(as.integer(r)))
}

resolve_settings <- function(tranches_spec, settings_spec, all_settings) {
  out <- character(0)
  if (!is.null(tranches_spec) && nzchar(tranches_spec)) {
    ts <- tolower(trimws(strsplit(tranches_spec, ",")[[1]]))
    bad <- setdiff(ts, names(TRANCHES))
    if (length(bad)) stop("Unknown tranche(s): ", paste(bad, collapse = ", "))
    out <- c(out, unlist(TRANCHES[ts], use.names = FALSE))
  }
  if (!is.null(settings_spec) && nzchar(settings_spec)) {
    if (tolower(trimws(settings_spec)) == "all") {
      out <- c(out, all_settings)
    } else {
      ss <- trimws(strsplit(settings_spec, ",")[[1]])
      out <- c(out, ss)
    }
  }
  if (length(out) == 0L) {
    out <- unlist(TRANCHES[c("a", "b", "c")], use.names = FALSE)
  }
  unique(out)
}

# Discover record files (supports standard <dir>/<setting>/rep_<RRR>.rds and flat verify <dir>/<setting>_rep<RRR>.rds)
discover_files <- function(records_dir, target_settings, target_reps) {
  if (!dir.exists(records_dir)) stop("records-dir does not exist: ", records_dir)
  flat <- Sys.glob(file.path(records_dir, "*_rep*.rds"))
  nested <- Sys.glob(file.path(records_dir, "*", "rep_*.rds"))
  if (length(nested) > 0L) {
    mode <- "records"
    df <- data.frame(
      file = sort(nested),
      setting_id = basename(dirname(sort(nested))),
      rep = as.integer(sub("^rep_([0-9]+)\\.rds$", "\\1", basename(sort(nested)))),
      stringsAsFactors = FALSE
    )
  } else if (length(flat) > 0L) {
    mode <- "verify"
    bn <- basename(sort(flat))
    df <- data.frame(
      file = sort(flat),
      setting_id = sub("_rep[0-9]+\\.rds$", "", bn),
      rep = as.integer(sub("^.*_rep([0-9]+)\\.rds$", "\\1", bn)),
      stringsAsFactors = FALSE
    )
  } else {
    stop("No record RDS files found in ", records_dir)
  }
  df <- df[df$setting_id %in% target_settings, , drop = FALSE]
  if (!is.null(target_reps)) {
    df <- df[df$rep %in% target_reps, , drop = FALSE]
  }
  df <- df[order(df$setting_id, df$rep), , drop = FALSE]
  list(mode = mode, files = df)
}

# Map a verify patched fit (list(fit, adapter, meta)) into the exact harness_pilot record schema
map_verify_to_record <- function(obj, setting_row) {
  ft <- obj$fit
  ad <- obj$adapter
  mt <- obj$meta
  beta <- gen_beta(setting_row)
  S0 <- which(beta != 0)
  vmu <- quad_ar1(beta, as.numeric(setting_row$rho))
  sigma2 <- if (as.integer(setting_row$suite) == 1L) 1 else vmu / as.numeric(setting_row$nu)
  st <- ad$extra$status %||% "ok"
  status <- if (identical(st, "ok")) "ok" else if (grepl("^failed", st)) st else paste0("failed: ", st)
  keep <- setdiff(names(ad$extra), c("json_summary", grep("^\\.", names(ad$extra), value = TRUE)))
  ex <- ad$extra[keep]
  # Mirror harness_pilot/smc/fit_smcbvs.R export additions from fit object
  if (!is.null(ft)) {
    if (is.null(ex$pip_r) && !is.null(ft$pip_r)) ex$pip_r <- ft$pip_r
    if (is.null(ex$final_models) && !is.null(ft$final_models)) ex$final_models <- ft$final_models
    if (is.null(ex$max_size_visited) && !is.null(ft$max_size_visited)) ex$max_size_visited <- ft$max_size_visited
  }
  list(
    setting_id = mt$setting,
    method = "smcbvs",
    rep = as.integer(mt$rep),
    status = status,
    suite = as.integer(setting_row$suite),
    cell = as.integer(setting_row$cell),
    n = as.integer(setting_row$n),
    p = as.integer(setting_row$p),
    s0 = length(S0),
    data_seed = mt$data_seed,
    method_seed = mt$method_seed,
    support = as.integer(S0),
    sigma2 = sigma2,
    selected = sort(as.integer(ad$selected %||% integer(0))),
    pip = ad$pip,
    diag_post = NULL,
    extra = ex
  )
}

# Theory E1 functions (exact copies of theory_checks/scripts/p1_lib.R)
e1_partial_t2 <- function(Xs, y, S0, sigma2) {
  X0 <- Xs[, S0, drop = FALSE]
  G <- crossprod(X0)
  Gi <- chol2inv(chol(G))
  th <- drop(Gi %*% crossprod(X0, y))
  th^2 / diag(Gi) / sigma2
}

e1_price <- function(n, p, s0) {
  log((2 * p - 1 - s0) / s0) + 0.5 * log(n + 1)
}

clean_set <- function(x) {
  if (is.null(x) || length(x) == 0L) return(integer(0))
  x <- suppressWarnings(as.integer(x))
  x <- x[is.finite(x) & !is.na(x) & x >= 1L]
  sort(unique(x))
}

# R3: Zhat-weighted MPM over the four islands from pip_r and raw log_Z_r
compute_r3 <- function(pip_r, log_Z_r) {
  if (is.null(pip_r) || is.null(log_Z_r)) return(list(avail = FALSE, sel = NULL))
  P <- as.matrix(pip_r)
  lz <- as.numeric(log_Z_r)
  if (!is.matrix(P) || ncol(P) != length(lz) || length(lz) == 0L || any(!is.finite(lz))) {
    return(list(avail = FALSE, sel = NULL))
  }
  lw <- lz - max(lz)
  w <- exp(lw)
  w <- w / sum(w)
  pip_w <- drop(P %*% w)
  rn <- rownames(P)
  orig <- if (!is.null(rn) && length(rn) == nrow(P)) as.integer(rn) else seq_len(nrow(P))
  sel <- sort(as.integer(orig[!is.na(pip_w) & pip_w > 0.5]))
  list(avail = TRUE, sel = sel)
}

score_rule <- function(S, S0) {
  s0 <- length(S0)
  tp <- sum(S %in% S0)
  fp <- sum(!(S %in% S0))
  fn <- s0 - tp
  ex <- (tp == s0) && (fp == 0L)
  ham <- fn + fp
  den <- 2 * tp + fp + fn
  f1 <- if (den > 0) (2 * tp) / den else 1.0
  c(tp = tp, fp = fp, fn = fn, exact = as.integer(ex), ham = ham, f1 = f1)
}

stratum_of <- function(suite, snr, nu) {
  ifelse(
    suite == 1L,
    ifelse(!is.na(snr) & snr >= 2, "S1_strong", "S1_weak"),
    ifelse(
      !is.na(nu) & abs(nu - 6) < 1e-6, "S2_nu6",
      ifelse(!is.na(nu) & abs(nu - 3.52) < 1e-6, "S2_nu3.52", "S2_low_nu")
    )
  )
}

# One-sided exact McNemar test (binomial upper tail at W with W + L trials; p = 1 if W + L == 0)
mcnemar_exact_one_sided <- function(W, L) {
  W <- as.integer(W); L <- as.integer(L)
  n_disc <- W + L
  if (n_disc <= 0L) return(1.0)
  pbinom(W - 1L, size = n_disc, prob = 0.5, lower.tail = FALSE)
}

# Extract one fit row
read_one_fit <- function(file_path, mode, setting_row, compute_e1) {
  raw <- readRDS(file_path)
  r <- if (mode == "verify" || (!is.null(raw$fit) && !is.null(raw$adapter) && !is.null(raw$meta))) {
    map_verify_to_record(raw, setting_row)
  } else {
    raw
  }
  sid <- as.character(r$setting_id %||% setting_row$setting_id)
  rep_i <- as.integer(r$rep)
  ok <- identical(r$status, "ok")
  S0 <- sort(as.integer(r$support))
  s0 <- length(S0)
  e <- r$extra %||% list()

  r3_info <- if (ok) compute_r3(e$pip_r, e$log_Z_r) else list(avail = !is.null(e$pip_r), sel = integer(0))

  if (!ok) {
    # Terminal failure counts as empty selection for all rules
    S_r0 <- integer(0); S_r1 <- integer(0); S_r2 <- integer(0)
    S_r3 <- if (r3_info$avail) integer(0) else NULL
  } else {
    S_r0 <- clean_set(r$selected)
    S_r1 <- clean_set(e$hpm)
    S_r2 <- clean_set(e$mpm_list)
    S_r3 <- r3_info$sel
  }

  m0 <- score_rule(S_r0, S0)
  m1 <- score_rule(S_r1, S0)
  m2 <- score_rule(S_r2, S0)
  m3 <- if (!is.null(S_r3)) score_rule(S_r3, S0) else c(tp = NA_real_, fp = NA_real_, fn = NA_real_, exact = NA_integer_, ham = NA_real_, f1 = NA_real_)

  log_Z <- if (ok && !is.null(e$log_Z)) as.numeric(e$log_Z) else NA_real_
  log_Z_list <- if (ok && !is.null(e$log_Z_list)) as.numeric(e$log_Z_list) else NA_real_
  raw_gap <- if (is.finite(log_Z) && is.finite(log_Z_list)) log_Z_list - log_Z else NA_real_
  ev_flag <- isTRUE(is.finite(raw_gap) && raw_gap > 1)

  # Strong-S1 S0+1 check (MPM is S0 plus exactly one null variable)
  is_s0_plus_1 <- ok && (m0[["tp"]] == s0) && (m0[["fp"]] == 1)
  extra_var <- NA_integer_
  extra_var_pip <- NA_real_
  if (is_s0_plus_1) {
    ev_vec <- setdiff(S_r0, S0)
    if (length(ev_vec) == 1L) {
      extra_var <- as.integer(ev_vec)
      if (!is.null(r$pip) && length(r$pip) >= extra_var) {
        extra_var_pip <- as.numeric(r$pip[extra_var])
      }
    }
  }
  dp <- r$diag_post %||% list()
  logpost_S0 <- if (!is.null(dp$logpost_S0)) as.numeric(dp$logpost_S0) else NA_real_
  logpost_hpm <- if (!is.null(dp$logpost_hpm)) as.numeric(dp$logpost_hpm) else NA_real_
  logpost_hpm_minus_S0 <- if (is.finite(logpost_hpm) && is.finite(logpost_S0)) logpost_hpm - logpost_S0 else NA_real_

  # Theory E1 predictor: min_t2 > 2 * price
  min_t2 <- NA_real_; e1_pr <- NA_real_; ratio_t2_pr <- NA_real_; gt2price <- NA
  if (compute_e1) {
    d <- gen_data(setting_row, rep_i)
    if (!identical(as.integer(d$support), S0)) {
      stop("Support mismatch on ", sid, " rep ", rep_i)
    }
    if (!is.null(r$data_seed) && is.finite(r$data_seed) && as.numeric(d$data_seed) != as.numeric(r$data_seed)) {
      stop("data_seed mismatch on ", sid, " rep ", rep_i)
    }
    Xs <- scale(d$X)
    attr(Xs, "scaled:center") <- NULL
    attr(Xs, "scaled:scale") <- NULL
    t2 <- e1_partial_t2(Xs, d$y, S0, d$sigma2)
    min_t2 <- min(t2)
    e1_pr <- e1_price(d$meta$n, d$meta$p, s0)
    ratio_t2_pr <- min_t2 / e1_pr
    gt2price <- min_t2 > 2 * e1_pr
  }

  r3_diff_r0 <- if (!is.null(S_r3)) !identical(S_r3, S_r0) else NA

  data.frame(
    setting_id = sid,
    rep = rep_i,
    suite = as.integer(setting_row$suite),
    cell = as.integer(setting_row$cell),
    n = as.integer(setting_row$n),
    p = as.integer(setting_row$p),
    s0 = s0,
    rho = as.numeric(setting_row$rho),
    snr = as.numeric(setting_row$snr),
    nu = as.numeric(setting_row$nu),
    beta_type = as.character(setting_row$beta_type),
    stratum = stratum_of(as.integer(setting_row$suite), as.numeric(setting_row$snr), as.numeric(setting_row$nu)),
    status = as.character(r$status %||% "unknown"),
    failed = !ok,
    r3_avail = r3_info$avail,
    r3_diff_r0 = r3_diff_r0,
    tp0 = m0[["tp"]], fp0 = m0[["fp"]], fn0 = m0[["fn"]], exact0 = m0[["exact"]], ham0 = m0[["ham"]], f1_0 = m0[["f1"]],
    tp1 = m1[["tp"]], fp1 = m1[["fp"]], fn1 = m1[["fn"]], exact1 = m1[["exact"]], ham1 = m1[["ham"]], f1_1 = m1[["f1"]],
    tp2 = m2[["tp"]], fp2 = m2[["fp"]], fn2 = m2[["fn"]], exact2 = m2[["exact"]], ham2 = m2[["ham"]], f1_2 = m2[["f1"]],
    tp3 = m3[["tp"]], fp3 = m3[["fp"]], fn3 = m3[["fn"]], exact3 = m3[["exact"]], ham3 = m3[["ham"]], f1_3 = m3[["f1"]],
    log_Z = log_Z,
    log_Z_list = log_Z_list,
    raw_gap = raw_gap,
    ev_flag = ev_flag,
    is_s0_plus_1 = is_s0_plus_1,
    extra_var = extra_var,
    extra_var_pip = extra_var_pip,
    logpost_hpm_minus_S0 = logpost_hpm_minus_S0,
    min_t2 = min_t2,
    e1_price = e1_pr,
    ratio_min_t2_price = ratio_t2_pr,
    gt2price = gt2price,
    stringsAsFactors = FALSE
  )
}

summarise_subset <- function(df, label) {
  n <- nrow(df)
  if (n == 0L) return(NULL)
  has_r3 <- any(df$r3_avail) && all(!is.na(df$exact3[df$r3_avail]))
  r3_sub <- if (has_r3) df[df$r3_avail, , drop = FALSE] else NULL
  data.frame(
    group = label,
    n_fits = n,
    n_failed = sum(df$failed),
    n_ev_flag = sum(df$ev_flag),
    ev_flag_rate = mean(df$ev_flag),
    exact_R0 = sum(df$exact0), exact_rate_R0 = mean(df$exact0),
    exact_R1 = sum(df$exact1), exact_rate_R1 = mean(df$exact1),
    exact_R2 = sum(df$exact2), exact_rate_R2 = mean(df$exact2),
    exact_R3 = if (has_r3) sum(r3_sub$exact3) else NA_integer_,
    exact_rate_R3 = if (has_r3) mean(r3_sub$exact3) else NA_real_,
    ham_R0 = mean(df$ham0), ham_R1 = mean(df$ham1), ham_R2 = mean(df$ham2),
    ham_R3 = if (has_r3) mean(r3_sub$ham3) else NA_real_,
    f1_R0 = mean(df$f1_0), f1_R1 = mean(df$f1_1), f1_R2 = mean(df$f1_2),
    f1_R3 = if (has_r3) mean(r3_sub$f1_3) else NA_real_,
    tp_R0 = mean(df$tp0), tp_R1 = mean(df$tp1), tp_R2 = mean(df$tp2),
    tp_R3 = if (has_r3) mean(r3_sub$tp3) else NA_real_,
    fp_R0 = mean(df$fp0), fp_R1 = mean(df$fp1), fp_R2 = mean(df$fp2),
    fp_R3 = if (has_r3) mean(r3_sub$fp3) else NA_real_,
    R1_vs_R0_W = sum(df$exact1 == 1L & df$exact0 == 0L),
    R1_vs_R0_L = sum(df$exact1 == 0L & df$exact0 == 1L),
    R1_vs_R0_dExact = mean(df$exact1 - df$exact0),
    R1_vs_R0_dHam = mean(df$ham1 - df$ham0),
    R1_vs_R0_sd_dHam = if (n > 1L) sd(df$ham1 - df$ham0) else NA_real_,
    R2_vs_R0_W = sum(df$exact2 == 1L & df$exact0 == 0L),
    R2_vs_R0_L = sum(df$exact2 == 0L & df$exact0 == 1L),
    R2_vs_R0_dExact = mean(df$exact2 - df$exact0),
    R2_vs_R0_dHam = mean(df$ham2 - df$ham0),
    R2_vs_R0_sd_dHam = if (n > 1L) sd(df$ham2 - df$ham0) else NA_real_,
    R2_vs_R1_W = sum(df$exact2 == 1L & df$exact1 == 0L),
    R2_vs_R1_L = sum(df$exact2 == 0L & df$exact1 == 1L),
    R2_vs_R1_dExact = mean(df$exact2 - df$exact1),
    R2_vs_R1_dHam = mean(df$ham2 - df$ham1),
    R2_vs_R1_sd_dHam = if (n > 1L) sd(df$ham2 - df$ham1) else NA_real_,
    R3_vs_R0_W = if (has_r3) sum(r3_sub$exact3 == 1L & r3_sub$exact0 == 0L) else NA_integer_,
    R3_vs_R0_L = if (has_r3) sum(r3_sub$exact3 == 0L & r3_sub$exact0 == 1L) else NA_integer_,
    R3_vs_R0_dExact = if (has_r3) mean(r3_sub$exact3 - r3_sub$exact0) else NA_real_,
    R3_vs_R0_dHam = if (has_r3) mean(r3_sub$ham3 - r3_sub$ham0) else NA_real_,
    n_r3_diff_r0 = if (has_r3) sum(r3_sub$r3_diff_r0, na.rm = TRUE) else NA_integer_,
    stringsAsFactors = FALSE
  )
}

# Paired within-cell bootstrap (10,000 resamples, RNG seed 20261127)
run_paired_bootstrap <- function(df, groups_list, B = 10000L, seed = 20261127L) {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  set.seed(as.integer(seed))
  has_r3 <- all(df$r3_avail) && all(!is.na(df$exact3))

  contrasts <- list(
    list(name = "R1-R0", metric = "exact", vec = df$exact1 - df$exact0),
    list(name = "R2-R0", metric = "exact", vec = df$exact2 - df$exact0),
    list(name = "R2-R1", metric = "exact", vec = df$exact2 - df$exact1),
    list(name = "R1-R0", metric = "hamming", vec = df$ham1 - df$ham0),
    list(name = "R2-R0", metric = "hamming", vec = df$ham2 - df$ham0),
    list(name = "R2-R1", metric = "hamming", vec = df$ham2 - df$ham1)
  )
  if (has_r3) {
    contrasts <- c(contrasts, list(
      list(name = "R3-R0", metric = "exact", vec = df$exact3 - df$exact0),
      list(name = "R3-R0", metric = "hamming", vec = df$ham3 - df$ham0)
    ))
  }

  # Cell-by-cell resampling indices: draw once per cell so every contrast & group is strictly paired
  cells <- sort(unique(df$setting_id))
  cell_rows <- split(seq_len(nrow(df)), df$setting_id)
  # Pre-allocate accumulators per (group, contrast)
  grp_names <- names(groups_list)
  grp_cells <- lapply(groups_list, function(idx) unique(df$setting_id[idx]))
  grp_n <- vapply(groups_list, length, 1L)
  n_c <- length(contrasts)
  acc <- lapply(grp_names, function(g) replicate(n_c, numeric(B), simplify = FALSE))
  names(acc) <- grp_names

  for (cid in cells) {
    rows_c <- cell_rows[[cid]]
    m_c <- length(rows_c)
    # m_c x B matrix of resampled positions within this cell
    idx_mat <- matrix(sample.int(m_c, m_c * B, replace = TRUE), nrow = m_c, ncol = B)
    # Which groups contain this cell?
    active_g <- which(vapply(grp_cells, function(gc) cid %in% gc, TRUE))
    if (!length(active_g)) next
    for (ci in seq_len(n_c)) {
      vals_c <- contrasts[[ci]]$vec[rows_c]
      # Vectorized column sums of resampled cell values
      csum <- colSums(matrix(vals_c[idx_mat], nrow = m_c, ncol = B))
      for (gi in active_g) {
        acc[[gi]][[ci]] <- acc[[gi]][[ci]] + csum
      }
    }
  }

  out_rows <- list()
  for (gi in seq_along(grp_names)) {
    g <- grp_names[gi]
    idx <- groups_list[[gi]]
    n_g <- length(idx)
    if (n_g == 0L) next
    for (ci in seq_len(n_c)) {
      boot_means <- acc[[gi]][[ci]] / n_g
      est <- mean(contrasts[[ci]]$vec[idx])
      qs <- as.numeric(quantile(boot_means, probs = c(0.025, 0.975), names = FALSE))
      out_rows[[length(out_rows) + 1L]] <- data.frame(
        group = g,
        n_fits = n_g,
        contrast = contrasts[[ci]]$name,
        metric = contrasts[[ci]]$metric,
        estimate = est,
        ci_low = qs[1],
        ci_high = qs[2],
        boot_sd = sd(boot_means),
        B = B,
        seed = seed,
        stringsAsFactors = FALSE
      )
    }
  }
  do.call(rbind, out_rows)
}

fmt_num <- function(x, d = 4) ifelse(is.na(x), "NA", sprintf(paste0("%.", d, "f"), x))
fmt_signed <- function(x, d = 4) ifelse(is.na(x), "NA", sprintf(paste0("%+.", d, "f"), x))
fmt_p <- function(x) ifelse(is.na(x), "NA", ifelse(x > 0 & x < 1e-4, sprintf("%.3e", x), sprintf("%.6f", x)))

main <- function() {
  opt <- parse_args(commandArgs(TRUE))
  dir.create(opt$out_dir, recursive = TRUE, showWarnings = FALSE)

  source(opt$generate_r, local = FALSE)
  st_tab <- read_settings(opt$settings_tsv)
  target_settings <- resolve_settings(opt$tranches, opt$settings, st_tab$setting_id)
  target_reps <- parse_reps(opt$reps)

  disc <- discover_files(opt$records_dir, target_settings, target_reps)
  f_df <- disc$files
  if (nrow(f_df) == 0L) {
    stop("No matching records found in ", opt$records_dir,
         " for settings=(", paste(head(target_settings, 5), collapse = ","), "...)",
         " reps=", opt$reps)
  }

  # Expected vs found check
  n_expected <- if (!is.null(target_reps)) length(target_settings) * length(target_reps) else NA_integer_
  n_found <- nrow(f_df)
  n_missing <- if (!is.na(n_expected)) n_expected - n_found else 0L

  st_map <- split(st_tab, st_tab$setting_id)
  compute_e1 <- !isTRUE(opt$skip_e1)

  rows <- mclapply(seq_len(nrow(f_df)), function(i) {
    sid <- f_df$setting_id[i]
    read_one_fit(f_df$file[i], disc$mode, st_map[[sid]], compute_e1 = compute_e1)
  }, mc.cores = max(1L, min(opt$cores, nrow(f_df))))

  # Check for worker errors
  errs <- vapply(rows, function(x) inherits(x, "try-error") || is.null(x), TRUE)
  if (any(errs)) stop("Failed reading ", sum(errs), " record(s)")

  D <- do.call(rbind, rows)
  D <- D[order(D$setting_id, D$rep), , drop = FALSE]
  rownames(D) <- NULL

  # Write master per-fit table
  write.table(D, file.path(opt$out_dir, "x2_per_fit.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  # --- By-cell summary ---
  cell_ids <- sort(unique(D$setting_id))
  by_cell_list <- lapply(cell_ids, function(cid) {
    sub_df <- D[D$setting_id == cid, , drop = FALSE]
    s <- summarise_subset(sub_df, cid)
    meta <- st_map[[cid]][1, c("suite", "cell", "n", "p", "s0", "rho", "snr", "nu", "beta_type")]
    cbind(setting_id = cid, meta, stratum = sub_df$stratum[1], s[, setdiff(names(s), "group"), drop = FALSE])
  })
  by_cell <- do.call(rbind, by_cell_list)
  write.table(by_cell, file.path(opt$out_dir, "x2_by_cell.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  # --- By-stratum & suite summary ---
  groups_idx <- list(
    S2_nu6 = which(D$stratum == "S2_nu6"),
    S1_strong = which(D$stratum == "S1_strong"),
    S2_nu3.52 = which(D$stratum == "S2_nu3.52"),
    S2_X2_pooled = which(D$stratum %in% c("S2_nu6", "S2_nu3.52")),
    feasible_pooled = which(D$stratum %in% c("S1_strong", "S2_nu6", "S2_nu3.52")),
    S1_all = which(D$suite == 1L),
    S2_all = which(D$suite == 2L),
    all = seq_len(nrow(D))
  )
  # Include weak/low strata if present
  if (any(D$stratum == "S1_weak")) groups_idx$S1_weak <- which(D$stratum == "S1_weak")
  if (any(D$stratum == "S2_low_nu")) groups_idx$S2_low_nu <- which(D$stratum == "S2_low_nu")

  non_empty_groups <- groups_idx[vapply(groups_idx, length, 1L) > 0L]
  by_stratum <- do.call(rbind, lapply(names(non_empty_groups), function(g) {
    summarise_subset(D[non_empty_groups[[g]], , drop = FALSE], g)
  }))
  write.table(by_stratum, file.path(opt$out_dir, "x2_by_stratum_suite.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  # --- Paired within-cell bootstrap (10,000 resamples, seed 20261127) ---
  boot_df <- run_paired_bootstrap(D, non_empty_groups, B = opt$boot_B, seed = opt$boot_seed)
  write.table(boot_df, file.path(opt$out_dir, "x2_bootstrap_ci.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  # --- Evidence flag rate and each rule inside flagged/unflagged fits ---
  ev_rows <- list()
  for (g in names(non_empty_groups)) {
    sub_df <- D[non_empty_groups[[g]], , drop = FALSE]
    for (fl in c(TRUE, FALSE)) {
      sf <- sub_df[sub_df$ev_flag == fl, , drop = FALSE]
      if (nrow(sf) > 0L) {
        s <- summarise_subset(sf, g)
        s$ev_flagged <- fl
        s$parent_n <- nrow(sub_df)
        s$share_of_parent <- nrow(sf) / nrow(sub_df)
        ev_rows[[length(ev_rows) + 1L]] <- s
      }
    }
  }
  ev_df <- do.call(rbind, ev_rows)
  write.table(ev_df, file.path(opt$out_dir, "x2_evidence_flagged.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  # --- Theory E1 predictor (min t^2 > 2 * price) ---
  e1_df <- NULL
  if (compute_e1) {
    e1_subsets <- list(
      all = seq_len(nrow(D)),
      S1_strong = which(D$stratum == "S1_strong"),
      S2_nu6 = which(D$stratum == "S2_nu6"),
      S2_nu3.52 = which(D$stratum == "S2_nu3.52"),
      S2_nu6_n50_bt1_or_rho0 = which(D$stratum == "S2_nu6" & D$n == 50L & (D$beta_type == "1" | D$rho == 0)),
      S2_nu6_n100_bt1_or_rho0 = which(D$stratum == "S2_nu6" & D$n == 100L & (D$beta_type == "1" | D$rho == 0)),
      S2_nu6_bt2_rho_gt0 = which(D$stratum == "S2_nu6" & D$beta_type == "2" & D$rho > 0),
      S2_nu3.52_n50_bt1_or_rho0 = which(D$stratum == "S2_nu3.52" & D$n == 50L & (D$beta_type == "1" | D$rho == 0)),
      S2_nu3.52_n100_bt1_or_rho0 = which(D$stratum == "S2_nu3.52" & D$n == 100L & (D$beta_type == "1" | D$rho == 0)),
      S2_nu3.52_bt2_rho_gt0 = which(D$stratum == "S2_nu3.52" & D$beta_type == "2" & D$rho > 0)
    )
    e1_rows <- list()
    for (nm in names(e1_subsets)) {
      idx <- e1_subsets[[nm]]
      if (!length(idx)) next
      sub_df <- D[idx, , drop = FALSE]
      for (pred in c(TRUE, FALSE)) {
        sp <- sub_df[!is.na(sub_df$gt2price) & sub_df$gt2price == pred, , drop = FALSE]
        has_r3_p <- nrow(sp) > 0L && any(sp$r3_avail)
        e1_rows[[length(e1_rows) + 1L]] <- data.frame(
          group = nm,
          gt2price = pred,
          n_fits = nrow(sp),
          exact_R0 = sum(sp$exact0), rate_R0 = if (nrow(sp)) mean(sp$exact0) else NA_real_,
          exact_R1 = sum(sp$exact1), rate_R1 = if (nrow(sp)) mean(sp$exact1) else NA_real_,
          exact_R2 = sum(sp$exact2), rate_R2 = if (nrow(sp)) mean(sp$exact2) else NA_real_,
          exact_R3 = if (has_r3_p) sum(sp$exact3[sp$r3_avail]) else NA_integer_,
          rate_R3 = if (has_r3_p) mean(sp$exact3[sp$r3_avail]) else NA_real_,
          stringsAsFactors = FALSE
        )
      }
    }
    e1_df <- do.call(rbind, e1_rows)
    write.table(e1_df, file.path(opt$out_dir, "x2_e1_predictor.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
  }

  # --- Strong-S1 S0+1 cases (ASI gap of §1) ---
  s1_s0p1 <- D[D$stratum == "S1_strong" & D$is_s0_plus_1,
               c("setting_id", "rep", "n", "p", "snr", "extra_var", "extra_var_pip",
                 "exact0", "exact1", "exact2", "exact3", "fp1", "fp2", "logpost_hpm_minus_S0"),
               drop = FALSE]
  write.table(s1_s0p1, file.path(opt$out_dir, "x2_strong_s1_s0plus1.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  # ============================================================================
  # PRE-DECLARED X2 TESTS & DECISION RULE (JOINT_PLAN.md §3 X2)
  # ============================================================================
  df_nu6 <- D[D$stratum == "S2_nu6", , drop = FALSE]
  df_s1 <- D[D$stratum == "S1_strong", , drop = FALSE]
  df_nu352 <- D[D$stratum == "S2_nu3.52", , drop = FALSE]
  df_s2_x2 <- D[D$stratum %in% c("S2_nu6", "S2_nu3.52"), , drop = FALSE]

  n_nu6 <- nrow(df_nu6)
  n_s1 <- nrow(df_s1)
  n_nu352 <- nrow(df_nu352)
  n_s2_x2 <- nrow(df_s2_x2)

  # P1 & P2 on S2 nu = 6
  if (n_nu6 > 0L) {
    W1 <- sum(df_nu6$exact1 == 1L & df_nu6$exact0 == 0L)
    L1 <- sum(df_nu6$exact1 == 0L & df_nu6$exact0 == 1L)
    W2 <- sum(df_nu6$exact2 == 1L & df_nu6$exact0 == 0L)
    L2 <- sum(df_nu6$exact2 == 0L & df_nu6$exact0 == 1L)
    p1_raw <- mcnemar_exact_one_sided(W1, L1)
    p2_raw <- mcnemar_exact_one_sided(W2, L2)
    p_holm <- p.adjust(c(p1_raw, p2_raw), method = "holm")
    P1_R1 <- p_holm[1] <= 0.05
    P1_R2 <- p_holm[2] <= 0.05
    gain1 <- (W1 - L1) / n_nu6
    gain2 <- (W2 - L2) / n_nu6
    P2_R1 <- gain1 >= 0.02
    P2_R2 <- gain2 >= 0.02
  } else {
    W1 <- L1 <- W2 <- L2 <- NA_integer_
    p1_raw <- p2_raw <- NA_real_
    p_holm <- c(NA_real_, NA_real_)
    gain1 <- gain2 <- NA_real_
    P1_R1 <- P1_R2 <- P2_R1 <- P2_R2 <- NA
  }

  # G1 on strong S1: exact(rule) >= exact(R0)
  if (n_s1 > 0L) {
    ex_s1_R0 <- sum(df_s1$exact0)
    ex_s1_R1 <- sum(df_s1$exact1)
    ex_s1_R2 <- sum(df_s1$exact2)
    G1_R1 <- ex_s1_R1 >= ex_s1_R0
    G1_R2 <- ex_s1_R2 >= ex_s1_R0
  } else {
    ex_s1_R0 <- ex_s1_R1 <- ex_s1_R2 <- NA_integer_
    G1_R1 <- G1_R2 <- NA
  }

  # G2: mean paired Hamming diff (rule - R0) <= +0.05 in each stratum run
  g2_check <- function(sub_df) {
    if (nrow(sub_df) == 0L) {
      return(list(tested = FALSE, n = 0L, d1 = NA_real_, d2 = NA_real_, pass1 = NA, pass2 = NA))
    }
    d1 <- mean(sub_df$ham1 - sub_df$ham0)
    d2 <- mean(sub_df$ham2 - sub_df$ham0)
    list(tested = TRUE, n = nrow(sub_df), d1 = d1, d2 = d2, pass1 = (d1 <= 0.05), pass2 = (d2 <= 0.05))
  }
  G2_nu6 <- g2_check(df_nu6)
  G2_s1 <- g2_check(df_s1)
  G2_nu352 <- g2_check(df_nu352)

  # Combine G2 across all run strata
  g2_eval_rule <- function(p_nu6, p_s1, p_352) {
    vals <- c(p_nu6, p_s1, p_352)
    vals <- vals[!is.na(vals)]
    if (!length(vals)) return(NA)
    all(vals)
  }
  G2_R1 <- g2_eval_rule(G2_nu6$pass1, G2_s1$pass1, G2_nu352$pass1)
  G2_R2 <- g2_eval_rule(G2_nu6$pass2, G2_s1$pass2, G2_nu352$pass2)

  # Overall rule pass: requires P1, P2, G1, G2 all tested and TRUE
  required_present <- (n_nu6 > 0L) && (n_s1 > 0L)
  pass_R1 <- if (required_present) isTRUE(P1_R1 && P2_R1 && G1_R1 && G2_R1) else NA
  pass_R2 <- if (required_present) isTRUE(P1_R2 && P2_R2 && G1_R2 && G2_R2) else NA

  # Tie rule (when both pass): R2 if mean(ham_R2 - ham_R1) < -0.05 over all X2 S2 fits run; else R1
  tie_dHam_R2_minus_R1 <- if (n_s2_x2 > 0L) mean(df_s2_x2$ham2 - df_s2_x2$ham1) else NA_real_
  tie_winner <- if (!is.na(tie_dHam_R2_minus_R1)) {
    if (tie_dHam_R2_minus_R1 < -0.05) "R2" else "R1"
  } else {
    NA_character_
  }

  tranche_c_absent <- (n_nu352 == 0L)
  if (!required_present) {
    decision <- "INCOMPLETE (primary S2 nu=6 and/or guard strong-S1 stratum absent; decision rule cannot fire)"
  } else if (!pass_R1 && !pass_R2) {
    decision <- "Option 0: keep v3.1.1 as is (R0)"
  } else if (pass_R1 && !pass_R2) {
    decision <- "Option 1a: recommend R1 (HPM)"
  } else if (!pass_R1 && pass_R2) {
    decision <- "Option 1b: recommend R2 (list-PIP MPM)"
  } else {
    if (tie_winner == "R2") {
      decision <- "Option 1b: recommend R2 (list-PIP MPM) via Hamming tie-break"
    } else {
      decision <- "Option 1a: recommend R1 (HPM) via Hamming tie-break"
    }
  }
  if (required_present && tranche_c_absent) {
    decision <- paste0(decision, " [NOTE: tranche c absent; G2 at S2 nu=3.52 is UNTESTED]")
  }

  pf_str <- function(x) if (is.na(x)) "UNTESTED" else if (isTRUE(x)) "PASS" else "FAIL"

  # ============================================================================
  # WRITE X2_RESULT.md
  # ============================================================================
  lines <- character(0)
  add <- function(...) lines <<- c(lines, paste0(...))

  add("# X2 Decision Analysis Result")
  add("")
  add("- **Records dir:** `", normalizePath(opt$records_dir, mustWork = FALSE), "` (detected format: `", disc$mode, "`)")
  add("- **Reps requested:** `", opt$reps, "` | **Tranches:** `", opt$tranches %||% "(none)", "` | **Settings:** `", opt$settings %||% "(default)" , "`")
  add("- **Fits loaded:** ", n_found,
      if (!is.na(n_expected)) paste0(" / ", n_expected, " expected (missing: ", n_missing, ")") else "",
      " | **Terminal failures:** ", sum(D$failed), " (counted as empty selection for all rules)")
  add("- **Stratum counts:** S2 nu=6: ", n_nu6, " | strong S1: ", n_s1, " | S2 nu=3.52: ", n_nu352,
      if (any(D$stratum == "S1_weak")) paste0(" | S1 weak: ", sum(D$stratum == "S1_weak")) else "",
      if (any(D$stratum == "S2_low_nu")) paste0(" | S2 low nu: ", sum(D$stratum == "S2_low_nu")) else "")
  add("- **R3 (`pip_r`) availability:** ", sum(D$r3_avail), " / ", nrow(D), " fits")
  add("")
  add("## Decision")
  add("")
  add("**Recommendation:** ", decision)
  add("")

  add("## Pre-declared Tests and Guards (JOINT_PLAN.md §3 X2)")
  add("")
  add("| Check | Stratum (n) | R1 (HPM) vs R0 | R1 Status | R2 (list-PIP MPM) vs R0 | R2 Status |")
  add("|---|---|---|---|---|---|")
  add(sprintf("| **P1** (exact 1-sided McNemar, Holm family 0.05) | S2 nu=6 (%d) | W=%s, L=%s, p_raw=%s, p_holm=%s | **%s** | W=%s, L=%s, p_raw=%s, p_holm=%s | **%s** |",
              n_nu6,
              ifelse(is.na(W1), "NA", W1), ifelse(is.na(L1), "NA", L1), fmt_p(p1_raw), fmt_p(p_holm[1]), pf_str(P1_R1),
              ifelse(is.na(W2), "NA", W2), ifelse(is.na(L2), "NA", L2), fmt_p(p2_raw), fmt_p(p_holm[2]), pf_str(P1_R2)))
  add(sprintf("| **P2** ((W-L)/N_primary >= 0.02) | S2 nu=6 (%d) | (W-L)/%d = %s%s | **%s** | (W-L)/%d = %s%s | **%s** |",
              n_nu6, n_nu6, fmt_signed(gain1, 4),
              if (n_nu6 > 0L && n_nu6 != 240L) sprintf(" [n!=240]") else "", pf_str(P2_R1),
              n_nu6, fmt_signed(gain2, 4),
              if (n_nu6 > 0L && n_nu6 != 240L) sprintf(" [n!=240]") else "", pf_str(P2_R2)))
  add(sprintf("| **G1** (exact(rule) >= exact(R0)) | strong S1 (%d) | %s vs R0=%s (%s) | **%s** | %s vs R0=%s (%s) | **%s** |",
              n_s1,
              ifelse(is.na(ex_s1_R1), "NA", ex_s1_R1), ifelse(is.na(ex_s1_R0), "NA", ex_s1_R0),
              ifelse(is.na(ex_s1_R1), "NA", sprintf("%+d", ex_s1_R1 - ex_s1_R0)), pf_str(G1_R1),
              ifelse(is.na(ex_s1_R2), "NA", ex_s1_R2), ifelse(is.na(ex_s1_R0), "NA", ex_s1_R0),
              ifelse(is.na(ex_s1_R2), "NA", sprintf("%+d", ex_s1_R2 - ex_s1_R0)), pf_str(G1_R2)))
  add(sprintf("| **G2a** (mean dHam <= +0.05) | S2 nu=6 (%d) | dHam = %s | **%s** | dHam = %s | **%s** |",
              G2_nu6$n, fmt_signed(G2_nu6$d1, 4), pf_str(G2_nu6$pass1), fmt_signed(G2_nu6$d2, 4), pf_str(G2_nu6$pass2)))
  add(sprintf("| **G2b** (mean dHam <= +0.05) | strong S1 (%d) | dHam = %s | **%s** | dHam = %s | **%s** |",
              G2_s1$n, fmt_signed(G2_s1$d1, 4), pf_str(G2_s1$pass1), fmt_signed(G2_s1$d2, 4), pf_str(G2_s1$pass2)))
  add(sprintf("| **G2c** (mean dHam <= +0.05) | S2 nu=3.52 (%d) | dHam = %s | **%s** | dHam = %s | **%s** |",
              G2_nu352$n, fmt_signed(G2_nu352$d1, 4), pf_str(G2_nu352$pass1), fmt_signed(G2_nu352$d2, 4), pf_str(G2_nu352$pass2)))
  add(sprintf("| **Overall Rule Pass** (P1 & P2 & G1 & G2) | — | — | **%s** | — | **%s** |",
              pf_str(pass_R1), pf_str(pass_R2)))
  add("")

  add("### Tie Rule")
  add("")
  if (n_s2_x2 > 0L) {
    add(sprintf("- Mean Hamming over all X2 S2 fits run (n = %d): R1 = %.4f, R2 = %.4f, R2 - R1 = %+.4f (threshold: < -0.05 favours R2; otherwise R1).",
                n_s2_x2, mean(df_s2_x2$ham1), mean(df_s2_x2$ham2), tie_dHam_R2_minus_R1))
    add(sprintf("- Tie-break outcome (if both pass): **%s**.", tie_winner))
  } else {
    add("- **UNTESTED** (no X2 S2 fits present).")
  }
  add("")

  # --- Summary by stratum & suite ---
  add("## Summary by Stratum and Suite")
  add("")
  add("| Group | n | Exact R0 / R1 / R2 (/ R3) | Ham R0 / R1 / R2 (/ R3) | F1 R0 / R1 / R2 | R1-R0 (W, L, dHam) | R2-R0 (W, L, dHam) | EV flag (%) |")
  add("|---|---|---|---|---|---|---|---|")
  for (i in seq_len(nrow(by_stratum))) {
    r <- by_stratum[i, ]
    r3_ex_s <- if (!is.na(r$exact_R3)) paste0(" / ", r$exact_R3) else ""
    r3_hm_s <- if (!is.na(r$ham_R3)) sprintf(" / %.3f", r$ham_R3) else ""
    add(sprintf("| %s | %d | %d / %d / %d%s | %.3f / %.3f / %.3f%s | %.3f / %.3f / %.3f | %d, %d, %+.3f | %d, %d, %+.3f | %d (%.1f%%) |",
                r$group, r$n_fits,
                r$exact_R0, r$exact_R1, r$exact_R2, r3_ex_s,
                r$ham_R0, r$ham_R1, r$ham_R2, r3_hm_s,
                r$f1_R0, r$f1_R1, r$f1_R2,
                r$R1_vs_R0_W, r$R1_vs_R0_L, r$R1_vs_R0_dHam,
                r$R2_vs_R0_W, r$R2_vs_R0_L, r$R2_vs_R0_dHam,
                r$n_ev_flag, 100 * r$ev_flag_rate))
  }
  add("")

  # --- Also reported highlights ---
  add("## Also Reported (No Decision)")
  add("")

  # 1. Bootstrap CIs (key strata)
  add(sprintf("### 1. Paired Within-Cell Bootstrap 95%% Intervals (B = %d, seed = %d)", opt$boot_B, opt$boot_seed))
  add("")
  key_boot <- boot_df[boot_df$group %in% c("S2_nu6", "S1_strong", "S2_nu3.52", "S2_X2_pooled", "all") &
                        boot_df$contrast %in% c("R1-R0", "R2-R0", "R2-R1", "R3-R0"), , drop = FALSE]
  add("| Group | Contrast | Metric | Estimate | 95% CI |")
  add("|---|---|---|---|---|")
  for (i in seq_len(nrow(key_boot))) {
    r <- key_boot[i, ]
    add(sprintf("| %s | %s | %s | %+.4f | [%+.4f, %+.4f] |",
                r$group, r$contrast, r$metric, r$estimate, r$ci_low, r$ci_high))
  }
  add("")

  # 2. Evidence-flagged fits
  add("### 2. Evidence Flag Rate (raw gap `log_Z_list - log_Z > 1`) and Rules Inside Flagged Fits")
  add("")
  ev_all_fl <- ev_df[ev_df$group %in% c("S2_nu6", "S1_strong", "S2_nu3.52", "all") & ev_df$ev_flagged, , drop = FALSE]
  if (nrow(ev_all_fl) > 0L) {
    add("| Group | Flagged / Total (Rate) | Exact R0 / R1 / R2 (/ R3) | Ham R0 / R1 / R2 | R1-R0 W, L | R2-R0 W, L |")
    add("|---|---|---|---|---|---|")
    for (i in seq_len(nrow(ev_all_fl))) {
      r <- ev_all_fl[i, ]
      r3s <- if (!is.na(r$exact_R3)) paste0(" / ", r$exact_R3) else ""
      add(sprintf("| %s | %d / %d (%.2f%%) | %d / %d / %d%s | %.3f / %.3f / %.3f | %d, %d | %d, %d |",
                  r$group, r$n_fits, r$parent_n, 100 * r$share_of_parent,
                  r$exact_R0, r$exact_R1, r$exact_R2, r3s,
                  r$ham_R0, r$ham_R1, r$ham_R2,
                  r$R1_vs_R0_W, r$R1_vs_R0_L, r$R2_vs_R0_W, r$R2_vs_R0_L))
    }
  } else {
    add("- 0 evidence-flagged fits (`raw_gap > 1`) across all loaded records.")
  }
  add("")

  # 3. R3 (Zhat-weighted MPM over four islands)
  add("### 3. R3 (Zhat-Weighted MPM Over Four Islands from `pip_r`)")
  add("")
  if (any(D$r3_avail)) {
    r3_df <- D[D$r3_avail, , drop = FALSE]
    add(sprintf("- Available on %d / %d fits. R3 differs from R0 in %d fits (%.2f%%).",
                nrow(r3_df), nrow(D), sum(r3_df$r3_diff_r0, na.rm = TRUE),
                100 * mean(r3_df$r3_diff_r0, na.rm = TRUE)))
    add(sprintf("- Overall on R3-available fits: exact R0=%d, R3=%d (R3 vs R0: W=%d, L=%d), R1=%d, R2=%d; mean Hamming R0=%.3f, R3=%.3f (dHam=%+.4f), R1=%.3f, R2=%.3f.",
                sum(r3_df$exact0), sum(r3_df$exact3),
                sum(r3_df$exact3 == 1L & r3_df$exact0 == 0L), sum(r3_df$exact3 == 0L & r3_df$exact0 == 1L),
                sum(r3_df$exact1), sum(r3_df$exact2),
                mean(r3_df$ham0), mean(r3_df$ham3), mean(r3_df$ham3 - r3_df$ham0),
                mean(r3_df$ham1), mean(r3_df$ham2)))
  } else {
    add("- **Unavailable** (`extra$pip_r` is not present in these records; degrades gracefully).")
  }
  add("")

  # 4. Theory E1 predictor
  add("### 4. Exact Recovery Given Theory E1 Predictor (`min t^2 > 2 * price`)")
  add("")
  if (!is.null(e1_df) && nrow(e1_df) > 0L) {
    add("| Group | Predictor (`min t^2 > 2*price`) | n | Exact R0 (rate) | Exact R1 (rate) | Exact R2 (rate) | Exact R3 (rate) |")
    add("|---|---|---|---|---|---|---|")
    for (i in seq_len(nrow(e1_df))) {
      r <- e1_df[i, ]
      r3_c <- if (!is.na(r$exact_R3)) sprintf("%d (%s)", r$exact_R3, fmt_num(r$rate_R3, 3)) else "NA"
      add(sprintf("| %s | %s | %d | %d (%s) | %d (%s) | %d (%s) | %s |",
                  r$group, ifelse(r$gt2price, "YES", "NO"), r$n_fits,
                  r$exact_R0, fmt_num(r$rate_R0, 3),
                  r$exact_R1, fmt_num(r$rate_R1, 3),
                  r$exact_R2, fmt_num(r$rate_R2, 3), r3_c))
    }
  } else {
    add("- Skipped (`--skip-e1` was set).")
  }
  add("")

  # 5. Strong-S1 S0+1 cases
  add("### 5. Strong-S1 `S0 + 1` Cases (ASI Gap of §1)")
  add("")
  if (n_s1 > 0L) {
    n_non_exact_s1 <- sum(df_s1$exact0 == 0L)
    n_s0p1 <- nrow(s1_s0p1)
    add(sprintf("- Strong-S1 fits: %d total; R0 non-exact: %d; of which `R0 = S0 + 1 null variable`: **%d**.",
                n_s1, n_non_exact_s1, n_s0p1))
    if (n_s0p1 > 0L) {
      add(sprintf("- Among the %d `S0 + 1` fits: R1 exact in **%d**, R2 exact in **%d**%s.",
                  n_s0p1, sum(s1_s0p1$exact1), sum(s1_s0p1$exact2),
                  if (any(!is.na(s1_s0p1$exact3))) sprintf(", R3 exact in **%d**", sum(s1_s0p1$exact3, na.rm = TRUE)) else ""))
    }
  } else {
    add("- No strong-S1 fits loaded.")
  }
  add("")

  # Tables list
  add("## Output Tables")
  add("")
  add("- `x2_per_fit.tsv`: per-fit metrics for R0, R1, R2, R3, evidence gap, S0+1 indicator, E1 min t^2 / price.")
  add("- `x2_by_cell.tsv`: exact, Hamming, F1, TP, FP and paired comparisons by setting.")
  add("- `x2_by_stratum_suite.tsv`: aggregated by stratum and suite.")
  add("- `x2_bootstrap_ci.tsv`: paired within-cell bootstrap 95% intervals.")
  add("- `x2_evidence_flagged.tsv`: evidence flag rate and rule performance inside flagged/unflagged fits.")
  if (compute_e1) add("- `x2_e1_predictor.tsv`: exact recovery stratified by Theory's E1 predictor `min t^2 > 2 * price`.")
  add("- `x2_strong_s1_s0plus1.tsv`: listing of strong-S1 fits where `R0 = S0 + 1`.")
  add("")

  # Ambiguities for the designers
  add("## Ambiguities for the Designers")
  add("")
  add("1. **P2 denominator when `n(S2 nu=6) != 240`:** JOINT_PLAN §3 X2 writes `(W - L)/240 >= 0.02`. Here implemented as `(W - L) / N_primary >= 0.02` (identical when `N_primary = 240`), flagging when `N_primary != 240`.")
  add("2. **P1 boundary:** Holm-adjusted one-sided exact McNemar test is evaluated as `p_holm <= 0.05` (exact binomial probabilities are dyadic rationals so equality is unreachable).")
  add("3. **Tie-break S2 pool:** \"all fresh S2 fits run\" is implemented as the X2 S2 strata run (`S2 nu=6` plus `S2 nu=3.52` if tranche c is present), excluding tranche d (`S2_006, S2_056`, designated \"X4 guard only\" in §3 X1), and strict `< -0.05` (`mean(ham_R2 - ham_R1) < -0.05`) for \"lower than R1's by more than 0.05\".")
  add("4. **Bootstrap CI type:** JOINT_PLAN specifies 10,000 resamples within cell with seed 20261127 without naming percentile vs BCa; implemented as nonparametric percentile 95% CI `[q_0.025, q_0.975]` with shared within-cell resample indices across all contrasts.")
  add("5. **R3 island weighting & threshold:** Implemented with raw island `log_Z_r` (softmax-stabilized `w_r = exp(log_Z_r - max) / sum`), `pip_zhat = pip_r %*% w_r`, and strict threshold `pip_zhat > 0.5` (matching R0 and R2).")

  writeLines(lines, file.path(opt$out_dir, "X2_RESULT.md"))
  cat(sprintf("Wrote X2_RESULT.md and TSV tables to %s (n=%d fits; decision: %s)\n",
              opt$out_dir, nrow(D), decision))
}

main()
