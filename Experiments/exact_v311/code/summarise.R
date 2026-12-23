# summarise.R -- tables and verdict from the study's output folder.
#   Rscript summarise.R --root ROOT --out DIR
# Until every main fit has been assigned and run, and all exact and score checks have passed, it prints "incomplete" with
# the reasons and writes no table, so no accuracy result is seen early. In test mode (EXACT_V311_MODE=test) it writes the
# tables for whatever is there.
sd0 <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
for (f in c("common.R", "design.R", "analysis.R")) source(file.path(sd0, f))
a <- args_list(); root <- need(a, "root"); out <- need(a, "out"); test <- design_mode() == "test"
CODE <- list(core = character(0), enum = character(0), oracle = character(0), code = character(0))      # hashes seen
seen <- function(v) for (k in names(CODE)) CODE[[k]] <<- unique(c(CODE[[k]], v[[k]]))

# --- data sets ----------------------------------------------------------------------------------------------------------
slots <- slot_table(); REF <- list(); SCORES <- list()
absent <- mapply(function(g, p, k) d3_slot_absent(root, g, p, k), slots$g, slots$p, slots$k)
if (test) absent <- absent | !file.exists(file.path(root, "data", slots$id, "meta.json"))
slots <- slots[!absent, ]
read_slot <- function(z) {
  base <- data.frame(id = z$id, i = z$i, g = z$g, design = if (z$g == 6) "P" else paste0("D", z$g), p = z$p, k = z$k, exact = "missing", hpm = "", mpm = "", truth = "",
    mpm_unresolved = FALSE, stringsAsFactors = FALSE)
  base$cell <- paste0(base$design, " p", base$p)
  sf <- file.path(root, "data", sprintf("search_g%d_p%d.json", z$g, z$p))
  base$cell_exhausted <- z$g == 3 && file.exists(sf) && isTRUE(read_json(sf)$exhausted)
  fr <- file.path(root, "exact", paste0(z$id, ".ref.json")); fm <- file.path(root, "data", z$id, "meta.json")
  num <- c("snr", "t", "r", "hpm_score", "hpm_prob", "gap", "n90", "nearest_half", "mass_K", "mass_K1", "mass_K2", "d2_split", "hpm_ambiguous", "log_Z"); base[num] <- NA_real_
  if (!file.exists(fr) || !file.exists(fm)) return(base)
  ref <- read_json(fr); m <- read_json(fm); seen(ref$code); seen(m$code)
  fc <- file.path(root, "exact", paste0(z$id, ".cpp.json")); if (!file.exists(fc)) return(base); seen(read_json(fc)$code)
  if (ref$sha256_X != m$sha256_X || ref$sha256_y != m$sha256_y) { base$exact <- "failed"; return(base) }
  REF[[z$id]] <<- ref
  fs <- file.path(root, "exact", paste0(z$id, ".scores.json")); if (file.exists(fs)) SCORES[[z$id]] <<- jsonlite::fromJSON(fs, simplifyVector = FALSE)$fits
  e <- ref$describe
  base$exact <- if (isTRUE(ref$pass)) "ok" else "failed"
  base$hpm <- model_text(ref$hpm); base$mpm <- model_text(ref$mpm); base$truth <- model_text(m$true_model); base$mpm_unresolved <- isTRUE(ref$mpm_unresolved)
  base[num] <- list(m$snr, m$t %||% NA, m$r, ref$hpm_score, e$hpm_probability, e$score_gap, e$n_models_90 %||% NA, e$nearest_pip_distance, e$mass_at_K, e$mass_at_K_minus_1, e$mass_at_K_minus_2,
                    e$d2_split %||% NA, ref$hpm_ambiguous, ref$log_Z)
  base
}
D <- do.call(rbind, lapply(seq_len(nrow(slots)), function(a) read_slot(slots[a, ])))

