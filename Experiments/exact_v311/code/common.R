# common.R -- small shared helpers: arguments, JSON with full double precision, hashes, atomic writing, data files,
# and the state of a fit on disk. Needs digest and jsonlite.

args_list <- function(argv = commandArgs(trailingOnly = TRUE)) {      # --name value pairs
  if (length(argv) %% 2 || !all(startsWith(argv[c(TRUE, FALSE)], "--"))) stop("arguments must be --name value pairs")
  setNames(as.list(argv[c(FALSE, TRUE)]), sub("^--", "", argv[c(TRUE, FALSE)]))
}
need <- function(a, name) { if (is.null(a[[name]])) stop("missing argument --", name); a[[name]] }
script_dir <- function() dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
`%||%` <- function(a, b) if (is.null(a)) b else a

sha256_file <- function(f) digest::digest(file = f, algo = "sha256")

# 17 significant digits: every double is read back exactly. Non-finite numbers become null.
to_json <- function(x) jsonlite::toJSON(x, digits = I(17), auto_unbox = TRUE, na = "null", null = "null", pretty = 1)
read_json <- function(f) jsonlite::fromJSON(f, simplifyVector = TRUE)
write_atomic <- function(text, file) {
  tmp <- paste0(file, ".tmp", Sys.getpid())
  writeLines(text, tmp)
  if (!file.rename(tmp, file)) stop("could not write ", file)
}
write_json <- function(x, file) write_atomic(to_json(x), file)

# --- the bundle: core/, enum/, oracle_score.py, code/ and SHA256SUMS, as built by deploy.sh ---------------------------
bundle_paths <- function(bundle) list(core = file.path(bundle, "core"), enum = file.path(bundle, "enum"),
                                      oracle = file.path(bundle, "oracle_score.py"), code = file.path(bundle, "code"))
# Check every file against the manifest. Returns one hash per part, for the records.
verify_bundle <- function(bundle) {
  m <- readLines(file.path(bundle, "SHA256SUMS"))
  h <- sub("^([0-9a-f]{64}) [ *](.*)$", "\\1", m); f <- sub("^([0-9a-f]{64}) [ *](.*)$", "\\2", m)
  now <- vapply(file.path(bundle, f), function(x) if (file.exists(x)) sha256_file(x) else "missing", "")
  if (any(now != h)) return(list(ok = FALSE, message = paste("wrong hash:", paste(f[now != h], collapse = ", "))))
  part <- sub("/.*$", "", f)
  one <- function(k) digest::digest(paste(sort(m[part == k], method = "radix"), collapse = "\n"), algo = "sha256", serialize = FALSE)
  list(ok = TRUE, core = one("core"), enum = one("enum"), oracle = one("oracle_score.py"), code = one("code"))
}

# --- data sets: X.bin and y.bin (float64, little-endian, X by columns) and meta.json -----------------------------------
write_bin <- function(x, f) { con <- file(f, "wb"); on.exit(close(con)); writeBin(as.double(x), con, size = 8, endian = "little") }
read_dataset <- function(dir) {
  meta <- read_json(file.path(dir, "meta.json"))
  fx <- file.path(dir, "X.bin"); fy <- file.path(dir, "y.bin")
  if (sha256_file(fx) != meta$sha256_X || sha256_file(fy) != meta$sha256_y) stop("DATA_HASH: files of ", dir, " do not match meta.json")
  rd <- function(f, m) { v <- readBin(f, "double", n = m + 1, size = 8, endian = "little"); if (length(v) != m) stop("DATA_HASH: wrong length of ", f); v }
  list(X = matrix(rd(fx, meta$n * meta$p), meta$n, meta$p), y = rd(fy, meta$n), meta = meta)
}

# A D3 cell may have fewer than 20 data sets if the 40 candidates run out. TRUE if slot k is known not to exist.
d3_slot_absent <- function(root, g, p, k) {
  f <- file.path(root, "data", sprintf("search_g%d_p%d.json", g, p))
  if (g != 3 || !file.exists(f)) return(FALSE)
  s <- read_json(f)
  isTRUE(s$exhausted) && k > s$n_success
}

# --- state of one fit -------------------------------------------------------------------------------------------------
# fits/<arm>/<id>/s<s>/attempt_<a>/ holds start.json, then fit.rds and extract.json, then DONE (hashes of the files), or
# INVALID. At most two attempts: the first and one rerun after a technical failure.
fit_dir <- function(root, arm, id, s) file.path(root, "fits", arm, id, paste0("s", s))
attempt_done <- function(d) {
  f <- file.path(d, "DONE")
  if (!file.exists(f)) return(FALSE)
  m <- strsplit(readLines(f), "  ")
  length(m) > 0 && all(vapply(m, function(x) file.exists(file.path(d, x[2])) && sha256_file(file.path(d, x[2])) == x[1], NA))
}
fit_state <- function(dir) {
  a <- sort(list.files(dir, pattern = "^attempt_[0-9]+$", full.names = TRUE))
  if (any(file.exists(file.path(a, "INVALID")))) return(list(state = "invalid", attempts = length(a)))
  ok <- vapply(a, attempt_done, NA)
  if (any(ok)) return(list(state = "done", attempts = length(a), path = a[which(ok)[1]]))
  list(state = if (!length(a)) "not_run" else if (length(a) == 1) "rerun_allowed" else "technical_missing", attempts = length(a))
}
