suppressPackageStartupMessages(library(jsonlite))
source("../verify/difftool.R")
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
vol <- function(p) grepl("seconds|timings|peak_memory_kb|runtime_sec|total_sec|core_dir|wall_sec|started|finished|host|diag_sec|_sec", p)
for (k in list(c("S2_081", 93), c("S2_003", 100))) {
  s <- k[1]; r <- as.integer(k[2]); f <- sprintf("rep_%03d", r)
  pj <- fromJSON(file.path("runs/smcbvs", s, paste0(f, ".json")), simplifyVector = FALSE); cj <- fromJSON(file.path(E, "runs/S1S2/smcbvs", s, paste0(f, ".json")), simplifyVector = FALSE)
  pr <- readRDS(file.path("runs/smcbvs", s, paste0(f, ".rds"))); cr <- readRDS(file.path(E, "runs/S1S2/smcbvs", s, paste0(f, ".rds")))
  cat("==", s, r, "\n json keys identical:", identical(names(pj), names(cj)), "; rds top-level names identical:", identical(names(pr), names(cr)), "\n")
  cat(" extra names added in pilot:", setdiff(names(pr$extra), names(cr$extra)), "; removed:", setdiff(names(cr$extra), names(pr$extra)), "\n")
  dj <- diff_paths(cj, pj); cat(" json differing paths (non-volatile):", paste(dj[!vol(dj)], collapse = "; "), "\n")
  pe <- pr$extra[setdiff(names(pr$extra), c("pip_r", "final_models", "max_size_visited"))]
  dr <- diff_paths(cr[setdiff(names(cr), "extra")], pr[setdiff(names(pr), "extra")]); de <- diff_paths(cr$extra, pe)
  cat(" rds non-volatile diffs (excl. extra):", paste(dr[!vol(dr)], collapse = "; "), "| extra:", paste(de[!vol(de)], collapse = "; "), "\n")
  cat(" json has pip_r/final_models/max_size_visited:", any(c("pip_r","final_models","max_size_visited") %in% names(pj)), "; rds extra has them:", all(c("pip_r","final_models","max_size_visited") %in% names(pr$extra)), "\n")
  cat(" pip identical to campaign:", identical(pr$pip, cr$pip), " pip_r dim:", dim(pr$extra$pip_r), " islands in final_models:", length(pr$extra$final_models), " max_size_visited:", pr$extra$max_size_visited, "\n")
}
