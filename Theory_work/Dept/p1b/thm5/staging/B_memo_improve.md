# Commit B, unit BC: (E1)–(E7) and Lemma `A7:improve` (B3, B4, B5-improve). HELD

Draft: `staging/B_improve.tex`, blocks I1–I4, I6, I7. Each block is a drop-in for a named range. "Base" means main
8701b940, 793 lines. "Current" means HEAD 67f8b65ed, where A7 has 716 lines (commit A and the s₀=1 fix). Status: held
until the Thm 5 Lean freeze; nothing is committed. Builds were scratch only.

**Revision 2 applies the manager's rulings.**
1. The (E) tags are not renumbered.
2. `A7:amp1` stays in the base `multline` form. With that form B4 saves nothing, so I5 is withdrawn and the base text
   is kept; the variant is in §3.
3. The exact replacement for the header comment is in §1.
4. Lock v1 §5: nothing here relies on `A7:design`(i) becoming "→ 0" (§4).

## 1. Line deltas and build

| Block | Item | Base lines | Current lines | Old → new | Δ |
|---|---|---|---|---|---|
| I1 | B3 + B5: (E4) and (E6) dropped; (E1), (E2), (E3), (E5), (E7) keep their tags | 353–377 | 346–370 | 25 → 20 | −5 |
| I2 | B5: the statement says `P*(𝒢_n^c) → 0` | 440–441 | 433–434 | 2 → 2 | 0 |
| I3 | B3: (C.1) fit part by Sherman–Morrison | 466–474 | 459–467 | 9 → 9 | 0 |
| I4 | B5 follow-on: (C.4)(g) uses `ε*_n` of the new `A7:design` | 527–529 | 520–522 | 3 → 3 | 0 |
| (I5) | B4: withdrawn, base (C.7) kept | 562–578 | 555–571 | 17 → 17 | 0 |
| I6 | B5: the old (E6) fact is proved where it is used, in (C.9) | 602–603 | 595–596 | 2 → 2 | 0 |
| I7 | B5: (C.10) without the list of tests | 610–640 | 598–628 | 31 → 11 | −20 |
| | **Total** | | | **72 → 47** | **−25** |

By item (source lines): B3 −3 (the (E4) item), B4 0 (withdrawn), B5-improve −22. A7 goes from 716 to 691 lines,
before the other B units.

**Build.** I built `HEAD` 67f8b65ed in a scratch directory three times: A alone, A + BC, and A + BC + `B_design.tex`
(18:47 version). Each build gave 0 errors, 0 undefined references or citations, 0 multiply defined labels, and the same
overfull/underfull count (3/2) as A alone. Where A7 ends:

| Build | Paper pages | A7 ends |
|---|---|---|
| A alone | 178 | p.158, line 28 of 52 (≈158.54) |
| A + BC | 177 | p.157, line 50 of 52 (≈157.96) |
| A + BC + BD | 177 | p.158, line 3 of 47 (≈158.06) |

So BC alone saves **−0.58 pp**. The round-1 build at the older HEAD gave −0.55 pp; the figure moves with the page
breaks, so read it as about −0.55 pp. Together with BD it is −0.48 pp.

I4 needs the new `A7:design` for `ε*_n`. With BD spliced in, A7 has no `(E4)`, `(E6)` or `C_D` left.

**Splice notes outside this unit.** Only one: the header comment at l.5, which prints nothing. No `(E…)` citation
outside the unit changes.
- Old line (base l.5 = current l.5, exact):
  `%   \check y, \check x  augmented vectors of (C.1);  \tilde y := \kappa y is the response in noise units;`
- New line (exact):
  `%   \tilde y := \kappa y is the response in noise units;`

Lean comment (not a paper edit): `Thm5/ScoreInsert.lean` cites "fact (E4)" in its docstring. Ask the Lean lead to
refresh it at the freeze.

## 2. B3: the (C.1) fit identity by a rank-one update

