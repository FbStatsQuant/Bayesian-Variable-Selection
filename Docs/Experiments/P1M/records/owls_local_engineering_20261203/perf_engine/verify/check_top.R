E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; cs <- read.delim("cases.tsv", stringsAsFactors = FALSE)
r <- do.call(rbind, lapply(seq_len(nrow(cs)), function(i) { f <- sprintf("%s_rep%03d.rds", cs$setting[i], cs$rep[i]); p <- readRDS(file.path("fits/patched", f))$adapter$extra$top_models
  s <- readRDS(sprintf("%s/runs/S1S2/smcbvs/%s/rep_%03d.rds", E, cs$setting[i], cs$rep[i]))$extra$top_models
  data.frame(setting = cs$setting[i], rep = cs$rep[i], same_model_list = identical(p$model, s$model), same_size = identical(p$size, s$size), max_abs_F_diff = max(abs(p$F - s$F)), max_abs_weight_diff = max(abs(p$weight_list - s$weight_list))) }))
write.table(r, "campaign_top_models_check.tsv", sep = "\t", quote = FALSE, row.names = FALSE); print(colSums(r[, 3:4])); print(max(r$max_abs_F_diff)); print(max(r$max_abs_weight_diff))
