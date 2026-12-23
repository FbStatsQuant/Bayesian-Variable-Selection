# analysis.R -- the rules of PROTOCOL.md sections 3.3 to 3.5, 3.8 and 4 as pure functions on small tables. Base R only.
#
# datasets: one row per assigned data set. id, cell ("D1 p18"), design ("D1".."D5"), p, exact ("ok" | "failed" | "missing"),
#           hpm, mpm, truth (models as text "3;7", "" = empty), mpm_unresolved, cell_exhausted (D3 ran out of candidates).
# fits:     one row per assigned fit. id, s, outcome, and for delivered fits the measures made by measure_fit().
#   outcome: delivered | not_delivered (status other than completed) | technical_missing (failed twice for technical reasons)
#            | invalid (wrong hash or branch) | not_run (not yet, or its rerun is still open)

PIP_ADVERSE <- 0.10; EV_ADVERSE <- 0.20; MARGIN <- 0.02; MAX_NOT_DELIVERED <- 10     # section 3.5
PIP_GOOD <- 0.02; EV_GOOD <- 0.05; CELL_SIZE <- 20; SEEDS <- 5
MIN_D3 <- 10                                                          # DEVIATIONS.md, no. 2
N_BOOT <- 2000; BOOT_SEED <- 20261223

model_text <- function(m) paste(sort(as.integer(unlist(m))), collapse = ";")

# --- one fit against the exact answer ----------------------------------------------------------------------------------
# x: extract.json; ref: <id>.ref.json; sc: this fit's row of <id>.scores.json.
measure_fit <- function(x, ref, sc) {
  q <- as.numeric(ref$pip)
  ph <- numeric(length(q)); ph[as.integer(x$pip_columns)] <- as.numeric(x$pip_primary)
  err <- abs(ph - q); wrong_side <- (ph > 0.5) != (q > 0.5)
  fl <- x$flags
  data.frame(hpm = model_text(x$hpm), mpm = model_text(x$mpm),
    hpm_wrong = model_text(x$hpm) != model_text(ref$hpm),
    mpm_wrong = if (isTRUE(ref$mpm_unresolved)) NA else model_text(x$mpm) != model_text(ref$mpm),
    mpm_wrong_beyond = if (isTRUE(ref$mpm_unresolved)) NA else any(wrong_side & abs(q - 0.5) > MARGIN),
    pip_max = max(err), pip_mean = mean(err),
    ev_log = x$log_Z - ref$log_Z, ev_rel = expm1(x$log_Z - ref$log_Z), lower95_below = x$log_Z_lower95 <= ref$log_Z,
    regret = sc$accuracy$hpm_regret, mass_found = sc$accuracy$mass_found, hpm_score = sc$accuracy$hpm_score_ref,
    mpm_score = sc$accuracy$mpm_score_ref %||% NA_real_, exact_mpm_score = sc$accuracy$exact_mpm_score_ref %||% NA_real_,
    flagged = !isTRUE(fl$checks_passed_final) || !isTRUE(fl$checks_passed_calibration) || isTRUE(fl$local_limit), stringsAsFactors = FALSE)
}

