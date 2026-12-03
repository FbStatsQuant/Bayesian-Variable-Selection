# e0_lib.R -- E0 "enumerate supports inside truth": scorer re-implementation (support-only Gram) + enumeration.
# Scorer = SMC-BVS v3.1.1 target (Scripts/SMC_BVS/core/cpp/v3_score.h, data_init + Scorer::finish_from_factors):
#   H = (n+1) G_S + I, A = G_S + I (G_S = X_S'X_S of the standardised columns), z = X_S'y, Q = y'y - n z'H^{-1}z,
#   log m(S) = logCn - 0.5 (logdetH - logdetA) - nu log(2 b0 + Q), a0 = b0 = 0.01, nu = a0 + n/2,
#   logCn = a0 log(2 b0) + lgamma(a0 + n/2) - (n/2) log(pi) - lgamma(a0);  log m(empty) = logCn - nu log(2 b0 + y'y).
#   Prior: K = min(p, n %/% 2); log varpi(k) = log w(k) - log W_K, W_K = sum_{k<=K} C(p,k) w(k),
#   BB(1,p): w(k) = 1/2 / C(2p-1,k) (engine form) = B(k+1, 2p-k)/B(1,p); BB(1,b): w(k) = B(k+1, p-k+b)/B(1,b).
#   F(S) = log varpi(|S|) + log m(S).  Q falls back to the non-negative form if Q < 1e-8 y'y (as the engine does).
# Standardisation = v3_standardise (divide by max|x|, centre, divide by sample SD, n-1), copied from v3_preprocess.R.

v3_standardise_E0 <- function(x) {            # arithmetic path of v3_preprocess.R::v3_standardise (the non-degenerate branch)
  mx <- max(abs(x)); x1 <- x / mx; mu <- mean(x1); x2 <- x1 - mu
  if (max(abs(x2)) <= sqrt(.Machine$double.eps)) stop("degenerate column: engine anchored branch needed")
  s <- sqrt(sum(x2^2) / (length(x) - 1)); x2 / s
}

lchoose_d <- function(n, k) lgamma(n + 1) - lgamma(k + 1) - lgamma(n - k + 1)   # engine's lchoose_d
lse <- function(v) { m <- max(v); m + log(sum(exp(v - m))) }

# log varpi(k), k = 0..K for BB(1,b) with the engine's cap K. b = NULL -> engine's BB(1,p) form (1/2 / C(2p-1,k)).
log_prior_k <- function(n, p, b = NULL) {
  K <- min(p, n %/% 2); k <- 0:K
  logw <- if (is.null(b)) -log(2) - lchoose_d(2 * p - 1, k) else lbeta(k + 1, p - k + b) - lbeta(1, b)
  logWK <- lse(lchoose_d(p, k) + logw)
  list(K = K, logprior = logw - logWK, logWK = logWK)
}

# Support-only sufficient statistics from raw X[, S0], y
support_stats <- function(X, y, S0) {
  Xs <- vapply(S0, function(j) v3_standardise_E0(X[, j]), numeric(nrow(X)))
  ys <- v3_standardise_E0(y)
  list(Xs = Xs, ys = ys, G = crossprod(Xs), z = drop(crossprod(Xs, ys)), yty = sum(ys^2), n = nrow(X))
}

logm_consts <- function(n) {
  a0 <- 0.01; b0 <- 0.01; nu <- a0 + n / 2
  list(a0 = a0, b0 = b0, nu = nu, logCn = a0 * log(2 * b0) + lgamma(a0 + n / 2) - (n / 2) * log(pi) - lgamma(a0))
}

