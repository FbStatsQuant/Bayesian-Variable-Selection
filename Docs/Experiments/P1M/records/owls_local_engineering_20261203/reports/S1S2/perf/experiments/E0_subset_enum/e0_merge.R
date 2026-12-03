OUT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/E0_subset_enum"
fs <- list.files(file.path(OUT, "cache"), pattern = "\\.rds$", full.names = TRUE)
L <- lapply(fs, readRDS); R <- do.call(rbind, lapply(L, `[[`, "rows"))
R$cpu_total_dataset <- rep(vapply(L, `[[`, 0, "cpu_total"), each = 2)
R <- R[order(R$suite, R$cell, R$rep, R$prior), ]
write.table(R, file.path(OUT, "results.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
cat("rows", nrow(R), "datasets", length(fs), " total CPU-h", sum(vapply(L, `[[`, 0, "cpu_total")) / 3600, "\n")
