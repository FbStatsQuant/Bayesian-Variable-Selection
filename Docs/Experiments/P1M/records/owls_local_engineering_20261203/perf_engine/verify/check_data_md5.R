# does Owls (R 4.6.0) regenerate the campaign's data bit-for-bit? (data_md5 in the stored json = md5 of list(X, y))
suppressPackageStartupMessages(library(jsonlite)); H <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
source(file.path(H, "harness/generate.R")); tab <- read_settings(file.path(H, "specs/settings.tsv")); cs <- read.delim("cases.tsv", stringsAsFactors = FALSE)
r <- do.call(rbind, lapply(seq_len(nrow(cs)), function(i) { row <- tab[tab$setting_id == cs$setting[i], ]; d <- gen_data(row, cs$rep[i])
  j <- fromJSON(sprintf("/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs/%s/rep_%03d.json", cs$setting[i], cs$rep[i]))
  data.frame(setting = cs$setting[i], rep = cs$rep[i], md5_match = identical(digest::digest(list(d$X, d$y), algo = "md5"), j$data_md5), data_seed_match = identical(d$data_seed, j$data_seed),
             support_match = identical(as.integer(d$support), as.integer(j$support)), nots_R = j$R_version) }))
write.table(r, "data_md5_check.tsv", sep = "\t", quote = FALSE, row.names = FALSE); print(table(r$md5_match)); print(table(r$support_match)); print(unique(r$nots_R))
