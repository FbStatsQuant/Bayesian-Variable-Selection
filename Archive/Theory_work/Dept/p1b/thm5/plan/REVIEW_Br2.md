# REVIEW_Br2 — non-author re-gate review (Fable 5.2), 2026-12-09

Commit: **B r2 = dd8e7c384** on `theory/p1b-thm5-B-r2`, on main 70c94d056 (merge-base = main tip).
File: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, 720 → 690 lines (+40/−70). B2 is dropped by HQ ruling.
Earlier review of B r1 (1fa1d02a6): `plan/REVIEW_B.md`. Line numbers below: "main" = `origin/main`, "r2" = dd8e7c384.

## Verdict: **PASS**. Required fixes: **none**.

## Checks

1. **(C.10) with the `C_D` bound — PASS.** r2 l.587–598.
   - The bound on $\epsilon_n$ is $C_DL^2\sqrt{(A+1)\log n/n}$, which follows from the lemma's
     $\epsilon_n=C_DL^2\sqrt{\log(pn)/n}$ and A3. It tends to zero and depends on $(n,A,L)$ and the absolute $C_D$.
   - The R1 correction is in: the $\epsilon_1$ bound comes from the $\epsilon_n$ bound, the $\epsilon_2$ bound from
     $\ell_n\le(A+\tfrac12)\log n$. Both attributions are right.
   - $n_C$: the inequalities used for $n\ge n_C$ in (C.4)–(C.9) are the ones I rechecked for r1. Each follows from a
     deterministic inequality in $n$ and $(s,u,A,L,\varphi,\bar\kappa,C_\beta,C_D)$ that holds eventually, and they are
     finitely many. So the least index $n_C\ge\max\{n_D,n_\beta,2(s+u)\}$ exists, is finite and deterministic, and is
     uniform in $S$, $p$ and the data.
   - $\Ps(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n\to0$ follows from the base statement of `A7:design`
     ($\ge1-4/n$ for $n\ge n_D$) and (C.4)(c),(d). The improve statement "$\Ps(\mathcal G_n^c)\to0$" follows.
2. **No leftover of B2 — PASS.** grep of r2's A7 for $\epsilon^*_n$, $\epsilon^{\prime*}_n$, $t^*_n$, `A4:lemB`,
   $x_\sigma$, (E4), (E6), $E_n^*$, $a_n^*$, $b_n^*$, $l_n^\pm$: no hit. Lemma `A7:design` (statement and proof) and
   (C.4)(g) are byte-identical to main. (C.4)(g) (r2 l.510) and (C.10) (r2 l.590) use the same expression
   $C_DL^2\sqrt{(A+1)\log n/n}$.
3. **C2 sentence under the pre-B proof — PASS, exactly right.** r2 l.663–665. The author's line references are
   correct at main: A1 at l.385; Step 1 l.388–391 (A4 on one predictor); Step 2 l.393–398; Step 3 l.400–408 (A3
   through $\log p\le A\log n$; the two unions, $2/n+2/n$); Step 4 l.410–422; Step 5 l.424–428.
   - On the intersection event of Step 3, Step 4 gives $\abs{\hat s_j^2/\Var(x_j)-1}\le\epsilon'_n\le\tfrac12$ for
     $n\ge n_D$, so every $\hat s_j>0$. A constant raw column has $\hat s_j=0$, so it lies in the complement, of
     probability at most $4/n$.
   - Steps 1–4 use A1 (i.i.d. rows), A3 and A4 on single predictors only; $n_D$ depends on $(A,L,n_1)$. A2 and the
     floor occur only in Step 5 (l.425 and l.428), for (iii).
   - The sentence no longer routes through $\mathcal E_n$. That is right: $\mathcal E_n$ is the event of (i)–(iii),
     and (iii) needs A2 and the floor. The pointer "Lemma `A7:design`(i) and Steps 1–4 of its proof" is the correct
     one. $4/n=o(r_n)$ holds.
4. **B1, B3, B5 as before — PASS.** `diff` of the r1 and r2 files changes only the design lemma (back to main),
   (C.4)(g) (back to main), two lines of (C.10), its last sentence, and the C2 sentence. So the hunks for `A7:lemM`,
   the (E4)/(E6) drops, the improve statement, the (C.1) fit part and the end of (C.9) are byte-identical to what
   REVIEW_B passed (checks 1, 3, 4 there). Downstream uses are unchanged: C2(i), C2(i′), C2(ii), the Converse,
   `A7:s-search` and "The class $\sz=1$" follow as in REVIEW_B.
5. **Nothing else moved — PASS.** `git diff --name-only origin/main dd8e7c384`: A7 and
   `tools/stepstable_exceptions.txt` (pod folder; five waiver keys). Hunks of A7: header comment l.5, `A7:lemM`,
   (E4), (E6), improve statement, (C.1) fit, end of (C.9) with (C.10), C2 sentence. Nothing in `sections/`,
   `B_assumptions.tex`, `B2_result_remarks.tex` or other appendices. I ran `tools/lockcheck.sh dd8e7c384` from this
   checkout (which does not carry r2's waiver file): exactly five FAILs, env `A7:lemM`, env `A7:improve`, anchors
   (E4), (E6), and the improve-rate span. These are the five keys r2 waives. env `A7:design` passes.

Build not rerun (reported 175 pp, 0/0/0).

## Notes (no action in r2)

- N1 and N2 of REVIEW_B concerned the B2 proof and are void. The note on `A4:lemB` is void too.
- Still valid for the hand-off: the fact list reads (E1), (E2), (E3), (E5), (E7); `Thm5/ScoreInsert.lean` cites
  "fact (E4)" in a docstring.
- Base text, not touched by r2: `A7:s-search` (r2 l.661) says "$\Ps(\mathcal E_n^c)\to0$ (Lemma `A7:design`(i),
  under A1, A3, A4)". Under the hypotheses of `rem:search` this is true. The parenthesis is loose in the same way
  the old C2 sentence was, since $\mathcal E_n$ includes (iii). If HQ ever opens that paragraph, the new C2 wording
  is the model.
