# helpers.R -- a check that prints ok or FAILED; the script exits with 1 if any check failed.
code_dir <- normalizePath(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), ".."))
for (f in c("common.R", "design.R", "analysis.R")) source(file.path(code_dir, f))
n_failed <- 0
check <- function(name, ok) { ok <- isTRUE(all(ok)); cat(if (ok) "ok      " else "FAILED  ", name, "\n", sep = ""); if (!ok) n_failed <<- n_failed + 1 }
finish <- function() { cat(if (n_failed) paste(n_failed, "checks FAILED\n") else "all checks passed\n"); quit(status = as.integer(n_failed > 0)) }
