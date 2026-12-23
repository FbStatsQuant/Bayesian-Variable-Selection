# gen_s1_1m.R -- S1 data generator for the P1M (p = 10^6) test: flat little-endian f64 files + a json record.
#
#   Rscript gen_s1_1m.R --out DIR --n 500 --p 1000000 --snr 2 [--rho 0.6] [--cell 901] [--rep 1] [--suite 1]
#                       [--setting-id P1M_S1_c901] [--md5 auto|stream|digest|none] [--harness DIR] [--tag NAME]
#   Rscript gen_s1_1m.R --out DIR --from-settings S1_07 --rep 1 [--settings FILE]      # an existing S1 row
#
# WHAT IT DOES. Sources Experiments/S1S2/harness/generate.R UNCHANGED (path: --harness, default ../S1S2/harness
# next to this script's folder) and calls gen_data(row, rep) on one settings row. The row is either
#   (a) built from the arguments with exactly the columns of Experiments/S1S2/specs/settings.tsv
#       (setting_id suite cell n p s0 rho snr nu beta_type sigma2_rule citation label nu_pop; s0 = 10, nu = NA,
#       beta_type "griffin", sigma2_rule "fixed_1", suite 1 -- the S1 DGP of generate.R: beta = SNR sqrt(log p / n)
#       (2,-3,2,2,-3,3,-2,3,-2,3,0,...), sigma^2 = 1, AR(1) rho = 0.6 by the exact recursion), or
#   (b) taken from settings.tsv by setting_id (--from-settings S1_07), n/p/snr/... are then the table's.
# data_seed = 5e8 + 1e6 suite + 1e3 cell + rep (generate.R data_seed_of). Output files in --out:
#   X.f64     raw little-endian float64, column-major n x p (the engine's X_cm payload), no header
#   y.f64     raw little-endian float64, n
#   gen.json  {n, p, rep, setting_id, cell, suite, snr, rho, s0, sigma2, data_seed, support (1-based), beta_support
#              (values on the support; beta is 0 elsewhere -- the full p-vector is not written), meta (generate.R's
#              meta list verbatim: nu_pop, nu_sample, pve_pop, ...), data_md5 {value, how, R_version, ...},
#              X_sha256, y_sha256 (sha256 of the two flat files, = the engine's data identity), files, bytes}
#   Each file is written to <name>.tmp.<pid>, then renamed.
#
# data_md5 = digest::digest(list(X, y), algo = "md5"), exactly what harness/run_one.R records (run_one.R:39, the
#   S1 harness record's data_md5). R's serialize() to a raw vector is limited to 2^31 - 1 bytes, so for X > 2 GB
#   (p = 10^6, n = 500: 4 GB) digest() cannot be called. --md5 stream (the default above ~1 GB) instead serialises
#   list(X, y) to a pipe `tail -c +15 | md5sum` with the same serializeVersion and nosharing setting that digest()
#   would use: same bytes (14-byte header skipped, as digest's skip = "auto"), so the same md5; the test
#   tests/test_gen_equiv.R checks stream == digest on small data. R_version is recorded: digest/serialize and the
#   RNG are R-version dependent in principle (the S1 md5 index is from R 4.5.2 on NOTS, md5_index.R); the sha256
#   of the flat files is the version-independent identity.
#
# MEMORY. gen_data builds Z = rnorm(n p) (8n p bytes) and copies it into the matrix, then the AR(1) recursion runs
#   in place: peak ~ 2 x 8 n p = 8 GB at n = 500, p = 10^6, then X alone (4 GB) while writing (column chunks of
#   --chunk columns, default 20000, copy 80 MB at n = 500). md5 streaming adds nothing resident. Total: <= ~9 GB.
#   Do not run with more than one such process per 16 GB.

suppressPackageStartupMessages(library(jsonlite))
`%||%` <- function(a, b) if (is.null(a)) b else a

