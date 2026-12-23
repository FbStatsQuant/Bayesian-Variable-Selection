# test_gen_equiv.R -- (a) gen_s1_1m.R reproduces generate.R::gen_data() bit for bit on a tiny S1-like row (n = 50, p = 200).
#   Rscript test_gen_equiv.R SCRATCH_DIR
# Compares, for the argument-built row and for the --from-settings row (a temporary settings.tsv holding S1_01 shrunk to n = 50, p = 200,
# every other column of the settings.tsv row unchanged): X.f64 / y.f64 against gen_data() (identical doubles AND identical bytes), data_seed,
# support, beta_support, sigma2, meta fields, data_md5 against digest::digest(list(X, y), algo = "md5") (run_one.R:39), the streamed md5
# against digest(), sha256 of the files, and the sizes (8 n p, 8 n). Exits non-zero on any failure.
args <- commandArgs(TRUE); scratch <- args[1]; stopifnot(nzchar(scratch)); dir.create(scratch, recursive = TRUE, showWarnings = FALSE)
here <- local({ f <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1]); normalizePath(dirname(f)) })
p1 <- normalizePath(file.path(here, "..")); harness <- normalizePath(file.path(p1, "..", "S1S2", "harness"))
suppressPackageStartupMessages(library(jsonlite))
source(file.path(p1, "gen_s1_1m.R"))                       # defines make_row, data_md5, ...; main() does not run when sourced
source(file.path(harness, "generate.R"))
fails <- 0L
ok <- function(cond, msg) { cat(sprintf("[%s] %s\n", if (isTRUE(cond)) "PASS" else "FAIL", msg)); if (!isTRUE(cond)) fails <<- fails + 1L }
rd <- function(f, k) readBin(f, "double", k, size = 8L, endian = "little")

run_cli <- function(extra, out) {
  rc <- system2("Rscript", c(shQuote(file.path(p1, "gen_s1_1m.R")), "--out", shQuote(out), extra), stdout = file.path(out, "..", "cli.out"), stderr = file.path(out, "..", "cli.err"))
  rc
}

check_dir <- function(out, row, rep, label) {
  ref <- gen_data(row, rep); n <- nrow(ref$X); p <- ncol(ref$X)
  gj <- fromJSON(file.path(out, "gen.json"), simplifyVector = TRUE)
  ok(file.size(file.path(out, "X.f64")) == 8 * n * p && file.size(file.path(out, "y.f64")) == 8 * n, paste(label, ": file sizes 8np, 8n"))
  X <- matrix(rd(file.path(out, "X.f64"), n * p), n, p); y <- rd(file.path(out, "y.f64"), n)
  ok(identical(X, ref$X), paste(label, ": X identical to gen_data()$X (column-major)"))
  ok(identical(y, ref$y), paste(label, ": y identical to gen_data()$y"))
  ok(identical(readBin(file.path(out, "X.f64"), "raw", 8 * n * p), writeBin(as.vector(ref$X), raw(), size = 8L, endian = "little")), paste(label, ": X bytes = little-endian dump"))
  ok(gj$data_seed == ref$data_seed && gj$data_seed == 500000000 + 1e6 * row$suite + 1e3 * row$cell + rep, paste(label, ": data_seed", gj$data_seed))
  ok(identical(as.integer(gj$support), as.integer(ref$support)) && isTRUE(all.equal(gj$beta_support, ref$beta[ref$support], tolerance = 0)), paste(label, ": support / beta_support"))
  ok(gj$sigma2 == ref$sigma2 && gj$n == n && gj$p == p && gj$rep == rep, paste(label, ": sigma2, n, p, rep"))
  ok(isTRUE(all.equal(gj$meta$nu_pop, ref$meta$nu_pop, tolerance = 1e-15)) && isTRUE(all.equal(gj$meta$nu_sample, ref$meta$nu_sample, tolerance = 1e-15)), paste(label, ": nu_pop, nu_sample", signif(gj$meta$nu_pop, 6), signif(gj$meta$nu_sample, 6)))
  md5 <- digest::digest(list(ref$X, ref$y), algo = "md5")
  ok(identical(gj$data_md5$value, md5), paste(label, ": data_md5 = digest(list(X, y)) =", md5))
  ok(identical(gj$X_sha256, digest::digest(file.path(out, "X.f64"), algo = "sha256", file = TRUE)) && identical(gj$y_sha256, digest::digest(file.path(out, "y.f64"), algo = "sha256", file = TRUE)), paste(label, ": X_sha256 / y_sha256 of the files"))
  ok(identical(data_md5(ref$X, ref$y, "stream")$value, md5), paste(label, ": streamed md5 == digest md5 (the > 2 GB path)"))
  ok(identical(gj$settings_row$setting_id, row$setting_id) && gj$settings_row$s0 == 10 && identical(gj$settings_row$beta_type, "griffin") && identical(gj$settings_row$sigma2_rule, "fixed_1"), paste(label, ": settings row columns"))
  ref
}

# ---- (1) row built from arguments (as for the p = 10^6 cells)
o1 <- file.path(scratch, "args"); dir.create(o1, showWarnings = FALSE)
rc <- run_cli(c("--n", "50", "--p", "200", "--snr", "2", "--cell", "901", "--rep", "1", "--md5", "digest"), o1); ok(rc == 0, "CLI (arguments) exit 0")
row1 <- make_row(50L, 200L, 2, 0.6, 901L, 1L)
ok(identical(names(row1), SETTINGS_COLS) && identical(names(row1), names(read_settings(file.path(harness, "..", "specs", "settings.tsv")))), "built row has exactly the settings.tsv columns, in order")
r1 <- check_dir(o1, row1, 1L, "args n50 p200 snr2")
# ---- (2) an existing S1 row by setting_id (temporary settings.tsv: S1_01 with n = 50, p = 200)
tab <- read_settings(file.path(harness, "..", "specs", "settings.tsv")); r01 <- tab[tab$setting_id == "S1_01", ]
r01$n <- 50L; r01$p <- 200L; r01$setting_id <- "S1_01_tiny"
tf <- file.path(scratch, "settings_tiny.tsv"); write.table(r01, tf, sep = "\t", quote = FALSE, row.names = FALSE, na = "NA")
o2 <- file.path(scratch, "fromset"); dir.create(o2, showWarnings = FALSE)
rc <- run_cli(c("--from-settings", "S1_01_tiny", "--settings", shQuote(tf), "--rep", "3", "--md5", "stream"), o2); ok(rc == 0, "CLI (--from-settings, --md5 stream) exit 0")
row2 <- read_settings(tf)[1, ]
r2 <- check_dir(o2, row2, 3L, "from-settings S1_01_tiny rep3")
# ---- (3) the real S1_07 row: only its parameters and seed formula (no generation at n = 500)
t07 <- tab[tab$setting_id == "S1_07", ]
ok(t07$n == 500 && t07$p == 5000 && t07$snr == 2 && t07$cell == 7 && data_seed_of(1L, 7L, 1L) == 501007001, "S1_07 row: n 500, p 5000, SNR 2; rep-1 data seed 501007001")
ok(abs(unlist(gen_beta(t07))[1] - 2 * sqrt(log(5000) / 500) * 2) < 1e-15, "S1_07 beta_1 = SNR sqrt(log p / n) * 2")
cat(sprintf("test_gen_equiv: %d failure(s)\n", fails)); quit(status = if (fails) 1L else 0L)
