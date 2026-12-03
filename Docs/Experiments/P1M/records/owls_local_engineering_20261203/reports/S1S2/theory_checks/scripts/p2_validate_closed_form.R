#!/usr/bin/env Rscript
# Gate 2: closed-form beta_hat_S, E[sigma2|S,y] vs (i) generic explicit NIG update, (ii) brute-force numerical integration of the joint
# density (prior x likelihood) on a grid, incl. the normaliser vs the engine's log m(S). Run with thread env vars set in the shell.
TC <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/theory_checks"
source(file.path(TC, "scripts/p2_lib.R"))
CORE <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/ext/smcbvs_core@7100bb3b"
suppressPackageStartupMessages(library(Rcpp)); source(file.path(CORE, "v3.R"))
set.seed(11); n <- 40; p <- 6
Z <- matrix(rnorm(n * p), n, p); X <- Z; X[, 2] <- 0.8 * Z[, 1] + 0.6 * Z[, 2]; X[, 4] <- 0.7 * Z[, 3] + 0.7 * Z[, 4]
y <- 1.5 * X[, 1] - 1.0 * X[, 3] + 0.7 * X[, 4] + rnorm(n) * 1.2 + 3
pre <- v3_preprocess(X, y, dup_components = FALSE); ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
Xe <- pre$X; ye <- pre$y; a0 <- b0 <- 0.01
grid_check <- function(S) {
  k <- length(S); XS <- Xe[, S, drop = FALSE]; r <- v3_score(ctx, S)
  cl <- p2_post_model(Xe, ye, S, n, Q = r$Q)
  # (i) generic NIG: prior beta|s2 ~ N(0, s2 V), V = n A^{-1}; V* = (V^{-1} + G)^{-1}; m* = V* z; a* = a0+n/2; b* = b0 + (y'y - m*' V*^{-1} m*)/2
  G <- crossprod(XS); z <- drop(crossprod(XS, ye)); V <- n * solve(G + diag(k)); Vs <- solve(solve(V) + G); ms <- drop(Vs %*% z)
  bs <- b0 + (sum(ye^2) - drop(t(ms) %*% solve(Vs) %*% ms)) / 2; Es_nig <- bs / (a0 + n / 2 - 1)
  logm_nig <- a0 * log(b0) - lgamma(a0) + lgamma(a0 + n / 2) - (n / 2) * log(2 * pi) + 0.5 * (determinant(Vs)$modulus[1] - determinant(V)$modulus[1]) - (a0 + n / 2) * log(bs)
  # (ii) grid over (beta, u = log s2); log h = loglik + logprior(beta|s2) + log IG(s2) + log Jacobian(s2)
  sdb <- sqrt(diag(Vs) * bs / (a0 + n / 2 - 1)); ctr <- ms
  ng <- c(`1` = 1201, `2` = 161, `3` = 61)[as.character(k)]; nu <- 601
  bg <- lapply(seq_len(k), function(i) seq(ctr[i] - 14 * sdb[i], ctr[i] + 14 * sdb[i], length.out = ng))
  ug <- seq(log(bs / (a0 + n / 2) / 8), log(bs / (a0 + n / 2) * 8), length.out = nu)
  Bgrid <- as.matrix(expand.grid(bg)); dB <- prod(vapply(bg, function(g) g[2] - g[1], 0)); du <- ug[2] - ug[1]
  fitv <- Bgrid %*% t(XS)                                                            # grid x n
  rss <- rowSums((matrix(ye, nrow(Bgrid), n, byrow = TRUE) - fitv)^2)
  quad <- rowSums((Bgrid %*% (G + diag(k))) * Bgrid)                                 # beta' A beta
  ldA <- determinant(G + diag(k))$modulus[1]
  acc <- 0; accb <- numeric(k); accs <- 0; M <- -Inf
  logh <- vapply(ug, function(u) {
    s2 <- exp(u)
    -(n / 2) * log(2 * pi * s2) - rss / (2 * s2) - (k / 2) * log(2 * pi * n * s2) + 0.5 * ldA - quad / (2 * n * s2) +
      a0 * log(b0) - lgamma(a0) - (a0 + 1) * u - b0 / s2 + u       # + u: Jacobian ds2 = s2 du
  }, numeric(nrow(Bgrid)))                                                           # grid x nu
  mx <- max(logh); h <- exp(logh - mx); Zc <- sum(h) * dB * du
  wgt <- h * dB * du; Eb <- drop(t(Bgrid) %*% rowSums(wgt)) / Zc; Es <- sum(sweep(wgt, 2, exp(ug), `*`)) / Zc
  c(k = k, logm_engine = r$log_m, logm_grid = log(Zc) + mx, logm_nig = logm_nig,
    max_abs_beta_closed_vs_nig = max(abs(cl$beta - ms)), max_abs_beta_closed_vs_grid = max(abs(cl$beta - Eb)),
    Es_closed = cl$Esig2, Es_nig = Es_nig, Es_grid = Es, Q_engine_vs_closed = abs(r$Q - cl$Q_closed))
}
res <- do.call(rbind, lapply(list(c(1), c(1, 2), c(1, 3, 4), c(2, 5)), grid_check)); print(signif(res, 10))
rel <- function(a, b) abs(a - b) / abs(b)
chk <- data.frame(model = c("S={1}", "S={1,2}", "S={1,3,4}", "S={2,5}"), relerr_Es_closed_vs_grid = rel(res[, "Es_closed"], res[, "Es_grid"]),
  relerr_Es_closed_vs_nig = rel(res[, "Es_closed"], res[, "Es_nig"]), abs_err_beta_vs_grid = res[, "max_abs_beta_closed_vs_grid"],
  abs_err_beta_vs_nig = res[, "max_abs_beta_closed_vs_nig"], abs_err_logm_engine_vs_grid = abs(res[, "logm_engine"] - res[, "logm_grid"]),
  abs_err_logm_engine_vs_nig = abs(res[, "logm_engine"] - res[, "logm_nig"]), abs_err_Q = res[, "Q_engine_vs_closed"])
print(signif(chk[, -1], 3)); write.table(chk, file.path(TC, "cache/p2_closed_form_check.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
cat("GATE closed form: ", if (all(chk$relerr_Es_closed_vs_grid < 1e-6, chk$abs_err_beta_vs_grid < 1e-6, chk$abs_err_logm_engine_vs_grid < 1e-6, chk$relerr_Es_closed_vs_nig < 1e-10, chk$abs_err_beta_vs_nig < 1e-10)) "PASS" else "FAIL", "\n")
