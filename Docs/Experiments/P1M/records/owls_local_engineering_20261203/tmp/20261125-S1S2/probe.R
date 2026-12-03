source("harness/generate.R"); tab <- read_settings("specs/settings.tsv")
id <- commandArgs(TRUE)[1]
d <- gen_data(tab[tab$setting_id == id, ], 1)
source("/home/fb31/Bayesian-Variable-Selection/_local/engineering/ext/smcbvs_core@7100bb3b/v3.R")
t0 <- Sys.time(); fit <- v3_fit(d$X, d$y, d$data_seed + 1e7, allocation = list(mem_gb = 8, hours = as.numeric(commandArgs(TRUE)[2])))
print(Sys.time() - t0); saveRDS(fit, sprintf("%s/probe_%s.rds", Sys.getenv("TMPDIR"), id))
cat(fit$status, "mpm:", fit$mpm, "truth:", d$support, "\n")
