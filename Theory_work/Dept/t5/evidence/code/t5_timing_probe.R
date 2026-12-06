# t5_timing_probe.R --cell CELL_ID --rep R --hours H --core CORE --out DIR -- cost probe (NOT a grid fit; rep > 50).
# Runs v3_fit with allocation hours = H so the engine's runtime guard stops it, and saves how far it got: every
# calibration/final stage row (phase, tier, stage, phi, distinct counts) and every guard checkpoint (elapsed seconds),
# plus the start-law model sizes. options(v3.ls0_cap = "ell_n") is set ONLY so that the LS0 worst-case admission charge
# does not refuse a short allocation; it changes nothing before the final local search, which a probe never reaches.
args <- commandArgs(TRUE); opt <- function(k, d = NULL) { i <- match(paste0("--", k), args); if (is.na(i)) d else args[i + 1] }
code_dir <- normalizePath(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
Sys.setenv(T5_CODE_DIR = code_dir); source(file.path(code_dir, "t5_design.R"))
cells <- t5_cells(); cl <- cells[cells$cell_id == opt("cell"), ]; stopifnot(nrow(cl) == 1)
r <- as.integer(opt("rep")); stopifnot(r > SEEDS_PER_CELL)
cl$rep <- r; cl$data_seed <- 500000000 + 1000000 * cl$suite + 1000 * cl$cell + r; cl$method_seed <- cl$data_seed + 10000000
suppressMessages(source(file.path(opt("core"), "v3.R")))
options(v3.ls0_cap = "ell_n")
d <- t5_data(cl)
t0 <- proc.time()[["elapsed"]]
fit <- v3_fit(d$X, d$y, cl$method_seed, allocation = list(mem_gb = 16, hours = as.numeric(opt("hours"))))
wall <- proc.time()[["elapsed"]] - t0
out <- file.path(opt("out"), sprintf("%s_rep%03d", cl$cell_id, r)); dir.create(out, recursive = TRUE, showWarnings = FALSE)
st <- fit$stage_table; if (is.null(st) || !nrow(st)) st <- fit$calibration$stage_table
if (!is.null(st) && nrow(st)) utils::write.table(st[, intersect(c("phase", "tier", "iter", "island", "partial", "stage", "phi", "ess", "distinct_resampled", "distinct_moved"), names(st))],
                                                 file.path(out, "stages.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
gc_ <- fit$runtime_guard$checkpoints
if (length(gc_)) utils::write.table(do.call(rbind, lapply(gc_, function(x) data.frame(checkpoint = x$checkpoint, phase = x$phase %||% NA, tier = x$tier %||% NA,
  stage = x$stage %||% NA, elapsed = x$elapsed_seconds %||% NA, operation = x$operation_seconds %||% NA))), file.path(out, "guard.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
writeLines(c(sprintf("cell %s rep %d status %s wall %.0f s host %s", cl$cell_id, r, fit$status, wall, Sys.info()[["nodename"]]),
             capture.output(str(fit$budgets[c("n", "p", "K", "B", "L", "N0", "H0", "T0")]))), file.path(out, "summary.txt"))
cat(readLines(file.path(out, "summary.txt"))[1], "\n")
