#!/usr/bin/env Rscript
# scoreboard.R -- HQ standing SCOREBOARD for SMC-PERF candidates against frozen SMC-BVS v3.1.1.
# Read-only on all record directories, settings tables, and archived reports.
#
# Usage:
#   OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 nice -n 19 Rscript scoreboard.R \
#     --base-dir DIR [options]
#
# Candidate types:
#   (i) Selection rule(s) on the same records (default when --cand-dir is omitted):
#         --rules R1,R2             Subset of {R0, R1, R2}
#                                     R0 = selected (frozen v3.1.1 MPM, baseline)
#                                     R1 = extra$hpm (HPM)
#                                     R2 = extra$mpm_list (list-PIP MPM)
#   (ii) Separate candidate records directory (e.g. C1 engine arm):
#         --cand-dir DIR            Candidate records dir (<setting>/rep_RRR.{json,rds} or smcbvs/...)
#         --cand-name NAME          Label for candidate (default: basename of --cand-dir)
#         --cand-rule R0|R1|R2      Selection rule to read from --cand-dir (default: R0)
#         --missing-equals-base     Use baseline record for fits missing from --cand-dir ONLY when
#                                   the candidate provably equals the baseline there (default: FALSE;
#                                   otherwise missing fits are excluded from paired set and listed)
#         --strict-md5 / --no-strict-md5
#                                   Exclude paired fits with differing data_md5 (default: TRUE for --cand-dir)
#
# Scope / filters:
#   --base-dir DIR                  Baseline records dir (required)
#   --base-rule R0|R1|R2            Baseline rule (default: R0)
#   --settings SPEC                 Comma-separated setting IDs and/or presets:
#                                     all, feasible, S2_nu6+S1_strong, S1_strong, S2_nu6, S2_nu352,
#                                     S2_feasible, X1a, X1b, X1ab, X1c, X1abc, X1d, X1abcd
#   --reps SPEC                     Rep filter, e.g. "141-160" or "1-100" or "1-10,25"
#   --tasks PATHS                   Comma-separated task TSV(s) with columns setting_id, rep
#   --settings-tsv PATH             settings.tsv path
#
# Runtime / billing / ASI archive:
#   --sacct PATHS                   Comma-separated sacct TSV file(s) or directory of *.tsv
#                                   (CPUTimeRAW / 3600). If omitted: 2 * sum(wall_sec_harness)/3600 ("est").
#   --s1-asi-paired PATH            Archived S1_comparison_final_paired.tsv
#   --s1-asi-records PATH           Archived S1_comparison_final_records.tsv (optional, for paired W/T/L vs ASI)
#   --arch-smcbvs-dir DIR           Archived campaign smcbvs records dir (reps 1-100) for implied S1 gap
#   --no-arch-asi                   Skip reading archived smcbvs records for implied S1 gap
#
# Outputs:
#   --out-dir DIR                   Output directory (writes <prefix>.md, <prefix>.tsv, <prefix>_headline.txt,
#                                   and <prefix>_missing.tsv if any fits are missing/excluded)
#   --out-md PATH                   Explicit path for markdown report
#   --out-tsv PATH                  Explicit path for TSV report
#   --prefix NAME                   File prefix inside --out-dir (default: "scoreboard")
#   --cores N                       Parallel workers via mclapply (default: 4, max: 8)
#   --quiet                         Print only HQ SCOREBOARD one-liner(s) to stdout

suppressPackageStartupMessages({
  library(jsonlite)
  library(parallel)
})

t_start <- proc.time()[["elapsed"]]
snap_utc <- format(Sys.time(), "%Y-%m-%d %H:%M:%S UTC", tz = "UTC")

ENG_DEFAULT <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
SETTINGS_DEFAULT <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv"

## ---- CLI parsing --------------------------------------------------------------------------------------------
opt <- list(
  base_dir        = NA_character_,
  base_rule       = "R0",
  rules           = NA_character_,
  cand_dir        = NA_character_,
  cand_name       = NA_character_,
  cand_rule       = "R0",
  missing_equals_base = FALSE,
  strict_md5      = TRUE,
  settings        = NA_character_,
  reps            = NA_character_,
  tasks           = NA_character_,
  settings_tsv    = SETTINGS_DEFAULT,
  sacct           = NA_character_,
  s1_asi_paired   = file.path(ENG_DEFAULT, "reports/S1S2/S1_comparison_final_paired.tsv"),
  s1_asi_records  = file.path(ENG_DEFAULT, "reports/S1S2/S1_comparison_final_records.tsv"),
  arch_smcbvs_dir = file.path(ENG_DEFAULT, "runs/S1S2/smcbvs"),
  no_arch_asi     = FALSE,
  out_dir         = NA_character_,
  out_md          = NA_character_,
  out_tsv         = NA_character_,
  prefix          = "scoreboard",
  cores           = 4L,
  quiet           = FALSE
)

args <- commandArgs(TRUE)
i <- 1L
bool_flags <- c("missing_equals_base", "strict_md5", "no_arch_asi", "quiet")
while (i <= length(args)) {
  k <- args[i]
  if (k %in% c("-h", "--help")) {
    self <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
    if (length(self) == 1 && file.exists(self)) {
      lines <- readLines(self, n = 60)
      cat(lines[grepl("^#", lines)], sep = "\n")
    }
    quit(status = 0)
  }
  if (k == "--missing-equals-base") { opt$missing_equals_base <- TRUE; i <- i + 1L; next }
  if (k == "--no-missing-equals-base") { opt$missing_equals_base <- FALSE; i <- i + 1L; next }
  if (k == "--strict-md5") { opt$strict_md5 <- TRUE; i <- i + 1L; next }
  if (k == "--no-strict-md5") { opt$strict_md5 <- FALSE; i <- i + 1L; next }
  if (k == "--no-arch-asi") { opt$no_arch_asi <- TRUE; i <- i + 1L; next }
  if (k == "--quiet") { opt$quiet <- TRUE; i <- i + 1L; next }
  if (grepl("=", k, fixed = TRUE)) {
    key <- sub("=.*", "", k)
    val <- sub("^[^=]*=", "", k)
    i <- i + 1L
  } else {
    key <- k
    if (i + 1L > length(args)) stop("Missing value for argument: ", k)
    val <- args[i + 1L]
    i <- i + 2L
  }
  key <- gsub("-", "_", sub("^--", "", key))
  if (!key %in% names(opt) || key %in% bool_flags) stop("Unknown or malformed argument: ", k)
  opt[[key]] <- val
}

if (is.na(opt$base_dir) || !nzchar(opt$base_dir)) {
  stop("Required argument --base-dir DIR is missing. Run with --help for usage.")
}
opt$cores <- max(1L, min(8L, as.integer(opt$cores)))
valid_rules <- c("R0", "R1", "R2")
opt$base_rule <- toupper(opt$base_rule)
opt$cand_rule <- toupper(opt$cand_rule)
if (!opt$base_rule %in% valid_rules) stop("Invalid --base-rule: ", opt$base_rule)
if (!opt$cand_rule %in% valid_rules) stop("Invalid --cand-rule: ", opt$cand_rule)

