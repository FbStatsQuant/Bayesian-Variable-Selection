# design.R -- constants, slots, seeds and data generator of PROTOCOL.md sections 3.1, 3.6 and 4. Base R only.
#
# The environment variable EXACT_V311_MODE must be set:
#   study  the seeds of the protocol (NOTS only)
#   test   other seeds, for tests on any machine; everything made this way is marked as a test
# There is no default, so the study's seeds cannot be run by accident.

design_mode <- function() {
  m <- Sys.getenv("EXACT_V311_MODE")
  if (!m %in% c("study", "test")) stop("set EXACT_V311_MODE to 'study' (NOTS only) or 'test'")
  m
}
DATA_SEED_BASE    <- c(study = 1230000000, test = 500000000)
SAMPLER_SEED_BASE <- c(study = 910000000,  test = 600000000)

DESIGN_NAME <- c("D1 strong", "D2 split mass", "D3 near one half", "D4 weak", "D5 null", "P p>n")
N_SLOTS <- 20L          # data sets per cell
N_SEEDS <- 5L           # sampler seeds per data set
R_MAX_D3 <- 40L         # r = 21..40 are the reserves of D3
RHO <- 0.5              # Sigma_ij = RHO^|i-j|
COPY_COR <- 0.95        # D2: correlation of the near copy with column c
PIP_LOW <- 0.45; PIP_HIGH <- 0.55; MAX_MIDPOINTS <- 12L    # D3 search

n_of <- function(g) if (g == 6L) 16L else 100L
positions <- function(p) switch(as.character(p), "18" = c(a = 3L, b = 7L, c = 11L, d = 15L),
                                "20" = c(a = 3L, b = 8L, c = 13L, d = 18L), stop("p must be 18 or 20"))

# Coefficients. For D3 the coefficient of c is t, found by the search.
coefficients_of <- function(g, p, t = NA_real_) {
  pos <- positions(p)
  p18 <- p == 18
  b <- switch(as.character(g),
    "1" = c(1, -1, 1, -1) * (if (p18) 0.7412 else 0.7239),
    "2" = c(0.7, -0.7, 0.5, 0),
    "3" = c(0.7, -0.7, t, 0),
    "4" = c(1, -1, 1, -1) * (if (p18) 0.2621 else 0.2559),
    "5" = c(0, 0, 0, 0),
    "6" = c(1, -1, 1, -1) * 1.6187,
    stop("unknown design"))
  if (anyNA(b)) stop("D3 needs a value of t")
  beta <- numeric(p); beta[pos] <- b
  beta
}

# Covariance of a row of X, with the near copy of D2: x_p = 0.95 x_c + noise, so cov(x_p, x_j) = 0.95 cov(x_c, x_j).
sigma_of <- function(g, p) {
  S <- RHO^abs(outer(seq_len(p), seq_len(p), "-"))
  if (g == 2L) { c0 <- positions(p)[["c"]]; S[p, ] <- S[, p] <- COPY_COR * S[c0, ]; S[p, p] <- 1 }
  S
}
snr_of <- function(g, p, beta) drop(t(beta) %*% sigma_of(g, p) %*% beta)

# Row index of a slot: 1..200 for the main cells, 201..220 for arm P.
row_index <- function(g, p, k) if (g == 6L) 200L + k else 40L * (g - 1L) + 20L * (p == 20) + k
dataset_id <- function(g, p, k) sprintf("%sg%d_p%d_k%02d", if (design_mode() == "test") "test_" else "", g, p, k)
data_seed <- function(g, p, r) as.integer(DATA_SEED_BASE[[design_mode()]] + 100000 * g + 1000 * p + r)
sampler_seed <- function(i, s) as.integer(SAMPLER_SEED_BASE[[design_mode()]] + 10 * i + s)

# All slots, one row each. Cells (g, p) in the order of the row index.
slot_table <- function() {
  cells <- rbind(expand.grid(p = c(18L, 20L), g = 1:5)[, c("g", "p")], data.frame(g = 6L, p = 20L))
  d <- do.call(rbind, lapply(seq_len(nrow(cells)), function(a) data.frame(g = cells$g[a], p = cells$p[a], k = seq_len(N_SLOTS))))
  d$i <- mapply(row_index, d$g, d$p, d$k)
  d$id <- mapply(dataset_id, d$g, d$p, d$k)
  d$n <- vapply(d$g, n_of, 1L)
  d[, c("i", "id", "g", "p", "n", "k")]
}

