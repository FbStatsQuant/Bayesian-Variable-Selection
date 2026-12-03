# run_handcrafted.R -- boundary scenarios, each with an a-priori expectation (written before running) plus oracle agreement.
source("/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X2/verify26/lib26.R")
SCR <- "/tmp/claude-71711/-home-fb31-BVS-wt-P1M/65caa9a5-33f0-4d25-83ed-3f7f465de32e/scratchpad/fx"; dir.create(SCR, FALSE, TRUE)
OUT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X2/verify26/out"; dir.create(OUT, FALSE, TRUE)
res <- list()
add <- function(tag, f, expect = NULL, note = "", gate = NULL) { r <- compare(f, tag, OUT, SCR); r$expect <- expect; r$note <- note; r$expect_ok <- is.null(expect) || identical(r$script, expect)
  if (!is.null(gate)) { gv <- r$p[[paste0("R", gate$k)]][[gate$g]]; r$expect_ok <- r$expect_ok && identical(unname(gv), gate$v); expect <- paste0(expect, " & R", gate$k, ":", gate$g, "=", gate$v) }; res[[tag]] <<- r
  cat(sprintf("%-34s script=%-10s oracle=%-10s agree=%s expect=%s %s\n", tag, r$script, r$oracle, r$ok, if (is.null(expect)) "-" else expect, if (r$expect_ok) "" else "<<< EXPECT MISMATCH")) }
# A "good" S2/S1 background for rule k: a fixed set of wins in nu6 so that P1,P2 pass, nothing else harmful.
win <- function(f, k, W = 12, L = 0, s = "nu6") { # W fits where R_k exact and R0 wrong (R0 = WA), L fits where R0 exact and R_k wrong
  if (W > 0) f <- setm(f, s, 1:W, R0 = WA, R1 = if (k == 1) E else NULL, R2 = if (k == 2) E else NULL)
  if (L > 0) f <- setm(f, s, (W + 1):(W + L), R0 = E, R1 = if (k == 1) WA else NULL, R2 = if (k == 2) WA else NULL); f }
