# thm5_e1_v3.R -- THM5-DIAG E1 static scan for one S1/S2 dataset on the frozen v3.1.1 core (lead THM5-DIAG, 2026-12-01).
# Data: regenerated exactly as START_MASS (harness gen_data + recorded data_seed; identity checked by re-scoring F(S0) and
# F(HPM) against the NOTS record). Setup via the frozen R functions (v3_preprocess / v3_context / v3_setup).
# usage: Rscript thm5_e1_v3.R <setting_id> <rep> <outdir> [threads=4] [export_dir]
args <- commandArgs(TRUE); sid <- args[1]; rep <- as.integer(args[2]); out <- args[3]
threads <- if (length(args) >= 4) as.integer(args[4]) else 4L
exp_dir <- if (length(args) >= 5) args[5] else NA
SM <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/start_mass"
TD <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/thm5_diag"
CORE <- file.path(SM, "src_7100bb3b/Scripts/SMC_BVS/core")
HARN <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
RUNS <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs"
dir.create(out, recursive = TRUE, showWarnings = FALSE)
Sys.setenv(PKG_CPPFLAGS = paste0("-I", file.path(CORE, "cpp"), " -I", file.path(TD, "drv"), " -fopenmp"),
           PKG_LIBS = "-fopenmp", R_MAKEVARS_USER = file.path(CORE, "cpp", "Makevars.v3"))
.v3cpp <- new.env(parent = globalenv())
Rcpp::sourceCpp(file.path(TD, "drv", "thm5_e1_v3.cpp"), env = .v3cpp, cacheDir = file.path(TD, "drv", ".cache"))
for (f in c("v3_preprocess.R", "v3_setup.R")) source(file.path(CORE, f))
source(file.path(HARN, "harness", "generate.R"))
st <- read_settings(file.path(HARN, "specs", "settings.tsv")); row <- st[st$setting_id == sid, ]
stopifnot(nrow(row) == 1)
rec <- readRDS(sprintf("%s/%s/rep_%03d.rds", RUNS, sid, rep))
d <- gen_data(row, rep)
t0 <- proc.time()[["elapsed"]]
pre <- v3_preprocess(d$X, d$y, dup_components = FALSE)
b <- v3_budgets(pre$n, pre$p)
ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
setup <- v3_setup(ctx)
S0 <- d$support
sc0 <- v3_score(ctx, S0); sch <- v3_score(ctx, rec$extra$hpm)
r0 <- .v3cpp$thm5_mode_size(setup$ptr)   # LS0 move cap = ell + |start mode| (C-GROW MR1 default, v3_core.cpp:403-475)
ls0_cap <- as.integer(b$ell + r0)
if (!is.na(exp_dir)) { dir.create(exp_dir, recursive = TRUE, showWarnings = FALSE)
  saveRDS(list(X = pre$X, y = pre$y, kept = pre$kept, S0 = S0), file.path(exp_dir, sprintf("%s_rep%03d_std.rds", sid, rep))) }
res <- .v3cpp$thm5_scan_v3(setup$ptr, as.integer(S0), ls0_cap, out, TRUE, threads)
info <- list(setting_id = sid, rep = rep, data_seed = d$data_seed, n = pre$n, p = pre$p, K = b$K, B = b$B, ell = b$ell, ls0_cap = ls0_cap,
             engine = "v3.1.1 ext/smcbvs_core@7100bb3b (tag method-v3.1.1-listpip), START_MASS export src_7100bb3b",
             data_check = list(F_S0_regen = sc0$F, F_S0_record = rec$diag_post$logpost_S0, F_S0_absdiff = abs(sc0$F - rec$diag_post$logpost_S0),
                               F_hpm_regen = sch$F, F_hpm_record = rec$extra$hpm_F, F_hpm_absdiff = abs(sch$F - rec$extra$hpm_F)),
             S0 = S0, record = sprintf("%s/%s/rep_%03d.rds", RUNS, sid, rep), record_flags = rec$extra$flags[c("ls0_improved", "ls0_hpm_changed", "ls0_local_limit", "local_limit")],
             record_hpm = rec$extra$hpm, record_hpm_F = rec$extra$hpm_F, record_success = rec$success, record_mpm = rec$extra$mpm_list,
             ls0 = res, seconds = proc.time()[["elapsed"]] - t0, threads = threads,
             driver_sha256 = sapply(c("thm5_e1_v3.cpp", "thm5_scan_core.h", "thm5_e1_v3.R"), function(f) digest::digest(file = file.path(TD, "drv", f), algo = "sha256")))
jsonlite::write_json(info, file.path(out, "inputs.json"), auto_unbox = TRUE, digits = NA, pretty = TRUE)
cat(sprintf("%s rep %d: done %.1fs; F(S0) diff %.2e; LS0 moves %d -> F %.4f\n", sid, rep, info$seconds, info$data_check$F_S0_absdiff, res$ls0_moves, res$ls0_returned_F))
