# B′: zero-Lean paper alignment to the frozen Lean (F1, F2, F4)

File: `staging/A7_Bp.tex`, the full A7. Base: B r2, `2bc98f71f:Manuscript/jrssb_draft/appendix/A7_thm5.tex` (690 lines).
Frozen Lean: `lean/thm5 @ a62adb884`. Nothing is committed.

## Outcome

| Item | Outcome | Base lines (r2) | New lines (Bp) | Source Δ | Printed rows Δ |
|---|---|---|---|---|---|
| F1 (C.7a), `A7:amp1` chain = `jstar_generic` | **done** | 545–556 | 543–556 | 0 | +1 |
| F2 `A7:lemM` proof by Tonelli = `OneIsland.lemM` | **done** | 70–74 | 70–72 | −2 | −2 |
| F4 (C.1) determinants by the determinant lemma = `DS_insert` | **done** (same source length, one printed row shorter) | 444–452 | 442–450 | 0 | −1 |
| **Total** | | | | **690 → 688 (−2)** | **−2** |

- Printed rows were counted with `pdftotext` per block.
- A7 still spans p.143–155 and ends at the same place: p.155, line 34 of 47, in both r2 and Bp. The −2 rows are
  absorbed by the page breaks.
- My first draft of F4 had the same row count as the base but taller inline material, and it pushed item (a) of
  (C.4) to the next page. I tightened it until it no longer does. The final F4 is one printed row shorter than base.

**Build** (scratch worktree on 2bc98f71f, `tools/build.sh`): 175 pages, 0 errors, 0 undefined references or
citations, 0 multiply defined labels, A7 p.143–155 (13 pages), BUILD PASS. The overfull/underfull counts (3/1) are
the same as r2.

**Lockcheck** (`BUILD_DIR=… lockcheck.sh`, WORKTREE): scope (e) is ok. The B-waived items stay WAIVED. There are two
FAILs:
1. `FAIL [disp:A7:amp1]`: expected, from F1.
2. `FAIL [span:\ref{A6:lem1}(b)]`: a consequence of F2. The old proof cited `A6:lem1`(b) (the bounded case), and the
   Tonelli route does not use it. `A6:lem1` stays cited in A7 through (c), in "Joint measurability", so the
   label-level check passes. The correspondence report's F2 resolution foresaw this ("drops the citation of
   `A6:lem1`(b) here"). It needs a waiver, or the alternative below.
   - **Alternative:** keep the span by adding "(for bounded $g$ this is Lemma~\ref{A6:lem1}(b))". That costs one
     source line, so F2 would be −1, and it would cite a route the Lean does not take. Not recommended.

## F1: (C.7a), display `A7:amp1` (verbatim; for the THM5 lead)

Conditions from the lead, checked against the new text:
- r ≤ ‖t‖₁ d_{j*}|α_{j*}|: yes.
- r ≥ (n−1)λ‖t_M‖₂²: yes.
- Hence |α_{j*}| ≥ √(n−1)λ m for a lower bound m of |t_j| on M: yes, with m = min_M|t_j|.
- No √|M| step: yes.
- Endpoints unchanged: `\abs{\alpha_{j^*}}` on the left; `\sqrt{n-1}\,\lambda_n\min_{j\in M}\abs{t_j}` and
  `(1-\epsilon_1)\,\varphi\,C_\beta\sqrt{\ell_n}` at the end.
- Same j*: yes.
- Label, tag and `multline` form: unchanged.
- `A7:amp2`: the display is byte-identical. Only its lead-in sentence changes; the old one repeated the two facts that
  now come before (C.7a).

**Old (B r2, l.545–556):**
```latex
A2). Let $\tilde G:=X_M^\top(I-P_S)X_M$. By (E2), $\lmin(\tilde G)\ge\lmin(G_{S\cup\Sz})\ge(n-1)\lambda_n$. Since
$(I-P_S)x_l=0$ for $l\in S$: $(I-P_S)\mu=(I-P_S)X_Mt_M$, $r(S)=t_M^\top\tilde Gt_M$, and $d_j\alpha_j=(\tilde Gt_M)_j$ for
$j\in M$. Let $j^*:=\arg\max_{j\in M}\abs{(\tilde Gt_M)_j}$. Then
\begin{multline}\label{A7:amp1}
  \abs{\alpha_{j^*}}\ \ge\ \frac{\norm{\tilde Gt_M}_2}{\sqrt{\abs M}\sqrt{n-1}}\ \ge\ \frac{(n-1)\lambda_n\norm{t_M}_2}{\sqrt{\abs M}\sqrt{n-1}}\ \ge\ \sqrt{n-1}\,\lambda_n\min_{j\in M}\abs{t_j}\\
  \ge\ (1-\epsilon_1)\,\varphi\,C_\beta\sqrt{\ell_n},\tag{C.7a}
\end{multline}
where the last step holds for $n\ge n_\beta$ (A7$'$(b)) and uses $\lambda_n\ge\varphi^2-(s+u)\epsilon_n$,
$\abs{t_j}\ge\bbmin\sqrt{1-\epsilon_n}$ and $\varphi\,\bbmin\ge C_\beta\sqrt{\ell_n/n}$, and
$1-\epsilon_1:=\{1-(s+u)\epsilon_n/\varphi^2\}\sqrt{1-\epsilon_n}\sqrt{(n-1)/n}\to1$. Also
$r(S)=\sum_{j\in M}t_j(\tilde Gt_M)_j\le\norm{t_M}_1\,\abs{(\tilde Gt_M)_{j^*}}$, $\norm{t_M}_1\le\sqrt s\norm{t_M}_2$ and
$r(S)\ge(n-1)\lambda_n\norm{t_M}_2^2$, so
```