# --- fits ---------------------------------------------------------------------------------------------------------------
plan <- fit_table(); plan <- plan[plan$id %in% D$id, ]; EXTRACT <- list()
read_fit <- function(z) {
  st <- fit_state(fit_dir(root, z$arm, z$id, z$s))
  b <- data.frame(arm = z$arm, id = z$id, s = z$s, seed = z$seed, attempts = st$attempts, status = NA_character_, score_check = NA, tier = NA_real_, elapsed_s = NA_real_,
    cpu_s = NA_real_, peak_memory_mb = NA_real_, warnings = "", stringsAsFactors = FALSE)
  b[CHECKS] <- NA
  m0 <- c("hpm", "mpm"); b[m0] <- NA_character_
  b[c("hpm_wrong", "mpm_wrong", "mpm_wrong_beyond", "lower95_below")] <- NA
  b[c("pip_max", "pip_mean", "ev_log", "ev_rel", "regret", "mass_found", "hpm_score", "mpm_score", "exact_mpm_score")] <- NA_real_
  b$outcome <- switch(st$state, done = "delivered", invalid = "invalid", technical_missing = "technical_missing", "not_run")
  if (st$state != "done") return(b)
  x <- read_json(file.path(st$path, "extract.json")); if (!is.null(x$code)) seen(x$code)
  b$status <- x$status; b$elapsed_s <- x$elapsed_s %||% NA; b$cpu_s <- x$cpu_s %||% NA; b$peak_memory_mb <- x$peak_memory_mb %||% NA; b$tier <- x$tier %||% NA
  if (x$status != "completed") { b$outcome <- "not_delivered"; return(b) }
  ref <- REF[[z$id]]; if (is.null(ref)) return(b)
  if (x$sha256_X != ref$sha256_X || x$sha256_y != ref$sha256_y || x$seed != z$seed || x$branch_run != "smc") { b$outcome <- "invalid"; return(b) }
  sc <- Filter(function(q) q$arm == z$arm && q$s == z$s, SCORES[[z$id]]); if (!length(sc)) return(b)
  b$score_check <- isTRUE(sc[[1]]$checks$pass)
  m <- measure_fit(x, ref, sc[[1]]); b[names(m)] <- m
  fl <- x$flags
  b[CHECKS] <- list(m$flagged, !isTRUE(fl$checks_passed_final), !isTRUE(fl$checks_passed_calibration), isTRUE(fl$local_limit), isTRUE(fl$E1), isTRUE(fl$E2), isTRUE(fl$E3), isTRUE(fl$low_empirical_ESS),
    isTRUE(fl$near_tie_truncated), isTRUE(fl$forced_pilot_steps > 0), isTRUE(fl$grid_unconverged), !identical(fl$grid_fallback, "none"), isTRUE(x$escalated))
  b$warnings <- paste(CHECKS[-1][unlist(b[CHECKS[-1]])], collapse = ", ")
  EXTRACT[[paste(z$arm, z$id, z$s)]] <<- x
  b
}
F <- do.call(rbind, lapply(seq_len(nrow(plan)), function(a) read_fit(plan[a, ])))
main <- F[F$arm == "main", ]; Dm <- D[D$g <= 5, ]

# --- verdict ------------------------------------------------------------------------------------------------------------
v <- verdict(main, Dm)
blocked <- character(0)
dl <- F$outcome == "delivered"
if (any(dl & is.na(F$score_check))) blocked <- c(blocked, sprintf("score check not run yet for %d fits (score job)", sum(dl & is.na(F$score_check))))
if (any(dl & !is.na(F$score_check) & !F$score_check)) blocked <- c(blocked, "the sampler's score differs from the reference: stop (section 3.2)")
if (!test && system2("/usr/bin/python3", c(shQuote(file.path(sd0, "slurm", "budget.py")), "idle", "--root", shQuote(root)), stdout = FALSE) != 0)
  blocked <- c(blocked, "jobs of the study are still queued or running (or Slurm did not answer, or the ledger is not complete)")
for (k in c("core", "enum", "oracle")) if (length(CODE[[k]]) > 1) blocked <- c(blocked, paste("more than one version of", k, "was used"))
if (!test) blocked <- c(blocked, code_problems(lapply(list.files(file.path(root, "manifests"), full.names = TRUE), readLines), CODE$code))
if (length(blocked)) v <- list(verdict = "incomplete", reasons = c(blocked, if (v$verdict == "incomplete") v$reasons))
cat("VERDICT:", v$verdict, "\n"); cat(paste0("  - ", v$reasons, "\n"), sep = "")
if (v$verdict == "incomplete" && !test) quit(status = 0)

# --- tables -------------------------------------------------------------------------------------------------------------
dir.create(out, recursive = TRUE, showWarnings = FALSE)
pip_text <- function(id, s, what, arm = "main") {                  # exact and sampled PIPs of the columns that differ
  x <- EXTRACT[[paste(arm, id, s)]]; ref <- REF[[id]]; e <- if (what == "HPM") ref$hpm else ref$mpm; h <- if (what == "HPM") x$hpm else x$mpm
  e <- as.integer(unlist(e)); h <- as.integer(unlist(h)); j <- sort(union(setdiff(e, h), setdiff(h, e)))
  paste(sprintf("%d: %.4f / %.4f", j, ref$pip[j], x$pip_primary[match(j, x$pip_columns)]), collapse = "; ")
}
md <- c("# Results tables", "", paste("Verdict:", v$verdict), paste("-", v$reasons), "",
        paste("Code hashes:", paste(names(CODE), vapply(CODE, paste, "", collapse = " and "), collapse = "; ")), "",
        "How fits are counted: an R error inside the sampler, a crash of it, or a kill for memory is an outcome (not delivered), never a technical failure.",
        "The adverse rules on a wrong HPM and a wrong MPM use the delivered fits only. Fits not delivered have their own rule (more than 10 of 1,000), and they count as disagreements in the primary table.", "")
