# T1_thm1.tex — notes (writer F2, 2026-12-08 night)

Unit: the one proof of Theorem 1, notes 3, 5, 8, Corollary 2(i). New file `T1_thm1.tex`, 278 lines; it compiles with
`measure.py`: **5 pages, 0 errors**, 47 undefined references (all to labels outside the unit, as expected).
Sources: `A1_thm1.tex` l.1–453 (453 lines), `A0f_proof_D.tex` (216 lines), the statement at `A0a_setting.tex` l.75–90
(16 lines). Old total 685 lines → new 278 lines. The commentary `A1_thm1.tex` l.455–680 (226 lines) is not in the unit
(§f). Notation: that of `A1_thm1.tex` (lead's correction 1). Constants: every value kept, tex baseline (D0).

## (a) Old ↔ new correspondence

Kinds: TANGENT, DUPLICATE, INLINE, BOOKKEEPING, WRITING, UNCHANGED. "A1" = `A1_thm1.tex`, "A0f" = `A0f_proof_D.tex`.

| Step or item | Old (file: lines) | New (`T1_thm1.tex` lines) | Kind | Why the mathematics is unchanged |
|---|---|---|---|---|
| Opening | A1: 9–19; A0f: 5–9 | 10–14 | WRITING | Road map only. The `\todo` of A1 l.18 goes (the complements are now a proposition, a lemma and a paragraph with labels) |
| Conventions: defined posterior, $B_n$, $\mathfrak F_n$, failure convention, outer probability | A1: 23–27, 37–44; A0f: 47–51 | 18–21, 28–38 | UNCHANGED / WRITING | Same definitions, same convention (posterior probability read as 1 off the proof domain), same reading of display (1) as $P^*(\mathfrak F_n)\le n^{-c_HM}$ |
| Response-scale coordinates $(S,\theta,v)$ | A1: 28–31 | — | TANGENT | Needed only by the restated items (I-4)(b)–(e). The proof below cites Proposition `prop:B-contract`, whose display is in the original units |
| Two supports | A1: 32–36, 198–220 (`A1:lem:support`, display C.4) | 22–27 (definition and $s_0^{\rm ret}\le s_0\le s$), 129–134 (use) | INLINE | The lemma's content is "$S_0^{\rm ret}\subseteq S_0$, hence $\lvert S\rvert>s_0+x\Rightarrow\lvert S\rvert>s_0^{\rm ret}+x$; equality when all of $S_0$ is retained". The first part is one sentence in Step 3, the second is Lemma `lem:B-des`(i), cited in Step 4 |
| Names of the events | A1: (I-4)(a)–(d), l.98–112; A0f: 65–79 | 39–44 | BOOKKEEPING | The four events are defined in `prop:B-contract`; here only their A1 names |
| "Results used" (I-1)–(I-7) | A1: 47–150 | — | DUPLICATE | Restatements of `lem:B-scale`, `lem:B-window`, `prop:B-conc`/`lem:B-des`, `prop:B-contract` with its lemmas, `lem:B-D-exc`. Each is now cited by label and letter where used. `\todo` l.119: see (e) |
| Reading conventions (R-a)–(R-d) | A0f: 11–26 | 55–61 (one sentence for R-b; R-d is Step 1; R-a, R-c not needed) | TANGENT | (R-b): the maxima over $k\le s$ are the values at $\bar s=s$ (stated with the reason). (R-c) enlargement is not used: the smallest admissible values are taken, as A1 l.160–162 does. (R-a) is the wording of the proposition ("every law of this form at that $n$") |
| Constants $c_\star$, $C_\star$, $C'_\star$, $M_{0\star}$, $n_{0\star}$ | A0f: 28–32; A1: 154–162 | 48–61 | BOOKKEEPING | Same values: $c_\star=\frac12$, $C'_\star=33$, $C_\star=\max_kC^{(k)}=(C_X^2+C_X/2+1+C_T)^{1/2}$ ($C_X$ has no $\bar s$), $M_{0\star}=\max_kM_X(k)=M_X(s)$, $n_{0\star}=\max_kn_X(k)=n_X(s)$ |
| Boxed $c_H$, $M_0$, $C_1$; $n_0^{\rm A}$, $n_0(M)$; $n_B$, $n_R$, $n_M$ | A0f: 33–45; A1: 163–173 | 62–75 | UNCHANGED | Same formulas and the same components |
| Dependence | A1: 175–188 (`A1:lem:dep`); A0f: 31, 36, 44–45 | 77–81 | INLINE | Same statement and same proof, as three sentences |
| Arithmetic | A1: 190–196 | 83–87 | UNCHANGED | |
| `A1:lem:joint` (joint bound on the good event) | A1: 222–256 | 153–155 (cited property of the good event) | DUPLICATE | It re-proves the good-event clause of `prop:B-contract` (A0d l.151–152, proof A0i l.773–796): size $32\to33$, sparsity of the difference, distance. Now cited |
| Step 0 | A0f: 141–144; A1: 264–266 | 95–97 | DUPLICATE (two copies → one) | Same four facts |
| Step 1 (scale) | A0f: 145–152; A1: 268–279 | 99–116 | DUPLICATE, UNCHANGED | A1's text, with the remark of A0f on A6 and $\mathcal E_0$. Joint event, so the identity of `lem:B-scale`(d) is used for the complement, as in A1 |
| Step 2 (level) | A0f: 153–155; A1: 281–283 | 118–121 | DUPLICATE | Same three checks |
| Step 3 (event) | A0f: 156–166; A1: 285–291 | 123–135 | DUPLICATE, INLINE | Both clauses kept (A1). The inclusion $\mathfrak F_n\subseteq\{\text{no posterior}\}\cup\{\Pi(\mathrm{Bad}_t)>e^{-c_\star t}\}$ is A0f l.160–163 under the theorem's own convention |
| Step 4 (design event) | A0f: 167–177; A1: 293–312, (I-6) | 137–150 | DUPLICATE | Same hypotheses of `lem:B-des`, same bound $5n^Ae^{-c_2n/L^4}$, same conclusion $\mathcal E^+\subseteq G_t$. A1's four bullets re-derive (iv) and (v) of `lem:B-des`; they are cited |
| `lem:B-D-exc`(a) | A0f: 84–85, 99 | 147, 175–177 | INLINE | It is `lem:B-des`(i) |
| `lem:B-D-exc`(b): constant response null | A0f: 86, 100–103; A1: (I-5)(b) | 157–164, display `T1s:null` | INLINE | Same proof, word for word |
| `lem:B-D-exc`(c), (c1)–(c3); larger convention | A0f: 47–63, 87–95, 104–128; A1: 324–333 | 152–155, 166–189 | INLINE | (c2) is the inclusion paragraph, (c3) the union bound $e^{-t}+2e^{-t}+2e^{-t/2}$ with the design failure counted once, (c1) the sentence on $\pret<p$. The object $F_n^+$ is gone; its content (data sets with $2\le\pret<p$ charged to $\mathcal E^{+c}$) is l.175–178 |
| Step 5: ($\alpha$), ($\beta$), conclusion | A0f: 178–206; A1: 314–354 | 152–198 | DUPLICATE | Same inclusion, same union bound in the same order, same two numerical inequalities |
| Uniformity remark; table of assumptions | A1: 356–376; A0f: 204–206 | — | TANGENT | Not claimed in the statement; the table repeats the steps |
| Note 3 and Proposition th-dist | A1: 380–383; A0a: 75–90 | 202–217 (`T1s:density`) | DUPLICATE | The density-only statement is the monotonicity of the posterior in the event; same $c_H$, $M_0$, $n_0(M)$, exceptional set inside $\mathfrak F_n$ |
| Note 5 (`A1:lem:uniq`) | A1: 385–410 | 219–239 | WRITING | Same statement and proof; the paragraph after the lemma is one sentence |
| Note 8 (almost sure) | A1: 412–421; A0f: 209–216 (`rem:B-D-as`) | 241–250 | DUPLICATE | Same Borel–Cantelli step; the measurable cover is named (the event of Step 5) |
| Corollary 2(i) | A1: 423–453 | 252–279 | WRITING | Items 1 and 2(a)–(d) kept as numbered items (they are (o), (a)–(d) of `A3:R`); old items 3–4 are item 3. No citation of `lem:B-red`. `\todo` l.452 goes |

## (b) Lines before and after

| Item | Before | After |
|---|---|---|
| Opening, conventions | 45 (A1) + 22 (A0f l.5–9, 47–63) | 37 |
| "Results used" | 104 | 0 |
| Constants, dependence, arithmetic | 45 (A1) + 18 (A0f) + 16 (R-a–R-d) | 42 |
| Support lemma, joint lemma | 23 + 35 | 0 (two sentences in Steps 3, 5) |
| `lem:B-D-exc` and its setting | 65 (A0f l.65–129) | inside Step 5 |
| Steps 0–5 | 97 (A1) + 69 (A0f l.139–207) | 110 |
| Remark, table | 21 | 0 |
| Notes 3, 5, 8 | 44 (A1) + 16 (A0a) + 8 (A0f) | 51 |
| Corollary 2(i) | 31 | 28 |
| **Total** | **685** | **278** |

The "after" column counts text lines; the 278 include blank lines, comments and headings. Printed length: 5 pages
(measure.py), against about 11.4 pp for the 685 source lines at 60 lines per page.

## (c) Removed, with the reason

- (I-1)–(I-7), cross-checks (c2), (c3), "Cross-check" sentences: restatements.
- `A1:lem:support`, `A1:lem:joint`, `A1:lem:dep`, `lem:B-D-exc`, `prop:B-D-explicit` as separate statements: inlined
  (single use) or duplicates of `prop:B-contract`.
- A0f's larger failure convention and A1's $F_n^+$: the proof now uses the theorem's own convention; partial retention
  is charged to $\mathcal E^{+c}$ in two sentences.
- The response-scale bullet, the uniformity remark, the where-used table, (R-a), (R-c): tangents.
- In Step 4, A1's clause "$s_0\le K$ because $n\ge2s$": it is not one of the four conditions of $G_t$; the fixed-design
  lemma derives it itself from $n\ge n_X\ge2\bar s$ (A0i l.465).
- Three `\todo`s (A1 l.18, 119, 452).

## (d) Labels

- **Kept:** `app:thm1`, `A1:sec:conv`, `A1:sec:const`, `A1:eq:consts`, `A1:eq:arith`, `A1:sec:proof`, `A1:sec:compl`,
  `A1:lem:uniq`, `A1:sec:cor`.
- **Created:** `T1s:null` (an equation: $P^*(\mathcal N)=0$; cite as a display), `T1s:density` (a numbered
  proposition, so that "Proposition~\ref{…}" reads correctly in a redirect).
- **Dropped:** `A1:sec:inputs`, `A1:eq:C2`, `A1:lem:dep`, `A1:sec:support`, `A1:lem:support`, `A1:eq:C4`,
  `A1:sec:joint`, `A1:lem:joint`, `A1:eq:C5`; from A0f: `sec:B-proof-D`, `eq:B-D-constants`, `lem:B-D-exc`,
  `prop:B-D-explicit`, `rem:B-D-as`; from A0a: `thm:th-dist`.
- **Not in this unit:** `A1:sec:slack`, `A1:lem:super`, `A1:prop:S` (move to Appendix B, §f); `A1:sec:A5`,
  `A1:prop:C` (deleted; `prop:B-A5` stands, §f).

**Symbols mapped from A0f into A1's notation.**

| A0f (§A.1) | Here (A1) |
|---|---|
| $\P^*$ | $P^*$ (`\Ps`) |
| $p_{\mathrm{ret}}$ | `\pret` (same symbol) |
| $\mathcal E^{\rm const}$ | $\mathcal N$ |
| $\mathcal E^M_{\rm des}$ | $\mathcal E^+$ |
| $\mathcal E^{\rm if}_t$, $\mathcal E^{\rm tr}_t$, $\mathcal E^{\rm int}_t$, $\mathcal E^{\rm post}_t$, $\mathcal E^{\rm good}_t$ | $G_t$, $\mathcal T_{1,t}$, $\mathcal I_t$, $\mathcal H_t$, $\mathcal G$ |
| $\mathcal F_n$ (larger convention) | $\mathfrak F_n$ (the theorem's convention; a smaller set) |
| $\bar n_0$ | $n_0^{\rm A}$ |
| $\sz$ (population or retained, by context) | $s_0$ (population), $s_0^{\rm ret}$ (retained) |
| $\mathrm{Bad}_t$ | $\mathrm{Bad}_t$ (`\AoneBad`), centred at $s_0^{\rm ret}$ |

Rule 7 ($r$, $k$): the source already has the two names $s_0^{\rm ret}$ ($=r$) and $s_0$ ($=k$); they are kept.
Inside A1's own text three letters were changed to remove clashes: the Borel set of `lem:B-scale`(d) is $\mathsf E$
(A1 wrote $B$, next to $B_n$); the constants of the interfaces are $\mathsf B,\mathsf B'$ (A1 wrote $M,M'$, next to
the level $M$); the scale pair is $(a_\circ,\sigma_\circ)$ as in the lemma. $C^{(k)}$, $M_0^{(k)}$, $n_0^{(k)}$ of A1
are $C_\star$, $M_X$, $n_X$ at $\bar s=s$.

## (e) Checks asked for, doubts, and things found in the source

**The `\todo` of A1 l.119 (do the restated forms agree with §A.1?). Checked; closed.**
- (b) Core: $B_X$ is $\mathcal U_t$ of `lem:B-aux-core` (A0i l.445–449) with $j_t=\lceil32t/\log n\rceil$; the bound
  $2e^{-t/2}$ is A0i l.453, and for the random design l.769–771. Agrees.
- (c) Transfer: $d_1=d_{\rm tr}=\min\{p,2\sz+j_t\}$ (A0i l.736), $\P^*\{(\mathcal E^{\rm tr}_t)^c\}\le e^{-t}$ (l.740–741),
  $\eta_n^2\le C_Tt/n$ with $C_T=4[34(A+7)+8]$ (l.784–787). Agrees.
- (d) Intercept: A0i l.741–742. Agrees.
- (e) Pointwise bound: it is `lem:B-hell`(a) with $f^\dagger=f^*$, then `lem:B-aux-transfer` at $c=4$, then
  `lem:B-hell`(b) (A0i l.776–783, 791). Agrees.
- $M_0^{(k)}\ge\max\{16,(A+1)k\}$: it is $M_X$ of `eq:B-aux-CX` at $\bar s=k$ (A0i l.419; l.802). Agrees.
- 33 is $C'_{\rm ct}$ (A0d l.140; A0i l.794). Agrees.
- One difference, known (Astra finding 1): THM1.md describes $n_0^{(k)}$ as "$\max(n_0,n_T)$ of [D12]"; in the tex it
  is $n_X$. The tex is the baseline (D0), so $n_{0\star}=n_X(s)$.
The new text restates none of these, so nothing remains to check there.

**Doubts and dependencies on the other units.**
1. *`prop:B-contract` must expose $M_{\rm ct}=M_X$ and $n_{\rm ct}=n_X$.* Today they are named only in its proof
   (A0i l.801–803); the "Moreover" clause names $c_{\rm ct}$, $C'_{\rm ct}$, $C_{\rm ct}$. My constants paragraph (l.48–61)
   defines $M_{0\star}:=M_X$, $n_{0\star}:=n_X$ at $\bar s=s$ and says they are the maxima of the proposition's
   constants. W2 should put the two identities in the statement, or the second pass should adjust my sentence.
2. *Centre of the proposition's size clause.* I take the bad set of `eq:B-contract` as centred at the retained size
   ($s_0^{\rm ret}$, W2's $r$), which is what its proof gives (A0i l.775). If W2 states it with the population size, my
   Step 3 stays true (the two sets are then equal) but the sentence "the bad set of display … " and l.25–27 need one word
   changed.
3. *`lem:B-des`(iv).* A1 and Cor 2G call it "(iv)′"; A0e letters it (iv). I cite (iv). W3 keeps an alias.
4. *$C_X$ does not depend on $\bar s$:* checked in A0i l.411–419 ($C_{X,2}$ and $C_{X,8}$ carry $\bar s$; $C_X$ is built
   from $C_{X,3}$, $C_{X,5}$, $C_{X,7}$). $M_X$ and $n_X$ are nondecreasing in $\bar s$ (through $(A+1)\bar s$,
   $C_{X,8}$; through $2\bar s$, $e^{\bar s}$, $C_{X,2}$ in $\eta_2$).
5. *`T1s:density` is a numbered proposition*, not a bare paragraph: three lines of statement plus a three-line proof.
   Say if a paragraph is wanted instead.
6. *Corollary 2(i), item 1* keeps the source's wording "the two fitted values are the same projection of $y$". It
   uses finite second moments of $y$ and $x_{\Cc}$, which A9′ presupposes (`A3:R`(o) says so explicitly). Not changed.
7. Nothing in the source of this unit was found wrong.

## (f) Commentary: what moves, what is deleted (HQ ruling 7)

**Proposition C (`A1:prop:C`, A1 l.548–680): deleted; `prop:B-A5` (`B_assumptions.tex` l.88–159) supplies all of it.**
Checked item by item:
- (i) hypotheses and the violation of A5: `prop:B-A5`(i); the set $T=\{1,2\}$ at $c=2$ is in its proof (l.115–117).
- (ii) the two-sided bound on $\Pi(\lvert S\rvert=k\mid D_n)$: `prop:B-A5`(ii), the same display.
- (ii′) the simpler form: the conclusion ("exact order $n^{-1/2}$ in probability") is the second sentence of
  `prop:B-A5`(iii); the chain on $\{2U_n\le\sqrt n\}$ is in its proof (l.145–147). The proof writes
  $\Pi(\lvert S\rvert=k)\le\Pi(\lvert S\rvert\ge1)$ without the middle term $\Pi(\lvert S\rvert\ge k)$ of A1, which lies between the two by
  monotonicity. So (ii′) is supplied, as a statement in (iii) and a display in the proof, not as a separate item.
- (iii) and (iv): `prop:B-A5`(iii), (iv); (iv) there also covers every sparse representation of the law.
- A1's (ii) defines $\nu=0.01+n/2$ in the statement; `prop:B-A5` uses the $\nu$ that `B_assumptions.tex` defines at
  l.18 (display `eq:B-closed`: $\nu=a_0+\tfrac n2$, $a_0=b_0=0.01$). The same number.
- Not compared: A1's closing paragraph "Reading, and what is not claimed" (l.665–680) against the paragraph that
  follows `prop:B-A5` (l.161 on). It is commentary on commentary; whoever deletes A1's copy should read both once.

**Proposition S: moves to Appendix B unchanged, with the qualifier $s\ge1$.** Source lines to move, all in
`A1_thm1.tex`:
- l.457 (heading, label `A1:sec:slack`) and l.459 (the sentence "This section and the next …": reword for one section);
- l.461–466, "The values of the constants" (its two references `A1:eq:consts` and `A1:lem:dep` become
  `A1:eq:consts` and Section `A1:sec:const`);
- l.468–494, Lemma `A1:lem:super` with its proof;
- l.496–544, Proposition `A1:prop:S` with its proof (it starts "Fix $s\ge1$");
- l.546, the closing sentence on the ratio 132 against 2.
Pointer needed in `B2_result_remarks.tex` l.21–23: after "satisfy $C_1\ge2c_H$" add
"(Proposition~\ref{A1:prop:S})".

## (g) References from other files to the present §A.2 and A0f, with their fate

**By label** (grep over `Manuscript/jrssb_draft/**/*.tex`):

| Label | Referenced at | Fate |
|---|---|---|
| `app:thm1` | `sections/04_main_results.tex` l.41, 232; `A3_thm3.tex` l.10, 119, 663; `A5_cor3.tex` l.15 | kept |
| any `A1:…` | no reference outside `A1_thm1.tex` | kept or dropped as in (d) |
| `thm:th-dist` | `A0_preliminaries.tex` l.22, 26, 29, 32; `A0a_setting.tex` l.12; `A0b_notation.tex` l.70, 99, 128, 176; `A0c_tools.tex` l.289; `A0d_cited.tex` l.3, 5, 12; `A0e_design.tex` l.14 | redirect to `T1s:density` (or to `thm:dist` where the sentence means the theorem), or removed with a road map |
| `thm:th-dist` | `A0a_setting.tex` l.75 (its definition), l.219; `A0f_proof_D.tex` (9 places); `A0h_proof_M.tex` l.17, 505, 541, 542 | removed with the host (A0f; A0h and A0a l.161–245 by tonight's ruling; the statement A0a l.75–90 is replaced by `T1s:density`) |
| `sec:B-proof-D` | `A0_preliminaries.tex` l.28; `A0a_setting.tex` l.13, 87; `A0b_notation.tex` l.70, 95 (twice), 122, 128; `A0d_cited.tex` l.13 | redirect to `A1:sec:proof` |
| `eq:B-D-constants` | `A0b_notation.tex` l.70, 127 | redirect to `A1:eq:consts` |
| `lem:B-D-exc` | only `A0f_proof_D.tex` and `A1_thm1.tex` | dropped; content in Step 5; the null fact is `T1s:null` |
| `prop:B-D-explicit` | only `A0f_proof_D.tex` | dropped (it is the proof of Section `A1:sec:proof`) |
| `rem:B-D-as` | none | dropped (duplicate of the almost-sure paragraph) |

**By prose.**

| Where | What it cites | Fate |
|---|---|---|
| `A4_cor2g_part2.tex` l.509 | "the reduction of the proof of Theorem 1, Step 1" | valid: Step 1 is the scale reduction (l.99–116) |
| `A4_cor2g_part2.tex` l.514 | "the design events of the proof of Theorem 1, at the level 1" | valid: Step 4, $\mathcal E^+_{\rm des}(q_n(M))$ through `lem:B-des` |
| `A4_cor2g_part2.tex` l.82–86, 97–100 | $M_0$, $c_H^{\rm ref}$, $n_0^{\rm ref}(M)$, "Theorem 1 in its explicit-constant form" | valid: `A1:eq:consts` and the threshold display, same names and values; the size clause and $C_1=33/C_\star^2$ are kept |
| `A3_thm3.tex` l.659–667 | "its first two steps are (o) and (a)–(d) of Lemma `A3:R`" | valid: items 1 and 2(a)–(d) of Section `A1:sec:cor` |
| `A5_cor3.tex` l.529–530 (`\todo`) | the response is non-constant almost surely under A9′ | redirect to display `T1s:null`, applied to the candidate problem, which satisfies A1 (item 2(a)) |
| `B_assumptions.tex` l.31 | "the design event of the proof of Theorem 1" | valid (Step 4) |
| `B_assumptions.tex` l.42–43 | "the constants are maxima over $k\le s$" | valid: l.55–61 state the maxima and that they are the values at $\bar s=s$ |
| `B2_result_remarks.tex` l.13–20, 24–26 | threshold; the two parts separately; uniqueness of $s_0$ | valid: Section `A1:sec:const`; `T1s:density`; `A1:lem:uniq` |
| `B2_result_remarks.tex` l.21–23 | the necessity of a slack of order $M$ | needs the pointer to `A1:prop:S` at its new place (§f) |
| Working proofs (COR2G.md, COR3.md, THM3.md) | pinned [PD], [D12], THM1.md lines | archival citations, unchanged; paper counterparts: [PD] D-3.1(b) ↔ `T1s:null`; THM1.md C.7 ↔ Section `A1:sec:cor`; [D] Theorem D.1 ↔ `T1s:density` |
