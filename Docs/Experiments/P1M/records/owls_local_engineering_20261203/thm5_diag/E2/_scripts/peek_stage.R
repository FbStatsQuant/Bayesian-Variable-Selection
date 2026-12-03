base <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs"
for (s in c("S1_07","S2_090")) {
  x <- readRDS(sprintf("%s/%s/rep_002.rds", base, s))
  st <- x$extra$stage_table
  cat("\n====", s, "rows", nrow(st), "\n")
  print(table(st$phase, st$island, useNA="ifany"))
  print(table(st$phase, st$partial))
  print(head(st[st$phase != "pilot", 1:12], 8))
  print(x$extra$stage_fields_missing)
  print(x$extra$budgets); print(x$extra$list_size_mass); print(x$extra$top_store_n); print(x$extra$top_store_full)
  print(head(names(x$pip))); print(length(x$pip)); print(all.equal(as.numeric(x$pip), as.numeric(x$extra$pip_list)))
  print(x$extra$log_Z_r); print(x$extra$ess_min)
  print(names(x))
  print(unique(st$grid_label))
}