# --- verdict -----------------------------------------------------------------------------------------------------------
# Main fits only. Returns verdict (adverse | supportive | mixed | incomplete) and the reasons.
verdict <- function(fits, datasets) {
  out <- function(v, r) list(verdict = v, reasons = r)
  # Not yet a verdict: something is missing, invalid, or an exact check failed.
  r <- character(0)
  n_cell <- tapply(datasets$id, datasets$cell, length)
  cells <- as.vector(outer(paste0("D", 1:5), c("p18", "p20"), paste))
  for (ce in cells) {
    n <- if (ce %in% names(n_cell)) n_cell[[ce]] else 0
    short_ok <- startsWith(ce, "D3") && n < CELL_SIZE && (n == 0 || all(datasets$cell_exhausted[datasets$cell == ce]))
    if (n != CELL_SIZE && !short_ok) r <- c(r, sprintf("cell %s has %d data sets", ce, n))
  }
  per <- table(factor(fits$id, levels = datasets$id))
  if (any(per != SEEDS) || !all(fits$id %in% datasets$id)) r <- c(r, "not every data set has 5 assigned fits")
  if (any(datasets$exact != "ok")) r <- c(r, sprintf("exact answer missing or failed its checks: %d data sets", sum(datasets$exact != "ok")))
  if (any(fits$outcome == "invalid")) r <- c(r, sprintf("invalid tests: %d", sum(fits$outcome == "invalid")))
  if (any(fits$outcome == "not_run")) r <- c(r, sprintf("fits not run, or rerun open: %d", sum(fits$outcome == "not_run")))
  if (length(r)) return(out("incomplete", r))

  f <- fits; dl <- f$outcome == "delivered"
  yes <- function(x) dl & !is.na(x) & x
  show <- function(k) paste(sprintf("%s s%d (%s)", f$id[k], f$s[k], ifelse(f$flagged[k], "with a warning", "no warning")), collapse = "; ")
  n_sets <- function(k) length(unique(f$id[k]))
  # 1. adverse
  bad_pip <- yes(f$pip_max > PIP_ADVERSE); bad_ev <- yes(abs(f$ev_rel) > EV_ADVERSE)
  hpm <- yes(f$hpm_wrong); mpm <- yes(f$mpm_wrong_beyond)
  if (any(bad_pip)) r <- c(r, paste("PIP error above 0.10:", show(bad_pip)))
  if (any(bad_ev)) r <- c(r, paste("evidence error above 20%:", show(bad_ev)))
  if (n_sets(hpm) >= 2) r <- c(r, sprintf("HPM wrong in %d data sets", n_sets(hpm)))
  if (n_sets(mpm) >= 2) r <- c(r, sprintf("MPM wrong beyond the 0.02 margin in %d data sets", n_sets(mpm)))
  nd <- sum(f$outcome == "not_delivered")
  if (nd > MAX_NOT_DELIVERED) r <- c(r, sprintf("%d fits not delivered", nd))
  if (length(r)) return(out("adverse", r))
  # 2. supportive
  good_fit <- dl & f$pip_max <= PIP_GOOD & abs(f$ev_rel) <= EV_GOOD; good_fit[is.na(good_fit)] <- FALSE
  good_set <- vapply(datasets$id, function(i) sum(good_fit[f$id == i]) == SEEDS, NA)
  if (any(hpm)) r <- c(r, paste("wrong HPM in a delivered fit:", show(hpm)))
  for (ce in cells) {
    k <- datasets$cell == ce
    if (startsWith(ce, "D3") && sum(k) < MIN_D3) r <- c(r, sprintf("cell %s has only %d data sets; below %d it cannot support the verdict \"supportive\" (deviation 2)", ce, sum(k), MIN_D3))
    if (sum(!good_set[k]) > 1) r <- c(r, sprintf("cell %s: %d of %d data sets have all 5 fits delivered with PIP error <= 0.02 and evidence error <= 5%%", ce, sum(good_set[k]), sum(k)))
  }
  if (!length(r)) return(out("supportive", "all rules of the supportive verdict hold"))
  out("mixed", r)
}

# --- results made with more than one version of the scripts ---------------------------------------------------------------
# Every record holds the hash of the folder code/ it was made with. The gate and the main waves used two versions of it.
# They may be put together only if the sampler, the exact programs, and all files that make data, exact answers, fits or
# scores are the same, byte for byte. Every manifest is compared: score files and search files do not hold the hash.
# manifests: list of SHA256SUMS files as text lines; seen: the hashes in the records. Returns the problems found.
JOB_FILES <- paste0("code/", c("common.R", "design.R", "make_data.R", "exact_cpp.R", "exact_ref.py", "fit_one.R", "known_answer.R",
                               paste0("slurm/", c("env.sh", "build.sbatch", "data.sbatch", "ref.sbatch", "fit.sbatch", "score.sbatch"))))
