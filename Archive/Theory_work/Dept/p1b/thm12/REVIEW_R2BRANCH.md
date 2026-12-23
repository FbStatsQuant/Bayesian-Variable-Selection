# Gating review of the rebased bundle (branch `theory/p1b-thm12-core-r2` @ 37774167 on main 70c94d05)

Non-author reviewer (Fable 5.2, high), 2026-12-09. Scope: `git diff origin/main HEAD -- Manuscript/` (7 files:
`A0_preliminaries`, `A0b_notation`, `A0e_design`, `A0r_frame` (new), `A0t_tools`, `A1_thm1`, `A2_thm2`), read in full
at HEAD, plus every citer of these files in the new main. Nothing was edited except this file.

## Verdict: **PASS-WITH-FIXES**

No correctness defect. The proofs of Theorem 1, Corollary 2(i), Theorem 2 and Corollary 1 are complete, and the
rebase onto the new main breaks no citation. One text fix is asked for (finding 1: the contrast coordinates lost
their definition when R2 removed the old Part C paragraph); findings 2–6 are optional wording. No finding changes
mathematics, a statement, a constant or the Lean note.

## Gates (run by me)

| Gate | Result |
|---|---|
| `python Theory_work/Dept/p1b/thm12/lock_check.py 70c94d05` | **LOCK CHECK PASS**: OK 1, 1b, NOTE 2d, NOTE 2f, OK 2 (28 protected labels), OK 3 (13 removed labels referenced nowhere), OK 5, 2e, 6 |
| `bash Theory_work/Dept/p1b/thm12/build_check.sh <private dir>` | **0 errors / 0 undefined / 0 multiply defined / 0 bibtex warnings, 172 pages** |
| fourth `pdflatex` pass | `main.aux` identical, "Rerun" notice gone, 172 pages |
| overfull boxes | 2 (1.6pt, 1.5pt), at source lines 480–485 and 489: no pod file has that many lines, so none in the 7 files |
| "it can be shown" and variants in the 7 files | none |
| line endings | LF in all 7 files |

## Findings

1. **Should fix (clarity, definition missing) — `A0r_frame.tex:7`.** The frame says "In orthonormal contrasts
   (subscript $c$)" and then uses $e_c$, $y_c$, $\mu_c$, $X_{c,S}$. Main's `A2_thm2.tex` defined these ("Contrast
   coordinates. Let $U\in\mathbb R^{n\times N}$ …"); R2 removed that paragraph, and no other file defines them
   (`grep -i contrast` over `A0a`, `A0b`, `A0c`, `A0t`: only the notation row, which points back to the frame).
   Both fixed-design cores rest on this notation. Replace the part of line 7 from "In orthonormal" on:

   ```tex
   $e\sim\P_e=\Normal_n(0,I_n)$. Fix $U\in\R^{n\times N}$ with $U^\top U=I_N$ and $UU^\top=C$, and write $a_c:=U^\top a$
   for a vector or matrix $a$ with $n$ rows (\emph{contrast coordinates}; $X_{c,S}:=U^\top X_S$). Then $e_c\sim\Normal_N(0,I_N)$,
   ```
   (Then $X_{c,S}^\top X_{c,S}=X_S^\top CX_S=G_S$, as line 8 says. Rerun the build: one more line in §A.1.6.)

2. **Optional (clarity) — `A1_thm1.tex:106–108`.** One sentence uses $x$ for a vector of $\mathcal G$ and for the
   level of Lemma `A0r:noise`, and applies the lemma's scale clause to a deterministic vector without saying so.
   Replace "and $b_-\le b_0\norm x^2/N\le b_+$ for $x\in\mathcal G$: its condition holds at $x=2t\le2\sqrt n$ by the
   last inequality of~\eqref{eq:B-aux-nX}, and $\sz\le\bar d$." with

   ```tex
   and $b_-\le b_0\norm x^2/N\le b_+$ for $x\in\mathcal G$: this is the scale part of that lemma, read with $(x,\mathsf e)$
   in place of $(y_c,e_c)$; its condition holds at the level $2t\le2\sqrt n$ by the last inequality
   of~\eqref{eq:B-aux-nX}, and $\sz\le\bar d$.
   ```

