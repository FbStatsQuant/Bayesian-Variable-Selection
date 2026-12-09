# t5_neutral_worker.R -- one fit of the output-neutrality test (t5_neutral_run.sh drives four of these per case,
# each in its own R process): Rscript t5_neutral_worker.R <core_dir> <mode: ref|ref2|off|on> <case> <out_dir>
#   ref, ref2 : the unmodified core (method-v3.1.1-listpip, core tree 61b0a582), run twice to expose clock fields
#   off       : the instrumented core with visit logging off (never configured)
#   on        : the instrumented core with visit logging on (target = the true support, plus the empty model)
args <- commandArgs(TRUE); stopifnot(length(args) == 4)
core <- args[1]; mode <- args[2]; case <- args[3]; out <- args[4]
code_dir <- normalizePath(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
Sys.setenv(T5_CODE_DIR = code_dir)
source(file.path(code_dir, "t5_design.R"))

# Test cases: dev seeds only (rep > 50), shapes of all three arms, plus the exact branch and a preflight stop.
case_data <- function(case) {
  cells <- t5_cells()
  mk <- function(cell_id, rep) {
    cl <- cells[cells$cell_id == cell_id, ]; cl$rep <- rep
    cl$data_seed <- 500000000 + 1000000 * cl$suite + 1000 * cl$cell + rep; cl$method_seed <- cl$data_seed + 10000000
    d <- t5_data(cl); d$seed <- cl$method_seed; d$alloc <- t5_allocation(cl); d
  }
  switch(case,
    main_n200_p1e3 = mk("main_n0200_p01000_snr2", 61),
    snr1_n500_p1e3 = mk("snr1_n0500_p01000_snr1", 61),
    equi_n200      = mk("equi_n0200_p00200", 61),
    equi_n500      = mk("equi_n0500_p00500", 61),
    main_n200_p1e4 = mk("main_n0200_p10000_snr2", 61),
    main_n1000_p1e4 = mk("main_n1000_p10000_snr2", 61),
    main_n200_p1e4_r42 = mk("main_n0200_p10000_snr2", 42),  # hedge case (protocol deviation: grid seed = task 192)
    exact_tiny = { d <- gen_equi(30, 8, 777001); d$seed <- 777002; d$alloc <- list(mem_gb = 8, hours = 1e6); d },
    preflight_stop = { d <- mk("main_n0200_p01000_snr2", 62); d$alloc <- list(mem_gb = 0.01, hours = 1e6); d },
    stop("unknown case ", case))
}

d <- case_data(case)
suppressMessages(source(file.path(core, "v3.R")))
if (mode == "on") invisible(.v3cpp$cpp_visit_config(list(truth = as.integer(d$support), empty = integer(0))))
t0 <- proc.time()[["elapsed"]]
fit <- v3_fit(d$X, d$y, d$seed, allocation = d$alloc)
secs <- proc.time()[["elapsed"]] - t0
vl <- if (mode %in% c("on", "off") && exists("cpp_visit_take", envir = .v3cpp)) .v3cpp$cpp_visit_take() else NULL
dir.create(out, recursive = TRUE, showWarnings = FALSE)
saveRDS(list(fit = fit, visit = vl, mode = mode, case = case, seconds = secs, core = core, cpp_key = V3_CPP_KEY,
             host = Sys.info()[["nodename"]], r = R.version.string), file.path(out, sprintf("%s__%s.rds", case, mode)))
cat(sprintf("%s %s: status %s, %.1f s, visit log %s\n", case, mode, fit$status, secs, if (is.null(vl)) "none" else "present"))