is_dir_cand <- !is.na(opt$cand_dir) && nzchar(opt$cand_dir)
if (is_dir_cand) {
  if (!is.na(opt$rules) && nzchar(opt$rules)) {
    stop("Cannot combine --cand-dir with --rules; use --cand-rule to pick a rule inside --cand-dir.")
  }
  cand_name <- if (!is.na(opt$cand_name) && nzchar(opt$cand_name)) opt$cand_name else basename(normalizePath(opt$cand_dir, mustWork = FALSE))
  cand_specs <- list(list(name = cand_name, type = "dir", rule = opt$cand_rule))
} else {
  if (opt$missing_equals_base) warning("--missing-equals-base has no effect for rule candidates on the same records.")
  rlist <- if (is.na(opt$rules) || !nzchar(opt$rules)) c("R1", "R2") else toupper(trimws(strsplit(opt$rules, ",")[[1]]))
  rlist <- rlist[nzchar(rlist)]
  if (!length(rlist) || !all(rlist %in% valid_rules)) stop("Invalid --rules (expected subset of R0,R1,R2): ", opt$rules)
  cand_specs <- lapply(rlist, function(r) list(name = r, type = "rule", rule = r))
}

## ---- helpers ------------------------------------------------------------------------------------------------
resolve_records_dir <- function(d, label = "records") {
  if (!dir.exists(d)) stop(label, " directory does not exist: ", d)
  has_settings <- function(p) {
    if (!dir.exists(p)) return(FALSE)
    subs <- list.dirs(p, full.names = FALSE, recursive = FALSE)
    any(grepl("^S[12]_[0-9]+$", subs))
  }
  candidates <- c(d, file.path(d, "smcbvs"), file.path(d, "records", "smcbvs"), file.path(d, "records"))
  for (p in candidates) {
    if (has_settings(p)) return(normalizePath(p))
  }
  stop("No S1_*/S2_* setting directories found under ", label, " dir: ", d)
}

parse_reps <- function(x) {
  x <- gsub("[[:space:]]", "", as.character(x))
  toks <- strsplit(x, ",")[[1]]
  out <- unlist(lapply(toks, function(t) {
    b <- as.integer(strsplit(t, "-")[[1]])
    if (length(b) == 1L) b else if (length(b) == 2L && !anyNA(b) && b[1] <= b[2]) seq(b[1], b[2]) else stop("Bad --reps token: ", t)
  }))
  sort(unique(out))
}

format_ranges <- function(v, sep_dash = "\u2013") {
  v <- sort(unique(as.integer(v[!is.na(v)])))
  if (!length(v)) return("none")
  grp <- cumsum(c(1L, diff(v) != 1L))
  parts <- tapply(v, grp, function(g) if (length(g) > 1L) paste0(g[1], sep_dash, g[length(g)]) else as.character(g[1]))
  paste(parts, collapse = ",")
}

parse_settings_spec <- function(spec, st) {
  toks <- trimws(strsplit(spec, ",")[[1]])
  toks <- toks[nzchar(toks)]
  x1a <- c("S2_010", "S2_020", "S2_030", "S2_040", "S2_050", "S2_060", "S1_03", "S1_04", "S1_11", "S1_12")
  x1b <- c("S2_070", "S2_080", "S2_090", "S2_100", "S2_110", "S2_120")
  x1c <- st$setting_id[st$suite == 2 & !is.na(st$nu) & abs(st$nu - 3.52) < 1e-6]
  x1d <- c("S2_006", "S2_056")
  presets <- list(
    all               = st$setting_id,
    feasible          = st$setting_id[(st$suite == 1 & !is.na(st$snr) & st$snr >= 2) | (st$suite == 2 & !is.na(st$nu) & st$nu >= 3.5)],
    `S2_nu6+S1_strong`= st$setting_id[(st$suite == 1 & !is.na(st$snr) & st$snr >= 2) | (st$suite == 2 & !is.na(st$nu) & abs(st$nu - 6) < 1e-6)],
    S1_strong         = st$setting_id[st$suite == 1 & !is.na(st$snr) & st$snr >= 2],
    S2_nu6            = st$setting_id[st$suite == 2 & !is.na(st$nu) & abs(st$nu - 6) < 1e-6],
    S2_nu352          = x1c,
    S2_feasible       = st$setting_id[st$suite == 2 & !is.na(st$nu) & st$nu >= 3.5],
    X1a               = x1a,
    X1b               = x1b,
    X1ab              = c(x1a, x1b),
    X1c               = x1c,
    X1abc             = c(x1a, x1b, x1c),
    X1d               = x1d,
    X1abcd            = c(x1a, x1b, x1c, x1d)
  )
  out <- character(0)
  for (tk in toks) {
    if (tk %in% names(presets)) {
      out <- c(out, presets[[tk]])
    } else if (tk %in% st$setting_id) {
      out <- c(out, tk)
    } else {
      stop("Unknown setting ID or preset in --settings: ", tk)
    }
  }
  unique(out)
}

discover_fits <- function(rec_dir) {
  sdirs <- sort(list.dirs(rec_dir, full.names = FALSE, recursive = FALSE))
  sdirs <- sdirs[grepl("^S[12]_[0-9]+$", sdirs)]
  if (!length(sdirs)) return(data.frame(setting_id = character(0), rep = integer(0), stringsAsFactors = FALSE))
  rows <- lapply(sdirs, function(s) {
    fs <- list.files(file.path(rec_dir, s), pattern = "^rep_[0-9]+\\.(rds|json)$")
    if (!length(fs)) return(NULL)
    reps <- sort(unique(as.integer(sub("^rep_([0-9]+)\\.(rds|json)$", "\\1", fs))))
    data.frame(setting_id = s, rep = reps, stringsAsFactors = FALSE)
  })
  res <- do.call(rbind, rows)
  if (is.null(res)) data.frame(setting_id = character(0), rep = integer(0), stringsAsFactors = FALSE) else res
}

ivec <- function(x) {
  if (is.null(x) || length(x) == 0L) return(integer(0))
  v <- suppressWarnings(as.integer(unlist(x)))
  unique(v[!is.na(v)])
}

fmt_hm <- function(s) {
  if (is.na(s) || !is.finite(s)) return("n/a")
  if (s < 60) sprintf("%.0f s", s)
  else if (s < 3600) sprintf("%.1f min", s / 60)
  else sprintf("%.2f h", s / 3600)
}

fmt_p <- function(p) {
  if (is.na(p)) return("n/a")
  if (p < 1e-4) sprintf("%.2e", p)
  else if (p < 0.001) sprintf("%.4f", p)
  else sprintf("%.3f", p)
}

fmt_signed <- function(x, d = 3) {
  if (is.na(x)) return("n/a")
  sprintf(paste0("%+.", d, "f"), x)
}

fmt_num <- function(x, d = 3) {
  if (is.na(x)) return("n/a")
  sprintf(paste0("%.", d, "f"), x)
}

md_table <- function(df) {
  c(
    paste0("| ", paste(names(df), collapse = " | "), " |"),
    paste0("|", paste(rep("---", ncol(df)), collapse = "|"), "|"),
    apply(df, 1, function(r) paste0("| ", paste(r, collapse = " | "), " |"))
  )
}

