# picks the verification fits from the stored campaign records (shortest runtime_sec per stratum); writes cases.tsv
d <- readRDS("/tmp/claude-71711/scr/survey.rds")
pick <- function(x) x[which.min(x$rt), ][1, ]
out <- list()
# S2, non-escalated, n in {50,100}, nu x beta_type
for (n in c(50, 100)) for (nu in c(0.05, 0.14, 0.42, 1.22, 3.52)) for (bt in c(1, 2)) {
  x <- d[d$suite == 2 & d$n == n & d$nu == nu & d$beta_type == bt & !d$esc, ]
  if (nrow(x)) out[[length(out) + 1]] <- cbind(pick(x), group = "S2_nonesc")
}
# escalated: S1 p=500 (3 shortest) + S2 (3 shortest)
e1 <- d[d$esc & d$suite == 1, ]; e1 <- e1[order(e1$rt), ][1:3, ]
e2 <- d[d$esc & d$suite == 2, ]; e2 <- e2[order(e2$rt), ][1:3, ]
for (i in seq_len(3)) { out[[length(out) + 1]] <- cbind(e1[i, ], group = "S1_escalated"); out[[length(out) + 1]] <- cbind(e2[i, ], group = "S2_escalated") }
# S1 p=500 SNR >= 2 (n = 500 and 1000; the p = 5000 settings take hours and are skipped)
for (s in c("S1_03", "S1_04", "S1_11", "S1_12")) out[[length(out) + 1]] <- cbind(pick(d[d$setting == s, ]), group = "S1_snr_ge2")
cs <- do.call(rbind, out)
cs <- cs[, c("group", "setting", "rep", "n", "p", "nu", "beta_type", "snr", "esc", "tier", "rt")]
names(cs)[ncol(cs)] <- "stored_runtime_sec"
cs <- cs[order(-cs$stored_runtime_sec), ]
write.table(cs, "cases.tsv", sep = "\t", quote = FALSE, row.names = FALSE)
print(cs)
