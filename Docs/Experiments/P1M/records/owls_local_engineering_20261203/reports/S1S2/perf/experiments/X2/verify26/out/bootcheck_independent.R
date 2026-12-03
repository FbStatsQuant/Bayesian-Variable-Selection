x <- read.delim("dryfix_per_fit.tsv", stringsAsFactors = FALSE); set.seed(1); B <- 10000
bs <- function(d, cell, nk) { # independent: resample fit-level within cell, per replicate loop (vectorised over replicates by cell)
  cells <- unique(cell); R <- matrix(0, B, length(cells)); for (j in seq_along(cells)) { v <- d[cell == cells[j]]; R[, j] <- rowMeans(matrix(sample(v, length(v) * B, TRUE), B)) }; rowMeans(R) }
q <- function(v) round(quantile(v, c(.025, .975), names = FALSE), 4)
for (k in 1:2) { u <- x[x$stratum == "nu6", ]; cat("R", k, "nu6 gain  indep:", q(bs(u[[paste0("ex", k)]] - u$ex0, u$setting_id)), "\n")
  u <- x[x$stratum == "nu352", ]; cat("R", k, "nu352 dHam indep:", q(bs(u[[paste0("h", k)]] - u$h0, u$setting_id)), "\n") }
u <- x[x$stratum %in% c("s1s", "s1w"), ]; dd <- u$h2 - u$h1; cell <- u$setting_id; N <- nrow(u); sums <- sapply(unique(cell), function(cc) { v <- dd[cell == cc]; rowSums(matrix(sample(v, length(v) * B, TRUE), B)) }); cat("D_S1 indep:", q(rowSums(sums) / N), "\n")