code_problems <- function(manifests, seen) {
  name <- function(m) sub("^[0-9a-f]{64} [ *]", "", m)
  hash <- vapply(manifests, function(m) digest::digest(paste(sort(m[startsWith(name(m), "code/")], method = "radix"), collapse = "\n"), algo = "sha256", serialize = FALSE), "")
  r <- character(0)
  if (any(!seen %in% hash)) r <- c(r, paste("no manifest for the code version", setdiff(seen, hash)))
  lines <- lapply(manifests, function(x) sort(x[name(x) %in% JOB_FILES | !startsWith(name(x), "code/")], method = "radix"))
  if (any(vapply(lines, function(x) !all(JOB_FILES %in% name(x)), NA))) r <- c(r, "a job script is missing in a manifest")
  for (x in lines[-1]) if (!identical(x, lines[[1]])) r <- c(r, paste("two versions differ in", paste(unique(name(c(setdiff(x, lines[[1]]), setdiff(lines[[1]], x)))), collapse = ", ")))
  r
}

# --- intervals ---------------------------------------------------------------------------------------------------------
clopper_pearson <- function(x, n) {                     # two-sided 95%, and the one-sided 95% upper limit
  if (n == 0) return(c(lower = NA, upper = NA, upper_one_sided = NA))
  c(lower = if (x == 0) 0 else qbeta(0.025, x, n - x + 1), upper = if (x == n) 1 else qbeta(0.975, x + 1, n - x),
    upper_one_sided = if (x == n) 1 else qbeta(0.95, x + 1, n - x))
}
# groups of data sets shown in every table
groups_of <- function(d) {
  g <- list("all" = rep(TRUE, nrow(d)))
  if (any(d$design == "D3")) g[["all without D3"]] <- d$design != "D3"
  if (length(unique(d$cell)) > 1) {
    for (x in sort(unique(d$design))) g[[x]] <- d$design == x
    for (x in sort(unique(d$p))) g[[paste0("p = ", x)]] <- d$p == x
    for (x in unique(d$cell)) g[[x]] <- d$cell == x
  }
  Filter(any, g)
}
quant <- function(x) {
  x <- x[!is.na(x)]
  if (!length(x)) return(data.frame(n = 0, median = NA, q90 = NA, q95 = NA, q99 = NA, max = NA))
  q <- quantile(x, c(0.5, 0.9, 0.95, 0.99, 1), names = FALSE)
  data.frame(n = length(x), median = q[1], q90 = q[2], q95 = q[3], q99 = q[4], max = q[5])
}

