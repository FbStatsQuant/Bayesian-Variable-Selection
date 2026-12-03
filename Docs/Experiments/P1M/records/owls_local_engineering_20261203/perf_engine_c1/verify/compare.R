# compare.R -- per-fit verification of C1 engine copy vs export engine copy.
# Checks:
#   (a) Non-escalated fits and escalated fits with a tier-0 trigger other than grid_unconverged:
#       complete fit object and adapter output must be identical() excluding volatile timing/path fields.
#   (b) Changed-set fits (tier-0 trigger == {grid_unconverged} only):
#       C1 must not escalate (tier == 0), grid_unconverged must still be TRUE and reported;
#       reports accuracy (hpm, selected, mpm_list, exact, Hamming, log_Z, raw gap) and wall time vs export baseline.
source("difftool.R")
cs <- read.delim("cases.tsv", stringsAsFactors = FALSE)

fmt_set <- function(x) if (length(x)) paste(sort(as.integer(x)), collapse = ",") else ""
hamming <- function(a, b) {
  a <- sort(unique(as.integer(a))); b <- sort(unique(as.integer(b)))
  length(setdiff(a, b)) + length(setdiff(b, a))
}
exact_eq <- function(a, b) identical(sort(unique(as.integer(a))), sort(unique(as.integer(b))))

rows <- list(); vol_names <- character(0); nonvol_detail <- list(); stop_a <- FALSE

for (i in seq_len(nrow(cs))) {
  s <- cs$setting[i]; r <- cs$rep[i]; f <- sprintf("%s_rep%03d.rds", s, r)
  fe <- file.path("fits/export", f); fc <- file.path("fits/c1", f)
  if (!file.exists(fe) || !file.exists(fc)) {
    rows[[i]] <- data.frame(group = cs$group[i], setting = s, rep = r, note = "MISSING RUN", stringsAsFactors = FALSE)
    next
  }
  ex <- readRDS(fe); c1 <- readRDS(fc)
  S0 <- ex$support
  tr0_e <- ex$fit$calibration$flags$triggers_by_tier[[1]]
  tr0_e_fired <- names(tr0_e)[unlist(tr0_e)]
  tr0_c <- c1$fit$calibration$flags$triggers_by_tier[[1]]
  tr0_c_fired <- names(tr0_c)[unlist(tr0_c)]
  other_fired <- setdiff(tr0_e_fired, "grid_unconverged")

  exp_tier <- as.integer(ex$adapter$extra$tier)
  c1_tier <- as.integer(c1$adapter$extra$tier)
  actual_class <- if (exp_tier == 0L) "a_nonesc" else if (length(other_fired) > 0L) "a_esc_other" else "b_changed"

  dp <- diff_paths(ex$fit, c1$fit); nv <- dp[!is_vol(dp)]
  da <- diff_paths(ex$adapter, c1$adapter); nva <- da[!is_vol(da)]
  if (actual_class != "b_changed") {
    vol_names <- union(vol_names, gsub("\\[\\[[0-9]+\\]\\]", "[[i]]", dp[is_vol(dp)]))
    if (length(nv) || length(nva)) {
      nonvol_detail[[paste(s, r)]] <- list(fit = nv, adapter = nva)
      stop_a <- TRUE
    }
  }

  e_hpm <- ex$adapter$extra$hpm; c_hpm <- c1$adapter$extra$hpm
  e_sel <- ex$adapter$selected;  c_sel <- c1$adapter$selected
  e_ml  <- ex$adapter$extra$mpm_list; c_ml <- c1$adapter$extra$mpm_list

  rows[[i]] <- data.frame(
    group = cs$group[i], actual_class = actual_class, setting = s, rep = r,
    tier0_triggers_export = paste(tr0_e_fired, collapse = ","),
    tier0_triggers_c1 = paste(tr0_c_fired, collapse = ","),
    exp_tier = exp_tier, c1_tier = c1_tier,
    c1_grid_unconv_flag = isTRUE(c1$fit$calibration$flags$grid_unconverged),
    fit_diff_nonvol = length(nv), adapter_diff_nonvol = length(nva),
    identical_excl_vol = (length(nv) == 0L && length(nva) == 0L),
    exp_wall_s = round(ex$meta$wall_sec, 2), c1_wall_s = round(c1$meta$wall_sec, 2),
    wall_ratio = round(c1$meta$wall_sec / ex$meta$wall_sec, 3),
    exp_hpm_exact = exact_eq(e_hpm, S0), c1_hpm_exact = exact_eq(c_hpm, S0),
    exp_sel_exact = exact_eq(e_sel, S0), c1_sel_exact = exact_eq(c_sel, S0),
    exp_ml_exact  = exact_eq(e_ml,  S0), c1_ml_exact  = exact_eq(c_ml,  S0),
    exp_hpm_ham = hamming(e_hpm, S0), c1_hpm_ham = hamming(c_hpm, S0),
    exp_sel_ham = hamming(e_sel, S0), c1_sel_ham = hamming(c_sel, S0),
    hpm_same = exact_eq(e_hpm, c_hpm), sel_same = exact_eq(e_sel, c_sel),
    max_pip_diff = signif(max(abs(ex$adapter$pip - c1$adapter$pip)), 4),
    exp_logZ = round(ex$adapter$extra$log_Z, 4), c1_logZ = round(c1$adapter$extra$log_Z, 4),
    exp_gap = round(ex$adapter$extra$log_Z_list - ex$adapter$extra$log_Z, 4),
    c1_gap  = round(c1$adapter$extra$log_Z_list - c1$adapter$extra$log_Z, 4),
    exp_hpm = fmt_set(e_hpm), c1_hpm = fmt_set(c_hpm),
    exp_sel = fmt_set(e_sel), c1_sel = fmt_set(c_sel),
    S0 = fmt_set(S0),
    stringsAsFactors = FALSE
  )
}

