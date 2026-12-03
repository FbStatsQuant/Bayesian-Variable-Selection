#!/usr/bin/env Rscript
# p1_aggregate.R -- join cache/p1_part_{priority,rest}.rds with settings + records -> p1_per_fit.tsv, p1_by_setting.tsv, p1_2x2.tsv
TC <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/theory_checks"
st <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv", colClasses = c(setting_id = "character", beta_type = "character"))
recs <- readRDS(file.path(TC, "cache/records.rds"))
D <- do.call(rbind, lapply(c("priority", "rest"), function(t) { f <- file.path(TC, sprintf("cache/p1_part_%s.rds", t)); if (file.exists(f)) readRDS(f)$D }))
rk <- data.frame(setting_id = vapply(recs, `[[`, "", "setting_id"), rep = vapply(recs, `[[`, 0L, "rep"),
  success = vapply(recs, `[[`, TRUE, "success"), failure_type = vapply(recs, `[[`, "", "failure_type"),
  size_mpm = lengths(lapply(recs, `[[`, "mpm")), size_hpm = lengths(lapply(recs, `[[`, "hpm")),
  hpm_eq_S0 = vapply(recs, function(r) identical(as.integer(r$hpm), as.integer(r$support)), TRUE),
  best_rival = vapply(recs, `[[`, "", "best_rival"), n_top = vapply(recs, `[[`, 0L, "n_top"), stringsAsFactors = FALSE)
D <- merge(D, rk, by = c("setting_id", "rep"))
S <- st[, c("setting_id", "suite", "rho", "snr", "nu", "beta_type")]
D <- merge(S, D, by = "setting_id"); D <- D[order(D$setting_id, D$rep), ]
D$priority <- (D$suite == 1 & D$snr >= 2) | (D$suite == 2 & D$nu >= 2.07)
D$exact <- D$success
first <- c("setting_id", "rep", "suite", "n", "p", "s0", "rho", "snr", "nu", "beta_type", "priority", "success", "failure_type", "size_mpm", "size_hpm", "hpm_eq_S0")
D <- D[, c(first, setdiff(names(D), first))]
write.table(D, file.path(TC, "p1_per_fit.tsv"), sep = "\t", quote = FALSE, row.names = FALSE, na = "NA")
cat(nrow(D), "fits;", sum(D$priority), "priority\n")

# ---- by setting
med <- function(x) if (all(is.na(x))) NA_real_ else median(x, na.rm = TRUE)
by_set <- do.call(rbind, lapply(split(D, D$setting_id), function(g) {
  a <- g$gt2price; ok <- g$success
  data.frame(setting_id = g$setting_id[1], suite = g$suite[1], n = g$n[1], p = g$p[1], s0 = g$s0[1], rho = g$rho[1], snr = g$snr[1], nu = g$nu[1], beta_type = g$beta_type[1],
    n_fits = nrow(g), exact_share = mean(ok), hpm_eq_S0_share = mean(g$hpm_eq_S0), mean_size_mpm = mean(g$size_mpm), mean_size_hpm = mean(g$size_hpm),
    share_statistical = mean(g$failure_type == "statistical"), share_search = mean(g$failure_type == "search"), share_other = mean(!g$failure_type %in% c("none", "statistical", "search")),
    price = g$price[1],
    med_min_t2 = med(g$min_t2), med_min_t2_pop = med(g$min_t2_pop), med_median_t2 = med(g$median_t2), med_median_t2_pop = med(g$median_t2_pop), med_ratio_min_t2_price = med(g$ratio_min_t2_price),
    share_gt2price = mean(a), share_gt2price_pop = mean(g$gt2price_pop),
    exact_share_given_gt2price = if (any(a)) mean(ok[a]) else NA_real_, n_gt2price = sum(a),
    exact_share_given_not_gt2price = if (any(!a)) mean(ok[!a]) else NA_real_, n_not_gt2price = sum(!a),
    med_margin_mpm = med(g$margin_mpm), med_margin_hpm = med(g$margin_hpm), med_margin_rival = med(g$margin_rival), share_margin_mpm_pos = mean(g$margin_mpm > 0),
    med_margin_mpm_failures = med(g$margin_mpm[!ok]), n_failures = sum(!ok),
    med_size_T = med(g$size_T), med_lmin_T = med(g$lmin_T), min_lmin_T = min(g$lmin_T), med_lmin_S0 = med(g$lmin_S0),
    m1 = g$m1[1], med_lmin_greedy_m1 = med(g$lmin_greedy_m1), m2 = g$m2[1], med_lmin_greedy_m2 = med(g$lmin_greedy_m2),
    med_pi_S0 = med(g$pi_S0), med_pi_ratio = med(g$pi_ratio), med_pi_ratio_given_exact = med(g$pi_ratio[ok]), med_pi_ratio_given_fail = med(g$pi_ratio[!ok]),
    stringsAsFactors = FALSE)
}))
write.table(by_set, file.path(TC, "p1_by_setting.tsv"), sep = "\t", quote = FALSE, row.names = FALSE, na = "NA")

# ---- 2x2: predictor (min t2 > 2 x price) vs exact recovery (MPM = S0)
tab2 <- function(g, label) {
  a <- g$gt2price; ok <- g$success
  n11 <- sum(a & ok); n10 <- sum(a & !ok); n01 <- sum(!a & ok); n00 <- sum(!a & !ok)
  data.frame(group = label, n = nrow(g), pred_yes_exact_yes = n11, pred_yes_exact_no = n10, pred_no_exact_yes = n01, pred_no_exact_no = n00,
    exact_share_given_pred_yes = n11 / max(1, n11 + n10), exact_share_given_pred_no = n01 / max(1, n01 + n00),
    accuracy = (n11 + n00) / nrow(g), sensitivity = n11 / max(1, n11 + n01), specificity = n00 / max(1, n00 + n10),
    hpm_exact_given_pred_yes = mean(g$hpm_eq_S0[a]), hpm_exact_given_pred_no = mean(g$hpm_eq_S0[!a]))
}
tabs <- list(tab2(D, "all"), tab2(D[D$suite == 1, ], "S1"), tab2(D[D$suite == 2, ], "S2"),
             tab2(D[D$suite == 2 & D$beta_type == "1", ], "S2 beta_type 1"), tab2(D[D$suite == 2 & D$beta_type == "2", ], "S2 beta_type 2"),
             tab2(D[D$priority, ], "priority cells"))
for (r in sort(unique(D$rho[D$suite == 2]))) for (b in c("1", "2")) tabs[[length(tabs) + 1]] <- tab2(D[D$suite == 2 & D$rho == r & D$beta_type == b, ], sprintf("S2 rho=%g beta_type %s", r, b))
T2 <- do.call(rbind, tabs); write.table(T2, file.path(TC, "p1_2x2.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
options(width = 220); print(T2, digits = 3)
