# 26_x2_rule_v5.R -- the FROZEN X2 decision rule, applied to a records directory. Gates and decision only.
# Rule: experiments/X2/X2_RULE_v5.md (sha256 5234161eb8d82572a9c5b9ec4610c664f673f7f85c05db0c7cbadf53f46eaef1) with the lead's
# interpretations in X2_RULE_v5_LOCK.md (sha256 6f098a60a78826bbe84cff364b0c2ba048f74351915741fea949641b1af48c07).
# This script adds nothing to the rule. Where the rule is silent the script stops and says so; it does not guess.
#   R0 = selected; R1 = extra$hpm; R2 = extra$mpm_list.  NA mpm_list -> R2 reports R0's model (a tie); an EMPTY mpm_list is the empty model.
#   Terminal failure (status != "ok", or a failed json stub without rds) -> empty selection for all three rules.
#   A stratum is read only when every planned fit has a record or a terminal failure; otherwise the rule WAITS.
# Usage: Rscript 26_x2_rule_v5.R <records dir: <setting>/rep_RRR.{rds,json}> <out.txt> [fresh|dry]
#   fresh (default): the design of rule section 1 (reps 141-160; strong S1 reps 141-200).
#   dry: a mechanical test on archived records with the same cell sizes (reps 1-20; strong S1 reps 1-60). NOT a result.
a <- commandArgs(TRUE); recs <- a[1]; outf <- a[2]; mode <- if (length(a) > 2) a[3] else "fresh"; stopifnot(mode %in% c("fresh", "dry"))
S2 <- function(k) sprintf("S2_%03d", k); S1 <- function(k) sprintf("S1_%02d", k)
r20 <- if (mode == "fresh") 141:160 else 1:20; r60 <- if (mode == "fresh") 141:200 else 1:60
STR <- list(nu6   = list(lab = "S2 nu = 6",    cells = S2(seq(10, 120, 10)), reps = r20),
            nu352 = list(lab = "S2 nu = 3.52", cells = S2(seq(9, 119, 10)),  reps = r20),
            s1s   = list(lab = "strong S1",    cells = S1(c(3, 4, 11, 12)),  reps = r60),
            s1w   = list(lab = "weak S1",      cells = S1(c(1, 2, 9, 10)),   reps = r20))
one <- function(sid, rep) {
  f <- file.path(recs, sid, sprintf("rep_%03d.rds", rep)); j <- sub("rds$", "json", f)
  z <- data.frame(setting_id = sid, rep = rep, state = "missing", na_list = FALSE, s0 = NA, ex0 = NA, ex1 = NA, ex2 = NA, h0 = NA, h1 = NA, h2 = NA)
  sc <- function(S, S0) { S <- as.integer(S); tp <- sum(S %in% S0); c(as.integer(tp == length(S0) && length(S) == tp), length(S0) - tp + length(S) - tp) }
  fill <- function(z, S0, R) { for (k in 0:2) { v <- sc(R[[k + 1]], S0); z[[paste0("ex", k)]] <- v[1]; z[[paste0("h", k)]] <- v[2] }; z$s0 <- length(S0); z }
  if (file.exists(f)) { r <- readRDS(f); S0 <- as.integer(r$support)
    if (!identical(r$status, "ok")) { z$state <- "failed"; return(fill(z, S0, list(integer(0), integer(0), integer(0)))) }
    e <- r$extra; if (!all(c("hpm", "mpm_list") %in% names(e))) stop(sid, " rep ", rep, ": extra$hpm or extra$mpm_list is absent; the rule does not define this case")
    if (is.null(r$selected) && !("selected" %in% names(r))) stop(sid, " rep ", rep, ": `selected` is absent")
    R0 <- as.integer(r$selected); R1 <- as.integer(e$hpm); m <- e$mpm_list
    if (length(m) == 1 && is.na(m)) { z$na_list <- TRUE; R2 <- R0 } else R2 <- as.integer(m)
    if (anyNA(R1)) stop(sid, " rep ", rep, ": extra$hpm is NA on a completed fit; the rule does not define this case")
    z$state <- "ok"; return(fill(z, S0, list(R0, R1, R2))) }
  if (file.exists(j)) { st <- tryCatch(jsonlite::fromJSON(j), error = function(e) NULL)
    if (!is.null(st) && !identical(st$status, "ok")) { z$state <- "failed"; S0 <- as.integer(st$support)
      if (!length(S0)) stop(sid, " rep ", rep, ": failed stub without `support`; cannot score an empty selection")
      return(fill(z, S0, list(integer(0), integer(0), integer(0)))) } }
  z }
