# t5_design.R -- Theorem 5 evidence grid (owner-approved, FIXED: 550 fits) and its data generators.
# Sourced by t5_fit_one.R, t5_neutral_test.R and t5_make_tasks.R. No engine code here.
#
# Arms (BRIEF_LEAD.md, owner order 2026-12-05):
#   main   S1, SNR 2, p in {1e3, 1e4}, n in {200, 500, 1000}, 50 seeds/cell          300 fits
#   snr1   S1, SNR 1, n = 500, p in {1e3, 1e4}, 50 seeds/cell                        100 fits
#   equi   equicorrelated, p = n in {200, 500, 1000}, one true predictor, 50 seeds   150 fits
#
# S1 = the repo's S1 generator, verbatim: Experiments/S1S2/harness/generate.R at d97eecba (origin/exp/P1M), copied to
# s1_generate.R (sha256 pinned below). Griffin, Latuszynski & Steel (2021) Sec 4.1: AR(1) rho = 0.6, s0 = 10,
# beta* = SNR sqrt(log p / n) (2,-3,2,2,-3,3,-2,3,-2,3,0,...), sigma^2 = 1, original column order, X raw (v3_fit
# standardises). Data seed = 5e8 + 1e6 suite + 1e3 cell + rep (suite 1), T5 cells 501-508 (fresh: S1S2 used cells
# 1-16, the 1M work 901-907). Method seed = data seed + 1e7 (the harness rule for smcbvs, method code 1).
#
# equi = ASTRA_R2 §3 positive control (main Theory_work/Wave3/ADVISORS/thm5_assumptions/ASTRA_R2.md:55-57):
#   rows x_i ~ N(0, (1 - rho) I + rho 11'), y_i = beta x_i1 + e_i, e_i ~ N(0, 1); truth z = {1};
#   beta = b_* = (C_sel(1,1) + 1) sqrt((3/2) log(n_*) / n_*) / phi, phi = sqrt(1 - rho), n_* = 200 (first tested size),
#   kept fixed at n = 500, 1000. C_sel(1,1) = 4 sqrt(c_0(1,1)), c_0(1,1) = max{4 C_*(1,1), 32[1(1+1)+2]} = 128
#   (4 C_*(1,1) = 99.31 < 128; LOCKED_STATEMENTS Thm S; proofs_fix council F2), so C_sel(1,1) = 32 sqrt(2) = 45.2548.
#   NOT PUBLISHED / T5-specific choices (flagged): the equicorrelation value RHO_EQUI; the generator itself (exact
#   construction x = sqrt(1-rho) Z + sqrt(rho) w 1', draw order Z (n x p, column-major), w (n), e (n)); its seeds
#   (suite 9, cells 501-503); the true column is column 1.

T5_S1_GENERATOR_SHA256 <- "9d098d104d49097a2b87c5df3106c843655a8cb3b38054420d0956443f869954"
RHO_EQUI <- as.numeric(Sys.getenv("T5_RHO_EQUI", "0.5"))   # PENDING manager confirmation (not specified in the order)
N_STAR_EQUI <- 200
C_SEL_11 <- 4 * sqrt(128)
SEEDS_PER_CELL <- 50L

# v3_fit allocation (operational guard, "not a statistical setting"; OURS, flagged). hours = 1e6 exactly as the S1
# campaign adapter (origin/exp/P1M Experiments/S1S2/smc/fit_smcbvs.R:13-16): the v3.1 preflight charges LS0's worst case
# (ell_n + K + 1 full scans) against the hours and refuses every p = 1e4 fit (1.83e6 s projected at n = 200 on Owls) and
# the n >= 500 fits before any computation; the Slurm wall limit bounds the run instead. mem_gb = 8 as that adapter,
# except 16 where the preflight memory estimate exceeds 8 GB (p = 1e4, n >= 500: 8.9 and 14.5 GB estimated).
t5_allocation <- function(row) list(mem_gb = if (row$p >= 10000 && row$n >= 500) 16 else 8, hours = 1e6)

