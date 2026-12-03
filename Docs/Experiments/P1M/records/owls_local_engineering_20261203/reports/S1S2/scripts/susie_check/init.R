.libPaths(c("/home/fb31/Bayesian-Variable-Selection/_local/engineering/Rlib", .libPaths()))
H <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
source(file.path(H, "harness/generate.R")); suppressMessages({ library(susieR); library(glmnet) })
st <- read_settings(file.path(H, "specs/settings.tsv"))
out <- do.call(rbind, lapply(c("S2_070", "S2_010", "S2_040", "S2_100"), function(sid) do.call(rbind, lapply(1:20, function(rp) {
  d <- gen_data(st[st$setting_id == sid, ], rp); X <- scale(d$X); y <- as.numeric(scale(d$y, scale = FALSE))
  f0 <- susie(X, y, L = 20)
  set.seed(rp); cv <- cv.glmnet(X, y); b <- as.numeric(coef(cv, s = "lambda.min"))[-1]; nz <- which(b != 0)
  nz <- nz[order(-abs(b[nz]))][seq_len(min(length(nz), 20))]
  fl <- if (length(nz)) suppressMessages(susie(X, y, L = 20, s_init = susie_init_coef(nz, b[nz], ncol(X)))) else f0
  ex <- function(f) setequal(which(f$pip > 0.5), d$support); tp <- function(f) sum(which(f$pip > 0.5) %in% d$support); fp <- function(f) sum(!which(f$pip > 0.5) %in% d$support)
  data.frame(setting = sid, exact_default = ex(f0), exact_lassoinit = ex(fl), TP_default = tp(f0), TP_lassoinit = tp(fl), FP_default = fp(f0), FP_lassoinit = fp(fl),
             elbo_gain = tail(fl$elbo, 1) - tail(f0$elbo, 1)) }))))
print(aggregate(. ~ setting, out, mean), digits = 3)
cat("reps with higher ELBO under lasso init:", tapply(out$elbo_gain > 1e-6, out$setting, sum), "\n")
