# s1_score.R -- score models with the frozen SMC-BVS v3.1.1 R core, exactly as Experiments/S1S2/smc/fit_smcbvs.R::diag_smcbvs does.
# SMALL p ONLY (p <= 5000 intended; REFUSED above 20000): the core's v3_context allocates a DENSE p x p Gram (cpp/v3_score.h:44,
# `D.G.assign(p * p, 0.0)`, 8 p^2 bytes: 0.2 GB at p = 5000, 3.2 GB at p = 20000, 80 GB at p = 10^5, 8 TB at p = 10^6). It is the
# cross-check of the engine's score at the p = 5000 identity rung (ADVISER_B M1); at p = 10^5 and 10^6 the scores are the ENGINE's
# (eval.bin.json selection.F_S0 / F_hpm; eval-only rescoring of other models: s1_truth_variants.py). The data diagnostics that must
# work at p = 10^6 (max null |z|, beta_min ratio) are in s1_data_diag.R, which does not use the core.
#
#   Rscript s1_score.R --dir GENDIR --models models.json --out score.json [--core DIR]
#   Rscript s1_score.R --x X.f64 --y y.f64 --gen gen.json --models models.json --out score.json
#   (R API:  source("s1_score.R"); r <- s1_score(X, y, models = list(S0 = 1:10, MPM = c(1:9, 77))))
#
# SCORER (verbatim recipe of diag_smcbvs, fit_smcbvs.R:100-110): pre <- v3_preprocess(X, y, dup_components = FALSE);
#   ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE); K <- min(length(pre$kept), floor(n / 2));
#   r <- v3_score(ctx, sort(S)) -> F = log prior + log marginal (the quantity the sampler targets), log_m, log_prior, Q.
#   A model with |S| > K, or containing a column dropped by preprocessing, gets F = NA and a `note` (as diag_smcbvs).
#   Core: SMCBVS_CORE_DIR (env) or --core, default /home/fb31/Bayesian-Variable-Selection/_local/engineering/ext/smcbvs_core@7100bb3b
#   (frozen; sourced read-only: v3.R loads its compiled cache from <core>/.cpp_cache; if that cache is missing this script
#   REFUSES to build it inside the frozen directory -- copy the core to scratch and pass --core).
#   Which models: models.json = {"S0": [1,..,10], "MPM": [...], "HPM": [...]}  or  {"models": {...}}  or  [[...], [...]]  or
#   [{"name": "S0", "model": [...]}, ...]  (1-based original columns; [] is the empty model).
#
# OUTPUT score.json:
#   {"core": {dir, tag}, "n", "p", "K", "p_kept", "dropped": [...], "R_version", "yscale2", "a0", "b0",
#    "scores": [{"name", "model", "size", "F", "log_m", "log_prior", "Q", "note"}...],      # in the input order
#    "F": {name: F}}
#   yscale2, a0, b0: the noise sigma-hat is sqrt((b0 + Q/2) / (a0 + n/2 - 1) * yscale2) (diag_smcbvs; s1_result.py computes it).
#
# MEMORY: X (8 n p) + the standardised copy + the dense Gram 8 p^2 (p = 5000, n = 500: 20 MB + 20 MB + 0.2 GB, a few seconds).
#   Run it nice -n 19 with OMP_NUM_THREADS <= 4.

suppressPackageStartupMessages(library(jsonlite))
`%||%` <- function(a, b) if (is.null(a)) b else a
S1_CORE_DEFAULT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/ext/smcbvs_core@7100bb3b"

s1_load_core <- function(core = Sys.getenv("SMCBVS_CORE_DIR", S1_CORE_DEFAULT)) {
  if (exists("v3_score", mode = "function") && exists(".v3cpp", envir = globalenv())) return(invisible(core))
  if (!length(list.files(file.path(core, ".cpp_cache"), pattern = "^READY$", recursive = TRUE)))
    stop("no compiled cache (.cpp_cache/*/READY) under ", core, ": refusing to build inside the frozen core; copy it to scratch and pass --core")
  Sys.setenv(V3_CORE_DIR = core)
  source(file.path(core, "v3.R"), local = FALSE)             # same as fit_smcbvs.R:fit_smcbvs_inner
  invisible(core)
}

