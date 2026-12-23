# HAND-OFF B (r2): Pod 6 (Theorem 5 / Corollary 4) to the Lean Dept

Compiled 2026-12-09 from `PLAN.md`, `staging/B_memo_design_lemM.md`, `staging/B_memo_improve.md` (incl. its "r2 (no B2)" section),
the Lean lead's `THEORY_LOCKS.md` v1 and `REUSE_INVENTORY.md` (`origin/lean/thm5`), and the diff. No new mathematics.
B-file line numbers are those of `git show dd8e7c384:Manuscript/jrssb_draft/appendix/A7_thm5.tex` (690 lines), quoted as "l.N".

**HQ ruling.** HQ DROPPED B2 (the polarisation rewrite of `A7:design`). Paper and Lean are the same proof, and the 0-sorry
`Thm5/Design.lean` follows the pre-B route, so the paper keeps that route. B2 is **re-queued as a joint paper+Lean item**: if the Lean
trim stage re-proves Design Steps 1–3 by polarisation, B2 returns paired with it. This memo replaces the r1 memo (`-B-r1`, `63cfb711a`).

## 1. Header
- **Branch** `theory/p1b-thm5-B-r2`, **HEAD** `dd8e7c384`, **base** main `70c94d056`. Paper diff:
  `git diff 70c94d056 dd8e7c384 -- Manuscript`. It touches `appendix/A7_thm5.tex` only (+40/−70).
- **Contents:** B1, B3, B5 (with the header-comment trim and the C2 sentence). **Not in the diff:** `A7:design` (statement and proof)
  and (C.4)(g), both byte-identical to main.
- **Paper delta.** A7 720 → 690 lines. Full paper 175 pp = main (175 pp). A7 pp.143–156 → 143–155 (ends about 0.5 pp earlier).
- **Gates.**
  - Build: 0 errors / 0 undefined references / 0 undefined citations.
  - `tools/lockcheck.sh`: PASS with **five** waivers: `env:A7:lemM`, `env:A7:improve`, `anchor:\item[(E4)]`, `anchor:\item[(E6)]`,
    `span:$\Ps(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$` (the improve-rate span). `env:A7:design` **passes** (verbatim).
  - **REVIEW_Br2: PASS, no required fixes (non-author Fable CT; plan/REVIEW_Br2.md)** (non-author re-gate review; the manager fills it in). The r1 review (`plan/REVIEW_B.md`) was PASS; of
    its items R1 and S1 are carried into r2, N1 and N2 concerned B2 only.
- **Statement invariant.** `thm:bridge`, `cor:visit`, `rem:search` and every signed text are unchanged: `sections/`, `B_assumptions.tex`
  and `B2_result_remarks.tex` are not in the diff. `A7:design` is byte-identical to main, so lock v1 §5 and the Lean main
  `thm_bridge_retained` are untouched. Every label, item letter and step number survives. The (E) tags are not renumbered.
  `A7:amp1`/`A7:amp2`, the display `A7:C1` and Step 5 of `A7:design` are unchanged.

