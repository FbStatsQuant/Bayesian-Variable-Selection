# T1_thm1.tex — notes (writer F2, 2026-12-08 night; final pass)

Unit: the one proof of Theorem 1, notes 3, 5, 8, Corollary 2(i). File `T1_thm1.tex`, **224 lines** (222 when checked; first delivery:
278). Sources: `A1_thm1.tex` l.1–453 (453 lines), `A0f_proof_D.tex` (216 lines), the statement at `A0a_setting.tex`
l.75–90 (16 lines): 685 lines. The commentary `A1_thm1.tex` l.455–680 (226 lines) is not in the unit (§f).
**Notation: that of `A1_thm1.tex`** (HQ's final ruling). Constants: every value kept, tex baseline (D0). Compile result:
see the end of this file.

Aligned with the other units as they stand tonight: `prop:B-contract` in `T1_contraction.tex` (unit noise,
$t\le\sqrt n$, all five constants named in the statement with $M_{\rm ct}=M_X$, $n_{\rm ct}=n_X$, display centred at
the population size, the retained size $r$ only in its proof); `lem:B-des` and `lem:B-window` in `T1_design.tex`
(items (P), (P$^+$), (i)–(v), (DG), (ND), (W); (iv) "also cited as (iv)′").

## (a) Old ↔ new correspondence

Kinds: TANGENT, DUPLICATE, INLINE, BOOKKEEPING, WRITING, UNCHANGED. "A1" = `A1_thm1.tex`, "A0f" = `A0f_proof_D.tex`.

| Step or item | Old (file: lines) | New (`T1_thm1.tex` lines) | Kind | Why the mathematics is unchanged |
|---|---|---|---|---|
| Opening | A1: 9–19; A0f: 5–9 | 8–12 | WRITING | Road map only. The `\todo` of A1 l.18 goes: the complements now carry labels |
| Conventions: defined posterior, failure convention, $B_n$, $\mathfrak F_n$, outer probability | A1: 23–27, 37–44; A0f: 47–51 | 17–28 | UNCHANGED / WRITING | Same definitions, same convention (posterior probability read as 1 without a defined posterior), same reading of display (1) as $P^*(\mathfrak F_n)\le n^{-c_HM}$ |
| Response-scale coordinates $(S,\theta,v)$ | A1: 28–31 | — | TANGENT | Needed only by the restated items (I-4)(b)–(e). The proof cites `prop:B-contract`, whose display is in the original units |
| Two supports | A1: 32–36, 198–220 (`A1:lem:support`, display C.4) | 29–31 (convention), 103–104 (the one sentence) | INLINE | The display of `prop:B-contract` is centred at the population size $s_0$ (A0d l.136), so $B_n$ **is** its bad set. The passage from the retained size ($\lvert S\rvert>s_0+x\Rightarrow\lvert S\rvert>s_0^{\rm ret}+x$) is made inside the proposition's proof (`T1_contraction.tex` l.128–129); the sentence here records it. The support lemma is not needed |
| Names of the events | A1: (I-4)(a)–(d), l.98–112; A0f: 65–79 | 32–34 | BOOKKEEPING | The four events are defined in `prop:B-contract`; here only their names |
| "Results used" (I-1)–(I-7) | A1: 47–150 | — | DUPLICATE | Restatements of `lem:B-scale`, `lem:B-window`, `prop:B-conc`/`lem:B-des`, `prop:B-contract` with its lemmas, `lem:B-D-exc`. Each is cited by label and letter where used. `\todo` l.119: see (e) |
| Reading conventions (R-a)–(R-d) | A0f: 11–26 | 44–51 (R-b, R-c in one sentence); Step 1 (R-d) | TANGENT | (R-b), (R-c): the maxima over $k\le s$ are the values at $\bar s=s$, and raising $M_{\rm ct}$, $n_{\rm ct}$ only restricts the range. (R-a) is the wording of the proposition ("every law of this form at that $n$") |
| Constants $c_\star$, $C_\star$, $C'_\star$, $M_{0\star}$, $n_{0\star}$ | A0f: 28–32; A1: 154–162 | 39–51 | BOOKKEEPING | Same values: $c_\star=\frac12$, $C'_\star=33$, $C_\star=\max_kC^{(k)}=(C_X^2+C_X/2+1+C_T)^{1/2}$ ($C_X$ has no $\bar s$), $M_{0\star}=\max_kM_X(k)=M_X(s)$, $n_{0\star}=\max_kn_X(k)=n_X(s)$ |
| Boxed $c_H$, $M_0$, $C_1$; $n_0^{\rm A}$, $n_0(M)$; $n_B$, $n_R$, $n_M$ | A0f: 33–45; A1: 163–173 | 52–62 | UNCHANGED | Same formulas, same components. $n_B$ and $n_M$ are cited (`lem:B-des`(P), `lem:B-window`(b)); $n_R$ is defined here, as before |
| Dependence | A1: 175–188 (`A1:lem:dep`); A0f: 31, 36, 44–45 | 64–68 | INLINE | Same statement, same argument |
| Arithmetic | A1: 190–196 | 70–74 | UNCHANGED | |
| `A1:lem:joint` | A1: 222–256 | 120–121 (cited property of the good event) | DUPLICATE | It re-proves the good-event clause of `prop:B-contract` (A0d l.151–152; A0i l.773–796): size $32\to33$, sparsity of the difference, distance |
| Step 0 | A0f: 141–144; A1: 264–266 | 81–83 | DUPLICATE | Same facts |
| Step 1 (scale) | A0f: 145–152; A1: 268–279 | 85–93 | DUPLICATE, WRITING | Same application of `lem:B-scale`(d), (f), (e) at $(\alpha^*,\sigma_*)$ to the joint event, by the complement as in A1; the displayed identity of A1 is now a sentence |
| Step 2 (level) | A0f: 153–155; A1: 281–283 | 95–99 | DUPLICATE | Same three checks |
| Step 3 (event) | A0f: 156–166; A1: 285–291 | 101–104 | DUPLICATE | Both clauses kept. $B_n$ equals the set of the display at the constants of the theorem, so the separate name $\mathrm{Bad}_t$ is not needed |
| Step 4 (design event) | A0f: 167–177; A1: 293–312, (I-6) | 106–116 | DUPLICATE | Same hypotheses of `lem:B-des`, same bound $5n^Ae^{-c_2n/L^4}$, same conclusion $\mathcal E^+\subseteq G_t$. A1's four bullets re-derive (iv) and (v) of `lem:B-des`; they are cited |
| `lem:B-D-exc`(a) | A0f: 84–85, 99 | 113, 140–143 | INLINE | It is `lem:B-des`(i) |
| `lem:B-D-exc`(b): constant response null | A0f: 86, 100–103; A1: (I-5)(b) | 121–128, display `T1s:null` (l.122) | INLINE | Same proof, word for word |
| `lem:B-D-exc`(c), (c1)–(c3); larger convention | A0f: 47–63, 87–95, 104–128; A1: 324–333 | 118–121, 130–143 | INLINE | (c2) is the inclusion (l.130–133), (c3) the union bound $e^{-t}+2e^{-t}+2e^{-t/2}$ with the design failure counted once (l.134–138), (c1) the sentence on $\pret<p$ (l.140–143). The object $F_n^+$ is gone; its content stays |
| Step 5: ($\alpha$), ($\beta$), conclusion | A0f: 178–206; A1: 314–354 | 118–150 | DUPLICATE | Same inclusion, same union bound in the same order, same two numerical inequalities |
| Uniformity remark; table of assumptions | A1: 356–376; A0f: 204–206 | — | TANGENT | Not claimed in the statement; the table repeats the steps |
| Note 3 and Proposition th-dist | A1: 380–383; A0a: 75–87 | 154–167 (`T1s:density`) | DUPLICATE | Monotonicity of the posterior in the event; same $c_H$, $M_0$, $n_0(M)$, exceptional set inside $\mathfrak F_n$ |
| Note 5 (`A1:lem:uniq`) | A1: 385–410 | 169–189 | WRITING | Same statement and proof |
| Note 8 (almost sure) | A1: 412–423; A0f: 209–216 (`rem:B-D-as`) | 191–197 | DUPLICATE | Same Borel–Cantelli step, on the events of Step 5 that contain $\mathfrak F_n$ |
| Corollary 2(i) | A1: 425–453 | 199–224 | WRITING | Items 1 and 2(a)–(d) kept as numbered items (they are (o), (a)–(d) of `A3:R`); old items 3–4 are item 3. No citation of `lem:B-red`. `\todo` l.452 goes |

## (b) Lines before and after; what is irreducible

| Item | Before | After |
|---|---|---|
| Header, opening, conventions | 45 (A1) + 22 (A0f l.5–9, 47–63) | 35 |
| "Results used" | 104 | 0 |
| Constants, dependence, arithmetic | 45 (A1) + 18 + 16 (A0f, with R-a–R-d) | 38 |
| Support lemma, joint lemma | 23 + 35 | 0 (one sentence in Step 3, one clause in Step 5) |
| `lem:B-D-exc` and its setting | 65 (A0f l.65–129) | inside Step 5 |
| Steps 0–5 | 97 (A1) + 69 (A0f l.139–207) | 75 |
| Remark, table | 21 | 0 |
| Notes 3, 5, 8 | 44 (A1) + 16 (A0a) + 8 (A0f) | 46 |
| Corollary 2(i) | 31 | 26 |
| **Total** | **685** | **224** (counted with blank lines and headings; 222 when checked) |

**Why 222 and not the plan's 110–130.** The plan's figure (mine, in `F2_routes.md`) assumed four things that the
rulings changed:
- Step 5 by the display alone (≈ 10 lines). HQ ruled that all of `lem:B-D-exc` is carried: the null constant
  response with its proof and label, the good event, the inclusion, partial retention, the three-term bound. Step 5 is
  33 lines; Steps 0–5 are 75 (32 and 72 when checked).
- Note 3 as three lines of text. It is now a labelled statement that replaces Proposition th-dist (15 lines with
  its proof).
- Note 5 as an 11-line paragraph. The lemma keeps its label and its full statement and proof (21 lines).
- Corollary 2(i) in 10 lines by citing the candidate lemma. It is self-contained, with (a)–(d) and the
  measurable-preimage sentence (26 lines).
The constants section (38 lines) carries every threshold, the sentence on the maxima, the dependence statement and the
arithmetic; blank lines, headings and the header comment are about 30 lines.

**What is irreducible under the rulings:** about 200 of the 222 lines. What could still go, if the lead wants it:
merge the arithmetic display into Step 3 (−4); state note 3 as a paragraph without a displayed statement (−6, but then
`T1s:density` is not a numbered item); drop the sentence after `A1:lem:uniq` (−2); drop the opening road map (−5).
I did not cut further inside Steps 1, 4, 5: each remaining sentence there is a hypothesis check or one of the items HQ
listed as "do not drop".

## (c) Removed, with the reason

- (I-1)–(I-7), cross-checks (c2), (c3), "Cross-check" sentences: restatements.
- `A1:lem:support`, `A1:lem:joint`, `A1:lem:dep`, `lem:B-D-exc`, `prop:B-D-explicit` as separate statements: inlined
  (single use) or duplicates of `prop:B-contract`.
- A0f's larger failure convention and A1's $F_n^+$: the proof uses the theorem's own convention; partial retention is
  charged to $\mathcal E^{+c}$ in one sentence (l.140–143).
- The set $\mathrm{Bad}_t$ as a separate name: it equals $B_n$ once the display is centred at $s_0$.
- The response-scale bullet, the uniformity remark, the where-used table, (R-a): tangents.
- In Step 4, A1's clause "$s_0\le K$ because $n\ge2s$": not one of the four conditions of $G_t$; the fixed-design lemma
  derives it from $n\ge n_X\ge2\bar s$ (A0i l.465).
- Restated definitions of $n_B$ and $n_M$ (cited instead).
- Three `\todo`s (A1 l.18, 119, 452).

## (d) Labels and symbols

- **Kept:** `app:thm1`, `A1:sec:conv`, `A1:sec:const`, `A1:eq:consts`, `A1:eq:arith`, `A1:sec:proof`, `A1:sec:compl`,
  `A1:lem:uniq`, `A1:sec:cor`.
- **Created:** `T1s:null` (an equation: $P^*(\mathcal N)=0$; cite as a display), `T1s:density` (a numbered
  proposition, so that "Proposition~\ref{…}" reads correctly in a redirect).
- **Dropped:** `A1:sec:inputs`, `A1:eq:C2`, `A1:lem:dep`, `A1:sec:support`, `A1:lem:support`, `A1:eq:C4`,
  `A1:sec:joint`, `A1:lem:joint`, `A1:eq:C5`; from A0f: `sec:B-proof-D`, `eq:B-D-constants`, `lem:B-D-exc`,
  `prop:B-D-explicit`, `rem:B-D-as`; from A0a: `thm:th-dist`. (If the redirect pass prefers aliases to edits,
  `sec:B-proof-D` can be added next to `A1:sec:proof` and `eq:B-D-constants` next to `A1:eq:consts`; I did not add them.)
- **Not in this unit:** `A1:sec:slack`, `A1:lem:super`, `A1:prop:S` (move to Appendix B, §f); `A1:sec:A5`,
  `A1:prop:C` (deleted; `prop:B-A5` stands, §f).

**Symbol table for the dictionary: §A.1's name ↔ the name used here (A1's notation).**

