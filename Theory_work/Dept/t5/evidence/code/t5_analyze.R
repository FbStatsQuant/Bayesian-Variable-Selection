# t5_analyze.R RUNS_DIR OUT_DIR -- collect every attempt and summarise per cell.
# PROVISIONAL metrics (the provers' final metrics and thresholds replace METRICS/THRESHOLDS below before any grid fit
# is analysed; the grid itself never changes).
#
# Attempt rule (fixed in advance): every attempt directory is listed in attempts.tsv, with its outcome. The fit used
# for a task is its FIRST attempt that wrote DONE. A rerun is made only when an attempt wrote no DONE (node failure,
# Slurm kill, crash); its reason is recorded in reruns.tsv. A fit that returns any engine status (completed,
# resource_limit, numerical_failure, ...) is a result and is never rerun or dropped.
# Failure convention: a task whose used fit has no complete visit log (engine status other than completed on the SMC
# branch, or no final run) is reported in every table; in the "launch convention" columns it counts as b = 1
# (ASTRA_R2 §1 "failure convention"), in the "completed only" columns it is excluded and the count is shown.
#
# Intervals (95%, per cell, seeds as iid replicates):
#   fractions of fits (e.g. P(b <= t)): Clopper-Pearson exact binomial.
#   mean of b over fits: Hoeffding distribution-free (b in [0,1]): mean +- sqrt(log(2/0.05) / (2 k)); also Student t.
#   median / 90% quantile of b: distribution-free order-statistic interval (binomial ranks).
args <- commandArgs(TRUE); runs <- args[1]; out <- args[2]
dir.create(out, recursive = TRUE, showWarnings = FALSE)

THRESHOLDS <- c(0, 0.05, 0.1, 0.25, 0.5)   # PROVISIONAL: P(b <= t) reported for each t

cp <- function(x, k) if (k == 0) c(NA, NA) else c(if (x == 0) 0 else qbeta(0.025, x, k - x + 1), if (x == k) 1 else qbeta(0.975, x + 1, k - x))
q_ci <- function(v, q) {            # order-statistic CI for the q-quantile
  v <- sort(v); k <- length(v); if (k < 5) return(c(NA, NA))
  lo <- max(1, qbinom(0.025, k, q)); hi <- min(k, qbinom(0.975, k, q) + 1); c(v[lo], v[hi])
}

