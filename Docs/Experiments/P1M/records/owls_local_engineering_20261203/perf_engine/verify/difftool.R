# difftool.R -- path-level comparison of two R objects with identical() semantics at the leaves.
# diff_paths(a, b) returns the character vector of paths (e.g. "stage_record[[1]]$seconds$init") where a and b are not identical().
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
# a path is "volatile" if it is a wall-clock / resource measurement, which no two runs of the SAME engine reproduce
volatile_re <- paste0("(^|\\$)(seconds[A-Za-z_]*|timings|peak_memory_kb|runtime_guard|runtime_sec|wall_sec[A-Za-z_]*|total_sec|",
                      "start_seconds|block_seconds|table_seconds|graph_seconds|elapsed[A-Za-z_]*|total|final_total|final_detail|local|ls0|setup|setup_total|",
                      "calibration|final|exact|islands)(\\$|\\[|$| )")