**Algebra, checked line by line.**
- Notation in place: `H_S = I + (n+1)G_S`, `z_S = X_Sᵀy`, `Q_S = yᵀy − n z_SᵀH_S⁻¹z_S` (main text l.112–114), and
  `(n+1)H_S⁻¹ = (G_S + ε₀I)⁻¹` (determinant step).
- So `B_S = I − (n+1)X_SH_S⁻¹X_Sᵀ` and `yᵀB_Sy = yᵀy − (n+1)z_SᵀH_S⁻¹z_S`. Hence `(yᵀy + n yᵀB_Sy)/(n+1) = Q_S`.
- `{I + (n+1)X_SX_Sᵀ}X_S = X_SH_S`, so `{I + (n+1)X_SX_Sᵀ}B_S = I`.
  - So `B_S = {I + (n+1)W_S}⁻¹ ≻ 0` with `W_S = X_SX_Sᵀ`, and `c_j ≥ 0`.
  - The same holds at `S⁺`.
  - For `S = ∅`: `B_∅ = I` and `Q_∅ = yᵀy`.
- `W_{S⁺} = W_S + x_jx_jᵀ`. Sherman–Morrison, with `A = I + (n+1)W_S`, `u = (n+1)x_j`, `v = x_j` and
  `1 + (n+1)c_j > 0`, gives `B_{S⁺} = B_S − (n+1)B_Sx_jx_jᵀB_S/{1 + (n+1)c_j}`. This equals PLAN's
  `B_S − B_Sx_jx_jᵀB_S/(ε₀ + c_j)`: divide the top and bottom by n+1.
- `Q_S − Q_{S⁺} = (n/(n+1))·yᵀ(B_S − B_{S⁺})y = n(x_jᵀB_Sy)²/{1 + (n+1)c_j}`. Multiplying the top and bottom of `Δ_j`
  by n gives the same thing, so this is `Δ_j`. ✓

**Old → new step map.**

| Old (base l.466–474) | New (I3) |
|---|---|
| `f_S`, its minimiser, `min f_S = Q_S` | kept (needed by (C.5): `Q̃_S = min f̃_S`) |
| `f_S = ‖y̌ − X̌_Sv‖²` in ℝ^{n+n+p}; the columns `x̌_l` are linearly independent | gone |
| (E4): adding `x̌_j` lowers the RSS by `(x̌ᵀ(I−P̌)y̌)²/‖(I−P̌)x̌‖²` | `Q_S = (yᵀy + n yᵀB_Sy)/(n+1)` and `B_S = (I + (n+1)W_S)⁻¹` |
| five Gram identities of the augmented design → numerator and denominator | Sherman–Morrison at `W_{S⁺} = W_S + x_jx_jᵀ`, one display |
| `Q_{S⁺} = Q_S − Δ_j` | `Q_S − Q_{S⁺} = Δ_j` |

The display `A7:C1`, the prior step and the determinant step are byte-identical. I3 keeps 9 source lines. An inline
version took 7, but TeX stretched its line badly, so the Sherman–Morrison step is a display. The saving is the (E4)
item (−3) plus a shorter printed (C.1): about 7 printed lines against 9.

**Lean delta.** The Lean has already taken this route. `Lean/SmcBvs/Thm5/ScoreInsert.lean` (`lean/thm5` @403bb2046,
no `sorry`) proves `QS_insert` from `Qscore_eq_inv`, `BIns_eq_inv` (through `inv_eq_one_sub_smoother`), `gram_insert`,
`quadInv_step` and `quad_inv_add_rankOne`.
- **Bypassed, never formalised:**
  - the augmented regression in ℝ^{n+n+p};
  - the linear independence of the `x̌_l`;
  - the projection update.

  The inventory's `Matrix.add_mul_mul_inv_eq_sub` is not needed either.
- **Unused:** (E4).
- **Lean LOC change:** 0, because the work is done.
- **Not changed:** the paper's determinant step stays the Schur complement. The Lean's `DS_insert` uses `DW_step`.
  The statements are the same.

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