# --- tables ------------------------------------------------------------------------------------------------------------
# Primary: data sets with a disagreement in any of their assigned fits.
table_primary <- function(f, d) {
  one <- function(wrong, unresolved, name) {
    dl <- f$outcome == "delivered"; w <- dl & !is.na(wrong) & wrong
    has <- function(k) d$id %in% f$id[k]
    main <- has(w | f$outcome == "not_delivered")
    do.call(rbind, lapply(names(groups_of(d)), function(gn) {
      k <- groups_of(d)[[gn]]; r <- k & !unresolved
      x <- sum(main[r]); n <- sum(r); ci <- clopper_pearson(x, n)
      data.frame(outcome = name, group = gn, data_sets = n, disagree = x, share = x / n, lower95 = ci[["lower"]], upper95 = ci[["upper"]],
        upper95_one_sided = ci[["upper_one_sided"]], disagree_delivered_fits_only = sum(has(w)[r]),
        disagree_if_technically_missing_is_wrong = sum((main | has(f$outcome == "technical_missing"))[r]),
        unresolved = sum(k & unresolved), of_all_if_unresolved_right = sum(has(w | f$outcome == "not_delivered")[k]),   # w is FALSE where unresolved
        of_all_if_unresolved_wrong = sum((main | unresolved)[k]))
    }))
  }
  rbind(one(f$hpm_wrong, rep(FALSE, nrow(d)), "HPM"), one(f$mpm_wrong, d$mpm_unresolved, "MPM"))
}
# Every disagreement of a delivered fit, and every fit that delivered nothing.
table_disagreements <- function(f, d, pip_text) {
  j <- match(f$id, d$id); dl <- f$outcome == "delivered"
  bad <- function(w) dl & !is.na(w) & w
  row <- function(k, what) if (!any(k)) NULL else data.frame(what = if (what == "no answer") f$outcome[k] else what, id = f$id[k], s = f$s[k], seed = f$seed[k],
    sampled = if (what == "HPM") f$hpm[k] else if (what == "MPM") f$mpm[k] else NA, exact = if (what == "MPM") d$mpm[j[k]] else d$hpm[j[k]],
    score_sampled = if (what == "HPM") f$hpm_score[k] else if (what == "MPM") f$mpm_score[k] else NA,
    score_exact = if (what == "MPM") f$exact_mpm_score[k] else d$hpm_score[j[k]],
    beyond_margin = if (what == "MPM") f$mpm_wrong_beyond[k] else NA,
    pips = if (what == "no answer") paste("status:", f$status[k]) else mapply(pip_text, f$id[k], f$s[k], what), flagged = f$flagged[k], warnings = f$warnings[k], tier = f$tier[k])
  rbind(row(bad(f$hpm_wrong), "HPM"), row(bad(f$mpm_wrong), "MPM"), row(!dl, "no answer"))
}
# Fits whose sampled HPM equals their sampled MPM: does the common answer equal the exact ones?
table_agreement <- function(f, d) {
  j <- match(f$id, d$id)
  same <- f$outcome == "delivered" & f$hpm == f$mpm; same[is.na(same)] <- FALSE
  open <- d$mpm_unresolved[j]
  hits <- (f$hpm == d$hpm[j]) + (f$mpm == d$mpm[j])
  do.call(rbind, lapply(names(groups_of(d)), function(gn) {
    k <- same & groups_of(d)[[gn]][j]; u <- k & !open
    cnt <- function(z) c(sum(u & z), length(unique(f$id[u & z])))
    b <- cnt(hits == 2); o <- cnt(hits == 1); n <- cnt(hits == 0)
    data.frame(group = gn, fits_with_HPM_equal_MPM = sum(k), equals_both_fits = b[1], equals_both_data_sets = b[2], equals_one_fits = o[1],
               equals_one_data_sets = o[2], equals_neither_fits = n[1], equals_neither_data_sets = n[2], left_out_exact_MPM_unresolved = sum(k & open))
  }))
}
# The same against the true model (not D3), and how often the exact HPM and MPM agree and miss the truth.
table_truth <- function(f, d) {
  j <- match(f$id, d$id)
  same <- f$outcome == "delivered" & f$hpm == f$mpm; same[is.na(same)] <- FALSE
  do.call(rbind, lapply(setdiff(sort(unique(d$design)), "D3"), function(g) {
    k <- same & d$design[j] == g; hit <- f$hpm == d$truth[j]
    e <- d$design == g & !d$mpm_unresolved & d$hpm == d$mpm
    data.frame(design = g, fits_with_HPM_equal_MPM = sum(k), equals_truth_fits = sum(k & hit), equals_truth_data_sets = length(unique(f$id[k & hit])),
      misses_truth_fits = sum(k & !hit), misses_truth_data_sets = length(unique(f$id[k & !hit])), data_sets = sum(d$design == g),
      exact_HPM_equal_MPM = sum(e), exact_agree_and_miss_truth = sum(e & d$hpm != d$truth))
  }))
}
# All 5 seeds give the same wrong answer.
table_same_wrong <- function(f, d) {
  one <- function(m, exact, open, name) {
    bad <- vapply(seq_len(nrow(d)), function(a) {
      k <- which(f$id == d$id[a])
      !open[a] && length(k) == SEEDS && all(f$outcome[k] == "delivered") && length(unique(m[k])) == 1 && m[k][1] != exact[a]
    }, NA)
    data.frame(outcome = name, data_sets_all_5_seeds_same_wrong_answer = sum(bad), which = paste(d$id[bad], collapse = "; "))
  }
  rbind(one(f$hpm, d$hpm, rep(FALSE, nrow(d)), "HPM"), one(f$mpm, d$mpm, d$mpm_unresolved, "MPM"))
}
MEASURES <- c(pip_max = "largest PIP error", pip_mean = "mean PIP error", regret = "HPM regret", ev_rel = "evidence error, signed", ev_abs = "evidence error, absolute",
              ev_log = "log evidence error", mass_found = "mass found", elapsed_s = "time (s)", peak_memory_mb = "memory (MB)")
