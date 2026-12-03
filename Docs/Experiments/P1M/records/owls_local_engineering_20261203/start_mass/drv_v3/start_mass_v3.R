# start_mass_v3.R -- START-MASS (2026-12-01): log pi0(S0), start mode, blocks of S0, for S1/S2 datasets, on the frozen
# v3.1.1 core (7100bb3b; verified copy in ../src_7100bb3b, diff -r against ext/smcbvs_core@7100bb3b = identical).
# Data: regenerated with the harness generator (Experiments/S1S2/harness/generate.R) and the recorded data_seed; the md5
# (digest(list(X, y), "md5"), as run_one.R) is compared with the NOTS fit record's data_md5 (R 4.5.2) and with any Owls
# R 4.6.0 record of the same (setting, rep) under runs/S1S2/_superseded (md5 depends on the R version: md5_index.R).
# Data identity is also checked through the data: F(S0) and F(HPM) re-scored by the engine (v3_score) on the regenerated
# data must equal the record's logpost_S0 / hpm_F (computed on NOTS from the original data).
# usage: Rscript start_mass_v3.R <setting_id> <rep> <out.json>
args <- commandArgs(TRUE); sid <- args[1]; rep <- as.integer(args[2]); out <- args[3]
SM <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/start_mass"
CORE <- file.path(SM, "src_7100bb3b/Scripts/SMC_BVS/core")
HARN <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
RUNS <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs"
`%||%` <- function(a, b) if (is.null(a)) b else a
# compile the driver module (frozen v3_core.cpp included verbatim) with the frozen flags
Sys.setenv(PKG_CPPFLAGS = paste0("-I", file.path(CORE, "cpp")), R_MAKEVARS_USER = file.path(CORE, "cpp", "Makevars.v3"))
.v3cpp <- new.env(parent = globalenv())
Rcpp::sourceCpp(file.path(SM, "drv_v3", "start_mass_v3.cpp"), env = .v3cpp, cacheDir = file.path(SM, "drv_v3", ".cache"))
for (f in c("v3_preprocess.R", "v3_setup.R")) source(file.path(CORE, f))
source(file.path(HARN, "harness", "generate.R"))
st <- read_settings(file.path(HARN, "specs", "settings.tsv")); row <- st[st$setting_id == sid, ]
stopifnot(nrow(row) == 1)
rec <- readRDS(sprintf("%s/%s/rep_%03d.rds", RUNS, sid, rep))
d <- gen_data(row, rep)
md5 <- digest::digest(list(d$X, d$y), algo = "md5")
res <- list(setting_id = sid, rep = rep, data_seed = d$data_seed, data_md5 = md5, record_data_md5 = rec$data_md5,
            md5_match = identical(md5, rec$data_md5), record = sprintf("%s/%s/rep_%03d.rds", RUNS, sid, rep))
owls <- Sys.glob(sprintf("/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_superseded/*/*/%s/rep_%03d.json", sid, rep))
om <- unique(unlist(lapply(owls, function(f) { j <- jsonlite::fromJSON(f); if (grepl("4.6.0", j$R_version %||% "")) j$data_md5 else NULL })))
res$owls_r460_record_md5 <- if (length(om)) om else NA
res$owls_r460_md5_match <- if (length(om)) all(om == md5) else NA
t0 <- proc.time()[["elapsed"]]
pre <- v3_preprocess(d$X, d$y, dup_components = FALSE)
b <- v3_budgets(pre$n, pre$p)
stopifnot(!b$exact_branch)                       # S1/S2 fits ran the SMC branch (fit uses setup's start law)
ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
setup <- v3_setup(ctx)
S0 <- d$support
sc0 <- v3_score(ctx, S0); sch <- v3_score(ctx, rec$extra$hpm)
res$data_check <- list(F_S0_regen = sc0$F, F_S0_record = rec$diag_post$logpost_S0, F_S0_absdiff = abs(sc0$F - rec$diag_post$logpost_S0),
                       F_hpm_regen = sch$F, F_hpm_record = rec$extra$hpm_F, F_hpm_absdiff = abs(sch$F - rec$extra$hpm_F))
ch <- .v3cpp$sm_chain(setup$start, S0)
disc <- v3_discrepancy(ctx, setup$start, S0)
md <- .v3cpp$sm_start_mode(setup$start, TRUE)
S0blocks <- unique(ch$blocks)
res <- c(res, list(n = pre$n, p = pre$p, dropped = pre$dropped, K = b$K, B = b$B, J = length(setup$blocks),
  log_Zbar0 = setup$start$log_Zbar0, S0 = S0,
  log_pi0_S0 = list(v3_start_logmass = v3_start_logmass(setup$start, S0), discrepancy_log_pi0 = attr(disc, "log_pi0"),
                    routeA_chain_fn = ch$log_pi0_routeA, routeB1_sampler_chain_log = ch$log_pi0_routeB1,
                    routeB2_sampler_cum_rows = ch$log_pi0_routeB2, B2_underflows = ch$B2_underflows),
  log_prior_k = ch$log_prior_k, comp_S0 = ch$comp, size_logmass_k = ch$size_logmass_k, log_BF_S0 = attr(disc, "log_BF"),
  S0_blocks_count = length(S0blocks),
  S0_blocks = lapply(seq_along(ch$blocks), function(i) list(block = ch$blocks[i], size = ch$block_size[i], k_b = ch$k_b[i],
                     log_r = ch$log_r[i], members = ch$members[[i]], truth = intersect(ch$members[[i]], S0))),
  mode = list(S = md$S, size = length(md$S), lg0 = md$lg0, log_pi0_lg0_minus_logZbar0 = md$log_pi0_lg0,
              log_pi0_direct = md$log_pi0_direct, log_pi0_v3_start_logmass = v3_start_logmass(setup$start, md$S),
              ties = md$ties, truncated = md$truncated, tie_dp_used = md$tie_dp_used,
              misses_truth = setdiff(S0, md$S), adds_false = setdiff(md$S, S0),
              blocks_count = length(unique(.v3cpp$sm_chain(setup$start, md$S)$blocks))),
  log_pi0_S0_minus_mode = ch$log_pi0_routeA - md$log_pi0_direct,
  setup_seconds = proc.time()[["elapsed"]] - t0))
# fit-side posterior quantities from the stored record (v3.1.1 fit; nothing re-run)
ex <- rec$extra; dp <- rec$diag_post
res$fit <- list(status = rec$status, success = rec$success, failure_type = rec$failure_type, mpm = ex$mpm_list,
  log_Z = ex$log_Z, log_Z_list = ex$log_Z_list, logpost_S0 = dp$logpost_S0, pi_S0_list = dp$pi_S0,
  log_pi_S0_evidence = dp$logpost_S0 - ex$log_Z, log_pi_S0_list_bound = dp$logpost_S0 - ex$log_Z_list,
  logZ_below_logZ_list = ex$log_Z < ex$log_Z_list, log_Zbar0_fit = rec$extra$log_Zbar0 %||% NA,
  min_true_pip = dp$min_true_pip, max_null_pip = dp$max_null_pip, checks_passed_final = rec$summary$checks_passed_final)
jsonlite::write_json(res, out, auto_unbox = TRUE, digits = NA, pretty = TRUE)
cat(sprintf("%s rep %d: log pi0(S0) = %.6f (B1 %.6f, B2 %.6f); mode |S|=%d log pi0 %.6f; S0 in %d blocks; %.1fs\n",
  sid, rep, ch$log_pi0_routeA, ch$log_pi0_routeB1, ch$log_pi0_routeB2, length(md$S), md$log_pi0_direct, length(S0blocks),
  res$setup_seconds))
