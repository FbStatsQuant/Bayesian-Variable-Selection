# Both exact programs on small made-up data sets (12 columns), through the same scripts as the study: exact_cpp.R and
# exact_ref.py. An ordinary case, and one with two identical columns, where the best models are exactly tied.
#   test_exact.R BUNDLE WORKDIR PYTHON
source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), "helpers.R"))
a <- commandArgs(TRUE); bundle <- a[1]; root <- a[2]; python <- a[3]; unlink(root, recursive = TRUE)
make <- function(id, X, y, g = 0, f_search = NULL) {
  d <- file.path(root, "data", id); dir.create(d, recursive = TRUE); write_bin(X, file.path(d, "X.bin")); write_bin(y, file.path(d, "y.bin"))
  write_json(list(id = id, g = g, n = nrow(X), p = ncol(X), positions = list(c = 5), f_search = f_search, sha256_X = sha256_file(file.path(d, "X.bin")), sha256_y = sha256_file(file.path(d, "y.bin"))), file.path(d, "meta.json"))
}
run <- function(id) {
  c1 <- system2("Rscript", c(file.path(bundle, "code/exact_cpp.R"), "--root", root, "--bundle", bundle, "--ids", id))
  c2 <- if (c1 == 0) system2(python, c(file.path(bundle, "code/exact_ref.py"), "enum", "--root", root, "--bundle", bundle, "--id", id)) else NA
  c(c1, c2)
}
res <- function(id, w) read_json(file.path(root, "exact", paste0(id, ".", w, ".json")))
set.seed(99); n <- 30; X <- matrix(rnorm(n * 12), n); y <- 2 * X[, 5] - 1.5 * X[, 11] + 0.5 * rnorm(n)
make("plain", X, y); check("ordinary case: both programs run and agree", run("plain") == 0)
r <- res("plain", "ref"); cp <- res("plain", "cpp")
check("columns counted from 1: HPM {5, 11} in both", identical(as.integer(r$hpm), c(5L, 11L)) && identical(as.integer(cp$hpm), c(5L, 11L)))
check("4,096 models, sizes 0..12, masses add to 1", r$n_models == 4096 && length(cp$size_mass) == 13 && abs(sum(cp$size_mass) - 1) < 1e-12)
S <- length(r$hpm); check("score of the 80-digit formula agrees", max(abs(c(r$digits80$ref_error, r$digits80$cpp_error)), na.rm = TRUE) < 1e-10)

X[, 11] <- rnorm(n); X[, 2] <- X[, 9]; y <- 2 * X[, 9] - 1.5 * X[, 5] + 0.5 * rnorm(n)       # columns 2 and 9 are identical
make("tie", X, y); check("exact tie: both programs run and the checks accept it", run("tie") == 0)
r <- res("tie", "ref")
check("{2, 5} and {5, 9} tie to 60 digits; the lexicographically smaller one is taken", isTRUE(r$hpm_ambiguous) && r$n_tied == 2 && identical(as.integer(r$hpm), c(2L, 5L)))
cat("        the reference program alone had taken {", paste(r$hpm_first_ref, collapse = ","), "}, the C++ program {", paste(res("tie", "cpp")$hpm, collapse = ","), "}\n", sep = "")

# a wrong C++ result must be noticed
f <- file.path(root, "exact", "plain.cpp.json"); z <- read_json(f); z$pip[3] <- z$pip[3] + 2e-8
for (v in c("retained", "pip", "hpm", "mpm", "size_mass", "top_model", "top_score")) z[[v]] <- I(z[[v]])
write_json(z, f); unlink(file.path(root, "exact", "plain.ref.json"))
check("a PIP changed by 2e-8 is a failure with exit code 4", system2(python, c(file.path(bundle, "code/exact_ref.py"), "enum", "--root", root, "--bundle", bundle, "--id", "plain")) == 4 && !res("plain", "ref")$pass)
finish()
