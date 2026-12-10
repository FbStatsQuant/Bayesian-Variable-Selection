# Phase 1B Status: Corollary 2G Part I (`lean/p1b-cor2g`)

- **Updated:** 2026-12-09 18:42 CT
- **NOTS access:** direct ssh from the desktop fails since ~17:02 CT; use `ssh -J owls nots` (manager, 17:20 CT). Overnight caps to ~08:00 CST 12-10: `LEAN_JOBS_MAX=10`, `LEAN_CORES_MAX=160`, no duplicates, all jobs end before 08:00; Owls only when the manager allocates it.
- **Pod lead:** Fable 5.2 on Claude Third (effort high) from 18:22 CT (switched in place by the manager); Fable 5.2 on Claude Personal 16:55–18:20 CT (owner order; no antigravity/Neon agents)
- **Branch:** `lean/p1b-cor2g`
- **Base commit:** `1e29223c9` merged (`051224fe` initial base; 18 MAINS incl. Thm 3, `wzs_eq`, `lem_IGint_lintegral`, `Bridge.lean` Hellinger import)
- **Frozen statement check:** `Statement.lean` (`ec25595fce70dc5b695651ae826190a602bf1f3e`) and `Proof.lean` (`4e0aec1b620f6a9dc11d3eaddddae00eed43a2c9`) verified byte-identical to `lean-cor2g-original`.
- **NOTS queue (`smclean-p1bc2g-*`):**
  - Earlier jobs: `3165768` (b7, 3 errors), `3165847` (b7r2, PASS bottom 7 modules), `3165959` (w3c, 2 errors in Core), `3166596` (w45: Core/Dist/RowInst PASS, Select 6 errors), `3167754` (w6i: Select/Bridge PASS, SelInst 3 errors). All fixed.
  - Job `3167752` (`w6d`, commit `cd828a271`): **PASS** — `Core, Dist, Select, Bridge, DistInst, PostResid` (ran 28 min on slow node bc12u33n1).
  - Warm job `3167994` (`smclean-p1bc2g-iter`, queue `p1bc2g_iter_b`, node bc12u31n2): warm build of `SmcBvs.Cor2G.Proof` at `301024d02` **PASS (rc 0, 0 errors)** — every Part I module and `Cor2G/Proof` compile on the v5 route. Request `r02-prune` (`2bb144ca8`, after dead-code removal) in progress.
  - Old warm job `3167765` (slow node bc12u33n3): STOP file set; exits by itself.
  - Scripts (copies of record under `Lean/scripts/nots/`): `p1bc2g_stage_job.sh` (cold targets), `p1bc2g_iter_job.sh` (warm queue), `p1bc2g_final_job.sh` (cold FINAL: Cor2G lock + `statement_guard.sh` + `check.sh`). All exclude `bc12u33n[1-4]` and trap TERM/INT.

## FINAL GATE: PASS (cold job `3168302`, 18:15–18:36 CT, node bc12u15n3)
- **Gated tree:** `89e152702` (`lean/p1b-cor2g`); later commits change only `Lean/tasks/P1B_COR2G/**`.
- **Summary line:** `SUMMARY final2 89e152702b5f30183e95d16e9affb0cbc44c9445 guard=PASS check=PASS closure=PASS`; staging dir removed.
- **Cold build:** Mathlib not rebuilt (8,555 oleans staged); `Build completed successfully (9070 jobs)`; 0 errors in the build log.
- **`check.sh` FINAL:** 0 `sorry` / `admit` / `native_decide` / `axiom`; all 18 mains (the 17 of the brief + `thm_mis`, on main since the merge) on `[propext, Classical.choice, Quot.sound]`.
- **Cor 2G statement lock:** `Cor2G/Statement.lean` and `Cor2G/Proof.lean` byte-identical to `lean-cor2g-original`; `Cor2G/Part2/**` unchanged against the tag.
- **`statement_guard.sh`:** PASS (the 6 Thm 1/2 mains: 110 closure constants, types/bodies/hashes identical to `lean-thm2-original`).
- **Closure guard (`cor2g_closure_guard.sh`):** PASS. The 8 Cor 2G mains unfold to 138 `SmcBvs.*` constants in 14 modules; 0 of them are defined in `Cor2G/Part1`; all 14 module files are identical to the merge base `1e29223c`.
  - **Caveat for the verifier:** 4 of the 14 closure modules (`Design.B2`, `Probability.Gaussian`, `ThmD.Companion`, `ThmS.Statement`) differ as FILES from the tag `lean-cor2g-original`. That difference is already on main (short Thm 1/2 work), not from this branch; this branch's guard is file-level and does not re-prove that the closure constants inside those 4 files are unchanged against the tag.
