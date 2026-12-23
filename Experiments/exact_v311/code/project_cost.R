# project_cost.R -- the projection after the gate (PROTOCOL.md 3.8 and 4).
#   Rscript project_cost.R --root ROOT --spent H        H = spent core-hours, printed by `submit.sh status`
# For each kind of unit: units left x slowest elapsed time measured x allocated threads; plus spent; plus 5 for reruns.
# Runs held up by the machine (elapsed > 3 x CPU time) are named, and the projection is given with and without them.
sd0 <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
source(file.path(sd0, "common.R")); source(file.path(sd0, "design.R")); source(file.path(sd0, "analysis.R"))
a <- args_list(); root <- need(a, "root"); spent <- as.numeric(need(a, "spent"))
slots <- slot_table(); plan <- fit_table()
part_of <- function(g) ifelse(g == 6, "P", "main")
runs <- list(); add <- function(kind, name, elapsed, cpu) runs[[length(runs) + 1]] <<- data.frame(kind = kind, name = name, elapsed = elapsed, cpu = cpu)
kind_of <- function(what, g, p) paste0(what, if (g == 6) " arm P" else paste0(" p", p))
slots$have_ref <- slots$have_data <- FALSE
for (q in seq_len(nrow(slots))) {
  z <- slots[q, ]; f <- file.path(root, "exact", paste0(z$id, c(".cpp.json", ".ref.json", ".scores.json")))
  if (file.exists(f[1])) { x <- read_json(f[1]); add(kind_of("C++", z$g, z$p), z$id, x$elapsed_s, x$cpu_s); slots$have_data[q] <- TRUE }
  if (file.exists(f[2])) {
    x <- read_json(f[2])$seconds; slots$have_ref[q] <- TRUE
    add(kind_of("reference", z$g, z$p), z$id, x$enum_elapsed, x$enum_cpu)
    add(kind_of("rest of the reference job (80 digits)", z$g, z$p), z$id, x$total_elapsed - x$enum_elapsed, x$total_cpu - x$enum_cpu)
  }
  if (file.exists(f[3])) { x <- read_json(f[3]); add(kind_of("scoring", z$g, z$p), z$id, x$elapsed_s, x$cpu_s) }
}
# D3: time of the search per data set found, failures included. One value per slot.
for (p in c(18, 20)) {
  f <- file.path(root, "data", sprintf("search_g3_p%d.json", p)); if (!file.exists(f)) next
  e <- c(elapsed = 0, cpu = 0)
  for (x in jsonlite::fromJSON(f, simplifyVector = FALSE)$entries) {
    e <- e + c(x$elapsed_s, x$cpu_s)
    if (isTRUE(x$success)) { add(paste0("D3 search p", p), paste("slot", x$slot), e[["elapsed"]], e[["cpu"]]); e[] <- 0 }
  }
}
plan$done <- FALSE
for (q in seq_len(nrow(plan))) {
  z <- plan[q, ]; st <- fit_state(fit_dir(root, z$arm, z$id, z$s)); if (st$state != "done") next
  plan$done[q] <- TRUE; x <- read_json(file.path(st$path, "extract.json"))
  if (!is.null(x$cpu_s)) add(paste0("fit ", z$arm, " p", z$p), sprintf("%s s%d", z$id, z$s), x$elapsed_s, x$cpu_s)
}
runs <- do.call(rbind, runs)
unit <- function(kind, part, left, threads) data.frame(kind = kind, part = part, left = left, threads = threads)
u <- list()
for (w in list(c(1, 18), c(1, 20), c(6, 20))) {
  k <- slots$p == w[2] & (slots$g == 6) == (w[1] == 6); pt <- part_of(w[1])
  u <- c(u, list(unit(kind_of("C++", w[1], w[2]), pt, sum(k & !slots$have_data), 4), unit(kind_of("reference", w[1], w[2]), pt, sum(k & !slots$have_ref), 2),
                 unit(kind_of("rest of the reference job (80 digits)", w[1], w[2]), pt, sum(k & !slots$have_ref), 2),
                 unit(kind_of("scoring", w[1], w[2]), pt, sum(k), 2)))       # every data set is scored again after the last wave
  if (w[1] == 1) u <- c(u, list(unit(paste0("D3 search p", w[2]), "main", sum(k & slots$g == 3 & !slots$have_data), 4)))
}
for (w in list(c("main", 18), c("main", 20), c("T", 20), c("P", 20)))
  u <- c(u, list(unit(paste0("fit ", w[1], " p", w[2]), w[1], sum(plan$arm == w[1] & plan$p == w[2] & !plan$done), 2)))
units <- do.call(rbind, u)
show <- function(title, r) {
  x <- project(units, r, spent); cat("==", title, "==\n"); print(transform(x$units, slowest = round(slowest, 1), hours = round(hours, 2)), row.names = FALSE)
  cat(sprintf("spent %.2f + reruns %.0f + units left: with both arms %.1f, without P %.1f, main study only %.1f core-h\nrule (limit %d): %s\n\n", spent, RERUN_H, x$total[[1]], x$total[[2]], x$total[[3]], LIMIT_H, x$action))
}
show("all measured runs", runs)
h <- held_up(runs)
if (any(h)) {
  cat("held up by the machine (elapsed more than 3 times CPU):\n"); print(runs[h, ], row.names = FALSE); cat("\n")
  only <- h & !(runs$kind %in% runs$kind[!h])                    # a kind with no other run keeps its times
  if (any(only)) cat("every run of this kind was held up, so its times are kept below:", paste(unique(runs$kind[only]), collapse = ", "), "\n")
  show("without the runs that were held up", runs[!h | only, ])
} else cat("no run was held up by the machine\n")
