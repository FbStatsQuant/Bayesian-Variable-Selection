# difftool.R -- path-level comparison of two R objects with identical() semantics at the leaves.
# Matches perf_engine/verify/difftool.R.
diff_paths <- function(a, b, path = "") {
  if (identical(a, b)) return(character(0))
  if (is.list(a) && is.list(b) && !is.data.frame(a) && !is.data.frame(b)) {
    na <- names(a); nb <- names(b)
    if (!identical(na, nb) || length(a) != length(b)) return(paste0(path, " <list structure/names differ>"))
    out <- character(0)
    for (i in seq_along(a)) out <- c(out, diff_paths(a[[i]], b[[i]], paste0(path, if (is.null(na) || !nzchar(na[i])) paste0("[[", i, "]]") else paste0("$", na[i]))))
    return(if (length(out)) out else paste0(path, " <attributes differ>"))
  }
  if (is.data.frame(a) && is.data.frame(b) && identical(names(a), names(b)) && nrow(a) == nrow(b)) {
    out <- character(0)
    for (nm in names(a)) out <- c(out, diff_paths(a[[nm]], b[[nm]], paste0(path, "$", nm)))
    return(if (length(out)) out else paste0(path, " <attributes differ>"))
  }
  path
}
# volatile = wall-clock / resource measurement or core path string (same pattern as perf_engine/verify/compare.R)
is_vol <- function(p) grepl("seconds|timings|peak_memory_kb|runtime_sec|total_sec|core_dir|wall_sec", p)