## ---- record reader ------------------------------------------------------------------------------------------
read_one_fit <- function(rec_dir, setting_id, rep, s0_spec, rules_needed) {
  stem <- file.path(rec_dir, setting_id, sprintf("rep_%03d", rep))
  rds_f <- paste0(stem, ".rds")
  json_f <- paste0(stem, ".json")
  has_rds <- file.exists(rds_f)
  has_json <- file.exists(json_f)

  base_row <- list(
    setting_id = setting_id, rep = as.integer(rep), exists = FALSE,
    status = NA_character_, ok = FALSE, failed = FALSE,
    data_md5 = NA_character_, wall_sec_harness = NA_real_, s0 = as.integer(s0_spec)
  )
  for (r in rules_needed) {
    base_row[[paste0("tp_", r)]] <- NA_integer_
    base_row[[paste0("fp_", r)]] <- NA_integer_
    base_row[[paste0("fn_", r)]] <- NA_integer_
    base_row[[paste0("exact_", r)]] <- NA
    base_row[[paste0("ham_", r)]] <- NA_integer_
  }
  if (!has_rds && !has_json) return(as.data.frame(base_row, stringsAsFactors = FALSE))

  base_row$exists <- TRUE
  rec <- NULL
  from_rds <- FALSE
  if (has_rds) {
    rec <- tryCatch(readRDS(rds_f), error = function(e) NULL)
    if (!is.null(rec)) from_rds <- TRUE
  }
  if (is.null(rec) && has_json) {
    rec <- tryCatch(fromJSON(json_f, simplifyVector = FALSE), error = function(e) NULL)
  }
  if (is.null(rec)) {
    base_row$status <- "failed: unreadable record"
    base_row$failed <- TRUE
    for (r in rules_needed) {
      base_row[[paste0("tp_", r)]] <- 0L
      base_row[[paste0("fp_", r)]] <- 0L
      base_row[[paste0("fn_", r)]] <- as.integer(s0_spec)
      base_row[[paste0("exact_", r)]] <- FALSE
      base_row[[paste0("ham_", r)]] <- as.integer(s0_spec)
    }
    return(as.data.frame(base_row, stringsAsFactors = FALSE))
  }

  st_val <- if (!is.null(rec$status) && length(rec$status) >= 1L) as.character(rec$status[[1]]) else "failed: missing status"
  base_row$status <- st_val
  if (!is.null(rec$data_md5) && length(rec$data_md5) == 1L && !is.na(rec$data_md5)) {
    base_row$data_md5 <- as.character(rec$data_md5)
  }
  if (!is.null(rec$wall_sec_harness) && length(rec$wall_sec_harness) == 1L) {
    base_row$wall_sec_harness <- suppressWarnings(as.numeric(rec$wall_sec_harness))
  }

  is_ok <- identical(st_val, "ok")
  if (!is_ok) {
    base_row$ok <- FALSE
    base_row$failed <- TRUE
    for (r in rules_needed) {
      base_row[[paste0("tp_", r)]] <- 0L
      base_row[[paste0("fp_", r)]] <- 0L
      base_row[[paste0("fn_", r)]] <- as.integer(s0_spec)
      base_row[[paste0("exact_", r)]] <- FALSE
      base_row[[paste0("ham_", r)]] <- as.integer(s0_spec)
    }
    return(as.data.frame(base_row, stringsAsFactors = FALSE))
  }

  base_row$ok <- TRUE
  base_row$failed <- FALSE
  S0 <- ivec(rec$support)
  if (!length(S0)) stop("Record ", stem, " has status ok but empty support.")
  base_row$s0 <- length(S0)

  extract_rule <- function(r) {
    if (r == "R0") {
      if (!is.null(rec$selected)) return(ivec(rec$selected))
      if (!is.null(rec$pip)) return(which(as.numeric(rec$pip) > 0.5))
      return(integer(0))
    }
    if (r == "R1") {
      if (from_rds && is.list(rec$extra) && "hpm" %in% names(rec$extra)) return(ivec(rec$extra$hpm))
      if (is.list(rec$summary) && "hpm" %in% names(rec$summary)) return(ivec(rec$summary$hpm))
      stop("Record ", stem, " lacks extra$hpm / summary$hpm required for rule R1.")
    }
    if (r == "R2") {
      if (from_rds && is.list(rec$extra) && "mpm_list" %in% names(rec$extra)) return(ivec(rec$extra$mpm_list))
      stop("Record ", stem, " lacks rds extra$mpm_list required for rule R2.")
    }
    stop("Unknown rule: ", r)
  }

  for (r in rules_needed) {
    sel <- extract_rule(r)
    tp <- length(intersect(sel, S0))
    fp <- length(setdiff(sel, S0))
    fn <- length(S0) - tp
    base_row[[paste0("tp_", r)]] <- as.integer(tp)
    base_row[[paste0("fp_", r)]] <- as.integer(fp)
    base_row[[paste0("fn_", r)]] <- as.integer(fn)
    base_row[[paste0("exact_", r)]] <- (fp == 0L && fn == 0L)
    base_row[[paste0("ham_", r)]] <- as.integer(fp + fn)
  }
  as.data.frame(base_row, stringsAsFactors = FALSE)
}

read_fit_table <- function(rec_dir, universe, s0_map, rules_needed, cores) {
  if (!nrow(universe)) return(data.frame())
  idx <- seq_len(nrow(universe))
  worker <- function(j) read_one_fit(rec_dir, universe$setting_id[j], universe$rep[j], s0_map[[universe$setting_id[j]]], rules_needed)
  res <- if (cores > 1L && length(idx) > 20L) mclapply(idx, worker, mc.cores = cores) else lapply(idx, worker)
  bad <- vapply(res, function(x) inherits(x, "try-error") || is.null(x), logical(1))
  if (any(bad)) stop("Error reading record(s) in ", rec_dir, ": ", paste(head(as.character(res[bad]), 3), collapse = "; "))
  do.call(rbind, res)
}

## ---- sacct reader -------------------------------------------------------------------------------------------
read_sacct_billed <- function(sacct_arg) {
  if (is.na(sacct_arg) || !nzchar(sacct_arg)) return(NULL)
  parts <- trimws(strsplit(sacct_arg, ",")[[1]])
  parts <- parts[nzchar(parts)]
  files <- character(0)
  for (p in parts) {
    if (dir.exists(p)) {
      files <- c(files, sort(Sys.glob(file.path(p, "*.tsv"))))
    } else if (file.exists(p)) {
      files <- c(files, p)
    } else {
      g <- sort(Sys.glob(p))
      if (!length(g)) stop("--sacct path not found: ", p)
      files <- c(files, g)
    }
  }
  files <- unique(files)
  if (!length(files)) stop("No sacct .tsv files found for --sacct: ", sacct_arg)
  total_sec <- 0
  total_rows <- 0L
  for (f in files) {
    d <- read.delim(f, stringsAsFactors = FALSE)
    if (!"CPUTimeRAW" %in% names(d)) stop("sacct TSV missing CPUTimeRAW column: ", f)
    vals <- suppressWarnings(as.numeric(d$CPUTimeRAW))
    if (anyNA(vals)) warning("Non-numeric CPUTimeRAW entries ignored in ", f, ": ", sum(is.na(vals)))
    total_sec <- total_sec + sum(vals, na.rm = TRUE)
    total_rows <- total_rows + sum(!is.na(vals))
  }
  list(billed_cpu_h = total_sec / 3600, n_tasks = total_rows, files = files)
}

