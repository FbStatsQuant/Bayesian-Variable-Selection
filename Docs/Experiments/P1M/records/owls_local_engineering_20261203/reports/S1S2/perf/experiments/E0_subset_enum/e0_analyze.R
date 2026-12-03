OUT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/E0_subset_enum"
R <- read.delim(file.path(OUT, "results.tsv"), colClasses = c(best_support = "character", best_ll_support = "character"))
R$win <- R$rank_S0 == 1; R$win_ll <- R$rank_S0_ll == 1
R$gap_prior_part <- R$gap_logprior; R$gap_ll_part <- R$gap_loglik
stopifnot(max(abs(R$gap - (R$gap_loglik + R$gap_logprior))) < 1e-9, all(R$win == (R$gap == 0)))
agg <- function(D, by) {
  g <- interaction(D[by], drop = TRUE, lex.order = TRUE)
  do.call(rbind, lapply(split(D, g), function(d) data.frame(d[1, by, drop = FALSE], datasets = nrow(d),
    S0_rank1 = mean(d$win), med_gap = median(d$gap), med_gap_ll = median(d$gap_loglik), med_gap_prior = median(d$gap_logprior),
    med_best_size = median(d$best_size), med_rank = median(d$rank_S0), S0_rank1_ll_only = mean(d$win_ll), med_rank_ll = median(d$rank_S0_ll))))
}
T1 <- agg(R, c("group", "rho", "prior"))
T2 <- agg(R[R$suite == 2, ], c("group", "rho", "nu_pop", "prior")); T2$nu_pop <- signif(T2$nu_pop, 3)
T3 <- agg(R[R$suite == 1, ], c("group", "snr", "n", "p", "prior"))
T4 <- agg(R, c("group", "prior"))
for (nm in c("T1", "T2", "T3", "T4")) write.table(get(nm), file.path(OUT, paste0("summary_", c(T1 = "by_group_rho", T2 = "S2_by_rho_nu", T3 = "S1_by_cell", T4 = "by_group")[nm], ".tsv")), sep = "\t", quote = FALSE, row.names = FALSE)
options(width = 220, digits = 4)
fm <- function(T) { T[] <- lapply(T, function(x) if (is.numeric(x)) signif(x, 4) else x); T }
cat("== by group x rho x prior ==\n"); print(fm(T1), row.names = FALSE)
cat("== by group x prior ==\n"); print(fm(T4), row.names = FALSE)
# paired effect of BB(1,p/4) vs BB(1,p)
A <- R[R$prior == "BB1p", ]; B <- R[R$prior == "BB1p4", ]; stopifnot(all(A$setting_id == B$setting_id & A$rep == B$rep))
P <- data.frame(A[c("group", "rho")], d_gap = B$gap - A$gap, win_A = A$win, win_B = B$win, flipped_to_win = !A$win & B$win, flipped_to_lose = A$win & !B$win,
                d_rank = B$rank_S0 - A$rank_S0, size_A = A$best_size, size_B = B$best_size, dprior = B$gap_logprior - A$gap_logprior)
E <- do.call(rbind, lapply(split(P, interaction(P$group, P$rho, drop = TRUE)), function(d) data.frame(d[1, c("group", "rho")], datasets = nrow(d),
  med_d_gap = median(d$d_gap), mean_d_gap = mean(d$d_gap), win_BB1p = mean(d$win_A), win_BB1p4 = mean(d$win_B), n_to_win = sum(d$flipped_to_win),
  n_to_lose = sum(d$flipped_to_lose), med_best_size_BB1p = median(d$size_A), med_best_size_BB1p4 = median(d$size_B))))
write.table(E, file.path(OUT, "summary_prior_effect.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
cat("== paired effect BB(1,p/4) - BB(1,p) ==\n"); print(fm(E), row.names = FALSE)
cat("overall: median d_gap", median(P$d_gap), " min/max", range(P$d_gap), "; n flipped to win", sum(P$flipped_to_win), " to lose", sum(P$flipped_to_lose), " of", nrow(P), "\n")
cat("cpu: gen", sum(A$cpu_gen)/3600, " enum", sum(A$cpu_enum)/3600, " total CPU-h", sum(A$cpu_total_dataset)/3600, " max enum s", max(A$cpu_enum), "\n")
cat("nqre (non-negative Q fallback) total:", sum(A$nqre), "\n")
cat("ties:", sum(R$n_best_ties > 1), "\n")
# S2 across all rho by nu: share of S0 rank 1 for the four groups at nu bins
R$nu_bin <- ifelse(R$suite == 2, cut(R$nu_pop, c(0, 0.5, 1.5, 3, 7), labels = FALSE), NA)
