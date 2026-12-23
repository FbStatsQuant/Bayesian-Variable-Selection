# The verdict on made-up tables (sections 3.5 and 4), the intervals of section 3.3, and the measures of one fit.
source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), "helpers.R"))
D <- expand.grid(k = 1:20, p = c(18, 20), design = paste0("D", 1:5), stringsAsFactors = FALSE)
D$cell <- paste0(D$design, " p", D$p); D$id <- sprintf("%s_%02d", D$cell, D$k)
D$exact <- "ok"; D$hpm <- D$mpm <- D$truth <- "3;7"; D$mpm_unresolved <- FALSE; D$cell_exhausted <- FALSE
F <- data.frame(id = rep(D$id, each = 5), s = 1:5, outcome = "delivered", hpm = "3;7", mpm = "3;7", hpm_wrong = FALSE, mpm_wrong = FALSE, mpm_wrong_beyond = FALSE,
                pip_max = 0.001, ev_rel = 0.001, flagged = FALSE, stringsAsFactors = FALSE)
at <- function(id, s = 1) F$id %in% id & F$s %in% s                         # rows of data set(s) id, seeds s
with <- function(rows, ...) { f <- F; for (n in names(list(...))) f[[n]][rows] <- list(...)[[n]]; f }
empty <- function(f) { k <- f$outcome != "delivered"; f[k, c("hpm", "mpm", "hpm_wrong", "mpm_wrong", "mpm_wrong_beyond", "pip_max", "ev_rel", "flagged")] <- NA; f }
is <- function(name, want, f = F, d = D) { v <- verdict(f, d); check(sprintf("%s -> %s%s", name, want, if (v$verdict != want) paste0(" (got ", v$verdict, ")") else ""), v$verdict == want); invisible(v) }
set <- function(cell, k) sprintf("%s_%02d", cell, k)