# background where R1 and R2 are both fully passing: W=12 L=0 at nu6 for both
good <- function(Wn = 12) { f <- base_fits(); f <- setm(f, "nu6", 1:Wn, R0 = WA); f }   # R0 wrong, R1=R2 exact on those -> W=Wn,L=0 both
f0 <- base_fits()
add("T01_all_identical_W+L=0", f0, "keep", "W+L=0 -> p=1; Gain 0; nobody passes")
# Holm
f <- base_fits(); f <- setm(f, "nu6", 1:5, R0 = WA); add("T02_holm_W5L0_both", f, "keep", "p=1/32 both; Holm adj=0.0625>0.05 both fail P1")
f <- base_fits(); f <- setm(f, "nu6", 1:5, R0 = WA, R2 = WA); f <- setm(f, "nu6", 6:12, R0 = WA, R1 = WA); add("T03_holm_R1W5_R2W7", f, NULL, "R1 raw p=1/32 adj 1/32; R2 raw 2^-7 adj..: check")
add("T04_holm_W6L0_both", good(6), NULL, "p=1/64 each; adj 1/32<=.05 -> pass; P2: 6/240=.025 pass")
# P2 boundary: W-L=5 vs 4 with large W+L (P1 passes anyway needs W>>L): W=40,L=35 fails P1; use W-L=5 via W=5..: p too big. test P2 via oracle on W=14,L=9 (diff 5), W=13,L=9 (4)
f <- base_fits(); f <- setm(f, "nu6", 1:40, R0 = WA); f <- setm(f, "nu6", 41:76, R0 = E, R1 = WA, R2 = WA); add("T05_P2_diff4_W40L36", f, "keep", "W-L=4 -> gain .01667<.02 (also P1 p large)")
# NA vs empty mpm_list, one fit each
f <- base_fits(); f <- setm(f, "nu6", 1, R0 = E, R2 = integer(0)); r <- add("T06_empty_mpm_is_loss", f, NULL, "R2 empty on a fit where R0 exact -> L=1 for R2, dHam +3")
f <- base_fits(); f <- setm(f, "nu6", 1, R0 = E, R2 = NA_integer_, na = TRUE); add("T07_NA_mpm_tie", f, NULL, "NA -> R2 = R0 -> tie; na count 1")
f <- base_fits(); f <- setm(f, "nu6", 1, R0 = WA, R1 = E, R2 = E, na = TRUE); add("T08_NA_mpm_R0wrong_no_win", f, NULL, "NA with R0 wrong: R2 = R0 wrong -> no win; R1 win")
# dHam exactly +0.05: n=240 -> sum 12 ; use fits where all three inexact
dh <- function(s, sum_dh, k = 2) { f <- base_fits(); idx <- seq_len(sum_dh); f <- setm(f, s, idx, R0 = WA, R1 = if (k == 1) WB else WA, R2 = if (k == 2) WB else WA); f }
# put the harm in R2 only; whole-board win for gates: nu6 needs a win. Use nu6 wins W=12 for both, and harm via different stratum
dhfull <- function(s, sum_dh, k = 2, off = 100) { f <- good(12); idx <- off + seq_len(sum_dh); f <- setm(f, s, idx, R0 = WA, R1 = if (k == 1) WB else WA, R2 = if (k == 2) WB else WA); f }
GN <- c(nu6 = "G2a", nu352 = "G2c", s1s = "G2b")
for (s in names(GN)) for (m in c(12, 13)) add(sprintf("T09_dHam_%s_sum%d_R2", s, m), dhfull(s, m + if (s == "nu6") 12 else 0, 2), "R1", "dHam=+.05 exactly -> gate passes; +13/240 fails (nu6: 12 extra harm fits offset the 12 wins)", gate = list(k = 2, g = GN[[s]], v = (m == 12)))
for (m in c(4, 5)) add(sprintf("T10_dHam_s1w_sum%d_R2", m), dhfull("s1w", m, 2, off = 0), "R1", "weak S1 n=80: 4/80=.05 exactly passes; 5/80 fails", gate = list(k = 2, g = "G2d", v = (m == 4)))
# NI: L=0,1,2 with W=L (G1 ok)
ni <- function(L, W = L) { f <- good(12); if (W > 0) f <- setm(f, "s1s", 1:W, R0 = WA, R1 = E, R2 = E); if (L > 0) f <- setm(f, "s1s", 101:(100 + L), R0 = E, R1 = WA, R2 = WA); f }
for (L in 0:2) add(sprintf("T11_NI_L%d_W%d", L, L), ni(L), if (L <= 1) "R1" else "keep", "R1=R2 identical: L<=1 passes NI (tie-break -> R1); L=2 fails NI", gate = list(k = 1, g = "NI", v = (L <= 1)))
add("T12_G1_L1_W0", ni(1, 0), "keep", "NI passes (L=1) but G1 W<L fails", gate = list(k = 1, g = "G1", v = FALSE))
add("T13_G1_L0_W3_ok", ni(0, 3), "R1", "")
# L = n at strong S1: all 240 losses
f <- good(12); f <- setm(f, "s1s", 1:240, R0 = E, R1 = integer(0), R2 = integer(0)); add("T14_NI_L_eq_n", f, "keep", "L=n=240 -> ub=1")
# terminal failure: counts as empty selection; ties
f <- good(12); f <- setm(f, "nu6", 200, status = "failed", R1 = E); add("T15_failure_nu6_exact_R0_ignored", f, NULL, "failure counts empty for all three: tie")
f <- good(12); f <- setm(f, "s1s", 7, status = "failed"); add("T16_failure_s1s", f, NULL, "")
# missing record / missing stratum
f <- good(12); f$present[rows(f, "s1w")[5]] <- FALSE; add("T17_missing_one_record_s1w", f, "incomplete", "")
f <- good(12); f$present[rows(f, "nu352")] <- FALSE; add("T18_missing_stratum_nu352", f, "incomplete", "")
f <- good(12); f$present[rows(f, "s1s")[161:240]] <- FALSE; add("T19_missing_s1_slice", f, "incomplete", "S1 slice absent (reps 181-200)")
f <- good(12); f$present[rows(f, "nu6")[1]] <- FALSE; add("T20_missing_one_nu6", f, "incomplete", "")
# tie-break edges: all inexact fits so W/L unaffected. R0 ham 8 (BIG), R1 ham 2 (WB), R2 ham 1 (WA): R2-R1 = -1 per fit
tb <- function(s, n, r0 = BIG, r1 = WB, r2 = WA, off = 100) { f <- good(12); f <- setm(f, s, off + seq_len(n), R0 = r0, R1 = r1, R2 = r2); f }
# D_S2 over 480 fits: -24/480 = -0.05 exactly -> not < -0.05 -> R1; -25 -> R2
add("T21_tb_DS2_-24", tb("nu352", 24), "R1", "D_S2=-0.05 exactly, D_S1=0 -> R1")
add("T22_tb_DS2_-25", tb("nu352", 25), "R2", "D_S2<-0.05, D_S1=0 -> R2")
add("T23_tb_DS1_-16_s1w", tb("s1w", 16, off = 0), "R1", "D_S1 = -16/320 = -0.05 exactly -> R1")
add("T24_tb_DS1_-17_s1w", tb("s1w", 17, off = 0), "R2", "")
# other-suite tolerance: D_S2 = -30/480 (R2 better), D_S1 = +16/320 (R2 worse by exactly .05) -> R2 ; +17 -> R1
mix <- function(nS1worse) { f <- tb("nu352", 30); f <- setm(f, "s1w", 1:nS1worse, R0 = BIG, R1 = WA, R2 = WB); f }
add("T25_tb_S2better_S1worse_+16", mix(16), "R2", "D_S1=+0.05 exactly is allowed")
add("T26_tb_S2better_S1worse_+17", mix(17), "R1", "D_S1=+17/320>0.05 -> R1")
# symmetric: S1 better by >0.05, S2 worse exactly +.05 / more
mix2 <- function(nS2worse) { f <- tb("s1w", 20, off = 0); f <- setm(f, "nu352", 1:nS2worse, R0 = BIG, R1 = WA, R2 = WB); f }
add("T27_tb_S1better_S2worse_+24", mix2(24), "R2", "D_S2=+24/480=.05 exactly allowed")
add("T28_tb_S1better_S2worse_+25", mix2(25), "R1", "")
add("T29_tb_neither", good(12), "R1", "no difference -> R1 default")
# only one rule passes
f <- good(12); f <- setm(f, "nu352", 1:5, R0 = WA, R1 = BIG, R2 = WA); add("T30_only_R2_passes_R1_harm_nu352", f, "R2", "R1 dHam +.125 at nu352 fails G2c")
f <- good(12); f <- setm(f, "nu6", 1:12, R0 = WA, R1 = E, R2 = WA); add("T31_only_R1_passes", f, "R1", "R2 has no wins at nu6")
f <- good(12); f <- setm(f, "nu352", 1:5, R0 = WA, R1 = BIG, R2 = BIG); add("T32_both_fail_G2c", f, "keep", "")
# tranche d + out-of-design junk must not matter: write extra dirs after fixture creation
saveRDS(res, file.path(OUT, "handcrafted_results.rds"))
cat(sprintf("\n%d scenarios; oracle disagreement: %d; expectation mismatch: %d\n", length(res), sum(!sapply(res, `[[`, "ok")), sum(!sapply(res, `[[`, "expect_ok"))))
