# Phase 1B Status: Corollary 2G Part I (`lean/p1b-cor2g`)

- **Updated:** 2026-12-09 17:35 CT
- **NOTS access:** direct ssh from the desktop fails since ~17:02 CT; use `ssh -J owls nots` (manager, 17:20 CT). Overnight caps to ~08:00 CST 12-10: `LEAN_JOBS_MAX=10`, `LEAN_CORES_MAX=160`, no duplicates, all jobs end before 08:00; Owls only when the manager allocates it.
- **Pod lead:** Fable 5.2 on Claude Personal (effort high) from 16:55 CT (owner order; no antigravity/Neon agents)
- **Branch:** `lean/p1b-cor2g`
- **Base commit:** `1e29223c9` merged (`051224fe` initial base; 18 MAINS incl. Thm 3, `wzs_eq`, `lem_IGint_lintegral`, `Bridge.lean` Hellinger import)
- **Frozen statement check:** `Statement.lean` (`ec25595fce70dc5b695651ae826190a602bf1f3e`) and `Proof.lean` (`4e0aec1b620f6a9dc11d3eaddddae00eed43a2c9`) verified byte-identical to `lean-cor2g-original`.
- **NOTS queue (`smclean-p1bc2g-*`):**
  - Job `3165768` (`b7` on `1c81e9951`): failed on 3 local errors (`Tools.lemSC_net_tail`:2083, `Thresholds.le_or_lt` & `ev_CondI`), fixed in `338fb1835`.
  - Job `3165847` (`b7r2`, SLURM `smclean-p1bc2g-b7`, commit `338fb1835`): **PASS** (`lake build` exit `0` in `1m29s`, `STATEMENT_LOCK PASS`, `0` sorry/axiom/native_decide) across all 7 bottom modules: `Defs`, `Base`, `Thresholds`, `Tools`, `Adapters`, `Core` (incl. B's §7 `ElabCheck`), and `RowInst` (log `/scratch/fb31/smc_lean/logs/p1bc2g-b7r2-3165847.out`).
  - Job `3165959` (`w3c`, commit `5b3e29bdf`): `Core` (21 Track C proofs) failed on 2 `linarith` calls in one proof (missing `1 ≤ n`, lines 1443/1449); fixed in `c4a138c7c`.
  - Job `3166596` (`w45`, commit `c4a138c7c`): `Core` **PASS**, `Dist` **PASS** (first compile), `RowInst` PASS; `Select` 6 errors (`add_le_add_left/right` argument convention ×4, one cast, one set-membership `apply`), fixed in `cd828a271`.
  - Active job `3167752` (`w6d`, commit `cd828a271`): target `PostResid` (chain `Core, Dist, Select, Bridge, DistInst, PostResid`); log `/scratch/fb31/smc_lean/logs/p1bc2g-w6d-3167752.out`.
  - Active job `3167754` (`w6i`, commit `fb9e70a4d`): target `SelResid` (chain `Core, Dist, Select, Bridge, SelInst, SelResid`); log `/scratch/fb31/smc_lean/logs/p1bc2g-w6i-3167754.out`.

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
