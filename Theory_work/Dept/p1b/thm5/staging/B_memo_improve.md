# Commit B, unit BC: (E1)–(E7) and Lemma `A7:improve` (B3, B4, B5-improve). HELD

Draft: `staging/B_improve.tex`, blocks I1–I7. Each block is a drop-in for a named range. "Base" means main 8701b940,
793 lines. "Current" means HEAD 5385deed3, where commit A has landed and A7 has 715 lines. Status: held until the
Thm 5 Lean freeze; nothing is committed. Builds were scratch only.

## 1. Line deltas and build

| Block | Item | Base lines | Current lines | Old → new | Δ |
|---|---|---|---|---|---|
| I1 | B3 + B5: (E4) and (E6) dropped; (E5)→(E4), (E7)→(E5) | 353–377 | 346–370 | 25 → 20 | −5 |
| I2 | B5: statement says `P*(𝒢_n^c) → 0` | 440–441 | 433–434 | 2 → 2 | 0 |
| I3 | B3: (C.1) fit part by Sherman–Morrison | 466–474 | 459–467 | 9 → 9 | 0 |
| I4 | B5 follow-on: (C.4)(g) uses `ε*_n` of the new `A7:design` | 527–529 | 520–522 | 3 → 3 | 0 |
| I5 | B4: (C.7a), (C.7b) from one chain | 562–578 | 555–571 | 17 → 16 | −1 |
| I6 | B5: old (E6) fact proved where used, in (C.9) | 602–603 | 595–596 | 2 → 2 | 0 |
| I7 | B5: (C.10) without the list of tests | 610–640 | 598–628 | 31 → 11 | −20 |
| | **Total** | | | **89 → 63** | **−26** |

By item (source lines): B3 −3 (only the (E4) item; I3 keeps its length, see §2), B4 −1, B5-improve −22.

**Build.** I built `HEAD:Manuscript/jrssb_draft` in a scratch directory three times: A alone, A + BC, and A + BC +
`B_design.tex` (18:13 version). Each build gave 180 pages, 0 errors, 0 undefined references or citations, 0 multiply
defined labels, and the same overfull/underfull count (2/2) as A alone. Where A7 ends:

- after A: p.161, line 10 of 50, about 161.20;
- after A + BC: p.160, line 32 of 49, about 160.65.

So BC saves **−0.55 pp** (about 27 printed lines). I4 needs the new `A7:design`: with the old design lemma, `ε*_n` is
undefined. With BD's draft spliced in, no `C_D` is left in A7.

**Splice notes outside this unit.**
1. If the renumbering in I1 is kept, change `(E7)` to `(E5)` at base l.319, 328 and 733 (current l.315, 324, 714).
   These lines belong to U1 and U3, so this unit does not edit them. The zero-edit alternative is to keep the tags
   (E1), (E2), (E3), (E5), (E7) as they are: undo the two `replace` calls in I1 and the outside lines stay as they are.
2. The header comment at l.5 (current l.5) still names `\check y, \check x augmented vectors of (C.1)`. They are gone
   after B3, so delete that phrase. It is a comment and does not print.
3. Lean comment: `Thm5/ScoreInsert.lean` names "fact (E4)" in its docstring. Ask the Lean lead to update it at the freeze.

## 2. B3: the (C.1) fit identity by a rank-one update

**Algebra, checked line by line.**
- Notation already in place: `H_S = I + (n+1)G_S`, `z_S = X_Sᵀy`, `Q_S = yᵀy − n z_SᵀH_S⁻¹z_S` (main text l.112–114),
  and `(n+1)H_S⁻¹ = (G_S + ε₀I)⁻¹` (the determinant step).
- So `B_S = I − (n+1)X_S H_S⁻¹X_Sᵀ`, and `yᵀB_Sy = yᵀy − (n+1)z_SᵀH_S⁻¹z_S`. Hence `(yᵀy + n yᵀB_Sy)/(n+1) = Q_S`.
- `{I + (n+1)X_SX_Sᵀ}X_S = X_S{I + (n+1)G_S} = X_SH_S`, so `{I + (n+1)X_SX_Sᵀ}B_S = I + (n+1)X_SX_Sᵀ − (n+1)X_SX_Sᵀ = I`.
  Thus `B_S = {I + (n+1)W_S}⁻¹ ≻ 0` with `W_S = X_SX_Sᵀ`, `c_j ≥ 0`, and the same holds at `S⁺`. For `S = ∅`:
  `B_∅ = I`, `Q_∅ = yᵀy`.
