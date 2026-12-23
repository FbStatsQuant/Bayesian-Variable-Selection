# t5_metrics.R -- per-fit metric row from a v3 fit and its T5 visit log (cpp_visit_take()).
# Metric-agnostic: records the raw counts every candidate Theorem 5 metric needs; the provers' final metrics and
# thresholds are computed from these columns in t5_analyze.R. Definitions: cpp/v3_visit.h (engine branch).
#
# Visit quantities for target z (= the true support), per final island r = 1..R and pooled over the m = N R terminal
# particles (R = 4 islands, N = N_e of the frozen tier):
#   I_i      = 1 if particle i occupies z at the bridge endpoint or after any elementary step of burn-in rounds 1..L
#   b        = mean_i (1 - I_i)                      (THM5 b_n; ASTRA_R2 statement)
#   b_r      = the same within island r
#   ep       = fraction at z at the bridge endpoint (time 0)
#   A        = fraction AT z at the end of burn-in (ASTRA_R2 §1(ii) writes A_r for the fraction AWAY, = 1 - A; b_r <= A_r)
#   occ_meas = mean over measured rounds of the fraction at z at round end
#   vmeas    = fraction occupying z after some measured-round step
#   anc      = fraction whose ancestral line occupied z during the bridge (stage 0..T)
#   first_hist = counts of first-visit round 0..L (0 = endpoint); never-visited count separately

t5_key <- function(S) paste(sort(as.integer(S)), collapse = ",")

T5_VISIT_FIELDS <- c("visit_log", "visit_run_status", "target_representable", "target_reason", "R_logged", "visit_complete",
  "N_logged", "L_logged", "m_terminal", "b", "b_r1", "b_r2", "b_r3", "b_r4", "b_max_island", "n_nonvisit", "ep", "A",
  "A_r_max", "occ_meas", "vmeas", "anc", "init_count", "first_hist", "first_burn_frac", "offers_bridge", "offers_burn",
  "offers_measured", "T_islands", "b_curve")

# Fixed schema (every field always present, NA when not observed). Burn-in metrics (b, A, first visits) require all
# four islands to have completed burn-in; measured metrics require completed measured rounds; endpoint/ancestry metrics
# require every island to have reached the endpoint. An interrupted phase never turns unobserved visits into nonvisits.
t5_visit_summary <- function(vl, target = "truth") {
  out <- setNames(rep(list(NA), length(T5_VISIT_FIELDS)), T5_VISIT_FIELDS)
  if (is.null(vl)) { out$visit_log <- "absent"; return(out) }
  tg <- vl$targets[[target]]
  if (is.null(tg)) { out$visit_log <- "no_target"; return(out) }
  out$visit_log <- "present"; out$visit_run_status <- vl$run_status; out$target_representable <- tg$representable
  out$target_reason <- tg$reason; out$R_logged <- length(tg$islands)
  if (!tg$representable || !length(tg$islands)) { out$visit_complete <- FALSE; return(out) }
  isl <- tg$islands
  all4 <- length(isl) == 4L
  ep_ok <- all4 && all(vapply(isl, function(g) isTRUE(g$reached_endpoint), TRUE))
  burn_ok <- all4 && all(vapply(isl, function(g) isTRUE(g$burn_complete), TRUE))
  meas_ok <- all4 && all(vapply(isl, function(g) isTRUE(g$measured_complete), TRUE))
  out$visit_complete <- burn_ok
  out$N_logged <- isl[[1]]$N; out$L_logged <- isl[[1]]$L
  out$init_count <- sum(vapply(isl, `[[`, 0L, "init_count"))
  out$offers_bridge <- sum(vapply(isl, function(g) g$offers[["bridge"]], 0))
  out$offers_burn <- sum(vapply(isl, function(g) g$offers[["burn_in"]], 0))
  out$offers_measured <- sum(vapply(isl, function(g) g$offers[["measured"]], 0))
  out$T_islands <- paste(vapply(isl, `[[`, 0L, "T"), collapse = ";")
  if (ep_ok) {
    out$ep <- mean(unlist(lapply(isl, `[[`, "endpoint")))
    out$anc <- mean(unlist(lapply(isl, `[[`, "anc_visit")))
  }
  if (burn_ok) {
    I <- unlist(lapply(isl, function(g) as.integer(g$first_round >= 0)))
    per <- vapply(isl, function(g) 1 - mean(g$first_round >= 0), 0)
    fr <- unlist(lapply(isl, function(g) g$first_round)); L <- isl[[1]]$L
    out$m_terminal <- length(I); out$b <- 1 - mean(I)
    out$b_r1 <- per[1]; out$b_r2 <- per[2]; out$b_r3 <- per[3]; out$b_r4 <- per[4]
    out$b_max_island <- max(per); out$n_nonvisit <- sum(1 - I)
    out$A <- mean(unlist(lapply(isl, `[[`, "end_burn")))
    out$A_r_max <- max(vapply(isl, function(g) mean(g$end_burn), 0))
    out$first_hist <- paste(tabulate(fr[fr >= 0] + 1L, nbins = L + 1L), collapse = ";")
    out$first_burn_frac <- sum(fr >= 1) / length(I)
    out$b_curve <- paste(format(1 - cumsum(tabulate(fr[fr >= 0] + 1L, nbins = L + 1L)) / length(I), digits = 10), collapse = ";")  # b(l), l = 0..L
  }
  if (meas_ok) {
    out$occ_meas <- mean(unlist(lapply(isl, function(g) g$round_end_count[g$L + 1L + seq_len(g$measured_rounds)] / g$N)))
    out$vmeas <- mean(unlist(lapply(isl, `[[`, "meas_visit")))
  }
  out
}