# All assigned fits. arm: main = the 1,000 fits; T = tier 1 forced, s = 1, p = 20; P = p > n.
fit_table <- function() {
  d <- slot_table()
  add <- function(x, arm, seeds) {
    z <- x[rep(seq_len(nrow(x)), each = length(seeds)), ]
    z$arm <- arm; z$s <- rep(seeds, nrow(x)); z
  }
  f <- rbind(add(d[d$g <= 5, ], "main", seq_len(N_SEEDS)), add(d[d$g <= 5 & d$p == 20, ], "T", 1L), add(d[d$g == 6, ], "P", seq_len(N_SEEDS)))
  f$seed <- mapply(sampler_seed, f$i, f$s)
  rownames(f) <- NULL
  f
}

# X and e of data set r. Draw order: X by rows, then z (D2 only), then e.
draw_xe <- function(g, p, seed, n = n_of(g)) {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  set.seed(seed)
  u <- matrix(rnorm(n * p), n, p, byrow = TRUE)
  X <- u
  for (j in 2:p) X[, j] <- RHO * X[, j - 1] + sqrt(1 - RHO^2) * u[, j]
  if (g == 2L) {                                     # the ordinary column p was drawn; the near copy replaces it
    z <- rnorm(n)
    X[, p] <- COPY_COR * X[, positions(p)[["c"]]] + sqrt(1 - COPY_COR^2) * z
  }
  e <- rnorm(n)
  if (any(apply(X, 2, function(x) all(x == x[1])))) stop("constant column in X")
  list(X = X, e = e)
}
# y = X beta + e, column by column in a fixed order (no matrix library, so the bytes do not depend on one).
make_y <- function(X, e, beta) {
  mu <- numeric(nrow(X))
  for (j in which(beta != 0)) mu <- mu + beta[j] * X[, j]
  mu + e
}

# Search for D3 (section 3.1). f(t) = exact PIP of column c when its coefficient is t. Pure function of f.
# Returns every t and f evaluated, and t if the search succeeded.
d3_search <- function(f) {
  tr <- data.frame(step = c("bracket", "bracket"), t = c(0, 1), f = c(f(0), f(1)))
  if (!(tr$f[1] < PIP_LOW && tr$f[2] > PIP_HIGH))
    return(list(success = FALSE, failure = "invalid bracket", t = NA_real_, f = NA_real_, n_midpoints = 0L, trace = tr))
  lo <- 0; hi <- 1
  for (m in seq_len(MAX_MIDPOINTS)) {
    mid <- (lo + hi) / 2; v <- f(mid)
    tr <- rbind(tr, data.frame(step = paste0("midpoint ", m), t = mid, f = v))
    if (v >= PIP_LOW && v <= PIP_HIGH)
      return(list(success = TRUE, failure = NA_character_, t = mid, f = v, n_midpoints = m, trace = tr))
    if (v < PIP_LOW) lo <- mid else hi <- mid
  }
  list(success = FALSE, failure = "12 midpoints without acceptance", t = NA_real_, f = NA_real_, n_midpoints = MAX_MIDPOINTS, trace = tr)
}

# Go on through r = 1..40 until `want` data sets have succeeded. `entries` are the results so far, one per r, in order;
# they are never recomputed. evaluate(r) returns the entry of data set r; save(entries) is called after each one.
d3_fill <- function(entries, want, evaluate, save = function(entries) NULL) {
  successes <- function() sum(vapply(entries, function(x) isTRUE(x$success), NA))
  while (successes() < want && length(entries) < R_MAX_D3) {
    r <- length(entries) + 1L
    x <- evaluate(r)
    x$r <- r; x$reserve <- r > N_SLOTS
    x$slot <- if (isTRUE(x$success)) successes() + 1L else NA_integer_
    entries[[r]] <- x
    save(entries)
  }
  entries
}
