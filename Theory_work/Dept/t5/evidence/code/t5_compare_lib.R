# t5_compare_lib.R -- leaf-by-leaf fit comparison (bit-exact, clock leaves projected). Used by
# t5_neutral_compare.R and t5_fixture_test.R.

CLOCK_RE <- "(^|/)(timings|peak_memory_kb|[A-Za-z_0-9]*seconds[A-Za-z_0-9]*|elapsed[A-Za-z_]*|operation)(/|$)"

# Flatten to leaves: path -> object (atomic vectors, NULL, external pointers are leaves; lists recurse). Each list
# node also contributes its names and non-name attributes as leaves, so structure differences are caught.
leaves <- function(x) {
  walk <- function(x, path) {
    if (is.data.frame(x)) {
      c(setNames(list(names(x), attr(x, "row.names"), attributes(x)[setdiff(names(attributes(x)), c("names", "row.names"))]),
                 paste0(path, c("#df_names", "#df_rownames", "#df_attr"))),
        setNames(lapply(names(x), function(nm) x[[nm]]), paste0(path, "/", names(x))))
    } else if (is.list(x)) {
      nm <- names(x); if (is.null(nm)) nm <- rep("", length(x))
      head <- setNames(list(names(x), attributes(x)[setdiff(names(attributes(x)), "names")]), paste0(path, c("#names", "#attr")))
      kids <- lapply(seq_along(x), function(i) walk(x[[i]], paste0(path, "/", if (nzchar(nm[i])) nm[i] else paste0("[[", i, "]]"))))
      c(head, unlist(kids, recursive = FALSE))
    } else setNames(list(if (typeof(x) == "externalptr") "<externalptr>" else x), path)
  }
  walk(x, "")
}

diff_paths <- function(a, b) {
  la <- leaves(a); lb <- leaves(b)
  if (!identical(names(la), names(lb))) return(list(structure = TRUE, paths = union(setdiff(names(la), names(lb)), setdiff(names(lb), names(la))), n = length(la)))
  d <- names(la)[!mapply(identical, la, lb)]
  list(structure = FALSE, paths = d, n = length(la))
}
is_clock <- function(paths, l) { idx <- match(paths, names(l)); vapply(seq_along(paths), function(k) grepl(CLOCK_RE, sub("#.*$", "", paths[k])) && !is.na(idx[k]) && is.numeric(l[[idx[k]]]), TRUE) }

