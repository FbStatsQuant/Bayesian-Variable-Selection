# compare.R -- frozen vs candidate vs stored campaign record. Writes comparison.tsv and prints the report-gap checks.
ROOT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
timing_like <- c("timings", "timings_calibration", "peak_memory_kb")      # machine-dependent counters (excluded)
rec_excl <- c("host", "started", "finished", "wall_sec_harness", "runtime_sec", "diag_sec", "software", "settings", "summary")
new_fields <- c("log_Z_report", "log_Z_report_rel_m0", "log_Z_lower95_report", "evidence_raw_gap", "evidence_raw_gap_gt1", "evidence_point_field")
rows <- list(); add <- function(rep, cmp, field, ident, note = "") rows[[length(rows) + 1]] <<- data.frame(rep = rep, comparison = cmp, field = field, identical = ident, note = note)
rd <- function(v, r) readRDS(file.path("runs", v, "smcbvs/S2_080", sprintf("rep_%03d.rds", r)))
summ <- list()
for (r in c(48, 80)) {
  F <- rd("frozen", r); C <- rd("cand", r); S <- readRDS(file.path(ROOT, "runs/S1S2/smcbvs/S2_080", sprintf("rep_%03d.rds", r)))
  # (i) vs (ii): every pre-existing field
  for (f in setdiff(names(F), c(rec_excl, "extra", "pip"))) add(r, "frozen_vs_cand", f, identical(F[[f]], C[[f]]))
  add(r, "frozen_vs_cand", "pip", identical(F$pip, C$pip))
  for (f in names(F$extra)) {
    if (f == "preflight") {   # preflight embeds a measured timing (seconds_per_score, est_seconds): compare all other subfields
      pf <- function(x) x[setdiff(names(x), c("seconds_per_score", "est_seconds"))]
      pf2 <- function(x) { x$ls0_worst_case <- pf(x$ls0_worst_case); pf(x) }
      add(r, "frozen_vs_cand", "extra$preflight (excl. measured seconds_per_score, est_seconds)", identical(pf2(F$extra$preflight), pf2(C$extra$preflight)), "timing subfields excluded (wall-clock estimate)")
      add(r, "frozen_vs_cand", "extra$preflight (raw)", identical(F$extra$preflight, C$extra$preflight), "differs only in the measured timing subfields; informational")
      next }
    if (f %in% timing_like) { add(r, "frozen_vs_cand", paste0("extra$", f), identical(F$extra[[f]], C$extra[[f]]), "timing/resource counter: informational, excluded from equality"); next }
    note <- if (f == "engine_tag") "expected: candidate tag adds '+ evidence-report-v2'" else ""
    add(r, "frozen_vs_cand", paste0("extra$", f), identical(F$extra[[f]], C$extra[[f]]), note)
  }
  for (f in c("hpm", "hpm_F", "log_Z", "log_Z_r", "log_Z_list", "pip_list", "mpm_list", "top_models", "tier", "v3_status", "flags"))
    add(r, "frozen_vs_cand", paste0("KEY extra$", f), identical(F$extra[[f]], C$extra[[f]]), "named key field")
  add(r, "frozen_vs_cand", "KEY MPM (selected)", identical(F$selected, C$selected)); add(r, "frozen_vs_cand", "KEY status", identical(F$status, C$status))
  add(r, "frozen_vs_cand", "KEY flags$calibration_triggers", identical(F$extra$flags$calibration_triggers, C$extra$flags$calibration_triggers))
  add(r, "frozen_vs_cand", "KEY list normalizer log_Z_list", identical(F$extra$log_Z_list, C$extra$log_Z_list))
  # fields only in the candidate
  for (f in setdiff(names(C$extra), names(F$extra))) add(r, "cand_only_fields", paste0("extra$", f), NA, if (f %in% new_fields) "new reported-point field (expected)" else "UNEXPECTED new field")
  # (i) vs stored
  add(r, "frozen_vs_stored", "pip", identical(F$pip, S$pip), if (!identical(F$pip, S$pip)) sprintf("max|diff|=%g", max(abs(F$pip - S$pip))) else "")
  for (f in c("hpm", "hpm_F", "log_Z", "log_Z_r", "log_Z_list", "pip_list", "top_models", "log_Z_rel_m0", "log_Z_lower95", "tier", "v3_status", "flags"))
    add(r, "frozen_vs_stored", paste0("extra$", f), identical(F$extra[[f]], S$extra[[f]]),
        if (!identical(F$extra[[f]], S$extra[[f]]) && is.numeric(F$extra[[f]]) && length(F$extra[[f]]) == length(S$extra[[f]])) sprintf("max|diff|=%g", max(abs(F$extra[[f]] - S$extra[[f]]))) else "")
  add(r, "frozen_vs_stored", "selected", identical(F$selected, S$selected)); add(r, "frozen_vs_stored", "data_md5", identical(F$data_md5, S$data_md5))
  add(r, "frozen_vs_stored", "method_seed", identical(F$method_seed, S$method_seed)); add(r, "frozen_vs_stored", "host", identical(F$host, S$host), paste(F$host, "vs", S$host))
  add(r, "frozen_vs_stored", "R_version", identical(F$R_version, S$R_version), paste(F$R_version, "|", S$R_version))
  # report point checks
  e <- C$extra; ok1 <- identical(e$log_Z_report, max(e$log_Z, e$log_Z_list))
  gap <- e$log_Z_list - e$log_Z
  add(r, "report_point", "log_Z_report == max(log_Z, log_Z_list)", ok1, sprintf("raw=%.10f list=%.10f report=%.10f", e$log_Z, e$log_Z_list, e$log_Z_report))
  add(r, "report_point", "evidence_raw_gap == log_Z_list - log_Z", identical(e$evidence_raw_gap, gap), sprintf("gap=%.6f", e$evidence_raw_gap))
  add(r, "report_point", "evidence_raw_gap_gt1 == (gap > 1)", identical(e$evidence_raw_gap_gt1, gap > 1), as.character(e$evidence_raw_gap_gt1))
  add(r, "report_point", "log_Z_report_rel_m0", isTRUE(all.equal(e$log_Z_report_rel_m0, e$log_Z_report - (e$log_Z - e$log_Z_rel_m0), tolerance = 0)) , sprintf("%.10f", e$log_Z_report_rel_m0))
  add(r, "report_point", "report >= log_Z_list (bound feasible)", e$log_Z_report >= e$log_Z_list)
  add(r, "report_point", "evidence_point_field == 'log_Z_report'", identical(e$evidence_point_field, "log_Z_report"))
  add(r, "report_point", "json_summary mirror (rds extra drops it) - see json", NA, "checked from json below")
  js <- jsonlite::fromJSON(file.path("runs/cand/smcbvs/S2_080", sprintf("rep_%03d.json", r)), simplifyVector = FALSE)
  add(r, "report_point", "json summary log_Z_report", isTRUE(all.equal(js$summary$log_Z_report, e$log_Z_report, tolerance = 1e-14)), "json written with jsonlite digits=NA (15-16 sig. digits); compared at rel tol 1e-14")
  corrected_lower <- max(e$log_Z_lower95, e$log_Z_list)
  add(r, "report_point", "log_Z_lower95_report equals projected bound", identical(e$log_Z_lower95_report, corrected_lower))
  add(r, "report_point", "json summary log_Z_lower95_report", isTRUE(all.equal(js$summary$log_Z_lower95_report, corrected_lower, tolerance=1e-14)))
  summ[[as.character(r)]] <- c(rep = r, raw = e$log_Z, list_ = e$log_Z_list, report = e$log_Z_report, gap = e$evidence_raw_gap, archived_stored_raw = S$extra$log_Z, stored_gap = S$extra$log_Z_list - S$extra$log_Z,
                              wall_frozen = F$wall_sec_harness + F$diag_sec, wall_cand = C$wall_sec_harness + C$diag_sec, wall_stored = S$wall_sec_harness + S$diag_sec)
}
tab <- do.call(rbind, rows); write.table(tab, "comparison.tsv", sep = "\t", quote = FALSE, row.names = FALSE)
print(do.call(rbind, summ), digits = 12)
cat("\nnon-identical rows (identical == FALSE):\n"); print(tab[!is.na(tab$identical) & !tab$identical, ], right = FALSE)
cat("\nn rows:", nrow(tab), " by comparison:\n"); print(table(tab$comparison, tab$identical, useNA = "ifany"))

legacy <- subset(tab, comparison=="frozen_vs_cand" & !grepl("timing|counter|candidate tag|informational",note))
stopifnot(all(legacy$identical), all(tab$identical[tab$comparison=="report_point"], na.rm=TRUE), !any(tab$note=="UNEXPECTED new field"))
