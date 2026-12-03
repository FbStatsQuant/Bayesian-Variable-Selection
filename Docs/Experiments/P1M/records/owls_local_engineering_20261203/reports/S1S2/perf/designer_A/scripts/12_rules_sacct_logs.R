# 12_rules_sacct_logs.R -- (a) SMC-BVS selection rules by feasible regime against BAS and ASI; (b) sacct partition records:
# states, billed CPU-h, memory, CPU models; SMC-BVS fit time by CPU model; (c) theory-check cache inventory.  usage: Rscript 12_rules_sacct_logs.R <D>
options(width = 230); D <- commandArgs(TRUE)[1]; E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
S <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv")[, c("setting_id", "suite", "n", "p", "s0", "rho", "snr", "nu", "beta_type")]
reg <- function(d) with(d, ifelse(suite == 1, ifelse(snr >= 2, "S1 SNR2-3", ifelse(snr == 1, "S1 SNR1", "S1 SNR0.5")),
  ifelse(nu < 1, "S2 nu<=0.71", ifelse(nu < 3, "S2 nu1.22-2.07", paste0("S2 nu", nu, ifelse(beta_type == 2 & rho > 0, " bt2 rho>0", " bt1|rho0"))))))
sink(file.path(D, "out/12_rules_sacct.txt"), split = TRUE)
R <- merge(read.delim(file.path(D, "out/rules_per_fit.tsv")), S); R$reg <- reg(R); R$FN <- R$s0 - R$TP; R$ham <- R$FP + R$FN; R$exact <- R$ham == 0
R$F1 <- ifelse(2 * R$TP + R$FP + R$FN > 0, 2 * R$TP / (2 * R$TP + R$FP + R$FN), 0)
L <- read.delim(file.path(D, "out/listpip_per_fit.tsv")); cat("listpip cols:", names(L), "\n")
A <- merge(read.delim(file.path(D, "out/all_methods_records.tsv"), quote = ""), S); A <- A[A$status == "ok" & A$method %in% c("bas_mc3", "asi"), ]; A$reg <- reg(A)
A$ham <- A$FP + A$FN; A$exact <- A$ham == 0; A$F1 <- ifelse(2 * A$TP + A$FP + A$FN > 0, 2 * A$TP / (2 * A$TP + A$FP + A$FN), 0); A$rule <- A$method
Z <- rbind(R[, c("rule", "reg", "rep", "exact", "ham", "F1", "TP", "FP")], A[, c("rule", "reg", "rep", "exact", "ham", "F1", "TP", "FP")])
cat("== (a) SMC-BVS rules vs BAS (reps 1-100) and ASI (S1 1-100, S2 1-25), by regime: exact count, mean Hamming, F1, TP, FP\n")
for (r in c("S1 SNR1", "S1 SNR2-3", "S2 nu1.22-2.07", "S2 nu3.52 bt1|rho0", "S2 nu3.52 bt2 rho>0", "S2 nu6 bt1|rho0", "S2 nu6 bt2 rho>0")) { d <- Z[Z$reg == r & Z$rule %in% c("pip>0.5", "hpm", "pip>0.4", "pip>0.3", "pip>0.2", "pip>0.1", "hpm_or_mpm", "bas_mc3", "asi"), ]
  g <- aggregate(cbind(fits = 1, exact) ~ rule, d, sum); g <- merge(g, aggregate(cbind(ham, F1, TP, FP) ~ rule, d, function(z) round(mean(z), 3))); cat(r, "\n"); print(g[order(g$ham), ], row.names = FALSE) }
# ---------------- (b) sacct
fs <- list.files(file.path(E, "runs/S1S2/_logs/sacct"), "\\.tsv$", full.names = TRUE)
Q <- do.call(rbind, lapply(fs, function(f) { x <- tryCatch(read.delim(f, quote = "", colClasses = "character"), error = function(e) NULL); if (is.null(x) || !nrow(x)) return(NULL)
  x$batch <- sub("^sacct_|\\.tsv$", "", basename(f)); x[, intersect(c("batch", "JobID", "task", "JobName", "NodeList", "ElapsedRaw", "State", "AllocCPUS", "CPUTimeRAW", "MaxRSS", "CPU_model"), names(x))] }))
Q$el <- as.numeric(Q$ElapsedRaw); Q$cpu <- as.numeric(Q$CPUTimeRAW); Q$rss <- as.numeric(sub("K$", "", Q$MaxRSS)) / 1048576; Q$st <- sub(" .*", "", Q$State)
cat("\n== (b) sacct partition records: rows per batch, states, billed CPU-h (CPUTimeRAW), elapsed h, max RSS GB\n")
g <- aggregate(cbind(rows = 1, billed_h = cpu / 3600, elapsed_h = el / 3600) ~ batch, Q, function(z) round(sum(z), 1)); g$maxRSS_GB <- round(tapply(Q$rss, Q$batch, max, na.rm = TRUE)[g$batch], 2)
g$states <- vapply(g$batch, function(b) { t <- table(Q$st[Q$batch == b]); paste(names(t), t, collapse = " ") }, ""); print(g, row.names = FALSE)
cat("\nnote: files named *all / *m may repeat tasks of the same batch; totals over files are not a billing total\n")
cat("\n-- CPU models (all rows)\n"); print(sort(table(Q$CPU_model), decreasing = TRUE))
# SMC-BVS fit time by CPU model: host -> model from sacct NodeList
nm <- unique(Q[, c("NodeList", "CPU_model")]); nm <- nm[!duplicated(nm$NodeList), ]
J <- merge(merge(read.delim(file.path(D, "out/all_methods_records.tsv"), quote = ""), S), nm, by.x = "host", by.y = "NodeList", all.x = TRUE)
J <- J[J$method == "smcbvs", ]; J$cls <- ifelse(J$suite == 1, paste0("S1 p", J$p, " SNR", J$snr), paste0("S2 n", J$n, ifelse(J$nu > 3, " nu>=3.52", " nu<3")))
cat("\n-- SMC-BVS median fit time (s) by CPU model, classes with at least two models\n")
g <- aggregate(runtime_sec ~ cls + CPU_model, J, function(z) paste0(round(median(z)), " (", length(z), ")")); print(reshape(g, idvar = "cls", timevar = "CPU_model", direction = "wide"), row.names = FALSE)
cat("hosts without a CPU model:", sum(is.na(J$CPU_model)), "\n")
# ---------------- (c) theory checks cache
cat("\n== (c) theory_checks cache\n"); for (f in list.files(file.path(E, "reports/S1S2/theory_checks/cache"), "rds$", full.names = TRUE)) { x <- readRDS(f); cat(basename(f), ":", class(x), if (is.data.frame(x)) paste(dim(x), collapse = " x ") else length(x), "\n"); if (is.data.frame(x)) print(names(x)) else print(utils::head(names(x), 40)) }
sink()
