.libPaths(c("/home/fb31/Bayesian-Variable-Selection/_local/engineering/Rlib", .libPaths()))
H <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
source(file.path(H, "harness/generate.R")); source(file.path(H, "benchmarks/bayesian/fit_susie.R"))
library(susieR); library(jsonlite)
st <- read_settings(file.path(H, "specs/settings.tsv"))
RUNS <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2"
for (sid in c("S2_070", "S2_010")) for (rp in 1:3) {
  row <- st[st$setting_id == sid, ]; d <- gen_data(row, rp)
  rec <- fromJSON(file.path(RUNS, "susie", sid, sprintf("rep_%03d.json", rp)))
  cat(sprintf("\n===== %s rep %d  n=%d s=%d sigma2=%.3f nu_sample=%.2f  record: status=%s selected=[%s] TP=%s\n", sid, rp, d$meta$n, d$meta$s0, d$sigma2, d$meta$nu_sample,
              rec$status, paste(rec$selected, collapse=","), rec$TP))
  X <- scale(d$X); y <- as.numeric(scale(d$y, scale = FALSE))
  z <- abs(drop(crossprod(X, y)) / (sqrt(colSums(X^2)) * sd(y)) * sqrt(nrow(X)))
  cat("support:", d$support, "\n|corr z| on support:", round(z[d$support], 1), " max |z| off support:", round(max(z[-d$support]), 1), "\n")
  for (L in c(20, 10)) {
    w <- character(0)
    f <- withCallingHandlers(susie(X, y, L = L), warning = function(e) { w <<- c(w, conditionMessage(e)); invokeRestart("muffleWarning") })
    cs <- f$sets$cs
    cat(sprintf("-- susie L=%d: converged=%s niter=%d sigma2_hat=%.3f  elbo_last=%.2f  warnings=%s\n", L, f$converged, f$niter, f$sigma2, tail(f$elbo, 1), if (length(w)) paste(unique(w), collapse=" | ") else "none"))
    cat("   V per effect:", signif(f$V, 3), "\n")
    cat("   top PIPs:", paste(sprintf("%d:%.3f", order(-f$pip)[1:12], sort(f$pip, decreasing = TRUE)[1:12]), collapse=" "), "\n")
    cat(sprintf("   PIP>0.5: [%s]  (TP %d)\n", paste(which(f$pip > 0.5), collapse=","), sum(which(f$pip > 0.5) %in% d$support)))
    cat(sprintf("   95%% CS: %d sets; sizes %s; contain-true %s\n", length(cs), paste(lengths(cs), collapse=","), paste(sapply(cs, function(s) sum(s %in% d$support)), collapse=",")))
    if (length(cs)) { top <- sapply(cs, function(s) s[which.max(f$pip[s])]); cat(sprintf("   one-per-CS (max PIP): [%s]  TP %d FP %d\n", paste(sort(top), collapse=","), sum(top %in% d$support), sum(!top %in% d$support))) }
  }
  # adapter itself
  a <- fit_susie(d$X, d$y, method_seed = 1, ctrl = list(suite = "S2"))
  cat(sprintf("-- adapter: status=%s selected=[%s]  same as record: %s\n", a$extra$status, paste(a$selected, collapse=","), identical(as.integer(a$selected), as.integer(rec$selected))))
}