t5_code_dir <- function() {
  d <- Sys.getenv("T5_CODE_DIR", "")
  if (nzchar(d)) return(d)
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(dirname(normalizePath(fr$ofile)))
  getwd()
}

t5_load_s1 <- function(code_dir = t5_code_dir()) {
  f <- file.path(code_dir, "s1_generate.R")
  h <- digest::digest(file = f, algo = "sha256")
  if (!identical(h, T5_S1_GENERATOR_SHA256)) stop("s1_generate.R sha256 mismatch: ", h)
  env <- new.env(parent = globalenv()); sys.source(f, envir = env); env
}

# The fixed grid: one row per cell.
t5_cells <- function() {
  main <- expand.grid(n = c(200L, 500L, 1000L), p = c(1000L, 10000L))
  main <- data.frame(arm = "main", design = "S1", n = main$n, p = main$p, snr = 2, stringsAsFactors = FALSE)
  snr1 <- data.frame(arm = "snr1", design = "S1", n = 500L, p = c(1000L, 10000L), snr = 1, stringsAsFactors = FALSE)
  equi <- data.frame(arm = "equi", design = "equi", n = c(200L, 500L, 1000L), p = c(200L, 500L, 1000L), snr = NA_real_,
                     stringsAsFactors = FALSE)
  cells <- rbind(main, snr1, equi)
  cells$suite <- ifelse(cells$design == "S1", 1L, 9L)
  cells$cell <- c(501:506, 507:508, 501:503)
  cells$cell_id <- sprintf("%s_n%04d_p%05d%s", cells$arm, cells$n, cells$p, ifelse(is.na(cells$snr), "", sprintf("_snr%g", cells$snr)))
  cells
}

# All 550 fits; task id = row number (1-based), ordered by cell then seed.
t5_tasks <- function() {
  cells <- t5_cells()
  tk <- do.call(rbind, lapply(seq_len(nrow(cells)), function(i) data.frame(cells[rep(i, SEEDS_PER_CELL), ], rep = seq_len(SEEDS_PER_CELL))))
  tk$data_seed <- 500000000 + 1000000 * tk$suite + 1000 * tk$cell + tk$rep
  tk$method_seed <- tk$data_seed + 10000000
  tk$task <- seq_len(nrow(tk)); rownames(tk) <- NULL
  tk
}

equi_beta <- function(rho = RHO_EQUI, n_star = N_STAR_EQUI) (C_SEL_11 + 1) * sqrt(1.5 * log(n_star) / n_star) / sqrt(1 - rho)

gen_equi <- function(n, p, data_seed, rho = RHO_EQUI) {
  stopifnot(rho > 0, rho < 1)
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(data_seed)
  Z <- matrix(rnorm(n * p), n, p); w <- rnorm(n); e <- rnorm(n)
  X <- sqrt(1 - rho) * Z + sqrt(rho) * w            # w recycled down each column: X[i, j] = sqrt(1-rho) Z[i,j] + sqrt(rho) w[i]
  beta <- numeric(p); beta[1] <- equi_beta(rho)
  y <- drop(X[, 1] * beta[1]) + e
  list(X = X, y = y, beta = beta, support = 1L, sigma2 = 1, data_seed = data_seed,
       meta = list(design = "equi", n = n, p = p, rho = rho, beta1 = beta[1], n_star = N_STAR_EQUI, C_sel_11 = C_SEL_11,
                   generator = "t5_design.R gen_equi (T5-specific)"))
}

# Data for one task row (list with X, y, support, data_seed, meta).
t5_data <- function(row, s1env = NULL) {
  if (row$design == "S1") {
    if (is.null(s1env)) s1env <- t5_load_s1()
    srow <- data.frame(setting_id = row$cell_id, suite = 1L, cell = row$cell, n = row$n, p = row$p, s0 = 10L, rho = 0.6,
                       snr = row$snr, nu = NA, beta_type = "griffin", stringsAsFactors = FALSE)
    d <- s1env$gen_data(srow, row$rep)
    stopifnot(d$data_seed == row$data_seed)
    d
  } else gen_equi(row$n, row$p, row$data_seed)
}
