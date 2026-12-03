# 04_oracle_prior_screen.R -- regenerate S1/S2 data (harness/generate.R, read-only), then per data set:
#   (1) check data identity: the engine score F(S0) recomputed here must equal the stored diag_post$logpost_S0;
#   (2) ORACLE limits: is S0 the best size-s0 subset by RSS (swap-optimal; forward+swap search)?  min |t| in the S0 OLS fit;
#   (3) PRIOR SCREEN: for a pre-declared family of priors (size prior x slab), a local-search proxy of the posterior mode
#       from the starts {empty, v3 HPM, v3 MPM} (proxy "A") and additionally {S0} (proxy "B", oracle-assisted).
#       B == S0 is NECESSARY for the alt-prior HPM to equal S0, so the B rate is an upper bound on alt-HPM exact recovery.
# All alt-prior scores use the pure g-prior form (no unit ridge): F(S) = log pi(k) + lbf(k, R2_S); the engine's ridge
# changes log m by O(k/n) and is kept in check (1) only.  Seeds 1-100 are DIAGNOSIS seeds: nothing here is a claim.
# usage: OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 Rscript 04_oracle_prior_screen.R <out.tsv> <ncores> <rep_lo> <rep_hi> <setting regex>
Sys.setenv(OMP_NUM_THREADS = "1", OPENBLAS_NUM_THREADS = "1")
suppressMessages(library(parallel))
args <- commandArgs(TRUE); outf <- args[1]; nc <- as.integer(args[2]); reps <- as.integer(args[3]):as.integer(args[4]); rx <- args[5]
W <- "/home/fb31/BVS-wt/P1M"; E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
source(file.path(W, "Experiments/S1S2/harness/generate.R"))
S <- read_settings(file.path(W, "Experiments/S1S2/specs/settings.tsv")); S <- S[grepl(rx, S$setting_id), ]
D0 <- dirname(dirname(outf))
J <- read.delim(file.path(D0, "out/smcbvs_records.tsv"), quote = "", colClasses = c(support = "character", selected = "character", hpm = "character"))
ints <- function(s) if (is.na(s) || s == "") integer(0) else as.integer(strsplit(s, ",")[[1]])

# ---- pre-declared prior family -------------------------------------------------------------------------------------
size_priors <- list(   # log pi(k) up to a constant, k = 0..K
  "BB(1,p)"  = function(k, p) -lchoose(2 * p - 1, k),            # engine (baseline)
  "BB(1,1)"  = function(k, p) -lchoose(p, k),                    # uniform on size
  "h=1/p"    = function(k, p) k * log(1 / (p - 1)),              # Bernoulli(h), prior mean size m = 1, 2, 5, 10, 20
  "h=2/p"    = function(k, p) k * log(2 / (p - 2)),
  "h=5/p"    = function(k, p) k * log(5 / (p - 5)),
  "h=10/p"   = function(k, p) k * log(10 / (p - 10)),
  "h=20/p"   = function(k, p) k * log(20 / (p - 20)))
ug <- seq(-10, 20, length.out = 201); gg <- exp(ug); du <- ug[2] - ug[1]
lbf_fixed <- function(k, R2, n, g) ((n - k) / 2) * log1p(g) - (n / 2) * log1p(g * (1 - R2))
lbf_mix <- function(lpi) function(k, R2, n) {           # log int BF_g pi(g) dg on the log-g grid (trapezoid)
  vapply(R2, function(r) { v <- lbf_fixed(k, r, n, gg) + lpi(gg, n) + ug; m <- max(v); m + log(sum(exp(v - m)) * du) }, 0) }
slabs <- list(
  "g=n"   = function(k, R2, n) lbf_fixed(k, R2, n, n),                                              # engine (baseline)
  "ZS"    = lbf_mix(function(g, n) 0.5 * log(n / 2) - lgamma(0.5) - 1.5 * log(g) - n / (2 * g)),    # Zellner-Siow
  "hg/n"  = lbf_mix(function(g, n) log(0.5 / n) - 1.5 * log1p(g / n)),                              # hyper-g/n, a = 3
  "EBloc" = function(k, R2, n) { if (k == 0) return(0 * R2); Fs <- (R2 / k) / ((1 - R2) / (n - k)); g <- pmax(Fs - 1, 0); lbf_fixed(k, R2, n, g) },
  "g=sqrt(n)" = function(k, R2, n) lbf_fixed(k, R2, n, sqrt(n)))
combos <- rbind(expand.grid(size = names(size_priors), slab = "g=n", stringsAsFactors = FALSE),
                expand.grid(size = c("BB(1,p)", "BB(1,1)"), slab = c("ZS", "hg/n", "EBloc", "g=sqrt(n)"), stringsAsFactors = FALSE))

