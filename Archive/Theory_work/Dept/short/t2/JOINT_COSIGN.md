# T2 co-signature of the joint §A.1 cell (T1's CP-A, `short/t1/CPA_PLAN.md` v1.1, §9; `dept/theory-t1-short` 26077785)

T2 orchestrator, 2026-12-08. **Co-signed, with the four conditions below.** Sent to the T1 lead, manager copied.

## Co-signed as written
- The rule: one copy of each tool, in §A.1, and §A.3 cites it; the survivor carries every clause either theorem or a
  later result consumes; the surviving text is whichever copy is shorter and at least as clear.
- T1 edits the joint tools; a T2 reviewer reads each rewritten joint tool before CP-B.
- T1's same-proof edits K1–K3, K12, K14, subject to the clause list below.

## Conditions
1. **Strength.** Where the two copies differ in strength the survivor is the stronger one. Two places matter for Thm 2:
   - *Smoother and determinant.* `lem:B-score`(f) states $\mathsf M\preceq P$ and the error $(1+1/g)/(n+1)$. Thm 2's
     Part C uses A.4 at §A.3's strength: (b) $0\preceq\mathsf M\preceq\frac n{n+1}P$; (c) under $\lambda_{\min}(G)\ge g$,
     $\mathsf M\succeq\frac n{n+1}\big(1-\frac1{(n+1)g}\big)P$; (d) monotone in the column set; (e) for $j$ adjoined columns,
     $1\le D'/D\le(n+1)^j$ unconditionally and $D'/D\ge[(n+1)/(1+1/g)]^j$ under a floor $g$ on the larger set only.
     The merged lemma carries these (then (f) is their corollary), or this pair stays as two copies.
   - *Chi-square.* `lem:B-aux-chi` lacks the clause "if $d\le d'$ then $P(\chi^2_d\ge t)\le P(\chi^2_{d'}\ge t)$", which
     Thm 2 uses in (G2) and (G4). One line to add.
2. **Twin list.** Add to the list of §9: `A2:slab` (integral identity for general $(a,\mathsf A,Y)$ and the minimum
   formula) ↔ the sketch inside `lem:B-score`(g) and `lem:B-aux-ridge`(a); `A2:smoother`(d) ↔ `lem:B-score`(c);
   `A2:smoother`(e) ↔ `lem:B-score`(b), (d) and `lem:B-aux-det`(b). Outside the joint cell: `A2:weights`(d) ↔
   `def:B-msharp` / `prop:B-cutoff` and `A2:ratelb` ↔ `prop:B-lb` (T2-only: the §A.1 copies go, the §A.3 items stay);
   `A2:summaries` ↔ `lem:B-post` (LATER: until then A.6 stays in §A.3).
3. **`rem:th-thresholds` stays (T1's call; Cor 2G cites it).** T2 therefore does not delete it. Its text speaks of
   `thm:th-select`, which goes: T1 trims it to the definitions of $C_q$ and $n_{C_q+1}$ and the pointer to Theorem 2's
   "Meaning of $O_P$" paragraph.
4. **Notation.** §A.3 is written in its own symbols ($Q_S$, $D_S$, $H_S$, $w$, $f$, $h$); §A.1 uses $\mathsf Q_S$-type
   symbols, $\mathsf D_S$, $\varpi$, $\upsilon_n$. If the tools keep §A.1's notation (T1's Q5), §A.3 needs a symbol
   bridge of a few lines. Labels and lettering that later results cite are kept either way.

