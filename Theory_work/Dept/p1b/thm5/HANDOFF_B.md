# HAND-OFF B: Pod 6 (Theorem 5 / Corollary 4) to the Lean Dept

Compiled 2026-12-09 from `PLAN.md`, `staging/B_memo_design_lemM.md` (BD), `staging/B_memo_improve.md` (BC),
`plan/REVIEW_B.md`, the Lean lead's `THEORY_LOCKS.md` v1 and `REUSE_INVENTORY.md` (`origin/lean/thm5`), and the diff.
No new mathematics. B-file line numbers are those of `git show 63cfb711a:Manuscript/jrssb_draft/appendix/A7_thm5.tex`
(690 lines), quoted as "l.N".

## 1. Header
- **Branch** `theory/p1b-thm5-B-r1`, **HEAD** `63cfb711a`, **base** main `7719eae41`. Paper diff:
  `git diff 7719eae41 63cfb711a -- Manuscript`. It touches `appendix/A7_thm5.tex` only (79 insertions, 109 deletions).
  Do not diff against the current `origin/main` (`836c577a`): main has since taken other pods' commits, e.g. `A3_thm3.tex`.
- **Paper delta.** A7 720 → 690 lines. Full paper 176 pp → 176 pp. A7 pp.144–157 → 144–156 (STATE.md).
- **Gates passed.**
  - Build 0 errors / 0 undefined references / 0 undefined citations.
  - `tools/lockcheck.sh`: PASS with exactly six declared waivers (`tools/stepstable_exceptions.txt`): `env:A7:lemM`,
    `env:A7:design`, `env:A7:improve`, `anchor:\item[(E4)]`, `anchor:\item[(E6)]`,
    `span:$\Ps(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$`.
  - Non-author Fable review (`plan/REVIEW_B.md`): PASS. R1 (the (C.10) clause on ε₂) and S1 (the C2 Lean-correspondence
    sentence) are applied. N1 and N2 (recommended, not gating) are **not** applied.
- **Statement invariant.** `thm:bridge`, `cor:visit`, `rem:search` and every signed text are unchanged: `sections/`,
  `B_assumptions.tex` and `B2_result_remarks.tex` are not in the diff. `A7:design`(i), (ii), (iii) and the sentence
  "More precisely the event $\mathcal E_n$ … $1-4/n$ for $n\ge n_D$ …" are byte-identical to the base (lock v1 §5; the Lean
  main `thm_bridge_retained`). Every label, item letter, step number and labelled display survives. The (E) tags are not
  renumbered. Step 5 of `A7:design`, `A7:amp1`/`A7:amp2` and the display `A7:C1` are byte-identical.