**New (A7_Bp, l.543–554; the `A7:amp2` display follows unchanged):**
```latex
A2). Let $\tilde G:=X_M^\top(I-P_S)X_M$. By (E2), $\lmin(\tilde G)\ge\lmin(G_{S\cup\Sz})\ge(n-1)\lambda_n$. Since
$(I-P_S)x_l=0$ for $l\in S$: $(I-P_S)\mu=(I-P_S)X_Mt_M$, $r(S)=t_M^\top\tilde Gt_M\ge(n-1)\lambda_n\norm{t_M}_2^2$, and
$d_j\alpha_j=(\tilde Gt_M)_j$ for $j\in M$. Let $j^*:=\arg\max_{j\in M}\abs{(\tilde Gt_M)_j}$. Then
$r(S)=\sum_{j\in M}t_j(\tilde Gt_M)_j\le\norm{t_M}_1\,d_{j^*}\abs{\alpha_{j^*}}$, $d_{j^*}\le\sqrt{n-1}$ and $\norm{t_M}_2^2\ge\norm{t_M}_1\min_{j\in M}\abs{t_j}$, so
\begin{multline}\label{A7:amp1}
  \abs{\alpha_{j^*}}\ \ge\ \frac{r(S)}{\norm{t_M}_1\sqrt{n-1}}\ \ge\ \frac{(n-1)\lambda_n\norm{t_M}_2^2}{\norm{t_M}_1\sqrt{n-1}}\ \ge\ \sqrt{n-1}\,\lambda_n\min_{j\in M}\abs{t_j}\\
  \ge\ (1-\epsilon_1)\,\varphi\,C_\beta\sqrt{\ell_n},\tag{C.7a}
\end{multline}
where the last step holds for $n\ge n_\beta$ (A7$'$(b)) and uses $\lambda_n\ge\varphi^2-(s+u)\epsilon_n$,
$\abs{t_j}\ge\bbmin\sqrt{1-\epsilon_n}$ and $\varphi\,\bbmin\ge C_\beta\sqrt{\ell_n/n}$, and
$1-\epsilon_1:=\{1-(s+u)\epsilon_n/\varphi^2\}\sqrt{1-\epsilon_n}\sqrt{(n-1)/n}\to1$. The first bound in~\eqref{A7:amp1},
$\norm{t_M}_1\le\sqrt s\norm{t_M}_2$ and $\norm{t_M}_2^2\le r(S)/\{(n-1)\lambda_n\}$ give
```

**Step map to `ImproveBounds.lean` @a62adb884:**

| Paper step | Lean |
|---|---|
| `(I−P_S)μ = (I−P_S)X_Mt_M`; `d_jα_j = (G̃t_M)_j` | `jstar_generic` l.551 ("(I − P_S) μ = ∑_M t_j r_j"), l.556 (`hrν`, "r_jᵀ ν = d_j α_j") |
| `j* := argmax_M |(G̃t_M)_j|` | l.569 (`Finset.exists_max_image` of `|r_jᵀν|`) |
| `r(S) = Σ_M t_j(G̃t_M)_j ≤ ‖t_M‖₁ d_{j*}|α_{j*}|`, with `d_{j*} ≤ √(n−1)` | l.563 (`hrsum`), l.573 (`hdle`), l.584 ("r ≤ ‖t_M‖₁ d_{j*}|α_{j*}| ≤ ‖t_M‖₁√(n−1)|α_{j*}|") |
| `r(S) ≥ (n−1)λ_n‖t_M‖₂²` (E2) | l.599 ("r ≥ (n−1)λ‖t_M‖₂² ((E2))"), l.619 (`resid_floor`) |
| `‖t_M‖₂² ≥ ‖t_M‖₁ min_M|t_j|`; the chain to `√(n−1)λ_n min|t_j|` | l.625–656 ("(C.7a)", `hmT` l.627, for every lower bound m) |
| last step, `≥ (1−ε₁)φC_β√ℓ_n` | `GoodData.exists_jstar_beta` (l.1287), `tCoef_ge_betaMin` (l.1261), `amp_identity` (l.1277) |
| (C.7b): first bound, `‖t‖₁ ≤ √s‖t‖₂`, `‖t‖₂² ≤ r/((n−1)λ)` | l.657–696 ("(C.7b)", `hCS` l.664, `hb5` l.688) |
| use on the good event | `GoodData.exists_jstar` (l.1233) |

