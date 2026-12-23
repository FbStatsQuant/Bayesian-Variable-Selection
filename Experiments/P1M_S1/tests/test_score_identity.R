# test_score_identity.R -- (c) s1_score.R gives the same F as calling the frozen core's v3_score directly (diag_smcbvs's recipe).
#   Rscript test_score_identity.R SCRATCH_DIR     (SCRATCH_DIR holds g/ = a gen_s1_1m.R output dir; created here if missing)
# Models: S0, S0 minus a column, S0 plus a null, the empty model, a random 10-set, an oversized model (|S| > K -> NA + note).
# Compares F, log_m, log_prior, Q bit for bit; the CLI (--dir / --models / --out, and --raw raw.bin) against the R API; the refusal above
# p = 20000 (dense Gram); and s1_data_diag.R (no core: max null |z|, min true |z|, beta_min ratio; chunked, from X.f64 and from raw.bin)
# against cor() computed directly. The engine's own z (data.bin) is compared in run_tiny_pipeline.sh.
args <- commandArgs(TRUE); scratch <- args[1]; dir.create(scratch, recursive = TRUE, showWarnings = FALSE)
here <- local({ f <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1]); normalizePath(dirname(f)) })
p1 <- normalizePath(file.path(here, ".."))
suppressPackageStartupMessages(library(jsonlite))
fails <- 0L
ok <- function(cond, msg) { cat(sprintf("[%s] %s\n", if (isTRUE(cond)) "PASS" else "FAIL", msg)); if (!isTRUE(cond)) fails <<- fails + 1L }
g <- file.path(scratch, "g"); dir.create(g, showWarnings = FALSE)
if (!file.exists(file.path(g, "gen.json")))
  stopifnot(system2("Rscript", c(shQuote(file.path(p1, "gen_s1_1m.R")), "--out", shQuote(g), "--n", "50", "--p", "200", "--snr", "2", "--cell", "901"), stdout = FALSE) == 0)
