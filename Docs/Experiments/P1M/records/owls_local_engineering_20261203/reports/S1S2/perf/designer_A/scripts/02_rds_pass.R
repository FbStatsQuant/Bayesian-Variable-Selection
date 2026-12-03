# 02_rds_pass.R -- one pass over the SMC-BVS rds records (read-only): alternative selection rules from the STORED
# PIPs / HPM, timing split, calibration iterations, island evidence spread. Output: out/rules_per_fit.tsv, out/timing_per_fit.tsv
suppressMessages(library(parallel))
E <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
args <- commandArgs(TRUE); outdir <- args[1]; nc <- as.integer(args[2])
files <- sort(Sys.glob(file.path(E, "runs/S1S2/smcbvs/S*/rep_*.rds")))
thr <- c(0.5, 0.4, 0.3, 0.25, 0.2, 0.15, 0.1, 0.05)
one <- function(f) {
  r <- tryCatch(readRDS(f), error = function(e) NULL); if (is.null(r) || r$status != "ok") return(NULL)
  pip <- as.numeric(r$pip); S0 <- as.integer(r$support); s0 <- length(S0); p <- length(pip)
  sc <- function(sel) c(TP = sum(sel %in% S0), FP = sum(!(sel %in% S0)))
  rules <- list()
  for (t in thr) rules[[sprintf("pip>%.2f", t)]] <- which(pip > t)
  rules[["hpm"]] <- as.integer(r$extra$hpm)
  o <- order(-pip); k <- round(sum(pip)); rules[["topk_sumpip"]] <- if (k > 0) o[seq_len(k)] else integer(0)
  # Bayesian FDR rules: largest top-PIP set whose mean (1 - PIP) <= alpha
  cm <- cumsum(1 - pip[o]) / seq_along(o)
  for (a in c(0.1, 0.2, 0.3)) { m <- max(c(0, which(cm <= a))); rules[[sprintf("bfdr%.1f", a)]] <- if (m > 0) o[seq_len(m)] else integer(0) }
  rules[["hpm_or_mpm"]] <- union(rules[["hpm"]], rules[["pip>0.50"]])
  R <- do.call(rbind, lapply(names(rules), function(nm) { x <- sc(rules[[nm]]); data.frame(rule = nm, TP = x[1], FP = x[2]) }))
  R$setting_id <- r$setting_id; R$rep <- r$rep; R$s0 <- s0
  tm <- r$extra$timings; st <- r$extra$stage_table; fl <- r$extra$flags
  ph <- if (!is.null(st)) table(factor(st$phase, levels = c("pilot", "diag", "final_bridge"))) else c(NA, NA, NA)
  lsm <- r$extra$list_size_mass
  tp <- pip[S0]; np <- pip[-S0]
  T <- data.frame(setting_id = r$setting_id, rep = r$rep, total = tm$total, setup = tm$setup_total, calib = tm$calibration,
                  final = tm$final, tier = r$extra$tier, n_pilot = ph[[1]], n_diag = ph[[2]], n_final = ph[[3]],
                  n_diag_iter = if (!is.null(st)) length(unique(paste(st$tier, st$iter)[st$phase == "diag"])) else NA,
                  triggers = paste(fl$calibration_triggers, collapse = "|"), grid_unconv = isTRUE(fl$grid_unconverged),
                  forced = fl$forced_pilot_steps %||% NA, ls0_changed = isTRUE(fl$ls0_hpm_changed), E3 = isTRUE(fl$E3),
                  logZ_sd = sd(r$extra$log_Z_r), sum_pip = sum(pip), size_list_mean = if (!is.null(lsm)) sum(lsm$size * lsm$mass) else NA,
                  n_true_pip_10_50 = sum(tp > 0.1 & tp <= 0.5), n_true_pip_lt10 = sum(tp <= 0.1), n_null_pip_10_50 = sum(np > 0.1 & np <= 0.5),
                  max_null_pip = max(np), min_true_pip = min(tp), peak_mb = (r$extra$peak_memory_kb %||% NA) / 1024,
                  hpm_F = r$extra$hpm_F, top2_gap = if (NROW(r$extra$top_models) > 1) r$extra$top_models$F[1] - r$extra$top_models$F[2] else NA)
  list(R = R, T = T)
}
`%||%` <- function(a, b) if (is.null(a) || length(a) == 0) b else a
res <- mclapply(files, function(f) tryCatch(one(f), error = function(e) { message(f, ": ", conditionMessage(e)); NULL }), mc.cores = nc)
res <- res[!vapply(res, is.null, TRUE)]
R <- do.call(rbind, lapply(res, `[[`, "R")); T <- do.call(rbind, lapply(res, `[[`, "T"))
write.table(R, file.path(outdir, "rules_per_fit.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
write.table(T, file.path(outdir, "timing_per_fit.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
cat(length(res), "records\n")