3. **Optional (clarity) — `A1_thm1.tex:141`.** In Step 3, $x$ is the data vector. Replace "by
   Lemma~\ref{A2:chisq}(a) with $x=8t$" with "by Lemma~\ref{A2:chisq}(a) at the level $8t$".

4. **Optional (clarity) — `A0r_frame.tex:17–18`.** $c$ is the contrast subscript in $X_{c,S}$ and a positive number
   in $K_{c,S}$, $\mathsf m_c$. Replace "Under $K_{c,S}$, $v\sim\IG(h_0,c)$" with "For a number $c>0$ (not the contrast
   subscript), under $K_{c,S}$, $v\sim\IG(h_0,c)$", and "For $c>0$, $S\subseteq\set p$, mixing" with
   "For $S\subseteq\set p$, mixing".

5. **Optional (precision) — `A0r_frame.tex:52`.** The clause is "Under (E)", but $\bar{\mathsf h}$ needs the $g_0$ of
   (F). Replace "and $\mathsf h\le\bar{\mathsf h}=3(\mathsf B+1)(1+1/g_0)$." with "and, with the $g_0$ of (F),
   $\mathsf h\le\bar{\mathsf h}=3(\mathsf B+1)(1+1/g_0)$."

6. **Nit (comment only) — `A0r_frame.tex:3`.** Replace "Used by Part C of the proof of Theorem 2 (A2_thm2.tex)."
   with "Used by the fixed-design lemma of Theorem 1 (A1_thm1.tex) and by Part C of the proof of Theorem 2
   (A2_thm2.tex)."

Seen, no change asked: `A1_thm1.tex:106` writes the frame's noise event $\mathcal H_{2t}(\bar d)$, and Step 3
(l.290, on main already) has the data-set event $\mathcal H_t$; the argument $(\bar d)$ tells them apart. `A2_thm2.tex`
uses $\epsilon_n$ for a Part C sequence (on main already, 7 uses); Theorem 1's $\epsilon_n$ does not occur in §A.3.

## Pass 1: what was checked

**(2) Frame `A0r_frame.tex`.** Setting: $s_y^2=\lVert y_c\rVert^2/N$, so $\ell(S)=s_y^{-2\nu}\ell_0(S)$ and
$Q^c_S=s_y^2Q_S$. `A0r:joint`: the zero coordinate along $\mathbf 1$ gives $(2\pi\tau^2)^{-1/2}$ and shape $h_0$;
slab integral with $a=N$ then `A0t:mix` gives $\mathsf m_c(S;x)$ at every $x$; $S_0\in\Omega$ by $s_0\le K$.
`A0r:comp` (a)–(e): each follows from the cited item ((a) needs no floor; (c), (d), (e) use the floor only on
sets of size at most $q$). `A0r:noise`: (N1) costs $2e^{-x}$; at size $k$, $z=x+k(1+\log p)$ gives
$2k+3z\le(3A+5)k\log n+3x$ and $\sum_kp^ke^{-z}<e^{-x}$; scale: lower bound through $(I-P_{S_0})y_c=(I-P_{S_0})e_c$,
upper bound through $2n\mathsf B+3N$ and $2n\le3N$. `A0r:test`(a): holds at **every** $x\in\mathbb R^N$ (the minimum
bound is evaluated at $\theta^*_{S_0}$ for any $x$), with $\Gamma(\nu)e^zz^{-\nu}\ge\nu^{-1/2}e^{-1/2}$ from
$g''\ge-1/\nu$ on $[\nu,\nu+\sqrt\nu]$. (b): $\kappa^{-1}K_{b_+,S}\le K_{b,S}\le\kappa K_{b_-,S}$ on $\mathcal G$
(rate ratio; the exponential factor is $\le1$ both ways); the $S_0$ term of the denominator is
$\ge\kappa\mathsf f(y_c)/\mathsf D_n$; $\mathcal U$ and the kernel do not depend on the data, so Tonelli gives
$\int_{\mathcal G}\mathsf q=Q_{S,\theta,v}(\mathcal G)$. (c) and the bound on $\mathsf D_n$ follow. Correct.