with_abs <- function(f) { f$ev_abs <- abs(f$ev_rel); f }
table_quantiles <- function(f, d) {                     # one value per delivered fit; descriptive
  f <- with_abs(f); f <- f[f$outcome == "delivered", ]; j <- match(f$id, d$id)
  do.call(rbind, lapply(names(MEASURES), function(m) do.call(rbind, lapply(names(groups_of(d)), function(gn)
    cbind(measure = MEASURES[[m]], group = gn, quant(f[[m]][groups_of(d)[[gn]][j]]))))))
}
# Average and worst over the seeds, then a bootstrap of data sets within cells: mean and median with percentile intervals.
table_bootstrap <- function(f, d, measures = c("pip_max", "pip_mean", "regret", "ev_rel", "ev_abs", "ev_log", "mass_found")) {
  f <- with_abs(f); f <- f[f$outcome == "delivered", ]
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(BOOT_SEED)
  draws <- lapply(split(seq_len(nrow(d)), factor(d$cell, unique(d$cell))), function(k) matrix(k[sample.int(length(k), N_BOOT * length(k), TRUE)], N_BOOT))
  gr <- groups_of(d); res <- list()
  for (m in measures) for (how in c("average", "worst")) {
    fun <- if (how == "average") mean else if (m == "mass_found") min else function(z) z[which.max(abs(z))]
    v <- vapply(d$id, function(i) { z <- f[[m]][f$id == i]; z <- z[!is.na(z)]; if (length(z)) fun(z) else NA_real_ }, 0)
    for (gn in names(gr)) {
      idx <- do.call(cbind, draws[unique(d$cell[gr[[gn]]])])
      b <- matrix(v[idx], N_BOOT)
      ci <- function(z) quantile(z, c(0.025, 0.975), na.rm = TRUE, names = FALSE)
      bm <- ci(rowMeans(b, na.rm = TRUE)); bd <- ci(apply(b, 1, median, na.rm = TRUE)); x <- v[gr[[gn]]]
      res[[length(res) + 1]] <- data.frame(measure = MEASURES[[m]], over_seeds = how, group = gn, data_sets = sum(!is.na(x)), mean = mean(x, na.rm = TRUE),
        mean_lower95 = bm[1], mean_upper95 = bm[2], median = median(x, na.rm = TRUE), median_lower95 = bd[1], median_upper95 = bd[2])
    }
  }
  do.call(rbind, res)
}
# Decisions, evidence bound, delivery and cost per group.
table_counts <- function(f, d) {
  j <- match(f$id, d$id); dl <- f$outcome == "delivered"
  n <- function(k) sum(k, na.rm = TRUE)
  do.call(rbind, lapply(names(groups_of(d)), function(gn) {
    k <- groups_of(d)[[gn]][j]; x <- k & dl; beyond <- x & !is.na(f$mpm_wrong_beyond) & f$mpm_wrong_beyond
    data.frame(group = gn, assigned = n(k), delivered = n(x), not_delivered = n(k & f$outcome == "not_delivered"), technically_missing = n(k & f$outcome == "technical_missing"),
      HPM_wrong = n(x & f$hpm_wrong), MPM_wrong = n(x & f$mpm_wrong), MPM_wrong_beyond_margin_fits = n(beyond), MPM_wrong_beyond_margin_data_sets = length(unique(f$id[beyond])),
      lower95_below_exact = n(x & f$lower95_below), flagged = n(x & f$flagged), tier_1 = n(x & f$tier == 1), escalated = n(x & f$escalated), cpu_hours = n(f$cpu_s[k]) / 3600)
  }))
}
CHECKS <- c("flagged", "checks_passed_final_not_true", "checks_passed_calibration_not_true", "local_limit", "E1", "E2", "E3", "low_empirical_ESS",
            "near_tie_truncated", "forced_pilot_steps", "grid_unconverged", "grid_fallback", "escalated")
