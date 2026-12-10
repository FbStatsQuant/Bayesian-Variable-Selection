# Phase 1B Pod Status (`lean/p1b-thm12`)

- **Branch:** `lean/p1b-thm12`
- **Base commit:** `6207473ad5843e346ccac9a64af273a0cfd84e3b` (`W0` setup pushed at `c6c93bde7`); **`origin/main` @ `1e29223c9` (18 mains incl. `ThmM`) merged** at `de61d8ae8`.
- **Lead:** Fable 5.2 on Claude Personal (effort high) since 2026-12-09 16:55 CT (owner order; no antigravity/Neon agents).
- **Current stage (12-09 19:00 CT): R1 + R2 VERIFIED (pre-deletion checkpoint); CLEANUP PHASE RUNNING.**
  - Checkpoint `c95875ee0` (= all fixers + `origin/main` f0b8f917 merged): COLD gate job 3168649 `short_stage_job.sh` → `SUMMARY p1bt12-r12 c95875ee0… guard=PASS check=PASS` (log `/scratch/fb31/smc_lean/logs/shortst-p1bt12-r12-3168649.out`): guard 2 all 6 signatures identical, guard 3 110 constants identical, build 9069 jobs, 0 sorry/admit/native_decide/axiom, 18 mains on [propext, Classical.choice, Quot.sound]. Warm check `lead-check-01` agreed.
  - Fix round 1 (all integrated, no statement changed, no maxHeartbeats): FIX-R2 (`Frame/Noise`, `FD/{SuperExp,Under,Assembly}`), FIX-R1A (`Frame/TestDraw`, `Dist/Tests/{VarMean,Main}`, `ThmD/Proof` body), FIX-R1B (`Dist/Tests/Size`).
  - Cleanup (LEAN_DELTA_INV v2 class B): DEL-A (Opus CT, `work/del-a`, thread `…delegate-task:99e84ddc-6138-4af0-995d-670e836f75ff`) = `Dist/LemmaX*`, `Dist/Dist1.lean`, LinAlg/Probability leftovers, `SmcBvs.lean`; DEL-B (Opus CP, `work/del-b`, thread `…delegate-task:e6a8061d-553d-4d94-9cbb-7924a9fb56db`) = `Design/{B2,BR}`, `ThmS/*`, `ThmD/*` leftovers. Both: `Lean/scripts/live_consumer_grep.sh` before each deletion commit + warm builds. Old entry points `lemmaX` / `dist1_good` are retired (no live consumer; HANDOFF.md invariant 3). R3 (commit 2c, zero Lean) treated as delivered; its eight branch-called design declarations stay.
- **Next steps for the lead:** (1) cherry-pick DEL-A / DEL-B commits (disjoint files), push; (2) `git merge origin/main`; (3) warm `CHECK` request with `SHA=` (only when no worker holds overlays), then the cold `short_stage_job.sh` FINAL; (4) update LEDGER.md with `lean_length.py --compare 6207473ad`; (5) final report to the manager: branch + SHA + log + ledger; STOP, no tags.
- **NOTS:** route `ssh -J owls nots` (direct ssh from the desktop times out; HQ-approved). Warm job `smclean-p1bt12-iter` 3168007 on bc12u25n1 (queue `/scratch/fb31/smc_lean/p1bt12_iter/{req,out,done}`, idle exit 60 min, budget ends ~21:39: replace before then at the current SHA, never with a `SHA=` request while fixers hold overlays). Slow-/tmp nodes bc12u33n[1-4] are excluded by `nots_submit.sh`; cleanup job 3168089 (pinned by a `--nodelist` header) removes the tree the cancelled 3167777 left there. Cap overnight 14 Lean jobs until 08:00 CST 12-10. Codex/Astra OUT until 12-16: Opus/Sonnet only; former Astra seats = Opus on CP.
- **Restart notes (lead switched CP → CT Fable at ~18:15 CT; nothing else changed):**
  - Fixer child threads (completion wakes the lead; do not poll): FIX-R2 `…delegate-task:cba2ab7b-918a-4fcf-92bb-4084022c6d6a` (branch `work/fix-r2`), FIX-R1A `…delegate-task:9df9f21d-abae-4b5d-9d24-e5d24b71c815` (`work/fix-r1a`), FIX-R1B `…delegate-task:b2388a7b-184b-4cdb-954d-46f820f228de` (`work/fix-r1b`). Integrate by cherry-picking their commits (disjoint files), push, then one cold `short_stage_job.sh` FINAL-style run.
  - Lead watchers to restart after the switch (none is running now): (a) warm job 3168007 alive / nearing 21:10 CT → submit a replacement `p1bt12_iter_job.sh p1b_thm12 <current sha> 3600 SmcBvs.ThmS.Proof SmcBvs.ThmD.Proof …` FIRST, check it was accepted, only then stop the old one; fixers' overlays live only in the old job's /tmp tree, so cherry-pick and push their commits before replacing; (b) cleanup job 3168089: read `/scratch/fb31/smc_lean/logs/p1bt12-clean-3168089.slurm.out` and confirm `removed: yes` (or `nothing to remove` ON bc12u33n4) to the manager.
  - Open item for the manager/HQ: `ThmS/Statement.lean` on `origin/main` differs from tag `lean-thm2-short` by one docstring label (`thm:th-select` → `thm:select`, main commit `062cc396b`, not ours); our file equals main. Guards 2 and 3 are unaffected (guard 1 lists it).
