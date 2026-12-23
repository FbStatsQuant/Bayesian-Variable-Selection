SCORE: 8.6/10

# Council R1 — OPUS seat (Opus 5.5): A6 → bounded signal-to-noise ratio (LOCK v1.1)

Reviewed: branch `dept/theory-a6snr` @ `0f062cae` (package `514bc08d` + brief), baseline `8639d450`; paper `writing/main`
@ `0fd2cb7c` (read-only copy `.rc_tmp/writing/`). I did not draft any part of the package.

**Summary.** The mathematics is right and the carry-through of the new A6 into the proofs and Appendix B is complete:
I found no remaining use of the old per-coordinate cap $b_j\le\bar b$ that the bridge does not cover, and no stale
constant list or event. The package applies cleanly and compiles without errors or warnings of note. One real gap is
in how G-a and G-b reach the paper: the lock text is correct, but Section 3 of the paper (which is LOCK text) keeps the
sentence that G-a corrects and the framing that G-b removes. The package has no fragment for them, and the hand-off note
names one of the six affected places. Two wording points are minor.

## Findings

R1-OPUS-1 [MAJOR] `CHANGES.md` §4 last paragraph and §5 "Notes for Writing" (iii); paper `03_theory.tex` at `0fd2cb7c` —
LOCK v1.1 corrects G-a and G-b, but the paper's Section 3, which is LOCK text, still has the old wording, and no
`LOCK_03_*` fragment carries the correction. As merged and sent to Writing, the paper would keep:
(a) l.518 "Without nonsingularity $\beta^{\mathcal C}$ is not unique and the equivalence fails." This is exactly the
sentence G-a calls too broad.
(b) l.486–490: Grünwald–van Ommen, followed by "The many-candidate result **therefore** asks …". This presents their
paper as the reason for A9′, which G-b / Cor M1 note (3) now rule out.
(c) l.501–502, A9′ "In words": "the response is still Gaussian and linear" (old plain English).
(d) l.471–474, Thm M "In words": the G-b sentence "may differ from the true conditional law …; claims neither recovery
of that law nor calibrated uncertainty" is missing.
(e) l.10–13 and l.574: "leave Gaussian noise behind".
The hand-off names only l.574. Because Section 3 may be edited only through LOCK fragments (brief item 4; precedent
v1.0.3 G1, which got `LOCK_03_G1_*` fragments although it was paper wording only), Writing has no sanctioned way to make
(a)–(e) agree with LOCK v1.1.
**Fix (minimal):** add one fragment `LOCK_03_Ga_remark.tex` that replaces the last sentence of l.518 with the lock v1.1
wording ("Without nonsingularity the best linear predictor from the candidates and its residual are still unique; only
the coefficients, and hence the support $\Sz^{\mathcal C}$, would need a convention."), with a matching LOCK entry in
`apply_package.py`. In `CHANGES.md` §4/§5, list sites (b)–(e) by line at `0fd2cb7c`, with the lock v1.1 sentence to
follow for each, and mark them as LOCK-text sites, so that Writing's rewording comes back through `LOCK_03_*`
fragments. Drafting the G-b prose itself can stay with Writing, as decided.

R1-OPUS-2 [MINOR] `tex/fragments/LOCK_03_A6_fair.tex` (paper `03_theory.tex` l.215–216 after patch) — "it excludes the
sequences in which the signal-to-noise ratio $\Var(x^\top\bstar)/\sigs^2$ diverges, **and no others**." A6 asks for a
fixed bound, so it also excludes sequences in which the ratio is unbounded but does not diverge (for example, it
oscillates with growing peaks). As written, "and no others" is false. **Fix:** "diverges" → "is unbounded" (or
"is not bounded").

R1-OPUS-3 [MINOR] `wave2/shared/L-DES.md` LOCK v1.1 note (l.24–26) — "whose failure probability has the same bound
$5p\,e^{-cn/L^4}$". The constant is $c_2$ (as in (P) and (P$^+$)). **Fix:** $c\to c_2$.

## Verdicts

| Item | Verdict |
|---|---|
| BRIDGE Lemma BR | OK |
| BRIDGE Lemma BS | OK |
| L-DES (v1.1: $\mathcal E_0$, (P$^+$), (iv)′) | OK (typo R1-OPUS-3) |
| D (`wave2/D/PROOF.md` v1.1) | OK |
| L-FLOOR and S | OK |
| M (candidate A6 inherited; Lemma R-M1(e)) | OK |
| lock A6 | OK (paper counterpart: R1-OPUS-2) |
| lock G-a | OK in the lock; not carried to the paper (R1-OPUS-1) |
| lock G-b | OK in the lock; not carried to the paper (R1-OPUS-1) |
| paper package | OK for A6 (applies cleanly, compiles clean); R1-OPUS-1, R1-OPUS-2 |
| counterexample note (G-c) | OK, no error found |

## What I checked in detail

1. **Lemma BR (P0).** The identity $\|\mu\|^2=\sum_i(u_i-\bar u)^2$. That A4, with its *variance* normalisation, applies
   to $w=(\beta^*_j\operatorname{sd}(x_j))_j$ supported on $S_0$, $|S_0|\le q'$, so that $Z=(u-Eu)/v_*$ has
   $E e^{\lambda Z}\le e^{L^2\lambda^2/2}$ and $EZ^2=1$. Lemma B1.1 / paper Lemma `lem:B-aux-subg`(iv): the bound is
   $Ee^{\lambda(Z^2-1)}\le e^{16\lambda^2L^4}$ on $[0,1/(4L^2)]$, and I re-derived it from the paper's proof. Then
   $\lambda=1/(96L^4)\le1/(4L^2)$ for $L\ge1$, and $-\lambda/3+16\lambda^2L^4=-1/(576L^4)$, so $c_1=1/576$. On
   $\{W<4/3\}$: $\sum(Z_i-\bar Z)^2=n(W-\bar Z^2)\le nW$ and $\tfrac43n\le2(n-1)\iff n\ge3$. Only one upper tail is
   needed. The case $v_*=0$ is covered.
2. **(P) bookkeeping.** $(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}\le(4p+2)e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}$ uses $c_2<c_1$ and
   $p\ge2$. $s_0\le q'$: $s_0\le p$, and $s_0\le s<C_q\le C_qM\log n$ for $M\ge1$, $n\ge3$. No new window and no new onset.
