# selfcheck_mc_v3.R -- START-MASS self-check, route C: frequency of S0 and of the start mode in N iid draws from the
# engine's own pi_0 sampler (v3_start_draw -> cpp_start_draw -> draw_pi0, v3_start.h:158-176), vs exp(log pi0) from
# v3_start_logmass (route A). Same data path as start_mass_v3.R. usage: Rscript selfcheck_mc_v3.R S1_03 1 N out.json
args <- commandArgs(TRUE); sid <- args[1]; rep <- as.integer(args[2]); N <- as.integer(args[3]); out <- args[4]
SM <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/start_mass"; CORE <- file.path(SM, "src_7100bb3b/Scripts/SMC_BVS/core")
HARN <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"; `%||%` <- function(a, b) if (is.null(a)) b else a
Sys.setenv(PKG_CPPFLAGS = paste0("-I", file.path(CORE, "cpp")), R_MAKEVARS_USER = file.path(CORE, "cpp", "Makevars.v3"))
.v3cpp <- new.env(parent = globalenv())
Rcpp::sourceCpp(file.path(SM, "drv_v3", "start_mass_v3.cpp"), env = .v3cpp, cacheDir = file.path(SM, "drv_v3", ".cache"))
for (f in c("v3_preprocess.R", "v3_setup.R")) source(file.path(CORE, f)); source(file.path(HARN, "harness", "generate.R"))
st <- read_settings(file.path(HARN, "specs", "settings.tsv")); d <- gen_data(st[st$setting_id == sid, ], rep)
pre <- v3_preprocess(d$X, d$y, dup_components = FALSE); ctx <- v3_context(pre$X, pre$y, orig = pre$kept, return_gram = FALSE)
setup <- v3_setup(ctx); S0 <- d$support; md <- .v3cpp$sm_start_mode(setup$start, TRUE)
keys <- v3_start_draw(setup$start, N, list(seed = 20261201, stream = 200), as_key = TRUE)
k0 <- paste(S0, collapse = ","); km <- paste(md$S, collapse = ",")
c0 <- sum(keys == k0); cm <- sum(keys == km)
p0 <- exp(v3_start_logmass(setup$start, S0)); pm <- exp(v3_start_logmass(setup$start, md$S))
z <- function(c, p) (c - N * p) / sqrt(N * p * (1 - p))
res <- list(setting_id = sid, rep = rep, N = N, seed = 20261201, stream = 200,
  S0 = list(count = c0, expected = N * p0, pi0_routeA = p0, z = z(c0, p0)),
  mode = list(S = md$S, count = cm, expected = N * pm, pi0_routeA = pm, z = z(cm, pm)),
  top_draw = names(sort(table(keys), decreasing = TRUE))[1:3], top_counts = as.integer(sort(table(keys), decreasing = TRUE)[1:3]))
jsonlite::write_json(res, out, auto_unbox = TRUE, digits = NA, pretty = TRUE); print(str(res))
