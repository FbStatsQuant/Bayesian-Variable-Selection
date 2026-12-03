# 20_quick_cause_readout.R -- read-out of the quick same-seed cause check (REQUEST_NOW.md, 2026-11-27, item Q1).
# Input: full fit objects saved by perf_engine/verify/driver.R with the verified export copy (list(fit, adapter, meta)).
# For each fit it MEASURES what script 18 could only bound from PIPs:
#   absent   = share of the list mass on models that no final particle holds (whole stored list, not the top 50);
#   u        = share of the list mass that the final particles under-weight, sum_k max(0, w_k - m_k) (gate G-M, whole list);
#   tv       = total-variation distance between the pooled final particles and the list distribution;
#   hpm_w    = list weight of the HPM;  hpm_m = pooled particle share on the HPM;  hpm_isl = that share per final island;
#   hpm_from = phase that first scored the HPM (hpm_provenance);  hpm_calib = TRUE if it is the calibration HPM;
#   hpm_in_calib_list = TRUE if the list inherited from the calibration holds it (B's point: membership, not equality);
#   w_calib_list = share of the final list mass on models of the inherited list;  u_calib_list = the part of u on those models
#                  (the mass a proposal built from the inherited list, fix M, could reach);
#   t0_trig  = tier-0 triggers (calibration$flags$triggers_by_tier), which the campaign records do not keep.
# Usage: Rscript 20_quick_cause_readout.R <dir with *.rds> [out.tsv]
a <- commandArgs(TRUE); dir <- a[1]; out <- if (length(a) > 1) a[2] else NA
`%||%` <- function(x, y) if (is.null(x)) y else x
key <- function(S) if (length(S)) paste(sort(as.integer(S)), collapse = ",") else "empty"
one <- function(f) {
  x <- readRDS(f); ft <- x$fit; if (is.null(ft$top_store) || is.null(ft$final_models)) return(NULL)
  keys <- vapply(ft$top_store$models, key, ""); w <- exp(ft$top_store$value - ft$log_Z_list); names(w) <- keys
  isl <- lapply(ft$final_models, function(i) { k <- vapply(i$models, key, ""); tapply(as.numeric(i$counts), k, sum) / sum(i$counts) })
  kk <- unlist(lapply(isl, names)); vv <- unlist(lapply(isl, as.numeric)); m <- tapply(vv, kk, sum) / length(isl); m <- setNames(as.numeric(m), names(m))
  mk <- m[keys]; mk[is.na(mk)] <- 0; hk <- key(ft$hpm)
  tr <- ft$calibration$flags$triggers_by_tier; t0 <- if (length(tr)) names(which(unlist(tr[[1]]))) else NA
  ch <- ft$calibration$ledger$hpm; ck <- vapply(ft$calibration$ledger$top$models %||% list(), key, ""); inc <- keys %in% ck   # the list the final run inherits
  data.frame(fit = sub("\\.rds$", "", basename(f)), tier = x$adapter$extra$tier %||% NA, log_Z = ft$log_Z, log_Z_list = ft$log_Z_list, gap = ft$log_Z_list - ft$log_Z,
    list_n = length(w), absent = sum(w[!keys %in% names(m)]), u = sum(pmax(0, w - mk)), tv = 0.5 * (sum(abs(w - mk)) + sum(m[!names(m) %in% keys])),
    m_outside_list = sum(m[!names(m) %in% keys]), hpm_size = length(ft$hpm), hpm_w = unname(w[hk]) %||% NA, hpm_m = unname(mk[match(hk, keys)]),
    hpm_isl = paste(vapply(isl, function(i) sprintf("%.3f", if (hk %in% names(i)) i[[hk]] else 0), ""), collapse = "/"),
    hpm_from = paste(ft$hpm_provenance$phase %||% NA, ft$hpm_provenance$tier %||% NA, sep = ":t"),
    hpm_calib = if (!is.null(ch$model)) identical(key(ch$model), hk) else NA, hpm_in_calib_list = if (length(ck)) hk %in% ck else NA,
    w_calib_list = if (length(ck)) sum(w[inc]) else NA, u_calib_list = if (length(ck)) sum(pmax(0, w - mk)[inc]) else NA, hpm_F_minus_calib_F = if (!is.null(ch$F)) max(ft$top_store$value) - ch$F else NA,
    t0_trig = paste(t0, collapse = "+"), wall_s = round(x$meta$wall_sec), stringsAsFactors = FALSE) }
R <- do.call(rbind, lapply(Sys.glob(file.path(dir, "*.rds")), function(f) tryCatch(one(f), error = function(e) { message(basename(f), ": ", conditionMessage(e)); NULL })))
num <- vapply(R, is.numeric, TRUE); R[num] <- lapply(R[num], function(v) round(v, 4)); R <- R[order(-R$gap), ]
options(width = 250); print(R, row.names = FALSE)
cat(sprintf("\nfits %d | gap > 1: %d | among gap > 1: u >= 0.5 in %d, absent >= 0.5 in %d, HPM held by < 1%% of the particles in %d, HPM in the inherited calibration list in %d\n",
            nrow(R), sum(R$gap > 1), sum(R$gap > 1 & R$u >= .5), sum(R$gap > 1 & R$absent >= .5), sum(R$gap > 1 & R$hpm_m < .01), sum(R$gap > 1 & R$hpm_in_calib_list %in% TRUE)))
if (!is.na(out)) write.table(R, out, sep = "\t", quote = FALSE, row.names = FALSE)
