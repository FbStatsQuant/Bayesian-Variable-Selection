# Batch-1 report numbers (read-only; inputs copied into this dir).
d <- commandArgs(TRUE)[1]; setwd(d)
secs <- function(x) vapply(x, function(t) {
  if (is.na(t) || t == "") return(NA_real_)
  dd <- 0; if (grepl("-", t)) { dd <- as.numeric(sub("-.*", "", t)); t <- sub(".*-", "", t) }
  p <- as.numeric(strsplit(t, ":")[[1]]); if (length(p) == 2) p <- c(0, p)
  dd * 86400 + p[1] * 3600 + p[2] * 60 + p[3] }, 0, USE.NAMES = FALSE)
kb <- function(x) { u <- sub("^[0-9.]+", "", x); v <- as.numeric(sub("[KMG]$", "", x)); v * c(K = 1, M = 1024, G = 1024^2)[u] }
sx <- read.delim("sacct_x.txt", sep = "|", header = FALSE, col.names = c("JobID", "JobName", "State", "Exit", "Elapsed", "ElapsedRaw",
  "AllocCPUS", "CPUTimeRAW", "TotalCPU", "Node", "Start", "End"), colClasses = "character")
sa <- read.delim("sacct_all.txt", sep = "|", header = FALSE, col.names = c("JobID", "State", "Exit", "ElapsedRaw", "MaxRSS", "TotalCPU", "AveCPU"), colClasses = "character")
sb <- sa[grepl("\\.batch$", sa$JobID), ]
sx$task_id <- as.integer(sub("^[0-9]+_", "", sx$JobID)); sb$task_id <- as.integer(sub("^[0-9]+_([0-9]+)\\.batch$", "\\1", sb$JobID))
sx$el <- as.numeric(sx$ElapsedRaw); sx$alloc <- as.numeric(sx$AllocCPUS); sx$billed_s <- as.numeric(sx$CPUTimeRAW)
sb$rss_gb <- kb(sb$MaxRSS) / 1024^2; sb$cpu_s <- secs(sb$TotalCPU)
nd <- read.delim("nodes.tsv", header = FALSE, col.names = c("task_id", "setting", "rep", "node", "cpu", "rc"))
nd$cpu <- ifelse(grepl("8468", nd$cpu), "Plat8468", ifelse(grepl("6230", nd$cpu), "Gold6230", nd$cpu))
ck <- read.delim("check_b1.tsv")
x <- merge(merge(merge(ck, sx[c("task_id", "State", "Exit", "el", "alloc", "billed_s")], by = "task_id"),
                 sb[c("task_id", "rss_gb", "cpu_s")], by = "task_id", all.x = TRUE), nd[c("task_id", "node", "cpu")], by = "task_id")
stopifnot(nrow(x) == 400)
q <- function(v, p) unname(quantile(v, p, na.rm = TRUE))
cls <- function(g) data.frame(tasks = nrow(g), ok = sum(g$status == "ok"), failed = sum(g$status != "ok"),
  slurm_bad = sum(g$State != "COMPLETED"), el_med_h = round(q(g$el, .5) / 3600, 2), el_p90_h = round(q(g$el, .9) / 3600, 2),
  el_max_h = round(max(g$el) / 3600, 2), rss_med_gb = round(q(g$rss_gb, .5), 2), rss_max_gb = round(max(g$rss_gb, na.rm = TRUE), 2),
  billed_cpu_h = round(sum(g$billed_s) / 3600, 1), core_h = round(sum(g$el) / 3600, 1), cpu_time_h = round(sum(g$cpu_s, na.rm = TRUE) / 3600, 1),
  eflag = sum(g$checks_passed_final %in% FALSE), escalated = sum(g$escalated %in% TRUE), success = sum(g$success %in% TRUE),
  n_gold = sum(g$cpu == "Gold6230"))