# ---- models.json -> list(list(name, model))
s1_parse_models <- function(m) {
  if (is.list(m) && !is.null(names(m)) && "models" %in% names(m)) m <- m$models
  as_int <- function(v) as.integer(unlist(v))
  if (is.list(m) && !is.null(names(m)) && all(nzchar(names(m)))) return(Map(function(nm, v) list(name = nm, model = sort(as_int(v))), names(m), m, USE.NAMES = FALSE))
  lapply(seq_along(m), function(i) {
    e <- m[[i]]
    if (is.list(e) && !is.null(names(e)) && "model" %in% names(e)) list(name = as.character(e$name %||% paste0("model", i)), model = sort(as_int(e$model)))
    else list(name = paste0("model", i), model = sort(as_int(e)))
  })
}

# ---- the core scorer (diag_smcbvs's recipe)
s1_make_scorer <- function(X, y) {      # note: the caller's reference to X is not released here; s1_score does it (see MEMORY)
  n <- nrow(X)
  pre <- v3_preprocess(X, y, dup_components = FALSE)
  if (!identical(pre$status, "ok")) stop("v3_preprocess: ", pre$status, " ", pre$reason %||% "")
  ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
  K <- min(length(pre$kept), floor(n / 2))
  yscale2 <- sum((y - mean(y))^2) / sum(pre$y^2)       # engine works on standardised y (diag_smcbvs: back to the scale of y)
  score <- function(S) {
    S <- sort(as.integer(S))
    if (length(S) > K) return(list(F = NA_real_, Q = NA_real_, log_m = NA_real_, log_prior = NA_real_, note = "|S| > K: infeasible under the engine prior"))
    if (!all(S %in% pre$kept)) return(list(F = NA_real_, Q = NA_real_, log_m = NA_real_, log_prior = NA_real_, note = "S contains a column dropped by preprocessing"))
    r <- v3_score(ctx, S)
    list(F = r$F, Q = r$Q, log_m = r$log_m, log_prior = r$log_prior, note = NA_character_)
  }
  list(score = score, K = K, yscale2 = yscale2, p_kept = length(pre$kept), dropped = pre$dropped, hold = list(pre, ctx))   # hold keeps pre/ctx alive
}

# ---- main API. X: n x p double matrix, y: n vector. models: named list / list of int vectors. Returns the score.json list.
S1_P_MAX_CORE <- 20000L

s1_score <- function(X, y, models, core = Sys.getenv("SMCBVS_CORE_DIR", S1_CORE_DEFAULT)) {
  n <- nrow(X); p <- ncol(X)
  if (p > S1_P_MAX_CORE) stop(sprintf("s1_score.R: p = %d > %d refused. The frozen core's v3_context builds a dense p x p Gram (8 p^2 bytes = %.0f GB here). ",
    p, S1_P_MAX_CORE, 8 * as.numeric(p)^2 / 1e9), "Use the engine's own F (eval.bin.json selection.F_S0 / F_hpm; s1_truth_variants.py for other models).")
  s1_load_core(core)
  ml <- s1_parse_models(models)
  res <- list(core = list(dir = core, tag = "method-v3.1.1-listpip (core tree 61b0a582)"), n = n, p = p, R_version = R.version.string)
  sc <- s1_make_scorer(X, y)
  rm(X); invisible(gc())                 # raw X no longer needed (when X was passed as a promise, e.g. s1_score(read_X(), ...), this frees it)
  res$K <- sc$K; res$yscale2 <- sc$yscale2; res$a0 <- 0.01; res$b0 <- 0.01   # IG(a0, b0) on sigma^2 (diag_smcbvs; v3_score.h Data defaults)
  res$p_kept <- sc$p_kept; res$dropped <- as.integer(sc$dropped)
  res$scores <- lapply(ml, function(m) { r <- sc$score(m$model); list(name = m$name, model = m$model, size = length(m$model), F = r$F, log_m = r$log_m,
                                                                         log_prior = r$log_prior, Q = r$Q, note = r$note) })
  res$F <- setNames(lapply(res$scores, `[[`, "F"), vapply(res$scores, `[[`, "", "name"))
  res
}

