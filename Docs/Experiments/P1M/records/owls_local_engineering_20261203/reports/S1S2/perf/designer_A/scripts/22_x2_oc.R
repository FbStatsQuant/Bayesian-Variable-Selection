# 22_x2_oc.R -- operating characteristics of the X2 decision rule (draft-4 gates and draft-5 gates), BLIND:
# input is only the archived per-fit rule table (reps 1-100, out/15_rules_per_fit.tsv). No perf_runs/X1 record is read.
# Each draw resamples fits with replacement within cell, at the fresh design's cell sizes.
#   scenario "archived": effects as on the diagnosis seeds (optimistic: winner's curse)
#   scenario "half":     each fit keeps its rule-vs-R0 difference with probability 1/2 (all gains and losses halved)
#   scenario "null":     each fit's rule-vs-R0 difference gets a random sign (no effect, same discordance)
# Part 2: size of the two primary tests under average-zero nulls with heterogeneous cell effects (synthetic).
# Usage: Rscript 22_x2_oc.R <designer_A dir> [B]
a <- commandArgs(TRUE); D <- a[1]; B <- if (length(a) > 1) as.integer(a[2]) else 20000L; set.seed(20261127)
T <- read.delim(file.path(D, "out/15_rules_per_fit.tsv"))
for (r in 0:2) { T[[paste0("ex", r)]] <- as.integer(T[[paste0("tp", r)]] == T$s0 & T[[paste0("fp", r)]] == 0)
                 T[[paste0("ham", r)]] <- (T$s0 - T[[paste0("tp", r)]]) + T[[paste0("fp", r)]] }
T$d1 <- T$ex1 - T$ex0; T$d2 <- T$ex2 - T$ex0; T$h1 <- T$ham1 - T$ham0; T$h2 <- T$ham2 - T$ham0
S2 <- function(k) sprintf("S2_%03d", k); S1 <- function(k) sprintf("S1_%02d", k)
CELLS <- list(nu6 = S2(seq(10, 120, 10)), nu352 = S2(seq(9, 119, 10)), s1s = S1(c(3, 4, 11, 12)), s1w = S1(c(1, 2, 9, 10)))

# one stratum, B draws: per-cell sums of W, L and Hamming differences for both rules
draw <- function(cells, n, mode) {
  o <- list(); C <- length(cells); z <- matrix(0, B, C); for (k in c("W1", "L1", "W2", "L2", "h1", "h2")) o[[k]] <- z
  for (j in seq_len(C)) {
    x <- T[T$setting_id == cells[j], ]; idx <- matrix(sample.int(nrow(x), B * n, TRUE), B, n)
    M <- switch(mode, archived = 1, half = matrix(rbinom(B * n, 1, .5), B, n), null = matrix(sample(c(-1, 1), B * n, TRUE), B, n))
    g <- function(v) matrix(v[idx], B, n) * M
    d1 <- g(x$d1); d2 <- g(x$d2)
    o$W1[, j] <- rowSums(d1 == 1); o$L1[, j] <- rowSums(d1 == -1); o$W2[, j] <- rowSums(d2 == 1); o$L2[, j] <- rowSums(d2 == -1)
    o$h1[, j] <- rowSums(g(x$h1)); o$h2[, j] <- rowSums(g(x$h2)) }
  o$n <- n; o$C <- C; o }
mcn <- function(W, L) ifelse(W + L == 0, 1, pbinom(W - 1, W + L, .5, lower.tail = FALSE))          # pooled exact, one-sided
strz <- function(W, L, n) {                                                                           # cell-stratified, one-sided
  m <- (W - L) / n; s2 <- ((W + L) - n * m^2) / (n - 1); Tm <- rowMeans(m); se <- sqrt(rowSums(s2 / n)) / ncol(W)
  ifelse(se == 0, ifelse(Tm > 0, 0, 1), pnorm(Tm / pmax(se, 1e-300), lower.tail = FALSE)) }
holm <- function(p1, p2) cbind(p1 <= .025 | (p1 <= .05 & p2 <= .025), p2 <= .025 | (p2 <= .05 & p1 <= .025))
gain <- function(W, L, n) rowMeans((W - L) / n)
mh <- function(h, n) rowSums(h) / (n * ncol(h))

