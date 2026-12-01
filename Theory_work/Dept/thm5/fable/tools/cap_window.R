# cap_window.R -- THM5-Fable F2 (extra): design floors on windows of the cap size K = min(p, floor(n/2)).
# lam = smallest eigenvalue of the sample correlation matrix of the window. Windows, all containing S0:
#   y-window   : S0 + the K - s0 nulls with the largest |cor(x_j, y)|
#   t-window   : S0 + the K - s0 nulls with the largest max over truths of |cor(x_j, x_t)|
#   random     : S0 + K - s0 nulls drawn uniformly (200 draws, fixed seed); min, median, max are reported
# Data are regenerated with the harness generator (recorded seeds). No fit is run.
# usage: export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1; Rscript cap_window.R <harness_dir> <out.tsv>
args <- commandArgs(TRUE)
source(file.path(args[1], "generate.R"))
st <- read_settings(file.path(args[1], "settings.tsv"))
lam <- function(X, idx) min(eigen(stats::cor(X[, idx, drop = FALSE]), symmetric = TRUE, only.values = TRUE)$values)
out <- list()
for (sid in c("S1_03", "S1_07", "S2_070", "S2_090")) {
  d <- gen_data(st[st$setting_id == sid, ], 1)
  X <- d$X; y <- d$y; n <- nrow(X); p <- ncol(X); S0 <- sort(as.integer(d$support)); null <- setdiff(seq_len(p), S0)
  K <- min(p, n %/% 2); m <- K - length(S0)
  cy <- abs(drop(stats::cor(X[, null], y))); ct <- apply(abs(stats::cor(X[, S0], X[, null])), 2, max)
  set.seed(20261201)
  r <- replicate(200, lam(X, c(S0, sample(null, m))))
  out[[sid]] <- data.frame(dataset = paste(sid, "rep 1"), n = n, p = p, K = K, window_size = K,
    lam_y_window = lam(X, c(S0, null[order(cy, decreasing = TRUE)[1:m]])),
    lam_t_window = lam(X, c(S0, null[order(ct, decreasing = TRUE)[1:m]])),
    lam_random_min = min(r), lam_random_median = stats::median(r), lam_random_max = max(r))
}
utils::write.table(do.call(rbind, out), args[2], sep = "\t", quote = FALSE, row.names = FALSE)
print(do.call(rbind, out), digits = 3)
