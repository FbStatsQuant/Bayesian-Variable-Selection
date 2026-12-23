# known_answer.R -- a data set whose answer is obvious, to test the column numbers of both exact programs.
#   Rscript known_answer.R --root DIR --step make     writes DIR/data/known_answer
#   Rscript known_answer.R --root DIR --step check    reads the two results and stops if they are not {1, 6}
# n = 100, 8 columns, y = 5 x_1 - 3 x_6 + small noise. Column 3 is constant, so the retained columns are 1,2,4,...,8 and a
# program that numbered columns by position, or from zero, would be found out. Own seed, not one of the study's.
sd0 <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
source(file.path(sd0, "common.R"))
a <- args_list(); root <- need(a, "root"); dir <- file.path(root, "data", "known_answer")
if (need(a, "step") == "make") {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(4711)
  X <- matrix(rnorm(800), 100, 8); X[, 3] <- 2
  y <- 5 * X[, 1] - 3 * X[, 6] + 0.1 * rnorm(100)
  unlink(root, recursive = TRUE); dir.create(dir, recursive = TRUE)
  write_bin(X, file.path(dir, "X.bin")); write_bin(y, file.path(dir, "y.bin"))
  write_json(list(id = "known_answer", g = 0, n = 100, p = 8, sha256_X = sha256_file(file.path(dir, "X.bin")),
                  sha256_y = sha256_file(file.path(dir, "y.bin"))), file.path(dir, "meta.json"))
} else {
  for (w in c("cpp", "ref")) {
    r <- read_json(file.path(root, "exact", paste0("known_answer.", w, ".json")))
    if (!identical(as.integer(r$hpm), c(1L, 6L)) || !identical(as.integer(r$mpm), c(1L, 6L)) || !identical(as.integer(r$retained), c(1:2, 4:8)))
      stop("KNOWN ANSWER WRONG in ", w, ": HPM {", paste(r$hpm, collapse = ","), "}")
  }
  if (!isTRUE(r$pass)) stop("the two programs disagree on the known answer")
  cat("known answer: both programs give HPM = MPM = {1, 6}, retained 1,2,4,...,8: OK\n")
}
