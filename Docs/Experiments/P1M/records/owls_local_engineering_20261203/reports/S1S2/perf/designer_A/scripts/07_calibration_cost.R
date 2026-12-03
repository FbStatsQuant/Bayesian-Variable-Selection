# 07_calibration_cost.R -- stored records only. Where the core-hours go: rebuild iterations per tier, escalation, and a
# projected cost of a capped calibration (pilot + 2 rebuilds at tier 0, no escalation). Also: SMC evidence vs the list bound.
suppressMessages(library(parallel)); options(width = 220)
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; a <- commandArgs(TRUE); D <- a[1]; nc <- as.integer(a[2])
T <- read.delim(file.path(D, "out/fit_table.tsv"))
one <- function(i) { r <- readRDS(sprintf("%s/runs/S1S2/smcbvs/%s/rep_%03d.rds", E, T$setting_id[i], T$rep[i])); st <- r$extra$stage_table; b <- r$extra$budgets
  dg <- st[st$phase == "diag", ]; it0 <- length(unique(dg$iter[dg$tier == 0])); it1 <- length(unique(dg$iter[dg$tier == 1]))
  fb <- st[st$phase == "final_bridge", ]; isl <- r$extra$timings$final_detail$islands
  data.frame(setting_id = T$setting_id[i], rep = T$rep[i], ell = b$ell, N0 = b$N0, H0 = b$H0, it0 = it0, it1 = it1, stages_final = nrow(fb) / 4,
    stages_pilot0 = sum(st$phase == "pilot" & st$tier == 0), logZ_list_minus = (r$extra$log_Z_list %||% NA) - r$extra$log_Z,
    min_acc_gibbs = suppressWarnings(min(fb$acc_gibbs_change, na.rm = TRUE)), bridge_sec = if (!is.null(isl)) sum(isl[, "bridge"]) else NA, burn_meas_sec = if (!is.null(isl)) sum(isl[, c("burn_in", "measured")]) else NA) }
`%||%` <- function(a, b) if (is.null(a) || length(a) == 0) b else a
R <- do.call(rbind, mclapply(seq_len(nrow(T)), function(i) tryCatch(one(i), error = function(e) NULL), mc.cores = nc))
X <- merge(T, R); X$unconv0 <- X$it0 >= X$ell
# projected capped-calibration cost: final at tier 0 ~ final / 4^tier ; one rebuild iteration ~ (H0/N0) x final_tier0 ; pilot ~ 1/4 of that
X$final_t0 <- X$final / 4^X$tier; X$proj <- X$setup + X$final_t0 * (1 + (X$H0 / X$N0) * (0.25 + pmin(X$it0, 2)))
g <- do.call(rbind, lapply(split(X, X$grp), function(d) data.frame(grp = d$grp[1], fits = nrow(d), core_h = round(sum(d$total) / 3600, 1), esc = sum(d$escalated),
  unconv_tier0 = sum(d$unconv0), esc_not_unconv = sum(d$escalated == 1 & !d$unconv0), it0_med = median(d$it0), it1_med_esc = median(d$it1[d$escalated == 1]),
  core_h_proj = round(sum(d$proj) / 3600, 1), saving_pct = round(100 * (1 - sum(d$proj) / sum(d$total))), exact_mpm = sum(d$success), exact_esc = sum(d$success[d$escalated == 1]))))
cat("== calibration: tier-0 rebuild loop hits the cap ell (grid_unconverged) and escalation; projected cost with pilot + <=2 rebuilds, no escalation ==\n"); print(g, row.names = FALSE)
cat("\ntotals: actual core-h", round(tapply(X$total, X$suite, sum) / 3600), " projected", round(tapply(X$proj, X$suite, sum) / 3600), "\n")
cat("escalated fits: tier-0 loop unconverged in", sum(X$escalated == 1 & X$unconv0), "of", sum(X$escalated == 1), "\n")
cat("\n== SMC evidence vs the list lower bound (log_Z_list <= log Z always): fits where the SMC log Z is below the bound by > 1 nat ==\n")
X$low1 <- X$logZ_list_minus > 1; X$ef <- X$eflags != ""; X$E2 <- grepl("E2", X$eflags)
print(aggregate(cbind(fits = 1, evid_low_gt1 = low1, of_which_flagged = low1 & ef, of_which_escalated = low1 & escalated == 1, mpm_exact = success) ~ grp, X, sum))
cat("among evidence-low fits: MPM exact", sum(X$success[X$low1 %in% TRUE]), "HPM==S0", sum(abs(X$logpost_S0 - X$logpost_hpm)[X$low1 %in% TRUE] < 1e-8), "of", sum(X$low1, na.rm = TRUE), "\n")
print(quantile(X$logZ_list_minus[X$low1 %in% TRUE], c(.1, .5, .9, 1)))
write.table(X[, c("setting_id", "rep", "ell", "it0", "it1", "unconv0", "proj", "total", "logZ_list_minus", "stages_final")], file.path(D, "out/calibration_per_fit.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
# list-MPM full-suite metrics (only high-signal fits were re-read in 05; elsewhere the list-MPM is taken equal to the MPM row)