**Downstream uses.**
- (C.2) uses `c_j ≥ ‖(I−P_S)x_j‖² ≥ 0` and `c_j ≤ a_j`, both from the unchanged definition of `B_S`.
- (C.3) uses `Q_S`, `Δ_j` and the scaling, which are unaffected.
- (C.5) uses `Q̃_S = min_v f̃_S(v)`, which is kept.
- (C.6) uses `B_S = (I−P_S) + R_S`, from the unchanged definition.
- Nothing else cites (E4): it occurred only at base l.470–471, inside I3.

## 3. B4: withdrawn (the base (C.7) is kept)

**Ruling.** The single chain does not need the one-row form. In the base `multline` form the block is 17 → 17 lines
and prints 2 rows as before, so it saves nothing. By the brief's rule, the base text stays.

**The chain is correct**, checked line by line, with `j*` the maximiser of `|(G̃t_M)_j| = d_j|α_j|`:
- `r = Σ_M t_j(G̃t_M)_j ≤ ‖t_M‖₁ d_{j*}|α_{j*}|` and `d_{j*} ≤ √(n−1)`, so `|α_{j*}| ≥ r/(‖t_M‖₁√(n−1))`.
- `r ≥ (n−1)λ_n‖t_M‖₂² ≥ (n−1)λ_n‖t_M‖₁ min_M|t_j|`, which gives `|α_{j*}| ≥ √(n−1)λ_n min_M|t_j|`.
- From the first bound, `‖t_M‖₁ ≤ √s‖t_M‖₂` and `‖t_M‖₂ ≤ √(r/((n−1)λ_n))` give (C.7b).

The base (C.7b) already uses this route. Only the first two steps of (C.7a) differ, and the Lean may prove (C.7a) by
the chain without any paper change, because labels, `j*` and both final bounds are the same.

**Optional variant, 0 lines and not built**, should the Lean lead want the paper to match. It replaces base l.562–578
(current l.555–571), keeping the `multline`:
```latex
\medskip\noindent\textbf{(C.7) A missing true predictor with a large signal amplitude} (A7$'$(a) on the window $u$, A7$'$(b),
A2). Let $\tilde G:=X_M^\top(I-P_S)X_M$. By (E2), $\lmin(\tilde G)\ge\lmin(G_{S\cup\Sz})\ge(n-1)\lambda_n$. Since
$(I-P_S)x_l=0$ for $l\in S$: $(I-P_S)\mu=(I-P_S)X_Mt_M$, $d_j\alpha_j=(\tilde Gt_M)_j$ for $j\in M$, and
$r(S)=t_M^\top\tilde Gt_M\ge(n-1)\lambda_n\norm{t_M}_2^2\ge(n-1)\lambda_n\norm{t_M}_1\min_{j\in M}\abs{t_j}$. Let
$j^*:=\arg\max_{j\in M}\abs{(\tilde Gt_M)_j}$; then $r(S)=\sum_{j\in M}t_j(\tilde Gt_M)_j\le\norm{t_M}_1\,d_{j^*}\abs{\alpha_{j^*}}$, and $d_{j^*}\le\sqrt{n-1}$:
\begin{multline}\label{A7:amp1}
  \abs{\alpha_{j^*}}\ \ge\ \frac{r(S)}{\norm{t_M}_1\sqrt{n-1}}\ \ge\ \sqrt{n-1}\,\lambda_n\min_{j\in M}\abs{t_j}\\
  \ge\ (1-\epsilon_1)\,\varphi\,C_\beta\sqrt{\ell_n},\tag{C.7a}
\end{multline}
where the last step holds for $n\ge n_\beta$ (A7$'$(b)) and uses $\lambda_n\ge\varphi^2-(s+u)\epsilon_n$,
$\abs{t_j}\ge\bbmin\sqrt{1-\epsilon_n}$ and $\varphi\,\bbmin\ge C_\beta\sqrt{\ell_n/n}$, and
$1-\epsilon_1:=\{1-(s+u)\epsilon_n/\varphi^2\}\sqrt{1-\epsilon_n}\sqrt{(n-1)/n}\to1$. In the first bound of~\eqref{A7:amp1},
$\norm{t_M}_1\le\sqrt s\norm{t_M}_2$ and $\norm{t_M}_2\le\sqrt{r(S)/\{(n-1)\lambda_n\}}$ give
\begin{equation}\label{A7:amp2}
  \abs{\alpha_{j^*}}\ \ge\ \frac{r(S)}{\sqrt s\,\norm{t_M}_2\sqrt{n-1}}\ \ge\ \sqrt{\frac{\lambda_n\,r(S)}{s}} .\tag{C.7b}
\end{equation}
Put $\eta_0:=\varphi\,C_\beta-\sqrt{2u}-\sqrt2>0$, a fixed number.
```

