# c2g_p2b: correspondence notes

Unit: `tex/c2g_p2b.tex` = Part II, (FG-0) and (FG-H) are instances of (FG); (FJ) implies (K) (steps K31-K32 of `CP_A.md` §4).
Old text: `Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex` (P2) 325-427.
Kinds: T tangent, D duplicate, I inline, B bookkeeping, W writing, C citation, X explicitness fix.

## (1) Correspondence table

| Old (P2) | New (p2b) | Kind | What changed |
|---|---|---|---|
| 324 (rule line) | - | B | Separator comment dropped. |
| 325 `\paragraph` + `A4:fgfam` | 3 | - | Same title and label. |
| 327 setup ($\pi_u$, $\pi_{\min}$) | 4-5 | W | Same; the covariance blocks $\Sigma_{GG},\sigma_{Gy},\sigma_{yy}$ are named here (were in item 1). Notation of the paper's FG-0 (`03_assumptions.tex` 250-254): $x_1$ (old $W$), $x_{-1}$ (old $X_G$), $\mu_0,\mu_1$ (old $b_0,b_1$), $g$ (old $m$), $z$ (old $Z$). Kept the old $\Sigma_{GG},\sigma_{Gy},L_G,d$ (the paper does not name them). |
| 329-333 item 1 (representation) | 5-9 | W | Same steps: Gaussian representation, $d$, $\tau^2$ (Schur complement), definition of $e$, independence of $(z,e)$ from $x_1$. Enumerate list made run-in. |
| 334-335 item 2 (design of (FG)) | 9-10 | W | Same; "(FG) holds with $k=1$, $W:=x_1$" is the one link to (FG)'s letters. |
| 336-341 item 3 (projection residual) | 10-16 | W | Same steps ($\E h=\E[x_1h]=\E[x_{-1}h]=0$, BLP uniqueness via A9$''$, $\epsC$, $\sigC^2$, $U=V+a_ne$). |
| 342-346 item 4 (constants) | 16-20 | W | Same three bounds, same constants. |
| 348 first sentence | 20-21 | W | Kept (it proves "constants depend only on the three cell probabilities and $C_0$" of Prop. (b)). |
| 349 "conditional mean ... nonlinear unless $m$ is affine" | - | T | Commentary, cut (`D_audit_part2.md` F-fg0). |
| 351-355 proof of (c) | 23-28 | W | Notation of the paper's FG-H (`03_assumptions.tex` 263-266): $F$ (old $H$), $g$ (old $c$), $\vartheta$ (old $d$), $R_g$ (old $R_c$). Added "($m_n,\Sigma_n$ its mean and covariance)" since these letters are not in the paper's FG-H. Steps unchanged. |
| 356-357 "No bound on the level probabilities ... only the range bound is." | 28 | W | Kept as one sentence, as instructed (supports "$\chi$ depends only on $C_0$"). |
| 360 `\paragraph` + `A4:fj` | 30 | - | Same title and label. |
| 361-362 (FJ) restated | 31-32 | W | Shortened to the objects named later: $U=\tres$, $f$, $M_f$, $c_U$, $\Sigma_\xi$. $\E U=0$, $\E U^2=1$ are not repeated (part of (FJ); used in (2d) as $\E\xi=0$). |
| 364-367 Step 1 | 34-37 | W | Same (kernel at $k=0$, $T_n$, $V_n$, $v$, Jacobian $\sqrt{n/(2(n-1))}\ge1/\sqrt2$). "Step~1 above" now reads "Step~1 of the (FG) proof (Lemma~\ref{A4:lemKernel})" so the reference resolves after the parallel rewrite. |
| 369-371 Step 2 preamble | 39-40 | W | Same definitions ($\xi_i$, $\phi$, $k_\epsilon$, the Gaussian integral). "The only analytic facts used are ..." cut (commentary); $M_f$ moved to the (FJ) line. |
| 373-378 (2a) | 41-45 | W | Same argument and constant $M_3$. "This uses the bounded density only" cut (J-uses). |
| 380-386 (2b) | 46-49 | W | Same argument; the display became an in-line chain (same equalities). |
| 388-394 (2c) | 50-55 | W | Same in-house argument (Lipschitz bound, disjoint balls vs $I_6<\infty$, countable-set argument, compactness). No Riemann-Lebesgue. "This uses ..." cut. |
| 396-400 (2d) | 56-59 | W | Verbatim up to wording; "This uses ..." cut. |
| 402-415 (2e) | 60-73 | W | Same: $\phi_n$, display defining $I_{\rm FJ}$, Gaussian smoothing $p_\epsilon$, test functions $\psi$, open sets, outer regularity, $C_p^{\rm FJ}$. The bound $p_\epsilon\le I_{\rm FJ}/(2\pi)^2$ is appended to the display of $p_\epsilon$. "The fixed law is used here ..." cut (J-uses). |
| 417 Step 3 | 75 | - | Unchanged. |
| 419-423 Step 4 | 77-80 | W | Unchanged mathematics (Hoeffding via `A4:lemHoef`(b), reduction via step (3) of `A4:lemTail` at $r=1$); "This uses the bounded support" cut. |
| 425-427 Step 5 | 82-84 | W | Same; exponent renamed $\gamma\to\chi$ (rule 2). "Step~5 above" now "Step~5 of the (FG) proof". |

