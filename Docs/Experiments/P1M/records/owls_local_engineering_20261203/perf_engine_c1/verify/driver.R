# driver.R -- run ONE fit exactly as the X1/X4 pilot harness adapter does, for a chosen core directory.
#   Rscript driver.R <core_dir> <label> <setting> <rep> <outdir>
# Regenerates data via campaign harness gen_data(), method_seed_of(data_seed, "smcbvs"), and runs
# perf_engine/harness_pilot/smc/fit_smcbvs.R's fit_smcbvs_inner() with SMCBVS_CORE_DIR = <core_dir>,
# saving list(fit, adapter, support, meta) to <outdir>/<label>/<setting>_rep<RRR>.rds.
a <- commandArgs(TRUE); core <- a[1]; label <- a[2]; setting <- a[3]; rep <- as.integer(a[4]); outdir <- a[5]
Sys.setenv(SMCBVS_CORE_DIR = core)
H <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
PE <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine"
suppressPackageStartupMessages(library(jsonlite))
source(file.path(H, "harness", "generate.R"))
source(file.path(H, "harness", "methods.R"))
source(file.path(PE, "harness_pilot", "smc", "fit_smcbvs.R"))
tab <- read_settings(file.path(H, "specs", "settings.tsv"))
row <- tab[tab$setting_id == setting, ]
d <- gen_data(row, rep)
mseed <- method_seed_of(d$data_seed, "smcbvs")
ctrl <- list(suite = paste0("S", row$suite), setting_id = setting)
raw <- NULL
t0 <- proc.time()[["elapsed"]]
ad <- fit_smcbvs_inner(d$X, d$y, mseed, ctrl, keep = function(f) raw <<- f)
wall <- proc.time()[["elapsed"]] - t0
dir.create(file.path(outdir, label), recursive = TRUE, showWarnings = FALSE)
f <- file.path(outdir, label, sprintf("%s_rep%03d.rds", setting, rep))
saveRDS(list(fit = raw, adapter = ad, support = sort(as.integer(d$support)),
             meta = list(core = core, label = label, setting = setting, rep = rep,
                         data_seed = d$data_seed, method_seed = mseed,
                         wall_sec = wall, cpu = proc.time()[c("user.self", "sys.self")],
                         host = Sys.info()[["nodename"]], R = R.version.string)),
        paste0(f, ".tmp"))
file.rename(paste0(f, ".tmp"), f)
cat(sprintf("%s %s rep %d status=%s tier=%s wall=%.1fs\n",
            label, setting, rep, ad$extra$status, ad$extra$tier %||% NA, wall))
