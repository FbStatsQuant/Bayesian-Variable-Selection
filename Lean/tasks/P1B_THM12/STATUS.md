# Phase 1B Pod Status (`lean/p1b-thm12`)

- **Branch:** `lean/p1b-thm12`
- **Base commit:** `6207473ad5843e346ccac9a64af273a0cfd84e3b` (`W0` setup pushed at `c6c93bde7`); **`origin/main` @ `1e29223c9` (18 mains incl. `ThmM`) merged** at `de61d8ae8`.
- **Lead:** Fable 5.2 on Claude Personal (effort high) since 2026-12-09 16:55 CT (owner order; no antigravity/Neon agents).
- **Current stage (12-09 19:40 CT): FINAL PASS. Lead STOPPED after the final report; no tags (HQ freezes after a fresh Fable verifier).**
  - **Gated commit `0452d4495bc451d3e9a583ea033a08f18c7bf364`** (= R0/R1/R2 rework + old-route deletions + `origin/main` 7719eae41 merged). COLD gate job 3169840 `short_stage_job.sh` on bb6u15g1: `SUMMARY p1bt12-final1 0452d4495… guard=PASS check=PASS`; log `/scratch/fb31/smc_lean/logs/shortst-p1bt12-final1-3169840.out` (+ `…-check_build.log`). statement_guard: guard 2 all 6 signatures identical, guard 3 110 constants (types, bodies, hashes) identical; check.sh FINAL: build 9059 jobs, 0 sorry/admit/native_decide/axiom, 18 mains on [propext, Classical.choice, Quot.sound]. Later commits on the branch touch only `Lean/tasks/P1B_THM12/*` and `Lean/scripts/consumer_precise.py` (sources and gate scripts identical to the gated commit). `origin/main` has moved to 70c94d056 with no Lean change relative to the merged 7719eae41.
  - Pre-deletion checkpoint `c95875ee0`: cold gate 3168649, guard=PASS check=PASS.
  - Deletions: 219 declarations / 4,588 code lines (DEL-A `a163a5963`; DEL-B `7c20925eb`, `66d31b113`, `18f27e225`); consumer evidence in `CONSUMER_EVIDENCE.md`; ledger in `LEDGER.md`.
  - **STATEMENT-SHAPE CHANGE TO VERIFY (manager-accepted 12-09 19:45, commit `66d31b113`, inside the gated commit):** `Design/BR.lean` `DesConclusions` lost its last two conjuncts, the (ND) field `∀ S₀ mm, min (mm + S₀.card) p ≤ qwin … → NDAvg n (Xmat D) S₀ (cD (cψ/8)) mm` and the (W) field `∀ K S₀ t, S₀.card ≤ s → t ≤ M log n → NDAvg n (Xmat D) S₀ (cD (cψ/8)) (mcut n p S₀.card K t)`; field (v) is now (DG) only; (i)–(iv)′ and (DG) are unchanged. The statement TEXT of `ldes_window` is unchanged, but since it concludes `DesConclusions`, its MEANING is weaker by exactly those two conjuncts (its proof lost the two bullets via `ND_of_Edes` / `W_of_Edes`). Users: only the `thm_th_dist_window` body (`ThmD/Proof.lean`) and `ThmS/Design.lean`, which already discarded both fields (pattern `-, -, -⟩` → `-⟩`). Not in the closure of any locked main: guard 3 PASSED at the cold FINAL (110 constants identical) and neither name occurs in `tasks/SHORT/guard/elab.txt`. Deleted with it, per LEAN_DELTA_INV v2 class B: `NDAvg`, `ND`, `ND_of_Edes`, `W_of_Edes`, `mcut`, `mcut_mono`, `window_arith`, `window_min_le`, `sqrt_inv_pow` (`Design/B2.lean`). Manager's independent check: `DesConclusions` / `ldes_window` occur only in `Design/{BR,Basic,LDes}`, `ThmD/Proof`, `ThmS/Design` on main, thm4, thm5, cor3, p1b-cor2g.
  - Open decisions left for the manager/HQ (nothing blocks): (1) [the eight design-side declarations: RESOLVED, deletion accepted by the manager] five unused non-class-B declarations in `Dist/LemmaX/Core.lean` (`LX.dt`, `projSq`, `projSq_eq`, `projSq_tail`, `projSq_eC`; ~45 code lines, they keep `ChiSqMgf.toLe` and `lem_chi_a` alive); (2) six class-B declarations kept because still used (see CONSUMER_EVIDENCE §4); (3) branches that merge main after this must drop `import SmcBvs.Dist.LemmaX` and `import SmcBvs.Dist.Dist1` from their `Lean/SmcBvs.lean` (git should do it in the merge); (4) `ThmS/Statement.lean` on main differs from tag `lean-thm2-short` by one docstring label (main commit 062cc396b, not ours).
- **NOTS:** route `ssh -J owls nots` (direct ssh from the desktop times out; HQ-approved). Warm job `smclean-p1bt12-iter` 3168007 on bc12u25n1 (STOPPED by the lead after the final pass) (queue `/scratch/fb31/smc_lean/p1bt12_iter/{req,out,done}`, idle exit 60 min, budget ends ~21:39: replace before then at the current SHA, never with a `SHA=` request while fixers hold overlays). Slow-/tmp nodes bc12u33n[1-4] are excluded by `nots_submit.sh`; cleanup job 3168089 (pinned by a `--nodelist` header) removes the tree the cancelled 3167777 left there. Cap overnight 14 Lean jobs until 08:00 CST 12-10. Codex/Astra OUT until 12-16: Opus/Sonnet only; former Astra seats = Opus on CP.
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
