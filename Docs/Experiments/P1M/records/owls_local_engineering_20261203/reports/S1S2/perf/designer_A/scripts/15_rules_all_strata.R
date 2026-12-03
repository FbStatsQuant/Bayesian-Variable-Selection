# 15_rules_all_strata.R -- stored records only, all 13,600 SMC-BVS fits. Rules R0 (pooled-PIP MPM, the record's selected set),
# R1 (HPM, extra$hpm), R2 (list-PIP MPM, extra$mpm_list): exact, Hamming, TP, FP by stratum, paired against R0, with the SD of the
# paired Hamming difference (for the power statement of the joint plan). Usage: Rscript 15_rules_all_strata.R <designer_A dir> <cores>
suppressMessages(library(parallel))
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; a <- commandArgs(TRUE); D <- a[1]; nc <- as.integer(a[2])
files <- sort(Sys.glob(file.path(E, "runs/S1S2/smcbvs/S*/rep_*.rds")))
one <- function(f) { r <- readRDS(f); S0 <- as.integer(r$support); e <- r$extra
  st <- function(S) { S <- as.integer(S); c(sum(S %in% S0), sum(!S %in% S0)) }
  sel <- if (!is.null(r$selected)) r$selected else which(as.numeric(r$pip) > 0.5)
  x <- c(st(sel), st(e$hpm), st(e$mpm_list))
  data.frame(setting_id = basename(dirname(f)), rep = as.integer(sub("rep_(\\d+)\\.rds", "\\1", basename(f))), s0 = length(S0),
    tp0 = x[1], fp0 = x[2], tp1 = x[3], fp1 = x[4], tp2 = x[5], fp2 = x[6], sel_is_pip = setequal(as.integer(sel), which(as.numeric(r$pip) > 0.5)),
    ev = isTRUE((e$log_Z_list - e$log_Z) > 1)) }
R <- do.call(rbind, mclapply(files, function(f) tryCatch(one(f), error = function(e) NULL), mc.cores = nc))
write.table(R, file.path(D, "out/15_rules_per_fit.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
id <- as.integer(sub("S[12]_", "", R$setting_id)); s1 <- substr(R$setting_id, 1, 2) == "S1"; nu <- ifelse(s1, NA, ((id - 1) %% 10) + 1)
R$str <- ifelse(s1, ifelse(((id - 1) %% 4) >= 2, "S1 SNR 2-3", "S1 SNR <=1"), ifelse(nu == 10, "S2 nu 6", ifelse(nu == 9, "S2 nu 3.52", "S2 nu <=2.07")))
for (k in 0:2) { R[[paste0("e", k)]] <- R[[paste0("tp", k)]] == R$s0 & R[[paste0("fp", k)]] == 0; R[[paste0("h", k)]] <- R$s0 - R[[paste0("tp", k)]] + R[[paste0("fp", k)]] }
sink(file.path(D, "out/15_rules_all_strata.txt"))
cat("fits read:", nrow(R), " record selected == {pip > 0.5}:", sum(R$sel_is_pip), "\n\n")
row <- function(x, lab) cat(sprintf("%-22s n %5d | exact R0 %4d R1 %4d R2 %4d | Ham %.3f %.3f %.3f | TP %.3f %.3f %.3f | FP %.3f %.3f %.3f | R1-R0 W %3d L %3d dHam %+.3f (sd %.2f) | R2-R0 W %3d L %3d dHam %+.3f (sd %.2f) | R2-R1 W %3d L %3d dHam %+.3f (sd %.2f)\n",
  lab, nrow(x), sum(x$e0), sum(x$e1), sum(x$e2), mean(x$h0), mean(x$h1), mean(x$h2), mean(x$tp0), mean(x$tp1), mean(x$tp2), mean(x$fp0), mean(x$fp1), mean(x$fp2),
  sum(x$e1 & !x$e0), sum(!x$e1 & x$e0), mean(x$h1 - x$h0), sd(x$h1 - x$h0), sum(x$e2 & !x$e0), sum(!x$e2 & x$e0), mean(x$h2 - x$h0), sd(x$h2 - x$h0),
  sum(x$e2 & !x$e1), sum(!x$e2 & x$e1), mean(x$h2 - x$h1), sd(x$h2 - x$h1)))
for (s in c("S1 SNR 2-3", "S2 nu 6", "S2 nu 3.52", "S1 SNR <=1", "S2 nu <=2.07")) row(R[R$str == s, ], s)
row(R[R$setting_id %in% c("S2_006", "S2_056"), ], "guard S2_006+056")
row(R[R$str %in% c("S1 SNR 2-3", "S2 nu 6", "S2 nu 3.52"), ], "feasible, pooled")
row(R[R$ev, ], "EV flag (gap > 1)"); row(R, "all")
cat("\nBy S2 cell at nu 6 and 3.52 (n, bt, rho):\n")
for (s in sort(unique(R$setting_id[R$str %in% c("S2 nu 6", "S2 nu 3.52")]))) row(R[R$setting_id == s, ], s)
sink()