**Lean delta.**
- Paper withdrawn: **0 change.**
- The chain, if the Lean uses it (inventory row C.7 already prescribes it), bypasses:
  - `‖G̃t‖₂ ≥ λ_min(G̃)‖t‖₂`;
  - `max_j|v_j| ≥ ‖v‖₂/√|M|`.
- It reuses facts already needed for (C.7b): the Rayleigh bound, Cauchy–Schwarz, and `d_j ≤ √(n−1)`.
- It adds one scalar fact: `‖t‖₂² ≥ ‖t‖₁ min|t_j|`.

**Lean sketch (`ImproveBounds.lean`, D4).**
```lean
have hR  : ∀ t, (n-1)*λn*‖t‖^2 ≤ t ⬝ᵥ G̃ *ᵥ t          -- (E2)+(E1): GapSupp floor, le_lambdaMin_iff
have hr  : r = t ⬝ᵥ G̃ *ᵥ t ∧ ∀ j ∈ M, d j * α j = (G̃ *ᵥ t) j   -- colProj_orth, colProj_mulVec_mem
obtain ⟨j⋆, hj⋆, hmax⟩ := M.exists_max_image (fun j => |(G̃ *ᵥ t) j|) hMne
have h1 : r ≤ (∑ j in M, |t j|) * (d j⋆ * |α j⋆|)       -- Σ t_j(G̃t)_j ≤ Σ|t_j|·max
have hd : d j⋆ ≤ √(n-1)                                  -- ‖(I-P)x‖ ≤ ‖x‖, ‖x_j‖² = n-1
have h2 : (∑ j in M, |t j|) * M.inf' _ (|t ·|) ≤ ∑ j in M, t j ^ 2
have h3 : ∑ j in M, |t j| ≤ √s * ‖t‖                    -- Finset.sum_mul_sq_le_sq_mul_sq, |M| ≤ s
amp1 : from h1, hd, hR, h2;  amp2 : from h1, hd, h3, hR
```

## 4. B5, the improve part: `P*(𝒢_n^c) → 0`, (C.10) without the list of tests, (E6) dropped

**Changes.**
- (I2) The statement of `A7:improve` gives events `𝒢_n` with `P*(𝒢_n^c) → 0`, and keeps "for n ≥ n_C, on 𝒢_n every S
  …".
- (I7) In (C.10):
  - By (f), (g) and `τ_n² ≤ 2uℓ_n`, every numerical inequality that (C.4)–(C.9) use for n ≥ n_C follows from one
    between deterministic sequences in n built from `(s,u,A,L,φ,κ̄,C_β)`.
  - Each holds eventually: `ε*_n`, `d*_n`, `q*_n` and the bounds they give on `ε₁`, `ε₂` tend to 0, the bound on `τ_n`
    is `O(√log n)`, `log n → ∞`, and `η₀ > 0` is fixed.
  - `n_C` is the least index ≥ max{n_D, n_β, 2(s+u)} from which all of them hold. It is deterministic and uniform in
    S, in the data and in p, which is what judge item J5-2 asked for.
  - It closes with `P*(𝒢_n^c) ≤ P*(ℰ_n^c) + 2/log²n + 2/log n → 0`. (C.4)(c),(d) keep their per-item budgets.
