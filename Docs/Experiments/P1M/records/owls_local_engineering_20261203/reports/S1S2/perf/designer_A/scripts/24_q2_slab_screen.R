# 24_q2_slab_screen.R -- Q2 (HQ): the slab / g question. Mode screen on regenerated data, no fits, no engine.
# Same machinery as 04_oracle_prior_screen.R (local-search proxy of the posterior mode; pure g-prior score, no ridge).
#
# PRE-DECLARED FAMILY (written 2026-11-27 before any run of this script). Size prior BB(1,p) throughout: only the slab moves.
#   g=n            engine baseline (unit information, Kass & Wasserman 1995)
#   g=max(n,p^2)   Fernandez, Ley & Steel (2001) benchmark prior
#   hg3, hg4       hyper-g, a = 3 and a = 4 (Liang et al. 2008): pi(g) = ((a-2)/2) (1+g)^(-a/2)
#   hg/n3, hg/n4   hyper-g/n, a = 3 and a = 4 (Liang et al. 2008): pi(g) = ((a-2)/(2n)) (1+g/n)^(-a/2)
#   ZS             Zellner-Siow: g ~ IG(1/2, n/2)
#   g=9n           published c: Griffin, Latuszynski & Steel (2021) Sec 4.1 use V = 9 I on scaled X, i.e. g = 9n here
#                  (Raftery, Madigan & Hoeting 1997, phi = 2.85, gives 8.1 n: same sign, not run)
#   g=4n, g=n/4    the two brackets of the earlier CHEAP screen (script 10), repeated here so reps 101-140 have them
# Proxies: A = best of the climbs from {empty, stored HPM, stored MPM} (reps 1-100 only; for reps 101+ A starts from
#          empty alone); B = A plus a climb from S0 (upper bound on "the mode is S0").
# Seeds 1-100 are diagnosis seeds; 101-140 were already used by the A-06 screen. Nothing here is a final claim.
# usage: OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 nice -n 19 Rscript 24_q2_slab_screen.R <out.tsv> <ncores> <rep_lo> <rep_hi> <setting regex>
#        ... 24_q2_slab_screen.R selftest      (numerical check of the mixture integrals; no data)
Sys.setenv(OMP_NUM_THREADS = "1", OPENBLAS_NUM_THREADS = "1")
suppressMessages(library(parallel))
args <- commandArgs(TRUE)
ug <- seq(-10, 20, length.out = 201); gg <- exp(ug); du <- ug[2] - ug[1]
lbf_fixed <- function(k, R2, n, g) ((n - k) / 2) * log1p(g) - (n / 2) * log1p(g * (1 - R2))
lbf_mix <- function(lpi) function(k, R2, n) {           # log int BF_g pi(g) dg on the log-g grid (as in script 04)
  vapply(R2, function(r) { v <- lbf_fixed(k, r, n, gg) + lpi(gg, n) + ug; m <- max(v); m + log(sum(exp(v - m)) * du) }, 0) }
lpi_hg  <- function(a) function(g, n) log((a - 2) / 2) - (a / 2) * log1p(g)
lpi_hgn <- function(a) function(g, n) log((a - 2) / (2 * n)) - (a / 2) * log1p(g / n)
lpi_zs  <- function(g, n) 0.5 * log(n / 2) - lgamma(0.5) - 1.5 * log(g) - n / (2 * g)
mix0 <- function(lpi) { force(lpi); f <- lbf_mix(lpi); function(k, R2, n, p) if (k == 0) 0 * R2 else f(k, R2, n) }   # one closure per prior
slabs <- list(
  "g=n"          = function(k, R2, n, p) lbf_fixed(k, R2, n, n),
  "g=max(n,p^2)" = function(k, R2, n, p) lbf_fixed(k, R2, n, max(n, p^2)),
  "hg3"          = mix0(lpi_hg(3)),
  "hg4"          = mix0(lpi_hg(4)),
  "hg/n3"        = mix0(lpi_hgn(3)),
  "hg/n4"        = mix0(lpi_hgn(4)),
  "ZS"           = mix0(lpi_zs),
  "g=9n"         = function(k, R2, n, p) lbf_fixed(k, R2, n, 9 * n),
  "g=4n"         = function(k, R2, n, p) lbf_fixed(k, R2, n, 4 * n),
  "g=n/4"        = function(k, R2, n, p) lbf_fixed(k, R2, n, n / 4))