run <- function(mode, n_s1s) {
  a6 <- draw(CELLS$nu6, 20, mode); a3 <- draw(CELLS$nu352, 20, mode); s80 <- draw(CELLS$s1s, 20, mode)
  sS <- draw(CELLS$s1s, n_s1s, mode); sW <- draw(CELLS$s1w, 20, mode)
  W <- list(rowSums(a6$W1), rowSums(a6$W2)); L <- list(rowSums(a6$L1), rowSums(a6$L2))
  pm <- holm(mcn(W[[1]], L[[1]]), mcn(W[[2]], L[[2]]))
  pz <- holm(strz(a6$W1, a6$L1, 20), strz(a6$W2, a6$L2, 20))
  P2 <- cbind(gain(a6$W1, a6$L1, 20), gain(a6$W2, a6$L2, 20)) >= .02 - 1e-12
  G2a <- cbind(mh(a6$h1, 20), mh(a6$h2, 20)) <= .05 + 1e-12; G2c <- cbind(mh(a3$h1, 20), mh(a3$h2, 20)) <= .05 + 1e-12
  # draft 4: G1 and G2b on the 80 strong-S1 fits
  G1o <- cbind(rowSums(s80$W1) >= rowSums(s80$L1), rowSums(s80$W2) >= rowSums(s80$L2)); G2bo <- cbind(mh(s80$h1, 20), mh(s80$h2, 20)) <= .05 + 1e-12
  # draft 5: S1 side on the slice
  nS <- n_s1s * 4; Ws <- cbind(rowSums(sS$W1), rowSums(sS$W2)); Ls <- cbind(rowSums(sS$L1), rowSums(sS$L2))
  G1 <- Ws >= Ls; NI <- qbeta(.95, Ls + 1, nS - Ls) < .02
  G2b <- cbind(mh(sS$h1, n_s1s), mh(sS$h2, n_s1s)) <= .05 + 1e-12; G2d <- cbind(mh(sW$h1, 20), mh(sW$h2, 20)) <= .05 + 1e-12
  # tie-breaks: draft 4 (S2 only, nu 6 + nu 3.52) and draft 5 (both suites)
  dS2 <- (rowSums(a6$h2 - a6$h1) + rowSums(a3$h2 - a3$h1)) / 480; dS2ab <- rowSums(a6$h2 - a6$h1) / 240
  dS1 <- (rowSums(sS$h2 - sS$h1) + rowSums(sW$h2 - sW$h1)) / (nS + 80)
  dec <- function(p1, p2, r2wins) { x <- ifelse(p1 & p2, ifelse(r2wins, "R2", "R1"), ifelse(p2, "R2", ifelse(p1, "R1", "R0 kept")))
    round(100 * prop.table(table(factor(x, c("R2", "R1", "R0 kept")))), 1) }
  pr <- function(lbl, M) cat(sprintf("  %-46s R1 %5.1f%%   R2 %5.1f%%\n", lbl, 100 * mean(M[, 1]), 100 * mean(M[, 2])))
  cat(sprintf("\n=== scenario: %s | strong-S1 fits in the slice design: %d | B = %d ===\n", mode, nS, B))
  pr("P1 draft 4 (pooled exact McNemar, Holm)", pm); pr("P1 stratified z (Holm)", pz); pr("P1 both tests (Holm each)", pm & pz); pr("P2 (gain >= 0.02)", P2)
  pr("P1 & P2, draft 4", pm & P2); pr("P1 & P2, draft 5 (both tests)", pm & pz & P2)
  pr("G2a nu 6", G2a); pr("G2c nu 3.52", G2c); pr("G1 on 80 strong S1 (draft 4)", G1o); pr("G2b on 80 strong S1", G2bo)
  pr(sprintf("G1 on %d strong S1", nS), G1); pr(sprintf("NI on %d strong S1 (CP upper < 0.02)", nS), NI); pr(sprintf("G2b on %d strong S1", nS), G2b); pr("G2d on 80 S1 SNR <= 1", G2d)
  d4min <- pm & P2 & G1o & G2a & G2bo; d4rec <- d4min & G2c
  S2side <- pm & pz & P2 & G2a & G2c; S1side <- G1 & NI & G2b & G2d; v5 <- S2side & S1side
  pr("draft-4 gates, minimum (a+b)", d4min); pr("draft-4 gates, recommended (a+b+c)", d4rec)
  pr("draft-5 S2 side (P1, P2, G2a, G2c)", S2side); pr("draft-5 S1 side (G1, NI, G2b, G2d)", S1side); pr("draft-5 rule passes (both sides)", v5)
  cat("  decision, draft-4 gates, minimum:      "); print(dec(d4min[, 1], d4min[, 2], dS2ab < -.05))
  cat("  decision, draft-4 gates, recommended:  "); print(dec(d4rec[, 1], d4rec[, 2], dS2 < -.05))
  cat("  decision, draft-5 S2 side only (a+b+c):"); print(dec(S2side[, 1], S2side[, 2], dS2 < -.05))
  r2w <- (dS2 < -.05 & dS1 <= .05) | (dS1 < -.05 & dS2 <= .05)
  cat("  decision, draft-5 full (a+b+c+slice):  "); print(dec(v5[, 1], v5[, 2], r2w))
  cat(sprintf("  mean estimated gain given the rule passes (R1, R2): %.4f, %.4f | unconditional: %.4f, %.4f\n",
      mean(gain(a6$W1, a6$L1, 20)[v5[, 1]]), mean(gain(a6$W2, a6$L2, 20)[v5[, 2]]), mean(gain(a6$W1, a6$L1, 20)), mean(gain(a6$W2, a6$L2, 20))))
}
for (m in c("archived", "half", "null")) run(m, 60)
run("archived", 20)   # slice not approved: S1 side on 80 strong fits (NI cannot pass: upper bound 3.7% at zero losses)