is("1,000 perfect fits", "supportive")
v <- is("one PIP error of 0.1001, 999 perfect fits", "adverse", with(at("D1 p18_01"), pip_max = 0.1001))
check("  the reason says that the fit had no warning", grepl("no warning", v$reasons))
v <- verdict(with(at("D1 p18_01"), pip_max = 0.9, flagged = TRUE), D); check("  or that it had one", grepl("with a warning", v$reasons))
is("one PIP error of exactly 0.10 (one data set of the cell short)", "supportive", with(at("D1 p18_01"), pip_max = 0.10))
is("one evidence error of +20.01%", "adverse", with(at("D4 p20_07"), ev_rel = 0.2001))
is("one evidence error of -20.01%", "adverse", with(at("D4 p20_07"), ev_rel = -0.2001))
is("one evidence error of exactly 20%", "supportive", with(at("D4 p20_07"), ev_rel = 0.20))
is("HPM wrong in 5 fits of 1 data set", "mixed", with(at("D2 p18_01", 1:5), hpm_wrong = TRUE))
is("HPM wrong in 1 fit in each of 2 data sets", "adverse", with(at(c("D2 p18_01", "D5 p20_03")), hpm_wrong = TRUE))
is("HPM and MPM agree on a wrong model in 2 data sets", "adverse", with(at(c("D3 p18_01", "D3 p20_03")), hpm = "3", mpm = "3", hpm_wrong = TRUE, mpm_wrong = TRUE))
is("MPM beyond the margin in 1 data set", "supportive", with(at("D3 p18_01", 1:5), mpm_wrong = TRUE, mpm_wrong_beyond = TRUE))
is("MPM beyond the margin in 2 data sets", "adverse", with(at(c("D3 p18_01", "D3 p18_02")), mpm_wrong = TRUE, mpm_wrong_beyond = TRUE))
is("MPM wrong within the margin in all of D3", "supportive", with(startsWith(F$id, "D3"), mpm_wrong = TRUE))
one_per_cell <- paste0(unique(D$cell), "_01")
is("10 fits not delivered, one in each cell", "supportive", empty(with(at(one_per_cell), outcome = "not_delivered")))
is("11 fits not delivered", "adverse", empty(with(at(one_per_cell) | at("D1 p18_01", 2), outcome = "not_delivered")))
is("10 fits not delivered in 10 data sets of one cell", "mixed", empty(with(at(set("D1 p18", 1:10)), outcome = "not_delivered")))
is("fits wrong at 0.02 and 5% exactly", "supportive", with(TRUE, pip_max = 0.02, ev_rel = -0.05))
is("PIP error 0.0201 in 1 data set of a cell", "supportive", with(at("D1 p20_01"), pip_max = 0.0201))
v <- is("PIP error 0.0201 in 2 data sets of a cell", "mixed", with(at(set("D1 p20", 1:2)), pip_max = 0.0201))
check("  the reason names the cell", grepl("D1 p20: 18 of 20", v$reasons))
is("evidence error 5.01% in 2 data sets of a cell", "mixed", with(at(set("D1 p20", 1:2)), ev_rel = 0.0501))
is("adverse wins over mixed", "adverse", with(at(set("D1 p20", 1:3)), pip_max = c(0.03, 0.03, 0.2)))
is("11 fits technically missing, one data set in each cell", "supportive", empty(with(at(one_per_cell) | at("D1 p18_01", 2), outcome = "technical_missing")))
is("technically missing in 2 data sets of a cell", "mixed", empty(with(at(set("D1 p18", 1:2)), outcome = "technical_missing")))
is("a fit not run", "incomplete", empty(with(at("D1 p18_01"), outcome = "not_run")))
is("a fit not run and a gross error elsewhere", "incomplete", empty(with(at(c("D1 p18_01", "D1 p18_02")), outcome = c("not_run", "delivered"), pip_max = 0.5)))
is("an invalid test", "incomplete", empty(with(at("D1 p18_01"), outcome = "invalid")))
is("a data set without a row for one seed", "incomplete", F[-1, ])
d <- D; d$exact[3] <- "failed"; is("exact programs disagree on one data set", "incomplete", F, d)
is("a cell is missing", "incomplete", F[!startsWith(F$id, "D5 p20"), ], D[D$cell != "D5 p20", ])
unres <- c("D3 p18_01", "D3 p20_02"); d <- D; d$mpm_unresolved[d$id %in% unres] <- TRUE
fu <- with(at(unres, 1:5), mpm_wrong = NA, mpm_wrong_beyond = NA); is("exact MPM unresolved in 2 data sets", "supportive", fu, d)
short <- D$cell == "D3 p18" & D$k > 15; ds <- D[!short, ]; fs <- function(f) f[f$id %in% ds$id, ]
is("D3 cell with 15 data sets, candidates not used up", "incomplete", fs(F), ds)
ds$cell_exhausted <- ds$cell == "D3 p18"
is("D3 cell with 15 data sets, all good", "supportive", fs(F), ds)
is("D3 cell with 15 data sets, 1 short", "supportive", fs(with(at("D3 p18_01"), pip_max = 0.03)), ds)
is("D3 cell with 15 data sets, 2 short", "mixed", fs(with(at(set("D3 p18", 1:2)), pip_max = 0.03)), ds)
# deviation 2: a D3 cell with fewer than 10 data sets cannot support "supportive"
d3 <- function(n, more = F, cells = "D3 p18") { d <- D[!(D$cell %in% cells & D$k > n), ]; d$cell_exhausted <- d$cell %in% cells; list(f = more[more$id %in% d$id, ], d = d) }
for (n in c(0, 1, 9, 10, 19)) {
  z <- d3(n); v <- is(sprintf("D3 cell used up with %d data sets, all good", n), if (n < 10) "mixed" else "supportive", z$f, z$d)
  if (n < 10) check("  one reason, naming the cell and its size", length(v$reasons) == 1 && grepl(sprintf("cell D3 p18 has only %d data sets", n), v$reasons))
}
z <- d3(9, cells = c("D3 p18", "D3 p20")); v <- is("both D3 cells with 9", "mixed", z$f, z$d); check("  both are named", length(v$reasons) == 2 && grepl("D3 p18", v$reasons[1]) && grepl("D3 p20", v$reasons[2]))
z <- d3(9, with(at("D3 p18_01"), pip_max = 0.2)); is("D3 cell with 9 and a gross error in it: adverse as before", "adverse", z$f, z$d)
z <- d3(0, with(at(c("D1 p18_01", "D5 p20_03")), hpm_wrong = TRUE)); is("empty D3 cell and a wrong HPM in 2 data sets: adverse as before", "adverse", z$f, z$d)
z <- d3(10, with(at(set("D3 p18", 1:2)), pip_max = 0.03)); is("D3 cell with 10, 2 of them short", "mixed", z$f, z$d)
z <- d3(9); z$d$cell_exhausted <- FALSE; is("D3 cell with 9, candidates not used up", "incomplete", z$f, z$d)
d1 <- D[!(D$cell == "D1 p18" & D$k > 15), ]; d1$cell_exhausted <- TRUE
is("another cell with 15 data sets", "incomplete", F[F$id %in% d1$id, ], d1)

