# O1a sizing (worker O1, 2026-12-08) — estimates from reading the code; built numbers go in `O1_REPORT.md`

Branch `lean/thm1-short-o1` (base 854013f3 + `lean/short-cleanup` docs). HEDGE, not on the main line.

## 0. Plan in one paragraph
`dist1_good` keeps every constant (`C_T = 4(34(A+9)+2)`, `K = C_X²+C_X/2+1+C_T`, `Cs = √K`, `M0s`, `n0 = max n_X 1600`).
Its good-design clause gains one conjunct, the raw second-moment inequality at the Lemma-T level it already uses,
`∀ a u, supSize u ≤ 2s + ⌈32t/log n⌉ → ∫ (a + uᵀx)² dPₓ ≤ (2/n) Σᵢ (a + uᵀXᵢ)²`, and the moment assumption
`∀ j, MemLp (x ↦ x_j) 2 Pₓ` (for integrability). The transfer event `transferBad`, `lemmaT`, `etaSq`, `d`, `d+1 ≤ n`
leave the proof; the pointwise bound uses `min{1,Δ²/4} ≤ Δ²/4` and the new conjunct (η² = 0); `C_T` stays as slack
(`0 ≤ C_T t/n`). The caller (`thm_th_dist_window`) proves the conjunct on `E⁺_des(q_n(M))` from `E2` (already in
`DesConclusions` (ii), today discarded with `-` at `ThmD/Proof.lean:147`) by a short transport lemma in `ThmD`:
`ã = a + Σ u_j m_j`, `w_j = sd_j u_j`, `a + uᵀx = ã + wᵀζ(x)`, and the population identity
`∫ (ã + wᵀζ)² = ã² + wᵀΓw` is ALREADY in the library (`integral_shift_sq`, `Design/LDes.lean:157`, with `Gam_eq`
rfl, `zrow_DX` rfl). Window: `supSize u ≤ 2s + ⌈32t/log n⌉ ≤ ⌈C_q M log n⌉` (from `t ≤ M log n`, `log n ≥ 3`,
`C_q ≥ (6s+8)/log 2`), and `supSize u ≤ p` trivially, so `≤ q_n(M)`. No Design/** file is edited.

## 1. NET Lean line delta (estimate; confidence medium-high, ±60 code lines)
| item | raw lines | code lines |
|---|---:|---:|
| `Dist/Transfer.lean` + `Transfer/{Comb,Extend,Ghost,PropR,Rad}` deleted | −1,306 | −1,108 |
| `Dist1/Numeric.lean`: `d_succ_le`, `etaSq_le`, `import Transfer`, docstring lines | ≈ −112 | ≈ −95 |
| `Dist1.lean`: `d`/`hdn`/`hη`/`TB`/`hμTB`/TB branch/union term, docstring | ≈ −30 | ≈ −22 |
| `Dist1/Pointwise.lean`: `hT`/`heta`/`hdd` → E2-raw + MemLp hypotheses; `hint` reproved | ≈ +5 | ≈ +5 |
| `Dist1.lean`: new conjunct + `hL2` in statement, pass-through | ≈ +6 | ≈ +6 |
| `ThmD`: transport lemma (E2 → raw affine draw) | ≈ +30 | ≈ +25 |
| `ThmD`: window arithmetic `2s+⌈32t/log n⌉ ≤ ⌈C_q M log n⌉` + `n ≥ 256` | ≈ +20 | ≈ +18 |
| `ThmD/Proof.lean` caller: conjunct, `hL2 n` | ≈ +4 | ≈ +4 |
| root `SmcBvs.lean`: `import SmcBvs.Dist.Transfer` | −1 | −1 |
| **net, Thm 1 closure** | **≈ −1,385** | **≈ −1,170** (range −1,120 … −1,220) |
| **Thm 2 closure** | 0 | 0 |

Thm 1 baseline (lean-thm2-original): 14,298 code lines → ≈ 13,130 (≈ −8.2%).
Leaves Thm 1's closure = deletable from the library: `Dist.Transfer*` is imported only by `Dist.Dist1`,
`Dist.Dist1.Numeric` and the root `SmcBvs.lean` (evidence: `lean_length.py --graph`; `git grep -n "import
SmcBvs.Dist.Transfer"` → 3 hits outside Transfer itself: `SmcBvs.lean:22`, `Dist/Dist1.lean:2`,
`Dist/Dist1/Numeric.lean:2`; `git grep -lw "transferBad\|lemmaT\|etaSq\|Lval\|gLoss"` → only Dist1, Numeric,
Pointwise, Transfer*). Not used by NonVacuity, ThmS, Size/Tail. `Transfer.lean` imports full `Mathlib`, but
`Design/B1.lean`, `Hellinger/Reduction.lean` already import full `Mathlib` in the Thm 1 closure: no import loss.

## 2. Changed internal statements (the six mains: byte-identical; none touched)
- `SmcBvs.dist1_good` (`Dist/Dist1.lean:77`): new hypothesis `hL2 : ∀ j, MemLp (fun x => x j) 2 (tr.Px n)`; the
  G-clause gains the conjunct `∀ a u, supSize u ≤ 2*s + ⌈32*t/log n⌉₊ → ∫ (a + u ⬝ᵥ x)^2 ∂Pₓ ≤ 2/n * Σᵢ (a + u ⬝ᵥ X i)^2`.
  Conclusion, `Cs`, `M0s`, `n0`, remainder unchanged. No longer distribution-free (as CPA §11 says).
- `SmcBvs.D1.dH_sq_good` (`Dist1/Pointwise.lean:58`): drops `d`, `hdd`, `hT`, `CT`-via-`heta`; gains the raw E2
  instance + `hL2`; conclusion text `≤ (CX²+CX/2+1+CT)·(t/n)` kept (with `0 ≤ CT`).
- Removed: `D1.d_succ_le`, `D1.etaSq_le` (`Dist1/Numeric.lean`), all of `Dist/Transfer*` (`lemmaT`, `transferBad`,
  `etaSq`, `Lval`, `gLoss`, …).
- New: one transport lemma and one window lemma in `ThmD/Proof.lean` (or a new leaf `ThmD/E2Raw.lean`).
- `thm_th_dist_window` statement unchanged (main); its proof supplies the conjunct and `hL2 n`.
- Not touched: `Dist1.{Meas,Prod,Noise}` (the ThmS-shared modules), all of ThmS, Design/**, Hellinger/**, LemmaX/**.

Lead's place list: `Dist1.lean` l.77–91 ✔ (hypothesis); l.94–98 ✘ for O1a (C_T, K, Cs stay; O1b would change
them); l.151–157 partly (only l.151 `TB` goes; Ibad/FC/FH stay); l.198–215 ✔ (TB branch l.208–209 and the union
shape l.202); ALSO l.116–127 (`d`, `hdn`, `hη`), l.175–179 (`hμTB`), l.239 (call), l.253–283 (union bookkeeping; the
`3e^{-t}` budget becomes `2e^{-t}`, final bound unchanged). `ThmD/Proof.lean` l.61 ✘ (call unchanged; `dist1_good`'s
inputs are the same), l.141–153 ✔ (l.147 keeps E2 instead of `-`; hG gains the conjunct; l.153 passes `hL2 n`).
`Pointwise` l.66 ✔, l.106 ✔, also l.59–62 (params), l.96–109 (support count → `supSize`). `Numeric` l.2 ✔, l.83 ✔
(`etaSq_le` l.81–164 goes whole, and `d_succ_le` l.57–79). `E2` (`Design/B2.lean:279`) ✔ used as is, not edited.

## 3. Risk
- Transport (standardisation): LOW. `integral_shift_sq` (LDes:157) is exactly `∫(ã+wᵀζ)² = ã² + wᵀΓw` under the
  same `MemLp` hypothesis; `E2` is stated with `zrow (tr.mean) (tr.sd)` and `Gam_eq`/`zrow_DX` are `rfl`. Needs
  `sd_j ≠ 0` (from `hvar`, at hand in the caller) for `u_j x_j = u_j m_j + (u_j sd_j) ζ_j` and `supSize w = supSize u`.
- Intercept: none — E2 quantifies over all `a`; `u = 0` also covered (no division by `wᵀΓw`).
- Measurability: LOW — `integral_mono_of_nonneg` needs only integrability of `Δ²` (from `MemLp`), not of `min`.
- Window at the call site: LOW-MEDIUM. Lean's Lemma X size clause is `|S| ≤ s₀ + ⌈32t/log n⌉` (not `m_n(t)`), so
  the chain is `|supp u| ≤ |S| + s₀ ≤ 2s + ⌈32t/log n⌉ ≤ ⌈C_q M log n⌉`; needs `log n ≥ 3`, derived in the caller
  from `16 log n ≤ t ≤ √n` (⇒ `n ≥ 256`), `t ≤ M log n` (`htM`, already there), `M ≥ 1`.
- Overall chance of a clean build without a STOP: ≈ 85%. A STOP is unlikely (no main or closure definition moves).

## 4. Hours
Proof edits ≈ 1.5 h; desktop module builds (Dist1 + ThmD.Proof; Transfer no longer built) ≈ 0.5–1 h incl. lock waits;
removal + rebuild ≈ 0.5 h. ≈ 3 h to a desktop module PASS; check.sh-final on NOTS another ≈ 1.5–2 h (lead).

## 5. Constants for the ledger
- Lean `C_T = 4(34(A+9)+2)` (`Dist1.lean:94`, `Numeric.etaSq_le`) vs paper `4[34(A+7)+8]`: Lean's is
  4(34A+308) = 136A+1232; paper's 136A+984. Kept in `C_⋆` under O1a (slack).
- Lean `C_X` = `LX.Par.C = max{4(2C_d + 4 + C_P + Λ), C_v}` (`Dist/LemmaX/Constants.lean:116`), with `C_d = 34`,
  `C_x = 34(A+1)+2`, `C_A′ = 4A+6`, `C_P = 34·C_A′+4 = 136A+208`, `Λ = max{32C_x, 8C_P, 8(M+M′), 48/log 2}`,
  `C_v = 2(b̄ + 5 + C_Q + 6)`, `C_Q = C_P + 2√(2C_xΛ) + Λ`, `b̄ = 0.04(M+1)`. When `8(M+M′) ≤ 8C_P`:
  `Λ = 8C_P = 1088A+1664`, `C_X = 4(280+136A+Λ) = 7776 + 4896A`; at **A = 1: C_X = 12,672** (= X.md's value; C_v ≈ 8,697
  is smaller). So Lean follows X.md (12,672), not the tex (10,344).

## 6. CPA_PLAN §11 vs the Lean code
- §11 routes the support through `|S| ≤ m_n(t)` (core (2c)); Lean's Lemma X has the size clause `⌈32t/log n⌉`
  (`C′ = 32`), so the Lean chain is `2s + ⌈32t/log n⌉ ≤ q_n(M)`. Same idea, different arithmetic; ~15 lines.
- §11 "transported from population-standardised coordinates": the transport exists in Lean almost entirely
  (`integral_shift_sq`); the new code is the change of variables `(a,u) ↦ (ã,w)`, ≈ 25 lines (not 100–200).
- §11 says `Dist1.lean` l.77–91 changes: yes, plus the hypothesis `MemLp` (A4 moments) as a separate argument.
- The 1,306 gross lines are also net-deletable from the library (no other user).
