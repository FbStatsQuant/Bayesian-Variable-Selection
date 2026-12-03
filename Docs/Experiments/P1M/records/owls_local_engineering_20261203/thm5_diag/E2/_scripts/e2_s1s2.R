# E2 (S1/S2 part): read-only extraction from stored rds. Writes only under E2/<dataset_id>/.
# Run: nice -n 19 Rscript e2_s1s2.R
suppressMessages(library(jsonlite))
base <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs"
out  <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/thm5_diag/E2"
sets <- c("S1_02","S1_03","S1_04","S1_06","S1_07","S2_030","S2_070","S2_089","S2_090","S2_120")
wj <- function(x, f) writeLines(toJSON(x, auto_unbox = TRUE, na = "null", digits = NA, pretty = TRUE, null = "null"), f)
fv <- function(value, src) list(value = value, source = src)
as_model <- function(s) as.integer(strsplit(s, ",")[[1]])

for (s in sets) for (r in 1:2) {
  rds <- sprintf("%s/%s/rep_%03d.rds", base, s, r)
  id  <- sprintf("%s_rep%d", s, r)
  if (!file.exists(rds)) { cat("MISSING", rds, "\n"); next }
  x <- readRDS(rds); e <- x$extra
  d <- file.path(out, id); dir.create(d, showWarnings = FALSE, recursive = TRUE)
  P <- function(f) sprintf("rds:%s", f)
  S0 <- x$support

  ## ---- a) ls0.json
  ls0 <- list(
    dataset = id, record = rds,
    stored = list(
      ls0_improved       = fv(e$flags$ls0_improved,       P("extra$flags$ls0_improved")),
      ls0_hpm_changed    = fv(e$flags$ls0_hpm_changed,    P("extra$flags$ls0_hpm_changed")),
      ls0_local_limit    = fv(e$flags$ls0_local_limit,    P("extra$flags$ls0_local_limit")),
      local_limit        = fv(e$flags$local_limit,        P("extra$flags$local_limit")),
      final_local_limit  = fv(e$flags$final_local_limit,  P("extra$flags$final_local_limit")),
      local_certified    = fv(e$local_certified,          P("extra$local_certified")),
      ls0_setting_on     = fv(x$settings$ls0$value,       P("settings$ls0$value")),
      ls0_seconds        = fv(e$timings$final_detail$ls0, P("extra$timings$final_detail$ls0")),
      local_seconds      = fv(e$timings$final_detail$local, P("extra$timings$final_detail$local")),
      budgets            = fv(e$budgets,                  P("extra$budgets")),
      preflight_ls0_worst_case = fv(e$preflight$ls0_worst_case,
          P("extra$preflight$ls0_worst_case (OPERATIONAL WORST-CASE ESTIMATE written before the run; not the actual LS0 trajectory)"))
    ),
    not_stored = list(
      moves = "not stored", termination = "not stored", centre_F = "not stored",
      returned_F = "not stored", n_evaluated = "not stored", ls0_cap = "not stored (only the preflight worst-case estimate above)",
      path_and_move_types = "not stored", start_mode_or_centre_model = "not stored",
      note = "No field in the rds (searched all 281 distinct nested paths over the 20 records, see _scripts/rds_all_paths_counts.csv) holds an LS0 move count, termination reason, centre/returned F, n_evaluated, cap, path, or the start mode. Only the three ls0_* flags, the LS0 wall time and the preflight estimate are stored."
    )
  )
  wj(ls0, file.path(d, "ls0.json"))

  ## ---- b) provenance.json
  hpm <- e$hpm; mpm <- e$mpm_list; sel <- x$selected
  tm <- e$top_models
  tm10 <- head(tm, 10)
  tm10$miss <- vapply(tm10$model, function(m) length(setdiff(S0, as_model(m))), 0L)
  tm10$add  <- vapply(tm10$model, function(m) length(setdiff(as_model(m), S0)), 0L)
  prov <- list(
    dataset = id, record = rds,
    S0 = fv(S0, P("support")),
    hpm = fv(hpm, P("extra$hpm")), hpm_summary_copy = fv(x$summary$hpm, P("summary$hpm")),
    hpm_F = fv(e$hpm_F, P("extra$hpm_F")),
    F_S0 = fv(x$diag_post$logpost_S0, P("diag_post$logpost_S0")),
    logpost_hpm = fv(x$diag_post$logpost_hpm, P("diag_post$logpost_hpm")),
    hpm_F_check = fv(x$diag_post$hpm_F_check, P("diag_post$hpm_F_check")),
    S0_note = fv(x$diag_post$S0_note, P("diag_post$S0_note")),
    hpm_F_minus_F_S0 = fv(e$hpm_F - x$diag_post$logpost_S0, "derived: extra$hpm_F - diag_post$logpost_S0"),
    hpm_eq_S0 = fv(setequal(hpm, S0), "derived: setequal(extra$hpm, support)"),
    hpm_miss = fv(length(setdiff(S0, hpm)), "derived: |S0 \\ hpm|"),
    hpm_add = fv(length(setdiff(hpm, S0)), "derived: |hpm \\ S0|"),
    mpm = fv(mpm, P("extra$mpm_list")),
    selected = fv(sel, P("selected")),
    mpm_eq_S0 = fv(setequal(mpm, S0), "derived: setequal(extra$mpm_list, support)"),
    selected_eq_S0 = fv(setequal(sel, S0), "derived: setequal(selected, support)"),
    success_flag = fv(x$success, P("success")),
    pi_S0 = fv(x$diag_post$pi_S0, P("diag_post$pi_S0")),
    gap_logpost = fv(x$diag_post$gap_logpost, P("diag_post$gap_logpost")),
    best_rival = fv(x$diag_post$best_rival, P("diag_post$best_rival")),
    ls0_hpm_changed = fv(e$flags$ls0_hpm_changed, P("extra$flags$ls0_hpm_changed")),
    ls0_improved = fv(e$flags$ls0_improved, P("extra$flags$ls0_improved")),
    top10_models = list(value = tm10, source = P("extra$top_models (rows 1-10); miss/add derived vs support")),
    phase = "not stored", stage = "not stored", round = "not stored", phi = "not stored",
    mechanism = "not stored", island = "not stored", particle = "not stored",
    note = "The rds holds the HPM, its F, and F(S0), but no record of where/when the HPM was first visited (no phase/stage/round/phi/mechanism/island/particle). extra$stage_table has no per-stage best F or best model. The only provenance bits are the ls0_improved / ls0_hpm_changed flags (whether LS0 changed the HPM)."
  )
  wj(prov, file.path(d, "provenance.json"))

  ## ---- c) pip_stored.json/.csv
  pip <- x$pip; pl <- e$pip_list
  nullidx <- setdiff(seq_along(pip), S0)
  top20 <- nullidx[order(-pip[nullidx])][seq_len(min(20, length(nullidx)))]
  # pip_list is named by variable index (character names "1","2",...)
  pl_by <- function(j) { nm <- names(pl); if (is.null(nm)) as.numeric(pl[j]) else as.numeric(pl[match(as.character(j), nm)]) }
  tab <- rbind(
    data.frame(variable = S0, role = "true", null_rank_by_pip = NA_integer_, pip = pip[S0], pip_list = pl_by(S0)),
    data.frame(variable = top20, role = "null_top20_by_pip", null_rank_by_pip = seq_along(top20), pip = pip[top20], pip_list = pl_by(top20)))
  write.csv(tab, file.path(d, "pip_stored.csv"), row.names = FALSE, na = "NA")
  es <- e$ess_per_stage
  fb <- es[es$phase == "final_bridge", ]
  isl <- sort(unique(fb$island))
  per_island <- do.call(rbind, lapply(isl, function(i) {
    z <- fb[fb$island == i, ]; k <- which.min(z$ess)
    data.frame(island = i, log_Z_r = e$log_Z_r[i], min_ess = z$ess[k], stage_of_min = z$stage[k], phi_of_min = z$phi[k],
               n_bridge_stages = nrow(z))
  }))
  write.csv(per_island, file.path(d, "per_island_logZ_minESS.csv"), row.names = FALSE)
  pj <- list(
    dataset = id, record = rds,
    stored_pip_objects = list(
      pip = fv(sprintf("numeric vector length %d (primary PIP)", length(pip)), P("pip")),
      pip_list = fv(sprintf("named numeric vector length %d (PIP from the top-store list)", length(pl)), P("extra$pip_list")),
      pip_vs_pip_list_max_abs_diff = fv(max(abs(pip - pl_by(seq_along(pip)))), "derived: max |pip - extra$pip_list|"),
      diag_post_pip_summary = fv(x$diag_post[c("min_true_pip","max_null_pip","n_null_pip_gt_half","sum_pip")], P("diag_post$min_true_pip etc."))
    ),
    per_island_stored = list(
      log_Z_r = fv(e$log_Z_r, P("extra$log_Z_r (one value per island, islands 1..R)")),
      log_Z = fv(e$log_Z, P("extra$log_Z")),
      log_Z_r_spread = fv(e$log_Z_r_spread, P("extra$log_Z_r_spread")),
      min_ess_per_island_derived = fv(per_island, "derived: min over final_bridge rows per island of extra$ess_per_stage$ess (also in per_island_logZ_minESS.csv)"),
      global_min_ess = fv(e$ess_min, P("extra$ess_min (min_ess_over_N, phase, island, stage, phi)")),
      global_min_ess_over_N_derived_check = fv(min(per_island$min_ess) / e$N_particles, "derived: min per-island min_ess / extra$N_particles (compare with extra$ess_min$min_ess_over_N)")
    ),
    storage_answer = list(
      per_round_PIP = "NOT stored (no rb_round, no per-round object in the rds)",
      per_island_PIP = "NOT stored (pip and pip_list are single merged vectors; no island dimension)",
      per_island_MPM = "NOT stored (only the single mpm_list / selected)",
      per_island_logZ = "stored: extra$log_Z_r",
      per_island_min_ESS = "derivable from extra$ess_per_stage (per island, per bridge stage); extra$ess_min gives only the global minimum"
    ),
    csv_columns = "pip_stored.csv: variable index (1-based), role (true | null_top20_by_pip), pip (rds$pip), pip_list (rds$extra$pip_list)"
  )
  wj(pj, file.path(d, "pip_stored.json"))

  ## ---- d) stage_table.csv, ess_per_stage.csv, meta
  st <- e$stage_table
  write.csv(st, file.path(d, "stage_table.csv"), row.names = FALSE, na = "NA")
  write.csv(es, file.path(d, "ess_per_stage.csv"), row.names = FALSE, na = "NA")
  ph <- table(st$phase)
  fbn <- tapply(st$stage[st$phase == "final_bridge"], st$island[st$phase == "final_bridge"], length)
  meta <- list(
    dataset = id, record = rds,
    n_stages_final = fv(x$summary$n_stages_final, P("summary$n_stages_final")),
    n_stages_per_island = fv(e$ess_min$n_stages_per_island, P("extra$ess_min$n_stages_per_island")),
    N_particles = fv(e$N_particles, P("extra$N_particles")),
    N0 = fv(e$budgets$N0, P("extra$budgets$N0")),
    islands = fv(e$islands, P("extra$islands")),
    L = fv(e$budgets$L, P("extra$budgets$L")),
    H0 = fv(e$budgets$H0, P("extra$budgets$H0")),
    Hm = "not stored (budgets holds H0 only)",
    ell = fv(e$budgets$ell, P("extra$budgets$ell")),
    budgets_all = fv(e$budgets, P("extra$budgets")),
    stage_table_rows = fv(nrow(st), "derived: nrow(extra$stage_table)"),
    stage_table_rows_by_phase = fv(as.list(ph), "derived: table(extra$stage_table$phase)"),
    final_bridge_rows_per_island = fv(as.list(fbn), "derived: count of final_bridge rows per island in extra$stage_table"),
    stage_table_covers = "pilot (island 0) + diag rounds + final_bridge only; burn-in rounds (L) and measured rounds are NOT rows in the table",
    stage_fields_missing = fv(e$stage_fields_missing, P("extra$stage_fields_missing")),
    check_n_stages_final_vs_islands_x_per_island = fv(x$summary$n_stages_final == e$islands * e$ess_min$n_stages_per_island, "derived"),
    check_final_bridge_rows_vs_per_island = fv(all(fbn == e$ess_min$n_stages_per_island), "derived: every island has n_stages_per_island final_bridge rows")
  )
  wj(meta, file.path(d, "meta_budgets.json"))
  cat("done", id, "\n")
}