## ---- archived S1 gap to ASI ---------------------------------------------------------------------------------
read_archived_s1_asi <- function(paired_path, records_path) {
  if (is.na(paired_path) || !file.exists(paired_path)) return(NULL)
  p <- read.delim(paired_path, stringsAsFactors = FALSE)
  sub <- p[p$scope == "pooled_SNR" & p$group %in% c("SNR = 2", "SNR = 3") & p$method == "asi", ]
  if (nrow(sub) != 2L) stop("Expected SNR = 2 and SNR = 3 ASI rows in ", paired_path)
  overall <- p[p$scope == "all" & p$method == "asi", ]
  res <- list(
    n_snr23        = sum(sub$n_shared),
    base_exact     = sum(sub$smcbvs_exact),
    asi_exact      = sum(sub$other_exact),
    base_gap       = sum(sub$smcbvs_exact) - sum(sub$other_exact),
    base_vs_asi_W  = sum(sub$exact_wins),
    base_vs_asi_T  = sum(sub$exact_ties),
    base_vs_asi_L  = sum(sub$exact_losses),
    overall_n      = if (nrow(overall) == 1L) overall$n_shared else NA_integer_,
    overall_base   = if (nrow(overall) == 1L) overall$smcbvs_exact else NA_integer_,
    overall_asi    = if (nrow(overall) == 1L) overall$other_exact else NA_integer_,
    asi_exact_map  = NULL
  )
  if (!is.na(records_path) && file.exists(records_path)) {
    rr <- read.delim(records_path, stringsAsFactors = FALSE)
    ra <- rr[rr$method == "asi" & rr$setting_id %in% c("S1_03", "S1_04", "S1_07", "S1_08", "S1_11", "S1_12", "S1_15", "S1_16"), ]
    if (nrow(ra) == res$n_snr23) {
      res$asi_exact_map <- setNames(as.logical(ra$exact), paste(ra$setting_id, ra$rep))
    }
  }
  res
}

## ---- load settings & universe -------------------------------------------------------------------------------
st <- read.delim(opt$settings_tsv, stringsAsFactors = FALSE)
st$setting_id <- as.character(st$setting_id)
s0_map <- setNames(as.integer(st$s0), st$setting_id)
st_meta <- st[, c("setting_id", "suite", "n", "p", "s0", "rho", "snr", "nu", "beta_type")]

base_dir <- resolve_records_dir(opt$base_dir, "base")
cand_dir <- if (is_dir_cand) resolve_records_dir(opt$cand_dir, "cand") else NA_character_

base_disc <- discover_fits(base_dir)
cand_disc <- if (is_dir_cand) discover_fits(cand_dir) else data.frame(setting_id = character(0), rep = integer(0), stringsAsFactors = FALSE)

if (!is.na(opt$tasks) && nzchar(opt$tasks)) {
  tfiles <- trimws(strsplit(opt$tasks, ",")[[1]])
  tfiles <- tfiles[nzchar(tfiles)]
  tlist <- lapply(tfiles, function(f) {
    d <- read.delim(f, stringsAsFactors = FALSE)
    if (!all(c("setting_id", "rep") %in% names(d))) stop("Tasks TSV missing setting_id/rep columns: ", f)
    data.frame(setting_id = as.character(d$setting_id), rep = as.integer(d$rep), stringsAsFactors = FALSE)
  })
  universe <- unique(do.call(rbind, tlist))
} else {
  universe <- unique(rbind(base_disc, cand_disc))
}

if (!is.na(opt$settings) && nzchar(opt$settings)) {
  keep_s <- parse_settings_spec(opt$settings, st)
  universe <- universe[universe$setting_id %in% keep_s, , drop = FALSE]
}
if (!is.na(opt$reps) && nzchar(opt$reps)) {
  keep_r <- parse_reps(opt$reps)
  universe <- universe[universe$rep %in% keep_r, , drop = FALSE]
}
unknown_s <- setdiff(unique(universe$setting_id), st$setting_id)
if (length(unknown_s)) stop("Settings not found in settings.tsv: ", paste(unknown_s, collapse = ", "))
if (!nrow(universe)) stop("No fits remain after filtering.")
universe <- universe[order(match(universe$setting_id, st$setting_id), universe$rep), , drop = FALSE]
rownames(universe) <- NULL

## ---- read records -------------------------------------------------------------------------------------------
if (is_dir_cand) {
  base_rules_needed <- unique(c(opt$base_rule, if (opt$missing_equals_base) opt$cand_rule else character(0)))
  cand_rules_needed <- opt$cand_rule
} else {
  base_rules_needed <- unique(c(opt$base_rule, vapply(cand_specs, `[[`, "", "rule")))
  cand_rules_needed <- character(0)
}

B <- read_fit_table(base_dir, universe, s0_map, base_rules_needed, opt$cores)
C <- if (is_dir_cand) read_fit_table(cand_dir, universe, s0_map, cand_rules_needed, opt$cores) else NULL

sacct_info <- read_sacct_billed(opt$sacct)
arch_asi <- read_archived_s1_asi(opt$s1_asi_paired, opt$s1_asi_records)

## ---- helper: archived S1 implied gap for rule candidates ----------------------------------------------------
arch_s1_settings <- st$setting_id[st$suite == 1 & !is.na(st$snr) & st$snr >= 2]
arch_s1_cache <- NULL

get_arch_s1_table <- function(rules_req) {
  if (opt$no_arch_asi || is.null(arch_asi)) return(NULL)
  # Reuse B directly if base_dir IS the archived dir and already contains all 800 S1 SNR>=2 reps 1-100 with all rules_req
  arch_dir_norm <- tryCatch(resolve_records_dir(opt$arch_smcbvs_dir, "arch_smcbvs"), error = function(e) NA_character_)
  if (is.na(arch_dir_norm)) return(NULL)
  b_s1 <- B[B$exists & B$setting_id %in% arch_s1_settings & B$rep %in% 1:100, , drop = FALSE]
  if (identical(base_dir, arch_dir_norm) && nrow(b_s1) == 800L && all(paste0("exact_", rules_req) %in% names(b_s1))) {
    return(b_s1)
  }
  if (is.null(arch_s1_cache) || !all(paste0("exact_", rules_req) %in% names(arch_s1_cache))) {
    u_arch <- expand.grid(rep = 1:100, setting_id = arch_s1_settings, stringsAsFactors = FALSE)[, c("setting_id", "rep")]
    arch_s1_cache <<- read_fit_table(arch_dir_norm, u_arch, s0_map, unique(c("R0", rules_req)), opt$cores)
  }
  arch_s1_cache
}

## ---- stratum definitions ------------------------------------------------------------------------------------
STRATA <- list(
  list(name = "S1 SNR>=2",  label = "S1 SNR\u22652",  fn = function(d) d$suite == 1 & !is.na(d$snr) & d$snr >= 2),
  list(name = "S2 nu>=3.52",label = "S2 \u03bd\u22653.52", fn = function(d) d$suite == 2 & !is.na(d$nu) & d$nu >= 3.5),
  list(name = "S2 nu=6",    label = "S2 \u03bd=6",    fn = function(d) d$suite == 2 & !is.na(d$nu) & abs(d$nu - 6) < 1e-6),
  list(name = "S2 nu=3.52", label = "S2 \u03bd=3.52", fn = function(d) d$suite == 2 & !is.na(d$nu) & abs(d$nu - 3.52) < 1e-6),
  list(name = "S1 SNR<=1",  label = "S1 SNR\u22641",  fn = function(d) d$suite == 1 & !is.na(d$snr) & d$snr <= 1),
  list(name = "S2 nu<=2.07",label = "S2 \u03bd\u22642.07", fn = function(d) d$suite == 2 & !is.na(d$nu) & d$nu < 3.5),
  list(name = "feasible",   label = "Feasible (S1 SNR\u22652 + S2 \u03bd\u22653.52)",
       fn = function(d) (d$suite == 1 & !is.na(d$snr) & d$snr >= 2) | (d$suite == 2 & !is.na(d$nu) & d$nu >= 3.5)),
  list(name = "all_paired", label = "All paired",     fn = function(d) rep(TRUE, nrow(d)))
)

