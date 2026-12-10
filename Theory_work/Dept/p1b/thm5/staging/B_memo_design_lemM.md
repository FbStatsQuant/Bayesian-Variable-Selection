# Commit B (HELD): B1 `A7:lemM` and B2 (+ B5 statement) `A7:design`: memo

Drafted 2026-12-09 for Pod 6. Nothing is committed. Base = `HEAD:Manuscript/jrssb_draft/appendix/A7_thm5.tex`
(793 lines, same as main 8701b940). Commit A is now at `theory/p1b-thm5` HEAD cae0e357 (A7 = 716 lines). Both base
blocks are byte-identical there, at the current-file lines below.

**Revision 1 (lock list v1, §5).** The base sentence "More precisely the event $\mathcal E_n$ of (i)–(iii) has
probability at least $1-4/n$ for $n\ge n_D$, with $n_D$ depending on $(A,L)$ and on the onset $n_1$ of A4 at $c=1$" is
restored **verbatim** in the statement. This is the Lean main `thm_bridge_retained`. Item (i) is verbatim too.
The polarisation proof gives $\P(\mathcal E_n^c)\le3/n^2\le4/n$ for $n\ge n_D$, so the new $n_D$ (from the
polarisation route) satisfies the same sentence. The rest of the statement keeps the B5 form: no `C_D`, and an
envelope $\epsilon^*_n$.

| Block | File | Base lines | Current lines (HEAD cae0e357) | Old → new |
|---|---|---|---|---|
| B1 `A7:lemM` | `staging/B_lemM.tex` | 52–89 | 49–86 | 38 → 32 (−6) |
| B2 `A7:design` | `staging/B_design.tex` | 379–436 | 372–429 | 58 → 58 (0) |

The leading `%` lines of each staging file are headers, not part of the block. A scratch build of the base with both
blocks spliced in is recorded at the end of this memo.

**B2 is FIRM.** Every hypothesis of `A4:lemB` has been checked against A4 (see "Verification"). The degenerate pair
is handled explicitly, and (i)–(iii) are exactly as in the base, including the row-sum form $(s+w)\epsilon_n$ in (iii).
No assumption of Theorem 5 is strengthened. The Lean lead can adopt polarisation now.

**Why B2 saves 0 and not the planned −11..−13.** Removing the three Vershynin citations and the ψ₁ centring saves
about 10 lines. Four additions take most of that back:
- the explicit degenerate case (Lean requirement (a)): +2;
- the deterministic envelope $\epsilon^*_n$, which replaces `C_D` so that (C.4)(g) and (C.10) keep an index
  uniform in the dimension sequence: +1;
- the statement line "this bound, and (i), (ii) on $\mathcal E_n$, use only A1, A3, A4", needed by the v1 lock and by
  `A7:s-search`: +1;
- the restored "More precisely … $1-4/n$ …" sentence (v1 lock): +2;
- the definitions of $t_n$, $x_n$, $\epsilon'_n$ and $n_D$ moved to the top of the proof: +2..3.

---

## B1: `A7:lemM` for nonnegative integrands only

### Step map (old → new)
| Old | New |
|---|---|
| Statement: $g$ "nonnegative or $\lvert g\rvert\le k(d)$, $k$ finite on valid data" | $g\ge0$ only; $\bar g\in[0,\infty]$ |
| (a) "for nonnegative integrands (and for signed expectations when defined)" | (a) with $h$ measurable; the signed clause is deleted |
| (b) "sum of single-island terms" | (b) "sum of **nonnegative** single-island terms" |
| Proof ¶1: independence of $U^r$ and $X$; bounded case by `A6:lem1`(b) | unchanged, word for word |
| Proof ¶1: $g\ge0$ by $g\wedge m$ and monotone convergence | kept; now also says that $\bar g$ is measurable as an increasing limit (this closes a small gap) |
| Proof ¶1: "For data-bounded signed $g$ … $g^\pm$ … localise on $\{k(d)\le m\}$ … no global first moment. Every use below can take nonnegative integrands." | **deleted** |
| Proof ¶2: (a) "with the same localisation available for signed integrands" | deleted |
| Proof ¶2: (b) "for nonnegative $h_r$" | written as "with $h_r\ge0$"; the rest is unchanged |