put <- function(x, name, title) {
  if (is.null(x) || !nrow(x)) { md <<- c(md, paste("##", title), "", "None.", ""); return(invisible()) }
  write.csv(x, file.path(out, paste0(name, ".csv")), row.names = FALSE)
  s <- as.data.frame(lapply(x, function(z) if (is.numeric(z)) ifelse(is.na(z), "", formatC(z, digits = 4, format = "g")) else ifelse(is.na(z), "", as.character(z))))
  md <<- c(md, paste("##", title), "", paste0("| ", paste(names(x), collapse = " | "), " |"), paste0("|", strrep("---|", ncol(x))),
           apply(s, 1, function(r) paste0("| ", paste(r, collapse = " | "), " |")), "")
}
report <- function(f, d, prefix, title, arm) {
  put(table_primary(f, d), paste0(prefix, "primary"), paste(title, "- data sets with a disagreement in any assigned fit"))
  put(table_disagreements(f, d, function(id, s, what) pip_text(id, s, what, arm)), paste0(prefix, "disagreements"), paste(title, "- every disagreement (PIPs: exact / sampled)"))
  put(table_agreement(f, d), paste0(prefix, "agreement_when_wrong"), paste(title, "- fits whose HPM equals their MPM, against the exact answers"))
  put(table_truth(f, d), paste0(prefix, "against_truth"), paste(title, "- the same against the true model"))
  put(table_same_wrong(f, d), paste0(prefix, "same_wrong"), paste(title, "- all 5 seeds agree on a wrong answer"))
  put(table_counts(f, d), paste0(prefix, "counts"), paste(title, "- counts of fits"))
  put(table_quantiles(f, d), paste0(prefix, "quantiles"), paste(title, "- continuous measures, one value per fit"))
  put(table_bootstrap(f, d), paste0(prefix, "bootstrap"), paste(title, "- over seeds, then bootstrap of data sets within cells"))
  put(table_warnings(f), paste0(prefix, "warnings"), paste(title, "- errors with and without each warning"))
  put(d[d$mpm_unresolved, c("id", "design", "p", "hpm", "mpm", "nearest_half")], paste0(prefix, "mpm_unresolved"), paste(title, "- data sets whose exact MPM is unresolved (a PIP within 1e-8 of 0.5)"))
  put(table_exact(d), paste0(prefix, "exact"), paste(title, "- the exact posteriors"))
}
report(main, Dm, "main_", "Main study", "main")
search <- do.call(rbind, lapply(c(18, 20), function(p) {
  f <- file.path(root, "data", sprintf("search_g3_p%d.json", p)); if (!file.exists(f)) return(NULL)
  do.call(rbind, lapply(jsonlite::fromJSON(f, simplifyVector = FALSE)$entries, function(x) data.frame(p = p, r = x$r, reserve = x$reserve, slot = x$slot %||% NA, failure = x$failure %||% "",
    t = x$t %||% NA, PIP = x$f %||% NA, midpoints = x$n_midpoints, all_steps = paste(vapply(x$trace, function(z) sprintf("%.7g:%.4f", z$t, z$f), ""), collapse = " "))))
}))
put(search, "d3_search", "D3 search - every candidate, with all t:PIP pairs")
ft <- F[F$arm == "T", ]
if (any(ft$outcome == "delivered")) {
  z <- table_arm_t(ft, main); put(z$counts, "armT_counts", "Arm T (not in the verdict) - counts"); put(z$quantiles, "armT_quantiles", "Arm T (not in the verdict) - measures")
  put(table_disagreements(ft, Dm, function(id, s, what) pip_text(id, s, what, "T")), "armT_disagreements", "Arm T - every disagreement")
}
fp <- F[F$arm == "P", ]; Dp <- D[D$g == 6 & D$exact == "ok", ]; fp <- fp[fp$id %in% Dp$id, ]
if (any(fp$outcome == "delivered")) report(fp, Dp, "armP_", "Arm P, p > n (not in the verdict)", "P")
write.csv(D, file.path(out, "datasets.csv"), row.names = FALSE); write.csv(F, file.path(out, "fits.csv"), row.names = FALSE)
writeLines(md, file.path(out, "TABLES.md"))
cat("tables in", out, "\n")