# Note: script 04 let the mixtures integrate at k = 0 too (value log(1) up to grid error); here the null model is exactly 0.

if (identical(args[1], "selftest")) {
  # grid integral against R's adaptive quadrature, on the (k, R2, n) range of the suites
  chk <- expand.grid(n = c(50, 100, 500, 1000), k = c(1, 5, 10, 11), R2 = c(0.05, 0.3, 0.6, 0.857, 0.95))
  for (nm in c("hg3", "hg4", "hg/n3", "hg/n4", "ZS")) {
    lpi <- switch(nm, hg3 = lpi_hg(3), hg4 = lpi_hg(4), "hg/n3" = lpi_hgn(3), "hg/n4" = lpi_hgn(4), ZS = lpi_zs)
    err <- mapply(function(n, k, R2) { f <- function(u) { g <- exp(u); exp(lbf_fixed(k, R2, n, g) + lpi(g, n) + u - sh) }
      sh <- max(lbf_fixed(k, R2, n, gg) + lpi(gg, n) + ug)
      ref <- sh + log(integrate(f, -25, 35, rel.tol = 1e-10, subdivisions = 2000L)$value); slabs[[nm]](k, R2, n, 1000) - ref }, chk$n, chk$k, chk$R2)
    cat(sprintf("%-6s max |grid - quadrature| = %.2e nat over %d cases\n", nm, max(abs(err)), length(err))) }
  # total prior mass of each mixing density on the grid (should be 1 up to the tails)
  for (nm in c("hg3", "hg4")) { a <- as.numeric(sub("hg", "", nm)); cat(nm, "prior mass on grid:", sum(exp(lpi_hg(a)(gg, 100) + ug)) * du, "\n") }
  quit(save = "no") }

outf <- args[1]; nc <- as.integer(args[2]); reps <- as.integer(args[3]):as.integer(args[4]); rx <- args[5]
W <- "/home/fb31/BVS-wt/P1M"
source(file.path(W, "Experiments/S1S2/harness/generate.R"))
S <- read_settings(file.path(W, "Experiments/S1S2/specs/settings.tsv")); S <- S[grepl(rx, S$setting_id), ]
D0 <- dirname(dirname(outf))
J <- read.delim(file.path(D0, "out/smcbvs_records.tsv"), quote = "", colClasses = c(support = "character", selected = "character", hpm = "character"))
ints <- function(s) if (is.na(s) || s == "") integer(0) else as.integer(strsplit(s, ",")[[1]])
lsize <- function(k, p) -lchoose(2 * p - 1, k)            # BB(1,p), engine

