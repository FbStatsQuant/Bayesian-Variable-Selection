# For a strict PIP threshold, exact recovery holds on [maxnull, mintrue).
# Examine the entire count curve without exporting an optimizing threshold.
archive <- subset(read.delim("census_rds.tsv"), method == "smcbvs")
archive$suite <- substr(archive$setting, 1, 2)
setting_id <- as.integer(sub(".*_", "", archive$setting))
strong_s1 <- archive$suite == "S1" & setting_id %% 4 %in% c(3, 0)
strong_s2 <- archive$suite == "S2" & setting_id %% 10 == 0
stopifnot(!anyNA(archive[c("mintrue", "maxnull")]))

check <- function(data, hpm, list_mpm) {
  thresholds <- sort(unique(c(0, 1, 0.5, 2/3, data$maxnull, data$mintrue)))
  counts <- sapply(split(data, data$suite), function(fits) {
    possible <- subset(fits, maxnull < mintrue)
    findInterval(thresholds, sort(possible$maxnull)) -
      findInterval(thresholds, sort(possible$mintrue))
  })
  baseline <- counts[thresholds == 0.5, ]
  stopifnot(all(baseline == tapply(data$m.exact, data$suite, sum)))
  print(rbind(half = baseline, two_thirds = counts[thresholds == 2/3, ]))
  for (reference in list(R0 = baseline, R1 = hpm, R2 = list_mpm)) {
    eligible <- counts[, "S1"] >= reference[1] & counts[, "S2"] >= reference[2]
    cat("Against reference", reference, ":")
    if (any(eligible)) {
      cat(" separate suite upper bounds", apply(counts[eligible, , drop = FALSE], 2, max), "\n")
    } else {
      cat(" no common threshold matches both\n")
    }
  }
}
cat("All archived fits\n")
check(archive, c(762, 665), c(760, 673))
cat("Strong S1 (800) and S2 nu=6 (1200)\n")
check(archive[strong_s1 | strong_s2, ], c(762, 576), c(760, 577))