summarise_slice <- function(df) {
  n <- nrow(df)
  if (n == 0L) {
    return(data.frame(
      n_paired = 0L, n_inherited_base = 0L, n_failed_cand = 0L, n_failed_base = 0L,
      exact_cand = 0L, exact_base = 0L, exact_diff = 0L,
      exact_rate_cand = NA_real_, exact_rate_base = NA_real_,
      exact_W = 0L, exact_T = 0L, exact_L = 0L,
      mcnemar_p_twosided = NA_real_, mcnemar_p_onesided_gt = NA_real_,
      mean_hamming_cand = NA_real_, mean_hamming_base = NA_real_,
      mean_hamming_diff = NA_real_, sd_hamming_diff = NA_real_,
      hamming_W = 0L, hamming_T = 0L, hamming_L = 0L,
      mean_TP_cand = NA_real_, mean_TP_base = NA_real_,
      mean_FP_cand = NA_real_, mean_FP_base = NA_real_,
      wall_med_s_cand = NA_real_, wall_q90_s_cand = NA_real_,
      wall_med_s_base = NA_real_, wall_q90_s_base = NA_real_,
      stringsAsFactors = FALSE
    ))
  }
  W <- sum(df$exact_cand & !df$exact_base)
  L <- sum(!df$exact_cand & df$exact_base)
  T_cnt <- n - W - L
  p2 <- if (W + L > 0L) binom.test(W, W + L, p = 0.5, alternative = "two.sided")$p.value else 1.0
  p1 <- if (W + L > 0L) binom.test(W, W + L, p = 0.5, alternative = "greater")$p.value else 1.0
  dh <- df$ham_cand - df$ham_base
  hw <- sum(df$ham_cand < df$ham_base)
  hl <- sum(df$ham_cand > df$ham_base)
  wc <- df$wall_cand[!is.na(df$wall_cand)]
  wb <- df$wall_base[!is.na(df$wall_base)]
  data.frame(
    n_paired = as.integer(n),
    n_inherited_base = as.integer(sum(df$inherited)),
    n_failed_cand = as.integer(sum(df$failed_cand)),
    n_failed_base = as.integer(sum(df$failed_base)),
    exact_cand = as.integer(sum(df$exact_cand)),
    exact_base = as.integer(sum(df$exact_base)),
    exact_diff = as.integer(sum(df$exact_cand) - sum(df$exact_base)),
    exact_rate_cand = mean(df$exact_cand),
    exact_rate_base = mean(df$exact_base),
    exact_W = as.integer(W),
    exact_T = as.integer(T_cnt),
    exact_L = as.integer(L),
    mcnemar_p_twosided = p2,
    mcnemar_p_onesided_gt = p1,
    mean_hamming_cand = mean(df$ham_cand),
    mean_hamming_base = mean(df$ham_base),
    mean_hamming_diff = mean(dh),
    sd_hamming_diff = if (n > 1L) sd(dh) else NA_real_,
    hamming_W = as.integer(hw),
    hamming_T = as.integer(n - hw - hl),
    hamming_L = as.integer(hl),
    mean_TP_cand = mean(df$tp_cand),
    mean_TP_base = mean(df$tp_base),
    mean_FP_cand = mean(df$fp_cand),
    mean_FP_base = mean(df$fp_base),
    wall_med_s_cand = if (length(wc)) median(wc) else NA_real_,
    wall_q90_s_cand = if (length(wc)) unname(quantile(wc, 0.90)) else NA_real_,
    wall_med_s_base = if (length(wb)) median(wb) else NA_real_,
    wall_q90_s_base = if (length(wb)) unname(quantile(wb, 0.90)) else NA_real_,
    stringsAsFactors = FALSE
  )
}

## ---- evaluate each candidate --------------------------------------------------------------------------------
all_tsv_rows <- list()
all_missing_rows <- list()
headlines <- character(0)
md_sections <- list()

base_label <- sprintf("v3.1.1 (%s)", opt$base_rule)
if (!is_dir_cand) {
  arch_s1_tbl <- get_arch_s1_table(vapply(cand_specs, `[[`, "", "rule"))
} else {
  arch_s1_tbl <- NULL
}