# log m(S) for a subset idx (positions within the support) given support stats st
logm_subset <- function(st, idx, cn) {
  n <- st$n; k <- length(idx)
  if (k == 0) return(list(logm = cn$logCn - cn$nu * log(2 * cn$b0 + st$yty), Q = st$yty, qre = FALSE))
  Gs <- st$G[idx, idx, drop = FALSE]; zs <- st$z[idx]
  H <- (n + 1) * Gs; diag(H) <- diag(H) + 1
  A <- Gs;           diag(A) <- diag(A) + 1
  LH <- t(chol(H)); LA <- t(chol(A))                      # lower factors
  ldH <- 2 * sum(log(diag(LH))); ldA <- 2 * sum(log(diag(LA)))
  w <- forwardsolve(LH, zs); Q <- st$yty - n * sum(w^2); qre <- FALSE
  if (Q < 1e-8 * st$yty) {                                # M 6.13 non-negative form
    b <- backsolve(t(LH), forwardsolve(LH, n * zs)); Xb <- st$Xs[, idx, drop = FALSE] %*% b
    Q <- sum((st$ys - Xb)^2) + (sum(Xb^2) + sum(b^2)) / n; qre <- TRUE
  }
  arg <- 2 * cn$b0 + Q
  list(logm = cn$logCn - 0.5 * (ldH - ldA) - cn$nu * log(arg), Q = Q, qre = qre)
}

# All 2^s subsets as integer masks 0..2^s-1 (bit i <-> support position i+1); sorted index vector = positions ascending.
mask_to_idx <- function(m, s) which(bitwAnd(m, bitwShiftL(1L, 0:(s - 1))) != 0L)

# lexicographic order key of a sorted index set (empty first): compare as vectors
lex_less <- function(a, b) {                              # TRUE if a < b lexicographically (prefix is smaller)
  m <- min(length(a), length(b))
  for (i in seq_len(m)) if (a[i] != b[i]) return(a[i] < b[i])
  length(a) < length(b)
}

enumerate_dataset <- function(X, y, S0) {
  s <- length(S0); n <- nrow(X); p <- ncol(X)
  st <- support_stats(X, y, S0); cn <- logm_consts(n)
  masks <- 0:(2^s - 1)
  idxs <- lapply(masks, mask_to_idx, s = s)
  sizes <- lengths(idxs)
  lm <- numeric(length(masks)); nqre <- 0L
  for (i in seq_along(masks)) { r <- logm_subset(st, idxs[[i]], cn); lm[i] <- r$logm; nqre <- nqre + r$qre }
  list(masks = masks, idxs = idxs, sizes = sizes, logm = lm, nqre = nqre, n = n, p = p, s = s)
}

# one result row for a prior, from an enumeration
summarise_prior <- function(en, S0, lp, prior_label) {
  s <- en$s; full <- 2^s                                  # full support mask = 2^s - 1; index of it = full
  iS0 <- full                                             # masks 0..2^s-1 stored at positions 1..2^s -> S0 at position 2^s
  F <- lp[en$sizes + 1] + en$logm
  F0 <- F[iS0]; Fmax <- max(F)
  best <- which(F == Fmax)
  if (length(best) > 1) { b <- best[1]; for (j in best[-1]) if (lex_less(en$idxs[[j]], en$idxs[[b]])) b <- j; best <- b }
  # restricted integrated-likelihood-only: rank of S0 by log m alone, and its own maximiser
  lm0 <- en$logm[iS0]; lmmax <- max(en$logm)
  bll <- which(en$logm == lmmax)
  if (length(bll) > 1) { b <- bll[1]; for (j in bll[-1]) if (lex_less(en$idxs[[j]], en$idxs[[b]])) b <- j; bll <- b }
  list(prior = prior_label, n_subsets = length(F),
       best_support = paste(S0[en$idxs[[best]]], collapse = ","), best_size = en$sizes[best],
       F_S0 = F0, F_max = Fmax, gap = F0 - Fmax,
       gap_loglik = lm0 - en$logm[best], gap_logprior = lp[s + 1] - lp[en$sizes[best] + 1],
       rank_S0 = 1L + sum(F > F0),
       rank_S0_ll = 1L + sum(en$logm > lm0), gap_ll_only = lm0 - lmmax,
       best_ll_support = paste(S0[en$idxs[[bll]]], collapse = ","), best_ll_size = en$sizes[bll],
       n_best_ties = sum(F == Fmax))
}
