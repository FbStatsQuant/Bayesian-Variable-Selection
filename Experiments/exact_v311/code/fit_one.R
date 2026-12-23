# fit_one.R -- one fit of the sampler (method-v3.1.1-listpip) in its own R process.
#   Rscript fit_one.R --root ROOT --bundle BUNDLE --arm main|T|P --id g1_p18_k01 --s 1 --seed 910000011
# Output: ROOT/fits/<arm>/<id>/s<s>/attempt_<a>/{start.json, fit.rds, extract.json, DONE}. Attempts are never overwritten.
# Exit codes: 0 done (whatever the status of the fit: it is an outcome) or already done; 3 invalid test (wrong hash or
# branch, marker INVALID); 5 no rerun left (two technical failures); 6 the data set does not exist yet (no attempt used);
# 1 any other error of this script.
# The record of a fit killed for memory, or crashed inside the sampler (--status crashed), is written by slurm/fit.sbatch
# with --killed 1. A crash before the sampler started (no file SAMPLER_STARTED) is refused with exit code 1: technical.
sd0 <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
source(file.path(sd0, "common.R")); source(file.path(sd0, "design.R"))
a <- args_list()
root <- need(a, "root"); bundle <- need(a, "bundle"); arm <- need(a, "arm"); id <- need(a, "id")
s <- as.integer(need(a, "s")); seed <- as.integer(need(a, "seed"))
ALLOCATION <- list(mem_gb = 2, hours = 1)

# the row must be one of the assigned fits
plan <- fit_table(); row <- plan[plan$arm == arm & plan$id == id & plan$s == s, ]
if (nrow(row) != 1 || row$seed != seed) stop("not an assigned fit: ", arm, " ", id, " s", s, " seed ", seed)

base <- fit_dir(root, arm, id, s)
finish_attempt <- function(dir, files) write_atomic(paste0(vapply(file.path(dir, files), sha256_file, ""), "  ", files), file.path(dir, "DONE"))

if (!is.null(a$killed)) {                        # the last attempt was killed or crashed: an outcome, not delivered
  st <- fit_state(base); dir <- file.path(base, paste0("attempt_", st$attempts))
  status <- a$status %||% "killed_memory"
  if (st$state != "done" && status == "crashed" && !file.exists(file.path(dir, "SAMPLER_STARTED"))) quit(status = 1)
  if (st$state != "done" && st$attempts > 0) {
    write_json(list(arm = arm, id = id, s = s, seed = seed, status = status, message = need(a, "message"),
                    peak_memory_mb = suppressWarnings(as.numeric(a$peak_mb %||% NA)), elapsed_s = as.numeric(a$elapsed %||% NA)), file.path(dir, "extract.json"))
    finish_attempt(dir, "extract.json")
  }
  quit(status = 0)
}

st <- fit_state(base)
if (st$state == "done") { cat("already done:", arm, id, "s", s, "\n"); quit(status = 0) }
if (st$state == "invalid") { cat("INVALID marker present:", base, "\n"); quit(status = 3) }
if (st$state == "technical_missing") { cat("two technical failures, no rerun left:", base, "\n"); quit(status = 5) }
if (d3_slot_absent(root, row$g, row$p, row$k)) { cat("no such data set (short D3 cell):", id, "\n"); quit(status = 0) }

if (!all(file.exists(file.path(root, "data", id, c("meta.json", "X.bin", "y.bin"))))) { cat("no data set:", id, "- no attempt used\n"); quit(status = 6) }

dir.create(base, recursive = TRUE, showWarnings = FALSE)
dir <- file.path(base, paste0("attempt_", st$attempts + 1L))
if (!dir.create(dir)) stop("attempt exists: ", dir)
write_json(list(arm = arm, id = id, s = s, seed = seed, job = Sys.getenv("SLURM_JOB_ID"), array_job = Sys.getenv("SLURM_ARRAY_JOB_ID"),
                task = Sys.getenv("SLURM_ARRAY_TASK_ID"), node = Sys.info()[["nodename"]], start = format(Sys.time(), tz = "UTC", usetz = TRUE)),
           file.path(dir, "start.json"))
invalid <- function(reason) {
  write_atomic(reason, file.path(dir, "INVALID"))
  cat("INVALID TEST:", reason, "\n"); quit(status = 3)
}

