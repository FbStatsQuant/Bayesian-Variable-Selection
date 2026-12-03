# 25_q2_slab_summary.R -- tables for Q2_SLAB.md from the Q2 slab screen (script 24); no fits.
# Proxies: A (reps 1-100: climbs from empty, stored HPM, stored MPM), B = A + a climb from S0 (upper bound on "mode is S0").
# Reps 101-140 have no stored fit, so A starts from the empty model only; use B there.
# Usage: Rscript scripts/25_q2_slab_summary.R $D
D <- commandArgs(TRUE)[1]; options(width = 250)
rd <- function(f) read.delim(file.path(D, "out", f), stringsAsFactors = FALSE)
S <- rbind(rd("q2_screen_S1.tsv"), rd("q2_screen_S2.tsv")); Fr <- rd("q2_screen_fresh_101_140.tsv")
strat <- function(x) { id <- as.integer(sub("S[12]_", "", x$setting_id)); s1 <- substr(x$setting_id, 1, 2) == "S1"; nu <- ifelse(s1, NA, ((id - 1) %% 10) + 1)
  ifelse(s1, c("S1 SNR 0.5", "S1 SNR 1", "S1 SNR 2", "S1 SNR 3")[((id - 1) %% 4) + 1],
         ifelse(nu == 10, paste0("S2 nu 6 n", x$n), ifelse(nu == 9, paste0("S2 nu 3.52 n", x$n), "S2 nu <= 2.07"))) }
grp <- function(s) ifelse(s %in% c("S1 SNR 2", "S1 SNR 3"), "strong S1", ifelse(grepl("^S2 nu (6|3.52)", s), "feasible S2", ifelse(grepl("^S1", s), "weak S1", "weak S2")))
S$str <- strat(S); Fr$str <- strat(Fr); S$grp <- grp(S$str); Fr$grp <- grp(Fr$str)
base <- "g=n"; slabs <- c("g=n", "g=max(n,p^2)", "hg3", "hg4", "hg/n3", "hg/n4", "ZS", "g=9n", "g=4n", "g=n/4")
key <- function(x) paste(x$setting_id, x$rep)
tab <- function(X, lab, useA, by) { cat("\n==", lab, "==\n"); b <- X[X$slab == base, ]; b <- b[order(key(b)), ]
  for (sl in slabs) { a <- X[X$slab == sl, ]; a <- a[order(key(a)), ]; stopifnot(identical(key(a), key(b)))
    r <- do.call(rbind, lapply(split(seq_len(nrow(a)), a[[by]]), function(i) { z <- a[i, ]; y <- b[i, ]
      c(fits = length(i), B = sum(z$B_exact), dB = sum(z$B_exact) - sum(y$B_exact), B_win = sum(z$B_exact & !y$B_exact), B_loss = sum(!z$B_exact & y$B_exact),
        if (useA) c(A = sum(z$A_exact), dA = sum(z$A_exact) - sum(y$A_exact)),
        FP = round(mean(if (useA) z$A_k - z$A_TP else z$B_k - z$B_TP), 3), base_FP = round(mean(if (useA) y$A_k - y$A_TP else y$B_k - y$B_TP), 3),
        Ham = round(mean(if (useA) z$s0 - 2 * z$A_TP + z$A_k else z$s0 - 2 * z$B_TP + z$B_k), 3), base_Ham = round(mean(if (useA) y$s0 - 2 * y$A_TP + y$A_k else y$s0 - 2 * y$B_TP + y$B_k), 3),
        # score of the two near-tie competitors against S0 (median; positive = the competitor beats S0)
        med_d_plus = round(median(z$d_plus, na.rm = TRUE), 2), med_d_minus = round(median(z$d_minus, na.rm = TRUE), 2),
        plus_beats = sum(z$d_plus > 0, na.rm = TRUE), minus_beats = sum(z$d_minus > 0, na.rm = TRUE)) }))
    cat("\n--", sl, "against", base, "(size prior BB(1,p)) --\n"); print(r) } }
sink(file.path(D, "out/24_q2_slab_screen.txt"), split = TRUE)
cat("Q2 slab screen (scripts 24, 25). FP and Ham are of proxy A on reps 1-100 and of proxy B on reps 101-140.\n")
cat("d_plus = score(best S0 + one null) - score(S0); d_minus = score(best S0 - one true) - score(S0).\n")
tab(S, "reps 1-100, by group", TRUE, "grp"); tab(S, "reps 1-100, by stratum", TRUE, "str")
tab(Fr, "reps 101-140 (B only), by group", FALSE, "grp"); tab(Fr, "reps 101-140 (B only), by stratum", FALSE, "str")
# consistency with the earlier screens (same data, same score form): B_exact of the slabs both screens hold
old <- rbind(rd("screen_S1.tsv"), rd("screen_S2.tsv")); old <- old[old$size_prior == "BB(1,p)", ]
cat("\n== check against the earlier screen (script 04), reps 1-100: B_exact agreement ==\n")
for (pr in list(c("g=n", "g=n"), c("ZS", "ZS"), c("hg/n", "hg/n3"))) { o <- old[old$slab == pr[1], ]; o <- o[order(key(o)), ]; a <- S[S$slab == pr[2], ]; a <- a[order(key(a)), ]
  stopifnot(identical(key(o), key(a))); cat(sprintf("%-6s old B %d, new B %d, same in %d of %d; A old %d, new %d\n", pr[2], sum(o$B_exact), sum(a$B_exact), sum(o$B_exact == a$B_exact), nrow(a), sum(o$A_exact), sum(a$A_exact))) }
lv <- rbind(rd("levers_S1.tsv"), rd("levers_S2.tsv")); lv <- lv[lv$size_prior == "BB(1,p)", ]
for (sl in c("g=4n", "g=n/4", "g=max(n,p^2)")) { o <- lv[lv$slab == sl, ]; o <- o[order(key(o)), ]; a <- S[S$slab == sl, ]; a <- a[order(key(a)), ]
  stopifnot(identical(key(o), key(a))); cat(sprintf("%-13s script-10 B %d, new B %d, same in %d of %d\n", sl, sum(o$B_exact), sum(a$B_exact), sum(o$B_exact == a$B_exact), nrow(a))) }
sink()