- **Evidence in repo:** `evidence/FINAL_3168302.out` (full job log), `evidence/FINAL_3168302_cor2g_closure.txt` (the 138 constants), `evidence/CONSUMER_SCAN.txt`, `evidence/PRUNE_LIST.txt`. On NOTS: `/scratch/fb31/smc_lean/logs/p1bc2g-final-final2-3168302{.out,-check_build.log,-cor2g_closure.txt,-mathlib-nobuild.log}`.
- **Ledger:** Part I 12,558 → 10,048 code lines (−2,510); `Cor2G/**` 21,989 → 19,479. Per-file table in `LEDGER.md`.
- **Jobs after the gate:** warm job `3167994` given its STOP file at 18:40; `3167765` (STOP set earlier) and `3167752` (old-script cold build, superseded) still listed RUNNING on the slow bc12u33 nodes, left to exit by themselves per the manager (no cancel).
- **Pod state:** final report sent to the manager; STOPPED. No tags made. No workers running.

## RESUME POINT [superseded by FINAL GATE above] (written 18:20 CT for the lead's provider switch)
- **Lean tree to gate:** `89e152702` (`lean/p1b-cor2g`). Everything compiles; warm `check.sh` pre-run (request `r03-check` at `bb3edc69d`, same Lean sources) = **CHECK PASSED (final mode)**, 18 mains on `[propext, Classical.choice, Quot.sound]`.
- **Cold FINAL job:** `3168302` (`smclean-p1bc2g-final`, label `final2`, node bc12u15n3, started ~18:16). Log `/scratch/fb31/smc_lean/logs/p1bc2g-final-final2-3168302.out`; last line `SUMMARY final2 <sha> guard=… check=… closure=…`; closure list `…-cor2g_closure.txt`. (`3168265` = first FINAL submission, cancelled by me after 1 min to add the closure guard; cleaned up.)
- **Warm job:** `3167994`, queue `/scratch/fb31/smc_lean/p1bc2g_iter_b` (`req/`, `out/`, `done/`; idle exit 40 min after the last request, last served 18:14). If a fix is needed and it has exited, resubmit: `nots_submit.sh p1bc2g_iter_job.sh p1b_cor2g <sha> 2400 SmcBvs.Cor2G.Proof b`.
- **NOTS access:** `ssh -J owls nots '<cmd>'`; checkout `/scratch/fb31/smc_lean/p1b_cor2g` (fetch + `git checkout <sha>` on the login node before any submit).
- **Left to do:** read `3168302`. If `guard=PASS check=PASS closure=PASS`: update LEDGER (final per-file table) and this file, push, send the final report to the manager (branch + SHA + log + ledger + consumer scan), then STOP (no tags). If the closure guard fails only because a closure module differs on this branch, compare hashes against the base before changing anything. No workers are running.