table_warnings <- function(f) {
  f <- with_abs(f); f <- f[f$outcome == "delivered", ]
  n <- function(k) sum(k, na.rm = TRUE)
  do.call(rbind, lapply(CHECKS, function(w) do.call(rbind, lapply(c(TRUE, FALSE), function(on) {
    z <- f[!is.na(f[[w]]) & f[[w]] == on, ]
    data.frame(warning = w, fired = on, fits = nrow(z), HPM_wrong = n(z$hpm_wrong), MPM_wrong = n(z$mpm_wrong), MPM_wrong_beyond_margin = n(z$mpm_wrong_beyond),
      PIP_error_above_0.02 = n(z$pip_max > PIP_GOOD), PIP_error_above_0.10 = n(z$pip_max > PIP_ADVERSE), evidence_error_above_5pct = n(z$ev_abs > EV_GOOD),
      evidence_error_above_20pct = n(z$ev_abs > EV_ADVERSE), median_PIP_error = quant(z$pip_max)$median, max_PIP_error = quant(z$pip_max)$max, max_evidence_error = quant(z$ev_abs)$max)
  }))))
}
# Exact posteriors, by cell.
table_exact <- function(d) do.call(rbind, lapply(unique(d$cell), function(ce) {
  z <- d[d$cell == ce, ]; big <- is.na(z$n90)
  data.frame(cell = ce, data_sets = nrow(z), median_SNR = median(z$snr), median_HPM_probability = median(z$hpm_prob), min_HPM_probability = min(z$hpm_prob), median_gap = median(z$gap),
    min_gap = min(z$gap), median_models_90 = median(ifelse(big, Inf, z$n90)), more_than_10000 = sum(big), min_distance_to_half = min(z$nearest_half),
    max_mass_at_K = max(z$mass_K), max_mass_at_K_minus_1 = max(z$mass_K1), HPM_80_digit_cases = sum(z$hpm_ambiguous), MPM_unresolved = sum(z$mpm_unresolved),
    D2_both_columns_above_0.10 = if (z$design[1] == "D2") sum(z$d2_split) else NA)
}))
# Arm T next to the main fit with the same data and seed.
table_arm_t <- function(ft, fm) {
  k <- match(paste(ft$id, ft$s), paste(fm$id, fm$s)); m <- with_abs(fm[k, ]); ft <- with_abs(ft)
  both <- ft$outcome == "delivered" & !is.na(k) & m$outcome == "delivered"
  tab <- do.call(rbind, lapply(names(MEASURES), function(x) rbind(
    cbind(measure = MEASURES[[x]], fit = "tier 1 forced", quant(ft[[x]][both])), cbind(measure = MEASURES[[x]], fit = "main fit, same seed", quant(m[[x]][both])))))
  w <- function(z) sum(z[both], na.rm = TRUE)
  cnt <- data.frame(fit = c("tier 1 forced", "main fit, same seed"), pairs = sum(both), HPM_wrong = c(w(ft$hpm_wrong), w(m$hpm_wrong)), MPM_wrong = c(w(ft$mpm_wrong), w(m$mpm_wrong)),
    MPM_wrong_beyond_margin = c(w(ft$mpm_wrong_beyond), w(m$mpm_wrong_beyond)), flagged = c(w(ft$flagged), w(m$flagged)), tier_1 = c(w(ft$tier == 1), w(m$tier == 1)))
  list(quantiles = tab, counts = cnt)
}

# --- projection after the gate (sections 3.8 and 4) ---------------------------------------------------------------------
RERUN_H <- 5; LIMIT_H <- 90; HELD_UP <- 3

# units: one row per kind (kind, part = main|T|P, left, threads). runs: one row per measured run (kind, name, elapsed, cpu).
project <- function(units, runs, spent) {
  units$slowest <- vapply(units$kind, function(k) { z <- runs$elapsed[runs$kind == k]; if (length(z)) max(z) else NA_real_ }, 0)
  units$hours <- ifelse(units$left == 0, 0, units$left * units$slowest * units$threads / 3600)
  h <- function(parts) sum(units$hours[units$part %in% parts]) + spent + RERUN_H
  total <- c(all = h(c("main", "T", "P")), without_P = h(c("main", "T")), main_only = h("main"))
  action <- if (anyNA(total)) "a kind of unit has no measurement: no decision" else if (total[["all"]] <= LIMIT_H) "keep both arms" else
    if (total[["without_P"]] <= LIMIT_H) "drop arm P" else if (total[["main_only"]] <= LIMIT_H) "drop arms P and T" else "STOP and ask the owner"
  list(units = units, total = total, action = action)
}
held_up <- function(runs) runs$elapsed > HELD_UP * runs$cpu
