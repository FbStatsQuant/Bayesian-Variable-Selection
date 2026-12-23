# All tables on a full made-up study with random errors: they run, and their totals fit.
source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), "helpers.R"))
set.seed(5)
D <- expand.grid(k = 1:20, p = c(18, 20), design = paste0("D", 1:5), stringsAsFactors = FALSE)
D$cell <- paste0(D$design, " p", D$p); D$id <- sprintf("%s_%02d", D$cell, D$k); D$exact <- "ok"; D$hpm <- "3;7"; D$mpm <- ifelse(D$k > 15, "3", "3;7"); D$truth <- ifelse(D$design == "D5", "", "3;7")
D$mpm_unresolved <- D$k == 20; D$cell_exhausted <- FALSE; D$hpm_score <- -50; D$snr <- 1; D$hpm_prob <- runif(200); D$gap <- rexp(200); D$n90 <- c(NA, 2:200); D$nearest_half <- runif(200) / 2
D$mass_K <- D$mass_K1 <- 0; D$hpm_ambiguous <- FALSE; D$d2_split <- D$design == "D2"
n <- 1000; j <- rep(1:200, each = 5); r <- function(q) runif(n) < q
F <- data.frame(id = D$id[j], s = 1:5, seed = 1:n, outcome = sample(c("delivered", "not_delivered", "technical_missing"), n, TRUE, c(0.98, 0.01, 0.01)), status = "completed", tier = 0, stringsAsFactors = FALSE)
F$hpm <- ifelse(r(0.03), "3", "3;7"); F$mpm <- ifelse(r(0.05), "3", D$mpm[j]); F$hpm_wrong <- F$hpm != D$hpm[j]; F$mpm_wrong <- ifelse(D$mpm_unresolved[j], NA, F$mpm != D$mpm[j]); F$mpm_wrong_beyond <- F$mpm_wrong & r(0.5)
F$pip_max <- rexp(n) / 200; F$pip_mean <- F$pip_max / 5; F$ev_log <- rnorm(n) / 50; F$ev_rel <- expm1(F$ev_log); F$regret <- ifelse(F$hpm_wrong, 1, 0); F$mass_found <- 1 - rexp(n) / 100; F$lower95_below <- TRUE
F$hpm_score <- F$mpm_score <- F$exact_mpm_score <- -51; F$elapsed_s <- F$cpu_s <- 3; F$peak_memory_mb <- 80; F$warnings <- ""; F[CHECKS] <- lapply(CHECKS, function(x) r(0.05))
dl <- F$outcome == "delivered"; F[!dl, setdiff(names(F), c("id", "s", "seed", "outcome", "warnings", "cpu_s"))] <- NA
t0 <- proc.time()[["elapsed"]]
P <- table_primary(F, D); C <- table_counts(F, D); Q <- table_quantiles(F, D); B <- table_bootstrap(F, D); W <- table_warnings(F); X <- table_disagreements(F, D, function(id, s, what) "x")
E <- table_exact(D); A <- table_agreement(F, D); T <- table_truth(F, D); S <- table_same_wrong(F, D); Z <- table_arm_t(F[F$s == 1, ], F)
cat("        all tables in", round(proc.time()[["elapsed"]] - t0, 1), "s\n")
check("groups: all, without D3, 5 designs, 2 values of p, 10 cells", nrow(C) == 19 && C$assigned[1] == 1000 && C$assigned[2] == 800 && all(C$assigned[10:19] == 100))
check("assigned = delivered + not delivered + technically missing", C$assigned == C$delivered + C$not_delivered + C$technically_missing)
check("primary count by hand (HPM)", P$disagree[1] == length(unique(F$id[(dl & F$hpm_wrong) | F$outcome == "not_delivered"])))
check("disagreement list has every wrong decision", sum(X$what == "HPM") == C$HPM_wrong[1] && sum(X$what == "MPM") == C$MPM_wrong[1] && sum(X$what %in% c("not_delivered", "technical_missing")) == sum(!dl))
check("flagged + unflagged = delivered", sum(W$fits[W$warning == "flagged"]) == sum(dl))
check("quantiles agree with quantile()", abs(Q$q95[1] - quantile(F$pip_max, 0.95, na.rm = TRUE)) < 1e-15)
avg <- tapply(F$pip_max, F$id, mean, na.rm = TRUE); wst <- tapply(F$pip_max, F$id, max, na.rm = TRUE)
check("over the seeds: average and worst", abs(B$mean[B$over_seeds == "average"][1] - mean(avg)) < 1e-12 && abs(B$mean[B$measure == "largest PIP error" & B$over_seeds == "worst"][1] - mean(wst)) < 1e-12)
check("bootstrap intervals contain the estimate and repeat exactly", all(B$mean_lower95 <= B$mean & B$mean <= B$mean_upper95) && identical(B, table_bootstrap(F, D)))
check("unresolved MPM: 10 data sets left out", P$unresolved[P$outcome == "MPM"][1] == 10 && P$data_sets[P$outcome == "MPM"][1] == 190)
check("agreement table adds up", A$fits_with_HPM_equal_MPM == A$equals_both_fits + A$equals_one_fits + A$equals_neither_fits + A$left_out_exact_MPM_unresolved)
check("truth table without D3", identical(T$design, c("D1", "D2", "D4", "D5")) && all(T$equals_truth_fits + T$misses_truth_fits == T$fits_with_HPM_equal_MPM))
finish()
