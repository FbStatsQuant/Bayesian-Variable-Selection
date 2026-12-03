# 18_evidence_cause.R -- stored records only, all 13,600 SMC-BVS fits (+ the 30 export-harness verification fits).
# Cause of the fits with log Zhat below the list sum (gap = log_Z_list - log_Z > 1 nat). Three candidate classes:
#  (a) mass the stored list holds but the final particles never weighted; (b) finite-N underestimate with the particles on
#  the same mass; (c) artifact of the bound. Checks:
#  1. list mass the particles do not weight. The record has no particles, so a bound from the reported (pooled) PIPs:
#     any model S has particle mass <= ub(S) = min( min_{j in S} pip_j , 1 - max_{j not in S} pip_j ). With w_k the list
#     weight of stored model k (top 50), D = sum_k max(0, w_k - ub_k) is a LOWER bound on the list mass that the
#     particle estimate does not hold. Validated against the true final particles on the 30 export fits.
#     Second bound: tv_lb = max_j |pip_j - pip_list_j| is a lower bound on the total-variation distance between the
#     particle estimate and the list distribution (the event {j in S}).
#  2. gap against tier, N, min ESS/N, calibration triggers, log Zhat - log m(empty).
#  3. C1: tier-0 diagnostic estimate against the tier-1 final estimate (does the escalation close the gap?), split by
#     "C1-changed" (escalated, tier-0 grid unconverged, no tier-0 E2; E1/E3 at tier 0 are not stored, so an upper bound).
# Usage: Rscript 18_evidence_cause.R <designer_A dir> <cores>
suppressMessages(library(parallel)); options(width = 220)
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; a <- commandArgs(TRUE); D <- a[1]; nc <- as.integer(a[2])
`%||%` <- function(a, b) if (is.null(a) || length(a) == 0) b else a
lme <- function(x) max(x) + log(mean(exp(x - max(x))))
files <- sort(Sys.glob(file.path(E, "runs/S1S2/smcbvs/S*/rep_*.rds")))
ub_models <- function(pip, models) vapply(models, function(S) { if (!length(S)) return(1 - max(pip)); min(min(pip[S]), if (length(S) < length(pip)) 1 - max(pip[-S]) else 1) }, 0)
one <- function(f) { r <- readRDS(f); e <- r$extra; tm <- e$top_models; st <- e$stage_table; pip <- as.numeric(r$pip); fl <- e$flags
  mods <- lapply(strsplit(tm$model, ","), as.integer); ub <- ub_models(pip, mods); w <- tm$weight_list
  last <- st[st$phi == 1, , drop = FALSE]
  dg <- function(tier) { v <- last[last$phase == "diag" & last$tier == tier, , drop = FALSE]; if (!nrow(v)) return(c(NA, NA, 0))
    y <- v$cum_log_Z[v$iter == max(v$iter)]; c(lme(y), sd(y), length(unique(st$iter[st$phase == "diag" & st$tier == tier]))) }
  d0 <- dg(0); d1 <- dg(1); fb <- st[st$phase == "final_bridge", , drop = FALSE]; pl <- e$pip_list
  data.frame(setting_id = basename(dirname(f)), rep = r$rep, n = r$n, tier = e$tier, N = e$N_particles[1], ell = e$budgets$ell,
    log_Z = e$log_Z, log_Z_list = e$log_Z_list %||% NA, rel_m0 = e$log_Z_rel_m0 %||% NA, hpm_size = length(e$hpm),
    hpm_is_S0 = setequal(as.integer(e$hpm), as.integer(r$support)), mpm_exact = isTRUE(r$success),
    w_hpm = w[1], ub_hpm = ub[1], D50 = sum(pmax(0, w - ub)), cov50 = sum(w),
    pip_l1 = if (length(pl) == length(pip)) sum(abs(pip - as.numeric(pl))) else NA, tv_lb = if (length(pl) == length(pip)) max(abs(pip - as.numeric(pl))) else NA,
    hpm_pip_min = if (length(e$hpm)) min(pip[as.integer(e$hpm)]) else NA, n_mpm_diff = if (length(pl) == length(pip)) sum((pip > .5) != (as.numeric(pl) > .5)) else NA, sum_pip = sum(pip), sum_pip_list = sum(as.numeric(pl)),
    lz_d0 = d0[1], sd_d0 = d0[2], it0 = d0[3], lz_d1 = d1[1], sd_d1 = d1[2], it1 = d1[3],
    min_ess_fb = if (nrow(fb)) min(fb$ess_over_N, na.rm = TRUE) else NA, n_stage_fb = if (nrow(fb)) max(fb$stage) else NA,
    trig = paste(fl$calibration_triggers %||% "", collapse = "+"), E1 = isTRUE(fl$E1), E2 = isTRUE(fl$E2), E3 = isTRUE(fl$E3), low_ess = isTRUE(fl$low_empirical_ESS)) }
