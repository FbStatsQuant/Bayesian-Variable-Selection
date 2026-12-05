# t5_fixture_test.R NEW_CORE OUT_DIR -- particle-by-particle validation of first_visit against a reference trace
# (MERGED.md §5.2 "Validation before any grid fit", second item).
#
# Fixture: n = 12, p = 30 (SMC branch; L = 4 = its minimum; K = 6, B = 3), X iid N(0,1), y = x1 + 0.8 x2 + e.
# Targets: every model of size <= 2 (466 targets), so that the fixture contains entry-state visits, visits later
# lost and rejected proposals of a target (the test asserts each exists).
# Two builds, each in its own R process:
#   trace : a copy of NEW_CORE compiled with -DT5_VISIT_TRACE (v3_visit.h records the raw state after every burn-in
#           elementary step, every model scored in a burn-in step, and every endpoint state) plus a test-only export;
#   prod  : NEW_CORE itself (the production build), same targets.
# Checks:
#   (1) first_visit (= first_round) and end_burn of the logger equal the reference recomputed in R from the raw trace,
#       for every target, island and particle;
#   (2) the trace is the engine's own path: per island and burn-in round, the number of distinct models among the N
#       particles at round end equals the engine's reported terminal_table$distinct;
#   (3) the trace build and the production build return identical fits (clock leaves aside) and identical visit logs;
#   (4) the fixture contains each required event (entry-state visit, visit later lost, rejected proposal of a target,
#       L at its minimum).
args <- commandArgs(TRUE)
code_dir <- normalizePath(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))

fixture <- function() {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(20261205)
  n <- 12; p <- 30; X <- matrix(rnorm(n * p), n, p); y <- X[, 1] + 0.8 * X[, 2] + rnorm(n)
  targets <- c(list(empty = integer(0)), setNames(lapply(1:p, function(j) j), paste0("s", 1:p)),
               unlist(lapply(1:(p - 1), function(a) lapply((a + 1):p, function(b) c(a, b))), recursive = FALSE))
  names(targets)[(p + 2):length(targets)] <- vapply(targets[(p + 2):length(targets)], function(s) paste0("d", s[1], "_", s[2]), "")
  list(X = X, y = y, seed = 4242L, targets = targets)
}

if (identical(args[1], "worker")) {                      # worker: core, mode, out
  core <- args[2]; mode <- args[3]; out <- args[4]
  fx <- fixture()
  suppressMessages(source(file.path(core, "v3.R")))
  invisible(.v3cpp$cpp_visit_config(lapply(fx$targets, as.integer)))
  fit <- v3_fit(fx$X, fx$y, fx$seed, allocation = list(mem_gb = 8, hours = 1e6))
  tr <- if (mode == "trace") .v3cpp$cpp_visit_trace_take() else NULL
  vl <- .v3cpp$cpp_visit_take()
  saveRDS(list(fit = fit, visit = vl, trace = tr), file.path(out, paste0("fixture_", mode, ".rds")))
  cat(mode, fit$status, fit$branch_run, "\n"); quit(status = 0)
}

new_core <- normalizePath(args[1]); out <- args[2]
dir.create(out, recursive = TRUE, showWarnings = FALSE); out <- normalizePath(out)
# --- the trace build: copy, define the macro, append the test-only export ---
tcore <- file.path(out, "trace_core"); unlink(tcore, recursive = TRUE); dir.create(file.path(tcore, "cpp"), recursive = TRUE)
for (f in list.files(new_core, pattern = "\\.R$")) file.copy(file.path(new_core, f), tcore)
for (f in list.files(file.path(new_core, "cpp"))) file.copy(file.path(new_core, "cpp", f), file.path(tcore, "cpp"))
cf <- file.path(tcore, "cpp", "v3_core.cpp")
writeLines(c("#define T5_VISIT_TRACE 1   // TEST BUILD (t5_fixture_test.R)", readLines(cf), "",
  "// [[Rcpp::export]]",
  "List cpp_visit_trace_take() {   // TEST BUILD ONLY",
  "  if (!g_visit_last) return List();",
  "  const std::vector<VisitTraceRec>& T = g_visit_last->trace; int n = (int)T.size();",
  "  IntegerVector isl(n), par(n), kind(n), rnd(n), pos(n); CharacterVector key(n);",
  "  for (int k = 0; k < n; ++k) { isl[k] = T[k].island; par[k] = T[k].particle; kind[k] = T[k].kind; rnd[k] = T[k].round; pos[k] = T[k].pos;",
  "    std::string s; for (size_t a = 0; a < T[k].S.size(); ++a) { if (a) s += ','; s += std::to_string(T[k].S[a] + 1); } key[k] = s; }",
  "  return List::create(_[\"island\"] = isl, _[\"particle\"] = par, _[\"kind\"] = kind, _[\"round\"] = rnd, _[\"pos\"] = pos, _[\"key\"] = key);",
  "}"), cf)
rs <- file.path(R.home("bin"), "Rscript")
for (m in c("trace", "prod")) {
  st <- system2(rs, c(shQuote(file.path(code_dir, "t5_fixture_test.R")), "worker", shQuote(if (m == "trace") tcore else new_core), m, shQuote(out)),
                stdout = file.path(out, paste0("fixture_", m, ".log")), stderr = file.path(out, paste0("fixture_", m, ".log")))
  if (st != 0) stop("worker ", m, " failed; see log")
}
source(file.path(code_dir, "t5_compare_lib.R")); source(file.path(code_dir, "t5_metrics.R"))
TR <- readRDS(file.path(out, "fixture_trace.rds")); PR <- readRDS(file.path(out, "fixture_prod.rds"))
fit <- TR$fit; vl <- TR$visit; tr <- as.data.frame(TR$trace, stringsAsFactors = FALSE)
res <- list(); add <- function(name, ok, detail = "") res[[length(res) + 1]] <<- data.frame(check = name, pass = isTRUE(ok), detail = detail)
fx <- fixture()
add("SMC branch, completed, all columns retained", fit$branch_run == "smc" && fit$status == "completed" && identical(fit$preprocessing$kept, 1:30))
L <- fit$settings$L; N <- fit$settings$N
add("L at its minimum (4)", L == 4, sprintf("L = %d, N = %d, islands = %d", L, N, length(vl$targets[[1]]$islands)))

