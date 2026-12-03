# p2_lib.R -- TH-CHECKS P2 (E4, E5, E6), LIST VIEW. Post hoc: regenerate X, y with gen_data; engine scorer v3_score from
# ext/smcbvs_core@7100bb3b (same loading as p1_run.R). No fits, no engine edits.
#
# Engine model on the ENGINE's standardised data (X* columns centred, sample SD 1 (n-1); y* centred, sample SD 1), S a model, k = |S|:
#   y* | beta, sigma2 ~ N(X*_S beta, sigma2 I_n);  beta_S | S, sigma2 ~ N(0, n sigma2 (G_S + I)^{-1}) = N(0, n sigma2 A^{-1});  sigma2 ~ IG(a0, b0), a0 = b0 = 0.01
#   G_S = X*_S' X*_S, z_S = X*_S' y*, A = G_S + I, H = (n+1) G_S + I.
# Posterior precision of beta given sigma2: G_S/sigma2 + A/(n sigma2) = H/(n sigma2); posterior mean n H^{-1} z_S (free of sigma2).
#   => E[beta_S | S, y] = n H^{-1} z_S                                        (the "b" of v3_score.h q_nonneg)
#   Q_S = y*'y* - n z_S' H^{-1} z_S;  sigma2 | S, y ~ IG(a0 + n/2, b0 + Q_S/2)
#   => E[sigma2 | S, y] = (b0 + Q_S/2) / (a0 + n/2 - 1)                         (as diagnostics: fit_smcbvs.R diag_smcbvs)
# Scale maps (sd_y = sample SD of raw y, sd_j = sample SD of raw column j; engine X*_j = (x_j - mean)/sd_j, y* = (y - mean)/sd_y):
#   y = mean(y) + sd_y y*,  x_j = mean_j + sd_j X*_j  =>  raw coefficient beta_raw_j = sd_y beta*_j / sd_j.
#   scale() scale of P1 (Xs = scale(X), y raw; coefficient beta_std_j = beta_raw_j sd_j):  beta_std_j = sd_y beta*_j.
#   sigma2_raw = var(y) sigma2*  (var(y) = sum((y - mean y)^2)/(n-1), as diagnostics: yscale2).

p2_post_model <- function(Xe, ye, S, n, Q = NULL, a0 = 0.01, b0 = 0.01) {
  # Xe: n x p internal engine matrix; S: internal 1-based column positions (sorted). Returns beta* (engine scale), Q, E[sigma2*|S,y]
  k <- length(S)
  if (k == 0) { Qs <- if (is.null(Q)) sum(ye^2) else Q; return(list(beta = numeric(0), Q = Qs, Esig2 = (b0 + Qs / 2) / (a0 + n / 2 - 1))) }
  XS <- Xe[, S, drop = FALSE]; G <- crossprod(XS); z <- drop(crossprod(XS, ye))
  H <- (n + 1) * G; diag(H) <- diag(H) + 1
  b <- n * drop(chol2inv(chol(H)) %*% z)
  Qr <- sum(ye^2) - n * sum(z * (b / n))                 # y'y - n z'H^{-1}z  (z'H^{-1}z = z'b/n)
  Qs <- if (is.null(Q)) Qr else Q
  list(beta = b, Q = Qs, Q_closed = Qr, Esig2 = (b0 + Qs / 2) / (a0 + n / 2 - 1))
}

fmt_sparse <- function(j, v) if (!length(j)) "" else paste0(j, ":", sprintf("%.9g", v), collapse = ",")
parse_model <- function(s) if (is.na(s) || !nzchar(s) || s == "(empty model)") integer(0) else as.integer(strsplit(s, ",")[[1]])
