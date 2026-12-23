# measure_mem.R -- peak memory of s1_score.R at a small size (R heap peak and VmHWM), a sanity number for the header's MEMORY note.
#   Rscript measure_mem.R N P       (default 100 2000: X = 1.6 MB, dense Gram 32 MB). Linux /proc/self/status. s1_score.R is for p <= 5000
#   (refused above 20000: dense p x p Gram, 8 p^2 bytes); this prints what a p = 2000 run costs so the p = 5000 identity rung can be sized.
a <- commandArgs(TRUE); n <- as.integer(if (length(a) >= 1) a[1] else 100); p <- as.integer(if (length(a) >= 2) a[2] else 2000)
here <- local({ f <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1]); normalizePath(dirname(f)) })
hwm <- function() { l <- readLines("/proc/self/status"); as.numeric(sub("[^0-9]*([0-9]+).*", "\\1", l[grep("^VmHWM", l)])) * 1024 }
source(file.path(here, "..", "s1_score.R"))
set.seed(1); X <- matrix(rnorm(n * p), n, p); y <- rnorm(n) + X[, 1]
s1_load_core(); h0 <- hwm()
r <- s1_score(X, y, list(S = 1:3))
h1 <- hwm(); xb <- 8 * n * p; gram <- 8 * as.numeric(p)^2
cat(sprintf("n=%d p=%d X=%.2f MB, dense Gram 8p^2=%.1f MB; VmHWM before %.1f MB, after %.1f MB, growth %.1f MB (= %.1f x (X + Gram))\n",
            n, p, xb / 1e6, gram / 1e6, h0 / 1e6, h1 / 1e6, (h1 - h0) / 1e6, (h1 - h0) / (xb + gram)))