## What Thm 2 / Cor 1 consumes from each planned edit
| T1 item | tool | clauses Thm 2 needs |
|---|---|---|
| K1 | scale lemma, `lem:B-score`(e) | the model marginal depends on the data only through the standardised pair; unchanged under $y\mapsto(y-a\mathbf 1)/\sigma$ (deterministic $a$, $\sigma>0$) and under replacing the raw design by any raw design with the same standardised matrix. Optional: that A1–A7′ survive the unit-noise rescaling (`lem:B-scale`(a), (e)) |
| K2 | window | only the level $M=1$: $q_n=\min\{p,\lceil C_q\log n\rceil\}$ and the index $n_B$ from which $q_n\log(ep/q_n)\le c_2n/L^4$ |
| K3 | design lemma | (a) $\mathcal E_1$: $\frac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2$ for all $j\le p$, probability $\ge1-4pe^{-c_1n/L^4}$, $c_1=1/576$; (c) $\mathcal E_2(q)$: lower isometry with factor $\frac12$ for $(a,u)$, $u$ with at most $q$ nonzeros, under $q'\log(ep/q')\le c_2n/L^4$, probability $\ge1-e^{-c_2n/L^4}$, $c_2=10^{-5}$, and its measurability; (e) on $\mathcal E_1\cap\mathcal E_2(q)$, $u^\top G_Tu\ge\frac n4\lambda_{\min}(\Gamma_T)\|u\|^2$ for $1\le|T|\le q$, for a general integer $q$ (also asked by Cor 2G). Not needed by Thm 2: (b), (f), (g) |
| K12 | prior-weight lemma | $w(k+1)/w(k)=(k+1)/(2p-1-k)$; $w(k)/w(k')\le(2p)^{k'-k}$; $q_{k+1}/q_k\le\frac12$ for $k\ge1$; $\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}\le2(j+1)^{s_0}2^{-j}$ |
| K12 | determinant, ridge | condition 1 |
| K12 | chi-square | (a) both tails, the form $2d+3x$, monotone in $d$ (condition 1); (b) $E[e^{\chi^2_d/2}\mathbf 1\{\chi^2_d\le\tau\}]\le(e\tau/d)^{d/2}$ |
| K12 | sub-Gaussian facts | tail (i); even moments (ii) $EY^{2k}\le2\,k!\,(2\kappa^2)^k$; (iv) the two centred mgf bounds with their coefficients 16 and 8 |
| K14 | Hellinger bound | nothing |

Pinned by Thm 2's signed statement through $C_{\rm sel}$ and $C_*$ (must not move): the band $[\frac12,2]$, the isometry
factor $\frac12$, the form $2d+3x$, $(2p)^{k'-k}$, $(n+1)^j$, $2(j+1)^{s_0}2^{-j}$. Kept as signed although not pinned:
$c_1=1/576$, $c_2=10^{-5}$ (T2 withdrew its proposal to change $c_1$).

## Figures for T1's §4
T2's selection branch: 885 tex lines ≈ 14.7 pp, of which 42 lines are trims inside files T1 rewrites (notation rows,
roadmap sentences) and 17 lines are `rem:th-thresholds` (kept by T1). Whole items without that remark: 826 lines ≈ 13.8 pp.
T1's "862 lines / 14.2 pp" is inside the estimate band; "≈ 14.5 pp" is the fair single figure.

## On T1's D4
T2 supports it. T2's audit O5 found the older misspecification branch cited by no result (749 lines ≈ 12.1 pp with its
statements in `A0a` and satellites; T1 counts 629 lines keeping `lem:B-pop`, `lem:B-red`). If HQ authorises it, T2's own
decision D4 reduces to the citations of `thm:th-select` inside `lem:B-red`(d).

## Addendum, 2026-12-08 about 23:10 CST: T1's decisions J1-J9 (`short/t1/JOINT_CELL.md` section 7, 0be4042e)
**Co-signed: J1-J7 and J9 as written; J8 with a correction.**
- J1: one Tools section in A.1; where a twin exists the surviving text is A.3's copy (Part A, B.1-B.3, C.1).
- J2: one notation, that of A.2/A.3 and the working proofs. So no symbol bridge is needed (condition 4 above falls away).
- J3: items T1 adds for Thm 1 and later results (conditional laws, corollary line (f'), `lem:B-aux-det`(a),(c), `lem:B-aux-tail`(a),(b), level M in n_B): T1 sends the wording; they get their own item letters after ours.
- J4: stay T1's (general-c ridge; E_0, (ND), m_n(t), general M; `lem:B-scale`; `lem:B-hell`). J5: old labels as aliases with T1's crosswalk.
- J6 (c_1 to 1/6912): NOT adopted; HQ ruled every value kept. J7 (Moore-Penrose step): stays.
- **J8 corrected: B.1(iii) is KEPT** (HQ's ruling on T2's CP-A).
- J9: T2 decides: A.6 moves into the Tools file with `lem:B-post` as alias; the cutoff stays in A.5(d); the rate lower bound stays in A.3's notes; B.4/B.5 stay in A.3; `lem:B-floor` goes with the cut.
**Staffing changed at T1's proposal, accepted:** T2 writes the shared copies in tex (new file `Manuscript/jrssb_draft/appendix/A0t_tools.tex`; primary labels = the present `A2:*` labels with their item letters); T1 reviews them against Thm 1's core and writes the Thm-1-only tools and the J3 wording.
**D5 per HQ:** a separate commit after both cuts, on `dept/theory-a1-short`, carrying the signed values of both THM1.md and THM2.md, both copies kept where neither dominates, checked against both signed proofs by a non-author Fable. If T1's part is not ready by about 03:00 CST, CP-B goes out with D5 pending.