"Joint measurability" (base l.91–108) is **untouched**. None of its sentences served only the signed case.

One optional wording trim lies **outside** the B1 range, in the locked paragraph "Where Lemma `A7:lemM` is used",
base l.118–119: "Thus all the named integrands are nonnegative and finite at fixed data even if their uniform bound
depends on $d$." The clause "and finite … depends on $d$" served only the data-bounded signed case. Nonnegativity is
still needed and still true, so it can stay. Not edited.

### Lean delta
- **Reused:** `SmcBvs.Thm4.RandomCalibCore.condMeanLE_of_indep`. It is exactly the nonnegative route: lintegral of
  `ofReal ∘ g` with Tonelli via `lintegral_prod`, and it needs no global first moment.
- **Unused (never formalised):** the data-bounded signed lemma and its localisation on $\{k(d)\le m\}$, about 80–160 LOC
  (inventory §A, "One-island transfer").
- **Bypassed but used elsewhere:**
  - `RandomCalibCore.condMeanEq_of_indep` (global bound). It is used inside RandomCalibCore (l.94) for Thm 4.
  - `SmcBvs.freezing` (`Thm4/AnalyticHelpers.lean:407`). In Lean the paper's "bounded case + monotone convergence"
    is a single Tonelli step on ENNReal, so freezing is not needed. Thm 4 uses it.

### Lean proof sketch
```
-- X = (Dat, Cal, Deliv), U = U^r (one island). Hyp: IndepFun X U Ps on valid data (from (R-C), per island)
lemma lemM (g : α × β → ℝ) (hg : Measurable g) (hg0 : 0 ≤ g) (h : α → ℝ) (hh : Measurable h)
    (hb : ∀ x ∈ Valid ∩ Delivered, ∫⁻ u, ofReal (g (x,u)) ∂λ ≤ ofReal (h x)) :
    ∫⁻ ω in Ln, ofReal (g (X ω, U ω)) ∂Ps ≤ ∫⁻ ω in Ln, ofReal (h (X ω)) ∂Ps := by
  -- Ln = X ⁻¹' A, A measurable (validity, branch, delivery are functions of X)
  -- λ = Ps.map U on valid data (from (R-C))
  exact condMeanLE_of_indep Ps _ hX hU hXU hg (hb' := hb restricted to A) A hA
-- (b): apply to each island r and sum with lintegral_finset_sum; coefficients 1/R, 1/N are inside the summands
```
The identity form ($\Ez g=\bar g(X)$ a.s.) is not needed by any use. Every use goes through (a) or (b) as an
inequality.

### Downstream uses in A7 (base lines), all still valid
| Where | Integrand | Status |
|---|---|---|
| l.112–114, T(1) | $W_r\bar e_r$, $(1-W_r)^+$, pooled $\sum_rW_r\bar e_r$ | ≥ 0 ($W_r>0$, In-4); (a) and (b) ✓ |
| l.115–116, T(2), T(3) | $(1-W_r)^+$, $\lvert W_r-1\rvert$, $V_ie_i$, $V_i$, $W_r\nu_r$ | ≥ 0 ✓ |
| l.117–119, Cor 4 | $\nu_r$, $W_r\nu_r$, $(W_r-1)^2$ | ≥ 0 ✓ |
| l.313, 319, 324, 328, large-sample readings | capped bounds $\min\{1,\cdot\}$ of nonnegative quantities | (a) ✓ |
| l.733, sufficient conditions for (V0) (free) | $\nu$ | (a) ✓ |

No use is signed. "For signed expectations when defined" was never invoked.

---

## B2 (+ B5, statement part): `A7:design` by polarisation

### New statement (summary)
- **Hypothesis.** "A4 for single predictors" becomes "A4 (used at $c=1$, on one or two predictors)".
- **Conclusion.** "There are deterministic $\epsilon_n\le\epsilon^*_n$, with $\epsilon^*_n\to0$ depending only on
  $(n,A,L)$, such that, with probability tending to one: (i)–(iii)."
