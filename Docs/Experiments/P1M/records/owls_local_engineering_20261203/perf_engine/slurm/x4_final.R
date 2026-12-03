# x4_final.R -- mechanical readout of the LOCKED X4_SPEC_v5 -> reports/S1S2/perf/experiments/X4/FINAL_X4.md (facts only; decision by the spec's rule)
# Usage: Rscript --vanilla x4_final.R <sacct_tsv>   (pipe-separated: JobName|State|CPUTimeRAW, from `sacct -X -n -P -S 2026-11-27 --format=JobName,State,CPUTimeRAW`)
suppressPackageStartupMessages(library(jsonlite))
ENG <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; XD <- file.path(ENG, "reports/S1S2/perf/experiments/X4")
R1 <- file.path(ENG, "perf_runs/X1/records"); RC <- file.path(ENG, "perf_runs/X4/records/X4a"); R3 <- file.path(ENG, "perf_runs/X4/records/X3")
RD <- file.path(ENG, "perf_runs/X4/records/X4c"); R4D <- file.path(ENG, "perf_runs/X4/records/X4d"); RB <- file.path(ENG, "perf_runs/X4/records/X4b"); CAMP <- file.path(ENG, "runs/S1S2")
args <- commandArgs(TRUE); sacct <- read.delim(args[1], sep = "|", header = FALSE, col.names = c("jobid", "job", "state", "cpu"), stringsAsFactors = FALSE)
ld <- function(root, s, r) { f <- file.path(root, "smcbvs", s, sprintf("rep_%03d", r)); if (!file.exists(paste0(f, ".rds"))) return(NULL)
  x <- readRDS(paste0(f, ".rds")); x$.json <- fromJSON(paste0(f, ".json"), simplifyVector = FALSE); x }
iv <- function(x) { v <- suppressWarnings(as.integer(unlist(x))); unique(v[!is.na(v)]) }
rule_model <- function(x, rule) switch(rule, R0 = iv(x$selected), R1 = iv(x$extra$hpm), R2 = iv(x$extra$mpm_list))
met <- function(x, rule) { # exact, fp, fn, ham (failed fit = empty selection)
  S0 <- iv(x$support %||% x$.json$support); ok <- identical(x$status, "ok")
  m <- if (ok) rule_model(x, rule) else integer(0); fp <- length(setdiff(m, S0)); fn <- length(S0) - length(intersect(m, S0))
  c(exact = as.numeric(fp == 0 && fn == 0), fp = fp, fn = fn, ham = fp + fn) }
