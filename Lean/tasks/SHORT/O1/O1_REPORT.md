# O1a report (worker O1, 2026-12-08/09). HEDGE branch `lean/thm1-short-o1`, NOT built

Desktop builds were suspended by HQ order before my build ran, so **nothing here is compiled**. The lead builds on NOTS.

## Commits (in build order)
| phase | SHA | content |
|---|---|---|
| sizing | 2e2538d1 | `SIZING.md` |
| (a) | ee1c5b26 | O1a proof; Transfer still imported but unused (follows 9a4379c2) |
| (b) | 56e71d1b | `Dist/Transfer*` deleted, `etaSq_le`/`d_succ_le` removed, Transfer imports dropped |

**Module targets.** (a) `SmcBvs.ThmD.E2Raw SmcBvs.Dist.Dist1.Pointwise SmcBvs.Dist.Dist1 SmcBvs.ThmD.Proof`. Then (b): the same targets plus `SmcBvs.Dist.Dist1.Numeric` and the root `SmcBvs`, because the import set changes.
ThmS is not affected: it imports only `Dist1.{Prod,Meas,Noise}`, which are unchanged.

## Net delta (`lean_length.py --compare lean-thm2-original`, at 56e71d1b)
| scope | base code | now code | delta | raw base → now |
|---|---:|---:|---:|---:|
| Thm 1 (+ Cor 2(i)) | 14,298 | 13,123 | **−1,175** | 17,694 → 16,337 (−1,357) |
| Thm 2 (+ Cor 1) | 16,104 | 16,104 | +0 | 20,122 → 20,122 |
| whole library | 19,657 | 18,481 | −1,176 | 24,360 → 23,002 |

Phase (a) alone is +37 code lines for Thm 1. Most of that is the new leaf file `ThmD/E2Raw.lean`.
Thm 1 closure: 65 → 60 modules. No other module imported `Dist.Transfer*`. I checked this with `git grep` for the module name and for `transferBad|lemmaT|etaSq|Lval|gLoss|d_succ_le`; after (b), the only hit is a docstring.

## Statement guard
The guard baseline `tasks/SHORT/guard/files.sha256` is missing from every branch, so `statement_guard.sh --text-only` cannot run.
Instead, I compared the signature text of the six mains against `lean-thm2-original` (`theorem <name>` up to `:=`). All six are **IDENTICAL**.
No `def` or `structure` was edited, so the statement closure is untouched. `ThmD/Proof.lean` differs from 854013f3 only in l.145–156 (the `hG` block and the `hDist` call), as the lead asked.

## Changed signatures (old → new)
**`SmcBvs.dist1_good`** (`Dist/Dist1.lean`). The binders after `(tr.S0 n).card ≤ s →` change.
- old: `… (tr.S0 n).card ≤ s → ∀ G, (∀ X ∈ G, nonconst ∧ (E) ∧ (C) ∧ NDAvg …) → P(…) ≤ 3e^{-t/2} + P(X ∉ G)`
- new: `… (tr.S0 n).card ≤ s → (∀ j, MemLp (fun x => x j) 2 (tr.Px n)) → ∀ G, (∀ X ∈ G, nonconst ∧ (E) ∧ (C) ∧ NDAvg … ∧ ∀ (a : ℝ) (u : Fin (tr.p n) → ℝ), supSize u ≤ 2 * s + ⌈32 * t / Real.log n⌉₊ → ∫ x, (a + u ⬝ᵥ x) ^ 2 ∂(tr.Px n) ≤ 2 / n * ∑ i, (a + u ⬝ᵥ X i) ^ 2) → P(…) ≤ 3e^{-t/2} + P(X ∉ G)`
- These are unchanged: `Cs = √(C_X²+C_X/2+1+C_T)`, `C_T = 4(34(A+9)+2)` (now slack), `M0s = max M0 (2s)`, `n0 = max n_X 1600`, and the conclusion.
- In the proof, the bad set `TB` and `lemmaT` are gone. The union is now `B' ∪ Ibad ∪ FC ∪ FH`, with budget `2e^{-t} + 2e^{-t/2} ≤ 3e^{-t/2}`.