## F2: `A7:lemM` proof, Tonelli

The statement is unchanged from B r2.

**Old (r2 l.70–74):**
```latex
written for the stream of one island only, never for the vector of the $R$ streams. For bounded measurable $g$, the
measurability lemma of Appendix~\ref{app:thm4}, with this pair $X$ and $Y=U^r$
(Lemma~\ref{A6:lem1}(b)), gives measurability of $\bar g$ and the stated conditional mean. For $g\ge0$, apply the
bounded result to $g\wedge m$ and let $m\uparrow\infty$. Monotone convergence for the $\lambda$-integrals and for the
conditional means makes $\bar g$ the increasing limit of measurable functions and yields the identity, allowing $+\infty$.
```

**New (Bp l.70–72):**
```latex
written for the stream of one island only, never for the vector of the $R$ streams. So for measurable $A$ the law of
$(X,U^r)$ on $\{X\in A\}$ is the product of the law of $X$ on $A$ and $\lambda$; as $g\ge0$ is jointly measurable, Tonelli's
theorem makes $\bar g$ measurable and gives $\Es[\ind{X\in A}g(X,U^r)]=\Es[\ind{X\in A}\bar g(X)]$, the stated conditional mean.
```

The step before it (r2 l.63–69, unchanged) is (R-C), then independence of `U^r` and `X`.

| Paper step | `OneIsland.lean` @a62adb884 |
|---|---|
| independence of `U^r` and `X` (unchanged text) | hypothesis `hXY : IndepFun X Y P` |
| law of `(X,U^r)` on `{X∈A}` = (law of X on A) ⊗ λ | `lemM_map_restrict` l.50–61 |
| `ḡ` measurable | `lemM` l.70 (`Measurable.lintegral_prod_right'`) |
| `E[1{X∈A} g(X,U^r)] = E[1{X∈A} ḡ(X)]` by Tonelli | `lemM` l.72–75 (`lintegral_map`, `lemM_map_restrict`, `lintegral_prod`, `setLIntegral_map`) |
| (a), (b), launch indicator (unchanged text) | `lemM_le`, `lemM_measure_le`, `lemM_sum_le`, `lemM_sum_measure_le`, `launch_eq_preimage` |

## F4: (C.1) determinants, the rank-one determinant lemma

The display `A7:C1`, the prior step, the definitions of `B_S`, `c_j`, `a_j` (notation paragraph) and the
Sherman–Morrison display are unchanged. The fit text is merged into the same rank-one update.

**Old (r2 l.444–452):**
```latex
($k+1\le p$). \emph{Determinants.} $I+G_{S^+}$ has the blocks $I+G_S$, $X_S^\top x_j$ and $1+\norm{x_j}^2$; its Schur
complement gives $\det(I+G_{S^+})=\det(I+G_S)(1+a_j)$. $H_{S^+}=I+(n+1)G_{S^+}$ has the blocks $H_S$,
$(n+1)X_S^\top x_j$, $1+(n+1)\norm{x_j}^2$, and $(n+1)H_S^{-1}=(G_S+\varepsilon_0I)^{-1}$, so
$\det H_{S^+}=\det H_S\{1+(n+1)\norm{x_j}^2-(n+1)^2x_j^\top X_SH_S^{-1}X_S^\top x_j\}=\det H_S\{1+(n+1)c_j\}$. \emph{Fit.}
For $v\in\R^{\abs S}$ let $f_S(v)=\norm{y-X_Sv}^2+(\norm{X_Sv}^2+\norm v^2)/n$; its minimiser $v$ solves $H_Sv=n\,z_S$, and
the minimum is $y^\top y-z_S^\top v=y^\top y-n\,z_S^\top H_S^{-1}z_S=Q_S$. As $B_S=I-(n+1)X_SH_S^{-1}X_S^\top$, this reads
$Q_S=\{y^\top y+n\,y^\top B_Sy\}/(n+1)$. Since $\{I+(n+1)X_SX_S^\top\}X_S=X_SH_S$, also $\{I+(n+1)X_SX_S^\top\}B_S=I$, so
$B_S=\{I+(n+1)X_SX_S^\top\}^{-1}\succ0$ and $c_j\ge0$; the same holds at $S^+$, where $X_{S^+}X_{S^+}^\top=X_SX_S^\top+x_jx_j^\top$.
So the Sherman--Morrison formula gives
```