# Internal consistency of a visit log (returns character vector of violations; empty = clean).
t5_visit_checks <- function(vl) {
  bad <- character(0)
  for (nm in names(vl$targets)) {
    tg <- vl$targets[[nm]]
    if (!tg$representable) next
    for (g in tg$islands) {
      tag <- sprintf("%s/island%d", nm, g$island)
      L <- g$L; H <- g$measured_rounds; N <- g$N
      lens <- vapply(g[c("anc_visit", "anc_first_stage", "endpoint", "first_round", "first_pos", "end_burn",
                         "burn_steps_at", "meas_visit", "meas_steps_at", "meas_first_round")], length, 0L)
      if (any(lens != N)) bad <- c(bad, paste(tag, "per-particle length != N"))
      if (!g$reached_endpoint) next
      rc <- g$round_end_count
      if (rc[1] != sum(g$endpoint)) bad <- c(bad, paste(tag, "endpoint count"))
      if (any((g$first_round == 0) != (g$endpoint == 1))) bad <- c(bad, paste(tag, "first_round 0 <=> endpoint"))
      if (any(g$first_round > L) || any(g$first_round < -1)) bad <- c(bad, paste(tag, "first_round range"))
      if (any(g$first_round >= 1 & (g$first_pos < 1 | g$first_pos > 1e9))) bad <- c(bad, paste(tag, "first_pos range"))
      if (any(g$burn_steps_at > 0 & g$first_round < 0)) bad <- c(bad, paste(tag, "burn steps at z but never visited"))
      if (any(g$first_round >= 1 & g$burn_steps_at == 0)) bad <- c(bad, paste(tag, "burn visit without steps at z"))
      if (g$burn_complete) {
        if (length(rc) < L + 1 || rc[L + 1] != sum(g$end_burn)) bad <- c(bad, paste(tag, "end-burn count"))
        if (any(g$end_burn == 1 & g$first_round < 0)) bad <- c(bad, paste(tag, "at z at end of burn-in but no visit"))
      }
      if (any((g$meas_visit == 1) != (g$meas_steps_at > 0))) bad <- c(bad, paste(tag, "measured visit <=> steps"))
      if (any((g$meas_visit == 1) != (g$meas_first_round >= 1))) bad <- c(bad, paste(tag, "measured first round"))
      if (g$measured_complete && length(rc) != 1 + L + H) bad <- c(bad, paste(tag, "round count length"))
      if (g$init_count == 0 && any(g$anc_first_stage == 0)) bad <- c(bad, paste(tag, "stage-0 ancestry without an initial draw at z"))
      if (any((g$anc_visit == 1) != (g$anc_first_stage >= 0))) bad <- c(bad, paste(tag, "ancestor flag/stage"))
      if (any(g$anc_first_stage > g$T)) bad <- c(bad, paste(tag, "ancestor stage > T"))
      # a particle at z at the endpoint sits on a line that was at z after the last bridge step (stage T)
      if (any(g$endpoint == 1 & g$anc_visit == 0)) bad <- c(bad, paste(tag, "endpoint at z without ancestral visit"))
    }
  }
  bad
}

