#!/usr/bin/env Rscript
# runtime_S2_table.R -- S2 runtime next to accuracy: SMC-BVS vs ASI by (n, p). Read-only on inputs.
# Adapted from runtime_S1_table.R. S2 = 120 settings (60 at n=50, 60 at n=100; p=1000) x 100 reps per method.
# Wall time per fit comes from the records (wall_sec_harness = harness wall incl. data generation; runtime_sec = method only).
# Billed CPU-h comes from the Slurm partition records (sacct CPUTimeRAW = AllocCPUS x Elapsed). Every S2 task runs
# ONE fit (checked below: tasks per class == fits per class; if a task ran k > 1 fits, its billed hours are divided by k).
#   Rscript runtime_S2_table.R [--reps 1-100] [--out DIR]     (default --out reports/S1S2/final; use a scratch dir to test)
suppressPackageStartupMessages(library(jsonlite))
ENG <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
RUNS <- file.path(ENG, "runs/S1S2"); SAC <- file.path(RUNS, "_logs/sacct"); OUT <- file.path(ENG, "reports/S1S2/final")
a <- commandArgs(TRUE); reps <- 1:100
if (length(i <- which(a == "--reps"))) { r <- as.integer(strsplit(a[i + 1], "-")[[1]]); reps <- r[1]:r[length(r)] }
if (length(i <- which(a == "--out"))) OUT <- a[i + 1]
dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
st <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv")
st <- st[grepl("^S2_", st$setting_id), ]
NP <- unique(st[, c("n", "p")]); NP <- NP[order(NP$n, NP$p), ]
nexp <- nrow(st) * length(reps) / nrow(NP)                       # expected fits per (method, n, p)
rec <- do.call(rbind, lapply(c("smcbvs", "asi"), function(m) do.call(rbind, lapply(st$setting_id, function(s) {
  do.call(rbind, lapply(reps, function(r) { f <- file.path(RUNS, m, s, sprintf("rep_%03d.json", r))
    if (!file.exists(f)) return(NULL); d <- fromJSON(f)
    data.frame(method = m, setting_id = s, rep = r, status = d$status, success = isTRUE(d$success),
               wall = if (is.null(d$wall_sec_harness)) NA_real_ else d$wall_sec_harness,
               rt = if (is.null(d$runtime_sec)) NA_real_ else d$runtime_sec) })) }))))
rec <- merge(rec, st[, c("setting_id", "n", "p", "beta_type")])
# partition records: SMC-BVS sacct_s2b<K>.tsv (job names s2smc_b<K>_S2N<n>P<p>), ASI sacct_asi_s2b<K>.tsv (s2bm_asi_b<K>_S2N<n>P<p>)
rd <- function(f, m) { x <- read.delim(file.path(SAC, f)); x$method <- m; x$batch <- sub("^sacct_(.*)\\.tsv$", "\\1", f)
  x$n <- as.integer(sub(".*_S2N([0-9]+)P[0-9]+$", "\\1", x$JobName)); x$p <- as.integer(sub(".*_S2N[0-9]+P([0-9]+)$", "\\1", x$JobName)); x }
fsm <- sprintf("sacct_s2b%d.tsv", 1:3); fasi <- sprintf("sacct_asi_s2b%d.tsv", 1:3)
miss <- c(fsm, fasi)[!file.exists(file.path(SAC, c(fsm, fasi)))]
sa <- rbind(do.call(rbind, lapply(fsm[file.exists(file.path(SAC, fsm))], rd, "smcbvs")),
            do.call(rbind, lapply(fasi[file.exists(file.path(SAC, fasi))], rd, "asi")))
