# lib26.R -- fixture builder + independent oracle for verifying designer_A/scripts/26_x2_rule_v5.R (verifier, 2026-11-27)
# The oracle is written from the rule text (X2_RULE_v5.md + LOCK), with exact integer arithmetic at the thresholds, and with
# stock R routines (p.adjust holm, binom.test) where the script uses hand-rolled ones.
SCRIPT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/designer_A/scripts/26_x2_rule_v5.R"
S2 <- function(k) sprintf("S2_%03d", k); S1 <- function(k) sprintf("S1_%02d", k)
DESIGN <- list(nu6 = list(cells = S2(seq(10,120,10)), reps = 141:160), nu352 = list(cells = S2(seq(9,119,10)), reps = 141:160),
               s1s = list(cells = S1(c(3,4,11,12)), reps = 141:200), s1w = list(cells = S1(c(1,2,9,10)), reps = 141:160))
E <- 1:3; WA <- 1:2; WB <- c(1L,2L,4L); BIG <- 4:8; XT <- c(1:3, 4L)   # exact; ham1; ham2; ham8 (miss 3 + 5 fp); ham1
base_fits <- function() {
  f <- do.call(rbind, lapply(names(DESIGN), function(s) { g <- expand.grid(rep = DESIGN[[s]]$reps, sid = DESIGN[[s]]$cells, stringsAsFactors = FALSE)
    data.frame(stratum = s, sid = g$sid, rep = g$rep, status = "ok", na = FALSE, stringsAsFactors = FALSE) }))
  f$S0 <- rep(list(E), nrow(f)); f$R0 <- rep(list(E), nrow(f)); f$R1 <- rep(list(E), nrow(f)); f$R2 <- rep(list(E), nrow(f)); f$present <- TRUE; f }
rows <- function(f, s) which(f$stratum == s)
setm <- function(f, s, idx, R0 = NULL, R1 = NULL, R2 = NULL, na = NULL, status = NULL) { r <- rows(f, s)[idx]
  for (i in r) { if (!is.null(R0)) f$R0[[i]] <- R0; if (!is.null(R1)) f$R1[[i]] <- R1; if (!is.null(R2)) f$R2[[i]] <- R2
    if (!is.null(na)) f$na[i] <- na; if (!is.null(status)) f$status[i] <- status }; f }
write_fixture <- function(f, dir, drop_json_stub = FALSE) { unlink(dir, recursive = TRUE); for (i in seq_len(nrow(f))) { if (!f$present[i]) next
  d <- file.path(dir, f$sid[i]); dir.create(d, FALSE, TRUE); st <- f$status[i]
  rec <- list(setting_id = f$sid[i], rep = f$rep[i], status = if (st == "ok") "ok" else "failed: boom", support = f$S0[[i]])
  if (st == "ok") { rec$selected <- f$R0[[i]]; rec$extra <- list(hpm = f$R1[[i]], mpm_list = if (f$na[i]) NA_integer_ else f$R2[[i]]) } else rec$selected <- f$R1[[i]]  # a failed fit may still carry a model; it must be ignored
  saveRDS(rec, file.path(d, sprintf("rep_%03d.rds", f$rep[i]))) } ; invisible(dir) }
