# Corollary 3 (`cor:coef`) `sorry` Ledger (`Lean/tasks/COR3/SORRY_LIST.md`)

Updated: `2026-12-09 18:25 CST` (code tip `41ab0e02f`; warm NOTS job 3167567, request `r15-final`, `check.sh` FINAL mode PASS).

## Remaining `sorry`s: **0**

| # | Main declaration (`SmcBvs`) | Paper label | Proof | Axioms (warm job, r15) |
|---|---|---|---|---|
| 1 | `cor_coef_Ia` | Cor 3 Part (I-a) | `Cor3.coef_Ia` (`PartIa.lean`) | propext, Classical.choice, Quot.sound |
| 2 | `cor_coef_Ib` | Cor 3 Part (I-b) | `Cor3.coef_Ib` (`PartIb.lean`) | propext, Classical.choice, Quot.sound |
| 3 | `cor_coef_IIa_transfer` | Cor 3 Part (II-a) transfer / Thresholds | `Cor3.coef_IIa_transfer` (`PartIIa.lean`) | propext, Classical.choice, Quot.sound |
| 4 | `cor_coef_IIa` | Cor 3 Part (II-a) | `Cor3.coef_IIa` (from the window main) | propext, Classical.choice, Quot.sound |
| 5 | `cor_coef_IIa_window` | Cor 3 Part (II-a) `n₁(M)` | `Cor3.coef_IIa_window` (from the transfer main) | propext, Classical.choice, Quot.sound |
| 6 | `cor_coef_IIb` | Cor 3 Part (II-b) | `Cor3.coef_IIb` (`PartIIb.lean`) | propext, Classical.choice, Quot.sound |

Source audit (same run): `sorry` 0, `admit` 0, `native_decide` 0, `axiom` 0. The 18 earlier mains keep the 3 standard axioms.
This is warm-job (development) evidence. Gate evidence = cold FINAL-mode job 3168256 at `41ab0e02f`: pending at the
time of writing.