T <- do.call(rbind, lapply(names(STR), function(s) { g <- expand.grid(rep = STR[[s]]$reps, sid = STR[[s]]$cells, stringsAsFactors = FALSE)
  cbind(stratum = s, do.call(rbind, Map(one, g$sid, g$rep))) }))
write.table(T, sub("\\.txt$", "_per_fit.tsv", outf), sep = "\t", quote = FALSE, row.names = FALSE)
done <- vapply(names(STR), function(s) all(T$state[T$stratum == s] != "missing"), TRUE)
mcn <- function(W, L) if (W + L == 0) 1 else pbinom(W - 1, W + L, .5, lower.tail = FALSE)
strz <- function(x, k) { d <- x[[paste0("ex", k)]] - x$ex0; m <- tapply(d, x$setting_id, mean); v <- tapply(d, x$setting_id, var); n <- tapply(d, x$setting_id, length)
  se <- sqrt(sum(v / n)) / length(m); if (se == 0) (if (mean(m) > 0) 0 else 1) else pnorm(mean(m) / se, lower.tail = FALSE) }
st <- function(s, k) { x <- T[T$stratum == s, ]; e <- x[[paste0("ex", k)]]; W <- sum(e == 1 & x$ex0 == 0); L <- sum(e == 0 & x$ex0 == 1)
  list(n = nrow(x), W = W, L = L, gain = mean(tapply(e - x$ex0, x$setting_id, mean)), dHam = mean(x[[paste0("h", k)]] - x$h0), x = x) }
wlcell <- function(x, k) { e <- x[[paste0("ex", k)]]; paste0("   W, L by cell: ", paste(sprintf("%s %d,%d", names(tapply(e, x$setting_id, sum)), tapply(e == 1 & x$ex0 == 0, x$setting_id, sum), tapply(e == 0 & x$ex0 == 1, x$setting_id, sum)), collapse = "; "), "\n") }
sink(outf, split = TRUE)
cat("X2 decision, frozen rule v5 (sha256 5234161e...f46eaef1; lock 6f098a60...1af48c07). Records:", recs, "\n")
if (mode == "dry") cat("*** DRY RUN on archived records (reps 1-20; strong S1 reps 1-60). A mechanical test of the code. NOT a result. ***\n")
for (s in names(STR)) { x <- T[T$stratum == s, ]; cat(sprintf("%-13s planned %3d | ok %3d | terminal failures %d | missing %d | NA mpm_list %d | %s\n", STR[[s]]$lab, nrow(x),
  sum(x$state == "ok"), sum(x$state == "failed"), sum(x$state == "missing"), sum(x$na_list), if (done[[s]]) "complete" else "INCOMPLETE: not read")) }
G <- list(); pass <- c(R1 = NA, R2 = NA)
if (done[["nu6"]]) { p <- c(mcn(st("nu6", 1)$W, st("nu6", 1)$L), mcn(st("nu6", 2)$W, st("nu6", 2)$L)); o <- order(p); adj <- numeric(2)
  adj[o[1]] <- min(1, 2 * p[o[1]]); adj[o[2]] <- max(adj[o[1]], p[o[2]]) }
for (k in 1:2) { g <- c()
  if (done[["nu6"]]) { u <- st("nu6", k); g["P1"] <- adj[k] <= 0.05; g["P2"] <- u$gain >= 0.02; g["G2a"] <- u$dHam <= 0.05
    cat(sprintf("\nR%d | S2 nu 6: W %d L %d of %d; McNemar one-sided p %.4f, Holm-adjusted %.4f; stratified z p %.4f (reported, no gate); Gain %+.4f; dHam %+.4f\n", k, u$W, u$L, u$n, p[k], adj[k], strz(u$x, k), u$gain, u$dHam))
    cat(wlcell(u$x, k)) }
  if (done[["nu352"]]) { u <- st("nu352", k); g["G2c"] <- u$dHam <= 0.05; cat(sprintf("R%d | S2 nu 3.52: W %d L %d of %d; dHam %+.4f\n", k, u$W, u$L, u$n, u$dHam)); cat(wlcell(u$x, k)) }
  if (done[["s1s"]]) { u <- st("s1s", k); ub <- if (u$L == u$n) 1 else qbeta(0.95, u$L + 1, u$n - u$L); g["G1"] <- u$W >= u$L; g["NI"] <- ub < 0.02; g["G2b"] <- u$dHam <= 0.05
    cat(sprintf("R%d | strong S1: W %d L %d of %d; 95%% upper limit on the loss rate %.4f; dHam %+.4f\n", k, u$W, u$L, u$n, ub, u$dHam)); cat(wlcell(u$x, k)) }
  if (done[["s1w"]]) { u <- st("s1w", k); g["G2d"] <- u$dHam <= 0.05; cat(sprintf("R%d | weak S1: dHam %+.4f over %d fits\n", k, u$dHam, u$n)); cat(wlcell(u$x, k)) }
  G[[k]] <- g; cat(sprintf("R%d gates: %s\n", k, paste(sprintf("%s %s", names(g), ifelse(g, "pass", "FAIL")), collapse = " | ")))
  if (all(done)) pass[k] <- all(g[c("P1", "P2", "G2a", "G2c", "G1", "NI", "G2b", "G2d")]) }
