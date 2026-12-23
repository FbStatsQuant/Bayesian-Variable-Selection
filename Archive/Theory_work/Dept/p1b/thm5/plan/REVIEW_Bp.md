# REVIEW_Bp — non-author gating review (Fable 5.2), 2026-12-09

Commit: **B′ = 48a2c8b64** on `theory/p1b-thm5-Bp`, parent 2bc98f71f (B r2, gated in `plan/REVIEW_Br2.md`).
Diff: 3 files — `A7_thm5.tex` (three hunks, 690 → 688 lines), `tools/lockspans.txt`, `tools/stepstable_exceptions.txt`.
Frozen Lean: `lean/thm5 @ a62adb884`. Line numbers: "Bp" = 48a2c8b64; Lean lines are at a62adb884.
I wrote neither the paper text nor the Lean.

## Verdict: **PASS**. Required fixes: **none**.

One optional polish is listed at the end (a reused letter in the `A7:lemM` proof). It does not gate.

## Checks

1. **Correctness — PASS** (all three items, line by line).
   - **F1, (C.7a)** (Bp l.543–554).
     - $r(S)=t_M^\top\tilde Gt_M\ge(n-1)\lambda_n\norm{t_M}_2^2$: from $\lmin(\tilde G)\ge(n-1)\lambda_n$, stated one
       line earlier by (E2).
     - $d_j\alpha_j=(\tilde Gt_M)_j$: $\alpha_j=h_{S,j}^\top\mu$ with $h_{S,j}=(I-P_S)x_j/d_j$, so
       $d_j\alpha_j=x_j^\top(I-P_S)X_Mt_M$.
     - $r(S)=\sum_Mt_j(\tilde Gt_M)_j\le\norm{t_M}_1\max_M\abs{(\tilde Gt_M)_j}=\norm{t_M}_1d_{j^*}\abs{\alpha_{j^*}}$, by
       the choice of $j^*$.
     - $d_{j^*}\le\sqrt{n-1}$: stated in (C.6) (l.526–527), since $\norm{x_j}^2=n-1$ and $I-P_S$ is a projection.
     - $\norm{t_M}_2^2=\sum_M\abs{t_j}^2\ge\min_M\abs{t_j}\sum_M\abs{t_j}=\norm{t_M}_1\min_M\abs{t_j}$.
     - Display: the first term divides by $\norm{t_M}_1\sqrt{n-1}$; the second inserts the floor on $r(S)$; the third
       uses the $\ell_2^2\ge\ell_1\min$ bound and $(n-1)/\sqrt{n-1}=\sqrt{n-1}$. All three are right.
     - $\norm{t_M}_1>0$ is needed for the division. It holds: $M\ne\emptyset$ and $t_j^2\ge b_j^2(1-\epsilon_n)>0$
       on $\mathcal G_n$ ((C.4)(a)). This is no new hidden hypothesis; r2's (C.7b) already divided by
       $\norm{t_M}_2$.
     - (C.7b) after the change: first bound of (C.7a) with $\norm{t_M}_1\le\sqrt s\norm{t_M}_2$ ($\abs M\le s$) gives the
       first inequality; $\norm{t_M}_2\le\sqrt{r(S)/\{(n-1)\lambda_n\}}$ gives
       $r(S)/(\sqrt s\norm{t_M}_2\sqrt{n-1})\ge\sqrt{\lambda_nr(S)/s}$. Right. Display `A7:amp2` is byte-identical.
     - The last step of (C.7a) and the "where" clause are unchanged. (C.8) uses only the endpoints of `A7:amp1`,
       and (C.9) uses `A7:amp2`; both still follow.
   - **F2, `A7:lemM` proof** (Bp l.70–72).
     - The preceding (unchanged) display gives independence of $U^r$ and $X$ and, at $B$, $C$ full, the law
       $\lambda$ of $U^r$. So the law of $(X,U^r)$ is (law of $X$)$\,\otimes\lambda$, and its restriction to
       $\{X\in A\}$ is (law of $X$ on $A$)$\,\otimes\lambda$.
     - Tonelli needs joint measurability of $g\ge0$ (in the statement) and sigma-finite factors (both finite).
       It gives measurability of $\bar g$ with values in $[0,\infty]$ and the identity
       $\Es[\ind{X\in A}g(X,U^r)]=\Es[\ind{X\in A}\bar g(X)]$ for every measurable $A$.
     - That identity over all measurable $A$, with $\bar g(X)$ measurable in $X$, is the definition of the
       conditional mean of a nonnegative variable given $X$; it is almost surely unique under a finite measure,
       also with the value $+\infty$. So "the stated conditional mean" is justified.
     - The statement is unchanged ($g\ge0$, values in $[0,\infty]$). The bounded case is no longer used anywhere.
   - **F4, (C.1) determinants** (Bp l.442–450). With $G_S=X_S^\top X_S$, $H_S=(n+1)G_S+I$ (A0t l.15),
     $\varepsilon_0=1/(n+1)$:
     - $(I+cW_S)X_S=X_S(I+cG_S)$, hence
       $(I+cW_S)\{I-X_S(G_S+c^{-1}I)^{-1}X_S^\top\}=I+cW_S-cX_S(I+cG_S)(I+cG_S)^{-1}X_S^\top=I$. Right; the matrix
       is square, so this is the inverse.
     - $c=1$: $(I+W_S)^{-1}=I-X_S(G_S+I)^{-1}X_S^\top$, the matrix of $a_j$. $c=n+1$: $c^{-1}=\varepsilon_0$, so
       $(I+(n+1)W_S)^{-1}=B_S$, and $(G_S+\varepsilon_0I)^{-1}=(n+1)H_S^{-1}$ gives the second form. $B_S\succ0$ as
       the inverse of a positive definite matrix, so $c_j\ge0$.
     - Sylvester: $\det(I_k+cX_S^\top X_S)=\det(I_n+cX_SX_S^\top)$. Determinant lemma:
       $\det(A+c\,xx^\top)=\det A\,(1+c\,x^\top A^{-1}x)$ with $A=I+cW_S\succ0$. At $c=1$ and $c=n+1$, with
       Sylvester at $S$ and at $S^+$, these are the two stated ratios.
     - Fit: $H_Sv=nz_S$ and the minimum $y^\top y-z_S^\top v$ are unchanged from r2.
       $(n+1)Q_S=(n+1)y^\top y-n(n+1)z_S^\top H_S^{-1}z_S=y^\top y+n\,y^\top B_Sy$. Right.
     - Sherman–Morrison on $B_{S^+}^{-1}=B_S^{-1}+(n+1)x_jx_j^\top$ gives the unchanged display, and
       $\frac n{n+1}\cdot\frac{(n+1)(x_j^\top B_Sy)^2}{1+(n+1)c_j}=\Delta_j$. Right.
     - Nothing later uses the removed Schur-complement text ((C.2) and (C.6) rely only on the definitions of
       $B_S$, $c_j$, $a_j$).