- **Items (i)–(iii)** are word for word as in the base (base l.383–386), with (iii) $\ge\varphi^2-(s+w)\epsilon_n$.
- **"More precisely … $1-4/n$ for $n\ge n_D$ …"** is word for word as in base l.387–388 (v1 lock).
- **New last line.** "This bound, and (i), (ii) on $\mathcal E_n$, use only A1, A3 and A4."
- **Gone from the statement:** `C_D` and $\epsilon_n:=C_DL^2\sqrt{\log(pn)/n}$.
- **In the proof:**
  - $\epsilon_n=8(t_n+x_n^2+1/n)$, with $t_n=36L^2\sqrt{\log(pn)/n}$ and $x_n=2L\sqrt{\log(pn)/n}$;
  - $\epsilon^*_n$ is its value at $p=n^A$;
  - $n_D\ge\max\{8,n_1\}$ depends only on $(A,L,n_1)$, and $\mathcal E_n:=\emptyset$ for $n<n_D$;
  - $\P(\mathcal E_n^c)\le3/n^2\le4/n$ for $n\ge n_D$;
  - for the record, $\epsilon_n\le328L^2\sqrt{\log(pn)/n}$.

### Step map (old → new)
| Old | New |
|---|---|
| Preamble: $n\ge\max\{3,n_1\}$ | Preamble: $t_n,x_n,\epsilon'_n,\epsilon_n$; envelopes at $p=n^A$; $n_D\ge\max\{8,n_1\}$; $\mathcal E_n=\emptyset$ below $n_D$ |
| Step 1: A4 at $w=e_j$; Vershynin 2.5.2 gives $\lVert\zeta_j\rVert_{\psi_2}\le C_0L$ | Step 1: A4 at $c=1$ for $w=e_j$ and $w=e_j\pm e_k$ ($\log n\ge2$). $\zeta_j$ and the normalised $x_\sigma=(\zeta_j+\sigma\zeta_k)/\sqrt{V_\sigma}$ satisfy `A4:lemB` with $c=L$. **Degenerate sign** $V_\sigma=0$: $\zeta_{ij}+\sigma\zeta_{ik}=0$ a.s., no $x_\sigma$ |
| Step 2: Vershynin 2.7.7 and the ψ₁ centring and triangle inequality, proved inline | Step 2: polarisation, $m_{jk}-\rho_{jk}=\tfrac14\sum_{\sigma:V_\sigma>0}\sigma V_\sigma(n^{-1}\sum x_{i\sigma}^2-1)$ a.s.; with $V_++V_-=4$ this gives $\lvert m_{jk}-\rho_{jk}\rvert\le t_n$ |
| Step 3: Vershynin 2.8.3 (Bernstein), $c_B$, $a$, union bound $2/n$; Chernoff for the means, $2/n$ (total $4/n$) | Step 3: `A4:lemB`(b) at $\tau=t_n\le1$ for $\le p^2$ variables gives $2/n^2$; `A4:lemB`(c) at $\tau=x_n$ for $p$ means gives $1/n^2$; total $3/n^2\le4/n$ |
| Step 4: $c_{jk}$, retention, $\hat r_{jk}$, $4\epsilon'_n\le\epsilon_n$ via `C_D` | Step 4: the same chain word for word, ending in $4\epsilon'_n=\epsilon_n$. Then "Steps 1–4 use only A1, A3, A4" |
| Step 5 | **byte-identical** |

### Verification of the hypotheses of `A4:lemB` (A4_cor2g_part1.tex l.121)
`A4:lemB` asks for: $\mathsf x$ real, $\E\mathsf x^2=1$, $\E e^{t\mathsf x}\le e^{c^2t^2/2}$ for all $t$, $c\ge1$;
i.i.d. copies; (b) needs $0<\tau\le1$; (c) needs $\tau>0$.

- **A4** (03_assumptions l.59): $L\ge1$ is fixed. For every $c>0$ there is $n_c$ such that for $n\ge n_c$, all $t$
  and all $w$ supported on at most $c\log n$ predictors, $\E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\Var(w^\top\zeta)/2\}$.
  Every predictor has positive finite variance.