parse_args <- function(a) {
  opt <- list(); i <- 1
  while (i <= length(a)) {
    if (!grepl("^--", a[i])) stop("bad argument: ", a[i])
    k <- sub("^--", "", a[i]); if (i == length(a)) stop("missing value for --", k)
    opt[[k]] <- a[i + 1]; i <- i + 2
  }
  opt
}

script_dir <- function() {
  f <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
  if (length(f)) normalizePath(dirname(f[1])) else getwd()
}

# the settings.tsv columns, in this order
SETTINGS_COLS <- c("setting_id", "suite", "cell", "n", "p", "s0", "rho", "snr", "nu", "beta_type", "sigma2_rule",
                   "citation", "label", "nu_pop")

make_row <- function(n, p, snr, rho = 0.6, cell = 901L, suite = 1L, setting_id = NULL, label = NULL) {
  stopifnot(suite == 1L)                         # S1 only (griffin beta, sigma^2 = 1)
  if (is.null(setting_id)) setting_id <- sprintf("P1M_S1_c%d", cell)
  if (is.null(label)) label <- sprintf("P1M S1 n=%d p=%d SNR=%s", n, p, format(snr))
  data.frame(setting_id = setting_id, suite = as.integer(suite), cell = as.integer(cell), n = as.integer(n),
             p = as.integer(p), s0 = 10L, rho = as.numeric(rho), snr = as.numeric(snr), nu = NA_real_,
             beta_type = "griffin", sigma2_rule = "fixed_1",
             citation = "Griffin2021 arXiv:1708.05678v3 Sec4.1 p13 (DGP of generate.R), P1M scale-up",
             label = label, nu_pop = NA_real_, stringsAsFactors = FALSE)[, SETTINGS_COLS]
}

# md5 of list(X, y) as digest::digest(list(X, y), algo = "md5") computes it. mode "stream" never builds the
# serialisation in memory. Returns list(value, how).
data_md5 <- function(X, y, mode = c("auto", "stream", "digest", "none")) {
  mode <- match.arg(mode)
  if (mode == "none") return(list(value = NA_character_, how = "none"))
  if (mode == "auto") mode <- if (as.numeric(object.size(X)) > 1e9) "stream" else "digest"
  if (mode == "digest") return(list(value = digest::digest(list(X, y), algo = "md5"), how = "digest::digest(list(X, y), algo = 'md5')"))
  ver <- digest:::.getSerializeVersion()
  ns <- isTRUE(digest:::.hasNoSharing())
  out <- tempfile("md5_", fileext = ".txt"); on.exit(unlink(out), add = TRUE)
  con <- pipe(sprintf("tail -c +15 | md5sum > %s", shQuote(out)), "wb")   # skip = 14, digest's set_skip(ascii = FALSE)
  if (ns) serialize(list(X, y), con, version = ver, nosharing = TRUE) else serialize(list(X, y), con, version = ver)
  close(con)
  v <- strsplit(readLines(out, n = 1L), " ")[[1]][1]
  list(value = v, how = sprintf("streamed serialize(list(X, y), version = %s%s) | tail -c +15 | md5sum (= digest::digest)", ver,
                                if (ns) ", nosharing = TRUE" else ""))
}

write_f64 <- function(path, X, chunk_cols = 20000L) {
  tmp <- sprintf("%s.tmp.%d", path, Sys.getpid())
  con <- file(tmp, "wb"); ok <- FALSE
  on.exit({ if (!ok) { try(close(con), silent = TRUE); unlink(tmp) } })
  if (is.matrix(X)) {
    p <- ncol(X); a <- 1L
    while (a <= p) { b <- min(p, a + chunk_cols - 1L); writeBin(as.vector(X[, a:b, drop = FALSE]), con, size = 8L, endian = "little"); a <- b + 1L }
  } else writeBin(as.numeric(X), con, size = 8L, endian = "little")
  flush(con); close(con)
  system2("sync", c("-d", tmp), stdout = FALSE, stderr = FALSE)    # best effort fsync of the data (coreutils sync -d)
  ok <- file.rename(tmp, path); if (!ok) stop("rename failed: ", path)
  invisible(file.size(path))
}