R <- do.call(rbind, mclapply(files, function(f) tryCatch(one(f), error = function(err) NULL), mc.cores = nc))
R$gap <- R$log_Z_list - R$log_Z; R$flag <- R$gap > 1; R$gap0 <- R$log_Z_list - R$lz_d0; R$gap1 <- R$log_Z_list - R$lz_d1
R$unconv0 <- R$tier == 1 & R$it0 >= R$ell; R$E2_0 <- R$tier == 1 & (R$sd_d0 > 1) %in% TRUE; R$changed <- R$unconv0 & !R$E2_0
id <- as.integer(sub("S[12]_", "", R$setting_id)); s1 <- substr(R$setting_id, 1, 2) == "S1"; nu <- ifelse(s1, NA, ((id - 1) %% 10) + 1)
R$str <- ifelse(s1, ifelse(((id - 1) %% 4) >= 2, "S1 SNR 2-3", "S1 SNR <=1"), paste0("S2 n", R$n, ifelse(nu == 10, " nu 6", ifelse(nu == 9, " nu 3.52", " nu <=2.07"))))
R$feas <- R$str %in% c("S1 SNR 2-3", "S2 n50 nu 6", "S2 n100 nu 6", "S2 n50 nu 3.52", "S2 n100 nu 3.52")
write.table(R, file.path(D, "out/18_evidence_cause_per_fit.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
G <- R[which(R$flag), ]; q <- function(x, p = c(0, .1, .25, .5, .75, .9, 1)) round(quantile(x, p, na.rm = TRUE), 3)
sink(file.path(D, "out/18_evidence_cause.txt"), split = TRUE)
cat("fits:", nrow(R), " flagged (gap > 1 nat):", nrow(G), "\n")
cat("\n== (0) direct check on the export-harness verification fits (true final particles) ==\n")
vf <- Sys.glob(file.path(E, "perf_engine/verify/fits/patched/*.rds")); key <- function(S) if (length(S)) paste(sort(as.integer(S)), collapse = ",") else "empty"
V <- do.call(rbind, lapply(vf, function(f) { x <- tryCatch(readRDS(f), error = function(err) NULL); ft <- x$fit %||% x; if (is.null(ft$top_store) || is.null(ft$final_models)) return(NULL)
  keys <- vapply(ft$top_store$models, key, ""); wt <- exp(ft$top_store$value - ft$log_Z_list)
  kk <- unlist(lapply(ft$final_models, function(isl) vapply(isl$models, key, ""))); cc <- unlist(lapply(ft$final_models, function(isl) as.numeric(isl$counts)))
  pm <- tapply(cc, kk, sum) / sum(cc); pm <- setNames(as.numeric(pm), names(pm)); inl <- names(pm) %in% keys; pip <- as.numeric(ft$pip_primary); o <- order(wt, decreasing = TRUE)[seq_len(min(50, length(wt)))]
  orig <- as.integer(names(ft$pip_primary)); ubk <- vapply(ft$top_store$models[o], function(S) { ix <- match(as.integer(S), orig); if (!length(ix)) 1 - max(pip) else min(min(pip[ix]), 1 - max(pip[-ix])) }, 0)
  pk <- unname(pm[keys[o]]); pk[is.na(pk)] <- 0
  data.frame(fit = sub(".rds", "", basename(f)), gap = ft$log_Z_list - ft$log_Z, list_mass_absent = sum(wt[!keys %in% names(pm)]), list_mass_underweighted = sum(pmax(0, wt[o] - pk)),
             D50_bound = sum(pmax(0, wt[o] - ubk)), tv_true = 0.5 * (sum(abs(wt[match(names(pm), keys, nomatch = 0)] - pm[names(pm) %in% keys])) + sum(pm[!names(pm) %in% keys]) + sum(wt[!keys %in% names(pm)])), particle_mass_outside_list = sum(pm[!inl]), w_hpm = max(wt), particles_at_hpm = pk[1]) }))
if (!is.null(V)) { V[, -1] <- round(V[, -1], 4); print(V[order(-V$gap), ], row.names = FALSE)
  cat("bound valid (D50_bound <= true under-weighted list mass + 0.02) in", sum(V$D50_bound <= V$list_mass_underweighted + 0.02), "of", nrow(V), "fits; flagged among them:", sum(V$gap > 1), "\n") } else cat("no export fits readable\n")
cat("\n== (1) list mass that the particle estimate does not hold (lower bound D50; 0 = none detectable, 1 = all) ==\n")
cat("flagged fits, D50 quantiles:\n"); print(q(G$D50)); cat("flagged fits by D50 class:\n"); print(table(cut(G$D50, c(-Inf, .05, .25, .5, .9, Inf))))
cat("unflagged fits of the same four S2 strata, D50 quantiles:\n"); print(q(R$D50[!R$flag & R$feas & !s1]))
cat("share with D50 > 0.5 by gap class (all S2 nu >= 3.52 fits):\n"); x <- R[R$feas & !s1, ]; x$gc <- cut(x$gap, c(-Inf, -1, -.1, .1, 1, 2, 4, 8, Inf))
print(do.call(rbind, lapply(split(x, x$gc), function(z) c(n = nrow(z), D50_gt_0.5 = sum(z$D50 > .5), share = round(mean(z$D50 > .5), 3), median_D50 = round(median(z$D50), 3), HPM_S0 = round(mean(z$hpm_is_S0), 2), MPM_S0 = round(mean(z$mpm_exact), 2)))))
cat("Spearman(gap, D50) among flagged:", round(cor(G$gap, G$D50, method = "spearman"), 3), "\n")
G$cls <- ifelse(G$D50 > .5, "A: list mass not held (D50 > 0.5)", ifelse(G$D50 > .05, "B: partly held (0.05-0.5)", "C: held (D50 <= 0.05)"))
cat("\nflagged fits by class:\n"); print(do.call(rbind, lapply(split(G, G$cls), function(z) c(n = nrow(z), gap_med = round(median(z$gap), 2), gap_max = round(max(z$gap), 2), tier1 = sum(z$tier == 1), HPM_S0 = sum(z$hpm_is_S0), MPM_S0 = sum(z$mpm_exact),
  w_hpm = round(median(z$w_hpm), 2), ub_hpm = round(median(z$ub_hpm), 3), min_ess = round(median(z$min_ess_fb), 2), E1 = sum(z$E1), E2 = sum(z$E2), low_ess = sum(z$low_ess), pip_l1 = round(median(z$pip_l1), 2)))))
cat("class by stratum:\n"); print(table(G$str, substr(G$cls, 1, 1)))
cat("\nflagged, class A: particle size (sum of PIPs) against list size and the HPM size (medians):", round(median(G$sum_pip[G$D50 > .5]), 2), round(median(G$sum_pip_list[G$D50 > .5]), 2), median(G$hpm_size[G$D50 > .5]), "\n")
cat("flagged, class A: log Zhat - log m(empty) quantiles (0 = the particles weigh about the null model's mass):\n"); print(q(G$rel_m0[G$D50 > .5]))
cat("\n== (1b) second bound: tv_lb = max_j |pip_j - pip_list_j| (lower bound on TV(particles, list)) ==\n")
tvc <- function(v) cut(v, c(-Inf, .1, .5, Inf), labels = c("agree (< 0.1)", "partly (0.1-0.5)", "differ (>= 0.5)"))
cat("flagged:\n"); print(q(G$tv_lb)); print(table(tvc(G$tv_lb)))
cat("unflagged, S2 nu >= 3.52:\n"); u <- R[!R$flag & R$feas & !s1, ]; print(q(u$tv_lb)); print(table(tvc(u$tv_lb)))
cat("unflagged, S1 SNR 2-3:\n"); u1 <- R[!R$flag & R$str == "S1 SNR 2-3", ]; print(table(tvc(u1$tv_lb)))
G$tvc <- tvc(G$tv_lb)
print(do.call(rbind, lapply(split(G, G$tvc), function(z) c(n = nrow(z), gap_med = round(median(z$gap), 2), gap_max = round(max(z$gap), 2), tier1 = sum(z$tier == 1), HPM_S0 = sum(z$hpm_is_S0), MPM_S0 = sum(z$mpm_exact), hpm_pip_min = round(median(z$hpm_pip_min, na.rm = TRUE), 3),
  min_ess = round(median(z$min_ess_fb), 2), E1 = sum(z$E1), E2 = sum(z$E2), low_ess = sum(z$low_ess), no_E_flag = sum(!(z$E1 | z$E2 | z$E3 | z$low_ess)), mpm_ne_listmpm = sum(z$n_mpm_diff > 0)))))
cat("flagged, tv class by stratum:\n"); print(table(G$str, G$tvc))
cat("share of fits with tv_lb >= 0.5 by gap class (S2 nu >= 3.52):\n"); x$tvh <- x$tv_lb >= .5
print(do.call(rbind, lapply(split(x, x$gc), function(z) c(n = nrow(z), tv_ge_0.5 = sum(z$tvh), share = round(mean(z$tvh), 3), tv_med = round(median(z$tv_lb), 3), mpm_ne_listmpm = sum(z$n_mpm_diff > 0)))))
cat("all fits with tv_lb >= 0.5, flagged or not, by stratum:\n"); print(table(R$str, tv_ge_0.5 = R$tv_lb >= .5, flag = R$flag)[, 2, ])
cat("Spearman(gap, tv_lb) among flagged:", round(cor(G$gap, G$tv_lb, method = "spearman"), 3), "\n")
cat("\n== (2) gap against tier, N, ESS, calibration triggers ==\n")
print(do.call(rbind, lapply(split(R[!s1, ], list(tier = R$tier[!s1], flag = R$flag[!s1])), function(z) c(n = nrow(z), gap_med = round(median(z$gap), 3), min_ess_med = round(median(z$min_ess_fb, na.rm = TRUE), 3), stages = median(z$n_stage_fb, na.rm = TRUE), D50_gt_.5 = sum(z$D50 > .5)))))
cat("flagged, min ESS/N of the final bridge >= 0.9 (no ESS warning possible):", sum(G$min_ess_fb >= .9), "; no E flag at all:", sum(!(G$E1 | G$E2 | G$E3 | G$low_ess)), "\n")
cat("last-tier calibration triggers, flagged:\n"); print(sort(table(G$trig), decreasing = TRUE)); cat("escalated fits in S2 nu >= 3.52, unflagged:\n"); print(sort(table(R$trig[R$feas & !s1 & !R$flag & R$tier == 1]), decreasing = TRUE))
cat("\nall fits with D50 > 0.5 (particles and list disagree), flagged or not, by stratum:\n"); print(table(R$str, D50_gt_0.5 = R$D50 > .5, flag = R$flag)[, 2, ])
cat("\n== (3) C1 against the evidence (escalated fits only; gap0 = final list sum - tier-0 diagnostic estimate) ==\n")
T1 <- R[R$tier == 1, ]; cat("escalated fits:", nrow(T1), " flagged:", sum(T1$flag), " | tier-0 fits:", sum(R$tier == 0), " flagged:", sum(R$flag & R$tier == 0), "\n")
cat("escalated, C1-changed (unconverged tier-0 grid, no tier-0 E2):", sum(T1$changed), " flagged among them:", sum(T1$flag & T1$changed), " | other escalated:", sum(!T1$changed), " flagged:", sum(T1$flag & !T1$changed), "\n")
for (nm in c("all escalated", "C1-changed", "C1-changed, feasible cells", "other escalated")) { z <- switch(nm, "all escalated" = T1, "C1-changed" = T1[T1$changed, ], "C1-changed, feasible cells" = T1[T1$changed & T1$feas, ], T1[!T1$changed, ])
  cat(sprintf("%-28s n %4d | tier-0 gap0 > 1: %3d | final gap > 1: %3d | both: %3d | closed by escalation: %3d | opened: %3d | median (log Zhat final - tier-0) %.3f; among gap0 > 1: %.3f\n", nm, nrow(z), sum(z$gap0 > 1, na.rm = TRUE), sum(z$flag),
    sum(z$gap0 > 1 & z$flag, na.rm = TRUE), sum(z$gap0 > 1 & !z$flag, na.rm = TRUE), sum(!(z$gap0 > 1) & z$flag, na.rm = TRUE), median(z$log_Z - z$lz_d0, na.rm = TRUE), median((z$log_Z - z$lz_d0)[which(z$gap0 > 1)]))) }
cat("C1-changed by stratum (n, tier-0 gap0 > 1, final gap > 1):\n"); z <- T1[T1$changed, ]; print(do.call(rbind, lapply(split(z, z$str), function(v) c(n = nrow(v), gap0_gt1 = sum(v$gap0 > 1, na.rm = TRUE), final_gt1 = sum(v$flag), mean_gap0 = round(mean(v$gap0, na.rm = TRUE), 3), mean_gap = round(mean(v$gap), 3)))))
cat("flagged fits by route: tier 0", sum(G$tier == 0), "; escalated C1-changed", sum(G$tier == 1 & G$changed), "; escalated with tier-0 E2", sum(G$tier == 1 & G$E2_0), "; escalated, converged tier-0 grid and no E2 (E1/E3/local limit)", sum(G$tier == 1 & !G$unconv0 & !G$E2_0), "\n")
sink()
# ---- (4) appended: the tv classes against islands, the reported-model rules [15] and fit time ----
R17 <- read.delim(file.path(D, "out/17_evidence_gap_per_fit.tsv"))[, c("setting_id", "rep", "isl_low1", "lz_min", "lz_max")]
R15 <- read.delim(file.path(D, "out/15_rules_per_fit.tsv")); FT <- read.delim(file.path(D, "out/calibration_per_fit.tsv"))[, c("setting_id", "rep", "total")]
M <- merge(merge(merge(R, R17), R15), FT); M$tvc <- tvc(M$tv_lb); M$ex0 <- M$tp0 == M$s0 & M$fp0 == 0; M$ex1 <- M$tp1 == M$s0 & M$fp1 == 0; M$ex2 <- M$tp2 == M$s0 & M$fp2 == 0
sink(file.path(D, "out/18_evidence_cause.txt"), append = TRUE, split = TRUE)
cat("\n== (4) tv classes of the flagged fits: islands, rules R0/R1/R2 (exact recoveries), fit time ==\n")
g <- M[M$flag, ]; print(do.call(rbind, lapply(split(g, g$tvc), function(z) c(n = nrow(z), all4_islands_low = sum(z$isl_low1 == 4), island_range_med = round(median(z$lz_max - z$lz_min), 2), exact_R0 = sum(z$ex0), exact_R1 = sum(z$ex1), exact_R2 = sum(z$ex2),
  core_h = round(sum(z$total) / 3600, 1), tier0 = sum(z$tier == 0), changed_C1 = sum(z$changed)))))
cat("\nwhere do the rule gains come from? S2 nu >= 3.52, wins and losses against R0 by (flag, tv class):\n"); x <- M[M$feas & substr(M$setting_id, 1, 2) == "S2", ]; x$grp <- paste(ifelse(x$flag, "gap > 1", "gap <= 1"), x$tvc)
print(do.call(rbind, lapply(split(x, x$grp), function(z) c(n = nrow(z), R1_win = sum(z$ex1 & !z$ex0), R1_loss = sum(!z$ex1 & z$ex0), R2_win = sum(z$ex2 & !z$ex0), R2_loss = sum(!z$ex2 & z$ex0)))))
cat("\nall S2 nu >= 3.52 fits with gap > 0.1 or tv_lb >= 0.1 against the rest:\n"); x$sus <- x$gap > .1 | x$tv_lb >= .1
print(do.call(rbind, lapply(split(x, x$sus), function(z) c(n = nrow(z), R0 = sum(z$ex0), R1 = sum(z$ex1), R2 = sum(z$ex2), R1_win = sum(z$ex1 & !z$ex0), R1_loss = sum(!z$ex1 & z$ex0), R2_win = sum(z$ex2 & !z$ex0), R2_loss = sum(!z$ex2 & z$ex0)))))
cat("\nthe fits with tv_lb >= 0.5 (flagged or not):", sum(M$tv_lb >= .5), " core-h:", round(sum(M$total[M$tv_lb >= .5]) / 3600, 1), "; flagged with tv_lb >= 0.5:", sum(M$flag & M$tv_lb >= .5), " core-h:", round(sum(M$total[M$flag & M$tv_lb >= .5]) / 3600, 1),
    "; all 269 flagged core-h:", round(sum(M$total[M$flag]) / 3600, 1), "\n")
cat("largest gaps:\n"); print(head(g[order(-g$gap), c("setting_id", "rep", "tier", "gap", "tv_lb", "hpm_pip_min", "rel_m0", "min_ess_fb", "isl_low1", "hpm_is_S0", "mpm_exact", "trig", "total")], 12), row.names = FALSE)
sink()
