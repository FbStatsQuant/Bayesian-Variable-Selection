# run_dry_archive.R -- run the script in `dry` mode on ARCHIVED reps (1-20; strong S1 1-60) and compare with an independent oracle
# computed from designer_A/out/15_rules_per_fit.tsv (tp/fp per rule).  No fresh records are touched.
P <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf"; OUT <- file.path(P, "experiments/X2/verify26/out")
SCRIPT <- file.path(P, "designer_A/scripts/26_x2_rule_v5.R"); REC <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs"
of <- file.path(OUT, "dry_archive.txt"); r <- system2("nice", c("-n", "19", "Rscript", SCRIPT, REC, of, "dry"), stdout = TRUE, stderr = TRUE); cat(r, sep = "\n")
t <- read.delim(file.path(P, "designer_A/out/15_rules_per_fit.tsv"), stringsAsFactors = FALSE)
S2 <- function(k) sprintf("S2_%03d", k); S1 <- function(k) sprintf("S1_%02d", k)
D <- list(nu6 = list(S2(seq(10,120,10)), 1:20), nu352 = list(S2(seq(9,119,10)), 1:20), s1s = list(S1(c(3,4,11,12)), 1:60), s1w = list(S1(c(1,2,9,10)), 1:20))
st <- lapply(names(D), function(s) { x <- t[t$setting_id %in% D[[s]][[1]] & t$rep %in% D[[s]][[2]], ]; stopifnot(nrow(x) == length(D[[s]][[1]]) * length(D[[s]][[2]]))
  for (k in 0:2) { x[[paste0("e", k)]] <- x$tp0 * 0 + (x[[paste0("tp", k)]] == x$s0 & x[[paste0("fp", k)]] == 0); x[[paste0("h", k)]] <- x$s0 - x[[paste0("tp", k)]] + x[[paste0("fp", k)]] }; x }); names(st) <- names(D)
cat("\n--- independent oracle from 15_rules_per_fit.tsv ---\n")
ok <- TRUE; gates <- list()
p <- sapply(1:2, function(k) { x <- st$nu6; W <- sum(x[[paste0("e", k)]] == 1 & x$e0 == 0); L <- sum(x[[paste0("e", k)]] == 0 & x$e0 == 1); if (W + L == 0) 1 else sum(dbinom(W:(W + L), W + L, .5)) }); adj <- p.adjust(p, "holm")
for (k in 1:2) { g <- c(); u <- function(s) { x <- st[[s]]; e <- x[[paste0("e", k)]]; list(n = nrow(x), W = sum(e == 1 & x$e0 == 0), L = sum(e == 0 & x$e0 == 1), sdh = sum(x[[paste0("h", k)]] - x$h0)) }
  a <- u("nu6"); g["P1"] <- adj[k] <= .05; g["P2"] <- 50 * (a$W - a$L) >= a$n; g["G2a"] <- 20 * a$sdh <= a$n; b <- u("nu352"); g["G2c"] <- 20 * b$sdh <= b$n
  c1 <- u("s1s"); ub <- if (c1$L == c1$n) 1 else binom.test(c1$L, c1$n, alternative = "less", conf.level = .95)$conf.int[2]; g["G1"] <- c1$W >= c1$L; g["NI"] <- ub < .02; g["G2b"] <- 20 * c1$sdh <= c1$n; w <- u("s1w"); g["G2d"] <- 20 * w$sdh <= w$n
  gates[[k]] <- g; cat(sprintf("oracle R%d: nu6 W %d L %d (p %.4f adj %.4f) | nu352 W %d L %d | s1s W %d L %d ub %.4f | gates %s\n", k, a$W, a$L, p[k], adj[k], b$W, b$L, c1$W, c1$L, ub, paste(names(g), ifelse(g, "pass", "FAIL"), collapse = " "))) }
for (k in 1:2) { l <- grep(sprintf("^R%d gates:", k), r, value = TRUE); sg <- sub(sprintf("^R%d gates: ", k), "", l); og <- paste(sprintf("%s %s", names(gates[[k]]), ifelse(gates[[k]], "pass", "FAIL")), collapse = " | "); cat(sprintf("R%d gates agree: %s\n", k, identical(sg, og))) }
pass <- sapply(gates, all); d2 <- sum(c(st$nu6$h2 - st$nu6$h1, st$nu352$h2 - st$nu352$h1)); d1 <- sum(c(st$s1s$h2 - st$s1s$h1, st$s1w$h2 - st$s1w$h1)); cat(sprintf("oracle pass: R1 %s R2 %s; sum dHam(R2-R1): S2 %d (/480 = %+.4f) S1 %d (/320 = %+.4f)\n", pass[1], pass[2], d2, d2/480, d1, d1/320))
# compare per-fit tables
tsv <- read.delim(file.path(OUT, "dry_archive_per_fit.tsv"), stringsAsFactors = FALSE); for (s in names(D)) { x <- st[[s]]; y <- tsv[tsv$stratum == s, ]; m <- merge(x, y, by = c("setting_id", "rep")); cat(sprintf("per-fit %s: n=%d  ex0/ex1/ex2/h0/h1/h2 identical: %s\n", s, nrow(m), all(m$e0 == m$ex0 & m$e1 == m$ex1 & m$e2 == m$ex2 & m$h0 == m$h0.y & m$h1 == m$h1.y & m$h2 == m$h2.y))) }
