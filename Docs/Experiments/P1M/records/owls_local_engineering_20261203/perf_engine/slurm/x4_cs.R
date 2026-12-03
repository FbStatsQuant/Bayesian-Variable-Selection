# x4_cs.R <records_root> <tranche a|b|c|d> <out_tsv>: the C1 changed set CS (X4_SPEC_v5): escalated fits whose tier-0 fired triggers are exactly {grid_unconverged}
a <- commandArgs(TRUE); root <- a[1]; tr <- a[2]; out <- a[3]
sets <- list(a = c("S2_010","S2_020","S2_030","S2_040","S2_050","S2_060","S1_03","S1_04","S1_11","S1_12"),
             b = sprintf("S2_%03d", seq(70, 120, 10)), c = sprintf("S2_%03d", seq(9, 119, 10)), d = c("S2_006","S2_056"))[[tr]]
rows <- list()
for (s in sets) for (r in 141:160) {
  f <- file.path(root, "smcbvs", s, sprintf("rep_%03d.rds", r))
  if (!file.exists(f)) { rows[[length(rows)+1]] <- data.frame(setting = s, rep = r, status = "missing", escalated = NA, t0_fired = NA, changed = NA); next }
  x <- readRDS(f); ex <- x$extra
  t0 <- if (!is.null(ex$triggers_by_tier) && length(ex$triggers_by_tier)) names(which(unlist(ex$triggers_by_tier[[1]]))) else NA_character_
  esc <- isTRUE(ex$escalated)
  rows[[length(rows)+1]] <- data.frame(setting = s, rep = r, status = x$status, escalated = esc,
    t0_fired = paste(t0, collapse = ","), changed = identical(x$status, "ok") && esc && identical(as.character(t0), "grid_unconverged"))
}
d <- do.call(rbind, rows); d$tranche <- tr
write.table(d, out, sep = "\t", quote = FALSE, row.names = FALSE)
cat("tranche", tr, ": fits", nrow(d), " ok", sum(d$status == "ok"), " missing", sum(d$status == "missing"), " escalated", sum(d$escalated %in% TRUE), " CHANGED", sum(d$changed %in% TRUE), "\n")
