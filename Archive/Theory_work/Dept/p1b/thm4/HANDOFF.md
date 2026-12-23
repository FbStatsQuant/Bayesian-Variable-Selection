# Pod 4 (Thm 4 `thm:smc`) → Lean Dept: hand-off memo

Paper state:
- main at b8cf10e5 contains A = 545ac9ba and A-F1 = 0710e3b5; A6 is 1003 → 863 lines;
- paper 182 → 179 pp (178 together with Pod 6);
- §A.6 is about 20 → 17 pp.

The statement, the assumptions, the signed remarks and `Statement.lean` (8b11d70b) are untouched.

## 1. Old → new step map
See `HANDOFF_STEPMAP.md`:
- §1: a refreshed A6 line number for every row of the THEORY_HANDOFF §1 lock list;
- §2: the old → new map by unit, subsection and hunk;
- §4: the A6 line citations in `CP1_thm4.md` and in the Thm4 docstrings, with their new numbers;
- Appendix A: the offset table.

All 45 labels are kept, in the same order. Every lemma and definition statement is byte-identical except `A6:lemG` (A-F1).

## 2. Lean delta of the MERGED commits (A, A-F1): none required
| Item | Paper change | Lean |
|---|---|---|
| A: Z1–Z4, Z6 | wording, pointers, audit prose; no step, event or constant changed | nothing to re-prove; comment line numbers per the step map |
| A: PD-T4-1 | the case test of ε_* now reads as `epsilonStar` | the paper now matches the Lean |
| A: PD-T4-2 | the scoring sentence (S5) is corrected | the paper now matches the Lean (D-T4-6) |
| A: `A6:lemHoeff` | the proof is a citation (Hoeffding 1963, eq. (4.16)); the statement is identical | `hoeffding_mgf_le` (Mathlib) unchanged |
| A-F1: `A6:lemG`, `A6:lemGauss` | (G2), (G4), the trace and Lipschitz clauses of (G3) and Steps A–E removed; the proof is Lévy continuity (Durrett Thm 3.10.5); the lemGauss statement is identical | the paper now follows PD-T4-3, `AbstractCLT.gaussian_limit`. **Unused, and already unused before this change:** none of the removed items was formalised. |

Bypassed but used elsewhere: none. Unused: none newly. The Lean lead's §1.2 rows for (G1)–(G4) and Steps A–E can drop (G2), (G4) and Steps A–E.

## 3. Commit B: Lean-impacting, HELD until `lean-thm4-original`
These are patches with memos in `b/`. The stacked branch `theory/p1b-thm4-b` is being built.
| Id | Paper change | TeX lines | Lean (memo) |
|---|---|---|---|
| R1 | Lemma 9(b) for every horizon $t\le T$; (c) becomes its case $t=T-1$; display `A6:e-exb` restated | −4 | 0: `Flow.Run.lem9 (ht : t ≤ T)`, `evidence_exp_plus/minus` already have this form |
| R2 | one simultaneous event: `A6:e-tail` is proved in Part 3, and Part 5(a) uses it | −3 | 0 (keep `simultaneous`, `part5a_rates_of_fk_run`); ±10 if they are merged into one lemma |
| R3 | random calibration kernel-first, with $\mathcal K(\mathfrak c,E)$; $Q_N^g$ is a case of it | −8 | 0: `RandomCalibCore` is kernel-first |
| R4 | drop the unused hypotheses of `A6:lemGauss` (finite values, the second-moment bound) and their checks | −4 | 0: `gaussian_limit` already omits them. `vector_second_moment*`, `phase_perturbation` and `scaled_estimate_ms` were already unused (the Lean uses Slutsky) |

Each memo `b/R<k>_LEAN_MEMO.md` has the declarations affected and a Lean-proof sketch. All four are 0-net for the Lean: the paper follows routes the Lean already takes.

## 4. Lean-proof sketch
No new Lean proof is needed for the merged commits. For B, each step is an existing declaration:
- **R1:** instantiate `lem9` at `t := T-1` with `h := 1` and `h := 0` for (c).
- **R2:** `simultaneous` then specialises at `s := ε_*` (Part 3) and `s := x/√N` (Part 5(a)).
- **R3:** `measurable_condLaw` and `disintegrate_condLaw`, then the fixed-calibration bound applied under the kernel.
- **R4:** `gaussian_limit` as it is.

## 5. For HQ at the freeze (options, not done)
- **F4:** one signed Chernoff calculation for all tails, merging `A6:lemHoeff`, `lem8`, `lem9` and `lem10`. −60..−75 lines; Lean 0..+25.
- **F3:** Lemma 1 without stopping indices; deferred because of its Lean cost.
