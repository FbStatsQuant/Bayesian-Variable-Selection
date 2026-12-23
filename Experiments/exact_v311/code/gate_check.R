# gate_check.R -- technical facts of the gate, and nothing else: it never compares a sampler result with the exact answer.
#   Rscript gate_check.R --root ROOT
# From <id>.scores.json it reads only the part `checks` (is the sampler's score formula right?), not `accuracy`.
# Exit code 0 if every technical check passes, 1 otherwise.
sd0 <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
source(file.path(sd0, "common.R")); source(file.path(sd0, "design.R"))
a <- args_list(); root <- need(a, "root"); problems <- character(0)
bad <- function(...) problems <<- c(problems, paste0(...))
slots <- slot_table(); slots <- slots[slots$k == 1, ]
plan <- fit_table(); plan <- plan[plan$k == 1 & (plan$arm != "T" | plan$g %in% c(1, 3)), ]

cat("== exact programs, one data set per cell ==\n")
sc_all <- list()
for (id in slots$id) {
  fm <- file.path(root, "data", id, "meta.json"); fc <- file.path(root, "exact", paste0(id, ".cpp.json")); fr <- file.path(root, "exact", paste0(id, ".ref.json"))
  if (!all(file.exists(c(fm, fc, fr)))) { bad(id, ": exact answer missing"); cat(id, ": MISSING\n"); next }
  invisible(tryCatch(read_dataset(file.path(root, "data", id)), error = function(e) bad(conditionMessage(e))))
  cp <- read_json(fc); r <- read_json(fr); s <- r$seconds; df <- r$differences
  failed <- names(r$checks)[!unlist(r$checks)]
  if (!isTRUE(r$pass)) bad(id, ": exact checks failed: ", paste(failed, collapse = ", "))
  cat(sprintf("%s: %s; %s models, columns %s; largest difference between the programs %.1e; 80 digits: %d scores, largest error %.1e\n", id,
              if (r$pass) "programs agree" else paste("FAILED", paste(failed, collapse = ",")), format(r$n_models, big.mark = ","), length(r$retained),
              max(abs(unlist(df[c("log_Z", "log_m0", "max_pip", "best_score", "score_gap")]))), nrow(r$digits80),
              max(abs(c(r$digits80$ref_error, r$digits80$cpp_error, r$digits80$ref_log_m_error, r$digits80$cpp_log_m_error)), na.rm = TRUE)))
  cat(sprintf("    C++ %.1f s (%d threads, CPU %.1f s); reference %.1f s (CPU %.1f s); 80 digits %.1f s (CPU %.1f s)\n", cp$elapsed_s, cp$threads, cp$cpu_s,
              s$enum_elapsed, s$enum_cpu, s$digits80_elapsed, s$digits80_cpu))
  fs <- file.path(root, "exact", paste0(id, ".scores.json"))
  if (file.exists(fs)) sc_all[[id]] <- lapply(jsonlite::fromJSON(fs, simplifyVector = FALSE)$fits, function(x) c(x[c("arm", "s")], x$checks))
}
cat("\n== D3 search ==\n")
for (p in c(18, 20)) {
  f <- file.path(root, "data", sprintf("search_g3_p%d.json", p))
  if (!file.exists(f)) { bad("search file missing, p = ", p); next }
  for (x in jsonlite::fromJSON(f, simplifyVector = FALSE)$entries)
    cat(sprintf("p = %d, r = %d%s: %s after %d midpoints, %.1f s\n", p, x$r, if (x$reserve) " (reserve)" else "", if (x$success) "accepted" else x$failure, x$n_midpoints, x$elapsed_s))
}
cat("\n== fits ==\n")
code <- list()
for (q in seq_len(nrow(plan))) {
  z <- plan[q, ]; name <- sprintf("%s %s s%d", z$arm, z$id, z$s); st <- fit_state(fit_dir(root, z$arm, z$id, z$s))
  if (st$state != "done") { bad(name, ": ", st$state); cat(name, ":", toupper(st$state), "after", st$attempts, "attempts\n"); next }
  x <- read_json(file.path(st$path, "extract.json"))
  if (is.null(x$code)) { cat(sprintf("%s: status %s (an outcome); %s\n", name, x$status, x$message)); next }
  code[[length(code) + 1]] <- unlist(x$code[c("core", "enum", "oracle", "code")])
  m <- read_json(file.path(root, "data", z$id, "meta.json"))
  if (x$branch_run != "smc") bad(name, ": branch ", x$branch_run)
  if (x$sha256_X != m$sha256_X || x$sha256_y != m$sha256_y) bad(name, ": data hash")
  if (x$seed != z$seed) bad(name, ": seed")
  if (z$arm == "T" && x$status == "completed" && x$tier != 1) bad(name, ": tier is not 1")
  k <- Filter(function(u) u$arm == z$arm && u$s == z$s, sc_all[[z$id]] %||% list())
  score <- if (x$status != "completed") "no score check (not delivered)" else if (!length(k)) "score check MISSING" else
    sprintf("score check %s (largest error %.1e over %d models)", if (k[[1]]$pass) "ok" else "FAILED", max(abs(c(k[[1]]$hpm_score_error, k[[1]]$log_m0_error, k[[1]]$top_store_max_error))), k[[1]]$n_top_store)
  if (x$status == "completed" && (!length(k) || !k[[1]]$pass)) bad(name, ": ", score)
  cat(sprintf("%s: status %s, branch %s, tier %s, attempt %d; %s; %.1f s, CPU %.1f s, %.0f MB, output %.0f KB\n", name, x$status, x$branch_run, x$tier %||% "-", st$attempts, score,
              x$elapsed_s, x$cpu_s, x$peak_memory_mb, sum(file.size(list.files(st$path, full.names = TRUE))) / 1024))
}
u <- unique(do.call(rbind, code))
if (length(u)) { cat("\nhashes of the code used by the fits:\n"); print(u, quote = FALSE); if (nrow(u) > 1) bad("fits used more than one version of the code") }
files <- list.files(root, recursive = TRUE, full.names = TRUE)
cat(sprintf("\nstudy folder: %.3f GB in %d files\n", sum(file.size(files), na.rm = TRUE) / 1e9, length(files)))
if (length(problems)) { cat("\nTECHNICAL PROBLEMS\n", paste0("  - ", problems, "\n"), sep = ""); quit(status = 1) }
cat("\nALL TECHNICAL CHECKS PASS\n")
