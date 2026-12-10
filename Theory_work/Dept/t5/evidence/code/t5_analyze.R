# t5_analyze.R RUNS_DIR OUT_DIR [EXTERNAL_FAILURES_TSV] -- Theorem 5 gates, FINAL rules of
# Theory_work/Dept/t5/phase1/round1/MERGED.md §5 (origin/dept/theory-t5 d529b1a8). Grid fixed: 11 cells x 50 attempts.
#
# Attempts (§5.3). The attempts of a cell are its 50 planned (data seed, sampler seed) pairs (code/tasks.tsv); the
# denominator is always 50 and no seed is replaced. Every attempt directory is listed (attempts.tsv).
#   delivered      = attempt with DONE, engine status "completed", branch "smc", visit log complete (all four islands
#                    observed through burn-in), finite b and pi_ub;
#   non-delivered  = anything else (other engine status, exact branch, missing/partial log, no output): charged
#                    b := 1, pi_ub := 1, and an occurrence of every gated event of its cell.
#   rerun          = only after a failure EXTERNAL to the engine (node loss, preemption, file system), once, identical
#                    inputs and seeds; it must be listed in EXTERNAL_FAILURES_TSV (cell_id, rep, attempt, reason) for
#                    the failed attempt, otherwise the analysis stops. Engine statuses other than completed are never
#                    rerun. The rerun replaces the attempt; both are listed.
# Gates (§5.4), per cell, x occurrences among 50, one-sided exact Clopper-Pearson 95% upper bound U50(x) <= 0.10,
# i.e. x <= 1:
#   E1  (6 main + 3 equi): X = 1{pi_ub >= 1/4 and b > 0.45}; and >= 30 attempts with pi_ub >= 1/4.
#   E2a (3 equi):          Y = 1{pi_ub >= 1/4 and b > 0.05}; and >= 45 attempts with pi_ub >= 1/2; and
#                          mean b (50 attempts) at n = 1000 <= max{mean b at n = 200, 0.01}.
#   E2b (6 main):          Y' = 1{pi_ub >= 1/2 and b > 0.05}; fewer than 10 attempts with pi_ub >= 1/2: not assessable.
#   C0  (2 control):       among attempts with g >= log 1000: 1{b < 0.9}; non-delivered attempts count as occurrences;
#                          fewer than 10 delivered attempts with g >= log 1000: not assessable.
# Also reported (§5.5, no pass rule): b summaries, {b > t} counts and U50 unconditionally and with each floor, the bound
# t + (1 - t) U50(x) on the mean missed share, first-visit curve mean b(l), b(L-2) - b(L), Q_beta, completion counts.
args <- commandArgs(TRUE); runs <- args[1]; out <- args[2]; extf <- if (length(args) >= 3) args[3] else NA
code_dir <- normalizePath(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
dir.create(out, recursive = TRUE, showWarnings = FALSE)
tasks <- utils::read.delim(file.path(code_dir, "tasks.tsv"), stringsAsFactors = FALSE)
# Owner decision 2026-12-06: the equicorrelated arm is dropped ("equi arm not run: infeasible under the shipped start
# law (probe 3120679: n=200 ≈20 h/fit, n=500 >100 h, n=1000 weeks); method limitation on strongly correlated designs,
# for the paper"). Its 150 planned tasks are excluded from the attempt table and its gates (E1 equi cells, E2a) are
# reported as "not run (owner decision)", never as non-delivered attempts.
DROPPED_ARMS <- "equi"
tasks <- tasks[!tasks$arm %in% DROPPED_ARMS, ]
include_dry <- identical(Sys.getenv("T5_INCLUDE_DRY"), "1")   # tests only: dry runs (rep > 50) mapped onto rep - 50

U50 <- function(x, k = 50) if (x >= k) 1 else stats::qbeta(0.95, x + 1, k - x)   # one-sided exact upper bound
rbind_fill <- function(l) { l <- Filter(Negate(is.null), l); if (!length(l)) return(NULL); cols <- unique(unlist(lapply(l, names)))
  do.call(rbind, lapply(l, function(d) { for (cc in setdiff(cols, names(d))) d[[cc]] <- NA; d[cols] })) }

# ---- every attempt ----
att_dirs <- list.files(runs, pattern = "^attempt_[0-9]+$", recursive = TRUE, include.dirs = TRUE, full.names = TRUE)
att <- rbind_fill(lapply(att_dirs, function(a) {
  parts <- rev(strsplit(normalizePath(a, winslash = "/"), "/")[[1]])[1:3]
  done <- file.exists(file.path(a, "DONE"))
  r <- if (done) utils::read.delim(file.path(a, "row.tsv"), stringsAsFactors = FALSE) else NULL
  data.frame(cell_id = parts[3], rep = as.integer(sub("rep_", "", parts[2])), attempt = as.integer(sub("attempt_", "", parts[1])),
             done = done, status = if (done) r$status else NA_character_, dry_run = if (done) as.logical(r$dry_run) else NA,
             path = a, stringsAsFactors = FALSE)
}))
if (is.null(att)) stop("no attempts under ", runs)
if (include_dry) att$rep <- ifelse(att$rep > 50, att$rep - 50L, att$rep) else att <- att[att$rep <= 50 & !(att$dry_run %in% TRUE), ]
ext <- if (!is.na(extf)) utils::read.delim(extf, stringsAsFactors = FALSE) else data.frame(cell_id = character(0), rep = integer(0), attempt = integer(0), reason = character(0))
for (i in which(att$attempt > 1)) {   # attempt a + 1 only after a listed external failure of attempt a; one rerun at most
  prev <- att[att$cell_id == att$cell_id[i] & att$rep == att$rep[i] & att$attempt == att$attempt[i] - 1, ]
  ok <- att$attempt[i] == 2 && nrow(prev) == 1 && !prev$done &&
        any(ext$cell_id == att$cell_id[i] & ext$rep == att$rep[i] & ext$attempt == att$attempt[i] - 1)
  if (!ok) stop(sprintf("invalid rerun %s rep %d attempt %d (only one rerun after a listed external failure)", att$cell_id[i], att$rep[i], att$attempt[i]))
}
att$role <- "used"
for (i in seq_len(nrow(att))) if (any(att$cell_id == att$cell_id[i] & att$rep == att$rep[i] & att$attempt > att$attempt[i])) att$role[i] <- "replaced (external failure)"
utils::write.table(merge(att[, setdiff(names(att), "path")], ext, all.x = TRUE), file.path(out, "attempts.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

# ---- one row per planned attempt (550) ----
used <- att[att$role == "used", ]
idcols <- c("task", "cell_id", "arm", "n", "p", "snr", "rep", "data_seed", "method_seed")
rows <- rbind_fill(lapply(seq_len(nrow(tasks)), function(k) {
  t <- tasks[k, ]; u <- used[used$cell_id == t$cell_id & used$rep == t$rep, ]
  r <- if (nrow(u) == 1 && u$done) utils::read.delim(file.path(u$path, "row.tsv"), stringsAsFactors = FALSE) else NULL
  base <- data.frame(task = t$task, cell_id = t$cell_id, arm = t$arm, n = t$n, p = t$p, snr = t$snr, rep = t$rep,
                     data_seed = t$data_seed, method_seed = t$method_seed, attempt_used = if (nrow(u)) u$attempt else NA,
                     rerun = nrow(u) == 1 && u$attempt > 1, run = nrow(u) == 1, stringsAsFactors = FALSE)
  if (!is.null(r)) {
    rf <- file.path(u$path, "rescore.tsv")   # t5_rescore.R: canonical target scores; row.tsv values kept as row_* for audit
    if (file.exists(rf)) { rs <- utils::read.delim(rf, stringsAsFactors = FALSE)
      for (k in intersect(names(rs), names(r))) r[[paste0("row_", k)]] <- r[[k]]
      for (k in names(rs)) r[[k]] <- rs[[k]]; r$rescored <- TRUE } else r$rescored <- FALSE
    base <- cbind(base, r[, setdiff(names(r), idcols), drop = FALSE]) }
  base
}))
for (cc in c("status", "branch", "visit_complete", "b", "pi_ub", "g", "b_curve")) if (is.null(rows[[cc]])) rows[[cc]] <- NA
rows$delivered <- rows$run & rows$status %in% "completed" & rows$branch %in% "smc" &
  as.character(rows$visit_complete) %in% "TRUE" & is.finite(suppressWarnings(as.numeric(rows$b))) & is.finite(suppressWarnings(as.numeric(rows$pi_ub)))
rows$b_eff <- ifelse(rows$delivered, as.numeric(rows$b), 1)
rows$pi_ub_eff <- ifelse(rows$delivered, as.numeric(rows$pi_ub), 1)
rows$g_num <- suppressWarnings(as.numeric(rows$g))
utils::write.table(rows, file.path(out, "fits.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

# ---- gates ----
Qbeta <- function(cl) {   # MERGED §5.1. S1: phi^2 = (1 - 0.6)/(1 + 0.6) (AR(1) population floor, our choice of phi), b_min = 2 SNR sqrt(log p / n)
  if (cl$arm == "equi") { rho <- 0.5; b <- (4 * sqrt(128) + 1) * sqrt(1.5 * log(200) / 200) / sqrt(1 - rho); sqrt(1 - rho) * b * sqrt(cl$n / log(cl$p * sqrt(cl$n))) }
  else 0.5 * 2 * cl$snr * sqrt(log(cl$p) / cl$n) * sqrt(cl$n / log(cl$p * sqrt(cl$n)))
}
cells <- unique(tasks[, c("cell_id", "arm", "n", "p", "snr")])
G <- rbind_fill(lapply(seq_len(nrow(cells)), function(i) {
  cl <- cells[i, ]; x <- rows[rows$cell_id == cl$cell_id, ]; stopifnot(nrow(x) == 50)
  b <- x$b_eff; pu <- x$pi_ub_eff; dlv <- x$delivered
  res <- data.frame(cell_id = cl$cell_id, arm = cl$arm, n = cl$n, p = cl$p, snr = cl$snr, attempts = 50,
    run = sum(x$run), delivered = sum(dlv), reruns = sum(x$rerun),
    statuses = paste(names(table(x$status, useNA = "ifany")), table(x$status, useNA = "ifany"), sep = ":", collapse = ";"),
    n_piub_q = sum(pu >= 0.25), n_piub_h = sum(pu >= 0.5), Q_beta = Qbeta(cl), stringsAsFactors = FALSE)
  gate <- function(occ, extra_ok, assessable = TRUE) {
    xx <- sum(occ); list(x = xx, U = U50(xx), verdict = if (!assessable) "not assessable" else if (xx <= 1 && extra_ok) "PASS" else "FAIL") }
  E1 <- E2a <- E2b <- C0 <- NULL
  if (cl$arm %in% c("main", "equi")) E1 <- gate(pu >= 0.25 & b > 0.45, sum(pu >= 0.25) >= 30)
  if (cl$arm == "equi") E2a <- gate(pu >= 0.25 & b > 0.05, sum(pu >= 0.5) >= 45)   # cross-cell mean rule applied below
  if (cl$arm == "main") E2b <- gate(pu >= 0.5 & b > 0.05, TRUE, sum(pu >= 0.5) >= 10)
  if (cl$arm == "snr1") { gg <- dlv & x$g_num >= log(1000); gg[is.na(gg)] <- FALSE
    C0 <- gate((gg & b < 0.9) | !dlv, TRUE, sum(gg) >= 10); res$n_g_ge_log1000 <- sum(gg) }
  for (nm in c("E1", "E2a", "E2b", "C0")) { g <- get(nm); if (!is.null(g)) { res[[paste0(nm, "_x")]] <- g$x; res[[paste0(nm, "_U50")]] <- g$U; res[[paste0(nm, "_verdict")]] <- g$verdict } }
  # every pass condition separately (manager instruction for the final report)
  if (!is.null(E1)) { res$E1_cond_occ <- E1$x <= 1; res$E1_cond_count_n <- sum(pu >= 0.25); res$E1_cond_count_ok <- sum(pu >= 0.25) >= 30 }
  if (!is.null(E2a)) { res$E2a_cond_occ <- E2a$x <= 1; res$E2a_cond_count_n <- sum(pu >= 0.5); res$E2a_cond_count_ok <- sum(pu >= 0.5) >= 45 }
  if (!is.null(E2b)) { res$E2b_cond_occ <- E2b$x <= 1; res$E2b_assess_n <- sum(pu >= 0.5); res$E2b_assessable <- sum(pu >= 0.5) >= 10 }
  if (!is.null(C0)) { res$C0_cond_occ <- C0$x <= 1; res$C0_assess_n <- res$n_g_ge_log1000; res$C0_assessable <- res$n_g_ge_log1000 >= 10 }
  # §5.5, reported without a pass rule
  bd <- as.numeric(x$b[dlv])
  res$b_mean_charged <- mean(b); res$b_mean_delivered <- if (length(bd)) mean(bd) else NA
  res$b_median <- stats::median(b); res$b_q90 <- unname(stats::quantile(b, 0.9, type = 1)); res$b_max <- max(b)
  for (t in c(0.05, 0.10, 0.45)) for (fl in list(c("all", 0), c("q", 0.25), c("h", 0.5))) {
    xx <- sum(b > t & pu >= as.numeric(fl[2])); tag <- sprintf("b_gt_%g_%s", t, fl[1])
    res[[paste0(tag, "_x")]] <- xx; res[[paste0(tag, "_U50")]] <- U50(xx)
    if (fl[1] == "all") res[[sprintf("mean_missed_bound_%g", t)]] <- t + (1 - t) * U50(xx)
  }
  cur <- do.call(rbind, lapply(seq_len(nrow(x)), function(k) if (x$delivered[k]) as.numeric(strsplit(as.character(x$b_curve[k]), ";")[[1]]) else NULL))
  if (!is.null(cur) && nrow(cur)) { mc <- colMeans(cur); L <- length(mc) - 1
    res$b_curve_mean <- paste(sprintf("%.6f", mc), collapse = ";"); res$b_Lm2_minus_bL <- mc[L - 1] - mc[L + 1] }
  res
}))
eq <- G[G$arm == "equi", ]
if (nrow(eq) == 3) {
  ok_mean <- eq$b_mean_charged[eq$n == 1000] <= max(eq$b_mean_charged[eq$n == 200], 0.01)
  G$E2a_mean_rule <- ifelse(G$arm == "equi", ok_mean, NA)
  G$E2a_mean_b1000 <- ifelse(G$arm == "equi", eq$b_mean_charged[eq$n == 1000], NA)
  G$E2a_mean_b200 <- ifelse(G$arm == "equi", eq$b_mean_charged[eq$n == 200], NA)
  G$E2a_verdict[G$arm == "equi" & !ok_mean & G$E2a_verdict %in% "PASS"] <- "FAIL"
}
utils::write.table(G, file.path(out, "gates.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
disp <- c(N1_E1_main = if (all(G$E1_verdict[G$arm == "main"] == "PASS")) "PASS in all 6 main cells" else "NOT PASSED",
          E1_equi = "not run (equi arm dropped, owner decision 2026-12-06)",
          E2a = "not run (equi arm dropped, owner decision 2026-12-06)",
          E2b_main = if (all(G$E2b_verdict[G$arm == "main"] %in% c("PASS", "not assessable"))) paste0("no failure (", sum(G$E2b_verdict[G$arm == "main"] == "PASS"), " PASS, ", sum(G$E2b_verdict[G$arm == "main"] == "not assessable"), " not assessable)") else "NOT PASSED",
          C0 = if (any(G$C0_verdict[G$arm == "snr1"] %in% "FAIL")) "FAILED (E1/E2 not accepted until explained)" else "no failure")
writeLines(sprintf("%s\t%s", names(disp), disp), file.path(out, "dispositions.tsv"))
print(G[, intersect(c("cell_id", "delivered", "n_piub_q", "n_piub_h", "E1_x", "E1_verdict", "E2a_x", "E2a_verdict", "E2b_x", "E2b_verdict", "C0_x", "C0_verdict"), names(G))])
print(disp)
