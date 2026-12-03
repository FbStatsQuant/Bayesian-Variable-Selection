# compare.R -- per-fit identical() table (verify.tsv) for original vs patched, campaign-record reproduction, and new-field sanity checks.
source("difftool.R")
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
cs <- read.delim("cases.tsv", stringsAsFactors = FALSE)
NEW <- c("final_models", "max_size_visited")
# volatile = wall-clock / resource measurement or a path string (no two runs of the SAME engine reproduce these)
is_vol <- function(p) grepl("seconds|timings|peak_memory_kb|runtime_sec|total_sec|core_dir|wall_sec", p)
rows <- list(); vol_names <- character(0); nonvol_detail <- list()
for (i in seq_len(nrow(cs))) {
  s <- cs$setting[i]; r <- cs$rep[i]; f <- sprintf("%s_rep%03d.rds", s, r)
  fo <- file.path("fits/original", f); fp <- file.path("fits/patched", f)
  if (!file.exists(fo) || !file.exists(fp)) { rows[[i]] <- data.frame(group = cs$group[i], setting = s, rep = r, note = "MISSING RUN", stringsAsFactors = FALSE); next }
  o <- readRDS(fo); p <- readRDS(fp)
  ps <- p$fit[setdiff(names(p$fit), NEW)]
  added <- setdiff(names(p$fit), names(o$fit)); removed <- setdiff(names(o$fit), names(p$fit))
  dp <- diff_paths(o$fit, ps); nv <- dp[!is_vol(dp)]
  da <- diff_paths(o$adapter, p$adapter); nva <- da[!is_vol(da)]
  vol_names <- union(vol_names, gsub("\\[\\[[0-9]+\\]\\]", "[[i]]", dp[is_vol(dp)]))
  if (length(nv) || length(nva)) nonvol_detail[[paste(s, r)]] <- c(nv, nva)
  # campaign record
  st <- readRDS(file.path(E, "runs/S1S2/smcbvs", s, sprintf("rep_%03d.rds", r)))
  a <- p$adapter; ex <- a$extra
  c_pip <- identical(a$pip, st$pip); c_hpm <- identical(ex$hpm, st$extra$hpm); c_lz <- identical(ex$log_Z, st$extra$log_Z)
  c_top <- identical(ex$top_models, st$extra$top_models); c_sel <- identical(a$selected, as.integer(st$selected))
  c_lzr <- identical(ex$log_Z_r, st$extra$log_Z_r); c_hpmF <- identical(ex$hpm_F, st$extra$hpm_F)
  c_pl <- identical(ex$pip_list, st$extra$pip_list); c_st <- identical(ex$stage_table[, setdiff(names(ex$stage_table), "ess_over_N")], st$extra$stage_table[, setdiff(names(st$extra$stage_table), "ess_over_N")])
  pipgap <- max(abs(a$pip - st$pip)); lzgap <- abs(ex$log_Z - st$extra$log_Z)
  # new-field sanity
  fm <- p$fit$final_models; msv <- p$fit$max_size_visited; N <- ex$N_particles; R <- length(fm)
  pr <- p$fit$pip_r; Nsum_ok <- TRUE; gap <- numeric(R); gapmean <- numeric(R); size_ok <- TRUE; sorted_ok <- TRUE; uniq_ok <- TRUE; fms <- integer(R)
  for (k in seq_len(R)) {
    x <- fm[[k]]; Nsum_ok <- Nsum_ok && sum(x$counts) == N
    freq <- numeric(nrow(pr)); names(freq) <- rownames(pr)
    for (m in seq_along(x$models)) { idx <- as.character(x$models[[m]]); freq[idx] <- freq[idx] + x$counts[m] }
    freq <- freq / N; gap[k] <- max(abs(freq - pr[, k])); gapmean[k] <- mean(abs(freq - pr[, k]))
    sz <- vapply(x$models, length, 1L); fms[k] <- max(sz)
    size_ok <- size_ok && x$final_max_size == max(sz) && msv[k] >= x$final_max_size
    sorted_ok <- sorted_ok && all(vapply(x$models, function(m) !is.unsorted(m, strictly = TRUE), TRUE))
    uniq_ok <- uniq_ok && !anyDuplicated(vapply(x$models, paste, "", collapse = ","))
  }
  rows[[i]] <- data.frame(group = cs$group[i], setting = s, rep = r, tier = ex$tier, N = N,
    fit_identical_strict = identical(o$fit, ps), n_diff_paths = length(dp), n_diff_nonvolatile = length(nv),
    fit_identical_excl_volatile = length(nv) == 0 && identical(names(ps), names(o$fit)),
    adapter_diff_nonvolatile = length(nva), only_new_fields_added = identical(sort(added), sort(NEW)) && !length(removed),
    camp_pip = c_pip, camp_hpm = c_hpm, camp_logZ = c_lz, camp_top_models = c_top, camp_selected = c_sel, camp_logZ_r = c_lzr, camp_hpmF = c_hpmF, camp_pip_list = c_pl, camp_stage_table = c_st,
    camp_max_abs_pip_diff = pipgap, camp_abs_logZ_diff = lzgap,
    new_counts_sum_N = Nsum_ok, new_size_checks = size_ok, new_sorted = sorted_ok, new_unique = uniq_ok,
    new_max_gap_freq_vs_pip_r = max(gap), new_mean_gap = mean(gapmean), new_max_size_visited = max(msv), new_max_final_size = max(fms), new_n_unique_models_island1 = length(fm[[1]]$models),
    note = "", stringsAsFactors = FALSE)
}
tab <- do.call(rbind, rows)
write.table(tab, "verify.tsv", sep = "\t", quote = FALSE, row.names = FALSE)
writeLines(sort(vol_names), "volatile_paths_seen.txt")
if (length(nonvol_detail)) { capture.output(print(nonvol_detail), file = "NONVOLATILE_DIFFS.txt"); cat("!!! NON-VOLATILE DIFFERENCES FOUND: see NONVOLATILE_DIFFS.txt\n") }
# control: original vs original2 (a second run of the SAME original engine) differs only in volatile paths too
ctl <- list.files("fits/original2", full.names = TRUE)
ct <- do.call(rbind, lapply(ctl, function(f) { a <- readRDS(f); b <- readRDS(sub("original2", "original", f)); d <- diff_paths(a$fit, b$fit)
  data.frame(file = basename(f), n_diff_paths = length(d), n_nonvolatile = sum(!is_vol(d)), strict_identical = identical(a$fit, b$fit)) }))
if (!is.null(ct)) write.table(ct, "control_original_vs_original2.tsv", sep = "\t", quote = FALSE, row.names = FALSE)
options(width = 250); print(tab[, c("group","setting","rep","tier","fit_identical_strict","n_diff_paths","n_diff_nonvolatile","fit_identical_excl_volatile","only_new_fields_added")])
print(ct)
cat("\nn fits:", nrow(tab), " identical-excl-volatile:", sum(tab$fit_identical_excl_volatile, na.rm = TRUE), " escalated (tier>=1):", sum(tab$tier >= 1, na.rm = TRUE), "\n")
