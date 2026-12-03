# Owls `_local/engineering` text records (v3 transition, copied 2026-12-03)

The text records (reports, notes, indexes, manifests, logs) and small scripts from Owls
`/home/fb31/Bayesian-Variable-Selection/_local/engineering/` that were not already in git. Paths are relative to that folder.
`SHA256SUMS.txt` holds each file's sha256, which equals the Owls file's sha256.

- Key reports:
  - `reports/P1M_1M/`: LADDER_RESULTS, SNR3_REPORT, PROPOSAL_1M_S1, ADVISER_A/B, PIHAT_CHECK, ISLAND16_CHECK, WRITING_ANSWERS_v1/v2, TIMING, TGATE/LOWESS checks.
  - `reports/START_MASS_2026-12-01.md`, `reports/THM5_DIAG_E1E2.md`, `reports/THM5_DIAG_HELD_QUOTES.md`.
  - `reports/S1S2/`: the S1/S2 final comparisons, SMC-PERF (`perf/`), TH-CHECKS (`theory_checks/`), hygiene passes.
  - `records/p1m_s1/LABEL_AUDIT_20261201.md` and the 1M record notes (DGP_NOTE, CORRECTION_pi) come from the data copy (see below).
- The full copy, including data (`.tsv`, `.rds`, `.bin`, `.json`), `envs/`, `Rlib/`, `ext/` and `records/`, is in the git-ignored desktop
  `_local/engineering/owls_import_20261203/` (tar files plus per-file sha256 manifests made on Owls, each member re-hashed:
  0 mismatches). It never goes into this public repo.
- Left out: build trees, caches, working copies of the frozen core, and `crews/reorg_nots_20261125/dc/reorg_dc/dc_check.txt` (2.2 MB; it is in the tar).