- (I1, I6) (E6) is dropped:
  - Chebyshev is named in (C.4)(c);
  - `log(1/(1−x)) ≥ x` is stated in (C.3);
  - `nr/(n+r) ≥ ½min{n,r}` is now proved in (C.9) ("as n+r ≤ 2max{n,r}").
- (I4) (C.4)(g) now says `ε_n ≤ ε*_n (Lemma A7:design)` in place of `ε_n ≤ C_DL²√((A+1)log n/n)`. Its role is
  unchanged: the uniform bound that keeps `n_C` uniform.

**Old → new step map.**

| Old | New |
|---|---|
| Statement: `P*(𝒢_n^c) ≤ 4/n + 2/log²n + 2/log n` for n ≥ n_C | `P*(𝒢_n^c) → 0` |
| (C.10) ¶1: definition and dependence of `n_C` | kept, in 2 sentences |
| (C.10) ¶2: `l_n^±`, `E*_n`, `t*_n`, `a*_n`, `b*_n`; three numbered lists of tests | one sentence: deterministic by (f), (g); eventually true for four stated reasons |
| (C.10) ¶3: "every test holds eventually …", the explicit sum | kept; `≤ P*(ℰ^c) + 2/log²n + 2/log n → 0` |
| (E6) | each fact named or proved where it is used |
| (C.4)(g): `C_D` envelope | `ε*_n` envelope |

Items (a)–(g) of `𝒢_n`, steps (C.1)–(C.10) with their numbers, and the labels `A7:C1`, `A7:C2`, `A7:C3`, `A7:C5`,
`A7:C6`, `A7:amp1`, `A7:amp2` are all kept.

I checked every inequality the old test list covered. Each is deterministic after (f) and (g), and holds eventually:
- (C.4)(d): `2log(2s2^s(u+1)) + 2log log n ≤ u log n`;
- (b), (e): `ε_n ≤ 1`, `log n ≤ √n`;
- (f): `(s+u)ε*_n ≤ φ²/2`, `(n−1)φ²/2 ≥ 1`;
- (C.6): n ≥ 3;
- (C.8): `φC_β a*_n + q*_n ≤ η₀/2`, the gain-factor test, `η₀ l⁻_n/(2√2) > 1`;
- (C.9): `d*_n ≤ 1`, `q*_n ≤ 1`, `t*_n + 1 ≤ φlog n/(2√(2s))`, `2t*_n ≤ log n`, `√n log n + 3c_y ≤ n`,
  `(log n)² ≤ n`, `φ²(log n)²/(128s) > l⁺_n + 1`.

"Use for n ≥ n_C", rather than "marked", also covers the side conditions `ϱ_n ≤ 1`, `ε_d ≤ 1`, `(log n)² ≤ n` and
`ℓ_n ≥ 1`. All the steps after "On 𝒢_n, n ≥ n_C, fix S" run for n ≥ n_C.

**Lock v1 §5 (`A7:design`(i) keeps "≤ 4/n for n ≥ n_D"): nothing in this unit relies on (i) becoming "→ 0".**
- (C.4)(a) and (C.2) use (i)–(iii) only on `ℰ_n`, deterministically: `t_j²` bounds, retention, `λ_n`.
- (C.4)(g) uses only `ε_n ≤ ε*_n`. BD's 18:47 statement still has it.
- (C.10) needs `P*(ℰ_n^c) → 0`, which follows from `≥ 1 − 4/n` for n ≥ n_D. It also needs `n_D` named, and BD's
  statement names it again.
- No block cites "(i) → 0".
- Outside the unit, `A7:s-search` (Z7 wording "`P*(ℰ_n^c) → 0`") is still implied by the 4/n bound.
- Checked against BD's 18:47 draft, in the A + BC + BD build above.

**Lean delta.**
- **Unused as statements:** the numerical budget `4/n + 2/log²n + 2/log n` of `A7:improve`, and the test list of
  (C.10).
- The Lean can package its own onset with `TS.m_ev_NCond`, `TS.m_ev_pow`, `TS.m_ev_sqrt` and
  `LX.tendsto_log_div_sqrt_nat`.