one <- function(sid, rep) {
  row <- S[S$setting_id == sid, ]; d <- gen_data(row, rep); n <- nrow(d$X); p <- ncol(d$X); S0 <- d$support; s0 <- length(S0)
  X <- scale(d$X); y <- drop(scale(d$y)); rm(d); K <- min(p, n %/% 2); Ksearch <- min(K, 60)
  z <- drop(crossprod(X, y)); yty <- sum(y^2); dg <- rep(n - 1, p)
  rec <- J[J$setting_id == sid & J$rep == rep, ]; has <- nrow(rec) > 0; if (!has) rec <- J[NA_integer_, ][1, ]
  cache <- new.env(); grow <- function(j) { key <- as.character(j); v <- cache[[key]]; if (is.null(v)) { v <- drop(crossprod(X, X[, j])); cache[[key]] <- v }; v }
  scan <- function(M) {
    k <- length(M); if (k == 0) return(list(rss = yty, add = yty - z^2 / dg, del = numeric(0)))
    GS <- do.call(rbind, lapply(M, grow)); A <- GS[, M, drop = FALSE]
    Ai <- tryCatch(chol2inv(chol(A)), error = function(e) NULL); if (is.null(Ai)) return(NULL)
    b <- drop(Ai %*% z[M]); rss <- yty - sum(z[M] * b); B <- Ai %*% GS
    dd <- dg - colSums(GS * B); r <- z - drop(crossprod(GS, b)); add <- rss - r^2 / dd; add[dd < 1e-8 * n] <- NA; add[M] <- NA
    list(rss = rss, add = add, del = rss + b^2 / diag(Ai)) }
  nb <- function(M) {
    sc <- scan(M); if (is.null(sc)) return(NULL); k <- length(M); out <- list(rss = sc$rss)
    if (k < Ksearch && any(is.finite(sc$add))) { l <- which.min(sc$add); out$add <- list(M = sort(c(M, l)), rss = sc$add[l]) }
    if (k > 0) { j <- which.min(sc$del); out$del <- list(M = M[-j], rss = sc$del[j])
      best <- Inf; bm <- NULL
      for (i in seq_len(k)) { s2 <- scan(M[-i]); if (is.null(s2)) next; a <- s2$add; a[M[i]] <- NA; if (!any(is.finite(a))) next
        l <- which.min(a); if (a[l] < best) { best <- a[l]; bm <- sort(c(M[-i], l)) } }
      if (!is.null(bm)) out$swap <- list(M = bm, rss = best) }
    out }
  memo <- new.env(); nbm <- function(M) { key <- if (length(M)) paste(M, collapse = ",") else "empty"; v <- memo[[key]]; if (is.null(v)) { v <- nb(M); memo[[key]] <- if (is.null(v)) NA else v }; if (identical(v, NA)) NULL else v }
  climb <- function(M, score, maxit = 300) {
    for (it in seq_len(maxit)) { o <- nbm(M); if (is.null(o)) break; cur <- score(length(M), 1 - o$rss / yty); bestv <- cur; bestM <- NULL
      for (mv in c("add", "del", "swap")) if (!is.null(o[[mv]])) { v <- score(length(o[[mv]]$M), 1 - o[[mv]]$rss / yty); if (is.finite(v) && v > bestv + 1e-9) { bestv <- v; bestM <- o[[mv]]$M } }
      if (is.null(bestM)) break; M <- bestM }
    o <- nbm(M); list(M = M, F = if (is.null(o)) -Inf else score(length(M), 1 - o$rss / yty)) }
  o0 <- nbm(S0); R2_S0 <- 1 - o0$rss / yty
  # best S0 + one null and best S0 - one true, by RSS (the two near-tie competitors the diagnosis found)
  R2_plus <- if (!is.null(o0$add)) 1 - o0$add$rss / yty else NA; R2_minus <- 1 - o0$del$rss / yty
  hpm <- ints(rec$hpm); mpm <- ints(rec$selected)
  res <- lapply(names(slabs), function(nm) { sl <- slabs[[nm]]
    score <- function(k, R2) lsize(k, p) + sl(k, R2, n, p)
    st <- if (has) list(climb(integer(0), score), climb(hpm, score), climb(mpm, score)) else list(climb(integer(0), score))
    a <- st[[which.max(vapply(st, `[[`, 0, "F"))]]
    cs <- climb(S0, score); b <- if (cs$F > a$F + 1e-9) cs else a
    FS0 <- score(s0, R2_S0)
    data.frame(slab = nm, A_k = length(a$M), A_TP = sum(a$M %in% S0), A_exact = identical(a$M, S0),
      B_k = length(b$M), B_TP = sum(b$M %in% S0), B_exact = identical(b$M, S0), S0_localmode = identical(cs$M, S0),
      gap_S0_B = FS0 - b$F, d_plus = score(s0 + 1, R2_plus) - FS0, d_minus = score(s0 - 1, R2_minus) - FS0,
      d_empty = score(0, 0) - FS0) })
  cbind(data.frame(setting_id = sid, rep = rep, n = n, p = p, s0 = s0, has_fit = has, R2_S0 = R2_S0), do.call(rbind, res))
}
jobs <- expand.grid(rep = reps, sid = S$setting_id, stringsAsFactors = FALSE); set.seed(1); jobs <- jobs[sample(nrow(jobs)), ]
t0 <- Sys.time()
out <- mclapply(seq_len(nrow(jobs)), function(i) tryCatch(one(jobs$sid[i], jobs$rep[i]), error = function(e) { message(jobs$sid[i], " ", jobs$rep[i], ": ", conditionMessage(e)); NULL }), mc.cores = nc, mc.preschedule = TRUE)
out <- do.call(rbind, out[!vapply(out, is.null, TRUE)])
write.table(out, outf, sep = "\t", quote = FALSE, row.names = FALSE)
cat(nrow(jobs), "data sets,", nrow(out), "rows,", round(as.numeric(difftime(Sys.time(), t0, units = "secs"))), "s wall on", nc, "cores\n")
