# driver.R -- one S2 fit through the campaign's run_one() (mirrored exactly), with a chosen adapter and engine dir.
# Usage: Rscript driver.R <frozen|cand> <setting> <rep> <outdir>
#   frozen: campaign adapter Experiments/S1S2/smc/fit_smcbvs.R, SMCBVS_CORE_DIR = frozen ext/smcbvs_core@7100bb3b
#   cand  : B's evidence_fix/fit_smcbvs.R, SMCBVS_CORE_DIR = check_e2e/work/core_copy (copy of evidence_fix/core)
# run_one() is taken verbatim from harness/run_one.R (the function definition is parsed out of the file and evaluated;
# the script's own CLI blocks are not run). Data via gen_data, method seed via method_seed_of(data_seed, "smcbvs").
a <- commandArgs(TRUE); variant <- a[1]; setting <- a[2]; rep <- as.integer(a[3]); out <- a[4]
H <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
ROOT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
EF <- file.path(ROOT, "reports/S1S2/perf/designer_B/evidence_fix")
BASE <- H
source(file.path(H, "harness", "generate.R")); source(file.path(H, "harness", "methods.R"))
source(file.path(H, "harness", "diagnostics.R"))
suppressPackageStartupMessages(library(jsonlite))
if (!exists("%||%")) `%||%` <- function(a, b) if (is.null(a)) b else a
ex <- parse(file.path(H, "harness", "run_one.R"))
for (e in ex) if (is.call(e) && identical(e[[1]], as.name("<-")) && identical(e[[2]], as.name("run_one"))) eval(e, globalenv())
stopifnot(is.function(run_one))
if (variant == "frozen") {
  Sys.setenv(SMCBVS_CORE_DIR = file.path(ROOT, "ext/smcbvs_core@7100bb3b")); adapter <- file.path(H, "smc/fit_smcbvs.R")
} else if (variant == "cand") {
  Sys.setenv(SMCBVS_CORE_DIR = file.path(EF, "check_e2e/work/core_copy")); adapter <- file.path(EF, "fit_smcbvs.R")
} else stop("variant")
env <- new.env(parent = globalenv()); sys.source(adapter, envir = env, chdir = TRUE)
cat("variant", variant, "adapter", adapter, "core", Sys.getenv("SMCBVS_CORE_DIR"), "\n")
Sys.setenv(SMCBVS_PROGRESS = "0")
t0 <- proc.time()[["elapsed"]]
r <- run_one("smcbvs", setting, rep, out = file.path(out, variant), ctrl = list(), .fitfun = get("fit_smcbvs", envir = env))
cat(sprintf("%s %s rep %d: %s runtime=%.1fs total=%.1fs\n", variant, setting, rep, r$status, r$runtime_sec %||% NA, proc.time()[["elapsed"]] - t0))
