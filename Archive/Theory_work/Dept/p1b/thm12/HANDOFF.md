# Pod 2 (Thm 1 + Cor 2(i), Thm 2 + Cor 1, shared §A.1 core): hand-off memo

For the Lean Dept's `lean/p1b-thm12` pod, through the Theory manager, with HQ copied. Branch `theory/p1b-thm12-core`.
This memo is an index. The details are in the per-commit memos it points to.

## 1. Commits (paper only; no file under `Lean/` changed)

| Commit | SHA | Content | Lean | Review (non-author) |
|---|---|---|---|---|
| 1 | f84be884 | Z1–Z6, O-1 (Oliveira 2016), Z2 gap fix | 0 | Astra ×2: PASS-WITH-FIXES |
| 1b | 7c63018d | lem:B-des (a)–(g) dissolved under the item-level lock; review fixes | 0 | Astra: PASS — **merged to main 611a1545** |
| 2a + fix | f76f57b3, 1e56f9ba | R0 frame (`A0r_frame.tex`, §A.1.6) + R2 (Thm 2 core); A2:weights(d) removed | R2 rework | Astra: PASS-WITH-FIXES (drafts and integrated), all applied |
| 2b + fix | faa5fbc0, 28311bf8 | R1 (Thm 1 core by three tests) | R1 rework | Astra: PASS-WITH-FIXES (draft and integrated), all applied |
| 2c | 6c6527f5 | R3 part 1: lem:B-des(v) → (DG) only; (ND), (W), m_n(t), eq:B-mnt out; def:B-fd → (E),(C) in A0e | none new | Astra: PASS |
| 2d (pending) | — | R3 part 2: lem:B-aux-ridge, crosswalks lem:B-aux-prior/-tail, once Pod 1 is on main | none | — |

## 2. Size

| | base a504edfa | now (2c) |
|---|---|---|
| paper | 190 pp | 184 pp |
| §A.1 / §A.2 / §A.3 (printed pages) | 47–63 / 63–73 / 73–84 (37 pp) | 47–63 / 63–69 / 69–77 (30 pp) |
| A1_thm1.tex / A2_thm2.tex | 628 / 500 lines | 415 / 395 lines |
| §A.1 files (A0*.tex) | 1,046 lines | 1,029 lines (incl. the new 82-line frame) |

## 3. Old → new step maps

- Commit 1/1b: `W_ZEROLEAN_LEAD.md`, `W_ZEROLEAN_T1.md`, `W_ZEROLEAN_A1HOUSE.md`, `W_C1B_DES.md`, `CITE_OLIVEIRA.md`.
- R0 + R2: `W_C2A.md` §2 (Part C items → new), §3 labels, §5 constants.
- R1: `W_C2B.md` §3, §4, §5; constants `draft/CSTAR.md`.
- R3: `W_C2C.md`.
- Records: "A2:weights(d) removed; cited only by the superseded signed THM2.md Part C". The "PIP_j>q" rule is kept
  (signed note 5 of THM2.md); the "facts used without proof" list is dropped.

## 4. Lean-delta note

- R2: `W_C2A.md` §6 (module by module; five new lemmas; proof order).
- R1: `W_C2B.md` §6 (eleven sibling lemmas; items 1, 2, 4 shared with R2).
- R3: `W_C2C.md` (no new Lean; the eight declarations it stops mirroring stay, they have branch callers).
- Keep vs deletable, on HQ's basis (main's live consumers + active branches): `LEAN_DELTA_INV.md` v2 —
  (A) keep 60 declarations / 556 lines (incl. wzs_eq, lem_IGint_lintegral, phi_nonneg, likG_nonneg, dH_affine,
  TS.chi_trunc, LX.slabG_mul_likG_eq, the Prior/Lemmas.lean users); (B) deletable after R1/R2/R3: 275 / 5,833,
  with a 24-wave leaves-first order; (C) 24 signed declarations/headers untouched.

## 5. Hard invariants (all checked by `lock_check.py` where mechanical)

1. Statements, assumptions and every printed constant of Thm 1, Cor 2(i), Thm 2, Cor 1 unchanged (files locked).
2. Lean statement locks byte-identical: the declaration headers of `thm_th_dist`, `thm_th_dist_window`, the two
   density forms, `thm_th_select`, `cor_fixed_effects`; `ThmS/Statement.lean`. Proof bodies change.
3. Entry points `lemmaX`, `dist1_good`, `TS.FDClass`, `TS.NCond`, `TS.FDHyp`, `TS.Ziv`, `TS.PD.FDConclusion` are
   not deleted, moved or re-signed while a live consumer or active branch uses them; new routes are siblings.
   *Superseded at lean/p1b-thm12 @ 0452d4495 (Lean pod, with consumer evidence; `Lean/tasks/P1B_THM12/STATUS.md`,
   DEL-A a163a5963): `lemmaX` and `dist1_good` deleted (`Dist/Dist1.lean` → `Dist/Dist1Tests.lean`), `FDClass`, `NCond`,
   `FDHyp`, `Ziv`, `FDConclusion` re-signed as `W_C2A.md` §6 planned. Correspondence: `LEAN_CORRESPONDENCE_R2.md` (no MISMATCH).*
4. C_⋆ (HQ): C_⋆ ≥ 1, M_{0⋆} ≥ 16; printed forms c_H = 1/(4C_⋆²), C_1 = 33/C_⋆², C_1/c_H = 132; C_1 depends only
   on (s, A, c_ψ, κ̄), not on L; no numeric value printed. The paper uses C_X = (√H+√32)², H = 105A+181. Lean may
   keep its old C and M0; it must re-derive n0.
5. C_E (HQ): gains e^{3h̄}, h̄ = 3(2κ̄+1)(1+8/c_ψ), a function of (κ̄, c_ψ) only; no numeric C_E printed.
6. Shared §A.1 items cited by Pod 1 and Pod 3 keep their statements (lock check 2, 2e); the approved exceptions are
   lem:B-des (a)–(g) dissolved (2c), A2:weights(d) removed (2d), lem:B-des(v) → (DG) only (2f).

## 6. Lean-proof sketch

R2: `W_C2A.md` §6, "Order for a matched proof". R1: `W_C2B.md` §6, items 1–11 (the testing inequality and the
Gaussian ball bound dominate). Shared first: `gamma_lower`, `evidence_lower` (A0r:test(a)), `noise_event` (A0r:noise).

## 7. Rulings after the bundle (Theory manager, 2026-12-09)

- lem:B-gram strengthened (quadratic form added); its λ_min floor clause, cited by A5_cor3.tex l.465–466 (Cor 3), is
  verbatim. Lean `gram_floor_one` keeps its statement (byte-identical at 374c3c9b and 0452d4495), so Cor 3's Lean is
  unaffected. Lock check NOTE 2g allows exactly this change (tamper-tested).
- Follow-ups merging after the bundle: commit 2c′ (U9, U4, P1; zero-Lean) and commit 2d (lem:B-aux-ridge,
  lem:B-aux-prior, lem:B-aux-tail deleted after Pod 1's merge; zero-Lean).