- `W_{S⁺} = W_S + x_jx_jᵀ`. Sherman–Morrison, with `A = I + (n+1)W_S`, `u = (n+1)x_j`, `v = x_j` and
  `1 + (n+1)c_j > 0`, gives `B_{S⁺} = B_S − (n+1)B_Sx_jx_jᵀB_S/{1 + (n+1)c_j}`. This equals PLAN's
  `B_S − B_Sx_jx_jᵀB_S/(ε₀ + c_j)`: divide the top and bottom by n+1.
- `Q_S − Q_{S⁺} = (n/(n+1))·yᵀ(B_S − B_{S⁺})y = n(x_jᵀB_Sy)²/{1 + (n+1)c_j}`. Multiplying the top and bottom of `Δ_j`
  by n gives the same thing, so this is `Δ_j`. ✓

**Old → new step map.**

| Old (base l.466–474) | New (I3) |
|---|---|
| `f_S`, its minimiser, `min f_S = Q_S` | kept, in 1.5 lines (needed by (C.5): `Q̃_S = min f̃_S`) |
| `f_S = ‖y̌ − X̌_Sv‖²` in ℝ^{n+n+p}; the columns `x̌_l` are linearly independent | gone |
| (E4): adding `x̌_j` lowers the RSS by `(x̌ᵀ(I−P̌)y̌)²/‖(I−P̌)x̌‖²` | `Q_S = (yᵀy + n yᵀB_Sy)/(n+1)` and `B_S = (I + (n+1)W_S)⁻¹` |
| five Gram identities of the augmented design → numerator and denominator | Sherman–Morrison at `W_{S⁺} = W_S + x_jx_jᵀ`, one display |
| `Q_{S⁺} = Q_S − Δ_j` | `Q_S − Q_{S⁺} = Δ_j` (same identity) |

The display `A7:C1`, the prior step and the determinant step are byte-identical. I3 keeps 9 source lines: an
inline version took 7, but TeX stretched its line badly, so the Sherman–Morrison step is a display (no line is
overfull or underfull in the build). The saving is the (E4) item (−3) plus a shorter printed (C.1): the old augmented
narrative was about 9 printed lines and the new one is about 7.

**Lean delta.** The Lean has already taken this route. `Lean/SmcBvs/Thm5/ScoreInsert.lean` (`lean/thm5`
@403bb2046, no `sorry`) proves `QS_insert` by `Qscore_eq_inv`, `BIns_eq_inv` (through `inv_eq_one_sub_smoother`),
`gram_insert`, `quadInv_step` and `quad_inv_add_rankOne`. So B3 makes the paper match the Lean.
- **Bypassed, never formalised:** the augmented regression in ℝ^{n+n+p}, the linear independence of the `x̌_l`, and
  the projection update. The inventory's `Matrix.add_mul_mul_inv_eq_sub` is not needed either: the Lean uses its own
  `quad_inv_add_rankOne`.
- **Unused:** (E4).
- **Lean LOC change:** 0, because the work is done. The docstring comment needs the refresh from §1.
- **Not changed:** the paper's determinant step stays the Schur complement (PLAN). The Lean's `DS_insert` uses
  `DW_step` (the matrix determinant lemma on `W`). The statements are the same, so no lock is affected.