## 2. Old → new step map (every changed block; old = main `70c94d056`)
| B-file lines | Old step or label | New | Change |
|---|---|---|---|
| l.5 | header comment | same | drops "$\check y,\check x$ augmented vectors of (C.1)" (prints nothing) |
| l.49–61 | `A7:lemM` statement | same label | $g\ge0$ only; $\bar g\in[0,\infty]$; (a) "$h$ measurable", signed clause deleted; (b) "nonnegative single-island terms" |
| l.62–80 | `A7:lemM` proof | same | bounded case by `A6:lem1`(b) and $g\wedge m\uparrow g$ kept; the data-bounded signed paragraph ($g^\pm$, localisation on $\{k(d)\le m\}$) deleted; $\bar g$ is an increasing limit, so measurable; (a), (b) lose their signed clauses |
| l.82–110 | Joint measurability; "Where lemM is used" | unchanged | optional trim of "finite at fixed data …" not made |
| l.342–357 | (E1)–(E7) | (E1), (E2), (E3), (E5), (E7) | **(E4)** (one more column in least squares) and **(E6)** (Markov, Chebyshev, $\log\{1/(1-x)\}\ge x$, $nr/(n+r)\ge\frac12\min$) deleted; tags kept |
| l.361–418 | `A7:design` statement and proof | **byte-identical to main** | |
| l.420–423 | `A7:improve` statement | same label | $\Ps(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$ for $n\ge n_C$ → $\Ps(\mathcal G_n^c)\to0$ (l.423) |
| l.437–456 | (C.1) fit part | same display `A7:C1` | augmented regression in $\R^{n+n+p}$, $\check x_l$, five Gram identities, (E4) → $Q_S=\{y^\top y+n\,y^\top B_Sy\}/(n+1)$, $B_S=\{I+(n+1)X_SX_S^\top\}^{-1}$, Sherman–Morrison displayed at l.452–455 |
| l.509–511 | (C.4)(g) | **byte-identical to main** | still $\epsilon_n\le C_DL^2\sqrt{(A+1)\log n/n}$ (A3); no $\epsilon^*_n$ exists in r2 |
| l.574–586 | (C.9) last display | same | adds "(as $n+r\le2\max\{n,r\}$)", the proof of the old (E6) fact; $\frac12\log n\le\ell_n\le(A+\frac12)\log n$ unchanged |
| l.587–599 | (C.10): $l_n^\pm$, $E_n^*$, $t_n^*$, $a_n^*$, $b_n^*$, three numbered test lists | one paragraph | tests follow from (f), (g) and $\tau_n^2\le2u\ell_n$; each holds eventually; $C_D$ added to the fixed constants; $n_C\ge\max\{n_D,n_\beta,2(s+u)\}$ least such; the base deterministic bound $C_DL^2\sqrt{(A+1)\log n/n}$ on $\epsilon_n$ gives $\epsilon_1$; **R1:** the bound on $\epsilon_2$ comes from $\ell_n\le(A+\frac12)\log n$; ends $\Ps(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n\to0$ by Lemma `A7:design` ($\Ps(\mathcal E_n^c)\le4/n$, $n\ge n_D$) and (C.4)(c),(d) |
| l.601 | Assumptions used | unchanged | |
| l.663–665 | C2 Lean-correspondence sentence | **S1 rewording** | "under the assumptions of Lemma `A7:design`, its part (i) bounds … by $\Ps(\mathcal E_n^c)\le4/n=o(r_n)$" → "under A1, A3 and A4 the excluded data sets have probability at most $4/n=o(r_n)$ for $n\ge n_D$ (Lemma `A7:design`(i) and Steps 1–4 of its proof)" |

Not changed: (C.7) (`A7:amp1`, `A7:amp2`; B4 withdrawn, §6), "Joint measurability", Part T, C1, C2(i), C2(i′), C2(ii), Converse,
`A7:s-search`, `A7:s-visit`.

> **Correction after the Lean-correspondence check against the frozen Lean `a62adb884`** (`LEAN_CORRESPONDENCE_B.md`, note N2). Sections 3–4 below were compiled before the freeze; where they disagree with the frozen Lean, the frozen Lean wins:
> - `condMeanLE_of_indep` is not used in `Thm5/`. Lean's `OneIsland.lemM` takes `g : α → β → ℝ≥0∞` and proves it by one Tonelli step, so B1 (nonnegative integrands) is compatible.
> - Read `lean/thm5 @403bb2046` as `@a62adb884`; `ScoreInsert.lean` is identical in both.
> - B5: Lean does not use the `Nat.find` packaging sketched below. It has `not_addStationary_of_good`, `tests_eventually` and `bad_prob` (explicit budget), with the onset given by an `Eventually`.
> - Stale Lean docstrings, for the Lean Dept to refresh: "(E4)" in `ScoreInsert.lean` l.9 and l.26, `ImproveBounds.lean` l.13 and CP1 PD-T5-6; the pre-B5 (C.10) description in `Improve.lean` and `ImproveBounds.lean` (F6, F7).

## 3. Lean delta
**Nothing changes in the design route.** Lean keeps its current `Thm5/Design.lean` (0 sorry, pre-B route). Items B1, B3, B5 stay.

**B1 (`A7:lemM`, $g\ge0$).**
- Reused: `RandomCalibCore.condMeanLE_of_indep` (exactly the nonnegative route; Tonelli, no global first moment).
- **Unused** (never formalised): the data-bounded signed lemma and its localisation, about 80–160 LOC (inventory §A,
  "One-island transfer"). No use in A7 is signed.
- **Bypassed but used elsewhere:** `RandomCalibCore.condMeanEq_of_indep` (global bound; used in RandomCalibCore l.94 for Thm 4);
  `SmcBvs.freezing` (`Thm4/AnalyticHelpers.lean:407`; Thm 4 uses it; on ENNReal the paper's "bounded case + monotone
  convergence" is one Tonelli step).

**B3 ((C.1) by Sherman–Morrison).**
- The Lean already has this route: `Thm5/ScoreInsert.lean` (`lean/thm5` @403bb2046, no `sorry`): `Qscore_eq_inv`, `BIns_eq_inv`,
  `gram_insert`, `quad_inv_add_rankOne`, `quadInv_step`, `QS_insert`. LOC change 0.
- **Unused:** (E4). **Bypassed, never formalised:** the augmented regression in $\R^{n+n+p}$, the linear independence of $\check x_l$, the
  projection update. The inventory's `Matrix.add_mul_mul_inv_eq_sub` is not needed either.
- The determinant step stays the Schur complement on the paper side; Lean's `DS_insert` uses `DW_step`; same statement.
- **Docstring refresh:** `ScoreInsert.lean` cites "fact (E4)" in a docstring. (E4) no longer exists in the paper. Refresh at the freeze.

**B5 (statements → 0, (C.10), (E6)).**
- **Unused as statements:** the budget $4/n+2/\log^2n+2/\log n$ of `A7:improve` and the (C.10) list of tests. The numerical budget of
  (C.4)(c),(d) is kept in the proof.
- **(C.10)/B5 now matches whatever deterministic bound on $\epsilon_n$ `Design.lean` already provides:** the paper uses the base bound
  $\epsilon_n\le C_DL^2\sqrt{(A+1)\log n/n}$, i.e. the same $C_D$-form as the base `A7:design`. Lean may take its own deterministic
  bound tending to 0; the paper's $n_D$, $C_D$ need not equal the Lean's values.
- Lean may use `LX.tail_N1` at $t=\log n$ for (C.4)(c), and package its own onset with `TS.m_ev_NCond`, `TS.m_ev_pow`,
  `TS.m_ev_sqrt`, `LX.tendsto_log_div_sqrt_nat`. The design input can be the locked $\le4/n$ or any bound tending to 0.
  LOC change about 0: C2(i), C2(ii) consume a `Tendsto`.
- (E6): Chebyshev is named in (C.4)(c); $\log\{1/(1-x)\}\ge x$ is stated in (C.3); $nr/(n+r)\ge\frac12\min$ is proved in (C.9) (l.584).
- B4 (single chain for (C.7a)/(C.7b)): **no paper change**; the Lean may still prove (C.7a) by the chain (§6.2).

## 4. Lean-proof sketches (from the memos, tightened)
**B1.** $X=(\mathrm{Dat},\mathrm{Cal},\mathrm{Deliv})$, $U=U^r$ one island; `IndepFun X U Ps` on valid data comes from (R-C), per island.
```lean
lemma lemM (g : α × β → ℝ) (hg : Measurable g) (hg0 : 0 ≤ g) (h : α → ℝ) (hh : Measurable h)
    (hb : ∀ x ∈ Valid ∩ Delivered, ∫⁻ u, ofReal (g (x,u)) ∂λ ≤ ofReal (h x)) :
    ∫⁻ ω in Ln, ofReal (g (X ω, U ω)) ∂Ps ≤ ∫⁻ ω in Ln, ofReal (h (X ω)) ∂Ps :=
  condMeanLE_of_indep Ps _ hX hU hXU hg (hb restricted to A) A hA   -- Ln = X⁻¹' A, A measurable
-- (b): apply per island and sum with lintegral_finset_sum; the coefficients 1/R, 1/N sit inside the summands
```
The identity form $\Ez g=\bar g(X)$ a.s. is not used anywhere; every use is the inequality (a) or (b). Uses (all $\ge0$, BD memo):
$W_r\bar e_r$, $(1-W_r)^+$, $\lvert W_r-1\rvert$, $V_ie_i$, $V_i$, $W_r\nu_r$, $\nu_r$, $(W_r-1)^2$; capped bounds in the large-sample readings; $\nu$
in (V0).

**B3.** (As in `ScoreInsert.lean`.) Algebra: $B_S=I-(n+1)X_SH_S^{-1}X_S^\top$, $Q_S=\{y^\top y+n\,y^\top B_Sy\}/(n+1)$,
$\{I+(n+1)X_SX_S^\top\}B_S=I$ so $B_S\succ0$, $c_j\ge0$; $X_{S^+}X_{S^+}^\top=X_SX_S^\top+x_jx_j^\top$.
```lean
lemma Qscore_eq_inv : Qscore n A Y = (Y⬝ᵥY + n * Y⬝ᵥ(((n+1)•(A*Aᵀ)+1)⁻¹ *ᵥ Y)) / (n+1)
lemma BIns_eq_inv  : BIns D S = ((n+1) • (Aof D S * (Aof D S)ᵀ) + 1)⁻¹          -- via inv_eq_one_sub_smoother
lemma gram_insert (hj : j ∉ S) : X_{S⁺} X_{S⁺}ᵀ = X_S X_Sᵀ + vecMulVec x_j x_j
lemma quad_inv_add_rankOne : yᵀ(M + c•xxᵀ)⁻¹y = yᵀM⁻¹y - c(xᵀM⁻¹y)²/(1 + c xᵀM⁻¹x)  -- Sherman–Morrison
lemma quadInv_step : the case M = (n+1)•W + 1, c = n+1                           -- 1 + (n+1)c_j ≠ 0 by uVal_nonneg
theorem QS_insert (hj : j ∉ S) : QS D (insert j S) = QS D S - deltaIns D S j := by
  rw [Qscore_eq_inv, Qscore_eq_inv, gram_insert hj, quadInv_step, ← cIns_eq_uVal]; field_simp; ring
```
$Q_S-Q_{S^+}=\frac n{n+1}y^\top(B_S-B_{S^+})y=n(x_j^\top B_Sy)^2/\{1+(n+1)c_j\}=\Delta_j$. $f_S$ is kept for (C.5) ($\tilde Q_S=\min_v\tilde f_S(v)$).

**B5.**
```lean
def Cond (n : ℕ) : Prop := (finite ∧ of the deterministic tests in ε_n ≤ C_D L² √((A+1) log n / n), d*_n, q*_n, (A+½)log n, ½ log n)
lemma cond_ev : ∀ᶠ n in atTop, Cond n          -- each conjunct: TS.m_ev_pow / m_ev_sqrt / tendsto_log_div_sqrt_nat, packaged by TS.m_ev_NCond
noncomputable def nC : ℕ := Nat.find (eventually_atTop.1 (cond_ev.and (eventually_ge_atTop (max nD (max nβ (2*(s+u)))))))
theorem improve : Tendsto (fun n => Ps (G n)ᶜ) atTop (𝓝 0) ∧ ∀ n ≥ nC, ∀ ω ∈ G n, ∀ S, … → ∃ j ∈ S₀ \ S, … := by
  -- (G n)ᶜ ⊆ (E n)ᶜ ∪ Cc n ∪ (E n ∩ Dc n); measure_union_le; design ≤ 4/n (n ≥ nD);
  -- (c): LX.tail_N1 (t = log n) or Chebyshev; (d): gaussianReal_abs_ge_le + union bound given the design; squeeze_zero
  -- second part: case_split (r S ≤ (log n)^2) (C8 …) (C9 …)
```
Here `ε_n` is the base $C_D$ bound (or Lean's own deterministic bound from `Design.lean`); $\epsilon_2$ is bounded through $\ell_n\le(A+\frac12)\log n$ alone.
Deterministic tests that (C.10) covers (BC memo): (C.4)(d) $2\log(2s2^s(u+1))+2\log\log n\le u\log n$; (b), (e) $\epsilon_n\le1$, $\log n\le\sqrt n$;
(f) $(s+u)\epsilon_n\le\varphi^2/2$, $(n-1)\varphi^2/2\ge1$; (C.6) $n\ge3$; (C.8) $\varphi C_\beta a_n+q^*_n\le\eta_0/2$, the gain-factor test, $\eta_0\ell_n/(2\sqrt2)>1$;
(C.9) $d^*_n\le1$, $q^*_n\le1$, $\tau_n+1\le\varphi\log n/(2\sqrt{2s})$, $2\tau_n\le\log n$, $\sqrt n\log n+3c_y\le n$, $(\log n)^2\le n$,
$\varphi^2(\log n)^2/(128s)>(A+\frac12)\log n+1$.

## 5. Changed intermediate statements (what the Lean statement must now match)
**`A7:lemM`** (l.49–61). Old (main `70c94d056`):
```latex
$U^r$ for island $r$'s final stream. For a measurable $g(d,c,y)$ that is nonnegative or satisfies
$\abs{g(d,c,y)}\le k(d)$ with $k$ measurable and finite on valid data, put
\[ \bar g(d,c)=\int g(d,c,y)\,\lambda(dy). \]
Then $\bar g$ is measurable and $\Ez[g(X,U^r)]=\bar g(X)$ almost surely on valid data. Run quantities may be extended by
zero where a run is undefined.\\
\textup{(a)} A pointwise bound $\bar g(d,c)\le h(d,c)$ for every valid $d$ and delivered $c$ gives $\Ez g\le h$ on
$\Ln$, hence $\Es[\ind{\Ln}g]\le\Es[\ind{\Ln}h]$ for nonnegative integrands (and for signed expectations when
defined).\\
\textup{(b)} For several islands, bound the quantity pointwise by a sum of single-island terms and apply conditional
linearity and monotonicity. No common coupling across data sets is required.
```
New:
```latex
$U^r$ for island $r$'s final stream. For a measurable $g(d,c,y)\ge0$ put
\[ \bar g(d,c)=\int g(d,c,y)\,\lambda(dy)\in[0,\infty]. \]
Then $\bar g$ is measurable and $\Ez[g(X,U^r)]=\bar g(X)$ almost surely on valid data. Run quantities may be extended by
zero where a run is undefined.\\
\textup{(a)} A pointwise bound $\bar g(d,c)\le h(d,c)$, with $h$ measurable, for every valid $d$ and delivered $c$ gives
$\Ez g\le h$ on $\Ln$, hence $\Es[\ind{\Ln}g]\le\Es[\ind{\Ln}h]$.\\
\textup{(b)} For several islands, bound the quantity pointwise by a sum of nonnegative single-island terms and apply
conditional linearity and monotonicity. No common coupling across data sets is required.
```
**`A7:improve`** (l.420–423). Old → new, one clause: `$\Ps(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$ for $n\ge n_C$, such that, for $n\ge n_C$, on` →
`$\Ps(\mathcal G_n^c)\to0$ such that, for $n\ge n_C$, on`. The rest of the statement (every $S\in\Om$ with $\abs{S\setminus\Sz}\le u$, $S\not\supseteq\Sz$ has a
$j\in\Sz\setminus S$ with $S\cup\{j\}\in\Om$ and $\gamma(S\cup\{j\})>\gamma(S)$) is unchanged. The proof (C.10) still ends with the explicit
$\Ps(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n\to0$ (the waived span).

`A7:design` and (C.4)(g) are **not** changed in r2.

## 6. Open notes for the Lean pod
1. **`ScoreInsert.lean` docstring:** it cites "fact (E4)"; (E4) no longer exists in the paper. Refresh at the freeze.
2. **B4 withdrawn; the base (C.7) is unchanged** (l.544–560, `A7:amp1` in `multline` form). The single chain saves no printed line, so the paper stays. The Lean may
   still prove (C.7a) by the chain without any paper change (labels, $j^*$, both bounds are the same): $j^*$ the maximiser of $\lvert(\tilde Gt_M)_j\rvert=d_j\lvert\alpha_j\rvert$,
   $r(S)\le\lVert t_M\rVert_1d_{j^*}\lvert\alpha_{j^*}\rvert$, $r(S)\ge(n-1)\lambda_n\lVert t_M\rVert_2^2\ge(n-1)\lambda_n\lVert t_M\rVert_1\min\lvert t_j\rvert$, $d_{j^*}\le\sqrt{n-1}$; (C.7b) from
   $\lVert t_M\rVert_1\le\sqrt s\lVert t_M\rVert_2$. One new scalar fact: $\lVert t\rVert_2^2\ge\lVert t\rVert_1\min\lvert t_j\rvert$ (BC memo §3, `ImproveBounds.lean` sketch).
3. **$n_D$ in (C.10):** $n_C\ge\max\{n_D,n_\beta,2(s+u)\}$, "the onset $n_1$ of A4 (through $n_D$)". $n_D$ is the base `A7:design` onset (dependence on $(A,L,n_1)$ as the lock states);
   the paper's $n_D$ and $\epsilon_n$ need not equal the Lean's own values.
4. **C2 sentence is conditional on the unchanged `A7:design`:** under A1, A3 and A4 the excluded data sets have probability at most $4/n=o(r_n)$ for $n\ge n_D$
   (`A7:design`(i), Steps 1–4 of its proof). A2 and the floor enter only in Step 5, for (iii).
5. **B2 re-queued as a joint paper+Lean item.** It returns, paired, only if the Lean trim stage re-proves Design Steps 1–3 by polarisation
   (see `staging/B_memo_design_lemM.md` for the dropped design; the r1 route is on `theory/p1b-thm5-B-r1`, `63cfb711a`).
6. **(E) list is (E1), (E2), (E3), (E5), (E7);** tags deliberately not renumbered (renumber only after the freeze, if at all).
7. **Held:** commit B is held until the Thm 5 proof freeze. Superseded: `theory/p1b-thm5-B` (177 pp) and `-B-r1` (176 pp, B2 included). r2 is 175 pp = main.
