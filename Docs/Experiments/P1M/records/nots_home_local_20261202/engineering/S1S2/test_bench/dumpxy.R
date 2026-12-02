a <- commandArgs(TRUE); BASE <- a[1]; out <- a[2]
source(file.path(BASE, "harness", "generate.R")); source(file.path(BASE, "harness", "methods.R"))
tab <- read_settings(file.path(BASE, "specs", "settings.tsv"))
for (s in a[-(1:2)]) { d <- gen_data(tab[tab$setting_id == s, ], 1L); saveRDS(list(X = d$X, y = d$y, R = R.version.string), file.path(out, paste0(s, "_", Sys.info()[["nodename"]], ".rds"))) }
