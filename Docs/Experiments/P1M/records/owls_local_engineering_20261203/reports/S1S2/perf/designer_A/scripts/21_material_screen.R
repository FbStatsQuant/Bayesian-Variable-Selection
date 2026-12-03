# 21_material_screen.R -- tables for MATERIAL.md from the existing prior screens (scripts 04 and 10); no new fits.
# Mode proxies: A = local search from the empty model, the stored HPM and the stored MPM (reps 1-100 only);
#               B = A plus a start at S0 (an upper bound on "the mode is S0"). Reps 101-140 have no stored fit: use B only.
# Usage: Rscript scripts/21_material_screen.R $D
D <- commandArgs(TRUE)[1]; options(width = 220)
rd <- function(f) read.delim(file.path(D, "out", f), stringsAsFactors = FALSE)
S <- rbind(rd("screen_S1.tsv"), rd("screen_S2.tsv")); Fr <- rd("screen_fresh_101_140.tsv")
strat <- function(x) { id <- as.integer(sub("S[12]_", "", x$setting_id)); s1 <- substr(x$setting_id, 1, 2) == "S1"; nu <- ifelse(s1, NA, ((id - 1) %% 10) + 1)
  bt2 <- !s1 & (((id - 1) %/% 30) %% 2 == 1)
  ifelse(s1, c("S1 SNR 0.5", "S1 SNR 1", "S1 SNR 2", "S1 SNR 3")[((id - 1) %% 4) + 1],
         ifelse(nu == 10, paste0("S2 nu 6 n", x$n), ifelse(nu == 9, paste0("S2 nu 3.52 n", x$n), "S2 nu <= 2.07"))) }
S$str <- strat(S); Fr$str <- strat(Fr); S$prior <- paste(S$size_prior, S$slab, sep = " | "); Fr$prior <- paste(Fr$size_prior, Fr$slab, sep = " | ")
cnt <- function(v) lengths(strsplit(as.character(v), ","))                       # model size from the model string
fp <- function(x, which) { k <- x[[paste0(which, "_k")]]; k - x[[paste0(which, "_TP")]] }
base <- "BB(1,p) | g=n"; pri <- c(base, "h=1/p | g=n", "h=2/p | g=n", "h=5/p | g=n", "h=10/p | g=n", "h=20/p | g=n", "BB(1,1) | g=n", "BB(1,p) | ZS", "BB(1,p) | hg/n", "BB(1,p) | EBloc", "BB(1,p) | g=sqrt(n)")
key <- function(x) paste(x$setting_id, x$rep)
tab <- function(X, lab, useA) { cat("\n==", lab, "==\n"); b <- X[X$prior == base, ]; b <- b[order(key(b)), ]
  for (pr in pri) { a <- X[X$prior == pr, ]; a <- a[order(key(a)), ]; stopifnot(identical(key(a), key(b)))
    r <- do.call(rbind, lapply(split(seq_len(nrow(a)), a$str), function(i) { z <- a[i, ]; y <- b[i, ]
      c(fits = length(i), B = sum(z$B_exact), dB = sum(z$B_exact) - sum(y$B_exact), B_win = sum(z$B_exact & !y$B_exact), B_loss = sum(!z$B_exact & y$B_exact),
        if (useA) c(A = sum(z$A_exact), dA = sum(z$A_exact) - sum(y$A_exact), A_FP = round(mean(fp(z, "A")), 3), base_A_FP = round(mean(fp(y, "A")), 3), A_ham = round(mean(z$s0 - z$A_TP + fp(z, "A")), 3), base_A_ham = round(mean(y$s0 - y$A_TP + fp(y, "A")), 3)),
        B_FP = round(mean(fp(z, "B")), 3), base_B_FP = round(mean(fp(y, "B")), 3), B_ham = round(mean(z$s0 - z$B_TP + fp(z, "B")), 3), base_B_ham = round(mean(y$s0 - y$B_TP + fp(y, "B")), 3)) }))
    cat("\n--", pr, "against", base, "--\n"); print(r) } }
sink(file.path(D, "out/21_material_screen.txt"), split = TRUE)
tab(S, "reps 1-100 (13,600 data sets)", TRUE)
tab(Fr, "reps 101-140 (fresh for the screen; B only)", FALSE)
sink()
