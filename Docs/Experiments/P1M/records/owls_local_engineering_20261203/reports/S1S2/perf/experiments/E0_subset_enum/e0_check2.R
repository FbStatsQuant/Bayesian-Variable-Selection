# e0_check2.R -- full-enumeration cross-check: ALL 2^s0 subsets scored by the engine's v3_score vs the enumeration in e0_lib.R
# (cached enumeration rows in results.tsv), on 3 datasets (reps 101). Reports max |dF|, and agreement of best subset / rank / gap.
OUT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/E0_subset_enum"
H <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
source(file.path(H, "harness/generate.R")); source(file.path(OUT, "e0_lib.R"))
suppressPackageStartupMessages(library(Rcpp)); source("/home/fb31/Bayesian-Variable-Selection/_local/engineering/ext/smcbvs_core@7100bb3b/v3.R")
tab <- read_settings(file.path(H, "specs/settings.tsv")); RES <- read.delim(file.path(OUT, "results.tsv"), colClasses = c(best_support = "character"))
out <- list()
for (sid in c("S1_03", "S2_055", "S2_078")) {
  d <- gen_data(tab[tab$setting_id == sid, ], 101L); S0 <- d$support; s <- length(S0)
  pre <- v3_preprocess(d$X, d$y, dup_components = FALSE); ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
  masks <- 0:(2^s - 1); eF <- numeric(length(masks)); em <- eF; sz <- eF
  for (i in seq_along(masks)) { idx <- mask_to_idx(masks[i], s); r <- v3_score(ctx, S0[idx]); eF[i] <- r$F; em[i] <- r$log_m; sz[i] <- length(idx) }
  rr <- RES[RES$setting_id == sid & RES$rep == 101 & RES$prior == "BB1p", ]
  best <- which.max(eF)   # first max = smallest mask, not lexicographic; compare value and size only
  en <- enumerate_dataset(d$X, d$y, S0); lp <- log_prior_k(nrow(d$X), ncol(d$X))$logprior; myF <- lp[en$sizes + 1] + en$logm
  out[[sid]] <- data.frame(setting = sid, n_subsets = length(masks), max_abs_dF_all_subsets = max(abs(myF - eF)), max_abs_dlogm = max(abs(en$logm - em)),
    engine_gap = eF[2^s] - max(eF), table_gap = rr$gap, engine_rank = 1 + sum(eF > eF[2^s]), table_rank = rr$rank_S0)
}
R <- do.call(rbind, out); print(R); write.table(R, file.path(OUT, "scorer_check_full_enum.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
