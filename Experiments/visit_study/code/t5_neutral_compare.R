# t5_neutral_compare.R OUT_DIR CASE [CASE ...] -- output-neutrality verdict for the T5 visit logging.
# Compares the complete v3_fit objects of ref, ref2 (unmodified core), off and on (instrumented core) leaf by leaf with
# identical() (bit-exact doubles, same names, types, attributes, lengths and order). Only CLOCK leaves are projected:
# numeric leaves whose path matches CLOCK_RE (measured seconds, peak memory, runtime-guard elapsed times). Structure is
# never projected. PASS for a case iff
#   (1) ref vs ref2 differ only in clock leaves (otherwise the platform is not deterministic and the case is VOID);
#   (2) ref vs off, ref vs on and off vs on differ only in clock leaves;
#   (3) the instrumented runs carry no extra field (the visit log is outside the fit);
#   (4) mode on returned a visit log iff the SMC final run started, and the log passes t5_visit_checks().
# Writes OUT_DIR/neutrality_report.md and neutrality_leaves.tsv.
args <- commandArgs(TRUE); out <- args[1]; cases <- args[-1]
code_dir <- normalizePath(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
source(file.path(code_dir, "t5_metrics.R"))

source(file.path(code_dir, "t5_compare_lib.R"))

rep_lines <- c("# T5 visit logging: output-neutrality test", "",
               sprintf("Generated %s on %s (%s).", format(Sys.time(), tz = "UTC", usetz = TRUE), Sys.info()[["nodename"]], R.version.string), "",
               sprintf("Clock projection regex (numeric leaves only): `%s`", CLOCK_RE), "",
               "| case | status | branch | leaves | ref vs ref2 | ref vs off | ref vs on | off vs on | clock leaves projected | visit log | log checks | verdict |",
               "|---|---|---|---|---|---|---|---|---|---|---|---|")
tsv <- list(); all_pass <- TRUE
for (c in cases) {
  R <- lapply(c(ref = "ref", ref2 = "ref2", off = "off", on = "on"), function(m) readRDS(file.path(out, sprintf("%s__%s.rds", c, m))))
  lref <- leaves(R$ref$fit)
  cmp <- list(ref_ref2 = diff_paths(R$ref$fit, R$ref2$fit), ref_off = diff_paths(R$ref$fit, R$off$fit),
              ref_on = diff_paths(R$ref$fit, R$on$fit), off_on = diff_paths(R$off$fit, R$on$fit))
  fmt <- function(x) if (x$structure) "STRUCTURE" else { nc <- sum(!is_clock(x$paths, lref)); sprintf("%d clock / %d other", sum(is_clock(x$paths, lref)), nc) }
  ok_one <- function(x) !x$structure && all(is_clock(x$paths, lref))
  clock_union <- unique(unlist(lapply(cmp, `[[`, "paths")))
  smc_final <- !is.null(R$on$fit$stage_record) && length(R$on$fit$stage_record) > 0
  vl <- R$on$visit
  log_ok <- if (smc_final) !is.null(vl) && length(t5_visit_checks(vl)) == 0 else is.null(vl)
  void <- !ok_one(cmp$ref_ref2)
  pass <- !void && ok_one(cmp$ref_off) && ok_one(cmp$ref_on) && ok_one(cmp$off_on) && is.null(R$off$visit) && log_ok
  all_pass <- all_pass && pass
  rep_lines <- c(rep_lines, sprintf("| %s | %s | %s | %d | %s | %s | %s | %s | %d | %s | %s | %s |", c, R$ref$fit$status,
    R$ref$fit$branch_run %||% "-", length(lref), fmt(cmp$ref_ref2), fmt(cmp$ref_off), fmt(cmp$ref_on), fmt(cmp$off_on),
    length(clock_union), if (is.null(vl)) "none" else "present", if (smc_final) (if (log_ok) "clean" else "FAIL") else "n/a",
    if (void) "VOID" else if (pass) "PASS" else "FAIL"))
  for (k in names(cmp)) if (length(cmp[[k]]$paths)) tsv[[length(tsv) + 1]] <- data.frame(case = c, comparison = k, path = cmp[[k]]$paths,
    clock = if (cmp[[k]]$structure) FALSE else is_clock(cmp[[k]]$paths, lref), stringsAsFactors = FALSE)
  if (!is.null(vl)) {
    for (t in names(vl$targets)) {
      tg <- vl$targets[[t]]
      if (!tg$representable) { rep_lines <- c(rep_lines, sprintf("|  | target %s not representable: %s |||||||||||", t, tg$reason)); next }
      s <- t5_visit_summary(vl, t)
      rep_lines <- c(rep_lines, sprintf("|  | target `%s` {%s}: b = %.4f, endpoint %.4f, end-burn %.4f, measured occ %.4f, ancestral %.4f, offers %s/%s/%s |||||||||||",
        t, paste(tg$model, collapse = ","), s$b, s$ep, s$A, s$occ_meas, s$anc, s$offers_bridge, s$offers_burn, s$offers_measured))
    }
  }
  rep_lines <- c(rep_lines, sprintf("|  | seconds: ref %.0f, ref2 %.0f, off %.0f, on %.0f |||||||||||", R$ref$seconds, R$ref2$seconds, R$off$seconds, R$on$seconds))
}
rep_lines <- c(rep_lines, "", sprintf("**Overall: %s**", if (all_pass) "PASS (every engine output bit-identical with logging on, off and the unmodified engine, clock leaves aside)" else "NOT PASSED"))
writeLines(rep_lines, file.path(out, "neutrality_report.md"))
if (length(tsv)) utils::write.table(do.call(rbind, tsv), file.path(out, "neutrality_leaves.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
cat(rep_lines, sep = "\n")
quit(status = if (all_pass) 0 else 1)
