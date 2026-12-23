# make_lists.R -- the job lists. One line = one unit of work; the column `task` says which array task does it.
#   Rscript make_lists.R --root ROOT --wave gate|main|armT|armP [--tasks_data N] [--tasks_ref N] [--tasks_fit N]
# Output: ROOT/lists/<wave>.data.tsv, <wave>.ref.tsv, <wave>.fit.tsv. The gate takes slot 1 of every cell; the later waves
# take the rest, so no unit is in two lists. It computes seeds but draws nothing.
sd0 <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
source(file.path(sd0, "common.R")); source(file.path(sd0, "design.R"))
a <- args_list(); root <- need(a, "root"); wave <- need(a, "wave")
default_tasks <- list(gate = c(data = 1, ref = 4, fit = 4), main = c(data = 5, ref = 24, fit = 24), armT = c(fit = 8), armP = c(data = 1, ref = 2, fit = 3))
if (!wave %in% names(default_tasks)) stop("unknown wave: ", wave)
n_tasks <- function(kind) as.integer(a[[paste0("tasks_", kind)]] %||% default_tasks[[wave]][[kind]])

d <- slot_table(); f <- fit_table()
gate_fit <- f$k == 1 & (f$arm != "T" | f$g %in% c(1, 3))              # arm T at the gate: D1 and D3, p = 20
if (wave == "gate") { d <- d[d$k == 1, ]; f <- f[gate_fit, ] }
if (wave == "main") { d <- d[d$g <= 5 & d$k > 1, ]; f <- f[f$arm == "main" & !gate_fit, ] }
if (wave == "armT") { d <- d[0, ]; f <- f[f$arm == "T" & !gate_fit, ] }
if (wave == "armP") { d <- d[d$g == 6 & d$k > 1, ]; f <- f[f$arm == "P" & !gate_fit, ] }

dir.create(file.path(root, "lists"), recursive = TRUE, showWarnings = FALSE)
put <- function(x, kind) {
  if (!nrow(x)) return(invisible())
  x <- cbind(task = (seq_len(nrow(x)) - 1L) %% min(n_tasks(kind), nrow(x)) + 1L, x)    # dealt out in turn, so tasks are alike
  x <- x[order(x$task), ]
  file <- file.path(root, "lists", paste0(wave, ".", kind, ".tsv"))
  if (file.exists(file)) stop(file, " exists: jobs may be reading it. Move it away by hand if it was never submitted")
  write.table(x, file, sep = "\t", quote = FALSE, row.names = FALSE)
  cat(sprintf("%s: %d units in %d tasks\n", file, nrow(x), max(x$task)))
}
if (nrow(d)) {
  cell <- unique(d[, c("g", "p")])
  cell$k_from <- min(d$k); cell$k_to <- max(d$k)
  put(cell, "data")
  put(d["id"], "ref")
}
put(f[order(f$s, f$i), c("arm", "id", "s", "seed")], "fit")
