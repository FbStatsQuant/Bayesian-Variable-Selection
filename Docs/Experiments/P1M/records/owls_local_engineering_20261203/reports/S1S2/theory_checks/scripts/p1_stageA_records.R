#!/usr/bin/env Rscript
# p1_stageA_records.R -- read the 13,600 SMC-BVS run records (read-only) into one compact list: cache/records.rds
# Rscript p1_stageA_records.R [--cores 16]
Sys.setenv(OPENBLAS_NUM_THREADS = "1", OMP_NUM_THREADS = "1")
suppressMessages(library(parallel))
args <- commandArgs(TRUE); cores <- if (length(i <- which(args == "--cores"))) as.integer(args[i + 1]) else 16L
TC <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/theory_checks"
RUNS <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs"
st <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv", colClasses = c(setting_id = "character", beta_type = "character"))
parse_model <- function(s) if (is.na(s) || !nzchar(s) || s == "(empty model)") integer(0) else as.integer(strsplit(s, ",")[[1]])
one <- function(f) {
  x <- readRDS(f); dp <- x$diag_post; tm <- x$extra$top_models
  tms <- if (is.data.frame(tm) && nrow(tm)) lapply(tm$model, parse_model) else list()
  list(setting_id = x$setting_id, rep = x$rep, status = x$status, success = isTRUE(x$success), failure_type = x$failure_type %||% NA_character_,
       n = x$n, p = x$p, s0 = x$s0, sigma2 = x$sigma2, support = sort(x$support), data_seed = x$data_seed,
       mpm = sort(as.integer(x$selected)), hpm = sort(as.integer(x$summary$hpm)),
       best_rival = dp$best_rival %||% NA_character_, pi_S0 = dp$pi_S0 %||% NA_real_,
       logpost_S0 = dp$logpost_S0 %||% NA_real_, logpost_selected = dp$logpost_selected %||% NA_real_, logpost_hpm = dp$logpost_hpm %||% NA_real_,
       lambda_min_S0_stored = x$diag_data$lambda_min_S0, beta_min_stored = x$diag_data$beta_min,
       top_union = sort(unique(unlist(tms))), n_top = length(tms))
}
`%||%` <- function(a, b) if (is.null(a)) b else a
t0 <- Sys.time()
recs <- mclapply(st$setting_id, function(sid) {
  fs <- sort(list.files(file.path(RUNS, sid), "^rep_[0-9]+\\.rds$", full.names = TRUE))
  lapply(fs, one)
}, mc.cores = cores)
recs <- unlist(recs, recursive = FALSE)
cat(sprintf("%d records from %d settings in %.0f s; status: %s\n", length(recs), nrow(st), as.numeric(difftime(Sys.time(), t0, units = "secs")),
            paste(names(table(vapply(recs, `[[`, "", "status"))), table(vapply(recs, `[[`, "", "status")), collapse = "; ")))
saveRDS(recs, file.path(TC, "cache/records.rds"))
