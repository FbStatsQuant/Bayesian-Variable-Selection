# s1_data_diag.R -- S1 data diagnostics WITHOUT the SMC-BVS core: per-column marginal |z|, maximum null |z|, beta_min ratio.
# Streams the columns of X in chunks, so it works at p = 10^6 (n = 500: X = 4 GB on disk, memory = one chunk, 80 MB at 20000 columns).
#
#   Rscript s1_data_diag.R --raw raw.bin --truth truth.json --out diag.json [--chunk 20000]
#   Rscript s1_data_diag.R --x X.f64 --y y.f64 --n 500 --p 1000000 --truth truth.json --out diag.json     # flat files instead of raw.bin
#
# EXACT FORMULAS (Xs, ys = the engine's prep standardisation, up to rounding: core/v3_preprocess.R v3_standardise, src/common/prep.cpp
# `standardise`: x / max|x|, centre, divide by the sample SD with divisor n - 1; max|x| cancels in every statistic below, and is not applied):
#   xs_j = (x_j - mean(x_j)) / sd_{n-1}(x_j)         ys = (y - mean(y)) / sd_{n-1}(y)
#   z_eng_j = xs_j' ys = (n - 1) r_j                  the `z` section of data.bin (= X^T y of the standardised data, data.cpp make_data)
#   z_j     = z_eng_j / sqrt(n - 1) = sqrt(n - 1) r_j the marginal z score (null: ~ N(0, 1) for n large)  <- THE REPORTED |z|
#   t_j     = r_j sqrt((n - 2) / (1 - r_j^2))         the simple-regression t of y on column j with an intercept (also reported)
#   r_j     = cor(x_j, y). Columns constant to the engine's test (all entries equal) are skipped and counted (degenerate_columns).
# max null |z| = max over j not in S0 (S0 from truth.json, 1-based, in the file's column order: a permuted copy has its permuted S0).
# beta_min ratio = min |beta_S0| / (sigma sqrt(log p / n)), sigma = truth.json sigma (generate.R: 1)  (harness/diagnostics.R diag_dataset).
#
# OUTPUT diag.json: {source, n, p, S0, definition, beta_min, sigma, beta_min_ratio, max_null_abs_z, max_null_col, top_null (5: col, abs_z),
#   max_null_abs_t, max_null_abs_z_engine (= (n-1)|r|), n_null_abs_z_gt {3,4,5}, true_abs_z (aligned with S0), min_true_abs_z, min_true_col,
#   degenerate_columns, wall_sec}. Read-only on the inputs; output via tmp + rename.
# Timing: dominated by reading X (4 GB) and one crossprod per chunk; BLAS threads from OMP_NUM_THREADS (use <= 4; nice -n 19).

suppressPackageStartupMessages(library(jsonlite))
`%||%` <- function(a, b) if (is.null(a)) b else a

u64 <- function(r) sum(as.numeric(as.integer(r)) * 256^(0:7))            # little-endian u64 from 8 raw bytes (exact below 2^53)

# offset / dims of the section `name` in an engine container (INTERFACES 5.1: header 128 B, entries 128 B: name[48], dtype u32, ndim u32, dims 2 x u64, offset u64, length u64, ...)
container_section <- function(path, name) {
  con <- file(path, "rb"); on.exit(close(con))
  h <- readBin(con, "raw", 128L)
  stopifnot(identical(rawToChar(h[1:7]), "SMCBVS4"))
  ns <- readBin(h[21:24], "integer", 1L, size = 4L, endian = "little")
  tb <- readBin(con, "raw", 128L * ns)
  for (i in seq_len(ns)) {
    e <- tb[(128L * (i - 1) + 1):(128L * i)]
    nm <- rawToChar(e[1:48][e[1:48] != as.raw(0)])
    if (identical(nm, name))
      return(list(dtype = readBin(e[49:52], "integer", 1L, size = 4L, endian = "little"), dims = c(u64(e[57:64]), u64(e[65:72])),
                  offset = u64(e[73:80]), length = u64(e[81:88])))
  }
  stop("section ", name, " not found in ", path)
}

# the n x p matrix chunk reader: columns a..b of a column-major f64 payload at byte offset `off`
read_cols <- function(con, off, n, a, b) {
  seek(con, off + 8 * as.numeric(n) * (a - 1), rw = "read")
  matrix(readBin(con, "double", n * (b - a + 1), size = 8L, endian = "little"), n, b - a + 1L)
}