- **At $c=1$:** supports of size 2 are covered once $\log n\ge2$, that is $n\ge8$, and $n\ge n_1$. Hence $n_D\ge\max\{8,n_1\}$.
- **$\zeta_j$:** centred by definition (02_model_method l.20), $\Var=1$, so $\E\zeta_j^2=1$. A4 at $w=e_j$ gives the
  MGF bound with $c=L$ ✓.
- **$x_\sigma$ with $V_\sigma>0$:**
  - centred, so $\E x_\sigma^2=\Var(\zeta_j+\sigma\zeta_k)/V_\sigma=1$;
  - A4 at $w=e_j+\sigma e_k$ and $t/\sqrt{V_\sigma}$ gives $\E e^{tx_\sigma}\le\exp\{L^2(t^2/V_\sigma)V_\sigma/2\}=e^{L^2t^2/2}$;
  - the proxy is uniform ($L$) because A4 is scaled by $\Var(w^\top\zeta)$ ✓.
  - This answers the inventory's caveat (§D, (ii)): "applying the square theorem to an arbitrarily normalised pair
    without a uniform proxy would introduce an extra assumption". A4 itself is variance-scaled, so no extra
    assumption is needed.
- **$V_\sigma=0$:** this happens iff $\rho_{jk}=-\sigma$, so at most one sign per pair, since $V_++V_-=4$. Then
  $\zeta_j+\sigma\zeta_k$ is centred with variance 0, so it is 0 a.s., and for every row by i.i.d. The σ-term is
  $0-0$ a.s. No normalisation is needed, and A4 is not invoked for it.
- **i.i.d. copies:** rows are i.i.d. (A1), so each variable's row copies are i.i.d. ✓
- **$\tau$ ranges:** $t_n\le t^*_n\le1$ for $n\ge n_D$ ✓; $x_n>0$ ✓.
- **Exponents:**
  - $nt_n^2/(640L^4)=\tfrac{1296}{640}\log(pn)\ge2\log(pn)$;
  - $nx_n^2/(2L^2)=2\log(pn)$;
  - the unions are $p^2\cdot2(pn)^{-2}=2/n^2$ and $p\cdot2(pn)^{-2}\le1/n^2$ ✓.
- **Theorem 5 already assumes A4 in full.** C2(i) in the main text says "Assume A1 to A4". `rem:search` uses the
  hypotheses of Thm 2(b), which include A4. A7:improve lists A4. So moving the lemma's hypothesis from singles to
  pairs **adds no assumption to any theorem**. Only the hypothesis line of the intermediate lemma changes.

### Lean delta
- **Reused, exact signature match:**
  - `Cor2G.subg_sq_mean_tail` (`Cor2G/GenericProb.lean:508`, Lemma B(b): `1 ≤ c`, `∫X² = 1`, MGF lintegral bound,
    `0<τ≤1`);
  - `Cor2G.subg_mean_tail` (l.420, Lemma B(c));
  - `Design/LDes.SGq.single` (diagonal);
  - for Step 4 and retention: `sratio_eq`, `B1b_retained`, `B1b_pret`, `ThmM.sampleCorrX`, `dcol_sq_eq`,
    `gram_apply_eq`, `TruthSeq.iidLaw_map_proj`;
  - for (iii): the row-sum route with `le_lambdaMin_iff`, unchanged.
- **New, small:**
  - `SGq.pair`: the analogue of `SGq.single` for `w = single j 1 + σ • single k 1`, `supSize ≤ 2`, about 20–40 LOC;
  - normalisation: `SubG (wzs w) (K²V)` with `V > 0` gives `SubG (wzs w / √V) K²` and second moment 1, about 20–40 LOC;
  - degenerate sign: variance 0 and centred gives a.e. 0, lifted to the product measure, about 15–30 LOC;
  - the polarisation identity and the union bounds over `Fin p × Fin p × Bool`, about 60–120 LOC.
- **Bypassed, never formalised:**
  - Vershynin Prop. 2.5.2, Lemma 2.7.7 and Cor. 2.8.3;
  - the ψ₁-norm centring and triangle inequality;
  - the constants $C_0$, $c_B$, $K_1$, $a$, `C_D`;
  - the "centered-product Bernstein estimate" that the inventory planned for (ii), estimated at 280–550 LOC.