- For (C.4)(c) it may use `LX.tail_N1` at `t = log n`.
- The design input can be its locked `≤ 4/n` (`thm_bridge_retained`) or any bound tending to 0.
- **Lean LOC change:** about 0. The `Tendsto` statement is what C2(i) and (ii) consume.

**Lean sketch (`Improve.lean`, D5).**
```lean
def Cond (n : ℕ) : Prop := (finite ∧ of the deterministic tests, in ε*_n, d*_n, q*_n, (A+½)log n, ½log n)
lemma cond_ev : ∀ᶠ n in atTop, Cond n := by     -- each conjunct: TS.m_ev_pow / m_ev_sqrt / tendsto_log_div_sqrt_nat
  filter_upwards [h₁, h₂, …] with n …           -- packaged as TS.m_ev_NCond
noncomputable def nC : ℕ := Nat.find (eventually_atTop.1 (cond_ev.and (eventually_ge_atTop (max nD (max nβ (2*(s+u)))))))
theorem improve : Tendsto (fun n => Ps (G n)ᶜ) atTop (𝓝 0) ∧ ∀ n ≥ nC, ∀ ω ∈ G n, ∀ S, … → ∃ j ∈ S₀ \ S, … := by
  refine ⟨?_, fun n hn ω hω S hS => ?_⟩
  · -- (G n)ᶜ ⊆ (E n)ᶜ ∪ Cc n ∪ (E n ∩ Dc n); measure_union_le; design ≤ 4/n (n ≥ nD);
    -- (c) LX.tail_N1 (t = log n) or Chebyshev; (d) gaussianReal_abs_ge_le + union bound given the design
    exact squeeze_zero … (by simpa using (h_design.add (tendsto_c.add tendsto_d)))
  · exact case_split (r S ≤ (log n)^2) (C8 (Nat.find_spec …)) (C9 …)
```

## 5. Downstream uses in A7, checked

| Use | Needs | Still follows? |
|---|---|---|
| C2(i), current text | "for n ≥ n_C, on 𝒢_n every S … improves" and `P*(𝒢_n^c) → 0` | yes: the event of (i) is contained in `𝒢_n^c` for n ≥ n_C |
| C2(i′) | (i) | yes, unchanged |
| C2(ii) | `P*(F_n) ≤ P*(𝒢_n^c) + 2C_Er_n → 0` | yes, the display already has this form |
| Converse | `A7:improve` not used | not affected |
| `A7:s-search` | `P*(ℰ_n^c) → 0` from `A7:design`(i) under A1, A3, A4 | yes, implied by the locked ≤ 4/n |
| "The class s₀=1" | the middle term `√(n−1)λ_n min|t_j|` of (C.7a) | yes: base (C.7) is kept |
| (C.8), (C.9) | final bounds of (C.7a), (C.7b); (E6) facts | yes; `nr/(n+r)` is now proved on the line |
| T(1), T(2) readings and (V0)(c) | (E7) | yes: the tag is kept |
| `A7:design` Step 5, (C.4)(d) | (E3); the facts of (E5) | yes: the tags are kept |
| Main text, App. B, B2 | none of the removed constants | not affected |

## 6. Locked items (lock list §1.4) changed beyond what PLAN declares

1. **(C.4)(g).** The content changes from `ε_n ≤ C_DL²√((A+1)log n/n)` to `ε_n ≤ ε*_n`. This follows from BD's B2/B5,
   at the manager's request; it is outside PLAN's B5 line ranges. Nothing else changes beyond PLAN.
2. The (E) tags are not renumbered.
3. `A7:amp1` and `A7:amp2` are byte-identical to base.

Rejected or kept as base:
- B4: base kept (§3).
- I did not rewrite the determinant step by the matrix determinant lemma, because PLAN keeps it unchanged.
- No route was found wrong.
- B3 saves −3 source lines, against −5..−7 planned.

## r2 (no B2): `staging/A7_Br2.tex`

