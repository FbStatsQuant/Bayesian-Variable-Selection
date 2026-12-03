# Recursive name listing of every rds in the S1/S2 list; flags any path containing ls0/path/move/centre/prov etc.
base <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs"
sets <- c("S1_02","S1_03","S1_04","S1_06","S1_07","S2_030","S2_070","S2_089","S2_090","S2_120")
walk <- function(x, pre="") {
  out <- character(0)
  if (is.list(x) && !is.data.frame(x)) {
    nm <- names(x); if (is.null(nm)) nm <- rep("", length(x))
    for (i in seq_along(x)) out <- c(out, walk(x[[i]], paste0(pre, "/", if (nzchar(nm[i])) nm[i] else paste0("[[", i, "]]"))))
  } else if (is.data.frame(x)) {
    out <- c(out, paste0(pre, " <df ", nrow(x), "x", ncol(x), ": ", paste(names(x), collapse=","), ">"))
  } else out <- c(out, paste0(pre, " <", class(x)[1], " len ", length(x), ">"))
  out
}
allp <- list()
for (s in sets) for (r in 1:2) {
  f <- sprintf("%s/%s/rep_%03d.rds", base, s, r)
  if (!file.exists(f)) { cat("MISSING", f, "\n"); next }
  allp[[paste0(s, "_rep", r)]] <- walk(readRDS(f))
}
u <- sort(unique(unlist(allp)))
cat("n unique paths:", length(u), "\n")
cnt <- table(unlist(allp))
write.csv(data.frame(path=names(cnt), n_records=as.integer(cnt)), file="/home/fb31/Bayesian-Variable-Selection/_local/engineering/thm5_diag/E2/_scripts/rds_all_paths_counts.csv", row.names=FALSE)
print(u[grepl("ls0|path|move|centre|center|prov|hpm|island|round|rb_|pip", u, ignore.case=TRUE)])