3. **(E), (C).** $\mu=X_{S_0}\theta^*_{S_0}$ on $\mathcal E_1$. With the unnormalised Gram, (iii) gives $\lambda_{\min}(G_{S_0})\ge c_\psi/4\ge g_0$,
   so $M_C=M_E/g_0=16\bar\kappa/c_\psi$. Order $n$ is what [DIST]'s (C; $M'$) asks for. I checked that Lemma X uses (C)
   only through $\rho'\le B=M+M'$ (`X.md:23, 78, 195`), so no consumer needs the old order-one bound. The sharpness
   example of §2.3 (4) is consistent with A5 as locked ($n\lambda_{\min}\operatorname{Corr}\ge c_\psi$).
4. **Scale invariance.** Ratio and $\mathcal E_0$ are unchanged under $(\beta^*,\sigma_*)\mapsto(\beta^*,\sigma_*)/\sigma$
   (L-SCALE item 5; D Step 1; S Step 0; paper `05b_tools` (Truth), `05d` (iv) proof, `05e` Step 1).
5. **Lemma BS.** $\operatorname{Var}(x^\top\beta^*)=w^\top\operatorname{Corr}(x_{S_0})w\ge\varphi^2\sigma_*^2\sum b_j^2$
   (A7′(a) at $J=\emptyset$, $s_0\ge1$). The converse uses Minkowski. Thm S(a), (b), Cor S1 and Cor M1(ii) all assume
   A7′(a) and $s_0\ge1$. $M^{\rm sel}_E=2s^2\bar\kappa/\varphi^2$ is used consistently in L-FLOOR, S Step 1 and paper
   `05d`/`05f`, and $M_E$/$M_C$ only on the density route (I grepped every $M_E$, $M_C$ and (E; ·) in Appendix B).
