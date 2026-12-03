.libPaths(c("/home/fb31/Bayesian-Variable-Selection/_local/engineering/Rlib", .libPaths()))
H <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
source(file.path(H, "harness/generate.R")); suppressMessages(library(susieR))
st <- read_settings(file.path(H, "specs/settings.tsv"))
out <- do.call(rbind, lapply(c("S2_070", "S2_010"), function(sid) do.call(rbind, lapply(1:20, function(rp) {
  d <- gen_data(st[st$setting_id == sid, ], rp); X <- scale(d$X); y <- as.numeric(scale(d$y, scale = FALSE))
  f0 <- susie(X, y, L = 20)
  fo <- susie(X, y, L = 20, residual_variance = d$sigma2, estimate_residual_variance = FALSE)
  # warm start: oracle fit as init, then free sigma2 (does the better optimum survive estimation?)
  fw <- susie(X, y, L = 20, s_init = fo)
  fem <- suppressWarnings(susie(X, y, L = 20, estimate_prior_method = "EM"))
  ex <- function(f) setequal(which(f$pip > 0.5), d$support)
  data.frame(setting = sid, rep = rp, elbo_default = tail(f0$elbo, 1), elbo_oracle_fixed = tail(fo$elbo, 1), elbo_warm_free = tail(fw$elbo, 1),
             exact_default = ex(f0), exact_warm_free = ex(fw), sigma2_warm_ratio = fw$sigma2 / d$sigma2, exact_EM = ex(fem)) }))))
cat("reps where the warm-started free fit has a higher ELBO than the default fit:\n"); print(tapply(out$elbo_warm_free > out$elbo_default + 1e-6, out$setting, sum))
print(aggregate(cbind(elbo_default, elbo_warm_free, exact_default, exact_warm_free, sigma2_warm_ratio, exact_EM) ~ setting, out, mean), digits = 4)
