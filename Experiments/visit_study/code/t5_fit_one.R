# t5_fit_one.R -- one Theorem 5 evidence fit with visit logging on the instrumented v3.1.1 core.
#
# Grid task:  Rscript t5_fit_one.R --task K --out DIR --core CORE_DIR [--visit on|off]   (allocation: t5_allocation)
# Dry run:    Rscript t5_fit_one.R --cell CELL_ID --rep R --out DIR --core CORE_DIR ...   (R > 50 only: never a grid seed)
#
# Writes DIR/<cell_id>/rep_RRR/attempt_A/ (A = 1, 2, ... ; never overwritten, every attempt kept):
#   fit.rds    the complete v3_fit object (scratch only, never committed)
#   visit.rds  the T5 visit log (cpp_visit_take()), per particle (scratch only)
#   row.tsv    one metric row (t5_metrics.R) + provenance; small, committed after collection
#   checks.txt visit-log internal consistency violations (empty file = clean)
#   DONE       written last, with sha256 of the files above
# Engine settings: v3_fit defaults (method v3.1.1, ls0 on). allocation = list(mem_gb, hours) is the caller's
# operational guard input (not a statistical setting): t5_allocation() in t5_design.R; --hours/--mem_gb override it
# for tests only.

args <- commandArgs(TRUE)
opt <- function(name, default = NULL) { i <- match(paste0("--", name), args); if (is.na(i)) default else args[i + 1] }
code_dir <- normalizePath(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
Sys.setenv(T5_CODE_DIR = code_dir)
source(file.path(code_dir, "t5_design.R")); source(file.path(code_dir, "t5_metrics.R"))

core <- opt("core", Sys.getenv("V3_CORE_DIR")); out <- opt("out"); stopifnot(nzchar(core), !is.null(out))
visit <- opt("visit", "on"); stopifnot(visit %in% c("on", "off"))
tasks <- t5_tasks()
if (!is.null(opt("task"))) {
  task <- tasks[tasks$task == as.integer(opt("task")), ]; stopifnot(nrow(task) == 1); task$dry_run <- FALSE
} else {
  cells <- t5_cells(); cl <- cells[cells$cell_id == opt("cell"), ]; stopifnot(nrow(cl) == 1)
  r <- as.integer(opt("rep")); if (r <= SEEDS_PER_CELL) stop("dry runs use rep > ", SEEDS_PER_CELL, " (grid seeds are 1..", SEEDS_PER_CELL, ")")
  task <- cl; task$rep <- r
  task$data_seed <- 500000000 + 1000000 * task$suite + 1000 * task$cell + r; task$method_seed <- task$data_seed + 10000000
  task$task <- NA_integer_; task$dry_run <- TRUE
}
al <- t5_allocation(task); hours <- as.numeric(opt("hours", al$hours)); mem_gb <- as.numeric(opt("mem_gb", al$mem_gb))

base <- file.path(out, task$cell_id, sprintf("rep_%03d", task$rep))
dir.create(base, recursive = TRUE, showWarnings = FALSE)
a <- 1L; while (!dir.create(file.path(base, sprintf("attempt_%d", a)), showWarnings = FALSE)) a <- a + 1L   # atomic
adir <- file.path(base, sprintf("attempt_%d", a))
writeLines(c(format(Sys.time(), tz = "UTC", usetz = TRUE), Sys.getenv("SLURM_JOB_ID"), Sys.info()[["nodename"]]), file.path(adir, "STARTED"))

t_wall <- proc.time()[["elapsed"]]
suppressMessages(source(file.path(core, "v3.R")))
d <- t5_data(task)
task$support_key <- t5_key(d$support)
invisible(if (visit == "on") .v3cpp$cpp_visit_config(list(truth = as.integer(d$support))) else .v3cpp$cpp_visit_config(NULL))
fit <- v3_fit(d$X, d$y, task$method_seed, allocation = list(mem_gb = mem_gb, hours = hours))
vl <- .v3cpp$cpp_visit_take()
invisible(.v3cpp$cpp_visit_config(NULL))
seconds_wall_fit <- proc.time()[["elapsed"]] - t_wall

# Rescore the target and the HPM on the fit's own preprocessing (one context; scores only, no randomness).
# MERGED.md §5.3: F(S0) = the engine's exact score of S0 on the fit's data; pi_ub = exp{F(S0) - log(exp(log_Z_list) +
# 1{S0 not in store} exp(F(S0)))} (deterministic upper bound on Pi(S0 | D)); g = hpm_F - F(S0).
extra <- list(F_z = NA_real_, F_hpm_rescored = NA_real_, hpm_F_bitmatch = NA, z_in_store = NA, pi_ub = NA_real_,
              g = NA_real_, logZr_minus_Fz = NA_character_, z_retained = NA_character_, B = fit$B %||% NA_integer_,
              K = fit$budgets$K %||% NA_integer_, R = length(fit$log_Z_r %||% NULL))
kept <- fit$preprocessing$kept
if (!is.null(kept)) extra$z_retained <- paste(match(d$support, kept), collapse = ",")   # retained labels (NA = dropped)
if (identical(fit$branch_run, "smc") && length(fit$hpm)) {
  pre <- v3_preprocess(d$X, d$y, dup_components = FALSE)
  ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
  if (all(d$support %in% pre$kept) && length(d$support) <= ctx$K) extra$F_z <- v3_score(ctx, d$support)$F
  extra$F_hpm_rescored <- v3_score(ctx, fit$hpm)$F
  extra$hpm_F_bitmatch <- identical(extra$F_hpm_rescored, fit$hpm_F)
  rm(ctx, pre); invisible(gc())
  if (is.finite(extra$F_z)) {
    extra$g <- fit$hpm_F - extra$F_z
    if (is.numeric(fit$log_Z_r)) extra$logZr_minus_Fz <- paste(format(fit$log_Z_r - extra$F_z, digits = 10), collapse = ";")
    if (is.numeric(fit$log_Z_list) && is.finite(fit$log_Z_list)) {
      zk <- t5_key(d$support)
      extra$z_in_store <- any(vapply(fit$top_store$models, t5_key, "") == zk)
      lz <- fit$log_Z_list; fz <- extra$F_z
      den <- if (extra$z_in_store) lz else max(lz, fz) + log1p(exp(-abs(lz - fz)))
      extra$pi_ub <- exp(fz - den)
    }
  }
}
checks <- if (!is.null(vl)) t5_visit_checks(vl) else character(0)

prov <- list(dry_run = task$dry_run, attempt = a, visit = visit, alloc_hours = hours, alloc_mem_gb = mem_gb,
             core_cpp_key = V3_CPP_KEY, rho_equi = if (task$design == "equi") RHO_EQUI else NA_real_,
             beta1_equi = if (task$design == "equi") equi_beta() else NA_real_,
             host = Sys.info()[["nodename"]], slurm_job = Sys.getenv("SLURM_JOB_ID"),
             slurm_array = paste0(Sys.getenv("SLURM_ARRAY_JOB_ID"), "_", Sys.getenv("SLURM_ARRAY_TASK_ID")),
             r_version = R.version.string, n_checks_failed = length(checks),
             data_md5 = digest::digest(list(d$X, d$y), algo = "md5"),
             utc_end = format(Sys.time(), tz = "UTC", "%Y-%m-%dT%H:%M:%SZ"))
row <- t5_fit_row(task, fit, vl, seconds_wall_fit, c(extra, prov))
row <- lapply(row, function(v) if (is.null(v) || length(v) == 0) NA else if (length(v) > 1) paste(v, collapse = ";") else v)

saveRDS(fit, file.path(adir, "fit.rds"))
saveRDS(list(visit = vl, target_orig = as.integer(d$support), kept = kept, task = task), file.path(adir, "visit.rds"))
utils::write.table(as.data.frame(row, stringsAsFactors = FALSE), file.path(adir, "row.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
writeLines(checks, file.path(adir, "checks.txt"))
fs <- c("fit.rds", "visit.rds", "row.tsv", "checks.txt")
writeLines(sprintf("%s  %s", vapply(file.path(adir, fs), function(f) digest::digest(file = f, algo = "sha256"), ""), fs), file.path(adir, "DONE"))
cat(sprintf("T5 %s rep %d attempt %d: status %s, b = %s, checks %d, %.0f s\n", task$cell_id, task$rep, a, fit$status,
            format(row$b), length(checks), seconds_wall_fit))
