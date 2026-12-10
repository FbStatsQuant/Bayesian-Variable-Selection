# Pod 1 (Corollary 2G), Phase 1B → Lean Dept: hand-off memo

*Pointers updated for the r2 rebase (2026-12-09). The paper was rebased from `theory/p1b-cor2g` (base `aedc6e2a`, tip `7e1dbf97`) onto origin/main `70c94d056` as `theory/p1b-cor2g-r2`. SHA map old → new: `b38933d3` → `c8eb639f8`, `dec0a492` → `5aceba002`, `d4a8c039` → `3a5fefe6f`, `133f4bb1` → `facee96c7`, `877ee3ee` → `393c1c6bd`; pod record `54d9797c5`, gate record `bcbf13689`. The memo below is the early hand-off text (historical status); since then: sketch v5 (`LEAN_SKETCH_PART1.md`, reviewed in `REVIEW_LEAN_SKETCH_V5.md`) and the Lean rewrite, on `origin/lean/p1b-cor2g` tip `43efa33c6` (tag `lean-cor2g-short` pending; gate: `GATE_R2_B.md`).*

From the Pod 1 manager, routed through the Theory manager, HQ copied. Branch `theory/p1b-cor2g` (base main `aedc6e2a`; now `theory/p1b-cor2g-r2` on origin/main `70c94d056`).
Status: **EARLY HAND-OFF, Track T released.** The full interface freeze follows with `LEAN_SKETCH_PART1.md` v4
(see §4). `Lean/` is untouched by this pod.

## 1. What changed in the paper

| Commit | Content | Lean impact | Review |
|---|---|---|---|
| `b38933d3` (= `c8eb639f8` after rebase) + `dec0a492` (= `5aceba002`) (commit 1) | Zero-Lean items P1–P6: consolidated thresholds, shared-tool citations, (FJ) density via Bobkov–Chistyakov (2014) Cor. 2, generic constants in (FG) Steps 2–5, remark-unit proofs, small fixes | **none required** (see §3 for two internal constants whose paper derivation now differs from Lean's) | Astra non-author: Part I PASS-WITH-FIXES (fixes in commit 2; fallback patch `C1_PART1_FIXES.patch`), Part II PASS |
| `d4a8c039` (= `3a5fefe6f`) (commit 2) | Part I route R1–R3: one superset lemma `A4:lemSup` at the exact power 1/ϰ with the weak floor; underfitting via the population floor `A4:lemU`; one full-block score event (P(E_t^c) ≤ 7e^{-t}); n_II 17 → 5 conditions | **Part I rewrite** (sketch budget ~1,700–2,400 new + ~1,200–1,600 relocated lines) | Astra line check of draft PASS-WITH-FIXES; Astra review of integrated file PASS-WITH-FIXES, 0 blocking |

Pages: paper 190 → 188; §A.5 22.33 → 19.96 pp. A paper-only tightening commit (no lemma-statement change) followed (`133f4bb1` = `facee96c7`, fix `877ee3ee` = `393c1c6bd`);
it changed no interface in the Lean note. Final paper: Part I 706 lines, Part II 427.

## 2. Invariant (checked by `lock_check.sh`, PASS on both commits)
- Statement (`sections/04_main_results.tex` 257–319), assumptions, signed remarks, `refs.bib` (one added entry only),
  `Lean/` — empty diff. The Lean statement lock `Lean/SmcBvs/Cor2G/Statement.lean` (blob `ec25595f…`) is unchanged.
- Printed constants unchanged: C_sel, j_*, C_*, c_0^ϰ, the 193.9 / 240 / 4.7×10^3 line; c_H, M_0 values kept.
- Frozen consumers: `Proof.lean` calls `cor2g_part1_dist_uncond` and `cor2g_part1_select_uncond`; keeping their exact
  types allows a byte-identical `Proof.lean`. Part II does not import Part1 directly.

## 3. Internal constants whose value or derivation changed (statement-free)
- **K_ε** (Part I selection): one common witness K_ε = 2^s(1+Θ_ε C_q+Θ_ε) + Θ_ε C_q for inclusion and exact
  selection; depends on (ε, s, A, ϰ, c_ψ, κ̄) through ρ_w, not on c_w. Lean: `ThetaEps`/`Keps` arities change
  (sketch §2.5); Bridge binds both before the witness and c_w after it.
- **n_I, n_II, internal sequences** (Part I): replaced by the threshold table, sketch §3.
- **C_p^FJ** (Part II, FJ): paper now 4√2·e·M_3 via Bobkov–Chistyakov; Lean keeps its own derivation (precedent: P2-E /
  Teschl). Only feeds the existential C_K; χ and (ε/2C_K)^{1/χ} unchanged. **No Lean change needed.**
- **(FG) Steps 2–5**: generic constants in the paper; the Lean constants are one instance. **No Lean change needed.**

## 4. The Lean-proof sketch and step map
- `LEAN_SKETCH_PART1.md` (v3.1 at `4308c8df`; v4 in preparation at that time; since then v4 `4b16f4f7`, v5 `17d0720a`, both commits of the old branch `theory/p1b-cor2g`; v5 file in pod record `54d9797c5`): §1 LEAN-DELTA (old label / Lean name / module area /
  KEPT–RESTATED–MERGED–REMOVED–NEW), §2 Lean-ready statements (SC lemmas, row/draw settings, good event, superset
  lemma, Lemma U, selection core), §3 the n ≥ n_* table with what each condition is uniform in, §4 layering and
  parallel tracks, §5–§9 what does not change, surviving stronger lemmas, checkpoints, inventory, budget.
- Independent re-check of v3: `REVIEW_LEAN_SKETCH_V3.md` — **NOT READY for the full parallel split**: blocking B1
  (standing row bounds hpA, hS0, hmbar1, hmbar2), B2 (event-conditional D8 in density inputs), B3 (acyclic imports;
  Bridge adapters), B4 (one selection-record representation; notExc; posterior domination family). **Track T (Lemma SC
  and (1.1)) is cleared to start now**; B may start low-level parameter/threshold work while B1–B3 are settled.
  v4 resolving B1–B4 and N1–N3 is with the lead theorist; it gets a non-author re-check before the interface freeze.
- Supporting files: `LEAN_MAP.md` (paper → frozen Lean map), `PLAN.md`, `PRECHECK_R1R2R3.md`, `REVIEW_C2_LINECHECK.md`,
  `REVIEW_C2_FINAL.md`.

## 5. Contacts
Pod 1 manager thread (this pod); lead theorist = Fable 5.2 CP (author of commit 2 and the Lean note) for
mathematical questions, through the pod manager.