- **Live-consumer scan (12-09 ~17:00 CT):** the 6 deleted FD files have 0 importers outside `ThmS/FD` on `origin/main` and all 30 `origin/lean/*` tips; outside `ThmS`, consumers use only `ThmS.{Proof,Statement,Summaries}` and 12 `TS.*` names, all intact.
- **R1 hand-off:** Arrived (`theory/p1b-thm12-core` @ `28311bf8`, `W_C2B.md`); `W1R-VarMean` (`535fe4219`) and `W1R-Size` done; `W1R-TestDraw` running.
- **Main merge (`ThmM`):** Complete (`de61d8ae8` ← `1e29223c9`, zero conflicts, `ThmM` protected under `LEAN_DELTA_INV.md` v2 (A)).

## Wave Tracker
| Wave | Task | Module(s) | Model | Status | Commit |
|---|---|---|---|---|---|
| W0 | Setup & baseline | `Lean/tasks/P1B_THM12/*` | Lead | Done | `c6c93bde7` |
| W1 | `W1-B2Comp` | `Design/B2.lean`, `Frame/Comp.lean` | Opus (`claudeAgent_claude_third`, high) | Done | `06e956b67` |
| W1 | `W1-Noise` | `Frame/Noise.lean` | Astra (`codex` / `gpt-6.2-astra`, high) | Done | `497bdfbbd` |
| W1 | `W1-Test` | `Frame/Test.lean` | Opus (`claude-personal`, high) | Done | `86b9f90e2` |
| W1+ | `Frame/Qlaw.lean` | `Frame/Qlaw.lean` | Lead | Done | `06e956b67` |
| W2 | `W2-FDCore` | `ThmS/FD/{Defs,Frame,Good,Threshold}` + delete 6 dead FD files | Opus (`claudeAgent_claude_third`, high) | Done | `ae410e84a` |
| W3 | `W3-Super` | `ThmS/FD/{OnGood,Super,SuperExp}` | Opus (`claudeAgent_claude_third`, high) | Done (uncompiled) | `57b587aa0` |
| W3 | `W3-Design` | `ThmS/Design.lean` | Astra (`codex` / `gpt-6.2-astra`, high) | Done | `113d9ad3b` |
| W3+W4 | `W34-UnderAssembly` | `ThmS/FD/{Under,UnderMass,Assembly,Main}` | Opus (`claudeAgent_claude_third`, high) | Done (uncompiled) | `32c493f3a` |
| W4 | `W4-Integrate` | `ThmS/{Integrate,Proof}` | Astra (`codex` / `gpt-6.2-astra`, high) | Done | `704f36a84` |
| W1R | `W1R-TestDraw` | `Frame/TestDraw.lean` | Opus (`claude-personal`, high) | Done (uncompiled) | `f9d63bb9d` |
| W1R | `W1R-Size` | `Dist/Tests/Size.lean` | Opus (`claudeAgent_claude_third`, high) | Done; COMPILES after FIX-R1B (`3623d1ba8`, request `r1b-05`) | `9c4d71986` |
| W1R | `W1R-VarMean` | `Dist/Tests/VarMean.lean` | Astra (`codex` / `gpt-6.2-astra`, high) | Done | `535fe4219` |
| W2R | `W2R-Assembly` | `Dist/Tests/Main`, `Dist/Dist1Tests`, `ThmD/Proof` | Astra (`codex` / `gpt-6.2-astra`, high) | Done (uncompiled) | `18df33e69` |
| Clean | B-deletion waves + Final Gate | `LEAN_DELTA_INV.md` v2 | Lead | Queued (post-R1/R2/R3 + `main` merge) | — |

## Schedule & Reporting
- **Astra expiry:** ~2026-12-10 06:34 CT (mandatory flush 06:10–06:25 CT; zero Codex after).
- **Reporting:** Start note sent after W0 push; status every ~2 h; R2 result upon NOTS gate pass.
