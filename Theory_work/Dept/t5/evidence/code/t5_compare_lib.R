# t5_compare_lib.R -- leaf-by-leaf fit comparison (bit-exact, clock leaves projected). Used by
# t5_neutral_compare.R and t5_fixture_test.R.

CLOCK_RE <- "(^|/)(timings|peak_memory_kb|[A-Za-z_0-9]*seconds[A-Za-z_0-9]*|elapsed[A-Za-z_]*|operation)(/|$)"

# Flatten to leaves: path -> object (atomic vectors, NULL, external pointers are leaves; lists recurse). Each list
# node also contributes its names and non-name attributes as leaves, so structure differences are caught.
leaves <- function(x) {
  acc <- new.env(); acc$k <- 0L; acc$p <- character(1e5); acc$v <- vector("list", 1e5)
  put <- function(path, val) {
    acc$k <- acc$k + 1L
    if (acc$k > length(acc$p)) { acc$p <- c(acc$p, character(length(acc$p))); acc$v <- c(acc$v, vector("list", length(acc$v))) }
    acc$p[acc$k] <- path; acc$v[acc$k] <- list(val)
  }
  walk <- function(x, path) {
    if (is.data.frame(x)) {
      put(paste0(path, "#df_names"), names(x)); put(paste0(path, "#df_rownames"), attr(x, "row.names"))
      put(paste0(path, "#df_attr"), attributes(x)[setdiff(names(attributes(x)), c("names", "row.names"))])
      for (nm in names(x)) put(paste0(path, "/", nm), x[[nm]])
    } else if (is.list(x)) {
      put(paste0(path, "#names"), names(x)); put(paste0(path, "#attr"), attributes(x)[setdiff(names(attributes(x)), "names")])
      nm <- names(x); if (is.null(nm)) nm <- rep("", length(x))
      for (i in seq_along(x)) walk(x[[i]], paste0(path, "/", if (nzchar(nm[i])) nm[i] else paste0("[[", i, "]]")))
    } else put(path, if (typeof(x) == "externalptr") "<externalptr>" else x)
  }
  walk(x, "")
  setNames(acc$v[seq_len(acc$k)], acc$p[seq_len(acc$k)])
}

diff_paths <- function(a, b) {
  la <- leaves(a); lb <- leaves(b)
  if (!identical(names(la), names(lb))) return(list(structure = TRUE, paths = union(setdiff(names(la), names(lb)), setdiff(names(lb), names(la))), n = length(la)))
  d <- names(la)[!mapply(identical, la, lb)]
  list(structure = FALSE, paths = d, n = length(la))
}
is_clock <- function(paths, l) vapply(paths, function(p) grepl(CLOCK_RE, sub("#.*$", "", p)) && is.numeric(l[[p]]), TRUE)