read_f64 <- function(path, count, offset = 0) {
  stopifnot(file.size(path) >= offset + 8 * count)
  con <- file(path, "rb"); on.exit(close(con)); if (offset > 0) seek(con, offset, rw = "read")
  v <- numeric(count); done <- 0; step <- 2^27                      # 128M doubles = 1 GB per readBin call
  while (done < count) { k <- min(step, count - done); v[(done + 1):(done + k)] <- readBin(con, "double", k, size = 8L, endian = "little"); done <- done + k }
  v
}

main <- function(argv = commandArgs(TRUE)) {
  opt <- list(); i <- 1
  while (i <= length(argv)) { opt[[sub("^--", "", argv[i])]] <- argv[i + 1]; i <- i + 2 }
  if (is.null(opt$models) || is.null(opt$out) || (is.null(opt$dir) && is.null(opt$gen) && is.null(opt$raw))) stop("usage: --dir GENDIR | --raw raw.bin | --x F --y F --gen JSON ; --models JSON --out JSON [--core DIR]")
  t0 <- proc.time()[["elapsed"]]
  models <- fromJSON(opt$models, simplifyVector = FALSE)
  if (!is.null(opt$raw)) {                                       # raw.bin: dims and payload offsets from the container (functions of s1_data_diag.R)
    src_dir <- local({ f <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1]); dirname(normalizePath(f)) })
    source(file.path(src_dir, "s1_data_diag.R"))
    xs <- container_section(opt$raw, "X_cm"); ys <- container_section(opt$raw, "y")
    n <- as.integer(xs$dims[1]); p <- as.integer(xs$dims[2]); xp <- opt$raw; xoff <- xs$offset; yp <- opt$raw; yoff <- ys$offset; gen <- list()
  } else {
    xp <- opt$x %||% file.path(opt$dir, "X.f64"); yp <- opt$y %||% file.path(opt$dir, "y.f64"); gp <- opt$gen %||% file.path(opt$dir, "gen.json")
    gen <- fromJSON(gp, simplifyVector = TRUE); n <- as.integer(gen$n); p <- as.integer(gen$p); xoff <- 0; yoff <- 0
  }
  if (p > S1_P_MAX_CORE) stop(sprintf("s1_score.R: p = %d > %d refused (dense p x p Gram in the frozen core's v3_context: %.0f GB). Use the engine's F (eval.bin.json; s1_truth_variants.py).", p, S1_P_MAX_CORE, 8 * as.numeric(p)^2 / 1e9))
  y <- read_f64(yp, n, yoff)
  read_X <- function() { X <- read_f64(xp, as.numeric(n) * p, xoff); dim(X) <- c(n, p); X }
  res <- s1_score(read_X(), y, models, core = opt$core %||% Sys.getenv("SMCBVS_CORE_DIR", S1_CORE_DEFAULT))
  res$setting_id <- gen$setting_id; res$rep <- gen$rep; res$data_seed <- gen$data_seed; res$wall_sec <- proc.time()[["elapsed"]] - t0
  tmp <- sprintf("%s.tmp.%d", opt$out, Sys.getpid())
  writeLines(toJSON(res, auto_unbox = TRUE, digits = I(17), pretty = TRUE, na = "null", null = "null"), tmp)
  if (!file.rename(tmp, opt$out)) stop("rename failed: ", opt$out)
  cat(sprintf("s1_score: %d models scored (n=%d p=%d K=%d) in %.1f s -> %s\n", length(res$scores), n, p, res$K, res$wall_sec, opt$out))
  invisible(res)
}

if (sys.nframe() == 0L && any(grepl("^--file=.*s1_score\\.R$", commandArgs(FALSE)))) main()