v <- verify_bundle(bundle); if (!v$ok) invalid(v$message)
d <- tryCatch(read_dataset(file.path(root, "data", id)), error = function(e) e)
if (inherits(d, "error")) { if (startsWith(conditionMessage(d), "DATA_HASH")) invalid(conditionMessage(d)) else stop(d) }
if (d$meta$id != id || d$meta$i != row$i) invalid("meta.json belongs to another data set")

source(file.path(bundle_paths(bundle)$core, "v3.R"))
first_tier <- 0
if (arm == "T") { formals(v3_calibrate)$tier <- 1; first_tier <- 1 }          # section 4, arm T: only the default, in memory
seen <- get("v3_calibrate", envir = environment(v3_fit))                       # what v3_fit will call
if (!identical(as.numeric(formals(seen)$tier), first_tier)) invalid("v3_fit does not see the intended tier")

# v3_fit returns a status for the failures it knows. An R error is recorded the same way: no answer was delivered.
invisible(file.create(file.path(dir, "SAMPLER_STARTED")))
fit <- tryCatch(v3_fit(d$X, d$y, seed, allocation = ALLOCATION), error = function(e) list(status = "r_error", message = conditionMessage(e)))
if (fit$status == "r_error") fit$branch_run <- if (v3_budgets(row$n, row$p)$exact_branch) "exact" else "smc"
if (!identical(fit$branch_run, "smc")) invalid(paste("branch_run is", fit$branch_run %||% "missing", "- status", fit$status))
done <- identical(fit$status, "completed")
if (!is.null(fit$calibration) && fit$calibration$tiers[[1]]$tier != first_tier) invalid("calibration started at the wrong tier")
if (done && arm == "T" && !identical(as.integer(fit$frozen$tier), 1L)) invalid("arm T: frozen tier is not 1")

con <- file.path(dir, "fit.rds"); saveRDS(fit, paste0(con, ".tmp"), compress = TRUE)
if (!file.rename(paste0(con, ".tmp"), con)) stop("could not write ", con)

model_text <- function(m) vapply(m, function(x) paste(sort(x), collapse = ";"), "")
flags <- fit$flags; one <- function(x) if (is.null(x)) NA else x
tm <- fit$timings; tm <- tm[vapply(tm, function(x) is.numeric(x) && length(x) == 1, NA)]
pt <- proc.time()
x <- list(arm = arm, id = id, i = row$i, s = s, seed = seed, code = v, sha256_X = d$meta$sha256_X, sha256_y = d$meta$sha256_y,
  status = fit$status, message = one(fit$message), branch_run = fit$branch_run, estimates_available = isTRUE(fit$estimates_available),
  tier = one(fit$frozen$tier), first_tier = first_tier, escalated = one(flags$escalated),
  flags = list(checks_passed_final = one(flags$checks_passed_final), checks_passed_calibration = one(flags$checks_passed_calibration),
    local_limit = one(fit$local_limit), E1 = one(flags$E1), E2 = one(flags$E2), E3 = one(flags$E3), low_empirical_ESS = one(flags$low_empirical_ESS),
    near_tie_truncated = one(flags$near_tie_truncated), forced_pilot_steps = one(flags$forced_pilot_steps), grid_unconverged = one(flags$grid_unconverged),
    grid_fallback = if (is.null(flags$grid_fallback)) "none" else flags$grid_fallback),
  hpm = I(as.integer(fit$hpm)), hpm_F = one(fit$hpm_F))
if (done) x <- c(x, list(log_m0 = fit$log_m0, mpm = I(as.integer(fit$mpm)), pip_columns = I(as.integer(names(fit$pip_primary))),
  pip_primary = I(unname(fit$pip_primary)), log_Z = fit$log_Z, log_Z_lower95 = fit$log_Z_lower95,
  top_store_models = I(model_text(fit$top_store$models)), top_store_scores = I(as.numeric(fit$top_store$value))))
x <- c(x, list(timings = tm, fit_rds_bytes = file.size(con), peak_memory_mb = v3_peak_memory_kb() / 1024,
  elapsed_s = pt[["elapsed"]], cpu_s = sum(pt[c(1, 2, 4, 5)], na.rm = TRUE), r_version = R.version.string))      # of the whole process
write_json(x, file.path(dir, "extract.json"))
finish_attempt(dir, c("fit.rds", "extract.json"))
cat(sprintf("fit %s %s s%d: status %s, tier %s, %.1f s\n", arm, id, s, fit$status, x$tier, x$elapsed_s))