for (cs in cand_specs) {
  cname <- cs$name
  ctype <- cs$type
  crule <- cs$rule

  # Build paired & missing tables for this candidate
  n_u <- nrow(universe)
  paired_flag <- rep(FALSE, n_u)
  inherited_flag <- rep(FALSE, n_u)
  miss_reason <- rep("", n_u)

  # Arrays for candidate & baseline
  exact_b <- B[[paste0("exact_", opt$base_rule)]]
  ham_b   <- B[[paste0("ham_", opt$base_rule)]]
  tp_b    <- B[[paste0("tp_", opt$base_rule)]]
  fp_b    <- B[[paste0("fp_", opt$base_rule)]]
  fail_b  <- B$failed
  wall_b  <- B$wall_sec_harness

  if (ctype == "rule") {
    paired_flag <- B$exists
    miss_reason[!B$exists] <- "missing in base"
    exact_c <- B[[paste0("exact_", crule)]]
    ham_c   <- B[[paste0("ham_", crule)]]
    tp_c    <- B[[paste0("tp_", crule)]]
    fp_c    <- B[[paste0("fp_", crule)]]
    fail_c  <- B$failed
    wall_c  <- B$wall_sec_harness
  } else {
    exact_c <- C[[paste0("exact_", crule)]]
    ham_c   <- C[[paste0("ham_", crule)]]
    tp_c    <- C[[paste0("tp_", crule)]]
    fp_c    <- C[[paste0("fp_", crule)]]
    fail_c  <- C$failed
    wall_c  <- C$wall_sec_harness

    both <- B$exists & C$exists
    md5_diff <- both & B$ok & C$ok & !is.na(B$data_md5) & !is.na(C$data_md5) & (B$data_md5 != C$data_md5)

    paired_flag[both & !(opt$strict_md5 & md5_diff)] <- TRUE
    miss_reason[both & opt$strict_md5 & md5_diff] <- "data_md5 mismatch"
    if (any(md5_diff) && !opt$strict_md5) {
      warning(sprintf("%s: %d paired fits have data_md5 mismatch (admitted via --no-strict-md5).", cname, sum(md5_diff)))
    }

    only_b <- B$exists & !C$exists
    if (opt$missing_equals_base) {
      paired_flag[only_b] <- TRUE
      inherited_flag[only_b] <- TRUE
      exact_c[only_b] <- B[[paste0("exact_", crule)]][only_b]
      ham_c[only_b]   <- B[[paste0("ham_", crule)]][only_b]
      tp_c[only_b]    <- B[[paste0("tp_", crule)]][only_b]
      fp_c[only_b]    <- B[[paste0("fp_", crule)]][only_b]
      fail_c[only_b]  <- B$failed[only_b]
      wall_c[only_b]  <- B$wall_sec_harness[only_b]
    } else {
      miss_reason[only_b] <- "missing in cand"
    }

    only_c <- !B$exists & C$exists
    miss_reason[only_c] <- "missing in base"
    neither <- !B$exists & !C$exists
    miss_reason[neither] <- "missing in base and cand"
  }

  D_all <- data.frame(
    setting_id = universe$setting_id, rep = universe$rep,
    paired = paired_flag, inherited = inherited_flag, miss_reason = miss_reason,
    exact_cand = exact_c, exact_base = exact_b,
    ham_cand = ham_c, ham_base = ham_b,
    tp_cand = tp_c, tp_base = tp_b, fp_cand = fp_c, fp_base = fp_b,
    failed_cand = fail_c, failed_base = fail_b,
    wall_cand = wall_c, wall_base = wall_b,
    stringsAsFactors = FALSE
  )
  D_all <- merge(D_all, st_meta, by = "setting_id", sort = FALSE)
  D_all <- D_all[order(match(D_all$setting_id, st$setting_id), D_all$rep), , drop = FALSE]

  P <- D_all[D_all$paired, , drop = FALSE]
  M <- D_all[!D_all$paired, c("setting_id", "rep", "miss_reason"), drop = FALSE]
  if (nrow(M)) {
    M$candidate <- cname
    all_missing_rows[[length(all_missing_rows) + 1L]] <- M[, c("candidate", "setting_id", "rep", "miss_reason")]
  }

  reps_str_ascii <- format_ranges(P$rep, sep_dash = "-")
  reps_str_disp  <- format_ranges(P$rep, sep_dash = "\u2013")

  # p=5000 wall time
  P5000 <- P[!is.na(P$p) & P$p == 5000L, , drop = FALSE]
  if (ctype == "rule") {
    p5000_str <- "n/a, post-processing"
    p5000_med_c <- NA_real_; p5000_q90_c <- NA_real_
    p5000_med_b <- NA_real_; p5000_q90_b <- NA_real_
  } else if (nrow(P5000) == 0L || all(is.na(P5000$wall_cand))) {
    p5000_str <- "n/a, no p=5000 fit"
    p5000_med_c <- NA_real_; p5000_q90_c <- NA_real_
    p5000_med_b <- NA_real_; p5000_q90_b <- NA_real_
  } else {
    p5000_med_c <- median(P5000$wall_cand, na.rm = TRUE)
    p5000_q90_c <- unname(quantile(P5000$wall_cand, 0.90, na.rm = TRUE))
    p5000_med_b <- median(P5000$wall_base, na.rm = TRUE)
    p5000_q90_b <- unname(quantile(P5000$wall_base, 0.90, na.rm = TRUE))
    p5000_str <- sprintf("%s/%s vs %s/%s (n=%d)", fmt_hm(p5000_med_c), fmt_hm(p5000_q90_c),
                         fmt_hm(p5000_med_b), fmt_hm(p5000_q90_b), nrow(P5000))
  }

  # Billed CPU-h
  base_billed_est <- 2 * sum(P$wall_base, na.rm = TRUE) / 3600
  cand_run_billed_est <- 2 * sum(P$wall_cand[!P$inherited], na.rm = TRUE) / 3600
  if (!is.null(sacct_info)) {
    billed_source <- "sacct"
    billed_cand <- sacct_info$billed_cpu_h
    billed_base <- if (ctype == "rule") sacct_info$billed_cpu_h else base_billed_est
    billed_str <- if (ctype == "rule") {
      sprintf("%.1f CPU-h (sacct; 0 extra, post-proc)", billed_cand)
    } else {
      sprintf("%.1f CPU-h (sacct, %d tasks)", billed_cand, sacct_info$n_tasks)
    }
  } else {
    billed_source <- "est"
    billed_cand <- if (ctype == "rule") base_billed_est else cand_run_billed_est
    billed_base <- base_billed_est
    billed_str <- if (ctype == "rule") {
      sprintf("%.1f CPU-h est (arm; 0 extra, post-proc)", billed_cand)
    } else if (any(P$inherited)) {
      sprintf("%.1f CPU-h est (cand runs; base %.1f est)", billed_cand, billed_base)
    } else {
      sprintf("%.1f CPU-h est (base %.1f est)", billed_cand, billed_base)
    }
  }

  # Archived S1 gap to ASI (reps 1-100, S1 SNR>=2)
  arch_base_exact <- if (!is.null(arch_asi)) arch_asi$base_exact else NA_integer_
  arch_asi_exact  <- if (!is.null(arch_asi)) arch_asi$asi_exact  else NA_integer_
  arch_n          <- if (!is.null(arch_asi)) arch_asi$n_snr23    else NA_integer_
  arch_base_gap   <- if (!is.null(arch_asi)) arch_asi$base_gap   else NA_integer_
  arch_cand_exact <- NA_integer_
  arch_cand_gap   <- NA_integer_
  arch_cand_wtl   <- NA_character_

  if (!is.null(arch_asi)) {
    if (ctype == "rule" && !is.null(arch_s1_tbl) && nrow(arch_s1_tbl) == arch_n) {
      ex_vec <- arch_s1_tbl[[paste0("exact_", crule)]]
      arch_cand_exact <- as.integer(sum(ex_vec))
      arch_cand_gap   <- as.integer(arch_cand_exact - arch_asi_exact)
      if (!is.null(arch_asi$asi_exact_map)) {
        k <- paste(arch_s1_tbl$setting_id, arch_s1_tbl$rep)
        asi_ex <- unname(arch_asi$asi_exact_map[k])
        if (!anyNA(asi_ex)) {
          w_a <- sum(ex_vec & !asi_ex); l_a <- sum(!ex_vec & asi_ex); t_a <- length(ex_vec) - w_a - l_a
          arch_cand_wtl <- sprintf("%d/%d/%d", w_a, t_a, l_a)
        }
      }
    } else if (ctype == "dir") {
      # Only compute candidate archived gap if P itself covers all 800 archived S1 SNR>=2 reps 1-100
      p_arch_s1 <- P[P$setting_id %in% arch_s1_settings & P$rep %in% 1:100, , drop = FALSE]
      if (nrow(p_arch_s1) == arch_n) {
        arch_cand_exact <- as.integer(sum(p_arch_s1$exact_cand))
        arch_cand_gap   <- as.integer(arch_cand_exact - arch_asi_exact)
      }
    }
  }

  if (is.null(arch_asi)) {
    asi_str <- "n/a (S1_comparison_final_paired.tsv not found)"
  } else if (!is.na(arch_cand_gap)) {
    asi_str <- sprintf("archived reps 1\u2013100 S1 SNR\u22652: v3.1.1 %+d (%d vs %d/%d), %s implied %+d (%d/%d)",
                       arch_base_gap, arch_base_exact, arch_asi_exact, arch_n,
                       cname, arch_cand_gap, arch_cand_exact, arch_n)
  } else {
    asi_str <- sprintf("archived reps 1\u2013100 S1 SNR\u22652: v3.1.1 %+d (%d vs %d/%d), %s implied n/a (not run on archived reps 1\u2013100)",
                       arch_base_gap, arch_base_exact, arch_asi_exact, arch_n, cname)
  }

  # Summarise strata
  stratum_summaries <- list()
  for (Sdef in STRATA) {
    sub_P <- P[Sdef$fn(P), , drop = FALSE]
    sub_M <- M[M$setting_id %in% st_meta$setting_id[Sdef$fn(st_meta)], , drop = FALSE]
    sm <- summarise_slice(sub_P)
    sm$n_missing <- nrow(sub_M)
    stratum_summaries[[Sdef$name]] <- sm

    row <- cbind(
      data.frame(
        candidate = cname, candidate_type = ctype, baseline = base_label,
        scope = "stratum", group = Sdef$name,
        suite = NA_integer_, n = NA_integer_, p = NA_integer_, s0 = NA_integer_,
        rho = NA_real_, snr = NA_real_, nu = NA_real_, beta_type = NA_character_,
        reps_range = reps_str_ascii,
        stringsAsFactors = FALSE
      ),
      sm[, c("n_paired", "n_inherited_base", "n_missing", "n_failed_cand", "n_failed_base",
             "exact_cand", "exact_base", "exact_diff", "exact_rate_cand", "exact_rate_base",
             "exact_W", "exact_T", "exact_L", "mcnemar_p_twosided", "mcnemar_p_onesided_gt",
             "mean_hamming_cand", "mean_hamming_base", "mean_hamming_diff", "sd_hamming_diff",
             "hamming_W", "hamming_T", "hamming_L",
             "mean_TP_cand", "mean_TP_base", "mean_FP_cand", "mean_FP_base",
             "wall_med_s_cand", "wall_q90_s_cand", "wall_med_s_base", "wall_q90_s_base")],
      data.frame(
        p5000_wall_med_s_cand = p5000_med_c, p5000_wall_q90_s_cand = p5000_q90_c,
        p5000_wall_med_s_base = p5000_med_b, p5000_wall_q90_s_base = p5000_q90_b,
        billed_cpu_h_cand = billed_cand, billed_cpu_h_base = billed_base, billed_source = billed_source,
        arch_s1_snr2_base_exact = arch_base_exact, arch_s1_snr2_asi_exact = arch_asi_exact,
        arch_s1_snr2_n = arch_n, arch_s1_snr2_base_gap = arch_base_gap,
        arch_s1_snr2_cand_exact = arch_cand_exact, arch_s1_snr2_cand_gap = arch_cand_gap,
        stringsAsFactors = FALSE
      )
    )
    all_tsv_rows[[length(all_tsv_rows) + 1L]] <- row
  }

  # Summarise by setting
  present_settings <- st$setting_id[st$setting_id %in% unique(D_all$setting_id)]
  setting_rows_list <- list()
  for (sid in present_settings) {
    sub_P <- P[P$setting_id == sid, , drop = FALSE]
    sub_M <- M[M$setting_id == sid, , drop = FALSE]
    sm <- summarise_slice(sub_P)
    sm$n_missing <- nrow(sub_M)
    meta <- st_meta[st_meta$setting_id == sid, , drop = FALSE]
    row <- cbind(
      data.frame(
        candidate = cname, candidate_type = ctype, baseline = base_label,
        scope = "setting", group = sid,
        suite = as.integer(meta$suite), n = as.integer(meta$n), p = as.integer(meta$p), s0 = as.integer(meta$s0),
        rho = as.numeric(meta$rho), snr = as.numeric(meta$snr), nu = as.numeric(meta$nu),
        beta_type = as.character(meta$beta_type),
        reps_range = format_ranges(sub_P$rep, sep_dash = "-"),
        stringsAsFactors = FALSE
      ),
      sm[, c("n_paired", "n_inherited_base", "n_missing", "n_failed_cand", "n_failed_base",
             "exact_cand", "exact_base", "exact_diff", "exact_rate_cand", "exact_rate_base",
             "exact_W", "exact_T", "exact_L", "mcnemar_p_twosided", "mcnemar_p_onesided_gt",
             "mean_hamming_cand", "mean_hamming_base", "mean_hamming_diff", "sd_hamming_diff",
             "hamming_W", "hamming_T", "hamming_L",
             "mean_TP_cand", "mean_TP_base", "mean_FP_cand", "mean_FP_base",
             "wall_med_s_cand", "wall_q90_s_cand", "wall_med_s_base", "wall_q90_s_base")],
      data.frame(
        p5000_wall_med_s_cand = NA_real_, p5000_wall_q90_s_cand = NA_real_,
        p5000_wall_med_s_base = NA_real_, p5000_wall_q90_s_base = NA_real_,
        billed_cpu_h_cand = NA_real_, billed_cpu_h_base = NA_real_, billed_source = billed_source,
        arch_s1_snr2_base_exact = NA_integer_, arch_s1_snr2_asi_exact = NA_integer_,
        arch_s1_snr2_n = NA_integer_, arch_s1_snr2_base_gap = NA_integer_,
        arch_s1_snr2_cand_exact = NA_integer_, arch_s1_snr2_cand_gap = NA_integer_,
        stringsAsFactors = FALSE
      )
    )
    all_tsv_rows[[length(all_tsv_rows) + 1L]] <- row
    setting_rows_list[[length(setting_rows_list) + 1L]] <- row
  }

  # HQ standing one-line SCOREBOARD
  s1s <- stratum_summaries[["S1 SNR>=2"]]
  s2s <- stratum_summaries[["S2 nu>=3.52"]]
  alls <- stratum_summaries[["all_paired"]]

  fit_note <- sprintf("reps %s, %d fits", reps_str_disp, alls$n_paired)
  if (nrow(M) > 0L) fit_note <- paste0(fit_note, sprintf(", %d missing", nrow(M)))
  if (alls$n_inherited_base > 0L) fit_note <- paste0(fit_note, sprintf(", %d eq-base", alls$n_inherited_base))

  s1_part <- if (s1s$n_paired > 0L) {
    sprintf("S1 SNR\u22652 exact %d/%d vs %d/%d (%d/%d/%d, p=%s)",
            s1s$exact_cand, s1s$n_paired, s1s$exact_base, s1s$n_paired,
            s1s$exact_W, s1s$exact_T, s1s$exact_L, fmt_p(s1s$mcnemar_p_twosided))
  } else {
    "S1 SNR\u22652 exact 0/0 (n/a)"
  }
  s2_part <- if (s2s$n_paired > 0L) {
    sprintf("S2 \u03bd\u22653.52 exact %d/%d vs %d/%d (%d/%d/%d, p=%s)",
            s2s$exact_cand, s2s$n_paired, s2s$exact_base, s2s$n_paired,
            s2s$exact_W, s2s$exact_T, s2s$exact_L, fmt_p(s2s$mcnemar_p_twosided))
  } else {
    "S2 \u03bd\u22653.52 exact 0/0 (n/a)"
  }
  ham_part <- sprintf("mean Hamming %s vs %s (%s)",
                      fmt_num(alls$mean_hamming_cand, 3), fmt_num(alls$mean_hamming_base, 3),
                      fmt_signed(alls$mean_hamming_diff, 3))

  headline <- sprintf("SCOREBOARD %s vs v3.1.1 (%s): %s; %s; %s; p=5000 wall med/q90 %s; billed %s; S1 gap to ASI %s",
                      cname, fit_note, s1_part, s2_part, ham_part, p5000_str, billed_str, asi_str)
  headlines <- c(headlines, headline)

  # Build markdown section for this candidate
  tab_rows <- list()
  for (Sdef in STRATA) {
    sm <- stratum_summaries[[Sdef$name]]
    if (sm$n_paired == 0L) next
    tab_rows[[length(tab_rows) + 1L]] <- data.frame(
      Stratum = Sdef$label,
      `N paired` = sm$n_paired,
      `Exact (cand vs base)` = sprintf("%d/%d vs %d/%d", sm$exact_cand, sm$n_paired, sm$exact_base, sm$n_paired),
      `dExact` = sprintf("%+d", sm$exact_diff),
      `W/T/L` = sprintf("%d/%d/%d", sm$exact_W, sm$exact_T, sm$exact_L),
      `McNemar p (2s)` = fmt_p(sm$mcnemar_p_twosided),
      `Mean Hamming (cand vs base)` = sprintf("%s vs %s", fmt_num(sm$mean_hamming_cand, 3), fmt_num(sm$mean_hamming_base, 3)),
      `dHamming (SD)` = sprintf("%s (%s)", fmt_signed(sm$mean_hamming_diff, 3), fmt_num(sm$sd_hamming_diff, 2)),
      check.names = FALSE, stringsAsFactors = FALSE
    )
  }
  tab_df <- do.call(rbind, tab_rows)

  sec <- c(
    sprintf("## Candidate: %s vs %s (%s)", cname, base_label, if (ctype == "rule") paste("selection rule", crule) else paste("records dir:", cand_dir)),
    "",
    paste0("`", headline, "`"),
    "",
    md_table(tab_df),
    "",
    sprintf("- **Failed fits (counted as empty selection):** cand %d, base %d.", alls$n_failed_cand, alls$n_failed_base),
    sprintf("- **p=5000 wall per fit (med / q90):** %s.", p5000_str),
    sprintf("- **Billed CPU-h:** %s.", billed_str),
    sprintf("- **S1 gap to ASI (archived reps 1\u2013100, S1 SNR\u22652):** v3.1.1 %d/%d vs ASI %d/%d (gap %+d; W/T/L %d/%d/%d)%s.",
            arch_base_exact, arch_n, arch_asi_exact, arch_n, arch_base_gap,
            if (!is.null(arch_asi)) arch_asi$base_vs_asi_W else NA_integer_,
            if (!is.null(arch_asi)) arch_asi$base_vs_asi_T else NA_integer_,
            if (!is.null(arch_asi)) arch_asi$base_vs_asi_L else NA_integer_,
            if (!is.na(arch_cand_gap)) {
              sprintf("; **%s implied:** %d/%d vs ASI %d/%d (gap %+d%s)",
                      cname, arch_cand_exact, arch_n, arch_asi_exact, arch_n, arch_cand_gap,
                      if (!is.na(arch_cand_wtl)) paste0("; W/T/L ", arch_cand_wtl) else "")
            } else {
              sprintf("; %s implied: n/a (not run on archived reps 1\u2013100)", cname)
            })
  )

  if (alls$n_inherited_base > 0L) {
    sec <- c(sec, sprintf("- **Inherited from baseline (`--missing-equals-base`):** %d fits.", alls$n_inherited_base))
  }
  if (nrow(M) > 0L) {
    m_agg <- aggregate(rep ~ setting_id + miss_reason, M, function(x) format_ranges(x, sep_dash = "\u2013"))
    m_agg <- m_agg[order(match(m_agg$setting_id, st$setting_id), m_agg$miss_reason), ]
    names(m_agg) <- c("Setting", "Reason", "Reps")
    sec <- c(sec, sprintf("- **Missing / excluded from paired set:** %d fits:", nrow(M)), "", md_table(m_agg))
  } else {
    sec <- c(sec, "- **Missing / excluded from paired set:** 0 fits.")
  }

  # Include per-setting table in markdown when compact (<= 32 settings)
  if (length(setting_rows_list) <= 32L && length(setting_rows_list) > 0L) {
    sd_df <- do.call(rbind, setting_rows_list)
    sd_md <- data.frame(
      Setting = sd_df$group,
      n = sd_df$n, p = sd_df$p,
      `SNR/nu` = ifelse(sd_df$suite == 1, paste0("SNR=", sd_df$snr), paste0("nu=", sd_df$nu)),
      N = sd_df$n_paired,
      `Exact (c vs b)` = sprintf("%d vs %d", sd_df$exact_cand, sd_df$exact_base),
      `W/T/L` = sprintf("%d/%d/%d", sd_df$exact_W, sd_df$exact_T, sd_df$exact_L),
      `McNemar p` = vapply(sd_df$mcnemar_p_twosided, fmt_p, ""),
      `Ham (c vs b, d)` = sprintf("%s vs %s (%s)",
                                  vapply(sd_df$mean_hamming_cand, fmt_num, "", d = 3),
                                  vapply(sd_df$mean_hamming_base, fmt_num, "", d = 3),
                                  vapply(sd_df$mean_hamming_diff, fmt_signed, "", d = 3)),
      check.names = FALSE, stringsAsFactors = FALSE
    )
    sec <- c(sec, "", "### By setting (paired fits)", "", md_table(sd_md))
  } else if (length(setting_rows_list) > 32L) {
    sec <- c(sec, "", sprintf("_Per-setting breakdown (%d settings) written to TSV._", length(setting_rows_list)))
  }

  md_sections[[length(md_sections) + 1L]] <- paste(sec, collapse = "\n")
}