cat("\nDECISION: ")
if (!all(done)) { cat("no recommendation; incomplete package (", paste(vapply(names(STR)[!done], function(s) STR[[s]]$lab, ""), collapse = ", "), "not complete).\n")
} else if (!any(pass)) { cat("no rule passes: keep v3.1.1 (option 0).\n")
} else if (sum(pass) == 1) { cat("recommend", names(pass)[pass], "\n")
} else { x2 <- T[T$stratum %in% c("nu6", "nu352"), ]; x1 <- T[T$stratum %in% c("s1s", "s1w"), ]; D2 <- mean(x2$h2 - x2$h1); D1 <- mean(x1$h2 - x1$h1)
  r2 <- (D2 < -0.05 && D1 <= 0.05) || (D1 < -0.05 && D2 <= 0.05)
  cat(sprintf("both pass; tie-break D_S2 %+.4f (%d fits), D_S1 %+.4f (%d fits): recommend %s\n", D2, nrow(x2), D1, nrow(x1), if (r2) "R2" else "R1")) }
# Rule section 9 (descriptive, enters no gate): 95% percentile interval, 10,000 resamples of fits WITHIN cell, RNG seed 20261127.
# One set of resample indices per cell is shared by every contrast. Quantiles: quantile(type = 7) at 0.025 / 0.975.
if (any(done)) { set.seed(20261127); B <- 10000L; Tb <- T[T$stratum %in% names(STR)[done], ]; cells <- unique(Tb[c("stratum", "setting_id")]); acc <- list()
  for (i in seq_len(nrow(cells))) { x <- Tb[Tb$stratum == cells$stratum[i] & Tb$setting_id == cells$setting_id[i], ]; ix <- matrix(sample.int(nrow(x), nrow(x) * B, replace = TRUE), nrow(x), B); sm <- function(v) colSums(matrix(v[ix], nrow(x), B))
    for (k in 1:2) { acc[[sprintf("%s|%d|e", cells$stratum[i], k)]] <- c(acc[[sprintf("%s|%d|e", cells$stratum[i], k)]], list(sm(x[[paste0("ex", k)]] - x$ex0) / nrow(x)))
      acc[[sprintf("%s|%d|h", cells$stratum[i], k)]] <- c(acc[[sprintf("%s|%d|h", cells$stratum[i], k)]], list(sm(x[[paste0("h", k)]] - x$h0)))
      acc[[sprintf("%s|%d|n", cells$stratum[i], k)]] <- c(acc[[sprintf("%s|%d|n", cells$stratum[i], k)]], nrow(x)) }
    acc[[sprintf("%s|d", cells$stratum[i])]] <- c(acc[[sprintf("%s|d", cells$stratum[i])]], list(sm(x$h2 - x$h1))) }
  ci <- function(v) sprintf("[%+.4f, %+.4f]", quantile(v, .025, names = FALSE), quantile(v, .975, names = FALSE)); cat("\nBootstrap 95% percentile intervals (descriptive; 10,000 resamples within cell; seed 20261127):\n")
  for (s in names(STR)[done]) for (k in 1:2) { n <- sum(unlist(acc[[sprintf("%s|%d|n", s, k)]])); ge <- Reduce(`+`, acc[[sprintf("%s|%d|e", s, k)]]) / length(acc[[sprintf("%s|%d|e", s, k)]]); dh <- Reduce(`+`, acc[[sprintf("%s|%d|h", s, k)]]) / n
    cat(sprintf("R%d | %-13s Gain %+.4f %s | dHam %+.4f %s\n", k, STR[[s]]$lab, st(s, k)$gain, ci(ge), st(s, k)$dHam, ci(dh))) }
  for (g in list(c("nu6", "nu352"), c("s1s", "s1w"))) if (all(done[g])) { n <- sum(T$stratum %in% g); dd <- Reduce(`+`, lapply(g, function(s) Reduce(`+`, acc[[paste0(s, "|d")]]))) / n
    cat(sprintf("R2 - R1 Hamming, %s: %+.4f %s\n", if (g[1] == "nu6") "S2 (480 fits)" else "S1 (320 fits)", mean(T$h2[T$stratum %in% g] - T$h1[T$stratum %in% g]), ci(dd))) } }
if (mode == "dry") cat("*** DRY RUN: the line above has no meaning as a result. ***\n")
sink()