**Lean sketch (as in `ScoreInsert.lean`).**
```lean
lemma Qscore_eq_inv : Qscore n A Y = (Y⬝ᵥY + n * Y⬝ᵥ(((n+1)•(A*Aᵀ)+1)⁻¹ *ᵥ Y)) / (n+1)
lemma BIns_eq_inv : BIns D S = ((n+1) • (Aof D S * (Aof D S)ᵀ) + 1)⁻¹      -- inv_eq_one_sub_smoother
lemma gram_insert (hj : j ∉ S) : X_{S⁺} X_{S⁺}ᵀ = X_S X_Sᵀ + vecMulVec x_j x_j
lemma quad_inv_add_rankOne : yᵀ(M + c•xxᵀ)⁻¹y = yᵀM⁻¹y - c(xᵀM⁻¹y)²/(1 + c xᵀM⁻¹x)   -- Sherman–Morrison
lemma quadInv_step : the case M = (n+1)•W + 1, c = n+1   -- 1 + (n+1)c_j ≠ 0 by uVal_nonneg
theorem QS_insert (hj : j ∉ S) : QS D (insert j S) = QS D S - deltaIns D S j := by
  rw [Qscore_eq_inv, Qscore_eq_inv, gram_insert hj, quadInv_step, ← cIns_eq_uVal]; field_simp; ring
theorem log_gamma_insert := modelPrior_insert_div + DS_insert (DW_step) + QS_insert   -- display A7:C1
```

**Downstream uses.** (C.2) uses `c_j ≥ ‖(I−P_S)x_j‖² ≥ 0` and `c_j ≤ a_j`, both from the unchanged definition of
`B_S`. (C.3) uses `Q_S`, `Δ_j` and the scaling `Q̃ = κ²Q`, which the identity does not affect. (C.5) uses
`Q̃_S = min_v f̃_S(v)`, kept. (C.6) uses `B_S = (I−P_S) + R_S`, from the unchanged definition. Nothing else cites
(E4); `git grep` finds it in A7 l.470–471 only.

## 3. B4: (C.7a) and (C.7b) from one chain

**Algebra, checked line by line.** With `j*` the maximiser of `|(G̃t_M)_j| = d_j|α_j|`:
- `r = t_MᵀG̃t_M = Σ_M t_j(G̃t_M)_j ≤ ‖t_M‖₁ d_{j*}|α_{j*}|` and `d_{j*} ≤ √(n−1)`, so `|α_{j*}| ≥ r/(‖t_M‖₁√(n−1))`.
- `r ≥ (n−1)λ_n‖t_M‖₂²` by (E2) and (E1). Also `‖t_M‖₂² = Σ t_j² ≥ min_M|t_j|·Σ|t_j|`. Together these give
  `|α_{j*}| ≥ √(n−1)·λ_n·min_M|t_j|`. The last step to `(1−ε₁)φC_β√ℓ_n` is unchanged.
- From the first bound, `‖t_M‖₁ ≤ √|M|·‖t_M‖₂ ≤ √s·‖t_M‖₂` and `‖t_M‖₂ ≤ √(r/((n−1)λ_n))` give
  `|α_{j*}| ≥ r/(√s‖t_M‖₂√(n−1)) ≥ √(λ_n r/s)`. ✓
- Strict positivity: `t_j ≠ 0` on `S₀` on `ℰ_n`, and `d_j² ≥ (n−1)λ_n > 0`.

**Old → new step map.**

| Old | New |
|---|---|
| (C.7a): `‖G̃t‖₂/(√|M|√(n−1))`, then `λ_min(G̃)‖t‖₂/(…)`, then `√(n−1)λ_n min|t_j|`. Two rows (`multline`) | (C.7a): `r/(‖t‖₁√(n−1))`, then `√(n−1)λ_n min|t_j|`, then the same final bound. One row (`equation`) |
| (C.7b): a separate argument from `r ≤ ‖t‖₁|(G̃t)_{j*}|` | (C.7b): the first bound of (C.7a) plus Cauchy–Schwarz |