sa$bh <- sa$CPUTimeRAW / 3600
rows <- list(); notes <- character()
for (m in c("smcbvs", "asi")) for (k in seq_len(nrow(NP))) { np <- NP[k, ]
  R <- rec[rec$method == m & rec$n == np$n & rec$p == np$p, ]; S <- sa[sa$method == m & sa$n == np$n & sa$p == np$p, ]
  fpt <- if (nrow(S)) max(1, round(nrow(R) / nrow(S))) else NA   # fits per task (expected 1)
  if (!is.na(fpt) && fpt > 1) notes <- c(notes, sprintf("%s n=%d: %d fits per task; billed per task divided by %d", m, np$n, fpt, fpt))
  rows[[length(rows) + 1]] <- data.frame(method = m, n = np$n, p = np$p, fits = nrow(R), fits_expected = nexp,
    ok = sum(R$status == "ok"), exact = sum(R$success), exact_bt1 = sum(R$success[R$beta_type == 1]),
    exact_bt2 = sum(R$success[R$beta_type == 2]),
    wall_med_s = median(R$wall, na.rm = TRUE), wall_q90_s = unname(quantile(R$wall, 0.9, na.rm = TRUE)),
    wall_max_s = max(R$wall, na.rm = TRUE), method_rt_med_s = median(R$rt, na.rm = TRUE),
    fit_core_h = sum(R$wall, na.rm = TRUE) / 3600, sacct_tasks = nrow(S),
    sacct_not_completed = sum(S$State != "COMPLETED"), fits_per_task = fpt,
    billed_med_per_fit_h = if (nrow(S)) median(S$bh) / fpt else NA, billed_recorded_h = sum(S$bh))
}
T <- do.call(rbind, rows)
write.table(T, file.path(OUT, "runtime_S2_smcbvs_asi.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
f1 <- function(x, d = 1) formatC(x, format = "f", digits = d, big.mark = ",")
hm <- function(s) ifelse(is.na(s), "–", ifelse(s < 60, sprintf("%.0f s", s), ifelse(s < 3600, sprintf("%.1f min", s / 60), sprintf("%.2f h", s / 3600))))
lab <- c(smcbvs = "SMC-BVS", asi = "ASI"); nb <- nexp / 2
L <- c(sprintf("# S2 runtime next to accuracy: SMC-BVS vs ASI (final, reps %d–%d)", min(reps), max(reps)), "",
  sprintf("Built %s UTC by `reports/S1S2/scripts/runtime_S2_table.R` from the records and the Slurm partition records.", format(Sys.time(), "%Y-%m-%d %H:%M", tz = "UTC")), "",
  sprintf("| method | n | p | fits | exact / %s | exact, beta-type 1 / %s | exact, beta-type 2 / %s | median wall per fit | q90 wall | max wall | median billed CPU-h per fit | billed CPU-h (sacct) |", f1(nexp, 0), f1(nb, 0), f1(nb, 0)),
  "|---|---|---|---|---|---|---|---|---|---|---|---|")
for (i in seq_len(nrow(T))) with(T[i, ], L <<- c(L, sprintf("| %s | %d | %d | %s | %s | %s | %s | %s | %s | %s | %s | %s |", lab[method], n, p, f1(fits, 0),
  f1(exact, 0), f1(exact_bt1, 0), f1(exact_bt2, 0), hm(wall_med_s), hm(wall_q90_s), hm(wall_max_s), f1(billed_med_per_fit_h, 3), f1(billed_recorded_h))))
for (m in c("smcbvs", "asi")) { X <- T[T$method == m, ]; R <- rec[rec$method == m, ]; S <- sa[sa$method == m, ]
  L <- c(L, sprintf("| **%s, all** | | | %s | **%s** | %s | %s | **%s** | %s | %s | **%s** | **%s** |", lab[m], f1(sum(X$fits), 0), f1(sum(X$exact), 0),
    f1(sum(X$exact_bt1), 0), f1(sum(X$exact_bt2), 0), hm(median(R$wall, na.rm = TRUE)), hm(quantile(R$wall, 0.9, na.rm = TRUE)),
    hm(max(R$wall, na.rm = TRUE)), f1(if (nrow(S)) median(S$bh) else NA, 3), f1(sum(X$billed_recorded_h)))) }
L <- c(L, "",
  "## Definitions",
  "- **Wall per fit** is `wall_sec_harness` from each record: harness wall time on 1 core, including data generation and diagnostics. Nodes are heterogeneous (commons/scavenge), so the times carry hardware noise.",
  "- **Billed CPU-h** is sacct `CPUTimeRAW` = AllocCPUS × Elapsed. Slurm bills each 1-core task as 2 CPUs. Every S2 task runs one fit (tasks = fits per class), so a task's billed hours are that fit's billed cost, including R start-up.",
  sprintf("- **Partition records:** SMC-BVS `sacct_s2b{1,2,3}.tsv` (%s tasks), ASI `sacct_asi_s2b{1,2,3}.tsv` (%s tasks).%s",
    f1(sum(sa$method == "smcbvs"), 0), f1(sum(sa$method == "asi"), 0), if (length(miss)) paste0(" **Missing:** ", paste(miss, collapse = ", "), ".") else ""),
  "- **Accuracy:** exact recovery = selected model == S0 (SMC-BVS: MPM; ASI: its reported model), the record's `success`, from the same records as `../S2_comparison_final.md`. Beta-type 1 and 2 are Hastie et al. (2020) §3.1; 30 settings per (n, beta-type).")
if (length(notes)) L <- c(L, paste0("- **Fits per task:** ", paste(notes, collapse = "; "), "."))
writeLines(L, file.path(OUT, "runtime_S2_smcbvs_asi.md"))
cat(L, sep = "\n")
