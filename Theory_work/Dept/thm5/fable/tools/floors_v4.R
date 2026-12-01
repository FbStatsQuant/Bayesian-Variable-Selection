# floors_v4.R -- THM5-Fable F2: small-window design floors for the suite-1 data sets of the v4 records (1M ladder, R1b/R1c).
# The data are regenerated with the law and the random-number stream of the harness generator
# (origin/exp/P1M:Experiments/S1S2/harness/generate.R, gen_data, suite 1), in column chunks, so memory stays small.
# No fit is run. Columns are in the generating (index) order; a shuffled record is the same data with permuted columns,
# and every quantity computed here is invariant under that permutation.
#
# usage:  export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
#         Rscript floors_v4.R <cell> <p> <snr> <out.json> [harness_dir for the self-test]
# Identity check: |z| of the truths and of the five largest nulls, to be compared with records/p1m_s1/<run>/diag.json
# (z_j = sqrt(n-1) r_j, columns and response standardised with the sample SD).
# Self-test (5th argument): for p <= 20000 the chunked stream is compared with gen_data() itself (must be identical).
args <- commandArgs(TRUE)
cell <- as.integer(args[1]); p <- as.integer(args[2]); snr <- as.numeric(args[3]); out <- args[4]
n <- 500L; rho <- 0.6; NJ <- 20L
chunk <- as.integer(Sys.getenv("FLOORS_CHUNK", "20000"))     # chunk size does not change the stream (self-test)
seed <- 500000000 + 1000000 * 1 + 1000 * cell + 1          # data_seed_of(suite = 1, cell, rep = 1)
beta10 <- snr * sqrt(log(p) / n) * c(2, -3, 2, 2, -3, 3, -2, 3, -2, 3)
S0 <- 1:10

stream <- function(f) {                      # calls f(X_chunk, first_column_index) over the columns; returns eps
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(seed)
  a <- sqrt(1 - rho^2); prev <- NULL; j0 <- 0L
  while (j0 < p) {
    m <- min(chunk, p - j0)
    Z <- matrix(rnorm(n * m), n, m)
    if (!is.null(prev)) Z[, 1] <- rho * prev + a * Z[, 1]
    if (m >= 2) for (j in 2:m) Z[, j] <- rho * Z[, j - 1] + a * Z[, j]
    prev <- Z[, m]
    f(Z, j0 + 1L)
    j0 <- j0 + m
  }
  rnorm(n)                                    # eps; sigma^2 = 1 in suite 1
}

# pass 1: the truths and the noise
XS <- NULL
eps <- stream(function(Z, j1) if (j1 == 1L) XS <<- Z[, S0, drop = FALSE])
y <- drop(XS %*% beta10) + eps

if (length(args) >= 5 && p <= 20000) {       # self-test against the harness generator
  source(file.path(args[5], "generate.R"))
  d <- gen_data(list(suite = 1, cell = cell, n = n, p = p, rho = rho, snr = snr, setting_id = "selftest", s0 = 10, nu = NA, beta_type = "griffin"), 1)
  Xfull <- NULL; stream(function(Z, j1) Xfull <<- cbind(Xfull, Z))
  cat("self-test: X identical =", identical(Xfull, d$X), "; y identical =", identical(y, d$y), "\n")
  stopifnot(identical(Xfull, d$X), identical(y, d$y))
}

# pass 2: correlations of every null with the response and with the truths; keep the best NJ of each kind
yc <- (y - mean(y)) / stats::sd(y)
XSs <- scale(XS)
pool <- list(y = list(idx = integer(0), val = numeric(0), X = NULL), t = list(idx = integer(0), val = numeric(0), X = NULL))
upd <- function(pl, idx, val, X) {
  idx <- c(pl$idx, idx); val <- c(pl$val, val); X <- cbind(pl$X, X)
  o <- order(val, decreasing = TRUE)[seq_len(min(NJ, length(val)))]
  list(idx = idx[o], val = val[o], X = X[, o, drop = FALSE])
}
zy_true <- NULL
invisible(stream(function(Z, j1) {
  m <- ncol(Z); idx <- j1 + seq_len(m) - 1L
  mu <- colMeans(Z); Zc <- sweep(Z, 2, mu); sdj <- sqrt(colSums(Zc^2) / (n - 1))
  ry <- drop(crossprod(Zc, yc)) / ((n - 1) * sdj)                 # cor(x_j, y)
  rt <- crossprod(XSs, Zc) / (n - 1); rt <- sweep(rt, 2, sdj, "/")  # 10 x m: cor(truth, x_j)
  if (j1 == 1L) zy_true <<- sqrt(n - 1) * abs(ry[S0])
  nul <- !(idx %in% S0)
  ay <- abs(ry); at <- apply(abs(rt), 2, max)
  oy <- which(nul)[order(ay[nul], decreasing = TRUE)[seq_len(min(NJ, sum(nul)))]]
  ot <- which(nul)[order(at[nul], decreasing = TRUE)[seq_len(min(NJ, sum(nul)))]]
  pool$y <<- upd(pool$y, idx[oy], ay[oy], Z[, oy, drop = FALSE])
  pool$t <<- upd(pool$t, idx[ot], at[ot], Z[, ot, drop = FALSE])
}))
lam <- function(M) min(eigen(stats::cor(M), symmetric = TRUE, only.values = TRUE)$values)
both <- !(pool$t$idx %in% pool$y$idx)
res <- list(cell = cell, n = n, p = p, snr = snr, rho = rho, data_seed = seed, S0 = S0,
  true_abs_z = zy_true, top5_null_abs_z = sqrt(n - 1) * pool$y$val[1:5], top5_null_cols = pool$y$idx[1:5],
  J_y = pool$y$idx, J_y_abs_corr = pool$y$val, J_t = pool$t$idx, J_t_max_abs_corr = pool$t$val,
  lam_S0 = lam(XS), lam_S0_Jy = lam(cbind(XS, pool$y$X)), lam_S0_Jt = lam(cbind(XS, pool$t$X)),
  lam_S0_Jy_Jt = lam(cbind(XS, pool$y$X, pool$t$X[, both, drop = FALSE])),
  max_corr_null_truth = pool$t$val[1], max_corr_null_y = pool$y$val[1],
  definition = "lam = smallest eigenvalue of the sample correlation matrix of the listed columns; J_y = 20 nulls with the largest |cor(x_j, y)|; J_t = 20 nulls with the largest max over truths of |cor(x_j, x_t)|")
jsonlite::write_json(res, out, auto_unbox = TRUE, digits = NA, pretty = TRUE)
cat(sprintf("cell %d p %d: lam S0 %.4f, S0+Jy %.4f, S0+Jt %.4f, S0+Jy+Jt %.4f\n", cell, p, res$lam_S0, res$lam_S0_Jy, res$lam_S0_Jt, res$lam_S0_Jy_Jt))