one <- function(sid, rep) {
  row <- S[S$setting_id == sid, ]; d <- gen_data(row, rep); n <- nrow(d$X); p <- ncol(d$X); S0 <- d$support; s0 <- length(S0)
  X <- scale(d$X); y <- drop(scale(d$y)); rm(d); K <- min(p, n %/% 2); Ksearch <- min(K, 60)   # search cap (cost guard); the engine cap K is used in the exact score
  z <- drop(crossprod(X, y)); yty <- sum(y^2); dg <- rep(n - 1, p)
  rec <- J[J$setting_id == sid & J$rep == rep, ]; if (!nrow(rec)) rec <- J[NA_integer_, ][1, ]   # fresh seeds (reps 101+): no stored fit, starts = {empty} (+ S0 for B)
  # --- (1) engine score, exact form (ridge, IG(0.01,0.01), BB(1,p) truncated at K)
  kk <- 0:K; lw <- -log(2) - lchoose(2 * p - 1, kk); tt <- lchoose(p, kk) + lw; lWK <- max(tt) + log(sum(exp(tt - max(tt))))
  Feng <- function(M) { k <- length(M); a0 <- 0.01; b0 <- 0.01; nu <- a0 + n / 2
    lC <- a0 * log(2 * b0) + lgamma(nu) - (n / 2) * log(pi) - lgamma(a0)
    if (k == 0) return(lw[1] - lWK + lC - nu * log(2 * b0 + yty))
    G <- crossprod(X[, M, drop = FALSE]); H <- (n + 1) * G + diag(k); A <- G + diag(k)
    Q <- yty - n * sum(z[M] * solve(H, z[M]))
    lw[k + 1] - lWK + lC - 0.5 * (determinant(H)$modulus - determinant(A)$modulus) - nu * log(2 * b0 + Q) }
  F_S0 <- as.numeric(Feng(S0)); id_err <- F_S0 - rec$logpost_S0
  # --- Gram rows on demand
  cache <- new.env(); grow <- function(j) { key <- as.character(j); v <- cache[[key]]; if (is.null(v)) { v <- drop(crossprod(X, X[, j])); cache[[key]] <- v }; v }
  scan <- function(M) {            # RSS of M, of every M + l, and of every M - j
    k <- length(M); if (k == 0) return(list(rss = yty, add = yty - z^2 / dg, del = numeric(0)))
    GS <- do.call(rbind, lapply(M, grow)); A <- GS[, M, drop = FALSE]
    Ai <- tryCatch(chol2inv(chol(A)), error = function(e) NULL); if (is.null(Ai)) return(NULL)
    b <- drop(Ai %*% z[M]); rss <- yty - sum(z[M] * b); B <- Ai %*% GS
    dd <- dg - colSums(GS * B); r <- z - drop(crossprod(GS, b)); add <- rss - r^2 / dd; add[dd < 1e-8 * n] <- NA; add[M] <- NA
    list(rss = rss, add = add, del = rss + b^2 / diag(Ai)) }
  nb <- function(M) {              # best add / delete / swap by RSS (enough: every prior here depends on (k, R2) only)
    sc <- scan(M); if (is.null(sc)) return(NULL); k <- length(M); out <- list(rss = sc$rss)
    if (k < Ksearch && any(is.finite(sc$add))) { l <- which.min(sc$add); out$add <- list(M = sort(c(M, l)), rss = sc$add[l]) }
    if (k > 0) { j <- which.min(sc$del); out$del <- list(M = M[-j], rss = sc$del[j])
      best <- Inf; bm <- NULL
      for (i in seq_len(k)) { s2 <- scan(M[-i]); if (is.null(s2)) next; a <- s2$add; a[M[i]] <- NA; if (!any(is.finite(a))) next
        l <- which.min(a); if (a[l] < best) { best <- a[l]; bm <- sort(c(M[-i], l)) } }
      if (!is.null(bm)) out$swap <- list(M = bm, rss = best) }
    out }
  memo <- new.env(); nbm <- function(M) { key <- if (length(M)) paste(M, collapse = ",") else "empty"; v <- memo[[key]]; if (is.null(v)) { v <- nb(M); memo[[key]] <- if (is.null(v)) NA else v }; if (identical(v, NA)) NULL else v }
  climb <- function(M, score, moves = c("add", "del", "swap"), maxit = 300) {
    for (it in seq_len(maxit)) { o <- nbm(M); if (is.null(o)) break; cur <- score(length(M), 1 - o$rss / yty); bestv <- cur; bestM <- NULL
      for (mv in moves) if (!is.null(o[[mv]])) { v <- score(length(o[[mv]]$M), 1 - o[[mv]]$rss / yty); if (is.finite(v) && v > bestv + 1e-9) { bestv <- v; bestM <- o[[mv]]$M } }
      if (is.null(bestM)) break; M <- bestM }
    o <- nbm(M); list(M = M, F = if (is.null(o)) -Inf else score(length(M), 1 - o$rss / yty)) }
  # --- (2) oracle: size known. fixed-size swap search from S0 and from forward selection to size s0
  rssscore <- function(k, R2) R2
  oS <- climb(S0, rssscore, "swap"); fs <- integer(0); for (i in seq_len(s0)) fs <- nbm(fs)$add$M; oF <- climb(fs, rssscore, "swap")
  orc <- if (oF$F > oS$F + 1e-12) oF$M else oS$M
  XS <- X[, S0, drop = FALSE]; G0 <- crossprod(XS); b0 <- solve(G0, z[S0]); rss0 <- yty - sum(z[S0] * b0); tS0 <- b0 / sqrt(diag(solve(G0)) * rss0 / (n - s0 - 1))
  base <- data.frame(setting_id = sid, rep = rep, n = n, p = p, s0 = s0, id_err = id_err, F_S0 = F_S0,
    S0_swapopt = identical(oS$M, S0), orc_exact = identical(orc, S0), orc_TP = sum(orc %in% S0), fs_exact = identical(sort(fs), S0), fs_TP = sum(fs %in% S0),
    tmin_S0 = min(abs(tS0)), R2_S0 = 1 - rss0 / yty)
  # --- (3) prior screen
  hpm <- ints(rec$hpm); mpm <- ints(rec$selected)
  res <- lapply(seq_len(nrow(combos)), function(i) { sp <- size_priors[[combos$size[i]]]; sl <- slabs[[combos$slab[i]]]
    score <- function(k, R2) sp(k, p) + sl(k, R2, n)
    st <- list(climb(integer(0), score), climb(hpm, score), climb(mpm, score)); a <- st[[which.max(vapply(st, `[[`, 0, "F"))]]
    cs <- climb(S0, score); b <- if (cs$F > a$F + 1e-9) cs else a
    FS0 <- score(s0, base$R2_S0); ohp <- nbm(hpm); Fh <- if (is.null(ohp)) NA else score(length(hpm), 1 - ohp$rss / yty)
    # baseline prior only: gain of the proxies over the v3 HPM under the EXACT engine score (a positive gain = a model the
    # sampler never scored that beats everything it did score, i.e. a search miss)
    eg <- if (i == 1) c(as.numeric(Feng(a$M)) - rec$logpost_hpm, as.numeric(Feng(b$M)) - rec$logpost_hpm) else c(NA, NA)
    data.frame(size_prior = combos$size[i], slab = combos$slab[i], A_k = length(a$M), A_TP = sum(a$M %in% S0), A_exact = identical(a$M, S0),
      B_k = length(b$M), B_TP = sum(b$M %in% S0), B_exact = identical(b$M, S0), S0_localmode = identical(cs$M, S0), gap_S0_A = FS0 - a$F,
      A_gain_hpm = a$F - Fh, B_gain_hpm = b$F - Fh, eng_gain_A = eg[1], eng_gain_B = eg[2], from_empty_k = length(st[[1]]$M), from_empty_F_minus_A = st[[1]]$F - a$F,
      A_model = paste(a$M, collapse = ","), B_model = paste(b$M, collapse = ",")) })
  cbind(base, do.call(rbind, res), v3_hpm_exact = identical(hpm, S0), v3_mpm_exact = identical(mpm, S0), v3_hpm_k = length(hpm), v3_mpm_TP = sum(mpm %in% S0), v3_mpm_k = length(mpm))
}
jobs <- expand.grid(rep = reps, sid = S$setting_id, stringsAsFactors = FALSE); set.seed(1); jobs <- jobs[sample(nrow(jobs)), ]   # shuffle = balance the cores
t0 <- Sys.time()
out <- mclapply(seq_len(nrow(jobs)), function(i) tryCatch(one(jobs$sid[i], jobs$rep[i]), error = function(e) { message(jobs$sid[i], " ", jobs$rep[i], ": ", conditionMessage(e)); NULL }), mc.cores = nc, mc.preschedule = TRUE)
out <- do.call(rbind, out[!vapply(out, is.null, TRUE)])
write.table(out, outf, sep = "\t", quote = FALSE, row.names = FALSE)
cat(nrow(jobs), "data sets,", nrow(out), "rows,", round(as.numeric(difftime(Sys.time(), t0, units = "secs"))), "s wall on", nc, "cores\n")