write_json_atomic <- function(path, obj) {
  tmp <- sprintf("%s.tmp.%d", path, Sys.getpid())
  writeLines(toJSON(obj, auto_unbox = TRUE, digits = I(17), pretty = TRUE, na = "null"), tmp)
  if (!file.rename(tmp, path)) stop("rename failed: ", path)
}

main <- function(argv = commandArgs(TRUE)) {
  opt <- parse_args(argv)
  sd0 <- script_dir()
  harness <- opt$harness %||% file.path(sd0, "..", "S1S2", "harness")
  if (!file.exists(file.path(harness, "generate.R"))) stop("generate.R not found under --harness ", harness)
  source(file.path(harness, "generate.R"))                   # UNCHANGED: gen_data, read_settings, data_seed_of
  if (is.null(opt$out)) stop("usage: --out DIR (--n N --p P --snr S | --from-settings SETTING_ID) [--rep R] ...")
  rep <- as.integer(opt$rep %||% 1L)
  if (!is.null(opt$`from-settings`)) {
    tab <- read_settings(opt$settings %||% file.path(harness, "..", "specs", "settings.tsv"))
    row <- tab[tab$setting_id == opt$`from-settings`, ]
    if (nrow(row) != 1) stop("setting not found: ", opt$`from-settings`)
  } else {
    for (k in c("n", "p", "snr")) if (is.null(opt[[k]])) stop("--", k, " is required (or --from-settings)")
    row <- make_row(as.integer(opt$n), as.integer(opt$p), as.numeric(opt$snr), as.numeric(opt$rho %||% 0.6),
                    as.integer(opt$cell %||% 901L), as.integer(opt$suite %||% 1L), opt$`setting-id`, opt$label)
  }
  dir.create(opt$out, recursive = TRUE, showWarnings = FALSE)
  d <- gen_data(row, rep)
  n <- nrow(d$X); p <- ncol(d$X)
  stopifnot(length(d$y) == n, is.double(d$X), is.double(d$y))
  xp <- file.path(opt$out, "X.f64"); yp <- file.path(opt$out, "y.f64")
  t0 <- proc.time()[["elapsed"]]
  write_f64(xp, d$X, as.integer(opt$chunk %||% 20000L)); write_f64(yp, d$y)
  md5 <- data_md5(d$X, d$y, opt$md5 %||% "auto")
  support <- as.integer(d$support)
  rec <- list(n = n, p = p, rep = rep, setting_id = row$setting_id, suite = as.integer(row$suite), cell = as.integer(row$cell),
              snr = as.numeric(row$snr), rho = as.numeric(row$rho), s0 = length(support), sigma2 = d$sigma2,
              data_seed = d$data_seed, support = support, beta_support = as.numeric(d$beta[support]),
              beta_note = "beta is 0 outside `support` (1-based); the full p-vector is not written",
              meta = d$meta,
              data_md5 = c(md5, list(R_version = R.version.string, digest_version = as.character(packageVersion("digest")))),
              files = list(X = "X.f64", y = "y.f64"), bytes = list(X = file.size(xp), y = file.size(yp)),
              layout = "raw little-endian float64, X column-major n x p, no header",
              settings_row = as.list(row), harness_generate_R = file.path(harness, "generate.R"),
              write_sec = proc.time()[["elapsed"]] - t0)
  rm(d); invisible(gc())
  rec$X_sha256 <- digest::digest(xp, algo = "sha256", file = TRUE)
  rec$y_sha256 <- digest::digest(yp, algo = "sha256", file = TRUE)
  write_json_atomic(file.path(opt$out, "gen.json"), rec)
  cat(sprintf("gen_s1_1m: %s rep %d n=%d p=%d seed=%d -> %s (X %.2f GB) md5=%s\n", row$setting_id, rep, n, p, rec$data_seed,
              opt$out, rec$bytes$X / 1e9, md5$value))
  invisible(rec)
}

if (sys.nframe() == 0L && any(grepl("^--file=.*gen_s1_1m\\.R$", commandArgs(FALSE)))) main()
