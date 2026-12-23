# make_data.R -- write the data sets of one cell: slots k_from..k_to of design g at p.
#   Rscript make_data.R --root ROOT --bundle BUNDLE --g 3 --p 18 --k_from 1 --k_to 1 [--threads 4]
# Output: ROOT/data/<id>/{X.bin,y.bin,meta.json}; for D3 also ROOT/data/search_g3_p<p>.json with every t, f, failure and
# reserve. An existing data set is checked, not rewritten. The D3 search continues where it stopped, so slot 1 made at the
# gate stays what it was.
sd0 <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
source(file.path(sd0, "common.R")); source(file.path(sd0, "design.R"))
a <- args_list()
root <- need(a, "root"); bundle <- need(a, "bundle"); threads <- as.integer(a$threads %||% 1)
g <- as.integer(need(a, "g")); p <- as.integer(need(a, "p")); ks <- as.integer(need(a, "k_from")):as.integer(need(a, "k_to"))
stopifnot(ks >= 1, ks <= N_SLOTS)
v <- verify_bundle(bundle); if (!v$ok) stop(v$message)
dir.create(file.path(root, "data"), recursive = TRUE, showWarnings = FALSE)

write_dataset <- function(k, r, t = NA_real_, f_search = NA_real_) {
  id <- dataset_id(g, p, k); seed <- data_seed(g, p, r); pos <- positions(p)
  beta <- coefficients_of(g, p, t)
  z <- draw_xe(g, p, seed); y <- make_y(z$X, z$e, beta)
  out <- file.path(root, "data", id)
  if (dir.exists(out)) {
    old <- read_dataset(out)                                          # stops if the files are damaged
    if (!identical(old$X, z$X) || !identical(old$y, y)) stop("existing data set ", id, " differs from the generator")
    cat("exists, checked:", id, "\n"); return(invisible())
  }
  tmp <- paste0(out, ".tmp", Sys.getpid()); dir.create(tmp)
  write_bin(z$X, file.path(tmp, "X.bin")); write_bin(y, file.path(tmp, "y.bin"))
  write_json(list(id = id, test = design_mode() == "test", i = row_index(g, p, k), g = g, design = DESIGN_NAME[g], n = nrow(z$X), p = p,
                  k = k, r = r, reserve = r > N_SLOTS, data_seed = seed, positions = as.list(pos), beta = beta, true_model = I(which(beta != 0)),
                  t = t, f_search = f_search, snr = snr_of(g, p, beta), sigma2 = 1, rng_kind = RNGkind(), r_version = R.version.string,
                  sha256_X = sha256_file(file.path(tmp, "X.bin")), sha256_y = sha256_file(file.path(tmp, "y.bin")), code = v),
             file.path(tmp, "meta.json"))
  if (!file.rename(tmp, out)) stop("could not write ", out)
  cat("written:", id, "\n")
}

if (g != 3L) {
  for (k in ks) write_dataset(k, r = k)
} else {
  source(file.path(bundle_paths(bundle)$enum, "lowp_enum.R"))
  lowp_load(bundle_paths(bundle)$core)
  col_c <- positions(p)[["c"]]
  evaluate <- function(r) {
    t0 <- proc.time()
    z <- draw_xe(g, p, data_seed(g, p, r))
    f <- function(t) {
      ex <- lowp_exact(z$X, list(y = make_y(z$X, z$e, coefficients_of(g, p, t))), top = 2, threads = threads, core_dir = bundle_paths(bundle)$core)
      stopifnot(ex$y$status == "exact")
      ex$y$pip[[as.character(col_c)]]
    }
    x <- d3_search(f)
    dt <- proc.time() - t0
    x$data_seed <- data_seed(g, p, r); x$elapsed_s <- dt[["elapsed"]]; x$cpu_s <- sum(dt[c("user.self", "sys.self")]); x$threads <- threads
    cat(sprintf("D3 p=%d r=%d: %s, %d midpoints, %.1f s\n", p, r, if (x$success) "success" else x$failure, x$n_midpoints, x$elapsed_s))
    x
  }
  file <- file.path(root, "data", sprintf("search_g%d_p%d.json", g, p))
  save_state <- function(entries) {
    ns <- sum(vapply(entries, function(x) isTRUE(x$success), NA))
    write_json(list(g = g, p = p, test = design_mode() == "test", n_tried = length(entries), n_success = ns,
                    exhausted = length(entries) == R_MAX_D3 && ns < N_SLOTS, entries = entries), file)
  }
  entries <- if (file.exists(file)) jsonlite::fromJSON(file, simplifyVector = FALSE)$entries else list()
  for (r in seq_along(entries)) if (entries[[r]]$r != r || entries[[r]]$data_seed != data_seed(g, p, r)) stop("search file does not fit this design")
  entries <- d3_fill(entries, want = max(ks), evaluate, save_state)
  for (x in entries) if (isTRUE(x$success) && x$slot %in% ks) write_dataset(x$slot, r = x$r, t = x$t, f_search = x$f)
  ns <- sum(vapply(entries, function(x) isTRUE(x$success), NA))
  if (ns < max(ks)) cat("the 20 reserves ran out: the cell has", ns, "data sets\n")
}