- **Bypassed but used elsewhere:**
  - `B1a_col` and `B1a_prob` (the fixed [1/2, 2] bounds, superseded by $\lvert\cdot-1\rvert\le\epsilon_n$), used by Thm 2;
  - the `Probability/SubExp` tools `pi_sq_upper_tail_gen`, `pi_sq_lower_tail_gen`, `pi_chernoff_ge/le` and
    `SubG.lintegral_pow_le`, used by Thms 1–2;
  - `ThmM.quad_ge_of_near` (sum of absolute errors), used in ThmM.
- **Net estimate:** (i)+(ii) go from 380–770 LOC in the inventory to about 150–300 LOC, a saving of about 230–470.

### Lean proof sketch
```
-- n ≥ nD ≥ max 8 n1, so 2 ≤ ⌊log n⌋ and SGq Px L ⌊log n⌋ holds (A4 at c=1)
-- variables: Z j := zstd j (j : Fin p);  Xp j k σ := wzs (e j + σ e k) / √(V σ)  when V σ > 0
have hZ  : ∀ j, LemBHyp (Z j) L := SGq.single …            -- E Z² = 1, MGF ≤ e^{L²t²/2}
have hX  : ∀ j k σ, j ≠ k → 0 < V j k σ → LemBHyp (Xp j k σ) L := SGq.pair … |>.normalise
have hX0 : ∀ j k σ, V j k σ = 0 → ∀ᵐ ω, ∀ i, Z j (ω i) + σ * Z k (ω i) = 0  -- variance-zero ⇒ a.e. zero
have hpol: ∀ᵐ ω, m j k ω - ρ j k = ¼ * ∑ σ in {σ | 0 < V σ}, σ * V σ * (n⁻¹ * ∑ i, Xp σ (ω i)^2 - 1)
have hsq : Pπ {ω | ∃ v ∈ vars, t_n ≤ |n⁻¹ ∑ (v(ω i)^2 - 1)|} ≤ 2/n²   -- subg_sq_mean_tail + measure_biUnion_le
have hmn : Pπ {ω | ∃ j, x_n ≤ |n⁻¹ ∑ Z j (ω i)|} ≤ 1/n²              -- subg_mean_tail + union
-- on the complement: |m - ρ| ≤ t_n (V₊+V₋ = 4), |ζ̄| ≤ x_n; Step 4 algebra ⇒ |ŝ²/Var - 1| ≤ ε'_n, |r̂ - ρ| ≤ 4ε'_n = ε_n
-- (iii): row-sum bound (s+w)ε_n, then le_lambdaMin_iff (unchanged)
-- ε_n ≤ ε*_n (monotone in p, p ≤ n^A) and ε*_n → 0: TS.m_ev_sqrt / LX.tendsto_log_div_sqrt_nat
```