# ---- oracle ----
ex <- function(S, S0) setequal(S, S0); ham <- function(S, S0) length(setdiff(S0, S)) + length(setdiff(S, S0))
oracle <- function(f) { f <- f[f$present, ]
  f$e0 <- f$e1 <- f$e2 <- NA; f$h0 <- f$h1 <- f$h2 <- NA
  for (i in seq_len(nrow(f))) { S0 <- f$S0[[i]]; if (f$status[i] != "ok") { R <- list(integer(0), integer(0), integer(0)) } else { R <- list(f$R0[[i]], f$R1[[i]], if (f$na[i]) f$R0[[i]] else f$R2[[i]]) }
    for (k in 0:2) { f[[paste0("e", k)]][i] <- ex(R[[k+1]], S0); f[[paste0("h", k)]][i] <- ham(R[[k+1]], S0) } }
  complete <- sapply(names(DESIGN), function(s) { n <- length(DESIGN[[s]]$cells) * length(DESIGN[[s]]$reps); sum(f$stratum == s) == n }); names(complete) <- names(DESIGN)
  out <- list(complete = complete, R = list())
  S <- function(s, k) { x <- f[f$stratum == s, ]; e <- x[[paste0("e", k)]]; W <- sum(e & !x$e0); L <- sum(!e & x$e0); n <- nrow(x)
    cellgain <- tapply((e & !x$e0) * 1 - (!e & x$e0) * 1, x$sid, mean); sdh <- sum(x[[paste0("h", k)]] - x$h0)
    list(n = n, W = W, L = L, gain = mean(cellgain), sumdh = sdh, dHam = sdh / n, x = x) }
  if (complete[["nu6"]]) { p <- sapply(1:2, function(k) { u <- S("nu6", k); N <- u$W + u$L; if (N == 0) 1 else sum(dbinom(u$W:N, N, .5)) }); adj <- p.adjust(p, "holm") }
  for (k in 1:2) { g <- c()
    if (complete[["nu6"]]) { u <- S("nu6", k); g["P1"] <- adj[k] <= 0.05; g["P2"] <- 50 * (u$W - u$L) >= u$n  # equal cells => exact integer form
      g["G2a"] <- 20 * u$sumdh <= u$n }
    if (complete[["nu352"]]) { u <- S("nu352", k); g["G2c"] <- 20 * u$sumdh <= u$n }
    if (complete[["s1s"]]) { u <- S("s1s", k); ub <- if (u$L == u$n) 1 else binom.test(u$L, u$n, alternative = "less", conf.level = 0.95)$conf.int[2]; g["G1"] <- u$W >= u$L; g["NI"] <- ub < 0.02; g["G2b"] <- 20 * u$sumdh <= u$n }
    if (complete[["s1w"]]) { u <- S("s1w", k); g["G2d"] <- 20 * u$sumdh <= u$n }
    out$R[[k]] <- g }
  pass <- sapply(1:2, function(k) length(out$R[[k]]) == 8 && all(out$R[[k]]))
  if (!all(complete)) out$decision <- "incomplete" else if (!any(pass)) out$decision <- "keep" else if (sum(pass) == 1) out$decision <- paste0("R", which(pass)) else {
    x2 <- f[f$stratum %in% c("nu6","nu352"), ]; x1 <- f[f$stratum %in% c("s1s","s1w"), ]; d2 <- sum(x2$h2 - x2$h1); d1 <- sum(x1$h2 - x1$h1)
    r2 <- (20 * d2 < -nrow(x2) && 20 * d1 <= nrow(x1)) || (20 * d1 < -nrow(x1) && 20 * d2 <= nrow(x2)); out$decision <- if (r2) "R2" else "R1"; out$D <- c(d2 / nrow(x2), d1 / nrow(x1)) }
  out$stats <- lapply(1:2, function(k) lapply(names(DESIGN)[complete], function(s) { u <- S(s, k); u$x <- NULL; u })); out }
# ---- run script + parse ----
run_script <- function(dir, tag, outdir, mode = "fresh") { of <- file.path(outdir, paste0(tag, ".txt"))
  r <- suppressWarnings(system2("nice", c("-n", "19", "Rscript", SCRIPT, dir, of, mode), stdout = TRUE, stderr = TRUE)); st <- attr(r, "status")
  list(out = r, status = if (is.null(st)) 0L else st, file = of) }
parse_run <- function(r) { o <- r$out; res <- list(error = r$status != 0)
  for (k in 1:2) { l <- grep(sprintf("^R%d gates:", k), o, value = TRUE); if (length(l)) { v <- strsplit(sub(sprintf("^R%d gates: ", k), "", l), " \\| ")[[1]]; v <- strsplit(v, " "); res[[paste0("R", k)]] <- setNames(sapply(v, `[`, 2) == "pass", sapply(v, `[`, 1)) } }
  d <- grep("^DECISION:", o, value = TRUE); res$decision_line <- d
  res$decision <- if (!length(d)) NA else if (grepl("incomplete", d)) "incomplete" else if (grepl("keep v3.1.1", d)) "keep" else if (grepl("both pass", d)) sub(".*recommend (R[12]).*", "\\1", d) else sub(".*recommend (R[12]).*", "\\1", d); res }
compare <- function(f, tag, outdir, scratch) { dir <- file.path(scratch, tag); write_fixture(f, dir); r <- run_script(dir, tag, outdir); p <- parse_run(r); o <- oracle(f)
  ok <- !p$error && identical(p$decision, o$decision)
  for (k in 1:2) { og <- o$R[[k]]; sg <- p[[paste0("R", k)]]; if (length(og)) { sg <- sg[names(og)]; if (anyNA(sg) || !all(sg == og)) ok <- FALSE } }
  list(tag = tag, ok = ok, script = p$decision, oracle = o$decision, line = p$decision_line, o = o, p = p, out = r$out) }
