# ADVISER_B: review of PROPOSAL_1M_S1.md (v2)

Adviser: Fable 5.2, 2026-11-30. One review, advice only. Read-only: the proposal, the frozen engine and core at `p1m-freeze-F2`, and the builder's files in `Experiments/P1M_S1/`. Nothing was run.
Paths: `E/` = `Scripts/SMC_BVS/engine_v4/`; `C/` = `Scripts/SMC_BVS/core/` (both at the tag).

## Score: 8 / 10 (meets the bar)
The design is sound and every HQ ruling is honoured. There is no blocker. Five major findings must be fixed before the first submission; each is a small text or ops change and none needs a second review.

## HQ rulings: all honoured
| ruling | where | status |
|---|---|---|
| NOTS only, engine frozen, arm F2 | header, §3 | yes |
| outside generator, S1 law, fixed seeds | §1 | yes; seeds 501,901,001… fit the engine range 1..2^31−1 (`E/src/island/island_cmd.cpp:123`) |
| identity check at p = 5000 | §2 R0 | yes, see M2 |
| rehearsal 5000, 1e5, permuted 1e5 | §2 R1 | yes, see M5 |
| SNR 3 first, one seed, serial; SNR 3 failure = STOP | §2 | yes |
| I/O fix tested in rehearsal | §3 | yes (`%8` default, staging conditional) |
| cap 3,000; kill about 700; re-quote after SNR 3 | §3 | yes; worst case 110 + 4 × 700 = 2,910 |
| data made in a Slurm job, hashes on Owls | §1, §3 | yes |

## Checks that pass
- **raw.bin and truth.json contract.** The proposal and the builder's `s1_raw_writer.py` match the engine: kind 1, sections `X_cm` [n, p] f64, `y`, `meta`; `truth.json` has top-level `design`, `rho`, `seed`, no `spec`/`params`/`alpha` (`E/src/eval/model.cpp:12-44`). The writer streams in chunks and re-reads every hash, so the 4 GB file is handled.
- **Table in §1.** I recomputed |β|, ν_pop, PVE and the S1_07 check (1.750); all agree.
- **Cost quote.** Stage centres sum to 378; four rungs 1,320–2,080; total within the cap.

## Major findings
**M1. The v3.1.1 cross-check "at 1M" (§4) cannot run.** The core context allocates a dense p × p Gram: `D.G.assign((size_t)p * p, 0.0)` (`C/cpp/v3_score.h:44`, called from `cpp_context`, `C/cpp/v3_core.cpp:91-96`). That is 8 TB at p = 1e6 and 80 GB at p = 1e5. `s1_score.R` calls `v3_context` on the full matrix (lines 93-95) and its memory note (12–20 GB) is wrong.
*Fix:* use the full-matrix core scorer only at p = 5000 (R0). At 1e5 and 1e6 take scores from the engine. If a core cross-check is still wanted, build the context on the union of the models' columns only and compare `log_m` differences, adding the prior difference −log C(2p−1, k) by hand. Make `s1_result.py` use the engine's F there (it now prefers the core, line 276).

**M2. Eval-only rescoring works, but not with the fit's eval manifest.** Eval ties the truth file to nothing in `fit.bin`; the only check is `truth_sha256` when it is passed (`E/src/eval/run.cpp:106-108`). The driver's eval manifest pins that hash to the run's own `truth.json` (`E/tools/slurm/p1m_driver.py:819`), so a new truth file is refused with "content hash differs from the manifest".
*Fix:* run the rescoring in explicit form with no `--manifest`: `smcbvs4 eval --fit fit.bin --data data.bin --truth alt.json --out rescore/<name>/eval.bin --threads 8`. Always use a separate `--out`, so the fit's `eval.bin` is never overwritten. Require `selection.S0_dropped_columns == 0` in each. Numbers print with 17 digits (`E/src/common/json.cpp:66`), so the 1e-8 tolerance is readable.

**M3. The T gate and K3 contradict each other.** A fit released just under the gate (40 per island) costs 16 × 40 + about 77 for the other stages = 717 or more, above the K3 line of 700. It would be paid for and then cancelled. The basis of "16.8 core-h at T 27" is also not stated (billed or engine time; n = 200).
*Fix:* one gate on the predicted fit total: hold and ask if 77 + 16 × (predicted billed per island) > 600. On the proposal's scale that is about 32 per island, T near 52. State the basis as billed.

**M4. The budget guard depends on one watcher session.** If the Owls session or the connection drops, Slurm limits allow 16 × 96 × 1 h = 1,536 core-h for the islands.
*Fix:* set the island limit to 0:45, equal to the K2 running rule, so Slurm applies K2 by itself (worst case 1,152). Say where the watcher runs and what restarts it. Submit the island array held and release it after the T gate; rehearse that hold and release in R1.

**M5. The permuted copy has no decision rule and no tool.** §2 says only that MPM ≠ S₀ "is reported". If (c) fails as class "search", a 1M pass is known in advance to rest on the layout.
*Fix:* state the rule: (c) class "search" → hold and ask HQ before the SNR 3 rung. Name the tool that permutes `X.f64`, and write its truth with S₀ sorted and β re-aligned (the writer requires a sorted support, `s1_raw_writer.py:103`). Set the F_S0 tolerance between (b) and (c) at 1e-6.

## Minor findings
- **m1.** §3 table says "eval-only S₀/HPM rescoring". Those two are already in the main eval. The model that needs rescoring is the MPM when it differs from both (for failure_type).
- **m2.** Define "ran cleanly": all stages COMPLETED, no kill rule fired, data card passed. Say that a clean SNR 2 with MPM ≠ S₀ still continues.
- **m3.** Add the ladder check before each rung: billed so far + 700 ≤ 3,000. The optional rungs 1.25 and 0.5 need it.
- **m4.** Constrain every stage, not only islands, to Sapphire Rapids CPU nodes.
- **m5.** Data job: raise the limit to 1:00 and delete `X.f64` after the card (12 GB transient otherwise). Run the SNR 3 data job during R1; it is the first file above 2 GB and costs about 1 core-h.
- **m6.** The `%8` throttle's effect on wait is unmeasured at 1M. Report the mean pre-engine wait at SNR 3 and use it in the re-quote.

## Verdict
Approve with the five major fixes folded into the text before submission. The largest correction is M1: the frozen core cannot build its context above roughly p = 1e4 to 2e4, so the engine's exact scores (by eval-only rescoring, M2) are the only practical scores at 1e5 and 1e6, and the p = 5000 identity check carries the equivalence claim. With M3 and M4 fixed, the worst single-fit exposure is bounded without relying on a live session.