### Downstream uses of `A7:design` in A7 (base lines; current = base − 7 up to l.436 and base − 8 after it) and whether each still follows
| Where | Use | Status |
|---|---|---|
| l.361–363, (E3) | "used as Weyl's inequality in Lemma A7:design" | Step 5 is byte-identical ✓ |
| l.482–483, (C.2) | on $\mathcal E_n$ every column is retained, so retained $p$ = raw $p$ | (i) ✓ |
| l.486–487, (C.3) | "With all columns retained" | (i) ✓ |
| l.501–503, (C.4)(a) | "Lemma A7:design with $w=u$; A1–A4 …": $\lambda_n\ge\varphi^2-(s+u)\epsilon_n$, $b_j^2(1\mp\epsilon_n)$ | (iii), (i) ✓. Hypotheses: C2 assumes A4 in full, so pairs are covered ✓ |
| l.518–521, (C.4)(b) | $1+\epsilon_n\le2$ | ✓ (a marked inequality; $\epsilon_n\le\epsilon^*_n$) |
| l.524–526, (C.4)(f) | $(s+u)\epsilon_n\le\varphi^2/2$ | ✓ via $\epsilon_n\le\epsilon^*_n$ |
| **l.527–529, (C.4)(g)** (current l.519–521) | "$\epsilon_n\le C_DL^2\sqrt{(A+1)\log n/n}$ (A3)" | **BREAKS: `C_D` no longer exists.** Replace with "$\epsilon_n\le\epsilon^*_n$ (Lemma A7:design)". Same role: a deterministic envelope depending only on $(n,A,L)$. **Not in PLAN B5's line list; must be added to BC's edits.** |
| l.570–572, (C.7a) | $\lambda_n\ge\varphi^2-(s+u)\epsilon_n$, $\lvert t_j\rvert\ge\bbmin\sqrt{1-\epsilon_n}$, $\epsilon_1\to0$ | ✓ sharp form kept ((iii) unchanged; $\epsilon_n\to0$) |
| l.610–614, (C.10) | $n_C\ge\max\{n_D,\dots\}$; "onset $n_1$ of A4 (through $n_D$)" | ✓ $n_D$ is still defined in the proof and depends only on $(A,L,n_1)$. Since $\mathcal E_n=\emptyset$ below $n_D$, $n_D$ could be dropped from the max; keeping it is harmless (BC's choice) |
| **l.617, (C.10)** (current l.604) | "$E_n^*=C_DL^2\sqrt{(A+1)\log n/n}$" | **must become $E^*_n:=\epsilon^*_n$.** This is inside B5's range (BC) |
| l.639–640, (C.10) | "Lemma A7:design from $n_D$ … give $\Ps(\mathcal G_n^c)\le4/n+\dots$" | ✓ follows from the restored statement as is. B5 (BC) may still write $\to0$ |
| l.651–652, C2(i) | $\Ps(\mathcal G_n^c)$ | after Z7 (commit A) "$\to0$" ✓ |
| l.704–705, `A7:s-search` (current l.689–690, after Z7: "$\to0$") | "$\Ps(\mathcal E_n^c)\to0$ (Lemma A7:design(i), under A1, A3, A4)" | ✓ The new statement line "this bound, and (i), (ii) on $\mathcal E_n$, use only A1, A3, A4" supports the parenthesis. `rem:search` assumes Thm 2(b)'s hypotheses, so A4 for pairs is available. The pre-Z7 form "$\le4/n$" would also follow |
| main text l.605–607 | "under A3 and A4 no column is constant … with probability tending to one" | ✓ consistent with (i) |

### Items on lock list §1.4 whose content changes
- **`A7:design` (i)–(iii) and the v1 lock "(i), $\le4/n$ for $n\ge n_D$, A1, A3, A4":** content unchanged, with the
  wording verbatim. The statement's preamble changes as PLAN B2/B5 declare: hypothesis singles → pairs; $\epsilon_n$
  is no longer $C_DL^2\sqrt{\log(pn)/n}$ but a deterministic sequence with an envelope $\epsilon^*_n$. The value of
  $n_D$ changes (now $\ge\max\{8,n_1\}$, from $t^*_n\le1$, $\epsilon'^*_n\le\frac12$), but its dependence on
  $(A,L,n_1)$ is as stated.
- **(C.4)(g):** content touch **not declared in PLAN B5.** The envelope `C_D L²√((A+1)log n/n)` becomes $\epsilon^*_n$.
  It has the same role (deterministic, $(n,A,L)$ only, $\to0$), so the marked inequalities and the uniform $n_C$ are
  unaffected.
- **(C.10) $E^*_n$:** the same substitution. It falls inside B5's declared range.

## Scratch build
The base A7 with both blocks spliced, built in a scratch copy (`git archive HEAD`, pdflatex → bibtex → pdflatex ×2):
see the result appended below.

**Result (2026-12-09, revision 0, B2 at 56 lines):** the file went from 793 to 785 lines. 0 LaTeX errors, 0 undefined references, 0 undefined
citations, 182 pp (the same as the base; the −8 lines do not cross a page boundary on their own).

**Result, revision 1 (2026-12-09).** Both blocks were spliced into the current HEAD A7 (cae0e357, commit A in):
716 → 710 lines. 0 LaTeX errors, 0 undefined references, 0 undefined citations. The build has 180 pp.
