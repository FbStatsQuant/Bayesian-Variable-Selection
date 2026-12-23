# Seeds, slots, coefficients, shapes and distribution of the generator (section 3.1), with seeds outside the study.
source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), "helpers.R"))
Sys.setenv(EXACT_V311_MODE = "study")                          # only numbers are computed here, nothing is drawn
s <- slot_table(); f <- fit_table()
check("220 slots, i = 1..220 in order", identical(as.integer(s$i), 1:220))
check("i = 40 (g - 1) + 20 [p = 20] + k", s$i[s$g <= 5] == with(s[s$g <= 5, ], 40 * (g - 1) + 20 * (p == 20) + k))
check("1,000 main fits, 100 in arm T, 100 in arm P", table(f$arm)[c("main", "T", "P")] == c(1000, 100, 100))
check("sampler seed = 910000000 + 10 i + s", f$seed == 910000000 + 10 * f$i + f$s)
check("arm T uses the seed of the main fit s = 1", merge(f[f$arm == "T", ], f[f$arm == "main", ], by = c("id", "s"))[, c("seed.x", "seed.y")] |> apply(1, function(z) z[1] == z[2]))
check("data seed = 1230000000 + 100000 g + 1000 p + r", c(data_seed(3L, 18L, 21), data_seed(6L, 20L, 1)) == c(1230318021, 1230620001))
Sys.setenv(EXACT_V311_MODE = ""); check("no seeds without an explicit mode", inherits(try(data_seed(1L, 18L, 1), silent = TRUE), "try-error"))
Sys.setenv(EXACT_V311_MODE = "test"); check("test seeds are outside the study's ranges", c(data_seed(6L, 20L, 40), sampler_seed(220, 5)) < 9e8)

snr <- function(g, p, t = NA) snr_of(g, p, coefficients_of(g, p, t))
check("SNR of D1, D4, D5, arm P: 2, 0.25, 0, 10", abs(c(snr(1, 18), snr(1, 20), snr(4, 18), snr(4, 20), snr(5, 18), snr(6, 20)) - c(2, 2, 0.25, 0.25, 0, 10)) < 6e-4 * c(2, 2, 1, 1, 1, 10))
check("SNR of D2: 1.13 and 1.18", round(c(snr(2, 18), snr(2, 20)), 2) == c(1.13, 1.18))
check("positions", c(positions(18), positions(20)) == c(3, 7, 11, 15, 3, 8, 13, 18))
check("signs +,-,+,-", sign(coefficients_of(1, 20)[positions(20)]) == c(1, -1, 1, -1))
check("covariance of D2 is valid", min(eigen(sigma_of(2L, 18), only.values = TRUE)$values) > 0)

# exact draw order: X by rows, then z, then e
z <- draw_xe(2L, 18L, 12345L); set.seed(12345L); raw <- rnorm(100 * 18 + 200)
u <- matrix(raw[1:1800], 100, byrow = TRUE); x1 <- u[, 1]; x2 <- 0.5 * x1 + sqrt(0.75) * u[, 2]
check("X by rows and the recursion", identical(z$X[, 1], x1) && identical(z$X[, 2], x2))
check("near copy from z, then e", identical(z$X[, 18], 0.95 * z$X[, 11] + sqrt(1 - 0.95^2) * raw[1801:1900]) && identical(z$e, raw[1901:2000]))
check("D2 and D1 share the other columns for one seed", identical(draw_xe(1L, 18L, 12345L)$X[, 1:17], z$X[, 1:17]))
check("shapes: 100 x 20 and 16 x 20", c(dim(draw_xe(1L, 20L, 5L)$X), dim(draw_xe(6L, 20L, 5L)$X)) == c(100, 20, 16, 20))
b <- coefficients_of(1L, 18L); check("y = X beta + e", max(abs(make_y(z$X, z$e, b) - z$X %*% b - z$e)) < 1e-12)

n <- 200000; big <- draw_xe(2L, 18L, 777L, n = n)
check("empirical covariance within 0.015 of the target, near copy included", max(abs(cov(big$X) - sigma_of(2L, 18))) < 0.015)
check("correlation of the near copy 0.95", abs(cor(big$X[, 18], big$X[, 11]) - 0.95) < 0.002)
check("noise: mean 0, variance 1, independent of X", c(abs(mean(big$e)), abs(var(big$e) - 1), max(abs(cor(big$e, big$X)))) < 0.012)
b2 <- coefficients_of(2L, 18L); check("empirical SNR of D2", abs(var(drop(big$X %*% b2)) - 1.13) < 0.02)
# the job lists: every unit once
root <- tempfile(); dir.create(root)
for (w in c("gate", "main", "armT", "armP")) system2("Rscript", c(file.path(code_dir, "make_lists.R"), "--root", root, "--wave", w), stdout = FALSE)
rd <- function(kind) do.call(rbind, lapply(list.files(file.path(root, "lists"), paste0("[.]", kind, "[.]tsv$"), full.names = TRUE), read.delim, colClasses = c(arm = "character")[kind == "fit"]))
lf <- rd("fit"); ft <- fit_table(); ld <- rd("data"); lr <- rd("ref"); lg <- read.delim(file.path(root, "lists", "gate.fit.tsv"))
check("lists: all 1,200 fits once, with their seeds", nrow(lf) == 1200 && setequal(paste(lf$arm, lf$id, lf$s, lf$seed), paste(ft$arm, ft$id, ft$s, ft$seed)))
check("lists: all 220 data sets once", sum(ld$k_to - ld$k_from + 1) == 220 && setequal(lr$id, slot_table()$id) && nrow(lr) == 220)
check("gate: 50 main fits, 2 of arm T (D1 and D3 at p = 20), 5 of arm P, all slot 1", all(table(lg$arm)[c("main", "T", "P")] == c(50, 2, 5)) && setequal(lg$id[lg$arm == "T"], c("test_g1_p20_k01", "test_g3_p20_k01")) && all(endsWith(lg$id, "k01")))
finish()