`%||%` <- function(a, b) if (is.null(a)) b else a
sign_p <- function(W, L) if (W + L == 0) 1 else 1 - pbinom(L - 1, W + L, 0.5)
cs <- lapply(c("a", "b", "c", "d"), function(t) { d <- read.delim(file.path(XD, sprintf("CS_%s.tsv", t)), stringsAsFactors = FALSE); d$tr <- t; d }); names(cs) <- c("a", "b", "c", "d")
out <- character(); P <- function(...) out <<- c(out, sprintf(...)); H <- function(x) P("\n%s", x)
P("STATUS_PLACEHOLDER")
P("\n# FINAL X4 readout (LOCKED X4_SPEC_v5, sha256 a0702ed64eb19a2f48aad212d50cfa367a975ce2e863eb9b60b107cd2f788e04; facts only)")
P("\nGenerated %s UTC by `perf_engine/slurm/x4_final.R`. Records: X1 `perf_runs/X1/records`, C1 `perf_runs/X4/records/X4a` (+X4b, X4c, X4d), X3 `perf_runs/X4/records/X3`.", format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC"))
chg <- function(t) cs[[t]][cs[[t]]$changed %in% TRUE, c("setting", "rep")]
CSab <- rbind(chg("a"), chg("b")); CSc <- chg("c"); CSabc <- rbind(CSab, CSc)
P("\nSets: CS(a) = %d, CS(b) = %d, CS(c) = %d, CS(d) = %d; a-c total fits = %d.", nrow(chg("a")), nrow(chg("b")), nrow(CSc), nrow(chg("d")), sum(sapply(cs[1:3], nrow)))
loadset <- function(set) lapply(seq_len(nrow(set)), function(i) list(s = set$setting[i], r = set$rep[i], x1 = ld(R1, set$setting[i], set$rep[i]), c1 = ld(RC, set$setting[i], set$rep[i]), x3 = ld(R3, set$setting[i], set$rep[i])))
fits <- loadset(CSabc); isab <- seq_along(fits) <= nrow(CSab)
miss <- sapply(fits, function(f) c(is.null(f$x1), is.null(f$c1), is.null(f$x3)))
H("## Completeness"); P("Missing records among CS(a+b+c) = %d fits: X1 %d, C1 %d, X3 %d (X3 is planned for CS(a+b) only: %d of its %d missing planned fits).", length(fits), sum(miss[1, ]), sum(miss[2, ]), sum(miss[3, isab]), sum(miss[3, isab]), sum(isab))
stat <- function(x) if (is.null(x)) NA else as.character(x$status)
# ---- criterion 1
H("## Criterion 1: failures (status != ok)")
f1 <- function(sel, arm) sum(sapply(fits[sel], function(f) { x <- f[[arm]]; !is.null(x) && !identical(x$status, "ok") }))
P("| set | X1 | C1 | X3 |\n|---|---|---|---|\n| CS(a+b), %d fits | %d | %d | %d |\n| CS(c), %d fits | %d | %d | n/a |", sum(isab), f1(isab, "x1"), f1(isab, "c1"), f1(isab, "x3"), sum(!isab), f1(!isab, "x1"), f1(!isab, "c1"))
nfail_other <- function(root, tasks) { n <- 0; for (i in seq_len(nrow(tasks))) { x <- ld(root, tasks[i, 1], tasks[i, 2]); if (!is.null(x) && !identical(x$status, "ok")) n <- n + 1 }; n }
c1_fail_all <- f1(rep(TRUE, length(fits)), "c1"); x1_fail_all <- f1(rep(TRUE, length(fits)), "x1")
crit1 <- f1(isab, "c1") <= max(f1(isab, "x1"), f1(isab, "x3")) && c1_fail_all <= x1_fail_all
P("\nC1 failures over CS(a+b+c) = %d; X1 on the same fits = %d. **Criterion 1: %s**", c1_fail_all, x1_fail_all, if (crit1) "PASS" else "FAIL")
# ---- criterion 2
H("## Criterion 2: accuracy against seed noise, CS(a+b)")
ab <- fits[isab]; ab <- Filter(function(f) !is.null(f$x1) && !is.null(f$c1) && !is.null(f$x3), ab)
P("\nFits with all three records: %d. W = C1 exact and X3 not; L = X3 exact and C1 not; one-sided exact sign p = P(Bin(W+L, 0.5) >= L). FAIL if L-W >= 3 and p < 0.10.", length(ab))
P("\n| rule | exact C1 / X3 / X1 | W | L | L-W | sign p | verdict |\n|---|---|---|---|---|---|---|")
c2fail <- FALSE
for (rule in c("R0", "R1", "R2")) { e <- sapply(ab, function(f) c(c1 = met(f$c1, rule)[["exact"]], x3 = met(f$x3, rule)[["exact"]], x1 = met(f$x1, rule)[["exact"]]))
  W <- sum(e["c1", ] == 1 & e["x3", ] == 0); L <- sum(e["x3", ] == 1 & e["c1", ] == 0); p <- sign_p(W, L); fl <- (L - W >= 3 && p < 0.10); c2fail <- c2fail || fl
  P("| %s | %d / %d / %d | %d | %d | %d | %.4f | %s |", rule, sum(e["c1", ]), sum(e["x3", ]), sum(e["x1", ]), W, L, L - W, p, if (fl) "FAIL" else "pass") }
P("\n**Criterion 2: %s**", if (c2fail) "FAIL" else "PASS")
H("Also reported (CS(a+b)): W/T/L against X1 (W = arm exact and X1 not), share of identical HPMs with X1, median max_j |dPIP_j| against X1")
P("| rule | C1 vs X1 W/T/L | X3 vs X1 W/T/L |\n|---|---|---|")
for (rule in c("R0", "R1", "R2")) { wtl <- function(a) { e <- sapply(ab, function(f) c(met(f[[a]], rule)[["exact"]], met(f$x1, rule)[["exact"]])); c(sum(e[1, ] == 1 & e[2, ] == 0), sum(e[1, ] == e[2, ]), sum(e[1, ] == 0 & e[2, ] == 1)) }
  P("| %s | %s | %s |", rule, paste(wtl("c1"), collapse = "/"), paste(wtl("x3"), collapse = "/")) }
hp <- function(a) mean(sapply(ab, function(f) setequal(iv(f[[a]]$extra$hpm), iv(f$x1$extra$hpm))))
dp <- function(a) median(sapply(ab, function(f) max(abs(f[[a]]$pip - f$x1$pip))))
P("\n| quantity | C1 vs X1 | X3 vs X1 |\n|---|---|---|\n| share identical HPM | %.4f | %.4f |\n| median max_j abs(dPIP_j) | %.5f | %.5f |", hp("c1"), hp("x3"), dp("c1"), dp("x3"))
# ---- criterion 3 (all of a-c, unchanged = ties)
H("## Criterion 3: paired Hamming difference C1 - X1 (unchanged fits are ties: identical path, X4b)")
Nall <- sum(sapply(cs[1:3], nrow)); P("| rule | sum over CS(a+b+c) of (Ham C1 - Ham X1) | mean over the %d fits of a-c | mean within CS(a+b+c), %d fits | threshold | verdict |\n|---|---|---|---|---|---|", Nall, length(fits))
c3ok <- TRUE
for (rule in c("R0", "R1", "R2")) { d <- sapply(fits, function(f) if (is.null(f$c1) || is.null(f$x1)) NA else met(f$c1, rule)[["ham"]] - met(f$x1, rule)[["ham"]]); sm <- sum(d, na.rm = TRUE); ok <- sm / Nall <= 0.05; c3ok <- c3ok && ok
  P("| %s | %g | %+.4f | %+.4f | <= +0.05 | %s |", rule, sm, sm / Nall, mean(d, na.rm = TRUE), if (ok) "pass" else "FAIL") }
P("\n**Criterion 3: %s**", if (c3ok) "PASS" else "FAIL")
# ---- criterion 4
H("## Criterion 4: evidence")
gap <- function(x) if (is.null(x)) NA else x$extra$log_Z_list - x$extra$log_Z
n1 <- sum(sapply(ab, function(f) gap(f$x1) > 1)); nc <- sum(sapply(ab, function(f) gap(f$c1) > 1)); n3 <- sum(sapply(ab, function(f) gap(f$x3) > 1))
c4a <- (nc - n1) <= (n3 - n1) + 3
P("CS(a+b), %d fits, raw gap = log_Z_list - log_Z > 1: X1 %d, C1 %d, X3 %d. Inequality (C1 - X1) <= (X3 - X1) + 3: (%d) <= (%d) + 3 -> %s.", length(ab), n1, nc, n3, nc - n1, n3 - n1, if (c4a) "holds" else "FAILS")
# all of a-c: flag rate; unchanged fits take the X1 value (ties)
allX1 <- unlist(lapply(c("a", "b", "c"), function(t) sapply(seq_len(nrow(cs[[t]])), function(i) { x <- ld(R1, cs[[t]]$setting[i], cs[[t]]$rep[i]); if (is.null(x)) NA else gap(x) > 1 })))
Fx1 <- sum(allX1, na.rm = TRUE); Fc1 <- Fx1 - sum(sapply(fits, function(f) if (is.null(f$x1)) 0 else gap(f$x1) > 1)) + sum(sapply(fits, function(f) if (is.null(f$c1)) 0 else gap(f$c1) > 1))
c4b <- (Fc1 - Fx1) / Nall * 100 <= 2
P("Over a-c (%d fits; unchanged fits carry the X1 value): raw-flag count X1 %d (%.2f%%), C1 %d (%.2f%%); change %+.2f points (threshold <= 2) -> %s.", Nall, Fx1, 100 * Fx1 / Nall, Fc1, 100 * Fc1 / Nall, (Fc1 - Fx1) / Nall * 100, if (c4b) "holds" else "FAILS")
cb <- function(set, tag) { s <- Filter(function(f) !is.null(f$x1) && !is.null(f$c1), set); lb <- sapply(s, function(f) max(f$c1$extra$log_Z_list, f$x1$extra$log_Z_list))
  g1 <- sapply(s, function(f) max(f$c1$extra$log_Z_list, f$x1$extra$log_Z_list) - f$x1$extra$log_Z); gc <- sapply(s, function(f) max(f$c1$extra$log_Z_list, f$x1$extra$log_Z_list) - f$c1$extra$log_Z)
  P("Descriptive, %s (%d fits), gap against the common bound max(log_Z_list_C1, log_Z_list_X1): X1 > 1 in %d, C1 > 1 in %d; median gap X1 %.3f, C1 %.3f.", tag, length(s), sum(g1 > 1), sum(gc > 1), median(g1), median(gc)) }
cb(fits[isab], "CS(a+b)"); cb(fits, "CS(a+b+c)")
P("\n**Criterion 4: %s**", if (c4a && c4b) "PASS" else "FAIL")
# ---- criterion 5
H("## Criterion 5: time (median wall = runtime_sec; S2 fits only, host family cascadelake `bc*` on both sides)")
fam <- function(h) ifelse(grepl("^bc", h), "cascadelake", ifelse(grepl("^bb", h), "sapphirerapids", "other"))
w <- function(set) { s <- Filter(function(f) !is.null(f$x1) && !is.null(f$c1) && grepl("^S2", f$s), set); s <- Filter(function(f) fam(f$x1$host) == "cascadelake" && fam(f$c1$host) == "cascadelake", s)
  c(n = length(s), x1 = median(sapply(s, function(f) f$x1$runtime_sec)), c1 = median(sapply(s, function(f) f$c1$runtime_sec)), sx1 = sum(sapply(s, function(f) f$x1$runtime_sec)), sc1 = sum(sapply(s, function(f) f$c1$runtime_sec))) }
P("| set | S2 fits (cascadelake both) | median X1 (s) | median C1 (s) | C1 / X1 | sum C1 / sum X1 |\n|---|---|---|---|---|---|")
for (nm in c("CS(a+b)", "CS(c)", "CS(a+b+c)")) { st <- switch(nm, "CS(a+b)" = fits[isab], "CS(c)" = fits[!isab], fits[TRUE]); v <- w(st); P("| %s | %d | %.1f | %.1f | %.4f | %.4f |", nm, v[["n"]], v[["x1"]], v[["c1"]], v[["c1"]] / v[["x1"]], v[["sc1"]] / v[["sx1"]]) }
v5 <- w(fits); c5s2 <- v5[["c1"]] / v5[["x1"]] <= 0.5
P("\nS2 criterion value (CS(a+b+c), S2, cascadelake both sides): C1/X1 = %.4f against 0.50 -> %s.", v5[["c1"]] / v5[["x1"]], if (c5s2) "holds" else "FAILS")
H("X4d (S1 p=5000; C1 on archived changed fits, campaign seed; baseline = the stored campaign record)")
x4d <- rbind(read.delim(file.path(ENG, "perf_engine/slurm/tasks_X4d_sr.tsv")), read.delim(file.path(ENG, "perf_engine/slurm/tasks_X4d_cl.tsv")))
rows <- lapply(seq_len(nrow(x4d)), function(i) { s <- x4d$setting_id[i]; r <- x4d$rep[i]; st <- fromJSON(file.path(CAMP, "smcbvs", s, sprintf("rep_%03d.json", r)), simplifyVector = FALSE); n <- ld(R4D, s, r)
  data.frame(setting = s, rep = r, stored_host = st$host, stored_fam = fam(st$host), stored_wall = st$runtime_sec, c1_host = if (is.null(n)) NA else n$host, c1_fam = if (is.null(n)) NA else fam(n$host), c1_wall = if (is.null(n)) NA else n$runtime_sec,
    c1_status = if (is.null(n)) "pending" else n$status, c1_escalated = if (is.null(n)) NA else isTRUE(n$extra$escalated), stored_exact = st$success, c1_exact = if (is.null(n)) NA else n$success, stringsAsFactors = FALSE) })
d <- do.call(rbind, rows); d$ratio <- d$c1_wall / d$stored_wall
P("| setting | rep | stored host (family) | stored wall (s) | C1 host (family) | C1 wall (s) | C1/stored | C1 status | C1 escalated | exact stored / C1 |\n|---|---|---|---|---|---|---|---|---|---|")
for (i in seq_len(nrow(d))) P("| %s | %d | %s (%s) | %.0f | %s (%s) | %s | %s | %s | %s | %s / %s |", d$setting[i], d$rep[i], d$stored_host[i], d$stored_fam[i], d$stored_wall[i], d$c1_host[i], d$c1_fam[i], ifelse(is.na(d$c1_wall[i]), "pending", sprintf("%.0f", d$c1_wall[i])), ifelse(is.na(d$ratio[i]), "pending", sprintf("%.3f", d$ratio[i])), d$c1_status[i], d$c1_escalated[i], d$stored_exact[i], d$c1_exact[i])
dd <- d[d$c1_status == "ok" & d$c1_fam == d$stored_fam, ]; x4d_pending <- any(d$c1_status == "pending")
P("\nPer CPU family (stored family = C1 family only):")
c5d <- TRUE
for (f in unique(dd$stored_fam)) { z <- dd[dd$stored_fam == f, ]; r <- median(z$c1_wall) / median(z$stored_wall); c5d <- c5d && r <= 0.5; P("* %s: %d fits, median stored %.0f s, median C1 %.0f s, ratio %.4f (threshold 0.50)", f, nrow(z), median(z$stored_wall), median(z$c1_wall), r) }
P("* all %d fits with matching family: median ratio of walls %.4f; sum C1 / sum stored = %.4f", nrow(dd), median(dd$c1_wall) / median(dd$stored_wall), sum(dd$c1_wall) / sum(dd$stored_wall))
if (x4d_pending) P("\n**X4d status: %d of %d fits still pending at generation time; criterion 5 for X4d not final.**", sum(d$c1_status == "pending"), nrow(d))
P("\n**Criterion 5: %s**", if (x4d_pending) "NOT FINAL (X4d pending)" else if (c5s2 && c5d) "PASS" else "FAIL")
# ---- criterion 6
H("## Criterion 6: low-signal guard, X4c on CS(d) (S2_006, S2_056; 40 fits, unchanged fits are ties)")
fd <- lapply(seq_len(nrow(chg("d"))), function(i) list(x1 = ld(R1, chg("d")$setting[i], chg("d")$rep[i]), c1 = ld(RD, chg("d")$setting[i], chg("d")$rep[i])))
nf_c <- sum(sapply(fd, function(f) is.null(f$c1) || !identical(f$c1$status, "ok"))); nf_x <- sum(sapply(fd, function(f) !identical(f$x1$status, "ok")))
P("CS(d) = %d fits. Failures: C1 %d, X1 %d.\n\n| rule | total FP X1 | total FP C1 | FP C1 - X1 (<= +2) | mean Hamming diff over 40 d fits (<= +0.05) | verdict |\n|---|---|---|---|---|---|", length(fd), nf_c, nf_x)
c6ok <- nf_c <= nf_x
for (rule in c("R0", "R1", "R2")) { fx <- sum(sapply(fd, function(f) met(f$x1, rule)[["fp"]])); fc <- sum(sapply(fd, function(f) met(f$c1, rule)[["fp"]])); hd <- sum(sapply(fd, function(f) met(f$c1, rule)[["ham"]] - met(f$x1, rule)[["ham"]])) / 40; ok <- (fc - fx <= 2) && hd <= 0.05; c6ok <- c6ok && ok
  P("| %s | %d | %d | %+d | %+.4f | %s |", rule, fx, fc, fc - fx, hd, if (ok) "pass" else "FAIL") }
P("\n**Criterion 6: %s**", if (c6ok) "PASS" else "FAIL")
# ---- X4b
H("## X4b identity"); xb <- readLines(file.path(ENG, "perf_engine/verify/x4b_identity.txt")); P("`perf_engine/verify/x4b_identity.txt` (x4_ident.R, every non-volatile rds and json field vs the X1 record, `extra$top_store` ignored as the r2 addition): %s", tail(xb, 1))
x4bok <- grepl("PASS", tail(xb, 1))
H("## Interim readout"); P("See `INTERIM_CSa.md` (2026-11-28T01:18:26Z): the interim stop did not fire.")
# ---- savings
H("## Measured saving (core-h = sum of baseline wall - sum of C1 wall on the same changed fits; 1 CPU per fit)")
P("| stratum | changed fits (both records) | X1 wall (core-h) | C1 wall (core-h) | saving (core-h) | saving share |\n|---|---|---|---|---|---|")
sv <- function(set, tag, root_c = RC) { s <- Filter(function(f) !is.null(f$x1) && !is.null(f$c1), set); x <- sum(sapply(s, function(f) f$x1$runtime_sec)) / 3600; c <- sum(sapply(s, function(f) f$c1$runtime_sec)) / 3600; P("| %s | %d | %.2f | %.2f | %.2f | %.3f |", tag, length(s), x, c, x - c, (x - c) / x); c(n = length(s), x = x, c = c) }
pa <- sv(fits[seq_len(nrow(chg("a")))], "a (S2 + 1 S1)"); pb <- sv(fits[nrow(chg("a")) + seq_len(nrow(chg("b")))], "b (S2)"); pc <- sv(fits[!isab], "c (S2)")
dsets <- lapply(fd, function(f) f); xs <- sum(sapply(dsets, function(f) f$x1$runtime_sec)) / 3600; cs_ <- sum(sapply(dsets, function(f) f$c1$runtime_sec)) / 3600; P("| d (S2_006, S2_056; X4c) | %d | %.2f | %.2f | %.2f | %.3f |", length(dsets), xs, cs_, xs - cs_, (xs - cs_) / xs)
if (nrow(dd)) P("| X4d (S1 p=5000, stored baseline, matching family) | %d | %.2f | %.2f | %.2f | %.3f |", nrow(dd), sum(dd$stored_wall) / 3600, sum(dd$c1_wall) / 3600, (sum(dd$stored_wall) - sum(dd$c1_wall)) / 3600, 1 - sum(dd$c1_wall) / sum(dd$stored_wall))
mf <- read.delim(file.path(ENG, "reports/S1S2/perf/experiments/X4_prep/x4a_manifest.tsv"), stringsAsFactors = FALSE)
proj <- function(t, sav) { m <- mf[mf$tranche == t, ]; (sum(m$camp_changed) / 100) * (sav["x"] - sav["c"]) / sav["n"] * 100 }
P("\n**PROJECTION (not measured)**: the 30 X1 settings x 100 archived reps contain %d changed fits (manifest `x4a_manifest.tsv`, tranches a-d). Multiplying each tranche's changed-fit count by its measured mean saving per changed fit gives about %.0f core-h over those 3,000 fits (a %.0f, b %.0f, c %.0f, d %.0f). The S1 p=5,000 and the other campaign settings are not projected here.", sum(mf$camp_changed), sum(c(proj("a", pa), proj("b", pb), proj("c", pc), sum(mf$camp_changed[mf$tranche == "d"]) / 100 * (xs - cs_) / length(dsets) * 100)), proj("a", pa), proj("b", pb), proj("c", pc), sum(mf$camp_changed[mf$tranche == "d"]) / 100 * (xs - cs_) / length(dsets) * 100)
# ---- billing
H("## Billing (sacct CPUTimeRAW, final, CPU-h = billed)")
bill <- function(rx) sum(sacct$cpu[grepl(rx, sacct$job)]) / 3600
arms <- list(list("X4a (a+b+c)", "^x4a", 110, 138), list("X3", "^x4x3", 36, 45), list("X4b", "^x4b_", 3, 4), list("X4c", "^x4c_", 8, 10), list("X4d", "^x4zd", 40, 50))
P("| arm | billed | upper estimate | stop line |\n|---|---|---|---|"); tot <- 0
for (a in arms) { b <- bill(a[[2]]); tot <- tot + b; P("| %s | %.1f | %g | %g |", a[[1]], b, a[[3]], a[[4]]) }
P("| (X3chk identity check) | %.1f | - | - |", bill("^x4chk")); tot <- tot + bill("^x4chk")
P("\nX4 arms total %.1f billed. Other SMC-PERF arms: X1 a %.1f, X1 b %.1f, X1 c %.1f, X1 d %.1f, S1 slice %.1f, ASI_fresh %.1f. **Cumulative SMC-PERF billed (all arms above): %.1f CPU-h.**", tot, bill("^x1a_"), bill("^x1b_"), bill("^x1c_"), bill("^x1d_"), bill("^x1s_"), bill("^asifresh"), tot + bill("^x1[abcds]_") + bill("^asifresh"))
pt <- readLines(file.path(dirname(args[1]), "sacct.pulltime"))[1]; sacct$id <- sub("_.*", "", sacct$jobid)
arr <- aggregate(cpu ~ id + job + state, data = sacct, FUN = length); arr <- aggregate(cbind(tasks = 1, cpu) ~ id + job, data = transform(sacct, cpu = cpu), FUN = sum)
P("\nsacct pulled %s (`-X -n -P -j <ids> --format=JobID,JobName,State,CPUTimeRAW`; CPUTimeRAW summed over ALL tasks of each job id, not a -S window). Per array (job id, name, tasks, billed CPU-h, states):", pt)
for (i in seq_len(nrow(arr))) { z <- sacct[sacct$id == arr$id[i], ]; P("* %s %s: %d tasks, %.1f CPU-h, %s", arr$id[i], arr$job[i], nrow(z), sum(z$cpu) / 3600, paste(names(table(z$state)), table(z$state), sep = "=", collapse = " ")) }
P("\nNote: a first pull (02:23Z) used `sacct -u -S 2026-11-27`; that window omits 32 tasks of job 2961758 and 2 of job 2961759 that completed before the 2026-11-27 board stop, which gave X1 c 82.1 and X1 d 7.8 (cumulative 460.1). The by-job-id figures above are complete (c 240/240 tasks, d 40/40).")
# ---- decision
H("## DECISION (by the spec: recommend C1 if criteria 1-6 and X4b hold, otherwise keep the v3.1.1 calibration)")
res <- c(c1 = crit1, c2 = !c2fail, c3 = c3ok, c4 = c4a && c4b, c5 = if (x4d_pending) NA else (c5s2 && c5d), c6 = c6ok, x4b = x4bok)
P("| criterion | result |\n|---|---|"); for (n in names(res)) P("| %s | %s |", n, if (is.na(res[[n]])) "pending" else if (res[[n]]) "PASS" else "FAIL")
dec <- if (anyNA(res)) "NOT FINAL (X4d pending)" else if (all(res)) "Recommend C1" else "Keep the v3.1.1 calibration"
P("\n**DECISION: %s**", dec)
out[1] <- if (anyNA(res)) "**NOT FINAL (pending: X4d)**" else if (!x4d_pending) "**FINAL**" else "**NOT FINAL (pending: X4d)**"
writeLines(out, file.path(XD, "FINAL_X4.md")); cat(paste(out, collapse = "\n"), "\n"); cat("DECISION:", dec, "\n")