cat("== per class (billed = Elapsed x AllocCPUS (2/task); core_h = Elapsed x 1; cpu_time = .batch TotalCPU)\n")
C <- do.call(rbind, c(lapply(split(x, x$class), cls), list(ALL = cls(x)))); print(C)
cat("\n== per setting\n")
P <- do.call(rbind, lapply(split(x, x$setting), cls)); print(P[c("tasks", "ok", "failed", "el_med_h", "el_p90_h", "el_max_h", "rss_max_gb", "billed_cpu_h", "eflag", "escalated", "success", "n_gold")])
cat("\n== E-flags (engine checks_passed_final FALSE) among ok fits\n")
okx <- x[x$status == "ok", ]; print(okx[okx$checks_passed_final %in% FALSE, c("setting", "rep", "E1", "E2", "E3", "low_empirical_ESS", "escalated", "cpu")])
cat(sprintf("rate: %d / %d = %.2f%%\n", sum(okx$checks_passed_final %in% FALSE), nrow(okx), 100 * mean(okx$checks_passed_final %in% FALSE)))
cat("\n== CPU type split (ok fits): runtime by setting x cpu x escalated (h: median / max / n)\n")
f <- function(v) sprintf("%.2f/%.2f/n%d", median(v) / 3600, max(v) / 3600, length(v))
okx$grp <- paste(okx$cpu, ifelse(okx$escalated %in% TRUE, "esc", "t0"))
print(tapply(okx$el, list(okx$setting, okx$grp), f))
cat("\n== timeouts\n"); to <- x[x$status != "ok", ]; print(to[c("setting", "rep", "task_id", "State", "Exit", "el", "cpu", "node", "rss_gb")])
cat("\n== Gold/Platinum ratio of median runtime, tier-0 ok fits, per setting (p=5000 and p=500)\n")
for (s in sort(unique(okx$setting))) { a <- okx[okx$setting == s & !(okx$escalated %in% TRUE), ]
  g <- a$el[a$cpu == "Gold6230"]; p <- a$el[a$cpu == "Plat8468"]
  if (length(g) && length(p)) cat(sprintf("%s gold med %.0f (n%d)  plat med %.0f (n%d)  ratio %.2f\n", s, median(g), length(g), median(p), length(p), median(g) / median(p))) }
cat("\n== slowest ok S1_16 / S1_08 / S1_15 fits\n")
for (s in c("S1_16", "S1_08", "S1_15")) { a <- okx[okx$setting == s, ]; a <- a[order(-a$el), ][1:6, ]; print(a[c("setting", "rep", "el", "cpu", "escalated", "N", "tier", "success")]) }
cat("\n== Gold fits in S1_16 / S1_08 / S1_15 (all statuses)\n")
for (s in c("S1_16", "S1_08", "S1_15")) { a <- x[x$setting == s, ]; cat(s, ": gold", sum(a$cpu == "Gold6230"), "of", nrow(a), "; gold ok", sum(a$cpu == "Gold6230" & a$status == "ok"),
  "; gold timeouts", sum(a$cpu == "Gold6230" & a$status != "ok"), "; plat timeouts", sum(a$cpu == "Plat8468" & a$status != "ok"), "\n")
  print(a[a$cpu == "Gold6230", c("rep", "status", "el", "escalated")]) }
cat("\n== speed: NOTS rep 1 vs Owls smoke rep 1 (same data seed)\n")
ow <- c(S1_03 = 298.793, S1_07 = 18647.298, S1_11 = 214.808, S1_15 = 11215.011)
for (s in names(ow)) { r <- x[x$setting == s & x$rep == 1, ]; cat(sprintf("%s rep1 NOTS %.0f s (%s, runtime_sec %.0f, esc %s)  Owls %.0f s  factor %.2f\n", s, r$el, r$cpu, r$runtime_sec, r$escalated, ow[s], ow[s] / r$runtime_sec)) }
write.table(x, "b1_joined.tsv", sep = "\t", quote = FALSE, row.names = FALSE)
