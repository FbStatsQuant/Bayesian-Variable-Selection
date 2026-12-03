# e0_run.R -- E0 driver. Rscript e0_run.R --reps 101-105 [--settings S1_01,S2_001|all] [--cores 4] [--tag name]
# Per dataset: gen_data(row, rep) (study generator), enumerate all 2^s0 subsets of S0, score with the v3.1.1 F, summarise under
# BB(1,p) and BB(1,p/4). Per-dataset results cached in cache/<setting>_<rep>.rds (resumable); merged into results.tsv by e0_merge.R.
H <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
OUT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/E0_subset_enum"
a <- commandArgs(TRUE); opt <- list(reps = "101-105", settings = "all", cores = "1", tag = "main")
for (i in seq(1, length(a), by = 2)) opt[[sub("^--", "", a[i])]] <- a[i + 1]
source(file.path(H, "harness/generate.R")); source(file.path(OUT, "e0_lib.R"))
library(parallel)
reps <- { r <- strsplit(opt$reps, "-")[[1]]; if (length(r) == 2) as.integer(r[1]):as.integer(r[2]) else as.integer(strsplit(opt$reps, ",")[[1]]) }
tab <- read_settings(file.path(H, "specs/settings.tsv"))
ids <- if (opt$settings == "all") tab$setting_id else strsplit(opt$settings, ",")[[1]]
jobs <- expand.grid(rep = reps, setting_id = ids, stringsAsFactors = FALSE)[, c("setting_id", "rep")]
dir.create(file.path(OUT, "cache"), showWarnings = FALSE)
cores <- as.integer(opt$cores); stopifnot(cores >= 1, cores <= 4)

group_of <- function(row) if (row$suite == 1) (if (row$snr >= 2) "S1_strong" else "S1_weak") else
  (if (as.character(row$beta_type) == "1") "S2_bt1_spaced" else "S2_bt2_contig")

do_job <- function(j) {
  f <- file.path(OUT, "cache", sprintf("%s_%03d.rds", jobs$setting_id[j], jobs$rep[j]))
  if (file.exists(f)) return(f)
  Sys.setenv(OMP_NUM_THREADS = 1, OPENBLAS_NUM_THREADS = 1)
  t0 <- proc.time()
  row <- tab[tab$setting_id == jobs$setting_id[j], ]
  d <- gen_data(row, jobs$rep[j]); t1 <- proc.time()
  en <- enumerate_dataset(d$X, d$y, d$support); t2 <- proc.time()
  n <- nrow(d$X); p <- ncol(d$X)
  pri <- list(BB1p = log_prior_k(n, p)$logprior, BB1p4 = log_prior_k(n, p, b = p / 4)$logprior)
  rows <- lapply(names(pri), function(nm) {
    r <- summarise_prior(en, d$support, pri[[nm]], nm)
    data.frame(setting_id = row$setting_id, suite = row$suite, cell = row$cell, rep = jobs$rep[j], group = group_of(row),
               n = n, p = p, s0 = length(d$support), K = min(p, n %/% 2), rho = row$rho, snr = row$snr, nu_pop = row$nu_pop,
               beta_type = as.character(row$beta_type), data_seed = d$data_seed, r, nqre = en$nqre,
               sec_gen = (t1 - t0)[["elapsed"]], cpu_gen = sum((t1 - t0)[c("user.self", "sys.self")]),
               cpu_enum = sum((t2 - t1)[c("user.self", "sys.self")]), stringsAsFactors = FALSE)
  })
  saveRDS(list(rows = do.call(rbind, rows), logm = en$logm, sizes = en$sizes, cpu_total = sum((proc.time() - t0)[c("user.self", "sys.self")])), f)
  f
}
cat(format(Sys.time()), "start:", nrow(jobs), "datasets, cores", cores, "\n")
T0 <- proc.time()
res <- mclapply(seq_len(nrow(jobs)), do_job, mc.cores = cores, mc.preschedule = FALSE)
bad <- vapply(res, function(x) inherits(x, "try-error") || !is.character(x), TRUE)
cat(format(Sys.time()), "done; failed:", sum(bad), " elapsed(s):", (proc.time() - T0)[["elapsed"]], "\n")
if (any(bad)) { print(jobs[bad, ]); quit(status = 1) }