**(1) Theorem 1 (`A1_thm1.tex`).** Lemma `lem:B-aux-core`, every inequality recomputed:
$u\le n^{-1/4}\le10^{-2}$; (`A1:eq:WT`) $d_T\ge n/2$ and $\lvert W_T-d_T\rvert\le nu(2\sqrt2+C'_wu\log n)\le10ud_T$
($4\sqrt2+4<10$); Step 2 sum $\le e^{-8t}+4e^{-8t}$ (empty first sum if $q\ge p$); (b) both variance cases
($(1+10u)/(1+50u)\le1-20u$ iff $u\le1/50$; $8t\le16u^2d_T$; $8u+32u^2\le40u$); (c) variances
$\ge\frac12c_Dn$, ball radius$^2\le(3A+6)k\log n$, bound $(C_m\log n/n)^{k/2}\le n^{-k/4}<e^{-8t}$ (floor used on $S$,
$1\le k\le q$); (d) $\lvert T\rvert\log n\le35t$, $\lVert P_T(x-\mu_c)\rVert^2\le Ht$, tail $e^{-32t/(2v)}\le e^{-8t}$;
Step 4 $\mathsf D_n\le C_{X,8}n^{1/2+(A+1)\bar s}\le e^{4t}$ and $3e^{-2t}+5e^{-7t/2}\le2e^{-t/2}$. Cases
$S_0=\emptyset$, $S=\emptyset$, $q\ge p$, $T=\emptyset$ are covered. Steps 0–5: level ($M_{0\star}\log n\le t\le\sqrt n$),
window ($q_n(M)\le C_wt$; $2^{-q_n(M)}\le e^{-8t}$ if $q_n(M)<p$, as $C_q\log2\ge8$), (D1)–(D4), support
$\le q_n(M)$ ($33/C_\star^2\le1$, $C_q\ge2s+1$), distance $(C_X^2+1+C_X/2)t/n=\epsilon_n^2$, union bound
$5n^Ae^{-c_2n/L^4}+3n^{-2c_HM}\le n^{-c_HM}$. Statement of `thm:dist` and `cor:many`(i) delivered verbatim:
$\epsilon_n=\sqrt{M\log n/n}$, $\lvert S\rvert>s_0+C_1M$, $n^{-c_HM}$ on both sides, $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$
with $n_0^{\rm A}$ in the constants only (the four conditions of `eq:B-aux-nX` contain neither $t$ nor $M$).

**(1) Theorem 2 (`A2_thm2.tex`).** Part B: (iv) $2^{q_n}\ge n^{2s(A+2)+8}$; (vi) chain
$u^\top G_Du\ge\frac n2(\Theta_Du)^\top\Gamma_D(\Theta_Du)\ge\frac n2\varphi^2b_j^2\ge4c\log n$ (A7$'$(a) on
$D=S_0\cup(S\setminus S_0)$, $\lvert S\setminus S_0\rvert\le j_0$; $\hat s_j$ cancels). Part C: `A2:ongood`
((a) $N\delta_n\ge2\sqrt{N\log n}+2\log n$; (b) condition of `A0r:noise` from $\delta_n\le\frac12$, $a_D\le2n$;
(c) $(3A+5)(s_0+j_0)+3\le5s_0+9Aj_0+3\le4C_*$), `A2:supersums` ($\upsilon_n\le2$, (C.3), truncated moment at
dimension $j$, $E_e[\mathbf 1_H\Xi_j]\le2e^{\bar{\mathsf h}}(j+1)^{s_0}\varrho_n^j$), `A2:sagainst`
($V_S\ge c\log n$, $n^{-c/8}$, $c/8>4[s_0(A+1)+2]$), assembly (sizes by `A0r:test`(c) and $2^{s_0-q}$; underfit
split at $j_0$; $\frac{j_0+1}2\ge s_0(A+\frac12)+1$; $u^{j_0/2}e^{-u/2}\le(j_0/e)^{j_0/2}$). Part D: class
membership from (i)–(iv), (vi); Fubini; (D.1); (M); Steps 5–7 give every clause of `thm:select` and `cor:fixed` as
printed ($C_\beta=C_{\rm sel}+1$, $n^*$). Onsets: (a) $\max\{n_{C_q+1},n'_\varepsilon\}$, (b) with $n_\beta$;
$n_E$ in the constants only.

**(4) HQ invariants.** $C_\star=(C_X^2+C_X/2+1)^{1/2}\ge1$; $M_{0\star}=M_X\ge16$; boxed $c_H=1/(4C_\star^2)$,
$C_1=33/C_\star^2$, so $C_1/c_H=132$; $C_X=C_X^\circ(A)$, $H=105A+181$, so $C_\star$, $c_H$, $C_1$ are functions of
$A$ alone: no $L$ ( $L$ enters $n_B$, $n_R$ only). $C_E$: the term $2^{s_0}e^{2\bar{\mathsf h}}n^{-2}\cdot2e^{\bar{\mathsf h}}K_{s_0,0}c_\varrho r_n$
gives $e^{3\bar{\mathsf h}}$, $\bar{\mathsf h}=3(M_E+1)(1+1/g_0)=3(2\bar\kappa+1)(1+8/c_\psi)$; no numeric $C_E$ printed.
`B_assumptions.tex:209–213` ($C_1=132c_H$, $C_1\le33$, $M_0\ge16C_\star^2$, $C_1M\ge528$, $c_HM\ge4$) stays true.

**(3) Interaction with the new main.** Script over all `.tex` under `Manuscript/jrssb_draft`: every `\ref`/`\eqref`
from a file outside the 7 to a label inside them (63 citations, 21 labels), each read at its line:

| Citer (new main) | Target | Uses | Still says it |
|---|---|---|---|
| `A4_cor2g_part1.tex:171` | `lem:B-des` | events $\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_0$ | yes (definitions byte-identical) |
| `A4_cor2g_part1.tex:194–203` | `lem:B-des` (i), (iii), (iv), (v) | (WF), (DG), (E), (C) | yes: (v) is cited for (DG) only; (iv) keeps (E; $M_E$), (C; $M_C$) |
| `A4_cor2g_part1.tex:20, 82, 91` | `lem:B-aux-ridge` (a), (b), "of Section `app:thm1`" | $c=1$ forms | yes (lemma and proof verbatim, still in §A.2; `A1_thm1.tex:38–39` says why it is kept, which is accurate on this main) |
| `A5_cor3.tex:16, 479–483` | `lem:B-des` (P$^+$), (i), (ii), (iv), (P) at $M=1$ | probability, retention, isometry, energy | yes |
| `A5_cor3.tex:414` | `A1:sec:const` | definition of $n_0(M)\ge n_{C_qM+1}$ | yes |
| `A5_cor3.tex:492` | `T1s:null` | $\Ps(\mathcal N)=0$ | yes (Step 3 unchanged) |
| `A3_thm3.tex:512`, `:10`, `:105` | `A1:sec:cor`, `app:thm1` | proof of Cor 2(i) via Lemma `A3:R` | yes (unchanged) |
| `A3_thm3.tex:51, 84, 120` | `A0t:condlaw`(a), (b) | conditional laws | yes (unchanged) |
| `A3_thm3.tex:87, 89, 92, 122`, `A5_cor3.tex:243` | `A2:smoother`(e), `A0t:ridgefit`, `A2:summaries` 1–2, `A2:slab` | as stated | yes (unchanged) |
| `A0i_cited_proofs.tex:21, 26` | `A2:weights`(a), (c) | ratios | yes; nobody cites the removed (d) |
| `B_assumptions.tex:209–210, 234, 14, 207` | `A1:eq:consts`, `A1:sec:const`, `A0t:weights`, `A2:closedform`, `app:thm1` | printed forms | yes |
| `A0c_tools.tex`, `A0i_cited_proofs.tex`, `A3_thm3.tex:33` | `sec:B-posttools` and its lemmas | crosswalks, notation | yes (standing notation unchanged; lock check 2e) |

`lem:B-post` is in `A0c_tools.tex` (not in the diff) and unchanged. Prose search of `A0a`, `A0c`, `A0i`, `A3`–`A7`,
`B_assumptions`, `B2_result_remarks` and `sections/` for (ND), non-degeneracy, $m_n(t)$, $m^\sharp_n$, "size cutoff",
$J^{\rm samp}$, (F$_\lambda$), (F$_w$), "sample beta-min", (G1)–(G4), $C_T$, $C_{X,1\ldots7}$, and for "Step n" /
"Part X" pointers into §A.2–§A.3: no reference to a removed lemma, condition or step (the hits are local objects of
`A4`, `A6`, `A7`). Remarks `B2_result_remarks.tex:11–15, 36–41` on $n_0(M)$, $C_E$, $n_E$ stay true. Notation table:
rows 67, 68, 87–89, 106–109 resolve and describe the new objects; no row is left for a removed symbol.

## Applied (implementation sub-agent, 2026-12-09)

All six findings applied with the exact replacement text of this review; only `A0r_frame.tex` and `A1_thm1.tex` edited
(no protected label's statement text touched; not committed).

| Finding | File | Done |
|---|---|---|
| 1 (should fix) | `A0r_frame.tex:7` | contrast coordinates restored: $U$, $U^\top U=I_N$, $UU^\top=C$, $a_c:=U^\top a$, $X_{c,S}:=U^\top X_S$ (one extra line in §A.1.6) |
| 2 | `A1_thm1.tex:106–108` | "scale part of that lemma, read with $(x,\mathsf e)$ in place of $(y_c,e_c)$ … at the level $2t$" |
| 3 | `A1_thm1.tex:141` | "at the level $8t$" |
| 4 | `A0r_frame.tex:17–18` | "For a number $c>0$ (not the contrast subscript), under $K_{c,S}$"; "For $S\subseteq\set p$, mixing" |
| 5 | `A0r_frame.tex:52` | "and, with the $g_0$ of (F), $\mathsf h\le\bar{\mathsf h}$" |
| 6 | `A0r_frame.tex:3` | header comment now names the fixed-design lemma of Theorem 1 and Part C of Theorem 2 |

Gates after the edits: `lock_check.py 70c94d05` LOCK CHECK PASS (NOTE 2d, 2f as expected); `build_check.sh`: 0 errors, 0 undefined,
0 multiply defined, 0 bibtex warnings, **172 pages**; the two overfull boxes (1.6pt, 1.5pt) are unchanged and lie in
`A4_cor2g_part2.tex` (log after l.909), none in the two edited files; LF endings in both files.

## Post-fix confirmation (b9ea406b)

**CONFIRMED** (F-G, non-author, 2026-12-09). `git diff 37774167 b9ea406b -- Manuscript/` touches only `A0r_frame.tex` (lines 3, 7–8, 17–18, 52) and `A1_thm1.tex` (lines 106–108, 141): exactly finding 1 and nits 2–6, each with the replacement text of this review, and nothing else; HEAD 88fe6d6b has the same manuscript tree as b9ea406b.
The result reads correctly: $U$ and $a_c=U^\top a$ are defined before first use and give $X_{c,S}^\top X_{c,S}=G_S$; no mathematics, statement or constant changed.
Gates rerun by me at b9ea406b: `lock_check.py 70c94d05` LOCK CHECK PASS; `build_check.sh` 0 errors / 0 undefined / 0 multiply defined / 0 bibtex warnings, 172 pages, the same 2 overfull boxes outside the pod files.