## (2) Named constants and numeric factors

| Item | New line | Identical to old line |
|---|---|---|
| $a_0:=(1+C_0^2/4)^{-1/2}$ (FG-0) | 17 | 343 |
| $\E h^2\le(\max g-\min g)^2/4\le C_0^2\tau^2/4$ | 17 | 342 (with $m\to g$) |
| $\abs V\le C_0\tau/(2\sqrt{\pi_{\min}}\sigC)\le C_0/(2\sqrt{\pi_{\min}})$ | 18 | 344 |
| bound $\max\{1,C_0/(2\sqrt{\pi_{\min}})\}$ | 19 | 345 |
| trace at most $2$; $c_0:=\operatorname{Var}(W)/2$ ($W=x_1$) | 19-20 | 345-346 |
| FG-H: $k=0$, $c_0=1$, $\abs V\le C_0$, $\operatorname{Var}g(F)\le R_g^2/4$, $a_0:=(1+C_0^2/4)^{-1/2}$ | 25-28 | 353-356 |
| Jacobian $\sqrt{n/(2(n-1))}\ge1/\sqrt2$, factor $\sqrt2$ | 36-37 | 366-367 |
| $(2\pi)^2k_\epsilon(x)$ | 40 | 371 |
| $M_f^3\cdot2\pi\cdot\abs E/(2\sqrt3)$, $2\sqrt3\,r$, $M_3:=\pi M_f^3/\sqrt3$ | 44-45 | 376-378 |
| $I_6\le(2\pi)^2M_3$ | 46, 49 | 380, 384 |
| $c_\xi:=c_U+c_U^2+1$; radius $\eta/(2c_\xi)$, $\eta/2$ | 50-52 | 388-390 |
| $c_\xi^3\norm z^3/6$, $\frac12$, $\frac14$; $\delta_0:=\min\{3\lambda_-/(2c_\xi^3),(2/\lambda_+)^{1/2}\}$; $e^{-\lambda_-\norm z^2/4}$ | 56-59 | 396-399 |
| $n\ge6$; $4\pi/\lambda_-$; $I_{\rm FJ}:=4\pi/\lambda_-+I_6\sup_{n\ge6}n\rho^{n-6}$ | 60-64 | 402-405 |
| $(2\pi)^{-2}$, $I_{\rm FJ}/(2\pi)^2$ | 66-72 | 408-414 |
| $C_p^{\rm FJ}:=\sqrt2\,I_{\rm FJ}/(4\pi^2)$ | 73 | 414 |
| $2e^{-R^2/(2c_U^2)}$, $\frac34R\sqrt n$, $2e^{-9R^2/(8c_U^4)}$, $4e^{-c_t^{\rm FJ}R^2}$ | 77-79 | 420-422 |
| $c_t^{\rm FJ}:=\min\{1/(2c_U^2),9/(8c_U^4)\}$; $1\le R\le\sqrt n/8$, $n\ge64$ | 79-80 | 422 |
| $C_t=4$; $\chi=c_t^{\rm FJ}/(5+c_t^{\rm FJ})$ (old $\gamma$, rule 2) | 82-83 | 425-426 |

## (3) Lemmas removed, merged or inlined

None. No lemma in this range. Only commentary was cut: P2 349 (nonlinear $h$), 370-371 first sentence ("only analytic facts used"),
378, 394, 400, 415, 423 ("This uses ..." / "The fixed law is used here ...").

## (4) Unsure / open points

1. **Item letter of `A4:lemHoef`.** Step 4 cites `Lemma~\ref{A4:lemHoef}(b)`, as the old text. Checked against the current
   `c2g_p2a.tex` (lines 212-216): it keeps items (a), (b). Resolved.
2. **Step references.** Old "Step~1 above" / "Step~5 above" are plain text "Step~1 of the (FG) proof (Lemma~\ref{A4:lemKernel})" and
   "Step~5 of the (FG) proof". In `c2g_p2a.tex` `A4:step1`/`A4:step5` sit on plain `\paragraph`s, so `\ref` would print the section
   number; plain text is the safe form.
