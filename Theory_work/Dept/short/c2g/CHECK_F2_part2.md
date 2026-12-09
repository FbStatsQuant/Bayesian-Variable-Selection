# CHECK_F2: independent check of Part II and the remark unit (second Fable; wrote none of these units)

Files checked: `tex/c2g_p2a.tex` (A), `tex/c2g_p2b.tex` (B), `tex/c2g_rem.tex` (R), against the frozen
`Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex` (P2). Status: IN PROGRESS (this file is written as the check runs).

## Status table

| Unit | A line check | B same proof | C constants, statements | D cross-unit | E completeness | F clarity |
|---|---|---|---|---|---|---|
| `c2g_p2a` | done: no error | done: same | done: identical | pending | pending | 1 item |
| `c2g_p2b` | pending | | | | | |
| `c2g_rem` | pending | | | | | |

## Blocking for CP-B

(none so far)

## Findings, `c2g_p2a` (first pass)

Recomputed in full: (A4.1); (A4.2) from DLMF 5.6.1 with $\Gamma(z+1)=z\Gamma(z)$; (A4.3); $C_p$; $c_g$; $c_t$, $C_t$,
$C_{\mathcal W}$, $c_{\mathcal W}$, 1138; Step 5 with $C_K$, $c_K$, $\chi$, $n_K$. All close. Details follow in the final
version of this file.

- A:42 (old P2:68–70), clarity: in the proof of Lemma `A4:lemMeas` the fitted law is written with "$\beta$" and
  "$\sigma^2$", which in this subsection are the fixed target $(\alpha,\beta,\sigma)$ (A:4). Fix: "$\beta_{\rm draw}$,
  $\sigma^2_{\rm draw}$" (the old text wrote $\beta_{\rm draw}$ and $v$).
