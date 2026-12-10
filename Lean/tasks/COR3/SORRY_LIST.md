# Corollary 3 (`cor:coef`) `sorry` Ledger (`Lean/tasks/COR3/SORRY_LIST.md`)

Updated: `2026-12-09 17:52 CST` (branch `lean/cor3`; warm NOTS job 3167567, request `r07-proof`, `check.sh --allow-sorry`).

## Remaining `sorry`s: **2** (both in `Lean/SmcBvs/Cor3/Proof.lean`; every other `Cor3/` file has 0)

| # | Main declaration (`SmcBvs`) | Paper label | Status | Axioms (warm job, r07) |
|---|---|---|---|---|
| 1 | `cor_coef_Ia` | Cor 3 Part (I-a) | **PROVED** (`Cor3.coef_Ia`, `PartIa.lean`) | propext, Classical.choice, Quot.sound |
| 2 | `cor_coef_Ib` | Cor 3 Part (I-b) | **OPEN** (`sorry`; W3-Ib writing `PartIb.lean`) | + sorryAx |
| 3 | `cor_coef_IIa_transfer` | Cor 3 Part (II-a) transfer / Thresholds | **PROVED** (`Cor3.coef_IIa_transfer`, `PartIIa.lean`) | propext, Classical.choice, Quot.sound |
| 4 | `cor_coef_IIa` | Cor 3 Part (II-a) | **PROVED** (`Cor3.coef_IIa`, from the window main) | propext, Classical.choice, Quot.sound |
| 5 | `cor_coef_IIa_window` | Cor 3 Part (II-a) `n₁(M)` | **PROVED** (`Cor3.coef_IIa_window`, from the transfer main) | propext, Classical.choice, Quot.sound |
| 6 | `cor_coef_IIb` | Cor 3 Part (II-b) | **OPEN** (`sorry`; W3-IIb writing `PartIIb.lean`) | + sorryAx |

Evidence so far is from the warm iteration job (development). CP/FINAL evidence comes only from the cold stage job.