## Dead-code removal (`2bb144ca8`)
- 42 Part I declarations with no reference anywhere in `Lean/SmcBvs` (fixed point over 4 rounds; list in `evidence/PRUNE_LIST.txt`) and the private `ElabCheck` scaffolding of `Core.lean` (130 lines) removed: 752 raw lines. Kept on purpose: `WTF_union_eq_add_WJF` (the (1.1) corollary).
- **Live-consumer scan (manager order): PASS.** For `origin/main` `8701b9401` and all 31 `origin/lean/*` tips (incl. `thm4` `1413f7c4a`, `thm5` `34d9661a5`, `cor3` `cd9b36b68`, `p1b-thm12` `240087191`, `p1b-thm3-cor2` `3edde5c9c`): no import of `Part1.{Base,Dist,Select,Thresholds,Tools}` and no whole-word use of any removed name outside `Cor2G/Part1`. Full per-branch result with SHAs: `evidence/CONSUMER_SCAN.txt`.

## Active Holds & Freeze Status
1. **Interface freeze:** **CLEARED** (`LEAN_SKETCH_PART1.md` v5 @ `17d0720a`; `REVIEW_LEAN_SKETCH_V5.md` @ `9e4d55de` **READY-WITH-NOTES**). Release order §4.2 active.
2. **Build/rebase hold:** **CLEARED** (`origin/main` `1e29223c9` merged cleanly; `Bridge.lean` `import SmcBvs.Scale.Hellinger` and `Statement.lean`/`Proof.lean` byte-lock verified).

## Wave 1–2 Tasks
| Task | Track | Target File(s) | Model | Task ID | Status |
|---|---|---|---|---|---|
| W1-T | Track T | `Lean/SmcBvs/Cor2G/Part1/Tools.lean` | Astra (`codex` / `gpt-6.2-astra`, high) | `node:delegated-task:command%3Amcp%3Addb1d16e-4426-405a-ad18-27e5b36c6459%3Adelegate-task%3A45b935e3-28c7-44a7-88df-0add84627b8d` | Cherry-picked (`27e40280`), fixed (`338fb1835`), **NOTS PASS** (`3165847`) |
| W1-B | Track B (low-level) | `Lean/SmcBvs/Cor2G/Part1/P1BThresholds.lean` | Opus (`claude-personal` / `claude-opus-5-5`, high) | `node:delegated-task:command%3Amcp%3Addb1d16e-4426-405a-ad18-27e5b36c6459%3Adelegate-task%3A23a27877-25c0-4c05-80f9-fa9bfc7351b7` | Cherry-picked (`ff5ca657`, §§5–6 in git for Track S); consolidated in W2-B |
| W2-Ad | Track B (Adapters) | `Lean/SmcBvs/Cor2G/Part1/Adapters.lean` | Astra (`codex` / `gpt-6.2-astra`, high) | `node:delegated-task:command%3Amcp%3A58e0ebae-ea62-447c-94c8-29efaddacc7c%3Adelegate-task%3A85e7fb35-4fe0-4ec3-9e05-05323de3e6ad` | Cherry-picked (`476cfc09`), **NOTS PASS** (`3165847`) |
| W2-B | Track B (Freeze) | `Defs`, `Base`, `Thresholds`, `Core` sigs, `SIGNATURES.md` | Opus (`claude-personal` / `claude-opus-5-5`, high) | `node:delegated-task:command%3Amcp%3A2d7a3bbb-ddab-4b63-8455-0b3ef0c595dc%3Adelegate-task%3Ad09430c5-0d7c-4d47-88f8-e77573b7c1f1` | Cherry-picked (`9315c61e8`), fixed (`338fb1835`), **NOTS PASS** incl. §7 `ElabCheck` (`3165847`) |

