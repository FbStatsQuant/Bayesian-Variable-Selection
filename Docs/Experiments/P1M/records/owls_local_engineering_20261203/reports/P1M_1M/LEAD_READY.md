# P1M 1M lead: readiness note (2026-11-30; IDLE, planning only; local, not in git)
**OWNER RULE (binding):** Every 1M fit (the SNR ladder and the later 20-seed study) runs on NOTS, never on Owls. Owls may only stage or verify data, and hold copies.
Sources read only: POLICIES.md @ 8a14bff2; worktree exp/P1M Docs/Experiments/P1M (HANDOFF_V2, ENGINEERING_SPEC,
results/gc1m/{GC_1M_BLOCK_SUMMARY, GC_P_READBACK, GC_D_READBACK, wave_check_W1/W2}, NOTS_FACTS, LEDGER);
`git log origin/exp/P1M-engine`; Experiments/S1S2/{specs/SPEC.md, harness/generate.R}.

## Engine state
- Frozen 1M engine = F2: tag `p1m-freeze-F2` = e993ece2 = HEAD of origin/exp/P1M-engine (2026-11-19, PR #88 V-N);
  freeze manifest CAMPAIGN_FREEZE.md (PR #83). Arm: N 2,500, R' 16, refine_m 1, I_max 0; NOTS SPR build only
  (no verified Owls build). Core frozen separately at ext/smcbvs_core@7100bb3b.
- Last validated scale: p = 10^6, S0 = 5 (engine designs AR / ADJ-OPP, rho 0.6). GC block: 7 fits (n 200 x6, n 1,000 x1),
  HPM = MPM = S0 in 7/7, no E-flags; stopped after W2 (H-53). Read-backs GC_P (pilot, identity PASS) and GC_D.
- Measured cost per 1M fit (Slurm-billed core-h, already = 2 x thread-h per NOTS_FACTS): n 200: 345.6-482.4;
  n 1,000: 389.3. Wall 79-210 min (incl. queue gaps; D had a 105-min setup + TIMEOUT/resume).
- Known limits: (1) 26-53 % of billed island core-h is pre-engine I/O wait (verify_inputs whole-file hash, ~21 GB per
  island, 61 GB per merge, NFS contention); fixes on file, none adopted (stagger, %8 throttle, node-local staging);
  (2) K2 clauses must move to engine `seconds.total`, monitor "other islands" logic broken under stagger (H-55);
  (3) low_empirical_ESS seen at N 2,500 (D: 0.093 N, 1 of 320 island-stages; 8/225 records historically, 0/48 at N >= 1e4);
  (4) ADJ-OPP r01 sigma-hat 0.87; AR r04 C2 gap passed by 0.0001; (5) merge peak RSS 75 GiB of 80G (pilot, n 200).
- Engine generator (`engine_v4/include/v4/gen.h`) has designs IND/AR/BLK/ADJ-OPP with S0 = 5 at spread positions and
  beta = a(1,-0.8,0.9,-0.7,0.6). It has NO S1 (Griffin) design: 10 truths at columns 1..10, SNR-scaled beta.
## S1 DGP / SNR definition (where it lives)
- Experiments/S1S2/specs/SPEC.md §2 (S1 = Griffin, Latuszynski & Steel 2021 Sec 4.1) and harness/generate.R
  (gen_beta, gen_data; bit-identical to the authors' lrrsg()). Diagnostics: SPEC.md §10, harness/diagnostics.R.
- y = X beta* + e, e ~ N(0, I) (sigma^2 = 1); X rows N(0, Sigma), Sigma_jk = 0.6^|j-k| (AR(1) recursion);
  beta* = SNR sqrt(log p / n) (2,-3,2,2,-3,3,-2,3,-2,3,0,...); success = MPM (PIP > 0.5) == {1..10} exactly.
  At n 500, p 1e6: sqrt(log p / n) = 0.1662, so |beta| = SNR x {0.332, 0.499}.
## Open questions (for the proposal) — see ADVISOR_INPUT.md: "Fable advisor input (HQ, 2026-11-30; recommendations, not approved)"
1. Data path: add an S1 design to a verified COPY of gen.cpp (new design, no inference change), or write data.bin from
   the R generator (X = 4 GB at n 500)? Either needs a ruling that it is not an engine edit; identity test vs generate.R.
2. SNR ladder values above 3 (S1 grid is 0.5/1/2/3): start at 3, or add an easier rung (e.g. 4-6) first? Stop rule?
3. Arm: F2 as frozen (N 2,500, R' 16) or V-N N > 2,500 (PR #88)? S1 used arm T; no T at 1M (cost), so F2 is the object.
4. Cost at n 500 and 10 truths: no 1M pilot at n 500; interpolate n 200/1,000 (~350-480 billed) + margin, or 1 sized setup?
5. Adopt an I/O fix (throttle / staging) before the ladder? Which K2 kill lines (engine-time basis, H-55)?
6. Budget: envelope 28.3k, closed ~6,042 (LEDGER 11-21); confirm the 1M ladder's cap and whether it sits in that envelope.
7. Diagnostics: which SPEC §10 fields map onto F2 sidecars (sigma-hat, failure_type needs a scorer; min_ess_over_N exists).
## Staffing when "go" comes
- Proposal: me. Council: Opus 5.5 + Sol 6.2 children (Neon optional), bar >= 8 each, same council <= 3 rounds, then Fable arbiter.
- After approval: 1 Sonnet builder (S1 design/data path + identity test on a verified copy), 1 Sonnet ops (NOTS
  deploy/collect/readback via existing gc1m ops_tools), 1 Haiku monitor/hygiene. Effort <= high; settle finished threads.
