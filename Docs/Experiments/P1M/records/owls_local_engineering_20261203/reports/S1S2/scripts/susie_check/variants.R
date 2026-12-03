.libPaths(c("/home/fb31/Bayesian-Variable-Selection/_local/engineering/Rlib", .libPaths()))
H <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
source(file.path(H, "harness/generate.R")); suppressMessages(library(susieR))
st <- read_settings(file.path(H, "specs/settings.tsv"))
args <- commandArgs(TRUE); sids <- strsplit(args[1], ",")[[1]]; R <- as.integer(args[2])
V <- list(default_L20 = function(X, y, d) susie(X, y, L = 20),
          default_L10 = function(X, y, d) susie(X, y),
          refine_L20 = function(X, y, d) susie(X, y, L = 20, refine = TRUE),
          fixedV01_L20 = function(X, y, d) susie(X, y, L = 20, estimate_prior_variance = FALSE, scaled_prior_variance = 0.1),
          oracle_sigma2 = function(X, y, d) susie(X, y, L = 20, residual_variance = d$sigma2, estimate_residual_variance = FALSE))
res <- do.call(rbind, lapply(sids, function(sid) do.call(rbind, lapply(seq_len(R), function(rp) {
  d <- gen_data(st[st$setting_id == sid, ], rp); X <- scale(d$X); y <- as.numeric(scale(d$y, scale = FALSE))
  do.call(rbind, lapply(names(V), function(v) { f <- suppressWarnings(V[[v]](X, y, d)); sel <- which(f$pip > 0.5)
    cs <- f$sets$cs; top <- if (length(cs)) sapply(cs, function(s) s[which.max(f$pip[s])]) else integer(0)
    data.frame(setting = sid, rep = rp, variant = v, nsel = length(sel), TP = sum(sel %in% d$support), FP = sum(!sel %in% d$support),
               exact = setequal(sel, d$support), exact_cs = setequal(top, d$support), ncs = length(cs), nV = sum(f$V > 0), sigma2_ratio = f$sigma2 / d$sigma2, elbo = tail(f$elbo, 1)) }))
}))))
agg <- aggregate(cbind(exact, exact_cs, TP, FP, ncs, nV, sigma2_ratio, elbo) ~ setting + variant, res, mean)
print(agg[order(agg$setting, agg$variant), ], digits = 3, row.names = FALSE)