# Part 2: size of the primary tests under average-zero nulls (12 cells x 20, synthetic win/loss rates)
size <- function(lbl, a, b) { W <- L <- matrix(0, B, 12)
  for (j in 1:12) { u <- matrix(runif(B * 20), B, 20); W[, j] <- rowSums(u < a[j]); L[, j] <- rowSums(u >= a[j] & u < a[j] + b[j]) }
  p1 <- mcn(rowSums(W), rowSums(L)); p2 <- strz(W, L, 20)
  cat(sprintf("  %-58s McNemar %.4f / %.4f | stratified z %.4f / %.4f | both %.4f / %.4f\n", lbl, mean(p1 <= .05), mean(p1 <= .025), mean(p2 <= .05), mean(p2 <= .025), mean(p1 <= .05 & p2 <= .05), mean(p1 <= .025 & p2 <= .025))) }
cat("\n=== size at 0.05 / 0.025, one rule, average effect zero ===\n")
size("homogeneous, a = b = 0.038 (archived R1 discordance)", rep(.038, 12), rep(.038, 12))
size("homogeneous, a = b = 0.0275 (archived R2 discordance)", rep(.0275, 12), rep(.0275, 12))
size("homogeneous, a = b = 0.01", rep(.01, 12), rep(.01, 12))
size("6 cells all wins 0.076, 6 cells all losses 0.076", rep(c(.076, 0), each = 6), rep(c(0, .076), each = 6))
size("2 cells +0.25, 10 cells -0.05", c(.25, .25, rep(0, 10)), c(0, 0, rep(.05, 10)))
size("1 cell -0.30, 11 cells +0.0273", c(0, rep(.3 / 11, 11)), c(.3, rep(0, 11)))
size("archived R1 cell discordance, signs re-centred", c(.035, .04, .025, .035, .01, 0, .07, .10, .08, .06, 0, 0), c(.035, .04, .025, .035, .01, 0, .07, .10, .08, .06, 0, 0))
size("concentrated: 2 cells a = b = 0.2, 10 cells none", c(.2, .2, rep(0, 10)), c(.2, .2, rep(0, 10)))