HQ dropped B2. `A7_Br2.tex` is origin/main 70c94d056 A7 (720 lines) with these changes:
- B1 (`B_lemM.tex`);
- BC blocks I1, I2, I3, I6 and I7, with I7 adapted;
- the l.5 header comment;
- the C2 Lean-correspondence sentence.

**I4 is not applied.** `A7:design` (statement and proof) and (C.4)(g) are byte-identical to main. Size: **690 lines
(−30)**.

**I7 adapted (R1 form, no `ε*_n`).**
- The deterministic bound on `ε_n` is `C_DL²√((A+1)log n/n)`, by (g) and A3. `C_D` is added to the list of fixed
  constants.
- The `ε₁` bound comes from that bound.
- The `ε₂` bound comes from `ℓ_n ≤ (A+½)log n` (R1).
- The closing line reads: by Lemma `A7:design` (`P*(ℰ_n^c) ≤ 4/n` for `n ≥ n_D`) and (C.4)(c),(d),
  `P*(𝒢_n^c) ≤ 4/n + 2/log²n + 2/log n → 0`.

**Dependency answers.**
- (a) (C.4)(g) is reverted to base: `ε*_n` exists only in B2, so nothing in A7_Br2 uses it (grep: 0).
- (b) (C.10) uses `ε_n ≤ C_DL²√((A+1)log n/n)` (base statement plus A3) and the R1 `ε₂` bound. `n_C` is a least index
  ≥ max{n_D, n_β, 2(s+u)} over finitely many eventually-true deterministic inequalities, so it is deterministic and
  finite. `P*(𝒢_n^c) → 0` follows from the base `≥ 1 − 4/n` for `n ≥ n_D`.
- (c) B1, B3 and the (E4)/(E6) drops do not depend on B2:
  - B1 touches only `A7:lemM`;
  - B3 uses only the score's closed form;
  - pre-B `A7:design` cites only (E3), which is kept;
  - no cited fact comes from B2.
- (d) Yes: in pre-B `A7:design`, (i) and the `1 − 4/n` bound use exactly A1, A3 and A4. Line numbers are origin/main,
  with A7_Br2 in brackets:
  - A1: i.i.d. rows, l.385 [374];
  - Step 1, A4 for a single predictor at `n ≥ n_1`: l.388–391 [377–380];
  - Step 2, a Vershynin norm bound, no assumption: l.393–398 [382–387];
  - Step 3, the union bound with `log p ≤ A log n` (A3), giving 2/n + 2/n: l.400–408 [389–397];
  - Step 4, (i) and retention for `ε'_n ≤ ½` at `n ≥ n_D`, with `n_D` depending on (A, L, n_1): l.410–422 [399–411].

  A2 and the floor enter only in Step 5, for (iii): l.424–428 [413–417]. So the sentence (A7_Br2 l.664–665) reads:
  "…covers only data sets with no constant raw column; under A1, A3 and A4 the excluded data sets have probability at
  most $4/n=o(r_n)$ for $n\ge n_D$ (Lemma~\ref{A7:design}(i) and Steps~1--4 of its proof)."

**Build.** I ran `tools/build.sh` from a scratch worktree on origin/main, now removed.

| Build | Pages | A7 span | A7 ends |
|---|---|---|---|
| origin/main | 175 | p.143–156 | ≈156.26 |
| A7_Br2 | 175 | p.143–155 | ≈155.74 |

The cut is about −0.5 pp. Both builds: BUILD PASS, 0 errors, 0 undefined references or citations, 0 multiply defined
labels.

**Lockcheck** (`BUILD_DIR=… lockcheck.sh`, WORKTREE). Scope (e) is ok. There are exactly 5 FAILs, all expected:
- `env:A7:lemM`;
- `env:A7:improve`;
- `anchor:\item[(E4)]`;
- `anchor:\item[(E6)]`;
- `span:$\Ps(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$`.

`env:A7:design` PASSES. Two items are WAIVED (`A7:s-const`, `A7:propX`), as in commit A.

The span would pass if the I7 closing line wrote "…$\le4/n+2/\log^2n+2/\log n$, which tends to zero". I left it as
the manager expected the FAIL; it can be switched at no cost.