| §A.1 (`A0b`, `A0d`, `A0f`, the other four units) | Here |
|---|---|
| $\P^*$ | $P^*$ (`\Ps`) |
| $p_{\mathrm{ret}}$ | $p_{\rm ret}$ (`\pret`; same symbol) |
| $\Xr$, $\yr$ | $X^{\mathrm r}$, $y^{\mathrm r}$ (same symbols); the generic response is $y$ |
| $\Dn$ | $D_n$ |
| proof domain $\mathcal P_n$; "outside $\mathcal P_n$" | "has a defined posterior"; "has no defined posterior" |
| $\mathcal E^{\rm const}$ | $\mathcal N$ |
| $\mathcal E^M_{\rm des}$ ($=\mathcal E^+_{\rm des}(q_n(M))$) | $\mathcal E^+$ (the name $\mathcal E^+_{\rm des}(q)$ is kept in its definition) |
| $\mathcal E^{\rm if}_t$, $\mathcal E^{\rm tr}_t$, $\mathcal E^{\rm int}_t$, $\mathcal E^{\rm post}_t$, $\mathcal E^{\rm good}_t$ | $G_t$, $\mathcal T_{1,t}$, $\mathcal I_t$, $\mathcal H_t$, $\mathcal G$ |
| $\mathcal F_n$ (A0f; larger convention) | $\mathfrak F_n$ (`\AoneF`; the theorem's convention, a smaller set) |
| $\bar n_0$ | $n_0^{\rm A}$ |
| $\sz$, $\Sz$ (population) | $s_0$, $S_0$ |
| $r$ (retained size, `T1_contraction.tex`) | $s_0^{\rm ret}$ |
| $q_n(M)$ written out | $q_n(M)$ throughout (the shorthand $q_n:=q_n(M)$ was dropped; CHECK_F2_translit F2) |
| $\mathrm{Bad}_t$ | not used ($=B_n$ at the theorem's constants) |

Unchanged in both notations (Cor 2G reads them): $\mathcal E_0$, $\mathcal E_1$, $\mathcal E_2(q)$,
$\mathcal E^+_{\rm des}(q)$, $g_0$, $c_D$, $M_E$, $M_C$, the item name (DG), $c_\star$, $C_\star$, $C'_\star$, $M_{0\star}$,
$n_{0\star}$, $c_H$, $M_0$, $C_1$, $n_0(M)$, $n_B$, $n_R$, $n_M$, $C_q$, $c_1$, $c_2$.

Three letters differ from A1's own text, to remove clashes or to match the cited statements: the Borel set of
`lem:B-scale`(d) is $\mathsf E$ (A1 wrote $B$, next to $B_n$); the constants of the interfaces are
$\mathsf B,\mathsf B'$ (A1 wrote $M,M'$, next to the level $M$); the scale pair is $(a_\circ,\sigma_\circ)$ as in the
lemma. A1's $C^{(k)}$, $M_0^{(k)}$, $n_0^{(k)}$ are the proposition's $C_{\rm ct}$, $M_{\rm ct}$, $n_{\rm ct}$ at $s_0=k$.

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
- A1 l.32–36 says that in `prop:B-contract` "$s_0$ means $s_0^{\rm ret}$". For the display this is not what A0d l.125,
  136 state (there $\sz=\lvert\supp\bstar\rvert$); the lead's ruling follows A0d. The new text says so (l.29–31).
The new text restates none of these, so nothing remains to check there.

**Dependencies on the other units (all resolved tonight).**
1. `prop:B-contract` names $M_{\rm ct}=M_X$ and $n_{\rm ct}=n_X$ in its statement (`T1_contraction.tex` l.56–59). My
   l.42–51 rely on this.
2. Its display is centred at the population size (`T1_contraction.tex` l.63); Step 3 uses this.
3. `lem:B-des`(iv) carries the alias "(iv)′" (`T1_design.tex` l.293). I cite (iv).
4. `T1_contraction.tex` l.56–57 takes the constants of `lem:B-aux-core` "at $\bar s=\sz$". My constants are those at
   sparsity $s$; l.44–50 say why they serve for every $s_0\le s$. Nothing in W2's unit needs to change for this.

**Checked for my own sentence on the maxima.** $C_X$ does not depend on $\bar s$ (A0i l.411–419: only $C_{X,2}$ and
$C_{X,8}$ carry $\bar s$; $C_X$ is built from $C_{X,3}$, $C_{X,5}$, $C_{X,7}$). $M_X$ and $n_X$ are nondecreasing in
$\bar s$ (through $(A+1)\bar s$ and $C_{X,8}$; through $2\bar s$, $e^{\bar s}$ and $C_{X,2}$ in $\eta_2$).

**Remaining doubts.**
- `T1s:density` is a numbered proposition, not a bare three-line paragraph. Say if a paragraph is wanted.
- Corollary 2(i), item 1 keeps the source's wording "the two fitted values are the same projection of $y$". It uses
  finite second moments of $y$ and $x_{\Cc}$, which A9′ presupposes (`A3:R`(o) says so). Not changed.
- Nothing in the source of this unit was found wrong, apart from the A1 l.32–36 wording noted above.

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
  follows `prop:B-A5` (l.161 on). Whoever deletes A1's copy should read both once.

**Proposition S: moves to Appendix B unchanged, with the qualifier $s\ge1$.** Source lines, all in `A1_thm1.tex`
(the file `T1_moved_to_appB.tex` in this folder is another writer's; I did not check it against this list):
- l.457 (heading, label `A1:sec:slack`) and l.459 (the sentence "This section and the next …": reword for one section);
- l.461–466, "The values of the constants" (its references `A1:eq:consts` and `A1:lem:dep` become `A1:eq:consts` and
  Section `A1:sec:const`);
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
| `A4_cor2g_part2.tex` l.509 | "the reduction of the proof of Theorem 1, Step 1" | valid: Step 1 is the scale reduction (l.85–93) |
| `A4_cor2g_part2.tex` l.514 | "the design events of the proof of Theorem 1, at the level 1" | valid: Step 4, $\mathcal E^+_{\rm des}(q_n(M))$ through `lem:B-des` |
| `A4_cor2g_part2.tex` l.82–86, 97–100 | $M_0$, $c_H^{\rm ref}$, $n_0^{\rm ref}(M)$, "Theorem 1 in its explicit-constant form" | valid: `A1:eq:consts` and the threshold display, same names and values; the size clause, its centre $s_0$ and $C_1=33/C_\star^2$ are kept |
| `A3_thm3.tex` l.659–667 | "its first two steps are (o) and (a)–(d) of Lemma `A3:R`" | valid: items 1 and 2(a)–(d) of Section `A1:sec:cor` |
| `A5_cor3.tex` l.529–530 (`\todo`) | the response is non-constant almost surely under A9′ | redirect to display `T1s:null`, applied to the candidate problem, which satisfies A1 (item 2(a)) |
| `B_assumptions.tex` l.31 | "the design event of the proof of Theorem 1" | valid (Step 4) |
| `B_assumptions.tex` l.42–43 | "the constants are maxima over $k\le s$" | valid: l.44–46 say so, and that they are the values at $\bar s=s$ |
| `B2_result_remarks.tex` l.13–20, 24–26 | threshold; the two parts separately; uniqueness of $s_0$ | valid: Section `A1:sec:const`; `T1s:density`; `A1:lem:uniq` |
| `B2_result_remarks.tex` l.21–23 | the necessity of a slack of order $M$ | needs the pointer to `A1:prop:S` at its new place (§f) |
| Working proofs (COR2G.md, COR3.md, THM3.md) | pinned [PD], [D12], THM1.md lines | archival citations, unchanged; paper counterparts: [PD] D-3.1(b) ↔ `T1s:null`; THM1.md C.7 ↔ Section `A1:sec:cor`; [D] Theorem D.1 ↔ `T1s:density` |

## Compile

`python Theory_work/Dept/short/t1/tex/measure.py Theory_work/Dept/short/t1/tex/T1_thm1.tex`, final file (222 lines):
**4 pages, 0 errors**, 43 undefined references, all to labels outside the unit. (Measured on the delivered file; the
fixes of 2026-12-09 added two lines and were not re-measured here.) (First delivery, 278 lines: 5 pages.)

## Changes after the checks (2026-12-09)

Fixes applied to `T1_thm1.tex` by the lead (pairs: `tex/fixes_cpb.py`; `git diff c0c60397 298f244f`). Line numbers are those of the
file as it stands now (224 lines; 222 when checked). Every line reference of sections (a), (b), (c), (e) above, including those
into `T1_contraction.tex` and `T1_design.tex`, was re-derived from the files on 2026-12-09; the three source ranges of
rows "Note 3", "Note 8" and "Corollary 2(i)" were corrected from the frozen `A1_thm1.tex` and `A0a_setting.tex` (Astra CP-B
finding 9).

| Line (now) | What changed | Source of the fix |
|---|---|---|
| 79, 82, 106–108, 114–115 | $q_n$ is written $q_n(M)$ in seven places (l.79 now reads "the window is $q_n(M)$ throughout"; the shorthand $q_n:=q_n(M)$ is gone), as in the design unit | CHECK_F2_translit F2 |
| 87 | Step 1: "on a data set with a defined posterior $B_n$ has the same posterior probability …" | Astra minor 6 |
| 96–99 | Step 2: "By A1–A3 the unit-noise law is of the form of Proposition `prop:B-contract` (i.i.d. rows, normal noise independent of the design, $p\le n^A$), with $s_0\le s$. So the proposition applies at $(n,t)$ …" (two lines added) | CHECK_F3 B2-F1 (required) |
| 140–141 | Step 5: "(on $\mathcal E_1$ every column has positive sample variance, so it is retained)" replaces the reference to Lemma `lem:B-des`(i) for $\{\pret<p\}\subseteq\mathcal E_1^c$ (one line added) | Astra minor 6 |
| 157–160 | `T1s:density`: the two displays are set in one `align*` on two lines (was one `\[ … \]` line, 55.67 pt overfull); same statement (one line fewer) | Astra major 4 |
| 179–183 | `A1:lem:uniq`: "If $T\ne\emptyset$, then with $w_j:=\sd(x_j)\delta_j$, …, which forces $w=0$ …": the eigenvalue of $\Corr(x_T)$ is taken only for nonempty $T$ | Astra minor 8 |

Net effect: 224 lines (was 222): +2 at l.96, +1 at l.140, −1 at l.157.
