# t5_rescore.R CORE_DIR RUNS_DIR CELL_ID [CELL_ID ...] -- deterministic post-fit target scores for every DONE attempt
# (t5_target_scores in t5_metrics.R): regenerates the data from the attempt's own task record (visit.rds), reads fit.rds,
# writes rescore.tsv next to row.tsv (never overwrites row.tsv; skips attempts that already have rescore.tsv) and
# records, for every quantity t5_fit_one.R also wrote, whether the two are identical(). No random numbers.
# Reason: t5_fit_one.R skipped these scores when the fit's HPM is the empty model (2 SNR1 fits in batch A).
args <- commandArgs(TRUE); core <- args[1]; runs <- args[2]; cells <- args[-(1:2)]
code_dir <- normalizePath(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
Sys.setenv(T5_CODE_DIR = code_dir)
source(file.path(code_dir, "t5_design.R")); source(file.path(code_dir, "t5_metrics.R"))
suppressMessages(source(file.path(core, "v3.R")))
s1 <- t5_load_s1()
for (cid in cells) for (a in list.dirs(file.path(runs, cid), recursive = TRUE)) {
  if (!grepl("attempt_[0-9]+$", a) || !file.exists(file.path(a, "DONE")) || file.exists(file.path(a, "rescore.tsv"))) next
  v <- readRDS(file.path(a, "visit.rds")); fit <- readRDS(file.path(a, "fit.rds")); row <- utils::read.delim(file.path(a, "row.tsv"), stringsAsFactors = FALSE)
  d <- t5_data(v$task, s1)
  stopifnot(identical(digest::digest(list(d$X, d$y), algo = "md5"), row$data_md5))
  sc <- t5_target_scores(fit, d)
  # row.tsv holds 15 significant digits: numeric agreement to 1e-12 relative; logical exact; strings element-wise numeric
  same <- vapply(names(sc), function(k) { r <- row[[k]]; x <- sc[[k]]
    if (is.null(r) || is.na(r) || is.null(x) || is.na(x)) return(NA)
    if (is.logical(x)) return(identical(as.logical(r), x))
    if (is.character(x)) return(isTRUE(all.equal(as.numeric(strsplit(as.character(r), ";")[[1]]), as.numeric(strsplit(x, ";")[[1]]), tolerance = 1e-12)))
    isTRUE(all.equal(as.numeric(r), x, tolerance = 1e-12)) }, NA)
  out <- c(sc, setNames(as.list(same), paste0("row_same_", names(sc))))
  out <- lapply(out, function(x) if (is.null(x) || !length(x)) NA else x)
  utils::write.table(as.data.frame(out, stringsAsFactors = FALSE), file.path(a, "rescore.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
  cat(a, "pi_ub", format(sc$pi_ub), "row_same", paste(na.omit(same), collapse = ","), "\n")
}