2. **Lean correspondence — PASS.** Each changed step follows its declaration's route.
   - **F1** = `T5.jstar_generic`, `ImproveBounds.lean` l.536.
     - l.584: `-- r ≤ ‖t_M‖₁ d_{j*} |α_{j*}| ≤ ‖t_M‖₁ √(n−1) |α_{j*}|` (`hr_up` l.585, with `hrsum` l.564, the
       maximiser from `Finset.exists_max_image` l.569, and `hdle` l.573).
     - l.599: `-- r ≥ (n−1) λ ‖t_M‖₂²  ((E2))` (`hr_low` l.617, by `resid_floor`).
     - l.625–627: `-- (C.7a)`, `have hmT : m * ∑ j ∈ S0 \ S, |t j| ≤ ∑ j ∈ S0 \ S, t j ^ 2`, then division by
       $\norm{t_M}_1$ and by $\sqrt{n-1}$ (l.648, l.656). Statement: "for every lower bound `m` of `|t_j|` on `M`";
       the paper takes $m=\min_M\abs{t_j}$.
     - No $\sqrt{\abs M}$ step in either text. (C.7b), l.657: `hCS` l.664 ($\ell_1^2\le s\,\ell_2^2$), `hr_up`,
       `hr_low` — the same three facts as the paper's new lead-in.
     - Only difference: Lean treats $\norm{t_M}_1=0$ as a separate case; the paper does not need it (see 1).
   - **F2** = `T5.lemM`, `OneIsland.lean` l.63–75, with `lemM_map_restrict` l.50–59.
     - l.53: `(P.restrict (X ⁻¹' A)).map (fun ω => (X ω, Y ω)) = ((P.map X).restrict A).prod (P.map Y)` — the
       paper's "law of $(X,U^r)$ on $\{X\in A\}$ is the product of the law of $X$ on $A$ and $\lambda$".
     - l.70: `hm : Measurable (fun x => ∫⁻ y, g x y ∂(P.map Y)) := hg.lintegral_prod_right'`.
     - l.73–75: `rw [← lintegral_map hg (hX.prodMk hY), lemM_map_restrict P hX hY hXY hA, lintegral_prod _ hg.aemeasurable]`,
       `exact setLIntegral_map hA hm hX`. One Tonelli step, as in the paper. No truncation, no `A6:lem1`(b).
   - **F4** = `T5.DS_insert`, `ScoreInsert.lean` l.295–299:
     `rw [Dfac_eq_DW, Dfac_eq_DW, gram_insert D hj, DW_step n (posSemidef_gram' (Aof D S)), ← cIns_eq_uVal D S j, ← aIns_eq_uVal D S j]`.
     - `Dfac_eq_DW` (`LinAlg/SpectralDet.lean` l.43, via `det_Hmat_eq` l.34 and `det_G1_eq` l.40, both
       `Matrix.det_mul_add_one_comm`) = Sylvester. `gram_insert` (l.189) = $W_{S^+}=W_S+x_jx_j^\top$.
     - `DW_step` (`SpectralDet.lean` l.77, from `det_add_vecMulVec` l.48, "Matrix determinant lemma for
       `M + u aᵀ`") at $c=n+1$ and $c=1$ = the paper's determinant lemma.
     - `inv_eq_one_sub_smoother` (`SpectralDet.lean` l.104):
       `(c • (B * Bᵀ) + 1)⁻¹ = 1 - ridgeSmoother B ((1 / c) • 1)` = the paper's inverse identity; used through
       `BIns_eq_inv` l.173, `cIns_eq_uVal` l.178, `aIns_eq_uVal` l.183.
     - Fit: `QS_insert` l.302 uses `Qscore_eq_inv` (l.87), `gram_insert`, `quadInv_step` (l.113) — the paper's
       "$Q_S=\{y^\top y+n\,y^\top B_Sy\}/(n+1)$" and "for the same update, Sherman–Morrison".
     - Note for the author's step map: `SpectralDet.lean` is in `Lean/SmcBvs/LinAlg/`, not in `Thm5/`.
3. **Nothing else moved — PASS.**
   - `git diff 2bc98f71f 48a2c8b64` touches exactly the three files above. A7 has three hunks: l.70–72 (F2),
     l.442–450 (F4), l.543–554 (F1). The `A7:lemM` statement, display `A7:C1`, the Sherman–Morrison display,
     display `A7:amp2`, the label, tag and endpoints of `A7:amp1`, and $j^*$ are byte-identical.
   - Lockcheck, run in a scratch worktree at 48a2c8b64 (removed afterwards): `STEPSTABLE PASS`,
     `LOCKCHECK PASS (rev WORKTREE, base 8701b9401f)`. Compared with the same run at 2bc98f71f, the waiver list
     gains exactly two lines: `WAIVED [disp:A7:amp1]` and `WAIVED [span:\ref{A6:lem1}(b)]`. Everything else is
     identical (38 spans, 68 anchors, 9 cited A6 labels in both). The only other difference is the scope line for
     `tools/lockspans.txt` (pod folder, ok). The "STALE build aux" note is expected; I did not rebuild.
   - `A6:lem1` is still cited through (c) at Bp l.91 and l.140; the label-level check passes.
   - `lockspans.txt` is a repair, not a loosening. At r2 the five A6 spans were stored as an empty line plus
     `ef{A6:lem1}(b)` etc. (a lost `\r`). At Bp they are `\ref{A6:lem1}(b)`, `\ref{A6:lem1}(c)`,
     `\ref{A6:lem2}(P2)`, `\ref{A6:lem4}(a)`, `\ref{A6:lem6}(a),(c)`: the same five, in the same order, and each
     new string contains the old one, so the new check is the stricter one. No span was removed or shortened, and
     `stepstable.py` and `lockcheck.sh` are unchanged.
   - `stepstable_exceptions.txt` adds exactly the two keys above, each with its reason.
4. **Readability — PASS.** No "it can be shown" or similar; every step names the fact it uses. F1 reads in the
   order of the display. F4 states the inverse identity once and uses it for $a_j$, $B_S$ and Sherman–Morrison.
   Two remarks, neither gating:
   - F2 reuses the letter $A$ (see the optional fix).
   - F4 uses a bare scalar $c$ next to $c_j$. It is quantified ("for $c>0$") and instantiated ("at $c=1$ and
     $c=n+1$"), and Lean uses the same letter, so I would leave it; the author reports this block is tight on
     the page.

## Required fixes

None.

## Optional (not gating)

**`A7:lemM` proof, Bp l.70–72.** Six lines earlier the proof fixes "$A$ of one stream" (l.63); the new sentence
reuses $A$ for a set of values of $X=(d,c)$. It is re-quantified and $\{X\in A\}$ fixes the type, so nothing is
wrong, but a different letter is cleaner. $F$ is unused in this part. Same source length; no locked text involved.

Old:
```latex
written for the stream of one island only, never for the vector of the $R$ streams. So for measurable $A$ the law of
$(X,U^r)$ on $\{X\in A\}$ is the product of the law of $X$ on $A$ and $\lambda$; as $g\ge0$ is jointly measurable, Tonelli's
theorem makes $\bar g$ measurable and gives $\Es[\ind{X\in A}g(X,U^r)]=\Es[\ind{X\in A}\bar g(X)]$, the stated conditional mean.
```
New:
```latex
written for the stream of one island only, never for the vector of the $R$ streams. So for measurable $F$ the law of
$(X,U^r)$ on $\{X\in F\}$ is the product of the law of $X$ on $F$ and $\lambda$; as $g\ge0$ is jointly measurable, Tonelli's
theorem makes $\bar g$ measurable and gives $\Es[\ind{X\in F}g(X,U^r)]=\Es[\ind{X\in F}\bar g(X)]$, the stated conditional mean.
```
