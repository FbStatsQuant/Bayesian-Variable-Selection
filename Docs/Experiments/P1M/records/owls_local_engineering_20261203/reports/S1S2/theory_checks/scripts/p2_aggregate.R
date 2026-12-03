#!/usr/bin/env Rscript
# p2_aggregate.R -- join cache/p2_part_{priority,rest}.rds with settings -> p2_per_fit.tsv, p2_by_setting.tsv, p2_top50_models.tsv.gz, p2_betabar_sparse.tsv.gz
TC <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/theory_checks"
st <- read.delim("/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv", colClasses = c(setting_id = "character", beta_type = "character"))
parts <- lapply(c("priority", "rest"), function(t) readRDS(file.path(TC, sprintf("cache/p2_part_%s.rds", t))))
fits <- do.call(rbind, lapply(parts, function(p) do.call(rbind, lapply(p$fits, function(f) { if (!"note" %in% names(f)) f$note <- NA_character_; f[, order(names(f))] }))))
mods <- do.call(rbind, unlist(lapply(parts, `[[`, "models"), recursive = FALSE))
bb <- do.call(rbind, unlist(lapply(parts, `[[`, "bbar"), recursive = FALSE))
S <- st[, c("setting_id", "suite", "rho", "snr", "nu", "beta_type")]
D <- merge(S, fits, by = "setting_id"); D <- D[order(D$setting_id, D$rep), ]
D$priority <- (D$suite == 1 & D$snr >= 2) | (D$suite == 2 & D$nu >= 2.07)
first <- c("setting_id", "rep", "suite", "n", "p", "s0", "rho", "snr", "nu", "beta_type", "priority", "status", "K", "sigma2_true", "exact", "size_mpm", "size_hpm")
D <- D[, c(first, setdiff(names(D), first))]
write.table(D, file.path(TC, "p2_per_fit.tsv"), sep = "\t", quote = FALSE, row.names = FALSE, na = "NA")
cat(nrow(D), "fits;", sum(D$priority), "priority; models rows", nrow(mods), "; bbar rows", nrow(bb), "\n")
key <- paste(mods$setting_id, mods$rep); mods <- mods[order(mods$setting_id, mods$rep, mods$rank), ]
gz <- gzfile(file.path(TC, "p2_top50_models.tsv.gz"), "w"); write.table(mods, gz, sep = "\t", quote = FALSE, row.names = FALSE, na = "NA"); close(gz)
bb <- bb[order(bb$setting_id, bb$rep, bb$j), ]
gz <- gzfile(file.path(TC, "p2_betabar_sparse.tsv.gz"), "w"); write.table(bb, gz, sep = "\t", quote = FALSE, row.names = FALSE, na = "NA"); close(gz)

med <- function(x) if (all(is.na(x))) NA_real_ else median(x, na.rm = TRUE)
q <- function(x, p) if (all(is.na(x))) NA_real_ else unname(quantile(x, p, na.rm = TRUE))
by_set <- do.call(rbind, lapply(split(D, D$setting_id), function(g) data.frame(
  setting_id = g$setting_id[1], suite = g$suite[1], n = g$n[1], p = g$p[1], s0 = g$s0[1], rho = g$rho[1], snr = g$snr[1], nu = g$nu[1], beta_type = g$beta_type[1], priority = g$priority[1],
  K = g$K[1], n_fits = nrow(g), n_with_list = sum(!is.na(g$top50_coverage)), exact_share = mean(g$exact),
  # E4
  med_top50_coverage = med(g$top50_coverage), min_top50_coverage = min(g$top50_coverage, na.rm = TRUE),
  # E6 (ratios to true sigma^2)
  med_ratio_Esig2_list = med(g$ratio_Esig2_list), mean_ratio_Esig2_list = mean(g$ratio_Esig2_list, na.rm = TRUE), q10_ratio_Esig2_list = q(g$ratio_Esig2_list, .1), q90_ratio_Esig2_list = q(g$ratio_Esig2_list, .9),
  med_ratio_sigma2_mpm = med(g$ratio_sigma2_mpm), mean_ratio_sigma2_mpm = mean(g$ratio_sigma2_mpm, na.rm = TRUE), q10_ratio_sigma2_mpm = q(g$ratio_sigma2_mpm, .1), q90_ratio_sigma2_mpm = q(g$ratio_sigma2_mpm, .9),
  # E4 descriptive: ||beta_bar - beta||^2 on the scale() scale, and relative to ||beta||^2
  med_err2_betabar_std = med(g$err2_betabar_std), mean_err2_betabar_std = mean(g$err2_betabar_std, na.rm = TRUE), med_rel_err2 = med(g$err2_betabar_std / g$norm2_beta_true_std),
  med_err2_S0 = med(g$err2_betabar_std_S0), med_err2_off = med(g$err2_betabar_std_off), med_norm2_beta_true_std = med(g$norm2_beta_true_std),
  med_pip_gt_1e3_outside_union = med(g$pip_gt_1e3_outside_union), max_max_pip_outside_union = max(g$max_pip_outside_union, na.rm = TRUE),
  # E5
  max_size_top50 = max(g$max_size_top50, na.rm = TRUE), med_max_size_top50 = med(g$max_size_top50), max_size_pos_mass = max(g$max_size_pos_mass, na.rm = TRUE), med_max_size_pos_mass = med(g$max_size_pos_mass),
  max_mass_size_ge_Km2 = max(g$mass_size_ge_Km2, na.rm = TRUE), mean_mass_size_ge_Km2 = mean(g$mass_size_ge_Km2, na.rm = TRUE),
  n_cap_binds_top50 = sum(g$cap_binds_top50, na.rm = TRUE), n_cap_binds_store = sum(g$cap_binds_store, na.rm = TRUE), n_store_full = sum(g$top_store_full, na.rm = TRUE),
  max_over_K = max(g$max_size_pos_mass / g$K, na.rm = TRUE), stringsAsFactors = FALSE)))
write.table(by_set, file.path(TC, "p2_by_setting.tsv"), sep = "\t", quote = FALSE, row.names = FALSE, na = "NA")
cat(nrow(by_set), "settings\n")