# reference from the trace
tr$seq <- seq_len(nrow(tr))
st <- tr[tr$kind == 0, ]; ep <- tr[tr$kind == 2, ]
keys_t <- vapply(fx$targets, function(s) paste(sort(s), collapse = ","), "")
fv_mis <- 0L; eb_mis <- 0L; n_cmp <- 0L
ev_entry <- 0L; ev_lost <- 0L
last_of_round <- st[!duplicated(st[c("island", "particle", "round")], fromLast = TRUE), ]
endL <- last_of_round[last_of_round$round == L, ]
for (r in 1:4) {
  epr <- ep[ep$island == r, ]; epr <- epr[order(epr$particle), ]
  str_ <- st[st$island == r & st$key %in% keys_t, ]
  fr_tab <- aggregate(round ~ particle + key, str_, min)
  endr <- endL[endL$island == r, ]; endr <- endr[order(endr$particle), ]
  stopifnot(nrow(epr) == N, nrow(endr) == N)
  for (t in names(fx$targets)) {
    k <- keys_t[[t]]
    ref <- rep(-1L, N); x <- fr_tab[fr_tab$key == k, ]; ref[x$particle] <- x$round
    ref[epr$key == k] <- 0L
    g <- vl$targets[[t]]$islands[[r]]
    fv_mis <- fv_mis + sum(g$first_round != ref); n_cmp <- n_cmp + N
    eb_mis <- eb_mis + sum(g$end_burn != as.integer(endr$key == k))
    ev_entry <- ev_entry + sum(ref == 0L); ev_lost <- ev_lost + sum(ref >= 0L & endr$key != k)
  }
}
add("first_visit = reference, every target x island x particle", fv_mis == 0, sprintf("%d mismatches in %d comparisons", fv_mis, n_cmp))
add("end_burn = reference", eb_mis == 0, sprintf("%d mismatches", eb_mis))
add("fixture has entry-state visits", ev_entry > 0, sprintf("%d (target, particle) pairs", ev_entry))
add("fixture has visits later lost", ev_lost > 0, sprintf("%d (target, particle) pairs at a target at some point, not at it at the end of burn-in", ev_lost))
# rejected proposals: an offer of a target whose step ends with the particle elsewhere, the particle not at it before
nxt <- function(i) { j <- i + 1L; while (j <= nrow(tr) && tr$kind[j] != 0) j <- j + 1L; j }
off <- which(tr$kind == 1 & tr$key %in% keys_t); rej <- 0L
prev_state <- function(i) { j <- i - 1L; while (j >= 1 && tr$kind[j] == 1) j <- j - 1L; if (j >= 1 && tr$kind[j] %in% c(0, 2)) j else NA }
for (i in off) { j <- nxt(i); pj <- prev_state(i)
  if (j <= nrow(tr) && tr$key[j] != tr$key[i] && !is.na(pj) && tr$particle[pj] == tr$particle[j] && tr$key[pj] != tr$key[i]) rej <- rej + 1L }
add("fixture has rejected proposals of a target", rej > 0, sprintf("%d offers of a target not taken", rej))
# trace = engine path: distinct models at each burn-in round end
tt <- fit$terminal_table; tt <- tt[tt$phase == "burn_in", ]
dmis <- 0L
for (r in 1:4) for (l in 1:L) {
  d_tr <- length(unique(last_of_round$key[last_of_round$island == r & last_of_round$round == l]))
  if (d_tr != tt$distinct[tt$island == r & tt$round == l]) dmis <- dmis + 1L
}
add("trace distinct counts = engine terminal_table (burn-in)", dmis == 0, sprintf("%d of %d (island, round) mismatches", dmis, 4 * L))
# trace build vs production build
dp <- diff_paths(TR$fit, PR$fit); lr <- leaves(TR$fit)
add("trace build fit = production build fit (clock aside)", !dp$structure && all(is_clock(dp$paths, lr)), sprintf("%d leaves, %d clock differences", dp$n, length(dp$paths)))
add("trace build visit log = production build visit log", identical(TR$visit, PR$visit))
add("visit-log internal checks (production build)", length(t5_visit_checks(PR$visit)) == 0)

R <- do.call(rbind, res)
lines <- c("# T5 logger fixture: first_visit vs reference trace", "",
  sprintf("Generated %s on %s (%s). Fixture n = 12, p = 30, seed 4242, 466 targets (all models of size <= 2).",
          format(Sys.time(), tz = "UTC", usetz = TRUE), Sys.info()[["nodename"]], R.version.string), "",
  "| check | result | detail |", "|---|---|---|",
  sprintf("| %s | %s | %s |", R$check, ifelse(R$pass, "PASS", "FAIL"), R$detail), "",
  sprintf("**Overall: %s**", if (all(R$pass)) "PASS" else "FAIL"))
writeLines(lines, file.path(out, "fixture_report.md")); cat(lines, sep = "\n")
quit(status = if (all(R$pass)) 0 else 1)
