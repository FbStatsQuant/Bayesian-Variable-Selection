#!/usr/bin/env Rscript
# x5c_evidence.R -- SMC-PERF X5c evidence replay (Fix E) & B's sign-off particle outside-mass audit (+ Gate G-M readout).
# Reuses designer_B/evidence_fix/check.R replay routine against frozen v3_run.R and Fix E core/v3_run.R (read-only).
#
# Usage:
#   OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19 \
#     Rscript x5c_evidence.R --records-dir DIR --reps 141-160 --tranches a,b,c --out-dir OUTDIR
#
# Options:
#   --records-dir DIR   Records directory (<setting>/rep_<RRR>.rds) or verify patched fits dir (<setting>_rep<RRR>.rds)
#   --reps SPEC         Rep range/list (e.g. "141-160", "1-100") or "all" [default: 141-160]
#   --tranches SPEC     Comma-separated X1 tranches among a,b,c,d (optional)
#   --settings SPEC     Comma-separated setting IDs or "all" (optional; if neither tranches nor settings given, uses a,b,c)
#   --out-dir DIR       Output directory for X5C_RESULT.md and TSV tables [default: .]
#   --cores N           Parallel cores [default: 4]
#   --settings-tsv FILE Path to specs/settings.tsv
#   --frozen-core DIR   Frozen v3.1.1 core directory (read-only)
#   --fix-e-run FILE    Fix E v3_run.R path (read-only)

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
FROZEN_CORE_DEFAULT <- file.path(ENG_DEFAULT, "ext/smcbvs_core@7100bb3b")
FIX_E_RUN_DEFAULT <- file.path(ENG_DEFAULT, "reports/S1S2/perf/designer_B/evidence_fix/core/v3_run.R")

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
    settings_tsv = SETTINGS_TSV_DEFAULT,
    generate_r = GENERATE_R_DEFAULT,
    frozen_core = FROZEN_CORE_DEFAULT,
    fix_e_run = FIX_E_RUN_DEFAULT
  )
  i <- 1L
  while (i <= length(args)) {
    k <- args[i]
    if (grepl("^--", k)) {
      if (i + 1L > length(args)) stop("Missing value for ", k)
      key <- gsub("-", "_", sub("^--", "", k))
      val <- args[i + 1L]
      if (!key %in% names(opt)) stop("Unknown option: ", k)
      if (key == "cores") val <- as.integer(val)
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

# Canonical non-empty model key (avoids R's empty-string indexing pitfall where v[""] returns NA)
vec_to_key <- function(S) {
  S <- as.integer(S)
  if (length(S) == 0L) return("empty")
  paste(sort(S), collapse = ",")
}

str_to_key <- function(s) {
  if (is.na(s) || !nzchar(s) || s == "(empty model)") return("empty")
  paste(sort(as.integer(strsplit(s, ",", fixed = TRUE)[[1]])), collapse = ",")
}

clean_set <- function(x) {
  if (is.null(x) || length(x) == 0L) return(integer(0))
  x <- suppressWarnings(as.integer(x))
  x <- x[is.finite(x) & !is.na(x) & x >= 1L]
  sort(unique(x))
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

map_verify_to_record <- function(obj, setting_row) {
  ft <- obj$fit
  ad <- obj$adapter
  mt <- obj$meta
  st <- ad$extra$status %||% "ok"
  status <- if (identical(st, "ok")) "ok" else if (grepl("^failed", st)) st else paste0("failed: ", st)
  keep <- setdiff(names(ad$extra), c("json_summary", grep("^\\.", names(ad$extra), value = TRUE)))
  ex <- ad$extra[keep]
  if (!is.null(ft)) {
    if (is.null(ex$pip_r) && !is.null(ft$pip_r)) ex$pip_r <- ft$pip_r
    if (is.null(ex$final_models) && !is.null(ft$final_models)) ex$final_models <- ft$final_models
    if (is.null(ex$max_size_visited) && !is.null(ft$max_size_visited)) ex$max_size_visited <- ft$max_size_visited
    # Retain full top_store when mapped from verify fits so full-store outside mass is exercised
    if (is.null(ex$top_store) && !is.null(ft$top_store)) ex$top_store <- ft$top_store
  }
  list(
    setting_id = mt$setting,
    rep = as.integer(mt$rep),
    status = status,
    selected = sort(as.integer(ad$selected %||% integer(0))),
    pip = ad$pip,
    extra = ex
  )
}

# Reused replay check from designer_B/evidence_fix/check.R
make_replay_checker <- function(frozen_core, fix_e_run) {
  base_env <- new.env(parent = baseenv())
  source(file.path(frozen_core, "v3_run.R"), local = base_env)
  var_env <- new.env(parent = baseenv())
  source(fix_e_run, local = var_env)

  replay_one <- function(raw, ref, bound, status = "completed", lower95 = NULL) {
    m0 <- if (is.finite(raw) && is.finite(ref)) raw - ref else NA_real_
    l95 <- if (!is.null(lower95) && is.finite(lower95)) lower95 else raw + log(0.05)
    x <- list(status = status, log_Z = raw, log_Z_rel_m0 = ref, log_m0 = m0, log_Z_lower95 = l95)
    lf <- list(log_Z_list = bound)
    a <- base_env$v3_add_list_fields(x, lf)
    b <- var_env$v3_add_list_fields(x, lf)
    pre_identical <- identical(a, b[names(a)])
    expected <- if (identical(status, "completed") && is.finite(bound)) max(raw, bound) else raw
    expected_lower <- if (is.finite(bound)) max(l95, bound) else l95
    report_ok <- identical(b$log_Z_report, expected) && identical(b$log_Z_lower95_report, expected_lower)
    list(
      pre_identical = pre_identical,
      report_ok = report_ok,
      raw = raw,
      bound = bound,
      report = b$log_Z_report,
      raw_gap = b$evidence_raw_gap,
      reported_gap = if (is.finite(bound) && is.finite(b$log_Z_report)) bound - b$log_Z_report else NA_real_,
      lower95_raw = l95,
      lower95_report = b$log_Z_lower95_report
    )
  }

  # Unit self-tests identical to designer_B/evidence_fix/check.R
  u1 <- replay_one(-10, 0, NA_real_)
  u2 <- replay_one(-10, 0, -11, "exact")
  u3 <- replay_one(-10, 0, -9)
  u4 <- identical(var_env$v3_add_list_fields(list(status = "resource_limit"), list()), list(status = "resource_limit"))
  stopifnot(u1$pre_identical, u1$report_ok,
            u2$pre_identical, u2$report_ok,
            u3$pre_identical, u3$report_ok, u4)
  replay_one
}

# Quantify list mass outside exported terminal particle populations (+ Gate G-M u)
compute_particle_outside_mass <- function(e, log_Z_list) {
  fm <- e$final_models
  tm <- e$top_models
  ts <- e$top_store
  if (is.null(fm) || !length(fm)) {
    return(list(
      has_particles = FALSE, has_full_store = FALSE,
      total_particles = NA_integer_, n_unique_final = NA_integer_,
      max_size_visited = NA_integer_,
      cov50 = if (!is.null(tm) && nrow(tm)) sum(as.numeric(tm$weight_list)) else NA_real_,
      outside_mass_full = NA_real_, underweighted_full = NA_real_,
      absent_mass_top50 = NA_real_, absent_share_top50 = NA_real_,
      outside_mass_upper = NA_real_,
      u_gm = NA_real_, u_gm_raw = NA_real_,
      w_hpm = if (!is.null(tm) && nrow(tm)) as.numeric(tm$weight_list[1]) else NA_real_,
      particles_at_hpm = NA_real_,
      island_absent_top50_max = NA_real_
    ))
  }

  # Pool terminal particles across all islands
  isl_keys <- lapply(fm, function(isl) vapply(isl$models, vec_to_key, ""))
  isl_cnts <- lapply(fm, function(isl) as.numeric(isl$counts))
  all_keys <- unlist(isl_keys, use.names = FALSE)
  all_cnts <- unlist(isl_cnts, use.names = FALSE)
  tot_N <- sum(all_cnts)
  pm_tab <- tapply(all_cnts, all_keys, sum) / tot_N
  pm <- setNames(as.numeric(pm_tab), names(pm_tab))
  used_keys <- names(pm)

  # Top-50 top_models metrics
  cov50 <- NA_real_; absent_top50 <- NA_real_; absent_share_top50 <- NA_real_
  outside_upper <- NA_real_; u_gm <- NA_real_; u_gm_raw <- NA_real_
  w_hpm <- NA_real_; p_hpm <- NA_real_; isl_abs_max <- NA_real_

  if (!is.null(tm) && is.data.frame(tm) && nrow(tm) > 0L) {
    keys50 <- vapply(tm$model, str_to_key, "")
    w50 <- as.numeric(tm$weight_list)
    cov50 <- sum(w50)
    absent_top50 <- sum(w50[!(keys50 %in% used_keys)])
    absent_share_top50 <- if (cov50 > 0) absent_top50 / cov50 else NA_real_
    outside_upper <- absent_top50 + max(0, 1 - cov50)
    m50 <- unname(pm[keys50])
    m50[is.na(m50)] <- 0
    # Gate G-M (JOINT_PLAN.md §3 X6): u = sum_k max(0, w_k - m_k) / sum_k w_k over top-50
    u_gm_raw <- sum(pmax(0, w50 - m50))
    u_gm <- if (cov50 > 0) u_gm_raw / cov50 else NA_real_
    w_hpm <- w50[1]
    p_hpm <- m50[1]
    isl_abs <- vapply(isl_keys, function(ks) sum(w50[!(keys50 %in% ks)]), 0)
    isl_abs_max <- max(isl_abs)
  }

  # Full-store metrics (when top_store is available, e.g. verify fits)
  has_full <- !is.null(ts) && !is.null(ts$models) && length(ts$value) > 0L && is.finite(log_Z_list)
  outside_full <- NA_real_; underw_full <- NA_real_
  if (has_full) {
    keys_full <- vapply(ts$models, vec_to_key, "")
    w_full <- exp(as.numeric(ts$value) - log_Z_list)
    outside_full <- sum(w_full[!(keys_full %in% used_keys)])
    m_full <- unname(pm[keys_full])
    m_full[is.na(m_full)] <- 0
    underw_full <- sum(pmax(0, w_full - m_full))
  }

  msv <- if (!is.null(e$max_size_visited) && length(e$max_size_visited)) {
    max(as.integer(e$max_size_visited), na.rm = TRUE)
  } else {
    NA_integer_
  }

  list(
    has_particles = TRUE,
    has_full_store = has_full,
    total_particles = as.integer(round(tot_N)),
    n_unique_final = length(used_keys),
    max_size_visited = msv,
    cov50 = cov50,
    outside_mass_full = outside_full,
    underweighted_full = underw_full,
    absent_mass_top50 = absent_top50,
    absent_share_top50 = absent_share_top50,
    outside_mass_upper = outside_upper,
    u_gm = u_gm,
    u_gm_raw = u_gm_raw,
    w_hpm = w_hpm,
    particles_at_hpm = p_hpm,
    island_absent_top50_max = isl_abs_max
  )
}

process_one <- function(file_path, mode, setting_row, replay_one) {
  raw <- readRDS(file_path)
  r <- if (mode == "verify" || (!is.null(raw$fit) && !is.null(raw$adapter) && !is.null(raw$meta))) {
    map_verify_to_record(raw, setting_row)
  } else {
    raw
  }
  sid <- as.character(r$setting_id %||% setting_row$setting_id)
  rep_i <- as.integer(r$rep)
  ok <- identical(r$status, "ok")
  e <- r$extra %||% list()

  v3_status <- as.character(e$v3_status %||% if (ok) "completed" else "failed")
  log_Z <- if (ok && !is.null(e$log_Z)) as.numeric(e$log_Z) else NA_real_
  log_Z_rel_m0 <- if (ok && !is.null(e$log_Z_rel_m0)) as.numeric(e$log_Z_rel_m0) else NA_real_
  log_Z_list <- if (ok && !is.null(e$log_Z_list)) as.numeric(e$log_Z_list) else NA_real_
  log_Z_lower95 <- if (ok && !is.null(e$log_Z_lower95)) as.numeric(e$log_Z_lower95) else NA_real_

  if (ok && is.finite(log_Z)) {
    rep_res <- replay_one(log_Z, log_Z_rel_m0, log_Z_list, status = v3_status, lower95 = log_Z_lower95)
  } else {
    rep_res <- list(
      pre_identical = NA, report_ok = NA, raw = log_Z, bound = log_Z_list,
      report = NA_real_, raw_gap = NA_real_, reported_gap = NA_real_,
      lower95_raw = NA_real_, lower95_report = NA_real_
    )
  }

  # PIP difference (tv_lb = max_j |pip_j - pip_list_j|) and MPM != MPM_list
  tv_lb <- NA_real_
  if (ok && !is.null(r$pip) && !is.null(e$pip_list) && length(r$pip) == length(e$pip_list)) {
    tv_lb <- max(abs(as.numeric(r$pip) - as.numeric(e$pip_list)), na.rm = TRUE)
  }
  mpm_ne_list <- if (ok) !identical(clean_set(r$selected), clean_set(e$mpm_list)) else NA

  # Outside mass from final_models + top_store / top_models
  pm_info <- if (ok) compute_particle_outside_mass(e, log_Z_list) else compute_particle_outside_mass(list(), NA_real_)

  raw_gap <- rep_res$raw_gap
  rep_gap <- rep_res$reported_gap

  data.frame(
    setting_id = sid,
    rep = rep_i,
    suite = as.integer(setting_row$suite),
    n = as.integer(setting_row$n),
    p = as.integer(setting_row$p),
    s0 = as.integer(setting_row$s0),
    rho = as.numeric(setting_row$rho),
    snr = as.numeric(setting_row$snr),
    nu = as.numeric(setting_row$nu),
    beta_type = as.character(setting_row$beta_type),
    stratum = stratum_of(as.integer(setting_row$suite), as.numeric(setting_row$snr), as.numeric(setting_row$nu)),
    status = as.character(r$status %||% "unknown"),
    v3_status = v3_status,
    failed = !ok,
    tier = if (!is.null(e$tier)) as.integer(e$tier) else NA_integer_,
    N_particles = if (!is.null(e$N_particles)) as.integer(e$N_particles[1]) else NA_integer_,
    replay_pre_identical = rep_res$pre_identical,
    replay_report_ok = rep_res$report_ok,
    log_Z_raw = rep_res$raw,
    log_Z_list = rep_res$bound,
    log_Z_report = rep_res$report,
    log_Z_lower95_raw = rep_res$lower95_raw,
    log_Z_lower95_report = rep_res$lower95_report,
    raw_gap = raw_gap,
    reported_gap = rep_gap,
    raw_gap_gt0 = isTRUE(is.finite(raw_gap) && raw_gap > 0),
    raw_gap_gt1 = isTRUE(is.finite(raw_gap) && raw_gap > 1),
    reported_gap_gt0 = isTRUE(is.finite(rep_gap) && rep_gap > 0),
    reported_gap_gt1 = isTRUE(is.finite(rep_gap) && rep_gap > 1),
    adjusted = isTRUE(is.finite(rep_res$report) && is.finite(rep_res$raw) && rep_res$report > rep_res$raw),
    tv_lb = tv_lb,
    mpm_ne_mpm_list = mpm_ne_list,
    has_particles = pm_info$has_particles,
    has_full_store = pm_info$has_full_store,
    total_particles = pm_info$total_particles,
    n_unique_final = pm_info$n_unique_final,
    max_size_visited = pm_info$max_size_visited,
    cov50 = pm_info$cov50,
    outside_mass_full = pm_info$outside_mass_full,
    underweighted_full = pm_info$underweighted_full,
    absent_mass_top50 = pm_info$absent_mass_top50,
    absent_share_top50 = pm_info$absent_share_top50,
    outside_mass_upper = pm_info$outside_mass_upper,
    u_gm = pm_info$u_gm,
    u_gm_raw = pm_info$u_gm_raw,
    w_hpm = pm_info$w_hpm,
    particles_at_hpm = pm_info$particles_at_hpm,
    island_absent_top50_max = pm_info$island_absent_top50_max,
    stringsAsFactors = FALSE
  )
}

q_stat <- function(x, prob) {
  x <- x[is.finite(x)]
  if (!length(x)) return(NA_real_)
  as.numeric(quantile(x, probs = prob, names = FALSE))
}

summarise_ev_group <- function(df, label) {
  n <- nrow(df)
  if (n == 0L) return(NULL)
  ok_df <- df[!df$failed, , drop = FALSE]
  p_df <- df[df$has_particles, , drop = FALSE]
  f_df <- df[df$has_full_store, , drop = FALSE]
  data.frame(
    group = label,
    n_fits = n,
    n_ok = nrow(ok_df),
    n_failed = sum(df$failed),
    n_replay_identical = sum(ok_df$replay_pre_identical %in% TRUE),
    n_adjusted = sum(df$adjusted),
    raw_gap_gt0 = sum(df$raw_gap_gt0),
    raw_gap_gt1 = sum(df$raw_gap_gt1),
    raw_flag_rate = if (nrow(ok_df)) sum(df$raw_gap_gt1) / nrow(ok_df) else NA_real_,
    reported_gap_gt0 = sum(df$reported_gap_gt0),
    reported_gap_gt1 = sum(df$reported_gap_gt1),
    raw_gap_med = q_stat(ok_df$raw_gap, 0.5),
    raw_gap_q90 = q_stat(ok_df$raw_gap, 0.9),
    raw_gap_max = if (any(is.finite(ok_df$raw_gap))) max(ok_df$raw_gap, na.rm = TRUE) else NA_real_,
    tv_lb_ge_0.5 = sum(ok_df$tv_lb >= 0.5, na.rm = TRUE),
    n_with_particles = nrow(p_df),
    n_with_full_store = nrow(f_df),
    cov50_med = q_stat(ok_df$cov50, 0.5),
    outside_full_med = q_stat(f_df$outside_mass_full, 0.5),
    outside_full_q90 = q_stat(f_df$outside_mass_full, 0.9),
    absent_top50_med = q_stat(p_df$absent_mass_top50, 0.5),
    absent_top50_q90 = q_stat(p_df$absent_mass_top50, 0.9),
    absent_share_top50_med = q_stat(p_df$absent_share_top50, 0.5),
    absent_share_top50_q90 = q_stat(p_df$absent_share_top50, 0.9),
    outside_upper_med = q_stat(p_df$outside_mass_upper, 0.5),
    outside_upper_q90 = q_stat(p_df$outside_mass_upper, 0.9),
    u_gm_med = q_stat(p_df$u_gm, 0.5),
    u_gm_q90 = q_stat(p_df$u_gm, 0.9),
    n_u_gm_ge_0.5 = sum(p_df$u_gm >= 0.5, na.rm = TRUE),
    stringsAsFactors = FALSE
  )
}

fmt_num <- function(x, d = 4) ifelse(is.na(x), "NA", sprintf(paste0("%.", d, "f"), x))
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
  if (nrow(f_df) == 0L) stop("No matching records found in ", opt$records_dir)

  replay_one <- make_replay_checker(opt$frozen_core, opt$fix_e_run)
  st_map <- split(st_tab, st_tab$setting_id)

  rows <- mclapply(seq_len(nrow(f_df)), function(i) {
    sid <- f_df$setting_id[i]
    process_one(f_df$file[i], disc$mode, st_map[[sid]], replay_one)
  }, mc.cores = max(1L, min(opt$cores, nrow(f_df))))

  errs <- vapply(rows, function(x) inherits(x, "try-error") || is.null(x), TRUE)
  if (any(errs)) stop("Failed processing ", sum(errs), " record(s)")

  D <- do.call(rbind, rows)
  D <- D[order(D$setting_id, D$rep), , drop = FALSE]
  rownames(D) <- NULL

  write.table(D, file.path(opt$out_dir, "x5c_per_fit.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  # By-cell summary
  cell_ids <- sort(unique(D$setting_id))
  by_cell <- do.call(rbind, lapply(cell_ids, function(cid) {
    sub_df <- D[D$setting_id == cid, , drop = FALSE]
    s <- summarise_ev_group(sub_df, cid)
    meta <- st_map[[cid]][1, c("suite", "n", "p", "s0", "rho", "snr", "nu", "beta_type")]
    cbind(setting_id = cid, meta, stratum = sub_df$stratum[1], s[, setdiff(names(s), "group"), drop = FALSE])
  }))
  write.table(by_cell, file.path(opt$out_dir, "x5c_by_cell.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  # By-stratum summary
  groups_idx <- list(
    S2_nu6 = which(D$stratum == "S2_nu6"),
    S1_strong = which(D$stratum == "S1_strong"),
    S2_nu3.52 = which(D$stratum == "S2_nu3.52"),
    S1_weak = which(D$stratum == "S1_weak"),
    S2_low_nu = which(D$stratum == "S2_low_nu"),
    S1_all = which(D$suite == 1L),
    S2_all = which(D$suite == 2L),
    all = seq_len(nrow(D))
  )
  non_empty <- groups_idx[vapply(groups_idx, length, 1L) > 0L]
  by_stratum <- do.call(rbind, lapply(names(non_empty), function(g) {
    summarise_ev_group(D[non_empty[[g]], , drop = FALSE], g)
  }))
  write.table(by_stratum, file.path(opt$out_dir, "x5c_by_stratum.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  # Flagged vs unflagged comparison (whether flagged fits have more outside mass)
  ok_df <- D[!D$failed, , drop = FALSE]
  fl_rows <- list()
  for (fl in c(TRUE, FALSE)) {
    sub_df <- ok_df[ok_df$raw_gap_gt1 == fl, , drop = FALSE]
    if (nrow(sub_df) > 0L) {
      fl_rows[[length(fl_rows) + 1L]] <- summarise_ev_group(sub_df, ifelse(fl, "flagged (raw_gap > 1)", "unflagged (raw_gap <= 1)"))
    }
  }
  fl_df <- do.call(rbind, fl_rows)
  write.table(fl_df, file.path(opt$out_dir, "x5c_flagged_vs_unflagged.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

  # Statistical comparisons for "whether flagged fits have more outside mass"
  p_df <- ok_df[ok_df$has_particles, , drop = FALSE]
  f_df <- ok_df[ok_df$has_full_store, , drop = FALSE]

  compare_metric <- function(sub_df, colname) {
    if (nrow(sub_df) == 0L || !any(is.finite(sub_df[[colname]]))) {
      return(list(avail = FALSE, n_fl = 0L, n_un = 0L, med_fl = NA_real_, q90_fl = NA_real_,
                  med_un = NA_real_, q90_un = NA_real_, wilcox_p = NA_real_, spearman = NA_real_, spearman_p = NA_real_))
    }
    x_fl <- sub_df[[colname]][sub_df$raw_gap_gt1 & is.finite(sub_df[[colname]])]
    x_un <- sub_df[[colname]][!sub_df$raw_gap_gt1 & is.finite(sub_df[[colname]])]
    wp <- if (length(x_fl) >= 1L && length(x_un) >= 1L) {
      suppressWarnings(wilcox.test(x_fl, x_un, alternative = "greater")$p.value)
    } else NA_real_
    fin <- is.finite(sub_df$raw_gap) & is.finite(sub_df[[colname]])
    sp <- if (sum(fin) >= 3L && sd(sub_df$raw_gap[fin]) > 0 && sd(sub_df[[colname]][fin]) > 0) {
      suppressWarnings(cor.test(sub_df$raw_gap[fin], sub_df[[colname]][fin], method = "spearman"))
    } else NULL
    list(
      avail = TRUE,
      n_fl = length(x_fl), n_un = length(x_un),
      med_fl = q_stat(x_fl, 0.5), q90_fl = q_stat(x_fl, 0.9),
      med_un = q_stat(x_un, 0.5), q90_un = q_stat(x_un, 0.9),
      wilcox_p = wp,
      spearman = if (!is.null(sp)) unname(sp$estimate) else NA_real_,
      spearman_p = if (!is.null(sp)) sp$p.value else NA_real_
    )
  }

  cmp_full <- compare_metric(f_df, "outside_mass_full")
  cmp_top50 <- compare_metric(p_df, "absent_mass_top50")
  cmp_share50 <- compare_metric(p_df, "absent_share_top50")
  cmp_ugm <- compare_metric(p_df, "u_gm")
  cmp_tv <- compare_metric(ok_df, "tv_lb")

  # Gate G-M readout (JOINT_PLAN.md §3 X6)
  nu6_p <- p_df[p_df$stratum == "S2_nu6", , drop = FALSE]
  if (nrow(nu6_p) > 0L) {
    gm_high <- nu6_p[!is.na(nu6_p$u_gm) & nu6_p$u_gm >= 0.5, , drop = FALSE]
    n_gm_high <- nrow(gm_high)
    n_gm_diff <- sum(gm_high$mpm_ne_mpm_list %in% TRUE)
    gm_pass <- (n_gm_high >= 5L) && (n_gm_diff > 0.5 * n_gm_high)
    gm_status <- if (gm_pass) "PASS (gate G-M holds)" else "FAIL (gate G-M does not hold)"
  } else {
    n_gm_high <- NA_integer_; n_gm_diff <- NA_integer_
    gm_status <- "UNTESTED (no S2 nu=6 fits with exported final_models)"
  }

  # Write X5C_RESULT.md
  all_row <- by_stratum[by_stratum$group == "all", ]
  lines <- character(0)
  add <- function(...) lines <<- c(lines, paste0(...))

  add("# X5c Evidence Replay (Fix E) and Terminal Particle Outside-Mass Report")
  add("")
  add("- **Records dir:** `", normalizePath(opt$records_dir, mustWork = FALSE), "` (detected format: `", disc$mode, "`)")
  add("- **Reps requested:** `", opt$reps, "` | **Fits loaded:** ", nrow(D), " (ok: ", nrow(ok_df), ", failed: ", sum(D$failed), ")")
  add("- **Fix E replay check (`designer_B/evidence_fix/check.R`):** pre-existing fields identical in **",
      all_row$n_replay_identical, " / ", all_row$n_ok, "** ok fits; `log_Z_report` matches spec in **",
      sum(ok_df$replay_report_ok %in% TRUE), " / ", all_row$n_ok, "** ok fits.")
  add("- **Particle export (`extra$final_models`) availability:** ", all_row$n_with_particles, " / ", all_row$n_ok,
      " ok fits (full `top_store` available: ", all_row$n_with_full_store, " / ", all_row$n_ok, ").")
  add("")

  add("## 1. Raw and Reported Evidence Gap Counts (Fix E)")
  add("")
  add("| Stratum | n (ok) | Adjusted (`raw_gap > 0`) | Raw flagged (`raw_gap > 1`) | Raw flag rate | Reported `gap > 0` | Reported `gap > 1` | Raw gap med / q90 / max |")
  add("|---|---|---|---|---|---|---|---|")
  for (i in seq_len(nrow(by_stratum))) {
    r <- by_stratum[i, ]
    add(sprintf("| %s | %d (%d) | %d | %d | %s | %d | %d | %s / %s / %s |",
                r$group, r$n_fits, r$n_ok, r$n_adjusted, r$raw_gap_gt1,
                ifelse(is.na(r$raw_flag_rate), "NA", sprintf("%.2f%%", 100 * r$raw_flag_rate)),
                r$reported_gap_gt0, r$reported_gap_gt1,
                fmt_num(r$raw_gap_med, 4), fmt_num(r$raw_gap_q90, 4), fmt_num(r$raw_gap_max, 4)))
  }
  add("")
  fix_e_ok <- (all_row$n_replay_identical == all_row$n_ok) &&
    (all_row$reported_gap_gt0 == 0L) && (all_row$reported_gap_gt1 == 0L)
  add(sprintf("- **Fix E verification:** **%s** (0 reported points below list bound; all %d raw flagged cases resolved).",
              ifelse(fix_e_ok, "PASS", "FAIL"), all_row$raw_gap_gt1))
  add("")

  add("## 2. List Mass Outside Exported Terminal Particle Populations (B Sign-Off)")
  add("")
  if (all_row$n_with_particles == 0L) {
    add("- **Unavailable** (`extra$final_models` is not present in these records; degrades gracefully).")
    add("- PIP-based lower bound `tv_lb = max_j |pip_j - pip_list_j|` is still computed: fits with `tv_lb >= 0.5`: **",
        all_row$tv_lb_ge_0.5, " / ", all_row$n_ok, "**.")
  } else {
    add("Definitions:")
    add("- `outside_mass_full` (when full `top_store` is present): `sum(exp(F - log_Z_list))` over stored models absent from all 4 islands' terminal populations (B's `support_check.R`).")
    add("- `absent_mass_top50` (always available with `final_models`): `sum(weight_list)` over top-50 `extra$top_models` absent from all 4 terminal populations (exact lower bound on `outside_mass_full`).")
    add("- `outside_mass_upper`: `absent_mass_top50 + (1 - cov50)` (exact upper bound on `outside_mass_full`, where `cov50 = sum(top_models$weight_list)`).")
    add("- `u_gm` (Gate G-M, §3 X6): `sum_k max(0, w_k - m_k) / sum_k w_k` over top-50 models, where `m_k` is the pooled terminal particle share.")
    add("")
    add("| Stratum | n_part (n_full) | cov50 med | outside_full med / q90 | absent_top50 med / q90 | absent_share_top50 med / q90 | outside_upper med / q90 | u_gm med / q90 (u>=0.5) |")
    add("|---|---|---|---|---|---|---|---|")
    for (i in seq_len(nrow(by_stratum))) {
      r <- by_stratum[i, ]
      if (r$n_with_particles == 0L) next
      add(sprintf("| %s | %d (%d) | %s | %s / %s | %s / %s | %s / %s | %s / %s | %s / %s (%d) |",
                  r$group, r$n_with_particles, r$n_with_full_store, fmt_num(r$cov50_med, 4),
                  fmt_num(r$outside_full_med, 4), fmt_num(r$outside_full_q90, 4),
                  fmt_num(r$absent_top50_med, 4), fmt_num(r$absent_top50_q90, 4),
                  fmt_num(r$absent_share_top50_med, 4), fmt_num(r$absent_share_top50_q90, 4),
                  fmt_num(r$outside_upper_med, 4), fmt_num(r$outside_upper_q90, 4),
                  fmt_num(r$u_gm_med, 4), fmt_num(r$u_gm_q90, 4), r$n_u_gm_ge_0.5))
    }
    add("")
    add("Per-cell medians and q90s are written to `x5c_by_cell.tsv`.")
  }
  add("")

  add("## 3. Do Flagged Fits Have More Outside Mass?")
  add("")
  add("| Metric | Flagged (n): med / q90 | Unflagged (n): med / q90 | 1-sided Wilcoxon p (flagged > unflagged) | Spearman r(raw_gap, metric) (p) |")
  add("|---|---|---|---|---|")
  add_cmp_row <- function(label, cobj) {
    if (!cobj$avail) {
      add(sprintf("| %s | unavailable | unavailable | NA | NA |", label))
    } else {
      add(sprintf("| %s | (%d): %s / %s | (%d): %s / %s | %s | %s (%s) |",
                  label, cobj$n_fl, fmt_num(cobj$med_fl, 4), fmt_num(cobj$q90_fl, 4),
                  cobj$n_un, fmt_num(cobj$med_un, 4), fmt_num(cobj$q90_un, 4),
                  fmt_p(cobj$wilcox_p), fmt_num(cobj$spearman, 4), fmt_p(cobj$spearman_p)))
    }
  }
  add_cmp_row("outside_mass_full", cmp_full)
  add_cmp_row("absent_mass_top50", cmp_top50)
  add_cmp_row("absent_share_top50", cmp_share50)
  add_cmp_row("u_gm (Gate G-M)", cmp_ugm)
  add_cmp_row("tv_lb (PIP lower bound)", cmp_tv)
  if (sum(ok_df$raw_gap_gt1) == 0L) {
    add("")
    add("- Note: 0 flagged fits (`raw_gap > 1`) in this dataset; flagged-vs-unflagged Wilcoxon comparison is NA (Spearman correlation with continuous `raw_gap` is still reported above).")
  }
  add("")

  add("## 4. Gate G-M Readout (JOINT_PLAN.md §3 X6)")
  add("")
  if (nrow(nu6_p) > 0L) {
    add(sprintf("- S2 nu=6 fits with exported `final_models`: %d. Fits with `u_gm >= 0.5`: **%d** (threshold >= 5); of those, `R0 != R2` (`mpm != mpm_list`) in **%d / %d**.",
                nrow(nu6_p), n_gm_high, n_gm_diff, n_gm_high))
  }
  add("- **Gate G-M status:** **", gm_status, "**")
  add("")

  add("## Output Tables")
  add("")
  add("- `x5c_per_fit.tsv`: per-fit Fix E replay, raw/reported gaps, `tv_lb`, and terminal-particle outside-mass metrics.")
  add("- `x5c_by_cell.tsv`: raw/reported gap counts and outside-mass medians/q90s by setting.")
  add("- `x5c_by_stratum.tsv`: aggregated by stratum and suite.")
  add("- `x5c_flagged_vs_unflagged.tsv`: summary stratified by `raw_gap > 1`.")
  add("")

  add("## Ambiguities for the Designers")
  add("")
  add("1. **Full store vs top-50 in X1 pilot records:** `harness_pilot/harness/run_one.R` strips dot-fields (`.top_store`) before saving `rep_*.rds`, so saved X1 records hold only the top-50 `extra$top_models` (whose `weight_list` is already normalized by the full store's `Z_list`, summing to `cov50 <= 1`). Thus exact `outside_mass_full` is computable when full `top_store` is present (e.g., verify fits), whereas on standard X1 records full-store outside mass is bounded in `[absent_mass_top50, absent_mass_top50 + (1 - cov50)]`, while Gate G-M `u_gm` is computed exactly on top-50 as specified in §3 X6.")
  add("2. **Gate G-M 'in most of those':** Interpreted literally as strictly more than half (`sum(mpm != mpm_list & u_gm >= 0.5) > 0.5 * sum(u_gm >= 0.5)`).")
  add("3. **Flagged-vs-unflagged test:** Implemented with a one-sided Wilcoxon rank-sum test (`flagged > unflagged`) plus Spearman rank correlation against continuous `raw_gap` so a signal is still quantified when `n_flagged == 0`.")

  writeLines(lines, file.path(opt$out_dir, "X5C_RESULT.md"))
  cat(sprintf("Wrote X5C_RESULT.md and TSV tables to %s (n=%d fits; raw flagged=%d; reported flagged=%d)\n",
              opt$out_dir, nrow(D), all_row$raw_gap_gt1, all_row$reported_gap_gt1))
}

main()