gen <- fromJSON(file.path(g, "gen.json"), simplifyVector = TRUE); n <- gen$n; p <- gen$p
rd <- function(f, k) readBin(f, "double", k, size = 8L, endian = "little")
X <- matrix(rd(file.path(g, "X.f64"), n * p), n, p); y <- rd(file.path(g, "y.f64"), n)
S0 <- gen$support
set.seed(7); rnd <- sort(sample(p, 10))
models <- list(S0 = S0, S0_minus_10 = setdiff(S0, 10), S0_plus_11 = c(S0, 11L), empty = integer(0), random = rnd, big = 1:30)
writeLines(toJSON(lapply(models, as.integer), auto_unbox = FALSE), file.path(scratch, "models.json"))
rc <- system2("Rscript", c(shQuote(file.path(p1, "s1_score.R")), "--dir", shQuote(g), "--models", shQuote(file.path(scratch, "models.json")), "--out", shQuote(file.path(scratch, "score.json"))), stdout = FALSE)
ok(rc == 0, "s1_score.R CLI exit 0")
sj <- fromJSON(file.path(scratch, "score.json"), simplifyVector = FALSE)
# ---- direct, in this process: the recipe of fit_smcbvs.R::diag_smcbvs
Sys.setenv(V3_CORE_DIR = "/home/fb31/Bayesian-Variable-Selection/_local/engineering/ext/smcbvs_core@7100bb3b")
source(file.path(Sys.getenv("V3_CORE_DIR"), "v3.R"), local = FALSE)
pre <- v3_preprocess(X, y, dup_components = FALSE)
ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
K <- min(length(pre$kept), floor(n / 2))
ok(sj$K == K && sj$p_kept == length(pre$kept), sprintf("K = %d, p_kept = %d as the direct recipe", K, length(pre$kept)))
byname <- setNames(sj$scores, vapply(sj$scores, function(s) s$name, ""))
for (nm in names(models)) {
  S <- sort(as.integer(models[[nm]])); s <- byname[[nm]]
  if (length(S) > K) { ok(is.null(s$F) && !is.null(s$note), sprintf("%s: |S| = %d > K = %d -> F null + note", nm, length(S), K)); next }
  d <- v3_score(ctx, S)
  same <- function(a, b) identical(as.numeric(a), as.numeric(b))        # JSON gives Q = 49 as integer
  ok(same(s$F, d$F) && same(s$log_m, d$log_m) && same(s$log_prior, d$log_prior) && same(s$Q, d$Q),
     sprintf("%-12s F %.10f == v3_score F %.10f (log_m, log_prior, Q identical)", nm, s$F, d$F))
}
# ---- R API in-process equals the CLI; the CLI on raw.bin (when the pipeline test wrote one) equals the CLI on the flat files
source(file.path(p1, "s1_score.R"))
api <- s1_score(X, y, models)
ok(identical(vapply(api$scores[1:5], function(s) s$F, 0), vapply(sj$scores[1:5], function(s) s$F, 0)), "R API F == CLI F")
ok(isTRUE(all.equal(sj$yscale2, sum((y - mean(y))^2) / sum(pre$y^2), tolerance = 1e-14)), "yscale2")
r <- tryCatch(s1_score(matrix(0, 4, 20001), numeric(4), list(S = 1)), error = function(e) conditionMessage(e))
ok(is.character(r) && grepl("refused", r) && grepl("dense p x p Gram", r), "p = 20001 refused with a clear message")
# ---- s1_data_diag.R (no core)
tj <- file.path(g, "truth.json")
if (file.exists(tj)) writeLines(readLines(tj), file.path(scratch, "truth.json")) else writeLines(toJSON(list(S0 = S0, beta = gen$beta_support, sigma = sqrt(gen$sigma2)), auto_unbox = TRUE, digits = I(17)), file.path(scratch, "truth.json"))
for (ch in c(37L, 20000L)) {
  rc <- system2("Rscript", c(shQuote(file.path(p1, "s1_data_diag.R")), "--x", shQuote(file.path(g, "X.f64")), "--y", shQuote(file.path(g, "y.f64")), "--n", n, "--p", p,
                              "--truth", shQuote(file.path(scratch, "truth.json")), "--out", shQuote(file.path(scratch, "diag.json")), "--chunk", ch), stdout = FALSE)
  dj <- fromJSON(file.path(scratch, "diag.json"), simplifyVector = TRUE)
  rj <- drop(cor(X, y)); zz <- sqrt(n - 1) * rj; nullc <- setdiff(seq_len(p), S0); tt <- rj * sqrt((n - 2) / (1 - rj^2))
  ok(rc == 0 && isTRUE(all.equal(dj$max_null_abs_z, max(abs(zz[nullc])), tolerance = 1e-12)) && dj$max_null_col == nullc[which.max(abs(zz[nullc]))],
     sprintf("chunk %d: max null |z| = %.6f at column %d == sqrt(n-1) cor(x_j, y) computed directly", ch, dj$max_null_abs_z, dj$max_null_col))
  ok(isTRUE(all.equal(dj$max_null_abs_t, max(abs(tt[nullc])), tolerance = 1e-12)) && isTRUE(all.equal(dj$min_true_abs_z, min(abs(zz[S0])), tolerance = 1e-12)), sprintf("chunk %d: max null |t|, min true |z|", ch))
  ok(isTRUE(all.equal(dj$max_null_abs_z_engine, (n - 1) * max(abs(rj[nullc])), tolerance = 1e-12)), sprintf("chunk %d: engine z = (n-1) r_j", ch))
}
bmin <- min(abs(gen$beta_support))
ok(isTRUE(all.equal(dj$beta_min_ratio, bmin / (sqrt(gen$sigma2) * sqrt(log(p) / n)), tolerance = 1e-14)) && isTRUE(all.equal(dj$beta_min_ratio, 2 * gen$snr)), sprintf("beta_min ratio %.6f = min|beta| / (sigma sqrt(log p / n)) = 2 SNR = %g", dj$beta_min_ratio, 2 * gen$snr))
rawp <- file.path(scratch, "g", "raw.bin")
if (file.exists(rawp)) {
  rc <- system2("Rscript", c(shQuote(file.path(p1, "s1_data_diag.R")), "--raw", shQuote(rawp), "--truth", shQuote(file.path(scratch, "truth.json")), "--out", shQuote(file.path(scratch, "diag_raw.json")), "--chunk", 50), stdout = FALSE)
  d2 <- fromJSON(file.path(scratch, "diag_raw.json"), simplifyVector = TRUE)
  ok(rc == 0 && identical(d2$max_null_abs_z, dj$max_null_abs_z) && d2$max_null_col == dj$max_null_col, "s1_data_diag.R --raw raw.bin == --x X.f64")
}
cat(sprintf("test_score_identity: %d failure(s)\n", fails)); quit(status = if (fails) 1L else 0L)
