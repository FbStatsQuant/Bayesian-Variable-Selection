# X2 official reader: lock record (lead, 2026-11-28)

- **Official reader:** `x2_rule_v5_official.R`, sha256 `aa9ce524e8511a9866231fc82a12a51da7fc680e007300d5508cf8dc97ef37f2`, read-only.
  - Built from `designer_A/scripts/26_x2_rule_v5.R` (sha256 `fb971590012ff27a9cbebafc96b3e1bb8f65f67c06645709a4f08b51316fd775`) plus `26_fix.diff`.
  - The diff adds the §9 bootstrap and W/L by cell. It changes no gate, no decision line and no per-fit output.
- **Verification:** `VERIFY_26.md`, by an independent Sonnet verifier. The decision logic matched in 200 of 200 synthetic scenarios and on the archive dry run. The verifier did not open any fresh records.
- **Locked:** about 01:08Z (LEAD_STATE.md; file mtime of `x2_rule_v5_official.R`), before the official read.
- **Read:** 01:21Z on `perf_runs/X1/records/smcbvs`, with all four strata complete.
  - Output: `X2_RESULT_v5_fresh.txt`, sha256 `305757d2562a7945ac4663efa00d140445f5fc1d7afd0fe39ddb376b7e1e6eb4`.
  - DECISION: no rule passes; keep v3.1.1 (option 0).