# One metric row. F_z / F_hpm_rescored are filled by the caller (t5_fit_one.R) when it rescored.
t5_fit_row <- function(task, fit, vl, seconds_wall, extra = list()) {
  z <- task$support_key
  st <- fit$status %||% NA_character_
  smc <- identical(fit$branch_run, "smc")
  pip <- fit$pip_primary
  zz <- as.integer(strsplit(z, ",")[[1]])
  pip_ok <- is.numeric(pip) && length(pip) && all(!is.na(pip))
  ind <- if (pip_ok) as.integer(names(pip)) %in% zz else NULL
  row <- list(
    task = task$task, arm = task$arm, cell_id = task$cell_id, n = task$n, p = task$p, snr = task$snr, rep = task$rep,
    data_seed = task$data_seed, method_seed = task$method_seed, z = z,
    status = st, branch = fit$branch_run %||% NA_character_, estimates_available = isTRUE(fit$estimates_available),
    tier = if (smc && !is.null(fit$frozen)) fit$frozen$tier else NA_integer_,
    N = if (smc && !is.null(fit$settings)) fit$settings$N else NA_integer_,
    L = if (smc && !is.null(fit$settings)) fit$settings$L else NA_integer_,
    T_grid = if (smc && !is.null(fit$grid)) length(fit$grid) - 1L else NA_integer_,
    escalated = isTRUE(fit$flags$escalated),
    hpm = t5_key(fit$hpm %||% integer(0)), hpm_F = fit$hpm_F %||% NA_real_,
    mpm = if (!is.null(fit$mpm) && !all(is.na(fit$mpm))) t5_key(fit$mpm) else NA_character_,
    mpm_list = if (!is.null(fit$mpm_list) && !all(is.na(fit$mpm_list))) t5_key(fit$mpm_list) else NA_character_,
    hpm_eq_z = identical(t5_key(fit$hpm %||% integer(0)), z),
    mpm_eq_z = !is.null(fit$mpm) && !all(is.na(fit$mpm)) && identical(t5_key(fit$mpm), z),
    pip_min_z = if (pip_ok) min(pip[ind]) else NA_real_,
    pip_max_off = if (pip_ok && any(!ind)) max(pip[!ind]) else NA_real_,
    D_pip = if (pip_ok) max(abs(pip - as.numeric(ind))) else NA_real_,
    log_Z = if (is.numeric(fit$log_Z)) fit$log_Z else NA_real_,
    sd_log_Z_r = if (is.numeric(fit$log_Z_r) && length(fit$log_Z_r) > 1) stats::sd(fit$log_Z_r) else NA_real_,
    local_certified = isTRUE(fit$local_certified), ls0_improved = isTRUE(fit$ls0_improved),
    seconds_fit = fit$timings$total %||% NA_real_, seconds_wall = seconds_wall,
    peak_memory_kb = fit$peak_memory_kb %||% NA_real_)
  row <- c(row, t5_visit_summary(vl, "truth"), extra)
  row
}

`%||%` <- function(a, b) if (is.null(a)) b else a

# Target scores (MERGED §5.3), deterministic given the fit and its data: F(S0) (engine's exact score), F(HPM) rescored,
# pi_ub = exp{F(S0) - log(exp(log_Z_list) + 1{S0 not in store} exp(F(S0)))}, g = hpm_F - F(S0), log Zhat_r - F(S0).
# Applies to every completed SMC fit, including an empty HPM (t5_rescore.R; t5_fit_one.R skipped empty HPMs).
t5_target_scores <- function(fit, d) {
  out <- list(F_z = NA_real_, F_hpm_rescored = NA_real_, hpm_F_bitmatch = NA, z_in_store = NA, pi_ub = NA_real_,
              g = NA_real_, logZr_minus_Fz = NA_character_)
  if (!identical(fit$branch_run, "smc") || is.null(fit$hpm_F)) return(out)
  pre <- v3_preprocess(d$X, d$y, dup_components = FALSE)
  ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
  if (all(d$support %in% pre$kept) && length(d$support) <= ctx$K) out$F_z <- v3_score(ctx, d$support)$F
  out$F_hpm_rescored <- v3_score(ctx, as.integer(fit$hpm))$F
  out$hpm_F_bitmatch <- identical(out$F_hpm_rescored, fit$hpm_F)
  rm(ctx, pre); invisible(gc())
  if (is.finite(out$F_z)) {
    out$g <- fit$hpm_F - out$F_z
    if (is.numeric(fit$log_Z_r)) out$logZr_minus_Fz <- paste(format(fit$log_Z_r - out$F_z, digits = 10), collapse = ";")
    if (is.numeric(fit$log_Z_list) && length(fit$log_Z_list) == 1 && is.finite(fit$log_Z_list)) {
      zk <- t5_key(d$support)
      out$z_in_store <- any(vapply(fit$top_store$models, t5_key, "") == zk)
      lz <- fit$log_Z_list; fz <- out$F_z
      den <- if (out$z_in_store) lz else max(lz, fz) + log1p(exp(-abs(lz - fz)))
      out$pi_ub <- exp(fz - den)
    }
  }
  out
}
