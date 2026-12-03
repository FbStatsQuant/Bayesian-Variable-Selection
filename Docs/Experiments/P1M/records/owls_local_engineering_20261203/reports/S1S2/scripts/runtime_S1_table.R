#!/usr/bin/env Rscript
# runtime_S1_table.R -- S1 runtime next to accuracy: SMC-BVS vs ASI by (n, p). Read-only on inputs.
# Wall time per fit comes from the records (wall_sec_harness = harness wall incl. data generation; runtime_sec = method only).
# Billed CPU-h comes from the Slurm partition records (sacct CPUTimeRAW = AllocCPUS x Elapsed; S1 runs 1 fit per task, 2 CPUs billed).
suppressPackageStartupMessages(library(jsonlite))
ENG <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
RUNS <- file.path(ENG, "runs/S1S2"); SAC <- file.path(RUNS, "_logs/sacct"); OUT <- file.path(ENG, "reports/S1S2/final")
st <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv")
st <- st[grepl("^S1_", st$setting_id), ]
rec <- do.call(rbind, lapply(c("smcbvs", "asi"), function(m) do.call(rbind, lapply(st$setting_id, function(s) {
  do.call(rbind, lapply(1:100, function(r) { d <- fromJSON(file.path(RUNS, m, s, sprintf("rep_%03d.json", r)))
    data.frame(method = m, setting_id = s, rep = r, status = d$status, success = isTRUE(d$success),
               wall = d$wall_sec_harness, rt = d$runtime_sec) })) }))))
rec <- merge(rec, st[, c("setting_id", "n", "p", "snr")])
rd <- function(f) { x <- read.delim(file.path(SAC, f)); x$method <- if (grepl("asi", f)) "asi" else "smcbvs"; x$batch <- sub("^sacct_(.*)\\.tsv$", "\\1", f)
  x$p <- as.integer(sub(".*_P([0-9]+)N.*", "\\1", x$JobName)); x$n <- as.integer(sub(".*N([0-9]+)$", "\\1", x$JobName)); x }
sa <- do.call(rbind, lapply(c(sprintf("sacct_asi_s1b%d.tsv", 1:3), "sacct_b1r.tsv", sprintf("sacct_b%d.tsv", 2:4)), rd))
sa$bh <- sa$CPUTimeRAW / 3600
TOT <- c(smcbvs = 4110, asi = 4703)   # billed totals of the final deliverable (S1 README / ASI results); SMC includes batch 1 (no sacct record)
rows <- list()
for (m in c("smcbvs", "asi")) for (np in split(unique(st[, c("n", "p")]), seq_len(4))) {
  R <- rec[rec$method == m & rec$n == np$n & rec$p == np$p, ]; S <- sa[sa$method == m & sa$n == np$n & sa$p == np$p, ]
  Sfit <- S[S$batch != "b1r", ]                                    # first-attempt tasks, 1 fit each
  rows[[length(rows) + 1]] <- data.frame(method = m, n = np$n, p = np$p, fits = nrow(R),
    exact = sum(R$success), exact_snr23 = sum(R$success[R$snr >= 2]),
    wall_med_s = median(R$wall), wall_q90_s = unname(quantile(R$wall, 0.9)), wall_max_s = max(R$wall),
    method_rt_med_s = median(R$rt), fit_core_h = sum(R$wall) / 3600,
    sacct_tasks = nrow(Sfit), billed_med_per_fit_h = median(Sfit$bh), billed_recorded_h = sum(S$bh),
    billed_est_400_h = mean(Sfit$bh) * nrow(R) + sum(S$bh[S$batch == "b1r"]))
}
T <- do.call(rbind, rows)
write.table(T, file.path(OUT, "runtime_S1_smcbvs_asi.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
f1 <- function(x, d = 1) formatC(x, format = "f", digits = d, big.mark = ",")
hm <- function(s) ifelse(s < 60, sprintf("%.0f s", s), ifelse(s < 3600, sprintf("%.1f min", s / 60), sprintf("%.2f h", s / 3600)))
lab <- c(smcbvs = "SMC-BVS", asi = "ASI")
L <- c("# S1 runtime next to accuracy: SMC-BVS vs ASI (final, reps 1–100)", "",
  sprintf("Built %s UTC by `reports/S1S2/scripts/runtime_S1_table.R` from the records and the Slurm partition records.", format(Sys.time(), "%Y-%m-%d %H:%M", tz = "UTC")), "",
  "| method | n | p | exact / 400 | exact at SNR 2–3 / 200 | median wall per fit | q90 wall | max wall | median billed CPU-h per fit | billed CPU-h for 400 fits |",
  "|---|---|---|---|---|---|---|---|---|---|")
for (i in seq_len(nrow(T))) with(T[i, ], L <<- c(L, sprintf("| %s | %d | %d | %d | %d | %s | %s | %s | %s | %s%s |", lab[method], n, p, exact, exact_snr23,
  hm(wall_med_s), hm(wall_q90_s), hm(wall_max_s), f1(billed_med_per_fit_h, 3), f1(billed_est_400_h), if (method == "smcbvs") "*" else "")))
for (m in c("smcbvs", "asi")) { X <- T[T$method == m, ]; R <- rec[rec$method == m, ]
  L <- c(L, sprintf("| **%s, all** | | | **%d** | **%d** | **%s** | %s | %s | %s | **%s** (billed total %s) |", lab[m], sum(X$exact), sum(X$exact_snr23),
    hm(median(R$wall)), hm(quantile(R$wall, 0.9)), hm(max(R$wall)), f1(median(sa$bh[sa$method == m & sa$batch != "b1r"]), 3), f1(sum(X$billed_est_400_h)), f1(TOT[m], 0))) }
L <- c(L, "",
  "## Definitions",
  "- **Wall per fit** is `wall_sec_harness` from each record: harness wall time, including data generation and diagnostics, on 1 core. Nodes are heterogeneous (commons/scavenge), so the times carry hardware noise.",
  "- **Billed CPU-h** is sacct `CPUTimeRAW` = AllocCPUS × Elapsed. Slurm bills each 1-core task as 2 CPUs. S1 runs one fit per task, so a task's billed hours are that fit's billed cost, including R start-up and queue-side overhead.",
  "- **ASI:** all 1,600 tasks have sacct records (batches s1b1–s1b3). The 400-fit column is the exact sum, and the total equals the 4,703 billed CPU-h.",
  sprintf("- **SMC-BVS (\\*):** batch 1 (400 fits, the first attempt) predates the partition recorder, so it has no sacct record. The 400-fit column is the mean billed cost per fit over b2–b4 (300 recorded fits per (n, p)) × 400, plus the b1r reruns of batch 1's 10 timed-out fits. This estimate sums to %s billed CPU-h. The deliverable's total of 4,110 is the actual billed cost: b2–b4 + b1r from sacct, plus batch 1 at about 1,172 billed CPU-h, which includes the 10 attempts that hit the 24 h limit (2 CPUs × 24 h × 10 = 480).",
          f1(sum(T$billed_est_400_h[T$method == "smcbvs"]))),
  "- **Accuracy:** exact recovery = selected model == S0 (SMC-BVS: MPM; ASI: its reported model), from the same records as `../S1_comparison_final.md`.")
writeLines(L, file.path(OUT, "runtime_S1_smcbvs_asi.md"))
cat(L, sep = "\n")