check("upper limits 1.49%, 7.2%, 13.91% (protocol 3.3)", abs(sapply(c(200, 40, 20), function(n) clopper_pearson(0, n)[["upper_one_sided"]]) - c(0.0149, 0.0722, 0.1391)) < 6e-5)
check("two-sided interval equals binom.test", max(abs(clopper_pearson(3, 200)[1:2] - binom.test(3, 200)$conf.int)) < 1e-12)
f <- fu; f$hpm_wrong[1:2] <- TRUE; f$mpm_wrong[6] <- TRUE; f[11, "outcome"] <- "not_delivered"; f[16, "outcome"] <- "technical_missing"; f <- empty(f)
P <- table_primary(f, d); h <- P[P$outcome == "HPM" & P$group == "all", ]; m <- P[P$outcome == "MPM" & P$group == "all", ]
check("primary HPM: 2 of 200 (one wrong, one not delivered), 1 among delivered, 3 with the missing one as wrong",
      c(h$data_sets, h$disagree, h$disagree_delivered_fits_only, h$disagree_if_technically_missing_is_wrong) == c(200, 2, 1, 3))
check("primary MPM: 2 of 198 resolved; of 200: 2 if unresolved are right, 4 if wrong", c(m$data_sets, m$disagree, m$unresolved, m$of_all_if_unresolved_right, m$of_all_if_unresolved_wrong) == c(198, 2, 2, 2, 4))
check("pooled numbers also without D3", "all without D3" %in% P$group)
g <- F; g$hpm[1:3] <- g$mpm[1:3] <- c("3", "3;7", "9"); d2 <- D; d2$mpm[1] <- "3"        # exact HPM 3;7, exact MPM 3: fit 1 hits the MPM, fit 2 the HPM, fit 3 neither
g$hpm[4] <- "1"; A <- table_agreement(g, d2)[1, ]
check("agreement when wrong: 999 agreeing fits, 995 both, 3 one, 1 neither", c(A$fits_with_HPM_equal_MPM, A$equals_both_fits, A$equals_one_fits, A$equals_neither_fits) == c(999, 995, 3, 1))
g <- F; g$hpm[1:5] <- "3"; g$mpm[6:9] <- "3"; W <- table_same_wrong(g, D); check("all 5 seeds on the same wrong answer", W$data_sets_all_5_seeds_same_wrong_answer == c(1, 0))

ref <- list(pip = c(0.9, 0.51, 0.47, 0.1), hpm = 1L, mpm = 1:2, mpm_unresolved = FALSE, log_Z = -10)
sc <- list(accuracy = list(hpm_regret = 0, mass_found = 1, hpm_score_ref = -11, mpm_score_ref = -12, exact_mpm_score_ref = -11.5))
x <- list(hpm = 1L, mpm = 1L, pip_columns = 1:4, pip_primary = c(0.9, 0.495, 0.47, 0.1), log_Z = -10 + log(1.1), log_Z_lower95 = -13, flags = list(checks_passed_final = TRUE, checks_passed_calibration = TRUE, local_limit = FALSE))
m <- measure_fit(x, ref, sc)
check("one fit: MPM wrong but within the margin, PIP error 0.015, evidence error +10%", c(m$mpm_wrong, !m$mpm_wrong_beyond, !m$hpm_wrong, abs(m$pip_max - 0.015) < 1e-12, abs(m$ev_rel - 0.1) < 1e-12, m$lower95_below, !m$flagged))
x$pip_primary[3] <- 0.51; x$mpm <- c(1L, 3L); x$flags["checks_passed_calibration"] <- list(NULL); m <- measure_fit(x, ref, sc)
check("one fit: wrong by more than the margin (0.47), missing check counts as a warning", c(m$mpm_wrong_beyond, m$flagged))
# two versions of the scripts
man <- function(...) { f <- c(JOB_FILES, "code/analysis.R"); h <- setNames(rep(strrep("a", 64), length(f)), f); u <- c(...); h[names(u)] <- u; paste0(h, "  ", f) }
hs <- function(m) digest::digest(paste(sort(m, method = "radix"), collapse = "\n"), algo = "sha256", serialize = FALSE)
m1 <- man(); m2 <- man("code/analysis.R" = strrep("b", 64)); m3 <- man("code/fit_one.R" = strrep("b", 64))
check("two versions that differ only in the analysis may be put together", length(code_problems(list(c(m1, "ff  core/x"), c(m2, "ff  core/x")), c(hs(m1), hs(m2)))) == 0)
check("  not if a job script differs, and it is named", identical(grepl("code/fit_one.R", code_problems(list(m1, m3), c(hs(m1), hs(m3)))), TRUE))
check("  also if no record names that version", grepl("code/fit_one.R", code_problems(list(m1, m3), hs(m1))))
check("  nor if the sampler differs", grepl("core/v3.R", code_problems(list(c(m1, paste0(strrep("c", 64), "  core/v3.R")), c(m2, paste0(strrep("d", 64), "  core/v3.R"))), c(hs(m1), hs(m2)))))
check("  nor without its manifest", grepl("no manifest", code_problems(list(m1), c(hs(m1), hs(m2)))))
finish()
