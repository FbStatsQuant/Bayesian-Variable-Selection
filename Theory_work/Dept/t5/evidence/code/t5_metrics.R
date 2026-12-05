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

t5_visit_summary <- function(vl, target = "truth") {
  na <- list(visit_log = "absent")
  if (is.null(vl)) return(na)
  tg <- vl$targets[[target]]
  if (is.null(tg)) return(list(visit_log = "no_target"))
  out <- list(visit_log = "present", visit_run_status = vl$run_status, target_representable = tg$representable,
              target_reason = tg$reason, R_logged = length(tg$islands))
  if (!tg$representable || !length(tg$islands)) return(out)
  isl <- tg$islands
  N <- isl[[1]]$N; L <- isl[[1]]$L
  complete <- all(vapply(isl, function(g) isTRUE(g$burn_complete), TRUE)) && length(isl) == 4L
  I <- unlist(lapply(isl, function(g) as.integer(g$first_round >= 0)))
  per <- vapply(isl, function(g) 1 - mean(g$first_round >= 0), 0)
  fr <- unlist(lapply(isl, function(g) g$first_round))
  hist <- tabulate(fr[fr >= 0] + 1L, nbins = L + 1L)
  meas_occ <- unlist(lapply(isl, function(g) { k <- length(g$round_end_count); if (k >= L + 1 + 4) g$round_end_count[(L + 2):(L + 5)] / g$N else rep(NA_real_, 4) }))
  c(out, list(
    visit_complete = complete, N_logged = N, L_logged = L, m_terminal = length(I),
    b = 1 - mean(I), b_r1 = per[1], b_r2 = per[2], b_r3 = per[3], b_r4 = per[4],
    b_max_island = max(per), n_nonvisit = sum(1 - I),
    ep = mean(unlist(lapply(isl, `[[`, "endpoint"))),
    A = mean(unlist(lapply(isl, `[[`, "end_burn"))),
    A_r_max = max(vapply(isl, function(g) mean(g$end_burn), 0)),
    occ_meas = mean(meas_occ),
    vmeas = mean(unlist(lapply(isl, `[[`, "meas_visit"))),
    anc = mean(unlist(lapply(isl, `[[`, "anc_visit"))),
    init_count = sum(vapply(isl, `[[`, 0L, "init_count")),
    first_hist = paste(hist, collapse = ";"),
    first_burn_frac = if (length(I)) sum(fr >= 1) / length(I) else NA_real_,
    offers_bridge = sum(vapply(isl, function(g) g$offers[["bridge"]], 0)),
    offers_burn = sum(vapply(isl, function(g) g$offers[["burn_in"]], 0)),
    offers_measured = sum(vapply(isl, function(g) g$offers[["measured"]], 0)),
    T_islands = paste(vapply(isl, `[[`, 0L, "T"), collapse = ";")))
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
      if (g$init_count > 0 && sum(g$anc_first_stage == 0) > N) bad <- c(bad, paste(tag, "init ancestry"))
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