**New (Bp l.442–450):**
```latex
($k+1\le p$). \emph{Determinants.} Put $W_S:=X_SX_S^\top$; then $W_{S^+}=W_S+x_jx_j^\top$, and for $c>0$,
$(I+cW_S)X_S=X_S(I+cG_S)$ gives $(I+cW_S)^{-1}=I-X_S(G_S+c^{-1}I)^{-1}X_S^\top$ for every model. So
$a_j=x_j^\top(I+W_S)^{-1}x_j$ and $B_S=(I+(n+1)W_S)^{-1}=I-(n+1)X_SH_S^{-1}X_S^\top\succ0$, $c_j\ge0$. By Sylvester's
identity $\det(I+cG_S)=\det(I+cW_S)$, and by the determinant lemma
$\det(I+cW_{S^+})=\det(I+cW_S)\{1+c\,x_j^\top(I+cW_S)^{-1}x_j\}$; at $c=1$ and $c=n+1$ this is
$\det(I+G_{S^+})=\det(I+G_S)(1+a_j)$ and $\det H_{S^+}=\det H_S\{1+(n+1)c_j\}$. \emph{Fit.} For $v\in\R^{\abs S}$ let
$f_S(v)=\norm{y-X_Sv}^2+(\norm{X_Sv}^2+\norm v^2)/n$; its minimiser $v$ solves $H_Sv=n\,z_S$, and the minimum is
$y^\top y-z_S^\top v=y^\top y-n\,z_S^\top H_S^{-1}z_S=Q_S$, that is, $Q_S=\{y^\top y+n\,y^\top B_Sy\}/(n+1)$. For the same
update, the Sherman--Morrison formula gives
```

**Algebra.**
- `(I+cW)X = X(I+cG)`, so `(I+cW)(I − X(G+c⁻¹I)⁻¹Xᵀ) = I + cW − cX(I+cG)(I+cG)⁻¹Xᵀ = I`.
- At c = 1 this is the `a_j` matrix. At c = n+1 it is `B_S`, and `cX(I+cG)⁻¹Xᵀ = (n+1)X_SH_S⁻¹X_Sᵀ`.
- Sylvester: `det(I_k + cXᵀX) = det(I_n + cXXᵀ)`.
- Determinant lemma: `det(A + c xxᵀ) = det A (1 + c xᵀA⁻¹x)` with `A = I + cW_S`.
- At c = 1 this gives `det(I+G_{S⁺}) = det(I+G_S)(1+a_j)`. At c = n+1, `H = I + (n+1)G`, it gives
  `det H_{S⁺} = det H_S {1+(n+1)c_j}`.

| Paper step | Lean @a62adb884 |
|---|---|
| `W_{S⁺} = W_S + x_jx_jᵀ` | `ScoreInsert.gram_insert` l.189 |
| `(I+cW_S)⁻¹ = I − X_S(G_S+c⁻¹I)⁻¹X_Sᵀ`; `a_j`, `c_j`, `B_S` | `SpectralDet.inv_eq_one_sub_smoother` l.104; `ScoreInsert.BIns_eq_inv` l.173, `cIns_eq_uVal` l.178, `aIns_eq_uVal` l.183 |
| Sylvester: `det(I+cG_S) = det(I+cW_S)` | `SpectralDet.det_Hmat_eq` l.34, `det_G1_eq` l.40, `Dfac_eq_DW` l.43 |
| determinant lemma for `I + cW_S + c x_jx_jᵀ` | `SpectralDet.det_add_vecMulVec` l.48, `DW_step` l.77 |
| the two determinant ratios | `ScoreInsert.DS_insert` l.295 |
| `Q_S = (yᵀy + n yᵀB_Sy)/(n+1)`; Sherman–Morrison for the same update | `ScoreInsert.Qscore_eq_inv` l.87, `quadInv_step` l.113, `QS_insert` l.302 |
| `c_j ≥ 0` | `ScoreInsert.cIns_nonneg` l.235 |

## Not changed

Statements, labels, item letters and final constants are all unchanged; `A7:amp1` changes only its middle terms
(F1). `A7:design`, (C.4)–(C.6), (C.8)–(C.10) and every other block are byte-identical to B r2.