# ---- collect attempts ----
att_dirs <- list.files(runs, pattern = "^attempt_[0-9]+$", recursive = TRUE, include.dirs = TRUE, full.names = TRUE)
att <- do.call(rbind, lapply(att_dirs, function(a) {
  rel <- strsplit(sub(paste0("^", normalizePath(runs, winslash = "/"), "/?"), "", normalizePath(a, winslash = "/")), "/")[[1]]
  done <- file.exists(file.path(a, "DONE"))
  r <- if (done) utils::read.delim(file.path(a, "row.tsv"), stringsAsFactors = FALSE) else NULL
  data.frame(cell_id = rel[1], rep = as.integer(sub("rep_", "", rel[2])), attempt = as.integer(sub("attempt_", "", rel[3])),
             done = done, status = if (done) r$status else NA_character_, task = if (done) r$task else NA_integer_,
             dry_run = if (done) r$dry_run else NA, path = a, stringsAsFactors = FALSE)
}))
if (is.null(att) || !nrow(att)) stop("no attempts under ", runs)
utils::write.table(att[, setdiff(names(att), "path")], file.path(out, "attempts.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

inc_dry <- identical(Sys.getenv("T5_INCLUDE_DRY"), "1")   # dry runs are analysed only on explicit request (tests)
used <- att[att$done & (inc_dry | !as.logical(att$dry_run)), ]
used <- used[order(used$cell_id, used$rep, used$attempt), ]
used <- used[!duplicated(used[c("cell_id", "rep")]), ]
rbind_fill <- function(l) { cols <- unique(unlist(lapply(l, names)))
  do.call(rbind, lapply(l, function(d) { for (cc in setdiff(cols, names(d))) d[[cc]] <- NA; d[cols] })) }
rows <- rbind_fill(lapply(used$path, function(a) utils::read.delim(file.path(a, "row.tsv"), stringsAsFactors = FALSE)))
rows$attempt_used <- used$attempt
utils::write.table(rows, file.path(out, "fits.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

# ---- per cell ----
cells <- unique(rows$cell_id)
per <- do.call(rbind, lapply(cells, function(cid) {
  x <- rows[rows$cell_id == cid, ]
  okv <- x$visit_log %in% "present" & as.character(x$visit_complete) %in% "TRUE" & !is.na(x$b) & x$status %in% "completed"
  b_c <- x$b[okv]; b_l <- ifelse(okv, x$b, 1)            # completed only / launch convention (failure = 1)
  k <- length(b_c); kl <- length(b_l)
  h <- function(k) if (k) sqrt(log(2 / 0.05) / (2 * k)) else NA
  res <- data.frame(cell_id = cid, arm = x$arm[1], n = x$n[1], p = x$p[1], snr = x$snr[1], fits = nrow(x),
    completed = sum(x$status == "completed"), other_status = paste(names(table(x$status[x$status != "completed"])), table(x$status[x$status != "completed"]), sep = ":", collapse = ";"),
    visit_complete = k, hpm_eq_z = sum(x$hpm_eq_z, na.rm = TRUE), mpm_eq_z = sum(x$mpm_eq_z, na.rm = TRUE),
    b_mean = mean(b_c), b_mean_hoeff_lo = max(0, mean(b_c) - h(k)), b_mean_hoeff_hi = min(1, mean(b_c) + h(k)),
    b_mean_t_lo = if (k > 1) stats::t.test(b_c)$conf.int[1] else NA, b_mean_t_hi = if (k > 1) stats::t.test(b_c)$conf.int[2] else NA,
    b_median = stats::median(b_c), b_median_lo = q_ci(b_c, 0.5)[1], b_median_hi = q_ci(b_c, 0.5)[2],
    b_q90 = if (k) stats::quantile(b_c, 0.9, type = 1) else NA, b_q90_lo = q_ci(b_c, 0.9)[1], b_q90_hi = q_ci(b_c, 0.9)[2],
    b_max = if (k) max(b_c) else NA, b_mean_launch = mean(b_l),
    A_mean = mean(x$A[okv]), ep_mean = mean(x$ep[okv]), anc_mean = mean(x$anc[okv]), occ_meas_mean = mean(x$occ_meas[okv]),
    D_pip_mean = mean(x$D_pip, na.rm = TRUE), stringsAsFactors = FALSE)
  for (t in THRESHOLDS) {
    s <- sum(b_c <= t); ci <- cp(s, k); sl <- sum(b_l <= t); cil <- cp(sl, kl)
    res[[sprintf("P_b_le_%g", t)]] <- s / k; res[[sprintf("P_b_le_%g_lo", t)]] <- ci[1]; res[[sprintf("P_b_le_%g_hi", t)]] <- ci[2]
    res[[sprintf("P_b_le_%g_launch", t)]] <- sl / kl; res[[sprintf("P_b_le_%g_launch_lo", t)]] <- cil[1]; res[[sprintf("P_b_le_%g_launch_hi", t)]] <- cil[2]
  }
  res
}))
utils::write.table(per, file.path(out, "per_cell.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
reruns <- att[!att$done, ]
utils::write.table(reruns[, setdiff(names(reruns), "path")], file.path(out, "attempts_without_output.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
cat(sprintf("%d attempts (%d without output), %d fits used, %d cells\n", nrow(att), nrow(reruns), nrow(rows), nrow(per)))
print(per[, c("cell_id", "fits", "completed", "visit_complete", "b_mean", "b_mean_hoeff_lo", "b_mean_hoeff_hi", "b_median", "b_max")])
