# e0_check.R -- scorer check vs the engine's own v3_score (deployed core copy ext/smcbvs_core@7100bb3b; scorer files are
# byte-identical to the P1M worktree core). Run: Rscript e0_check.R
args <- commandArgs(TRUE); OUT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/E0_subset_enum"
H <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
source(file.path(H, "harness/generate.R")); source(file.path(OUT, "e0_lib.R"))
CORE <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/ext/smcbvs_core@7100bb3b"
suppressPackageStartupMessages(library(Rcpp)); source(file.path(CORE, "v3.R"))
tab <- read_settings(file.path(H, "specs/settings.tsv"))
picks <- list(c("S1_01", 101), c("S2_", 101))
sel <- c("S1_03", tab$setting_id[tab$suite == 2 & tab$n == 50 & tab$beta_type == "2" & tab$rho == 0.7][5],
         tab$setting_id[tab$suite == 2 & tab$n == 100 & tab$beta_type == "1" & tab$rho == 0.35][8])
set.seed(1)
res <- list()
for (sid in sel) {
  row <- tab[tab$setting_id == sid, ]; d <- gen_data(row, 101L); S0 <- d$support
  pre <- v3_preprocess(d$X, d$y, dup_components = FALSE)
  ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
  # standardisation agreement on the support columns
  mine <- support_stats(d$X, d$y, S0)
  dx <- max(abs(mine$Xs - pre$X[, S0])); dy <- max(abs(mine$ys - pre$y))
  n <- nrow(d$X); p <- ncol(d$X); cn <- logm_consts(n)
  lp <- log_prior_k(n, p)$logprior; lpb <- log_prior_k(n, p, b = p)$logprior   # engine form vs generic beta form with b = p
  sub <- list(integer(0), seq_along(S0), 1L, length(S0), c(1L, 3L), sample(seq_along(S0), 3), sample(seq_along(S0), 5),
              sample(seq_along(S0), length(S0) - 1), sample(seq_along(S0), 2), seq(2, length(S0), 2))
  for (idx in sub) {
    e <- if (length(idx)) v3_score(ctx, S0[idx]) else v3_score(ctx, integer(0))
    r <- logm_subset(mine, idx, cn); k <- length(idx)
    res[[length(res) + 1]] <- data.frame(setting = sid, size = k, eng_logm = e$log_m, my_logm = r$logm,
      d_logm = abs(e$log_m - r$logm), d_F = abs(e$F - (lp[k + 1] + r$logm)), d_logprior = abs(e$log_prior - lp[k + 1]),
      d_logprior_betaform = abs(e$log_prior - lpb[k + 1]), d_Q = abs(e$Q - r$Q), d_stdX = dx, d_stdy = dy, route = e$route)
  }
  # normalisation of the BB(1,p/4) prior: sum_k C(p,k) varpi(k) = 1 (long-double-free check through lgamma)
  lp4 <- log_prior_k(n, p, b = p / 4); cat(sid, "BB(1,p/4) norm check:", lse(lchoose_d(p, 0:lp4$K) + lp4$logprior), "(log, expect 0);",
      "BB(1,p) engine norm:", lse(lchoose_d(p, 0:lp4$K) + lp)," K=", lp4$K, " engine log_W_K=", ctx$log_W_K, " mine=", log_prior_k(n, p)$logWK, "\n")
}
R <- do.call(rbind, res)
write.table(R, file.path(OUT, "scorer_check.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
print(R[, c("setting", "size", "d_logm", "d_F", "d_logprior", "d_logprior_betaform", "d_Q", "d_stdX", "d_stdy", "route")])
cat("MAX abs diff: logm", max(R$d_logm), " F", max(R$d_F), " logprior", max(R$d_logprior), " logprior(beta form b=p)", max(R$d_logprior_betaform),
    " std X", max(R$d_stdX), " std y", max(R$d_stdy), "\n")
# data regeneration vs stored md5 (reps <= 100 only; reps 101+ have no stored record)
for (sid in c("S1_01", "S2_001", "S2_070")) {
  jf <- file.path("/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs", sid, "rep_001.json")
  if (!file.exists(jf)) { cat(sid, "no json\n"); next }
  row <- tab[tab$setting_id == sid, ]; d <- gen_data(row, 1L)
  cat(sid, "data_md5 regen:", digest::digest(list(d$X, d$y), algo = "md5"), " stored:", jsonlite::fromJSON(jf)$data_md5, "\n")
}
