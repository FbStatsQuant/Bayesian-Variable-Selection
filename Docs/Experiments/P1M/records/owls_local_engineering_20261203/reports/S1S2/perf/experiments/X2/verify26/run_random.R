# run_random.R -- randomized differential test: script vs independent oracle on random synthetic record sets (seed fixed).
source("/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X2/verify26/lib26.R")
SEED <- as.integer(commandArgs(TRUE)[2]); if (is.na(SEED)) SEED <- 260926L; set.seed(SEED); NS <- as.integer(commandArgs(TRUE)[1]); if (is.na(NS)) NS <- 120; PASSY <- identical(commandArgs(TRUE)[3], "passy")
SCR <- "/tmp/claude-71711/-home-fb31-BVS-wt-P1M/65caa9a5-33f0-4d25-83ed-3f7f465de32e/scratchpad/fxr"; dir.create(SCR, FALSE, TRUE)
OUT <- sprintf("/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X2/verify26/out/random_%d", SEED); dir.create(OUT, FALSE, TRUE); SCR <- sprintf("%s_%d", SCR, SEED); dir.create(SCR, FALSE, TRUE)
wr <- list(WA, WB, BIG, 4:5, c(1L, 4L, 5L), 1L, integer(0))
rnd_fits <- function() { f <- base_fits(); n <- nrow(f)
  # per scenario, per stratum-kind rates
  cellq <- function() runif(1, 0.6, 1)
  rates <- if (PASSY) list(win = runif(2, 0.25, .9), loss = runif(2, 0, .01), ham = runif(2, 0, .08)) else list(win = runif(2, 0, .12), loss = runif(2, 0, .02), ham = runif(2, 0, .08))
  rate_s1 <- if (PASSY) list(win = runif(2, 0, .5), loss = runif(2, 0, .007)) else list(win = runif(2, 0, .015), loss = runif(2, 0, .012))
  for (i in seq_len(n)) { S0 <- sample(1:10, sample(2:6, 1)); f$S0[[i]] <- S0; s1 <- f$stratum[i] %in% c("s1s", "s1w")
    r0ex <- runif(1) < if (s1) 0.97 else if (PASSY) 0.7 else 0.85; wrong <- function() { m <- sample(wr, 1)[[1]]; if (setequal(m, S0)) m <- c(S0, 11L); m }
    R0 <- if (r0ex) S0 else wrong(); R <- list(R0, R0)
    for (k in 1:2) { u <- runif(1); w <- if (s1) rate_s1$win[k] else rates$win[k]; l <- if (s1) rate_s1$loss[k] else rates$loss[k]
      if (r0ex) { if (u < l) R[[k]] <- wrong() else if (u < l + rates$ham[k]/4 && !s1) R[[k]] <- R0 }
      else { if (u < w) R[[k]] <- S0 else if (u < w + rates$ham[k]) R[[k]] <- wrong() else if (u < w + 2*rates$ham[k]) R[[k]] <- R0 } }
    f$R0[[i]] <- R0; f$R1[[i]] <- R[[1]]; f$R2[[i]] <- R[[2]]
    if (runif(1) < 0.03) f$na[i] <- TRUE
    if (runif(1) < 0.01) f$status[i] <- "failed" }
  f }
res <- vector("list", NS); bad <- 0
for (s in seq_len(NS)) { f <- rnd_fits(); tag <- sprintf("R%03d", s); r <- compare(f, tag, OUT, SCR); unlink(file.path(SCR, tag), recursive = TRUE)
  res[[s]] <- data.frame(tag = tag, agree = r$ok, script = r$script, oracle = r$oracle, R1 = paste(ifelse(r$o$R[[1]], 1, 0), collapse = ""), R2 = paste(ifelse(r$o$R[[2]], 1, 0), collapse = ""), stringsAsFactors = FALSE)
  if (!r$ok) { bad <- bad + 1; cat("DISAGREE", tag, r$script, r$oracle, "\n") } }
R <- do.call(rbind, res); write.table(R, file.path(OUT, "random_summary.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
cat(sprintf("random scenarios: %d; disagreements: %d\n", NS, bad)); print(table(oracle = R$oracle, script = R$script))
gn <- c("P1","P2","G2a","G2c","G1","NI","G2b","G2d"); for (k in 1:2) { M <- sapply(strsplit(R[[paste0("R", k)]], ""), function(z) as.integer(z)); cat(sprintf("R%d gate pass counts (of %d, gates in script order P1 P2 G2a G2c G1 NI G2b G2d):\n", k, NS)); print(rowSums(M)) }