## 2. Old → new step map (every changed block)
| B-file lines | Old step or label | New | Change |
|---|---|---|---|
| l.5 | header comment | same | drops "$\check y,\check x$ augmented vectors of (C.1)" (prints nothing) |
| l.49–61 | `A7:lemM` statement | same label | $g\ge0$ only; $\bar g\in[0,\infty]$; (a) "$h$ measurable", signed clause deleted; (b) "nonnegative single-island terms" |
| l.62–80 | `A7:lemM` proof | same | bounded case by `A6:lem1`(b) and $g\wedge m\uparrow g$ kept; the data-bounded signed paragraph ($g^\pm$, localisation on $\{k(d)\le m\}$) deleted; now says $\bar g$ is an increasing limit, so measurable; (a), (b) lose their signed clauses |
| l.82–110 | Joint measurability; "Where lemM is used" | unchanged | optional trim of "finite at fixed data …" (l.109–110) not made |
| l.342–358 | (E1)–(E7) | (E1), (E2), (E3), (E5), (E7) | **(E4)** (one more column in least squares) and **(E6)** (Markov, Chebyshev, $\log\{1/(1-x)\}\ge x$, $nr/(n+r)\ge\frac12\min$) deleted; tags kept; (E3) still cited in Step 5 |
| l.361–372 | `A7:design` statement | same label | hypothesis "A4 for single predictors" → "A4 (used at $c=1$, on one or two predictors)"; "fixed $C_D$ … $\epsilon_n:=C_DL^2\sqrt{\log(pn)/n}$" → "deterministic $\epsilon_n\le\epsilon^*_n$, $\epsilon^*_n\to0$, depending only on $(n,A,L)$"; new last line l.371 |
| l.373–379 | preamble ($n\ge\max\{3,n_1\}$) | $t_n,x_n,\epsilon'_n,\epsilon_n$; envelopes at $p=n^A$; $n_D\ge\max\{8,n_1\}$ | $\mathcal E_n:=\emptyset$ for $n<n_D$ |
| l.381–388 | Step 1: Vershynin 2.5.2, $\psi_2$-norm | A4 at $c=1$ for $e_j$, $e_j\pm e_k$ ($\log n\ge2$) | $\zeta_j$, $x_\sigma$ satisfy `A4:lemB` with constant $L$; degenerate sign $V_\sigma=0$ handled (§6.1) |
| l.389–394 | Step 2: Vershynin 2.7.7, $\psi_1$ centring and triangle inequality | polarisation | $m_{jk}-\rho_{jk}=\frac14\sum_{\sigma:V_\sigma>0}\sigma V_\sigma(n^{-1}\sum x_{i\sigma}^2-1)$ a.s.; $V_++V_-=4$ gives $\lvert m_{jk}-\rho_{jk}\rvert\le t_n$ |
| l.395–401 | Step 3: Vershynin 2.8.3 (Bernstein), $c_B$, $a$; union $2/n+2/n$ | `A4:lemB`(b) at $\tau=t_n$, (c) at $\tau=x_n$ | $2/n^2+1/n^2$; $\P(\mathcal E_n^c)\le3/n^2\le4/n$ (l.400) |
| l.402–412 | Step 4 | same chain | ends $4\epsilon'_n=\epsilon_n$ (no $C_D$); "Steps 1–4 use only A1, A3, A4" |
| l.413–418 | Step 5 | **byte-identical** | |
| l.420–427 | `A7:improve` statement | same label | $\Ps(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$ for $n\ge n_C$ → $\Ps(\mathcal G_n^c)\to0$ (l.423) |
| l.437–457 | (C.1) fit part | same display `A7:C1` | augmented regression in $\R^{n+n+p}$, $\check x_l$, five Gram identities, (E4) → $Q_S=\{y^\top y+n\,y^\top B_Sy\}/(n+1)$, $B_S=\{I+(n+1)X_SX_S^\top\}^{-1}$, Sherman–Morrison displayed at l.452 |
| l.509–511 | (C.4)(g): $\epsilon_n\le C_DL^2\sqrt{(A+1)\log n/n}$ | $\epsilon_n\le\epsilon^*_n$ (Lemma `A7:design`) | **$\epsilon^*_n$ change.** Same role: deterministic, $(n,A,L)$ only, $\to0$. Not declared in PLAN B5; follows from B2 |
| l.584 | (C.9) last display | same | adds "(as $n+r\le2\max\{n,r\}$)", the proof of the old (E6) fact; $\frac12\log n\le\ell_n\le(A+\frac12)\log n$ unchanged |
| l.587–599 | (C.10): $l_n^\pm$, $E_n^*=C_DL^2\sqrt{(A+1)\log n/n}$, $t_n^*$, $a_n^*$, $b_n^*$, three numbered test lists | one paragraph | tests follow from (f), (g) and $\tau_n^2\le2u\ell_n$; each holds eventually; $n_C\ge\max\{n_D,n_\beta,2(s+u)\}$ least such; ends $\Ps(\mathcal G_n^c)\le\Ps(\mathcal E_n^c)+2/\log^2n+2/\log n\to0$. **R1:** the bound on $\epsilon_2$ comes from $\ell_n\le(A+\frac12)\log n$, not from $\epsilon^*_n,d^*_n,q^*_n$ |
| l.601 | Assumptions used | unchanged | |
| l.663–665 | C2 Lean-correspondence sentence | **S1 rewording** | "under the assumptions of Lemma `A7:design`, its part (i) bounds … by $\Ps(\mathcal E_n^c)\le4/n=o(r_n)$" → "under A1, A3 and A4 the excluded data sets have probability at most $4/n=o(r_n)$ for $n\ge n_D$ (Lemma `A7:design`(i) and the last line of its statement)" |

Not changed: (C.7) (`A7:amp1`, `A7:amp2`; B4 withdrawn, §6.3), "Joint measurability", Part T, C1, C2(i), C2(i′), C2(ii),
Converse, `A7:s-search`, `A7:s-visit`.

## 3. Lean delta
**B1 (`A7:lemM`, $g\ge0$).**
- Reused: `RandomCalibCore.condMeanLE_of_indep` (exactly the nonnegative route; Tonelli, no global first moment).
- **Unused** (never formalised): the data-bounded signed lemma and its localisation, about 80–160 LOC (inventory §A,
  "One-island transfer"). No use in A7 is signed.
- **Bypassed but used elsewhere:** `RandomCalibCore.condMeanEq_of_indep` (global bound; used in RandomCalibCore l.94 for Thm 4);
  `SmcBvs.freezing` (`Thm4/AnalyticHelpers.lean:407`; Thm 4 uses it; on ENNReal the paper's "bounded case + monotone
  convergence" is one Tonelli step).

**B2 (`A7:design`, polarisation).**
- Reused, signature match: `Cor2G.subg_sq_mean_tail` (`Cor2G/GenericProb.lean:508`, Lemma B(b)),
  `Cor2G.subg_mean_tail` (l.420, Lemma B(c)), `Design/LDes.SGq.single`. For Step 4 and retention: `sratio_eq`,
  `B1b_retained`, `B1b_pret`, `ThmM.sampleCorrX`, `dcol_sq_eq`, `gram_apply_eq`, `TruthSeq.iidLaw_map_proj`. For (iii): the
  row-sum route with `le_lambdaMin_iff`, unchanged.
- New, small (BD estimates): `SGq.pair` (analogue of `SGq.single`, 20–40 LOC); normalisation of a sub-Gaussian by
  $\sqrt V$ (20–40); degenerate sign, variance 0 ⇒ a.e. 0 (15–30); polarisation identity and unions over
  `Fin p × Fin p × Bool` (60–120). Net for (i)+(ii): about 150–300 LOC against 380–770 in the inventory.
- **Unused** (never formalised): Vershynin Prop. 2.5.2, Lemma 2.7.7, Cor. 2.8.3; the $\psi_1$ centring and triangle
  inequality; the constants $C_0$, $c_B$, $K_1$, $a$, $C_D$; the inventory's planned "centered-product Bernstein estimate" for (ii)
  (280–550 LOC).
- **Bypassed but used elsewhere:** `B1a_col`, `B1a_prob` (fixed $[\frac12,2]$ bounds; Thm 2); `Probability/SubExp`
  (`pi_sq_upper_tail_gen`, `pi_sq_lower_tail_gen`, `pi_chernoff_ge/le`, `SubG.lintegral_pow_le`; Thms 1–2);
  `ThmM.quad_ge_of_near` (sum of absolute errors; ThmM).
- Lock v1 §5: the Lean's single-predictor route for (i) (`thm_bridge_retained`) stays valid; either paper route is fine.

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
- Lean may use `LX.tail_N1` at $t=\log n$ for (C.4)(c), and package its own onset with `TS.m_ev_NCond`, `TS.m_ev_pow`,
  `TS.m_ev_sqrt`, `LX.tendsto_log_div_sqrt_nat`. The design input can be the locked $\le4/n$ or any bound tending to 0.
  LOC change about 0: C2(i), C2(ii) consume a `Tendsto`.
- (E6): Chebyshev is named in (C.4)(c); $\log\{1/(1-x)\}\ge x$ is stated in (C.3); $nr/(n+r)\ge\frac12\min$ is proved in (C.9) (l.584).
- B4 (single chain for (C.7a)/(C.7b)): **no paper change**; the Lean may still prove (C.7a) by the chain (§6.3).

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

**B2.** For $n\ge n_D\ge\max\{8,n_1\}$, $2\le\lfloor\log n\rfloor$, so `SGq Px L ⌊log n⌋` holds (A4 at $c=1$).
```lean
have hZ  : ∀ j, LemBHyp (Z j) L := SGq.single …                       -- E Z² = 1, MGF ≤ e^{L²t²/2}
have hX  : ∀ j k σ, j ≠ k → 0 < V j k σ → LemBHyp (Xp j k σ) L       -- Xp = wzs(e_j+σe_k)/√V ; SGq.pair, then normalise
have hX0 : ∀ j k σ, V j k σ = 0 → ∀ᵐ ω, ∀ i, Z j (ω i) + σ * Z k (ω i) = 0
have hpol: ∀ᵐ ω, m j k ω - ρ j k = ¼ * ∑ σ in {σ | 0 < V σ}, σ * V σ * (n⁻¹ * ∑ i, Xp σ (ω i)^2 - 1)
have hsq : Pπ {ω | ∃ v ∈ vars, t_n ≤ |n⁻¹ ∑ (v(ω i)^2 - 1)|} ≤ 2/n²   -- subg_sq_mean_tail + measure_biUnion_le, ≤ p² variables
have hmn : Pπ {ω | ∃ j, x_n ≤ |n⁻¹ ∑ Z j (ω i)|} ≤ 1/n²              -- subg_mean_tail + union over p ≥ 2
-- on the complement: |m-ρ| ≤ t_n (V₊+V₋=4), |ζ̄| ≤ x_n; Step 4 algebra ⇒ |ŝ²/Var-1| ≤ ε'_n, |r̂-ρ| ≤ 4ε'_n = ε_n
-- (iii): row-sum bound (s+w)ε_n, then le_lambdaMin_iff (unchanged); ε_n ≤ ε*_n and ε*_n → 0: TS.m_ev_sqrt / LX.tendsto_log_div_sqrt_nat
```
Hypotheses of `A4:lemB` (b), (c): $\E x^2=1$, $\E e^{tx}\le e^{c^2t^2/2}$ with $c=L\ge1$, i.i.d. copies, $0<\tau\le1$ in (b). For $x_\sigma$:
$V_\sigma>0$, centred; A4 at $w=e_j+\sigma e_k$ and $t/\sqrt{V_\sigma}$ gives the MGF bound with proxy $L$, uniform because A4 is variance-scaled.
Exponents: $nt_n^2/(640L^4)=\frac{1296}{640}\log(pn)\ge2\log(pn)$; $nx_n^2/(2L^2)=2\log(pn)$; unions $p^2\cdot2(pn)^{-2}=2/n^2$, $p\cdot2(pn)^{-2}\le1/n^2$.
Step 4 uses $n\ge2$, $\epsilon'_n\le\frac12$, $2\epsilon'/(1-\epsilon')\le4\epsilon'$.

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
def Cond (n : ℕ) : Prop := (finite ∧ of the deterministic tests in ε*_n, d*_n, q*_n, (A+½)log n, ½ log n)
lemma cond_ev : ∀ᶠ n in atTop, Cond n          -- each conjunct: TS.m_ev_pow / m_ev_sqrt / tendsto_log_div_sqrt_nat, packaged by TS.m_ev_NCond
noncomputable def nC : ℕ := Nat.find (eventually_atTop.1 (cond_ev.and (eventually_ge_atTop (max nD (max nβ (2*(s+u)))))))
theorem improve : Tendsto (fun n => Ps (G n)ᶜ) atTop (𝓝 0) ∧ ∀ n ≥ nC, ∀ ω ∈ G n, ∀ S, … → ∃ j ∈ S₀ \ S, … := by
  -- (G n)ᶜ ⊆ (E n)ᶜ ∪ Cc n ∪ (E n ∩ Dc n); measure_union_le; design ≤ 4/n (n ≥ nD);
  -- (c): LX.tail_N1 (t = log n) or Chebyshev; (d): gaussianReal_abs_ge_le + union bound given the design; squeeze_zero
  -- second part: case_split (r S ≤ (log n)^2) (C8 …) (C9 …)
```
Deterministic tests that (C.10) covers (BC memo): (C.4)(d) $2\log(2s2^s(u+1))+2\log\log n\le u\log n$; (b), (e) $\epsilon_n\le1$, $\log n\le\sqrt n$;
(f) $(s+u)\epsilon^*_n\le\varphi^2/2$, $(n-1)\varphi^2/2\ge1$; (C.6) $n\ge3$; (C.8) $\varphi C_\beta a^*_n+q^*_n\le\eta_0/2$, the gain-factor test, $\eta_0l^-_n/(2\sqrt2)>1$;
(C.9) $d^*_n\le1$, $q^*_n\le1$, $t^*_n+1\le\varphi\log n/(2\sqrt{2s})$, $2t^*_n\le\log n$, $\sqrt n\log n+3c_y\le n$, $(\log n)^2\le n$,
$\varphi^2(\log n)^2/(128s)>l^+_n+1$.

## 5. Changed intermediate statements (what the Lean statement must now match)
**`A7:lemM`** (l.49–61). Old (main `7719eae41`):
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
**`A7:design`** (l.361–372). Old:
```latex
Assume A1 (i.i.d.\ rows), A2 ($\abs{\Sz}\le s$), A3, A4 for single predictors, and the population floor $\varphi^2$ on the
windows $\Sz\cup J$, $\abs J\le w$, for a fixed $w$. There is a fixed $C_D$ such that, with
$\epsilon_n:=C_DL^2\sqrt{\log(pn)/n}\to0$ and probability tending to one:\\
\textup{(i)} $\abs{\hat s_j^2/\Var(x_j)-1}\le\epsilon_n$ for every $j\le p$; so every column is retained, in particular
every column of $\Sz$;\\
\textup{(ii)} every entry of the sample correlation matrix is within $\epsilon_n$ of the population one;\\
\textup{(iii)} $\lmin\{G_T/(n-1)\}\ge\varphi^2-(s+w)\epsilon_n$ for every $T=\Sz\cup J$ with $\abs J\le w$.\\
More precisely the event $\mathcal E_n$ of \textup{(i)--(iii)} has probability at least $1-4/n$ for $n\ge n_D$, with $n_D$
depending on $(A,L)$ and on the onset $n_1$ of A4 at $c=1$.
```
New (l.362–371; items (i)–(iii) and "More precisely" unchanged):
```latex
Assume A1 (i.i.d.\ rows), A2 ($\abs{\Sz}\le s$), A3, A4 (used at $c=1$, on one or two predictors), and the population
floor $\varphi^2$ on the windows $\Sz\cup J$, $\abs J\le w$, for a fixed $w$. There are deterministic $\epsilon_n\le\epsilon^*_n$,
with $\epsilon^*_n\to0$ depending only on $(n,A,L)$, such that, with probability tending to one:\\
   … (i), (ii), (iii) and "More precisely … $n_1$ of A4 at $c=1$." exactly as above …
This bound, and \textup{(i)}, \textup{(ii)} on $\mathcal E_n$, use only A1, A3 and A4.
```
Defined in the proof (l.374–379): $t_n:=36L^2\sqrt{\log(pn)/n}$, $x_n:=2L\sqrt{\log(pn)/n}$, $\epsilon'_n:=2(t_n+x_n^2)+2/n$, $\epsilon_n:=4\epsilon'_n$;
$t^*_n,\epsilon^{\prime*}_n,\epsilon^*_n$ their values at $p=n^A$; $n_D\ge\max\{8,n_1\}$ with $t^*_n\le1$, $\epsilon^{\prime*}_n\le\frac12$ (depends on $(A,L,n_1)$ only);
$\mathcal E_n:=\emptyset$ for $n<n_D$; $\P(\mathcal E_n^c)\le3/n^2\le4/n$ for $n\ge n_D$ (l.400); $\epsilon_n\le328L^2\sqrt{\log(pn)/n}$ for the record (l.411).

**`A7:improve`** (l.420–427). Old → new, one clause: `$\Ps(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$ for $n\ge n_C$, such that, for $n\ge n_C$, on` →
`$\Ps(\mathcal G_n^c)\to0$ such that, for $n\ge n_C$, on`. The rest of the statement (every $S\in\Om$ with $\abs{S\setminus\Sz}\le u$, $S\not\supseteq\Sz$ has a
$j\in\Sz\setminus S$ with $S\cup\{j\}\in\Om$ and $\gamma(S\cup\{j\})>\gamma(S)$) is unchanged.

**(C.4)(g)** (l.509–511). Old: `… $\tfrac12\log n\le\ell_n\le(A+\tfrac12)\log n$ and $\epsilon_n\le C_DL^2\sqrt{(A+1)\log n/n}$ (A3).` New:
`… $\tfrac12\log n\le\ell_n\le(A+\tfrac12)\log n$ (A3) and $\epsilon_n\le\epsilon^*_n$ (Lemma~\ref{A7:design}).`

## 6. Open notes for the Lean pod
1. **Degenerate pair in B2** (Lean requirement (a), Lean lead's condition). $V_\sigma=0$ iff $\rho_{jk}=-\sigma$, so at most one sign per pair
   ($V_++V_-=4$). Then $\zeta_j+\sigma\zeta_k$ is centred with variance 0, so $=0$ a.s. for every row; that sign contributes $0-0$ to the polarisation
   identity, A4 is not invoked for it, and the null set is put inside $\mathcal E_n^c$ (REVIEW_B check 2). Item (iii) keeps its row-sum form $(s+w)\epsilon_n$.
2. **$n_D$ still appears in (C.10)** ($n_C\ge\max\{n_D,n_\beta,2(s+u)\}$, "the onset $n_1$ of A4 (through $n_D$)"). Its value is new ($\ge\max\{8,n_1\}$); its dependence on
   $(A,L,n_1)$ is as the lock states. Since $\mathcal E_n=\emptyset$ below $n_D$, it could be dropped from the max; keeping it is harmless. The paper's $n_D$ and $\epsilon_n$
   need not equal the Lean's own values. REVIEW_B N2 (make $n_D$ "the least index", as $n_C$) is not applied.
3. **B4 withdrawn; the base (C.7) is unchanged** (l.544–560, `A7:amp1` in `multline` form). The single chain saves no printed line, so the paper stays. The Lean may
   still prove (C.7a) by the chain without any paper change (labels, $j^*$, both bounds are the same): $j^*$ the maximiser of $\lvert(\tilde Gt_M)_j\rvert=d_j\lvert\alpha_j\rvert$,
   $r(S)\le\lVert t_M\rVert_1d_{j^*}\lvert\alpha_{j^*}\rvert$, $r(S)\ge(n-1)\lambda_n\lVert t_M\rVert_2^2\ge(n-1)\lambda_n\lVert t_M\rVert_1\min\lvert t_j\rvert$, $d_{j^*}\le\sqrt{n-1}$; (C.7b) from
   $\lVert t_M\rVert_1\le\sqrt s\lVert t_M\rVert_2$. One new scalar fact: $\lVert t\rVert_2^2\ge\lVert t\rVert_1\min\lvert t_j\rvert$ (BC memo §3, `ImproveBounds.lean` sketch).
4. **Hypothesis of `A7:design` is now "A4 at $c=1$ on pairs".** No theorem assumption is strengthened: C2(i) says "Assume A1 to A4", `rem:search` uses Thm 2(b)'s hypotheses
   (which include A4), `A7:improve` lists A4. Part (i) alone needs singles only, so the Lean main `thm_bridge_retained` (single-predictor route) is consistent. PLAN B2 asked
   the Lean lead to confirm the hypothesis; lock v1 §5 answered "either paper route is fine".
5. **Dependency to keep:** A7 now cites `A4:lemB` (`A4_cor2g_part1.tex` l.121), items (b) and (c), with constants $640c^4$ and $2c^2$. The Cor 2G pod should keep that label, both items and both constants.
6. **(E) list is (E1), (E2), (E3), (E5), (E7)**; tags deliberately not renumbered (renumber only after the freeze, if at all). `Thm5/ScoreInsert.lean` docstring "fact (E4)" needs the refresh noted in §3.
7. **REVIEW_B N1 not applied:** in Step 1, "A4 at $c=1$" and "`A4:lemB` with $c=L$" stand five lines apart (read: Lemma B's constant is $L$); $x_\sigma$, $x_n$, $x_j$ coexist as names (rename of $x_\sigma$ withheld because the Lean memo uses it).
8. **Beyond the six waived moves, one locked item changes in content:** (C.4)(g) ($\epsilon_n\le\epsilon^*_n$, same role; not declared in PLAN B5). The old $E^*_n$ of (C.10) is gone with the rewrite; $\epsilon^*_n$ takes its place.
9. **Held:** commit B is held until the Thm 5 proof freeze. The earlier B (`theory/p1b-thm5-B`, 177 pp) was superseded by `-B-r1`, which STATE.md records at 176 pp.
