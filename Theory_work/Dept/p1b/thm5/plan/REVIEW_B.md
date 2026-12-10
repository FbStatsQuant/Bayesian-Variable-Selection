# REVIEW_B — non-author gating review (Fable 5.2), 2026-12-09

Commit: **B = 1fa1d02a6** on `theory/p1b-thm5-B` (parent a41cd4357). File: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`,
720 → 689 lines. Line numbers below are those of the B file (`git show 1fa1d02a6:…/A7_thm5.tex`).
Read: the full diff, the full new A7, A4 (`03_assumptions.tex` l.59–66), `A4:lemB` (`A4_cor2g_part1.tex` l.121–140),
`A6:lem1`(b), PLAN B1–B5 and (f), both author memos, lock list v1.

## Verdict: **PASS**, with one required wording fix (R1). No mathematical error found. No re-review needed after R1.

B is ready for the hand-off once R1 is applied. The C2 sharpening is confirmed (check 7, sentence S1). Two
recommended edits (N1, N2) are not gating.

## Checks

0. **Scope — PASS.** `git diff a41cd4357 1fa1d02a6 --stat`: A7 only (76 insertions, 107 deletions). Against the
   current tip `theory/p1b-thm5` = dc17c57b0 the diff also lists `STATE.md` and `plan/REVIEW_C1C2.md`, only because the
   tip advanced by one pod-folder commit after B was cut. The rebased branch `theory/p1b-thm5-B-r1` @ b89cc9f37 (on
   main 7719eae41) carries the same A7 blob (315a94ca8), and its diff against main in `Manuscript/` is A7 only; this
   review therefore holds for it. I ran
   `tools/lockcheck.sh 1fa1d02a6`: exactly the six declared FAILs (env `A7:lemM`, env `A7:design`, env `A7:improve`,
   anchors (E4), (E6), span $\Ps(\mathcal G_n^c)\le4/n+\dots$) and nothing else. The hunks the lockcheck does not see
   are the declared ones: header comment l.5, proof of `A7:lemM`, proof of `A7:design` Steps 1–4, (C.1) fit part,
   (C.4)(g), the last sentence of (C.9), (C.10). Every label, item letter, step number and labelled display survives.
1. **B1 (`A7:lemM`, $g\ge0$) — PASS.** The proof is complete: independence of $U^r$ and $X$ (unchanged); bounded case
   by `A6:lem1`(b), whose statement is exactly what is used; $g\wedge m\uparrow g$ with monotone convergence under
   $\lambda$ (so $\bar g$ is an increasing limit of measurable functions) and conditional monotone convergence (the
   identity, with $+\infty$ allowed). (a) is right with "$h$ measurable" ($h\ge\bar g\ge0$ on $\Ln$, so both sides are
   defined). (b) is right with $h_r\ge0$. Every use is nonnegative: $W_r\bar e_r$, $(1-W_r)^+$, $\abs{W_r-1}$,
   $V_ie_i$, $V_i$, $W_r\nu_r$, $\nu_r$, $(W_r-1)^2$, and the indicators of the large-sample readings (l.303–320) and of
   (V0) (l.681–689). The signed steps in T(2) and (In-4) are at fixed data and do not go through the lemma.
2. **B2 (`A7:design` by polarisation) — PASS.**
   - A4 is variance-scaled and holds for every $t$ and every $w$ on at most $c\log n$ predictors, $n\ge n_c$. At $c=1$
     and $n\ge\max\{8,n_1\}$ ($\log8>2$) it covers $e_j$ and $e_j\pm e_k$. With $t/\sqrt{V_\sigma}$ it gives
     $\E e^{tx_\sigma}\le e^{L^2t^2/2}$; $\E x_\sigma^2=1$; $L\ge1$. So `A4:lemB` applies with constant $L$; the row
     copies are i.i.d. by A1; $t_n\le t^*_n\le1$ for (b).
   - Polarisation: $m_{jk}-\rho_{jk}=\tfrac14\sum_\sigma\sigma\{n^{-1}\sum_i(\zeta_{ij}+\sigma\zeta_{ik})^2-V_\sigma\}$ is
     exact ($4\rho_{jk}=V_+-V_-$), and $V_++V_-=4$ gives $\abs{m_{jk}-\rho_{jk}}\le t_n$.
   - Degenerate sign: $V_\sigma=0$ gives $\zeta_{ij}+\sigma\zeta_{ik}=0$ for all $i$ a.s.; the term is $0-0$; the null
     set is put inside $\mathcal E_n^c$. Correct.
   - Numbers: $36^2=1296\ge1280$, so each square tail is $\le2(pn)^{-2}$; at most $p^2$ variables give $2/n^2$; means
     give $2p(pn)^{-2}\le1/n^2$ ($p\ge2$); total $3/n^2\le4/n$. Step 4 is right ($n\ge2$, $\epsilon'_n\le\tfrac12$,
     $2\epsilon'/(1-\epsilon')\le4\epsilon'$). $\epsilon_n\le328L^2\sqrt{\log(pn)/n}$ is right for $n\ge n_D$.
     $\epsilon^*_n$ depends on $(n,A,L)$ only and tends to zero.
   - (i), (ii), (iii) and the sentence "More precisely … $1-4/n$ for $n\ge n_D$ … onset $n_1$ of A4 at $c=1$" are
     byte-identical to the parent (context lines of the diff). Step 5 is byte-identical.
   - No theorem assumption is strengthened: only the lemma's hypothesis line moves from singles to pairs; C2(i),
     C2(ii) and `rem:search` assume A4 in full. Part (i) alone still needs singles only, so the Lean main
     `thm_bridge_retained` (single-predictor route) is consistent with the statement.
3. **B3 ((C.1) fit by Sherman–Morrison) — PASS.** Checked line by line: $H_Sv=nz_S$ and
   $\min f_S=y^\top y-z_S^\top v=Q_S$; $B_S=I-(n+1)X_SH_S^{-1}X_S^\top$; $Q_S=\{y^\top y+n\,y^\top B_Sy\}/(n+1)$;
   $\{I+(n+1)X_SX_S^\top\}B_S=I$, so $B_S\succ0$ and $c_j\ge0$; the rank-one update of $B_{S^+}$; and
   $Q_S-Q_{S^+}=n(x_j^\top B_Sy)^2/\{1+(n+1)c_j\}=\Delta_j$. Prior and determinant parts and display `A7:C1` are
   unchanged. $f_S$ is kept, as (C.5) needs it. No `\check` object remains.
4. **B5 (statements, (C.10), (E4)/(E6)) — PASS, with R1.**
   - Downstream: C2(i) (l.603–609) uses "for $n\ge n_C$ on $\mathcal G_n$" and $\Ps(\mathcal G_n^c)\to0$; C2(i′)
     uses (i); C2(ii) has $\Ps(F_n)\le\Ps(\mathcal G_n^c)+2C_Er_n\to0$; the Converse does not use the lemma;
     `A7:s-search` uses $\Ps(\mathcal E_n^c)\to0$ from (i) under A1, A3, A4, now backed by the new statement line;
     "The class $\sz=1$" uses (C.7), unchanged; the Lean-correspondence sentence uses "$\le4/n$ for $n\ge n_D$", kept.
     With $\mathcal E_n$ defined in the proof (and $\emptyset$ below $n_D$), a constant column lies in $\mathcal E_n^c$
     directly, which settles the minor point of REVIEW_C1C2.
   - $n_C$: I rechecked every inequality used for $n\ge n_C$ in (C.4)(b),(d),(e),(f), (C.5), (C.6), (C.8), (C.9)
     (the content of the old test list). After (f) and (g) each follows from a deterministic inequality in $n$ and
     $(s,u,A,L,\varphi,\bar\kappa,C_\beta)$ that holds eventually; they are finitely many. So $n_C$ exists, is finite
     and deterministic, and is uniform in $S$, $p$ and the data.
   - (E4), (E6): no reference is left in A7 or elsewhere in `Manuscript/` (grep). Chebyshev is named in (C.4)(c),
     $\log\{1/(1-x)\}\ge x$ in (C.3), and $nr/(n+r)\ge\tfrac12\min\{n,r\}$ is proved in (C.9). `C_D` and Vershynin
     are gone from A7; (C.4)(g) cites $\epsilon^*_n$ correctly.
   - R1: one clause of (C.10) attributes the bound on $\epsilon_2$ to the wrong source.
5. **Readability — PASS.** No "it can be shown", no gap. Two notation clashes introduced by B are minor (N1 and the
   note below it).
6. **HQ guard — PASS.** Nothing in `sections/`, `B_assumptions.tex` or `B2_result_remarks.tex` changes in B. The two
   "$\to0$" edits are in appendix lemmas, not in a signed conclusion.
7. **C2 sharpening (extra check from the manager) — YES.** In B's proof, part (i) and the bound
   $\P(\mathcal E_n^c)\le3/n^2\le4/n$ for $n\ge n_D$ use exactly A1, A3 and A4:
   - A1: the rows are i.i.d., so each variable of Step 1 has i.i.d. copies (`A4:lemB`(b),(c));
   - A3: $p\le n^A$ gives $t_n\le t^*_n\le1$ and $\epsilon'_n\le\epsilon^{\prime*}_n\le\tfrac12$ for $n\ge n_D$; $p\ge2$
     is used in the union over the means;
   - A4: positive finite variances and the bound at $c=1$ on $e_j$ and $e_j\pm e_k$ (Step 1).
   $\mathcal E_n$ is defined at the end of Step 3 from the tail events and the null set of Step 2 only. Retention of
   every column on $\mathcal E_n$ is Step 4. $n_D$ depends on $(A,L,n_1)$ only. A2 and the floor occur only in Step 5
   (l.414 and l.417), for (iii). A data set with a constant raw column has $\hat s_j=0$, so it lies in
   $\mathcal E_n^c$ for $n\ge n_D$. This is what the new statement line (l.371) says. Sentence: S1 below.

Build not rerun (reported 177 pp, 0 errors, 0 undefined).

## Required fix

**R1, (C.10), l.589–591.** $\epsilon_2$ does not depend on $\epsilon^*_n,d^*_n,q^*_n$; its deterministic bound comes
from $\ell_n\le(A+\tfrac12)\log n$ in (g).

Old:
```
deterministic bounds $\epsilon^*_n$, $d^*_n$, $q^*_n$ on $\epsilon_n,\epsilon_d,\varrho_n$ and those they give for $\epsilon_1,\epsilon_2$ tend to zero, that on $\tau_n$ is
```
New:
```
deterministic bounds $\epsilon^*_n$, $d^*_n$, $q^*_n$ on $\epsilon_n,\epsilon_d,\varrho_n$, the bound that $\epsilon^*_n$ gives for $\epsilon_1$
and the bound that $\ell_n\le(A+\tfrac12)\log n$ gives for $\epsilon_2$ tend to zero, that on $\tau_n$ is
```

## Recommended (not gating)

**N1, `A7:design` Step 1, l.387.** "A4 at $c=1$" and "Lemma B with $c=L$" stand five lines apart.

Old:
```
defined $x_\sigma$ satisfies the hypotheses of Lemma~\ref{A4:lemB} with $c=L\ge1$, with i.i.d.\ copies over the rows.
```
New:
```
defined $x_\sigma$ satisfies the hypotheses of Lemma~\ref{A4:lemB} with $L\ge1$ as its constant, with i.i.d.\ copies over the rows.
```
Also in this proof $x_\sigma$ (a variable), $x_n$ (a number) and $x_j$ (a predictor) coexist. A rename of $x_\sigma$
would be cleaner; I give no text because the Lean memo uses the same name.

**N2, `A7:design`, l.378.** Make $n_D$ canonical, as (C.10) does for $n_C$.

Old:
```
Let $n_D\ge\max\{8,n_1\}$, with $n_1$ the onset of A4 at $c=1$, be an index from which $t^*_n\le1$ and
```
New:
```
Let $n_D\ge\max\{8,n_1\}$, with $n_1$ the onset of A4 at $c=1$, be the least index from which $t^*_n\le1$ and
```

## C2 sharpening (allowed by HQ; confirmed by check 7)

**S1, Lean-correspondence sentence, l.662–664.** This is R1 of REVIEW_C1C2, deferred to this round. It is valid only
on top of B, because it cites the statement line that B adds.

Old:
```
The Lean formalisation of Theorem~\ref{thm:bridge}, Corollary~\ref{cor:visit} and Remark~\ref{rem:search} covers only
data sets with no constant raw column; under the assumptions of Lemma~\ref{A7:design}, its part~(i) bounds the probability
of the excluded data sets by $\Ps(\mathcal E_n^c)\le4/n=o(r_n)$ for $n\ge n_D$.
```
New:
```
The Lean formalisation of Theorem~\ref{thm:bridge}, Corollary~\ref{cor:visit} and Remark~\ref{rem:search} covers only
data sets with no constant raw column; under A1, A3 and A4 the excluded data sets have probability at most
$4/n=o(r_n)$ for $n\ge n_D$ (Lemma~\ref{A7:design}(i) and the last line of its statement).
```

## Notes for the hand-off memo (no action in B)

- B2 makes A7 depend on `A4:lemB`(b),(c) in the Cor 2G appendix, with its constants $640c^4$ and $2c^2$. The Cor 2G
  pod should keep that label, both items and both constants.
- The list of elementary facts now reads (E1), (E2), (E3), (E5), (E7). The tags were kept on purpose for the Lean;
  renumber only after the freeze, if at all.
- Lean side at the freeze: `Thm5/ScoreInsert.lean` cites "fact (E4)" in a docstring; `n_D` and `\epsilon_n` have new
  values on the paper side (the Lean keeps its own).
- Rebase B onto the current tip (dc17c57b0) before the hand-off; the files are disjoint.