**`SmcBvs.D1.dH_sq_good`** (`Dist1/Pointwise.lean`).
- old: `(t CX CT) (s d) (_hCX) (ht) (hs) (hdd : d = min …) (hY) (hT : X ∉ transferBad …) (hI) (heta : etaSq … ≤ CT*(t/n)) S θ v hv hbad`
- new: `(t CX CT) (s) (_hCX) (hCT : 0 ≤ CT) (ht) (hs) (hL2 : ∀ j, MemLp …) (hE2 : ∀ a u, supSize u ≤ 2s+⌈32t/log n⌉₊ → ∫ (a+u⬝ᵥx)² ≤ 2/n Σ (a+u⬝ᵥXᵢ)²) (hY) (hI) S θ v hv hbad`
- The conclusion `dH² ≤ (CX²+CX/2+1+CT)(t/n)` is unchanged.

**Caller `thm_th_dist_window`** (`ThmD/Proof.lean`; the statement is unchanged).
- `hG` gains the `E₂` conjunct, proved by `E2_raw (hL2 n) (hvar n) hE2 a u (supSize_le_qwin_O1 hA0 hM1 hn3 hM0s ht1 ht2 htM hu)`.
- `hE2` is `DesConclusions` (ii), which the old proof discarded as `-`.
- `hDist` now also receives `(hL2 n)`.

**New leaf file `ThmD/E2Raw.lean`** (imports `Design.LDes`; imported by `Dist1.lean`, so `Proof.lean`'s import lines are untouched). It holds three lemmas:
- `E2_raw`: `E2 (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q (DX X) → supSize u ≤ q → ∫ (a+u⬝ᵥx)² ≤ 2/n Σ (a+u⬝ᵥXᵢ)²`. The proof substitutes `ã = a+Σuⱼmⱼ`, `wⱼ = sdⱼuⱼ` and applies `integral_shift_sq`.
- `window_O1`: `2s + ⌈32t/log n⌉ ≤ ⌈C_q M log n⌉` when `log n ≥ 3`, `M ≥ 1`, `0 ≤ t ≤ M log n`.
- `supSize_le_qwin_O1`: derives `log n ≥ 3` from `16 ≤ M0s`, `M0s log n ≤ t ≤ √n` (so `n ≥ 256`), then bounds the size by `q_n(M)`.

**Removed:** all of `Dist/Transfer{,/Comb,/Extend,/Ghost,/PropR,/Rad}.lean` (`lemmaT`, `transferBad`, `etaSq`, `Lval`, `gLoss`, …), plus `D1.etaSq_le` and `D1.d_succ_le`. None of these is paper-named, except that Lemma T is the paper's `lem:B-aux-transfer`.

## Unverified (no build ran)
All of the Lean code above is unverified. These are the spots most likely to need a fix:
- `Pointwise`:
  - `rw [← supSize_eq_card]` and `omega` over the filter cards (decidability instances);
  - `integral_mono_of_nonneg (Filter.Eventually.of_forall …)` with a `0 ≤ᵐ f` goal (`le_min zero_le_one (by positivity)` applied to `(0 : _ → ℝ) x`);
  - the `rw [… show ∀ z, 2/n*z/4 = z/n/2 …, hid]` step in `hmid`.
- `E2Raw.E2_raw`:
  - the `show` that unfolds `zstd` against `tr.mean`/`tr.sd`, then `field_simp [hsd j] <;> ring`;
  - `simp only [dotProduct, wzs, h, Finset.sum_add_distrib, ha']; ring`;
  - the final `rw [div_eq_mul_inv, mul_assoc]; congr 2`;
  - `rw [hx (X i)] <;> rfl`, which depends on `zrow (DX X) = zstd ∘ X` being defeq.
- `E2Raw.window_O1`: the `linarith` steps over the products `s*M` and `Cq*M`.
- `Proof.lean`: `(tr.affine tr.α tr.σ).Px n` vs `tr.Px n` and `(hvar n)`. These are defeq, since `ldes_window` already takes the same arguments.
- Mathematical risk is low. Lean-plumbing risk is moderate: probably a few tactic fixes, with no route change expected.

## STOP
None. No main statement or closure definition changes. No `Design/**` file is edited: `E2` is used as is.
`Dist1.lean` imports `ThmD.E2Raw`, which is an odd layering. It avoids touching `Proof.lean`'s import lines, and it can move to a `Proof.lean` import if the lead prefers.

## Constants (ledger)
- Lean `C_X = LX.Par.C = max{4(2C_d+4+C_P+Λ), C_v}` (`LemmaX/Constants.lean:116`). This equals `7776 + 4896A` when `Λ = 8C_P`, which gives **12,672 at A = 1**, matching X.md rather than the tex's 10,344.
- Lean `C_T = 4(34(A+9)+2) = 136A + 1232`. The paper has `4[34(A+7)+8] = 136A + 984`.