3. **Notation clash kept from the old text.** $g$ is now the paper's FG-0/FG-H mean function, while Part II also uses $g_i$ (reference
   noise) and $g:=G_n^H(B)$ in Step 5; and $d$ (regression coefficient in FG-0) vs $d=n-r$ in Step 1, $z\in\R^2$ (Fourier variable)
   vs the Gaussian $z$. All are local and were in the old text too (except $g$, which follows the orchestrator's instruction to use
   the paper's letters). No mathematical issue.
4. **Step 3 threshold.** Step 3 relies on `A4:lemLow` at $k=0$; if `c2g_p2a` writes its threshold as $n\ge64(k+1)^2$, this is $n\ge64$,
   consistent with Step 4's $n\ge64$. Nothing to change here.
5. No step was found wrong; nothing was kept "as old" for lack of a check.
6. Build note: `build.sh` passes MSYS paths (`/c/...`) in `TEXINPUTS`, which MiKTeX cannot read, so `\input{c2g_macros}` failed from Git
   Bash. It runs with `pwd() { builtin pwd -W; }; export -f pwd; bash Theory_work/Dept/short/c2g/tex/build.sh unit c2g_p2b`
   (build.sh itself not touched).

## (5) Line counts

Old: P2 325-427 = 103 lines (9288 characters). New: 84 lines (8460 characters, of which 2 are a header comment). Unit build: 2 pages
(about 1.5 pages of text), tex errors: 0.

## Post-review edits by the orchestrator (2026-12-08, 23:25 CST; after Astra's review, findings 2, 3 and "would improve" 3)

The writer's second pass was stopped (no file change for 28 minutes); the unit stays at the writer's first-pass
text (8,050 characters, ratio 0.87; the 0.84 budget was not reached) plus these three edits (now 8,171 characters):
1. (FJ) preamble: "let $f$ be the density of $U$, $M_f:=\lVert f\rVert_\infty$" (was "let $M_f$ bound the density"),
   as in the old text (P2:369-370), so $M_3=\pi M_f^3/\sqrt3$ keeps its value; $\Sigma_\xi:=\operatorname{Var}((U,U^2)^\top)$,
   a $2\times2$ matrix (was $\operatorname{Cov}(U,U^2)$).
2. (FJ) Step 1: "The proof of Lemma `A4:lemKernel` with $k=0$ ..." (was "Lemma `A4:lemKernel` with ...").
3. (FJ) Step 4: the reduction is stated on $\{|T_n|\le R\}$ ("on $\{|T_n|\le R\}$, $|v|>R$ forces the second event
   (step (3) of Lemma `A4:lemTail` with $r=1$), and the first bound covers $\{|T_n|>R\}$"); the factor 4 and
   $c_t^{\rm FJ}$ are unchanged.
These edits are checked by the second Fable (`CHECK_F2_part2.md`), which wrote none of the unit.
4. After the second Fable's check (`CHECK_F2_part2.md`, S5 and a minor item), 23:32 CST: (FJ) Step 1 now says "The
   proof of Lemma `A4:lemKernel` uses only the design part of (FG) and the independence of $Z$ and $(W,U)$; so with
   $k=0$, ... it gives" ((FJ) is not an instance of (FG)); in (2b) the reason "(a density bounded by $M_3$
   convolved with a probability law)" is restored from P2:381.

## P2-E edit (2026-12-09, HQ ruling; PASSED CT Fable gate `CHECK_CT_P2E_M1.md`, R2 applied)
- Step 2 (lines 38–69): replaced the in-house Gaussian-mollifier arguments in (2b), (2c) and (2e) by citations to
  `Teschl2014` (all theorem numbers read directly in the published PDF, `CITATIONS_P2E.md`):
  - Preamble: drops $k_\epsilon$ and the Gaussian integral; states Teschl's unitary transform eq. (7.3) on $\R^2$.
  - (2a): unchanged, names the density $g_3\le M_3$.
  - (2b): Plancherel (`Theorem 7.5` + `Lemma 7.6`) on $g_3\in L^1\cap L^2(\R^2)$ gives $(2\pi)^{-2}I_6=\int g_3^2\le M_3$.
  - (2c): Riemann–Lebesgue (`Lemma 7.7`) on $g_3\in L^1(\R^2)$ gives $\phi(z)^3\to0$, hence $\phi(z)\to0$; the strict
    $|\phi|<1$ step and compact-annulus conclusion stay verbatim.
  - (2d): unchanged, carries the definition $\norm\xi\le c_\xi:=c_U+c_U^2+1$ moved from (2c).
  - (2e): uses $p_n\le nM_3$ from (2a) so $p_n,\hat p_n\in L^1\cap L^2(\R^2)$; $L^2$ inversion (`Theorems 7.4--7.5`)
    and `Lemma 7.6` give $p_n(x)=(2\pi)^{-2}\int e^{-\mathrm iw\cdot x}\phi_n(w)\,dw$ a.e., bounded everywhere by
    $\bar p:=I_{\rm FJ}/(2\pi)^2$.
- Every named constant ($M_3, I_6, c_\xi, \delta_0, I_{\rm FJ}, \bar p, C_p^{\rm FJ}$) and numeric factor is identical.
- Lean keeps the in-house Gaussian-mollifier proof as the alternate derivation (`LEAN_HANDOFF.md` §4.4, §11).