## ---- assemble and write outputs -----------------------------------------------------------------------------
tsv_df <- do.call(rbind, all_tsv_rows)
missing_df <- if (length(all_missing_rows)) do.call(rbind, all_missing_rows) else
  data.frame(candidate = character(0), setting_id = character(0), rep = integer(0), miss_reason = character(0), stringsAsFactors = FALSE)

md_lines <- c(
  "# SMC-PERF Standing SCOREBOARD",
  "",
  sprintf("- **Built:** %s (%.1f s)", snap_utc, proc.time()[["elapsed"]] - t_start),
  sprintf("- **Baseline dir:** `%s` (rule `%s`)", base_dir, opt$base_rule),
  if (is_dir_cand) sprintf("- **Candidate dir:** `%s` (rule `%s`, `--missing-equals-base=%s`, `--strict-md5=%s`)",
                           cand_dir, opt$cand_rule, opt$missing_equals_base, opt$strict_md5) else
    sprintf("- **Candidate rules:** %s (same records)", paste(vapply(cand_specs, `[[`, "", "name"), collapse = ", ")),
  sprintf("- **Scope:** %d settings, %d target fits in universe", length(unique(universe$setting_id)), nrow(universe)),
  "",
  "## HQ One-Line SCOREBOARD",
  "",
  "```",
  headlines,
  "```",
  "",
  unlist(lapply(md_sections, function(s) c(s, "")))
)