tab <- do.call(rbind, rows)
write.table(tab, "verify.tsv", sep = "\t", quote = FALSE, row.names = FALSE)
writeLines(sort(vol_names), "volatile_paths_seen.txt")
if (length(nonvol_detail)) {
  capture.output(print(nonvol_detail), file = "NONVOLATILE_DIFFS.txt")
  cat("!!! STOP: NON-VOLATILE DIFFERENCES IN GROUP (a): see NONVOLATILE_DIFFS.txt\n")
}

options(width = 250)
cat("\n=== GROUP (a): non-escalated and escalated-with-other-trigger ===\n")
ta <- tab[tab$actual_class != "b_changed", ]
print(ta[, c("group","actual_class","setting","rep","tier0_triggers_export","exp_tier","c1_tier","fit_diff_nonvol","adapter_diff_nonvol","identical_excl_vol","exp_wall_s","c1_wall_s")])

cat("\n=== GROUP (b): changed set (tier-0 trigger == {grid_unconverged} only) ===\n")
tb <- tab[tab$actual_class == "b_changed", ]
print(tb[, c("group","setting","rep","tier0_triggers_export","exp_tier","c1_tier","c1_grid_unconv_flag","exp_wall_s","c1_wall_s","wall_ratio","exp_hpm_exact","c1_hpm_exact","exp_sel_exact","c1_sel_exact","hpm_same","sel_same","max_pip_diff","exp_gap","c1_gap")])

cat(sprintf("\nSummary: group (a) %d/%d identical (excl volatile); group (b) %d/%d did NOT escalate (tier=0) and %d/%d kept grid_unconverged=TRUE.\n",
            sum(ta$identical_excl_vol), nrow(ta), sum(tb$c1_tier == 0L), nrow(tb), sum(tb$c1_grid_unconv_flag), nrow(tb)))
if (nrow(tb) > 0) {
  cat(sprintf("Group (b) wall time: export=%.1fs, C1=%.1fs, ratio=%.3f (saving=%.1f%%)\n",
              sum(tb$exp_wall_s), sum(tb$c1_wall_s), sum(tb$c1_wall_s) / sum(tb$exp_wall_s),
              100 * (1 - sum(tb$c1_wall_s) / sum(tb$exp_wall_s))))
}
if (stop_a) quit(status = 1)