`A7:amp1` and `A7:amp2` keep their labels, tags, the same `j*` and both final bounds. The middle term
`√(n−1)λ_n min|t_j|` survives. The "class s₀=1" paragraph (current l.664: "(C.7a) holds with φb_min in place of
φ²b_min") cites that term, so it is still valid.

**Length: below PLAN.** The saving is −1 source line and one printed row (the display goes from two rows to one),
against PLAN's −3. The route is correct and costs nothing, and it is the inventory's own C.7 route, so I adopted it. If
the manager wants zero risk on a locked display for one line, I5 can be dropped and the base text kept.

**Lean delta.**
- **Bypassed:** `‖G̃t‖₂ ≥ λ_min(G̃)‖t‖₂`, an operator-norm bound for the residual Gram, and `max_j|v_j| ≥ ‖v‖₂/√|M|`.
- **Used elsewhere anyway:** the Rayleigh bound `tᵀG̃t ≥ (n−1)λ_n‖t‖²` (needed for (C.7b) and (C.9)), Cauchy–Schwarz
  `‖t‖₁ ≤ √s‖t‖₂`, and `d_j ≤ √(n−1)`.
- **New scalar fact:** `‖t‖₂² ≥ ‖t‖₁ min|t_j|`.
- Inventory row "C.7" already prescribes this route (`TS.signal_lower` proof restricted to `GapSupp`, `colProj_orth`,
  `colProj_mulVec_mem`, `colProj_least_squares`, `gram_floor_of_gapSupp`, `le_lambdaMin_iff`). Against a formalisation
  that follows the old paper, it saves −50..−100 LOC. Against the Lean lead's actual plan it saves 0.

**Lean sketch (`ImproveBounds.lean`, D4).**
```lean
have hR  : ∀ t, (n-1)*λn*‖t‖^2 ≤ t ⬝ᵥ G̃ *ᵥ t          -- (E2)+(E1): GapSupp floor, le_lambdaMin_iff
have hr  : r = t ⬝ᵥ G̃ *ᵥ t ∧ ∀ j ∈ M, d j * α j = (G̃ *ᵥ t) j   -- colProj_orth, colProj_mulVec_mem
obtain ⟨j⋆, hj⋆, hmax⟩ := M.exists_max_image (fun j => |(G̃ *ᵥ t) j|) hMne
have h1 : r ≤ (∑ j in M, |t j|) * (d j⋆ * |α j⋆|) := by   -- Σ t_j(G̃t)_j ≤ Σ|t_j|·max
  rw [hr.1]; exact (Finset.sum_le_sum fun j hj => (abs_mul_le…)).trans (by gcongr; exact hmax …)
have hd : d j⋆ ≤ √(n-1)                                  -- ‖(I-P)x‖ ≤ ‖x‖, ‖x_j‖² = n-1
have h2 : (∑ j in M, |t j|) * (M.inf' _ (|t ·|)) ≤ ∑ j in M, t j ^ 2   -- Finset.sum_le_sum
have h3 : ∑ j in M, |t j| ≤ √s * ‖t‖                    -- Finset.sum_mul_sq_le_sq_mul_sq, |M| ≤ s
amp1 : from h1, hd, hR, h2 (div_le_div_of_nonneg_left …); amp2 : from h1, hd, h3, hR (Real.sqrt_le_sqrt …)
```

## 4. B5, the improve part: `P*(𝒢_n^c) → 0`, (C.10) without the list of tests, (E6) dropped

**Changes.**
- (I2) The statement of `A7:improve` gives events `𝒢_n` with `P*(𝒢_n^c) → 0`, and keeps "for n ≥ n_C, on 𝒢_n every S
  …". The explicit `4/n + 2/log²n + 2/log n` is gone from the statement.
- (I7) In (C.10), by (f), (g) and `τ_n² ≤ 2uℓ_n`, every numerical inequality that (C.4)–(C.9) use for `n ≥ n_C`
  follows from an inequality between deterministic sequences in n built from `(s,u,A,L,φ,κ̄,C_β)`.
  - Each holds eventually: the envelopes `ε*_n`, `d*_n`, `q*_n` and the bounds they give on `ε₁`, `ε₂` tend to 0, the
    bound on `τ_n` is `O(√log n)`, `log n → ∞`, and `η₀ > 0` is fixed.
  - So `n_C` is the least index ≥ max{n_D, n_β, 2(s+u)} from which all of them hold. It is deterministic and uniform
    in S, in the data and in p, which is what judge item J5-2 asked for.
  - The (C.10) text closes with `P*(𝒢_n^c) ≤ P*(ℰ_n^c) + 2/log²n + 2/log n → 0`, by `A7:design` and (C.4)(c),(d).
    (C.4)(c),(d) keep their per-item budgets; they are what proves → 0.
- (I1, I6) (E6) is dropped. Chebyshev is already named in (C.4)(c), and `log(1/(1−x)) ≥ x` is already stated in
  (C.3). `nr/(n+r) ≥ ½min{n,r}` is now proved in (C.9) as "(as n+r ≤ 2max{n,r})". Markov is named wherever it is
  used.
- (I4, requested by the manager after BD's rewrite) (C.4)(g) now says `ε_n ≤ ε*_n (Lemma A7:design)` in place of
  `ε_n ≤ C_DL²√((A+1)log n/n)`. Its role is unchanged: the uniform bound that keeps `n_C` uniform. In (C.10), `ε*_n`
  replaces `E*_n`; no `C_D` is left.
- `n_D` is kept, as PLAN says. In BD's lemma `ℰ_n := ∅` for `n < n_D`, so `n_D` is redundant in `A7:improve` but
  harmless. If BD drops the name, write max{n_β, 2(s+u)}.

**Old → new step map.**

| Old | New |
|---|---|
| Statement: `P*(𝒢_n^c) ≤ 4/n + 2/log²n + 2/log n` for n ≥ n_C | `P*(𝒢_n^c) → 0` |
| (C.10) ¶1: the definition of `n_C` and its dependence | kept, in 2 sentences |
| (C.10) ¶2: `l_n^±`, `E*_n`, `t*_n`, `a*_n`, `b*_n`; three numbered lists of tests | one sentence: deterministic by (f), (g); eventually true for the four stated reasons |
| (C.10) ¶3: "every test holds eventually …", `P*(𝒢^c) ≤ 4/n + …` | kept; the bound reads `≤ P*(ℰ^c) + 2/log²n + 2/log n → 0` |
| (E6) | its three facts named or proved where they are used |
| (C.4)(g): `C_D` envelope | `ε*_n` envelope (from BD) |

Items (a)–(g) of `𝒢_n`, steps (C.1)–(C.10) with their numbers, and the labels `A7:C1`, `A7:C2`, `A7:C3`, `A7:C5`,
`A7:C6`, `A7:amp1`, `A7:amp2` are all kept.

I checked every inequality the old test list covered against the new sentence. Each one is deterministic after (f)
and (g), and holds eventually:
- (C.4)(d): `2log(2s2^s(u+1)) + 2log log n ≤ u log n`;
- (b), (e): `ε_n ≤ 1` and `log n ≤ √n`;
- (f): `(s+u)ε*_n ≤ φ²/2`, `(n−1)φ²/2 ≥ 1`;
- (C.6): n ≥ 3, which follows from 2(s+u) ≥ 4;
- (C.8): `φC_β a*_n + q*_n ≤ η₀/2`, the gain-factor test, and `η₀ l⁻_n/(2√2) > 1`;
- (C.9): `d*_n ≤ 1`, `q*_n ≤ 1`, `t*_n + 1 ≤ φlog n/(2√(2s))`, `2t*_n ≤ log n`, `√n log n + 3c_y ≤ n`,
  `(log n)² ≤ n`, `φ²(log n)²/(128s) > l⁺_n + 1`.

All the steps after "On 𝒢_n, n ≥ n_C, fix S" are in the `n ≥ n_C` regime. That is why (C.10) says "use for
n ≥ n_C" and not only "marked": the side conditions `ϱ_n ≤ 1`, `ε_d ≤ 1`, `(log n)² ≤ n` and `ℓ_n ≥ 1` are covered too.

**Lean delta.**
- **Unused as statements:** the numerical budget `4/n + 2/log²n + 2/log n`, and the test list (`a*_n`, `b*_n`, `l^±_n`,
  `t*_n`). The Lean may package its own onset with `TS.m_ev_NCond`, `TS.m_ev_pow`, `TS.m_ev_sqrt` and
  `LX.tendsto_log_div_sqrt_nat`. For (C.4)(c) it may use `LX.tail_N1` at `t = log n` in place of Chebyshev, with any
  budget that tends to 0.
- **Lean LOC change:** about 0, with less statement surgery. The `Tendsto` form is exactly what C2(i) and (ii) consume.

**Lean sketch (`Improve.lean`, D5).**
```lean
def Cond (n : ℕ) : Prop := (finite ∧ of the deterministic tests, in ε*_n, d*_n, q*_n, (A+½)log n, ½log n)
lemma cond_ev : ∀ᶠ n in atTop, Cond n := by     -- each conjunct by TS.m_ev_pow / m_ev_sqrt / tendsto_log_div_sqrt_nat
  filter_upwards [h₁, h₂, …] with n …           -- packaged as TS.m_ev_NCond
noncomputable def nC : ℕ := Nat.find (eventually_atTop.1 (cond_ev.and (eventually_ge_atTop (max nD (max nβ (2*(s+u)))))))
theorem improve : Tendsto (fun n => Ps (G n)ᶜ) atTop (𝓝 0) ∧ ∀ n ≥ nC, ∀ ω ∈ G n, ∀ S, … → ∃ j ∈ S₀ \ S, … := by
  refine ⟨?_, fun n hn ω hω S hS => ?_⟩
  · -- (G n)ᶜ ⊆ (E n)ᶜ ∪ Cc n ∪ (E n ∩ Dc n); measure_union_le twice; A7:design gives →0;
    -- (c) LX.tail_N1 (t = log n) or Chebyshev; (d) gaussianReal_abs_ge_le + union bound given the design (2/log n)
    exact squeeze_zero … (by simpa using (h_design.add (tendsto_c.add tendsto_d)))
  · exact case_split (r S ≤ (log n)^2) (C8 (Nat.find_spec …)) (C9 …)    -- (C.8)/(C.9) on Cond n
```

## 5. Downstream uses in A7, checked against the new statements

| Use | Needs | Still follows? |
|---|---|---|
| C2(i), current text after Z7 | "for n ≥ n_C, on 𝒢_n every S … improves" and `P*(𝒢_n^c) → 0` | yes: the event of (i) is contained in `𝒢_n^c` for n ≥ n_C, and its probability tends to 0 |
| C2(i′) | (i) | yes, unchanged |
| C2(ii) | `P*(F_n) ≤ P*(𝒢_n^c) + 2C_Er_n → 0` on `F_n ∩ 𝒢_n`, n ≥ n_C | yes, the display already has this form |
| Converse | `A7:improve` not used | not affected |
| `A7:s-search`, current text after Z7 | `P*(ℰ_n^c) → 0` from `A7:design`(i) under A1, A3, A4 | yes: BD's statement says "ℰ_n … (i), (ii) … use only A1, A3 and A4" |
| "The class s₀=1" (current l.664) | the middle term `√(n−1)λ_n min|t_j|` of (C.7a) | yes, kept (§3) |
| (C.8) and (C.9) | final bounds of (C.7a) and (C.7b); (E6) facts | yes; `nr/(n+r)` is now proved on the line |
| T(1), T(2) readings and (V0)(c) | (E7) | yes, as (E5) after the splice-note edit, or unchanged under the zero-edit alternative |
| `A7:design` Step 5 | (E3) | yes, the number is unchanged |
| Main text, App. B, B2 | none of the removed constants (PLAN grep: 0) | not affected |

## 6. Locked items (lock list §1.4) changed beyond what PLAN declares

1. **(E1)–(E7) tags.** PLAN declares that (E4) and (E6) are dropped. Renumbering the survivors (E5)→(E4) and
   (E7)→(E5) is not declared. It changes no content, but it needs three outside edits, and Lean comments that cite
   "(E7)" (Lean PLAN row C2, `OneIsland.lean`) would go stale. A zero-edit alternative exists (§1, note 1).
2. **(C.4)(g).** The content changes from `ε_n ≤ C_DL²√((A+1)log n/n)` to `ε_n ≤ ε*_n`. This follows from BD's B2/B5
   (C_D is removed) and was requested by the manager. It is not in PLAN's B5 line ranges.
3. **`A7:amp1` environment.** It changes from `multline` to a one-row `equation`, with the same label, tag and final
   bound. PLAN declares only "middle terms change".

Rejected or kept as base:
- I did not rewrite the determinant step by the matrix determinant lemma, which would save about one line. PLAN says
  unchanged, and the Lean already proves it its own way.
- No route was found wrong.
- B3 and B4 save less than planned: −3 and −1 source lines, against −5..−7 and −3.
