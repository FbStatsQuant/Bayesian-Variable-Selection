# run_edges.R -- record-format edge cases (stubs, junk strata/reps, NA forms). Compares output with the clean baseline.
source("/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X2/verify26/lib26.R")
SCR <- "/tmp/claude-71711/-home-fb31-BVS-wt-P1M/65caa9a5-33f0-4d25-83ed-3f7f465de32e/scratchpad/fx"; OUT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X2/verify26/out"
f <- base_fits(); f <- setm(f, "nu6", 1:12, R0 = WA)    # R1=R2 exact on 12 wins
sig <- function(o) o[grepl("^R[12] \\||^DECISION|planned", o)]
run <- function(tag, mod = function(d) NULL) { d <- file.path(SCR, tag); write_fixture(f, d); mod(d); r <- run_script(d, tag, OUT); list(r = r, sig = sig(r$out)) }
base <- run("E00_base"); cat("baseline decision:", grep("DECISION", base$sig, value = TRUE), "\n")
rd <- function(d, sid, rep) file.path(d, sid, sprintf("rep_%03d.rds", rep))
chk <- function(name, x, same = TRUE) { cat(sprintf("%-46s status=%d  identical-to-baseline=%s\n", name, x$r$status, identical(x$sig, base$sig))); if (x$r$status != 0) cat("   ", tail(x$r$out, 1), "\n") }
# a. failed json stub (with support) replacing an rds -> counts as terminal failure
x <- run("E01_stub_with_support", function(d) { unlink(rd(d, "S2_050", 150)); jsonlite::write_json(list(setting_id = "S2_050", rep = 150L, status = "failed: boom", support = 1:3), sub("rds$", "json", rd(d, "S2_050", 150)), auto_unbox = TRUE) }); chk("a. failed stub WITH support", x); print(grep("nu = 6 ", x$sig, value = TRUE))
# b. failed stub without support (the harness's 'record write' stub)
x <- run("E02_stub_no_support", function(d) { unlink(rd(d, "S2_050", 150)); writeLines('{"setting_id":"S2_050","method":"smcbvs","rep":150,"status":"failed: record write: x"}', sub("rds$", "json", rd(d, "S2_050", 150))) }); chk("b. failed stub WITHOUT support", x)
# c. tranche d junk + reps outside the design must not matter
x <- run("E03_junk", function(d) { for (sid in c("S2_006", "S2_056")) for (r in 141:160) { dir.create(file.path(d, sid), FALSE, TRUE); saveRDS(list(setting_id = sid, rep = r, status = "ok", support = E, selected = integer(0), extra = list(hpm = integer(0), mpm_list = integer(0))), rd(d, sid, r)) }
  for (sid in c("S2_010", "S1_01", "S1_03")) for (r in c(1, 100, 161, 201)) saveRDS(list(setting_id = sid, rep = r, status = "ok", support = E, selected = integer(0), extra = list(hpm = integer(0), mpm_list = integer(0))), rd(d, sid, r))
  for (r in 161:200) saveRDS(list(setting_id = "S1_01", rep = r, status = "ok", support = E, selected = integer(0), extra = list(hpm = integer(0), mpm_list = integer(0))), rd(d, "S1_01", r)) }); chk("c. tranche d + out-of-design reps (junk)", x)
# d. NA forms: logical NA, NA_real_, NA_integer_  (all must flag)
for (nm in c("logical", "real", "integer")) { x <- run(paste0("E04_NA_", nm), function(d) { r <- readRDS(rd(d, "S2_020", 145)); r$selected <- E; r$extra$mpm_list <- switch(nm, logical = NA, real = NA_real_, integer = NA_integer_); saveRDS(r, rd(d, "S2_020", 145)) }); chk(paste("d. NA mpm_list as", nm), x); cat("   ", grep("nu = 6 ", x$sig, value = TRUE), "\n") }
# e. mpm_list = NULL (key kept with NULL value) and integer(0) and numeric(0)
for (nm in c("NULL", "int0", "num0")) { x <- run(paste0("E05_", nm), function(d) { r <- readRDS(rd(d, "S2_020", 145)); r$extra["mpm_list"] <- list(switch(nm, `NULL` = NULL, int0 = integer(0), num0 = numeric(0))); saveRDS(r, rd(d, "S2_020", 145)) }); chk(paste("e. mpm_list =", nm), x); cat("   ", grep("^R2 \\| S2 nu 6", x$sig, value = TRUE), "\n") }
# f. rds with status failed, no `support` (failure before data generation)
x <- run("E06_failed_rds_no_support", function(d) saveRDS(list(setting_id = "S2_050", rep = 150L, status = "failed: setting not found"), rd(d, "S2_050", 150))); chk("f. failed rds without support", x)
# g. extra$hpm NA / absent on an ok record; selected absent
x <- run("E07_hpm_NA", function(d) { r <- readRDS(rd(d, "S2_020", 145)); r$extra$hpm <- NA_integer_; saveRDS(r, rd(d, "S2_020", 145)) }); chk("g1. ok record with hpm = NA", x)
x <- run("E08_selected_absent", function(d) { r <- readRDS(rd(d, "S2_020", 145)); r$selected <- NULL; saveRDS(r, rd(d, "S2_020", 145)) }); chk("g2. ok record without `selected`", x)
# h. ok json only (no rds) -> missing -> waits
x <- run("E09_json_ok_only", function(d) { unlink(rd(d, "S2_020", 145)); writeLines('{"status":"ok"}', sub("rds$", "json", rd(d, "S2_020", 145))) }); chk("h. json ok, rds absent", x); print(grep("DECISION", x$sig, value = TRUE))
# i. a failed rds that still carries selected/extra with the exact model: must count empty
x <- run("E10_failed_with_models", function(d) { r <- readRDS(rd(d, "S2_020", 145)); r$status <- "failed: late"; saveRDS(r, rd(d, "S2_020", 145)) }); chk("i. status failed but models present", x); cat("   ", grep("nu = 6 ", x$sig, value = TRUE), "\n")
# j. indices stored as double / unsorted
x <- run("E11_doubles_unsorted", function(d) { r <- readRDS(rd(d, "S2_020", 145)); r$selected <- c(3, 1, 2); r$extra$hpm <- c(2, 3, 1); r$extra$mpm_list <- c(3, 2, 1); r$support <- c(2, 1, 3); saveRDS(r, rd(d, "S2_020", 145)) }); chk("j. double/unsorted indices", x)