s1_data_diag <- function(xpath, xoff, n, p, y, S0, beta_S0, sigma, chunk = 20000L) {
  ys <- (y - mean(y)); ys <- ys / sqrt(sum(ys^2) / (n - 1))
  zeng <- numeric(p); rr <- numeric(p); degenerate <- 0L
  con <- file(xpath, "rb"); on.exit(close(con))
  a <- 1L
  while (a <= p) {
    b <- min(p, a + chunk - 1L)
    Xc <- read_cols(con, xoff, n, a, b)
    const <- colSums(Xc != rep(Xc[1, ], each = n)) == 0; degenerate <- degenerate + sum(const)     # the engine's constant-column test
    Xc <- Xc - rep(colMeans(Xc), each = n)
    ss <- colSums(Xc^2)
    sdv <- sqrt(ss / (n - 1)); sdv[const | sdv == 0] <- NA_real_
    zc <- drop(crossprod(Xc, ys)) / sdv                                  # = xs_j' ys
    zeng[a:b] <- zc; rr[a:b] <- zc / (n - 1)
    a <- b + 1L
  }
  z <- zeng / sqrt(n - 1); az <- abs(z)
  tt <- rr * sqrt((n - 2) / pmax(1 - rr^2, .Machine$double.eps))
  null <- setdiff(seq_len(p), S0)
  out <- list(n = n, p = p, S0 = S0, sigma = sigma, beta_min = min(abs(beta_S0)))
  out$beta_min_ratio <- out$beta_min / (sigma * sqrt(log(p) / n))
  if (length(null)) {
    nz <- az[null]; jm <- null[which.max(nz)]; top <- null[order(-nz, na.last = NA)[seq_len(min(5L, sum(!is.na(nz))))]]
    out <- c(out, list(max_null_abs_z = az[jm], max_null_col = jm, top_null = lapply(top, function(j) list(col = j, abs_z = az[j])),
                       max_null_abs_t = max(abs(tt[null]), na.rm = TRUE), max_null_abs_z_engine = max(abs(zeng[null]), na.rm = TRUE),
                       n_null_abs_z_gt = list(`3` = sum(nz > 3, na.rm = TRUE), `4` = sum(nz > 4, na.rm = TRUE), `5` = sum(nz > 5, na.rm = TRUE))))
  }
  if (length(S0)) out <- c(out, list(true_abs_z = az[S0], min_true_abs_z = min(az[S0], na.rm = TRUE), min_true_col = S0[which.min(az[S0])]))
  out$degenerate_columns <- degenerate
  out
}

main <- function(argv = commandArgs(TRUE)) {
  opt <- list(); i <- 1
  while (i <= length(argv)) { opt[[sub("^--", "", argv[i])]] <- argv[i + 1]; i <- i + 2 }
  if (is.null(opt$truth) || is.null(opt$out) || (is.null(opt$raw) && is.null(opt$x))) stop("usage: --raw raw.bin | (--x X.f64 --y y.f64 --n N --p P) ; --truth truth.json --out diag.json [--chunk K]")
  t0 <- proc.time()[["elapsed"]]
  truth <- fromJSON(opt$truth, simplifyVector = TRUE)
  S0 <- as.integer(truth$S0); beta <- as.numeric(truth$beta); sigma <- as.numeric(truth$sigma)
  if (!is.null(opt$raw)) {
    xs <- container_section(opt$raw, "X_cm"); ysx <- container_section(opt$raw, "y")
    n <- as.integer(xs$dims[1]); p <- as.integer(xs$dims[2]); stopifnot(xs$length == 8 * n * as.numeric(p), ysx$length == 8 * n)
    con <- file(opt$raw, "rb"); seek(con, ysx$offset); y <- readBin(con, "double", n, size = 8L, endian = "little"); close(con)
    xpath <- opt$raw; xoff <- xs$offset; src <- opt$raw
  } else {
    n <- as.integer(opt$n); p <- as.integer(opt$p); stopifnot(file.size(opt$x) == 8 * n * as.numeric(p), file.size(opt$y) == 8 * n)
    y <- readBin(opt$y, "double", n, size = 8L, endian = "little"); xpath <- opt$x; xoff <- 0; src <- opt$x
  }
  res <- s1_data_diag(xpath, xoff, n, p, y, S0, beta, sigma, as.integer(opt$chunk %||% 20000L))
  res$source <- src; res$truth <- opt$truth; res$wall_sec <- proc.time()[["elapsed"]] - t0
  res$definition <- list(z = "z_j = sqrt(n-1) r_j = xs_j' ys / sqrt(n-1); xs, ys standardised as the engine's prep (centre, sample SD n-1); null ~ N(0,1)",
                         z_engine = "xs_j' ys = (n-1) r_j (data.bin section z)", t = "r_j sqrt((n-2)/(1-r_j^2))",
                         beta_min_ratio = "min|beta_S0| / (sigma sqrt(log p / n)) (harness/diagnostics.R diag_dataset)")
  tmp <- sprintf("%s.tmp.%d", opt$out, Sys.getpid())
  writeLines(toJSON(res, auto_unbox = TRUE, digits = I(17), pretty = TRUE, na = "null"), tmp)
  if (!file.rename(tmp, opt$out)) stop("rename failed: ", opt$out)
  cat(sprintf("s1_data_diag: n=%d p=%d max null |z| = %.4f (col %d), min true |z| = %.3f, beta_min ratio = %.4f, %.1f s -> %s\n", n, p,
              res$max_null_abs_z, res$max_null_col, res$min_true_abs_z, res$beta_min_ratio, res$wall_sec, opt$out))
  invisible(res)
}

if (sys.nframe() == 0L && any(grepl("^--file=.*s1_data_diag\\.R$", commandArgs(FALSE)))) main()