6. **Candidate A6 inherited.** In Lemma R-M1(e): $\varepsilon_{\mathcal C}$ is centred and independent of $x_{\mathcal C}$
   (A9′), so $\operatorname{Var}y=\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})+\sigma^2_{\mathcal C}=\operatorname{Var}(x^\top\beta^*)+\sigma_*^2$,
   and $\sigma^2_{\mathcal C}\ge\sigma_*^2$ by the $L^2$-optimality of $E[y\mid x]$. Same $\bar\kappa$. Lock
   parenthetical, `M/PROOF.md`, `05g` statement and proof, and `LOCK_03_A6_inherited` agree.
7. **Completeness.** Every $\bar b$ in the diffed proofs is either derived ($\sqrt{\bar\kappa}/\varphi$, selection route)
   or historical. In the patched paper, $\bar b$ appears only in `03_theory` l.217–220 (the comparison remark) and `05d`
   l.150–153 (defined there as $\sqrt{\bar\kappa}/\varphi$). The 05a table, B-conc(b) and its new proof, Lemma B-des
   (P$^+$)/(iv), Lemma B-floor (ii), D Steps 0/1/4/5 with $\mathcal E^M_{\rm des}=\mathcal E^+_{\rm des}(q_n(M))$
   throughout, S constant lists, and the candidate-D constants are all updated. The `05g` l.584 example satisfies the
   new A6. `\bar\varkappa` in the Thm M proof is unrelated, as noted.
8. **Lock v1.1 diff.** A6 (including $R^2\le\bar\kappa/(1+\bar\kappa)$), the §1a note, Thm D note (1) (the reader
   theorem covers only the bounded-effects sub-class), the Thm D and Thm S note 5 lists, the Cor S1 nesting note, the
   Cor M1 parenthetical, §3, G-a (best linear predictor and residual unique as random variables; intercept and
   coefficients, hence the support, need a convention) and G-b (A9′ restricts only what the candidates leave; the
   binary-left-out failure example; Thm M limit = best Gaussian linear approximation; Grünwald–van Ommen as related work).
   All true and consistent with the proofs. v1.0.2/v1.0.3 recorded.
9. **Counterexample note (G-c).** I re-derived: the candidate A4 with $L=q^{-1/2}$; $D_{S_0}=n$, $(O)\ge-\tfrac12\log n-1/n$;
   the variational form of $Q_S$ and $\mathrm{rss}_S\le Q_S\le\mathrm{rss}_S+1+1/\lambda_{\min}$; $Q_{S_j}\le Q_{S_0}$; the
   inequality $\log(1+x)\ge(1-\eta/2)\min\{x,\eta\}$; (F2) $\tau^2/n\to1$ (only the "on" rows); (F3) the Mills-ratio step;
   $\tfrac n2x^\flat\approx\varrho\log p$; the threshold $A>7/18$ and the coefficient $11/14$ at $A=1$; the table's last
   column and the Gumbel s.d. $\approx2.9$. No error found.
10. **Paper package build.** I copied `paper_smcbvs` @ `0fd2cb7c` to `.rc_tmp/opus/paper` and ran
    `apply_package.py … --with-lock` (all 9 targets applied; SHA checks passed). The resulting tree differs from the
    baseline by exactly `paper_core.diff` + `lock_03.diff`. LOCK edits touch `03_theory.tex` only, and the core diff does
    not touch it. Then `latexmk -pdf` with TMPDIR in `.rc_tmp/opus/tmp`.
    **Result: 0 errors, 0 undefined references/citations, 0 multiply defined labels, 0 overfull, 0 underfull boxes;
    102 pages.** New label `eq:B-aux-signal` resolves, and $M^{\rm sel}_E$ renders.