## Wave 3 Tasks
| Task | Track | Target File(s) | Model | Task ID | Status |
|---|---|---|---|---|---|
| W3-C | Track C | `Lean/SmcBvs/Cor2G/Part1/Core.lean` | Opus (`claude-personal` / `claude-opus-5-5`, high) | `node:delegated-task:command%3Amcp%3Ac9391923-a4ce-4270-af6f-67a97579f633%3Adelegate-task%3A89502869-6ca8-44fe-9451-33d04e44e35b` | Cherry-picked (`04db3325a`, 21/21 Track C proofs, 1,821 lines); NOTS `w3c` running (`3165959`) |
| W3-R | Track R | `Lean/SmcBvs/Cor2G/Part1/RowInst.lean` | Astra (`codex` / `gpt-6.2-astra`, high) | `node:delegated-task:command%3Amcp%3Ac9391923-a4ce-4270-af6f-67a97579f633%3Adelegate-task%3A618837ca-2652-4f02-9e73-bf9eefc7e0aa` | Cherry-picked (`3474788ec`), **NOTS PASS** (`3165847`) |

## Wave 4 Tasks (Authoring-Only, Parallel)
| Task | Track | Target File(s) | Model | Task ID | Status |
|---|---|---|---|---|---|
| W4-D | Track D | `Lean/SmcBvs/Cor2G/Part1/Dist.lean` | Opus (`claude-personal` / `claude-opus-5-5`, high) | `node:delegated-task:command%3Amcp%3Ae133e2d3-ba01-46eb-b396-e0b93b210c9b%3Adelegate-task%3Afff45361-1aac-43d1-b67b-d9153864ab19` | Cherry-picked (`fcb642510` from `f5e79b3b4`, 1,385 raw / 1,203 code lines, was 3,306 / 2,911); compile pending next NOTS slot after `3165959` |
| W4-S | Track S | `Lean/SmcBvs/Cor2G/Part1/Select.lean` | Astra (`codex` / `gpt-6.2-astra`, high) | `node:delegated-task:command%3Amcp%3Ae133e2d3-ba01-46eb-b396-e0b93b210c9b%3Adelegate-task%3A468b575a-1253-4ff8-a2ac-a1a885214d94` | Cherry-picked (`729f5d7e1`, 822 raw / 741 code lines); compile pending next NOTS slot after `3165959` |

## Wave 5 (Bridge) — done by the pod lead
- `Bridge.lean` on the v5 interfaces at `c4a138c7c`: `WaveOne` removed (now `Adapters`), `P1DistInstantiation` on the indexed `RedSetting` (no measure equality), `P1SelInstantiation`/`selInputsOf` with `hv`, `Keps` with `κbar` (538 → 382 raw lines). Compile: job `3166596`.

## Wave 6 Tasks (Authoring-Only, Parallel, from `c4a138c7c`)
| Task | Track | Target File(s) | Model | Task ID | Status |
|---|---|---|---|---|---|
| W6-D′ | Track D′ | `DistInst.lean`, `PostResid.lean` | Opus (`claudeAgent_claude_third` / `claude-opus-5-5`, high) | `node:delegated-task:command%3Amcp%3A860c88f2-9217-4eeb-a95a-3ee5212b1611%3Adelegate-task%3A354e832f-b53f-4edd-9f7c-d18f94a9559b` | Cherry-picked (`990c10d24` from `8f5ffd471`): `DistInst` 1,011 → 182 raw, `PostResid` 1,305 → 1,310 raw; compile pending NOTS access |
| W6-I | Track I | `SelInst.lean`, `SelResid.lean` | Astra (`codex` / `gpt-6.2-astra`, high) | `node:delegated-task:command%3Amcp%3A860c88f2-9217-4eeb-a95a-3ee5212b1611%3Adelegate-task%3A0a3b1ebf-393c-444f-971f-cbfadce96a18` | Cherry-picked (`fb9e70a4d` from `296aac785`): `SelInst` 794 → 431 raw, `SelResid` 1,085 → 135 raw; compile job `3167754` |

## Schedule & Reporting
- **Codex Astra flush deadline:** 2026-12-10 06:10–06:25 CT (expires ~06:34 CT; zero Codex after flush).
- **Next manager status report:** ~19:00 CT (2 h cadence after the 16:58 CT resume note), or sooner on Wave 6 completion. (The 16:58 CT resume note was sent; times in this file are desktop local time.)
