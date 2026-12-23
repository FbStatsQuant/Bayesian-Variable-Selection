# t5_make_tasks.R -- writes tasks.tsv: the fixed 550-fit grid (task id = Slurm array index) with seeds and batch.
code_dir <- normalizePath(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
Sys.setenv(T5_CODE_DIR = code_dir); source(file.path(code_dir, "t5_design.R"))
tk <- t5_tasks()
tk$batch <- ifelse(tk$p >= 10000, "B_p1e4", "A_fast")
stopifnot(nrow(tk) == 550, sum(tk$arm == "main") == 300, sum(tk$arm == "snr1") == 100, sum(tk$arm == "equi") == 150,
          !anyDuplicated(tk$data_seed), !anyDuplicated(tk$method_seed), all(tk$method_seed <= 2^31 - 1))
utils::write.table(tk[, c("task", "batch", "arm", "cell_id", "design", "n", "p", "snr", "rep", "suite", "cell", "data_seed", "method_seed")],
                   file.path(code_dir, "tasks.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
print(aggregate(task ~ batch + cell_id, tk, function(x) paste(range(x), collapse = "-")))
