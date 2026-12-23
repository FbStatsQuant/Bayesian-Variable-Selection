# Review of commit A (Pod 6, Thm 5 / Cor 4 reduction)

Reviewer: non-author Fable, 2026-12-09. Scope: `git diff 8701b940 c20bc585 -- Manuscript/jrssb_draft/appendix/A7_thm5.tex`
(b9fc2ea0, 4b9d3856, c20bc585). A7 is unchanged between c20bc585 and HEAD 5385deed.

## Verdict: PASS with nits

One required wording fix (R1, one clause, free zone of lock list §1.5). No re-review is needed if R1 is applied
verbatim. Everything else passes.

## Mechanical checks
- `tools/lockcheck.sh HEAD`: LOCKCHECK PASS, STEPSTABLE PASS. The only waivers are `A7:s-const` and `A7:propX`.
- The manuscript diff against 8701b940 touches `appendix/A7_thm5.tex` only (18 insertions, 96 deletions; 715 lines).
- Build: not rerun. The scratch build in `%TEMP%/pod6_build` has inputs identical to HEAD (A7, A6, B, B2,
  sections 03 and 04 compared) and its log shows 180 pages, 0 errors, 0 undefined references, 0 multiply-defined
  labels. `prop:B-cert` (B.7), `app:rem-cor4` (B.6.10), `A6:guard` (A.7.14) and `A6:def-island` (A.84) resolve.
- The diff matches `plan/EDITS_A.md` cut by cut; nothing outside the list changed.
- No `\todo` and no "it can be shown" in A7.

## Checks 1–8
1. **Z1: pass, with R1.** `prop:B-cert` (B_assumptions l.685–717) has the same design, the same statement and the
   same four proof steps as `A7:propX` (score written $\ell$ there, $\gamma$ in A7). "Comparison" is at B l.680–683
   and `app:rem-thm5` item 1; "What the design shows" at B l.719–721 and items 1 and 5. The dropped justification of
   $\Csel(s,A)\ge32\sqrt2$ ($c_0(1,1)=128$) is immediate from `eq:csel` ($c_0\ge32[(A+1)+2]\ge128$), so nothing
   proved only in A7 is lost. The new paragraph "The class $\sz=1$" is correct: with $M=\{j\}$,
   $d_j\alpha_j=d_j^2t_j$, so $\abs{\alpha_j}=d_j\abs{t_j}\ge\sqrt{(n-1)\lambda_n}\abs{t_j}\ge(1-o(1))C_\beta\sqrt{\ell_n}$
   and (C.8)–(C.9) run with $\eta_0=C_\beta-\sqrt{2u}-\sqrt2$. It is not standalone: the step from "the lemma holds
   for $C_\beta>\sqrt{2u}+\sqrt2$" to "the design has no analogue" needs $\Csel\ge32\sqrt2>5\sqrt2$, which the deleted
   Comparison paragraph supplied a few lines above. See R1.
2. **Z3: pass.** (a), (b), (c) keep every inequality and the closing sentence; only the repeated condition at the
   head of each item is gone. The three conditions and their sources (T(2); last inequality of T(3);
   Theorem 4, part 2) match `app:rem-cor4`.
3. **Z8: pass.** `A6:guard` states that on $C$ the call "was stopped at no checkpoint and has executed every
   operation of the uninterrupted run with the same variates", and the S6 row (sections/03 l.347–351) carries the
   deleted sentence word for word. The sentences on AM, the inclusion and "Nothing here bounds $\Ps(C_n)$" are kept.
4. **Z7: pass.** `A7:improve` still states $\Ps(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$ for $n\ge n_C$, and
   `A7:design` still states $\Ps(\mathcal E_n)\ge1-4/n$ for $n\ge n_D$; both give "$\to0$". HQ guard: C2(i)
   (sections/04 l.700–710) and (SP) / "When (SP) holds" (l.791, l.815–818) print "$\to0$" and "(SP) holds" only, so
   both rates were proof-internal. No signed conclusion lost a rate.
5. **Z9: pass.** The five deleted sentences ("Nothing else of Theorem 2 enters…", "(FK) needs no mixing…", "No bound
   on $b_{\max}/\bbmin$…", "No A5, no (IN)…", "(C.1) and (C.2) … use no assumption") are statements about what is
   not used. None is a step and none is cited.
6. **Z2, Z4, Z5, Z6: pass.** No `\ref` to `A7:s-const` or `A7:propX` remains in `Manuscript/` (the only grep hit is
   the unrelated `A4:propXw`). "Three consequences" is covered by `app:rem-thm5` item 2. The remark on $1/128$ and
   the two `\todo`s are cited nowhere. "Assumptions used" keeps the full list. The intro still counts six parts,
   and there are six subsubsections.
7. **Pointer to `A6:def-island`: pass.** The definition gives $\rho_t^i$, $X_T^i\in\mathfrak P$ and $\mathbf K_T$;
   $\mathbf R_\varphi$, $K_\varphi$ are defined in the paragraph just before it and $\eta_t$ at A6 l.355, all inside
   `app:thm4`, which the same parenthesis cites.
8. **Language: pass.** Each changed sentence reads cleanly in context, apart from R1.

## Required fix
**R1.** `Manuscript/jrssb_draft/appendix/A7_thm5.tex` l.663–666. Replace the paragraph by:

```latex
\paragraph{The class $\sz=1$.} In the class $\sz=1$ the design of Proposition~\ref{prop:B-cert} has no analogue:
with one true predictor, \eqref{A7:amp1} holds with $\varphi\,b_{\min}$ in place of $\varphi^2b_{\min}$ (then $M=\{j\}$,
$\alpha_j=d_jt_j$ and $\abs{\alpha_j}\ge\sqrt{(n-1)\lambda_n}\,\abs{t_j}$), so Lemma~\ref{A7:improve} holds, with its other
hypotheses unchanged, as soon as $C_\beta>\sqrt{2u}+\sqrt2$. At $u=16$ this is $C_\beta>5\sqrt2$, which every
$C_\beta>\Csel(s,A)$ satisfies, since $\Csel(s,A)\ge32\sqrt2$ by~\eqref{eq:csel}.
```

Reason: B_assumptions l.721 ("In the class $s=1$ no such design exists") has its only proof here, and the last link
was in the deleted Comparison paragraph. The fix adds no proof step to a locked item (lock list §1.5: free).

## Optional nit
**N1.** A7 l.714–715: "which implies (V0)." could read "which implies (V0), and so (V$\tfrac12$)." because
`app:rem-cor4` calls the three conditions sufficient for both.
