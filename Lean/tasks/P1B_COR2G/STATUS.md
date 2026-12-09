# Phase 1B Status: Corollary 2G Part I (`lean/p1b-cor2g`)

- **Updated:** 2026-12-09 16:29 CT
- **Branch:** `lean/p1b-cor2g`
- **Base commit:** `1e29223c9` merged (`051224fe` initial base; 18 MAINS incl. Thm 3, `wzs_eq`, `lem_IGint_lintegral`, `Bridge.lean` Hellinger import)
- **Frozen statement check:** `Statement.lean` (`ec25595fce70dc5b695651ae826190a602bf1f3e`) and `Proof.lean` (`4e0aec1b620f6a9dc11d3eaddddae00eed43a2c9`) verified byte-identical to `lean-cor2g-original`.
- **NOTS queue (`smclean-p1bc2g-*`):** Idle (`0` Phase 1B jobs running).
  - Job `3165768` (`b7` on `1c81e9951`): failed on 3 local errors (`Tools.lemSC_net_tail`:2083, `Thresholds.le_or_lt` & `ev_CondI`), fixed in `338fb1835`.
  - Job `3165847` (`b7r2`, SLURM `smclean-p1bc2g-b7`, commit `338fb1835`): **PASS** (`lake build` exit `0` in `1m29s`, `STATEMENT_LOCK PASS`, `0` sorry/axiom/native_decide) across all 7 bottom modules: `Defs`, `Base`, `Thresholds`, `Tools`, `Adapters`, `Core` (incl. B's §7 `ElabCheck`), and `RowInst` (log `/scratch/fb31/smc_lean/logs/p1bc2g-b7r2-3165847.out`).

## Active Holds & Freeze Status
1. **Interface freeze:** **CLEARED** (`LEAN_SKETCH_PART1.md` v5 @ `17d0720a`; `REVIEW_LEAN_SKETCH_V5.md` @ `9e4d55de` **READY-WITH-NOTES**). Release order §4.2 active.
2. **Build/rebase hold:** **CLEARED** (`origin/main` `1e29223c9` merged cleanly; `Bridge.lean` `import SmcBvs.Scale.Hellinger` and `Statement.lean`/`Proof.lean` byte-lock verified).

## Wave 1–2 Tasks (Authoring-Only)
| Task | Track | Target File(s) | Model | Task ID | Status |
|---|---|---|---|---|---|
| W1-T | Track T | `Lean/SmcBvs/Cor2G/Part1/Tools.lean` | Astra (`codex` / `gpt-6.2-astra`, high) | `node:delegated-task:command%3Amcp%3Addb1d16e-4426-405a-ad18-27e5b36c6459%3Adelegate-task%3A45b935e3-28c7-44a7-88df-0add84627b8d` | Authored & cherry-picked (`27e40280`, Route B; compile-check pending main fix) |
| W1-B | Track B (low-level) | `Lean/SmcBvs/Cor2G/Part1/P1BThresholds.lean` | Opus (`claude-personal` / `claude-opus-5-5`, high) | `node:delegated-task:command%3Amcp%3Addb1d16e-4426-405a-ad18-27e5b36c6459%3Adelegate-task%3A23a27877-25c0-4c05-80f9-fa9bfc7351b7` | Authored & cherry-picked (`ff5ca657`, 1,481 lines; consolidating into v5 Defs/Base/Thresholds in W2-B) |
| W2-Ad | Track B (Adapters) | `Lean/SmcBvs/Cor2G/Part1/Adapters.lean` | Astra (`codex` / `gpt-6.2-astra`, high) | `node:delegated-task:command%3Amcp%3A58e0ebae-ea62-447c-94c8-29efaddacc7c%3Adelegate-task%3A85e7fb35-4fe0-4ec3-9e05-05323de3e6ad` | Authored & cherry-picked (`476cfc09`, compile-check pending main fix) |
| W2-B | Track B (Freeze) | `Defs`, `Base`, `Thresholds`, `Core` sigs, `SIGNATURES.md` | Opus (`claude-personal` / `claude-opus-5-5`, high) | `node:delegated-task:command%3Amcp%3A2d7a3bbb-ddab-4b63-8455-0b3ef0c595dc%3Adelegate-task%3Ad09430c5-0d7c-4d47-88f8-e77573b7c1f1` | Authored & cherry-picked (`9315c61e8`; P1BThresholds removed; SIGNATURES.md published; compile & §7 check pending main fix) |

## Wave 3 Tasks (Authoring-Only, Parallel)
| Task | Track | Target File(s) | Model | Task ID | Status |
|---|---|---|---|---|---|
| W3-C | Track C | `Lean/SmcBvs/Cor2G/Part1/Core.lean` | Opus (`claude-personal` / `claude-opus-5-5`, high) | `node:delegated-task:command%3Amcp%3Ac9391923-a4ce-4270-af6f-67a97579f633%3Adelegate-task%3A89502869-6ca8-44fe-9451-33d04e44e35b` | Running (worktree, authoring-only) |
| W3-R | Track R | `Lean/SmcBvs/Cor2G/Part1/RowInst.lean` | Astra (`codex` / `gpt-6.2-astra`, high) | `node:delegated-task:command%3Amcp%3Ac9391923-a4ce-4270-af6f-67a97579f633%3Adelegate-task%3A618837ca-2652-4f02-9e73-bf9eefc7e0aa` | Authored & cherry-picked (`3474788ec`, 842 lines; compile-check pending main fix) |

## Schedule & Reporting
- **Codex Astra flush deadline:** 2026-12-10 06:10–06:25 CT (expires ~06:34 CT; zero Codex after flush).
- **Next manager status report:** ~16:30 CT (2 h cadence), or sooner upon Wave 1 completion / main fix / v4 freeze.
