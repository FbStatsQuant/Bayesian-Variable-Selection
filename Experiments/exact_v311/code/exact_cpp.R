# exact_cpp.R -- the exact answer of the C++ program for one or more data sets, from their binary files.
#   Rscript exact_cpp.R --root ROOT --bundle BUNDLE --ids g1_p18_k01,g1_p18_k02 [--threads 4]
# Output: ROOT/exact/<id>.cpp.json, all numbers with 17 digits. An existing result for the same bytes and code is kept.
sd0 <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
source(file.path(sd0, "common.R"))
a <- args_list()
root <- need(a, "root"); bundle <- need(a, "bundle"); threads <- as.integer(a$threads %||% 1)
TOP <- 10000
v <- verify_bundle(bundle); if (!v$ok) stop(v$message)
b <- bundle_paths(bundle)
source(file.path(b$enum, "lowp_enum.R"))
lowp_load(b$core)                       # also checks that its copies of the score headers are the sampler's
dir.create(file.path(root, "exact"), recursive = TRUE, showWarnings = FALSE)

for (id in strsplit(need(a, "ids"), ",")[[1]]) {
  t0 <- proc.time()
  out <- file.path(root, "exact", paste0(id, ".cpp.json"))
  d <- read_dataset(file.path(root, "data", id))
  if (file.exists(out)) {
    old <- read_json(out)
    if (old$sha256_X == d$meta$sha256_X && old$sha256_y == d$meta$sha256_y && old$code$enum == v$enum) { cat("exists:", id, "\n"); next }
    stop(out, " was made from other data or code")
  }
  ex <- lowp_exact(d$X, list(y = d$y), top = TOP, threads = threads, core_dir = b$core)
  run <- attr(ex, "run"); e <- ex$y
  if (e$status != "exact") stop("C++ program did not finish: ", id)
  dt <- proc.time() - t0
  write_json(list(id = id, sha256_X = d$meta$sha256_X, sha256_y = d$meta$sha256_y, code = v,
    n = run$n, p = run$p, K = run$K, retained = I(run$orig), n_models = run$models_scored,
    log_Z = e$log_Z, log_m0 = e$log_m0, pip = I(unname(e$pip)), hpm = I(e$hpm), hpm_score = e$hpm_F, margin = e$margin, mpm = I(e$mpm),
    size_mass = I(exp(e$size_logmass)),                              # posterior mass of sizes 0..K
    recheck_mismatch = e$numerics$recheck_mismatch_F,
    threads = run$threads, elapsed_s = dt[["elapsed"]], cpu_s = sum(dt[c("user.self", "sys.self")]),
    top_model = I(e$top$model), top_score = I(e$top$F)), out)        # best models first, columns joined by ";"
  cat(sprintf("C++ %s: %.0f models, %.1f s\n", id, run$models_scored, dt[["elapsed"]]))
}