out_md <- opt$out_md
out_tsv <- opt$out_tsv
out_hl <- NA_character_
out_miss <- NA_character_

if (!is.na(opt$out_dir) && nzchar(opt$out_dir)) {
  dir.create(opt$out_dir, recursive = TRUE, showWarnings = FALSE)
  if (is.na(out_md) || !nzchar(out_md)) out_md <- file.path(opt$out_dir, paste0(opt$prefix, ".md"))
  if (is.na(out_tsv) || !nzchar(out_tsv)) out_tsv <- file.path(opt$out_dir, paste0(opt$prefix, ".tsv"))
  out_hl <- file.path(opt$out_dir, paste0(opt$prefix, "_headline.txt"))
  if (nrow(missing_df) > 0L) out_miss <- file.path(opt$out_dir, paste0(opt$prefix, "_missing.tsv"))
}

if (!is.na(out_md) && nzchar(out_md)) {
  dir.create(dirname(out_md), recursive = TRUE, showWarnings = FALSE)
  writeLines(md_lines, out_md)
}
if (!is.na(out_tsv) && nzchar(out_tsv)) {
  dir.create(dirname(out_tsv), recursive = TRUE, showWarnings = FALSE)
  write.table(tsv_df, out_tsv, sep = "\t", quote = FALSE, row.names = FALSE, na = "NA")
}
if (!is.na(out_hl) && nzchar(out_hl)) {
  writeLines(headlines, out_hl)
}
if (!is.na(out_miss) && nzchar(out_miss)) {
  write.table(missing_df, out_miss, sep = "\t", quote = FALSE, row.names = FALSE, na = "NA")
}

cat(headlines, sep = "\n")
if (!opt$quiet) {
  cat("\n")
  cat(md_lines, sep = "\n")
}
