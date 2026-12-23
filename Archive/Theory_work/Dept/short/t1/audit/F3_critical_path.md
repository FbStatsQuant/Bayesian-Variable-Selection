# F3: critical path of Theorem 1 + Corollary 2(i)

Agent F3 (Fable 5.2), 2026-12-08. Sources read in full: `A1_thm1.tex`, `A0_preliminaries.tex`, `A0a`–`A0g`, `A0i`
lines 1–814; `A0h` and `A0i` 815–1109 read for structure and for Lemma `lem:B-red`. Labels come from the mathematics.
A reference scan of every other section (my own script) was used only for the consumer lists. `U_usage.tsv` appeared
when I had finished; I compared the classes (end of §3). Full item table: `F3_items.tsv` (97 rows, every line of the
11 files covered once). Pages are measured from `main.pdf` (heading positions), per file.

Under the owner rule (TEAM_BRIEF §9) everything below keeps the present proof. Changes of an event or of an argument
are in §8 only.

## 0. Three facts that decide the labels

1. **§A.3 (Theorem 2) and §A.4 (Theorem 3) never cite §A.1.** `A2_thm2.tex` has no `\ref` to any §A.1 label and says
   "Every lemma is proved here"; `A3_thm3.tex` cites only `lem:B-post` and `app:thm1`. `A_proofs.tex` says each
   `A?_*.tex` is self-contained. Apart from that one citation, only §A.2 (Theorem 1), §A.5 (Cor 2G) and §A.6 (Cor 3)
   cite §A.1; §A.7 and §A.8 (Theorems 4, 5) do not.
2. **So §A.1 is the previous paper's appendix, kept whole.** It states and proves the older Propositions
   (`thm:th-dist`, `thm:th-select`, `cor:th-fixed`, `thm:th-mis`, `cor:th-many`). Each is proved a second time, in its
   new form, in §A.2, §A.3, §A.4. No file outside §A.1 cites any of the five.
3. **SHARED in the charter's sense (both theorems need the item) is empty.** What exists instead is *twins*: a fact
   that Theorem 1 takes from §A.1 and that §A.3 proves again for itself (closed form, invariance, determinant bounds,
   prior weights, sub-Gaussian facts, $\mathcal E_1$, $\mathcal E_2$). I mark these "twin" and count them.

Labels used: **ON-T1** (on the path to display (1) or (2)); **ON-T1 (signed note)** (notes 3, 5, 8: signed, but no step
of (1) rests on them); **LATER** (only Cor 2G, Cor 3 or Thm 3 cites it); **OFF (T2 duplicate)** (older selection
material, re-proved in §A.3); **OFF**.

## 1. The path graph

```mermaid
flowchart TD
  A1a["A1: i.i.d. rows"] --> DES
  A3["A3"] --> DES
  A4["A4 on q-sparse w"] --> DES
  A5["A5 on sets of at most q predictors"] --> DES
  A6["A6"] --> DES
  A2["A2"] --> DES
  SUBG["N8 sub-Gaussian facts"] --> DES
  WIN["N5 window"] --> DES
  DES["N7, N9, N10 design event: probability, retained columns, Gram floor, (E), (C), (ND)"]
  ALG["N2 posterior algebra, N11 auxiliary lemmas"] --> CORE
  A1b["A1: normal noise independent of x"] --> CORE
  A1b --> SCALE
  A1b --> COND
  FD["N6 fixed-design conditions, cutoff m_n(t)"] --> CORE
  CORE["N12 fixed-design core: bad set of three parts"]
  CORE --> COND["N14 conditioning on the design, Fubini, events tr, int, post"]
  DES --> COND
  TR["N13 transfer from the sample to the population"] --> JOINT
  HELL["N4 Hellinger bound, in-sample identity"] --> JOINT
  COND --> JOINT["N17, N18 joint bound on the good event, size clause kept"]
  SCALE["N3 scale reduction to unit noise"] --> COLLECT
  JOINT --> COLLECT["N16, N19 constants, level t, one union bound"]
  NULL["N15 constant response has probability 0"] --> COLLECT
  COLLECT --> D1["display (1)"]
  D1 --> COR["N20 candidate problem: A9 prime and A10 give A1 and A2"]
  COR --> D2["display (2)"]
```

Lengths are tex lines of the item / lines on the path. Lines per page: 55 in §A.2, 58–63 in §A.1.

| Node | Label, file:lines | Lines (on path) | What the successors consume | Assumptions entering |
|---|---|---|---|---|
| N1 notation | A1:1–46 (`A1:sec:conv`); A0b:1–16, 143–171; A0d:18–25; A0i:1–17 | 116 (55) | $\vartheta^*=D_x\beta^*$, $\mu=CX^{\rm r}\beta^*$, the three scales of a draw, "defined posterior", $B_n$, $\mathfrak F_n$, fixed design and $\Pi_{X,\vartheta^*,e}$ | – |
| N2 algebra | `lem:B-score` A0c:35–126 | 92 (66) | (a) closed form; (b) $1\le D_S\le(n+1)^{|S|}$, $D_S=\prod\upsilon_n(\lambda_l)$; (d) $D_{S\cup j}/D_S\ge\upsilon_n(\lambda_{\min})$; (e) invariance; (f) first identity only; (g), (h) conditional posterior. Not (c), not the two bounds of (f) | – |
| N3 scale | `lem:B-scale` A0c:127–211 | 85 (77) | (d)+(f): equality of posterior events, at $(a_\circ,\sigma_\circ)=(\alpha^*,\sigma_*)$, $\mathsf E=[0,\epsilon_n]$, $\mathcal S=\{|S|\le s_0+C_1M\}$; (e): A1–A6 keep their constants. (a)–(c) only as steps to (d) | A1 (normal noise), A6 (ratio invariant) |
| N4 Hellinger | `lem:B-hell` A0c:212–291 | 80 (72) | (a) at $f^\dagger=f^*$, $\sigma_\dagger=1$ only; (b) in-sample identity | A1 (model equation, in (b)) |
| N5 window | `lem:B-window` A0c:292–315 | 24 (20) | (a) at $c=C_qM+1$; (b) $n_M$ | A4, A5 (onset $n_{C_qM+1}$) |
| N6 conditions | `def:B-fd`, $m_n(t)$, A0d:48–74 | 27 (14) | (E; $\mathsf B$), (C; $\mathsf B'$), (ND; $c_D,m$), $m_n(t)$. Not (F$_\lambda$), (F$_w$), (BM), $J^{\rm samp}_n$, $m^\sharp_n$ | – |
| N7 events | design events, A0d:75–96 | 22 (21) | $\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_0$, $\mathcal E^+_{\rm des}(q)$, $\hat\Sigma^\zeta$, $\Theta_T$ | A4 (finite positive variances) |
| N8 | `lem:B-aux-subg` A0i:18–48 | 31 (30) | (i)–(iv), all | – |
| N9 design | `prop:B-conc` statement A0d:97–122, proof A0i:203–401 | 26+199 (25+198) | all of (a)–(g), at $q=q_n(M)$ | A1 (i.i.d.), A3 ($\log p\le A\log n$, $n_B$), A4 (probabilities of $\mathcal E_1,\mathcal E_0,\mathcal E_2$), A5 (floor $c_\psi/4$), A6 (energy), A2 ((g), $s_0\le q$) |
| N10 interface | `lem:B-des` A0e:1–89 | 89 (28) | (P$^+$), (i), (iii), (iv), (v)(DG),(ND),(W). It restates N9; new are the union bound of (P$^+$), $s_0\le q'$, the units in (iv), (W) | A2, A3 |
| N11 aux | `lem:B-aux-det` (a),(b); `-chi` (a); `-prior`; `-tail`; `-ridge`; `-mix`, A0i:49–189 | 141 (120) | as listed; not `-det`(c), not `-chi`(b) | – |
| N12 core | `lem:B-aux-core`: constants A0i:408–441, statement 442–456, proof 457–683 | 276 (273) | $\mathsf P_e[\Pi(\mathcal U_t)>e^{-t/2}]\le2e^{-t/2}$ with all three parts of $\mathcal U_t$; at $\kappa_0=\frac12$, $\mathsf B=2\bar\kappa$, $\mathsf B'=16\bar\kappa/c_\psi$, $c_D=g_0/(1+g_0)$, $t=M\log n/C_\star^2$ | A1 (exact Gaussian likelihood), A2 ($s_0\le\bar s$, $n\ge2\bar s$), A3 ($p\le n^A$) |
| N13 transfer | `lem:B-aux-transfer` A0i:684–731 | 48 (47) | at $d=\min\{p,2s_0+\lceil32t/\log n\rceil\}$, $\delta=e^{-t}$, $c=4$ | A1 (i.i.d.) |
| N14 conditioning | `prop:B-contract`: statement A0d:123–159, proof A0i:732–814 | 37+83 (20+54) | at $\sigma_*^2=1$, $\kappa_0=\frac12$: the events $\mathcal E^{\rm tr}_t$, $\mathcal E^{\rm int}_t$, $\mathcal E^{\rm post}_t$ and their probabilities; measurability and Fubini (A0i:744–771); the pointwise bound and $\eta_n^2\le C_Tt/n$ (776–788). Not display (`eq:B-contract`), not the general $\sigma_*^2$, $\kappa_0$, not the constants $c_{\rm ct},\dots,n_{\rm ct}$ | A1 (noise independent of the design; $\sqrt n\bar\varepsilon\sim N(0,1)$) |
| N15 | `lem:B-D-exc`(b), A0f:86, 100–103 | 5 (5) | $P^*(y\ \text{constant})=0$ | A1 |
| N16 constants | `A1:sec:const`, `A1:lem:dep`, A1:152–197 | 46 (30) | $c_H=1/(4C_\star^2)$, $M_0$, $C_1=33/C_\star^2$, $n_0(M)$; dependence on $(s,A,c_\psi,\bar\kappa)$ | A2 |
| N17 | `A1:lem:support` A1:198–221 | 24 (8) | $S_0^{\rm ret}\subseteq S_0$, so $\{|S|>s_0+x\}\subseteq\{|S|>s_0^{\rm ret}+x\}$. Not the equality case | – |
| N18 joint | `A1:lem:joint` A1:222–257 | 36 (30) | $B_n\subseteq\mathrm{Bad}_t\subseteq B_X$ on $\mathcal T_{1,t}\cap\mathcal I_t$ | – |
| N19 collect | `A1:sec:proof` Steps 0–5, A1:258–355 | 98 (70) | display (1) | all |
| N20 corollary | `A1:sec:cor` A1:425–455 | 31 (26) | display (2) | A9′ (gives A1; nonsingular $\operatorname{Var}(x_{\mathcal C})$ gives the unique target), A10 (= A2), $|\mathcal C|\le n^A$ (= A3), candidate A4–A6 |
| notes | A1:378–424 | 47 | signed notes 3, 5, 8 | A2, A4, A5 (note 5) |

On the path now: **1,289 lines = 21.1 pp** (17.7 pp in §A.1, 3.4 pp in §A.2), plus 0.9 pp of signed notes.

## 2. Item table (condensed; all 86 items in `F3_items.tsv`)

| File:lines | Item | Lines | Label | On path | Reason |
|---|---|---|---|---|---|
| A0_prel:19–35 | roadmap of §A.1 | 17 | OFF | – | roadmap of the older propositions |
| A0a:1–72 | opening; data and truth; posterior, $f$, $d_H$; sparse sets; exceptional sets | 72 | OFF | – | restates Section 2 and the A4/A5 statements; §A.2 itself says the statements are not reprinted |
| A0a:73–88 | Prop `thm:th-dist` | 16 | OFF | – | Theorem 1 without the size clause = signed note 3 |
| A0a:89–160 | Prop `thm:th-select`, `rem:th-floor`, `rem:th-thresholds`, Prop `cor:th-fixed` | 72 | OFF (T2 dup) | – | older statement of Thm 2 / Cor 1 |
| A0a:161–245 | Prop `thm:th-mis`, Prop `cor:th-many`, comments | 85 | OFF | – | older statements of Thm 3 and Cor 2 |
| A0b:17–142 | notation tables 1–4 | 126 | OFF | – | index; about 60% of the symbols belong to the older propositions |
| A0b:1–16, 143–177 | conventions, coded quantities, proof domain, thresholds | 51 | ON-T1 | 23 | definitions; the rest is a third statement of the $n_c$ convention |
| A0c:1–34 | `lem:B-post` | 34 | LATER (Thm 3, Cor 2G) | – | PIP/HPM/MPM; twin `A2:summaries` |
| A0c:35–126 | `lem:B-score` | 92 | ON-T1, twin | 66 | (c) and the bounds of (f) serve Cor 3 / Cor 2G only |
| A0c:127–211 | `lem:B-scale` | 85 | ON-T1 | 77 | remark and the A7′ clause off |
| A0c:212–291 | `lem:B-hell` | 80 | ON-T1 | 72 | general target needed by Cor 2G, Cor 3 only |
| A0c:292–315 | `lem:B-window` | 24 | ON-T1 | 20 | $M=1$ remark is older Thm 2 |
| A0d:1–17 | intro | 17 | OFF | – | roadmap |
| A0d:18–25, 48–122 | fixed designs, `def:B-fd`, $m_n(t)$, design events, `prop:B-conc` statement | 83 | ON-T1 | 67 | (F$_\lambda$), (F$_w$), (BM), $J^{\rm samp}$ are older Thm 2 |
| A0d:26–47 | `def:B-msharp`, `prop:B-cutoff` | 22 | OFF (T2 dup) | – | twin `A2:weights`(d) |
| A0d:123–159 | `prop:B-contract` statement | 37 | ON-T1 | 20 | general $\sigma_*^2$, $\kappa_0$, display with remainder: unused by §A.2 |
| A0d:160–209 | `prop:B-fd`, `prop:B-fd-exp`, `prop:B-lb` | 50 | OFF (T2 dup) | – | twin `A2:FD`, `A2:ratelb` |
| A0e:1–89 | $M_E,M_C$; `lem:B-des` | 89 | ON-T1 | 28 | restates `prop:B-conc` (61 lines of interface) |
| A0e:90–288 | `lem:B-floor`, two remarks, classes, `lem:B-unif` | 199 | OFF (T2 dup) | – | twin `A2:snr`, `A2:design`, §A.3 Part D |
| A0f:1–216 | proof of Prop `thm:th-dist`: (R-a)–(R-d), constants, `lem:B-D-exc`, `prop:B-D-explicit`, `rem:B-D-as` | 216 | ON-T1 5 lines; rest OFF | 5 | the assembly, proved a first time without the size clause; §A.2 runs it again. Only `lem:B-D-exc`(b) is consumed |
| A0g:1–191 | proofs of `thm:th-select`, `cor:th-fixed`, `prop:B-S-exp` | 191 | OFF (T2 dup) | – | twin §A.3 Part D |
| A0h:1–101, 149–485, 538–561 | older proof of Thm 3 and Cor 2 | 462 | OFF | – | §A.4 is self-contained (`A3:M0`, `A3:F1`, `A3:F2`, `A3:H`, `A3:L`) |
| A0h:102–148 | `lem:B-pop` | 47 | LATER (Cor 3) | – | twin `A3:M0` |
| A0h:486–537 | `lem:B-red` | 52 | LATER (Cor 3: (a)) | – | (a)–(d) are written out again, with the same one-line reasons, in `A1:sec:cor` items 1–2 and in `A3:R` |
| A0h:562–643 | `lem:B-aux-below` | 82 | OFF | – | example for the older Cor 2; App. B cites `A5:SH` instead |
| A0i:18–189 | `lem:B-aux-subg`, `-det`, `-chi`, `-prior`, `-tail`, `-ridge`, `-mix` | 172 | ON-T1, mostly twin | 150 | `-det`(c): Cor 2G; `-chi`(b): older Thm 2 |
| A0i:1–17, 402–407 | intro; roadmap of the proof of `prop:B-contract` | 23 | ON-T1 3 lines; rest OFF | 3 | keeps the list of outside citations |
| A0i:190–202 | proof of `prop:B-cutoff` | 13 | OFF (T2 dup) | – | twin `A2:weights`(d) |
| A0i:203–401 | proof of `prop:B-conc` | 199 | ON-T1; (a),(c),(e) twin | 198 | every part consumed |
| A0i:408–683 | `lem:B-aux-core` with constants | 276 | ON-T1 | 273 | all three parts of the bad set at the consumed generality |
| A0i:684–731 | `lem:B-aux-transfer` | 48 | ON-T1 | 47 | |
| A0i:732–814 | proof of `prop:B-contract` | 83 | ON-T1 | 54 | 773–803 (conclusion and probability bound) are proved again in §A.2; 805–812 general noise variance unused |
| A0i:815–1109 | `lem:B-aux-fd`, proofs of `prop:B-fd`, `-fd-exp`, `-lb` | 295 | OFF (T2 dup) | – | twin `A2:FD` and its lemmas |
| A1:1–46 | intro, conventions | 46 | ON-T1 | 22 | half translates between the notation of §A.1 and of §A.2 |
| A1:47–151 | "Results used" (I-1)–(I-7) | 105 | OFF | – | restatement of nine §A.1 items; (I-5)(c2),(c3) are "cross-checks only"; (I-6) repeats Step 4 |
| A1:152–257 | constants, `A1:lem:dep`, `A1:lem:support`, `A1:lem:joint` | 106 | ON-T1 | 68 | maxima over $k\le s$ are over equal numbers (§4, S9); equality case of the support lemma unused |
| A1:258–355 | proof of Theorem 1, Steps 0–5 | 98 | ON-T1 | 70 | Step 4 verifies again what `lem:B-des` states; $F_n^+$ digression |
| A1:356–377 | uniformity remark; where-used table | 22 | OFF | – | summary |
| A1:378–424 | two parts separately; `A1:lem:uniq`; almost-sure form | 47 | ON-T1 (signed note) | 47 | notes 3, 5, 8 |
| A1:425–455 | Corollary 2(i) | 31 | ON-T1 | 26 | |
| A1:456–547 | values of the constants, `A1:lem:super`, `A1:prop:S` | 92 | OFF | – | notes 4, 6 (commentary); "nothing in the proof above depends on them" |
| A1:548–680 | `A1:prop:C`, reading | 133 | OFF | – | same proposition and proof as `prop:B-A5`, `B_assumptions.tex`:88–159 |

## 3. Totals: on the path vs off the path now

| Block (pp in `main.pdf`) | Lines / pp | ON-T1 | Signed notes | LATER only | OFF (T2 duplicate) | OFF |
|---|---|---|---|---|---|---|
| A.1 intro (`A0_prel`) | 45 / 0.2 | 0 | 0 | 0 | 0 | 45 / 0.2 |
| A.1.1–4 (`A0a`) | 245 / 3.9 | 0 | 0 | 0 | 72 / 1.1 | 173 / 2.7 |
| A.1.5 (`A0b`) | 177 / 3.6 | 23 / 0.5 | 0 | 0 | 0 | 154 / 3.2 |
| A.1.6 (`A0c`) | 315 / 5.0 | 235 / 3.7 | 0 | 60 / 1.0 | 0 | 20 / 0.3 |
| A.1.7 (`A0d`) | 209 / 3.5 | 87 / 1.4 | 0 | 0 | 85 / 1.4 | 37 / 0.6 |
| A.1.8 (`A0e`) | 288 / 5.0 | 28 / 0.5 | 0 | 0 | 199 / 3.4 | 61 / 1.1 |
| A.1.9 (`A0f`) | 216 / 3.6 | 5 / 0.1 | 0 | 0 | 0 | 211 / 3.5 |
| A.1.10 (`A0g`) | 191 / 3.2 | 0 | 0 | 0 | 191 / 3.2 | 0 |
| A.1.11 (`A0h`) | 643 / 10.4 | 0 | 0 | 99 / 1.6 | 0 | 544 / 8.8 |
| A.1.12 (`A0i`) | 1109 / 17.6 | 725 / 11.5 | 0 | 10 / 0.2 | 315 / 5.0 | 59 / 0.9 |
| **§A.1** | **3438 / 55.9** | **1103 / 17.7** | 0 | **169 / 2.7** | **862 / 14.2** | **1304 / 21.3** |
| **§A.2** (`A1`) | **680 / 12.3** | **186 / 3.4** | **47 / 0.9** | 0 | 0 | **447 / 8.1** |
| **Both** | **4118 / 68.3** | **1289 / 21.1** | 47 / 0.9 | 169 / 2.7 | 862 / 14.2 | 1751 / 29.5 |

- 32% of the 68.3 pp is on Theorem 1's path. In §A.2 it is 4.3 pp of 12.3 (notes included).
- ON-T1 only, ON-T2 only, SHARED: by fact 1 of §0, ON-T2 = 0 and SHARED = 0 inside §A.1; all 21.1 pp of ON-T1 are used
  by Theorem 1 alone among the two theorems. Of them **about 310 lines = 4.9 pp have a twin in §A.3** (`lem:B-score`
  66, design events 21, `lem:B-aux-subg` 30, `-det` 28, `-chi` 9, `-prior` 18, `-tail` 18, `prop:B-conc` (a),(c),(e)
  120). The twins take about 230 lines in §A.3 (`A2:slab`–`A2:weights`, `A2:scalar`–`A2:isometry`, `A2:chisq`).
- ON-T1 items that a later result also cites: `lem:B-score`, `lem:B-scale`, `lem:B-hell`, `lem:B-des`,
  `lem:B-aux-det`/`-chi`/`-prior`/`-tail`/`-ridge` (about 5.4 pp of the ON-T1 text). They stay valid (§6).
- Kind of cut among the 1,751 OFF lines (the T2 duplicates are not in this count): DUPLICATE 1,172, TANGENT 422,
  WRITING 80, INLINE 20, BOOKKEEPING 16, not printed or blank 41.
- Against `U_usage.tsv` (mechanical `\ref` closure). It agrees on the dead chains (`thm:th-dist`, `prop:B-D-explicit`,
  `thm:th-mis`, `lem:B-aux-below`) and on the T1-only core. It differs where a `\ref` is not a logical need:
  (i) it puts `A1:prop:C` in Theorem 1's closure, through the where-used table at A1:370; (ii) it sends
  `thm:th-select`, `prop:B-fd`, `lem:B-aux-fd` to Cor 2G through `lem:B-floor`, which Cor 2G names twice as the source
  of a computation that it then writes out (A4p1:724, 760); (iii) it sends `lem:B-aux-core` and `lem:B-window` to
  Cor 2G through `lem:B-des`, which does not use them. Under the manager's rule LATER-ONLY items are not touched in
  any case; (ii) only changes the name of the class, not what this campaign may cut.

## 4. The straight path: the present skeleton with the detours removed

The proof stays the one of §A.2: reduce to unit noise; take the fixed-design core at $t=M\log n/C_\star^2$; supply its
conditions on one design event; keep the size clause in the joint bound; one union bound. Each step below exists now.
Present = lines on the path now (all present text of the step, with its duplicates, in the "present location" column).

| Step | Statement of the step, and what it rests on | Present location (all copies) | Present on path → target | Kind of cut |
|---|---|---|---|---|
| S0 | One notation and the conventions (defined posterior, failures, scales of a draw, $B_n$, $\mathfrak F_n$) | A0a:14–72; A0b; A1:21–46; A0d:18–25 | 55 → 30 (of 320 printed) | DUPLICATE (Section 2 restated; tables), WRITING |
| S1 | Posterior algebra: closed form, invariance, conditional posterior, $D_S$ bounds; ridge forms, prior sums, mixture density, chi-square bounds | `lem:B-score`; `lem:B-aux-det`…`-mix`, `-chi` | 186 → 165 | WRITING; items unused by T1 leave the count but stay for Cor 2G / Cor 3 |
| S2 | Scale: posterior events and $d_H$ are unchanged under $y\mapsto(y-\alpha^*)/\sigma_*$; A1–A6 keep their constants. Rests on S1 (a),(g),(h) | `lem:B-scale`; A1 (I-1); A1 Step 1; A0f (R-d), Step 1 | 77 → 60 | DUPLICATE (four copies of the reduction), WRITING |
| S3 | $d_H^2(f,f^*)\le(v-1)^2+E_x\min\{1,\Delta^2/4\}$ and $n^{-1}\sum\Delta_i^2=\bar\varepsilon^2+\|\hat\mu-\mu\|^2/n$ | `lem:B-hell`; A1 (I-4)(e) | 72 → 60 | WRITING |
| S4 | Design event $\mathcal E^+_{\rm des}(q_n(M))$: probability $\le5pe^{-c_2n/L^4}$; on it all columns retained, Gram floor, (E; $M_E$), (C; $M_C$), (ND; $c_D,m_n(t)$). Rests on A1–A6, sub-Gaussian facts | `prop:B-conc` (statement + proof); `lem:B-des`; `lem:B-window`; A1 (I-2),(I-3),(I-6); A1 Step 0, Step 4; A0f Step 0, Step 4 | 336 → 290 | DUPLICATE (the same list of facts is stated in `prop:B-conc`, in `lem:B-des`, in (I-3), in (I-6) and verified again in Step 4: state it once, as `lem:B-des`, with the proof of `prop:B-conc` under it); INLINE (`lem:B-window`, used once in §A.2) |
| S5 | Fixed-design core: $\mathsf P_e[\Pi(\mathcal U_t)>e^{-t/2}]\le2e^{-t/2}$, three-part bad set | `lem:B-aux-core` + constants; A1 (I-4)(b) | 273 → 250 | WRITING, BOOKKEEPING (the F1/F2 audits size this; I assume no change of argument) |
| S6 | Transfer from the sample to the population on $d_1$-sparse directions | `lem:B-aux-transfer`; A1 (I-4)(c) | 47 → 42 | WRITING. The inequality used is already a citation (Anthony–Shawe-Taylor, in the form of Boucheron–Bousquet–Lugosi Thm 5.1) |
| S7 | Conditioning: given the design the data are those of a fixed design; measurability; Fubini; $\mathcal E^{\rm int}_t$ | `prop:B-contract` statement and proof A0i:733–771; A1 (I-4)(a),(b),(d); A0f `lem:B-D-exc`(c) | 58 → 40 | DUPLICATE; TANGENT (general $\sigma_*^2$ and $\kappa_0$, A0i:805–812; display `eq:B-contract`) |
| S8 | Joint bound: a draw outside $B_X$ on $\mathcal T_{1,t}\cap\mathcal I_t$ has $|S|\le s_0^{\rm ret}+33t/\log n$, $|\operatorname{supp}u|\le d_1$, $d_H^2\le C_\star^2t/n$ | A0i:773–796 (without the size clause in the conclusion); `A1:lem:joint`; `A1:lem:support`; A0f `lem:B-D-exc`(c2) | 54 → 30 | DUPLICATE (proved in A0i and again in `A1:lem:joint`); INLINE (`A1:lem:support`: one inclusion) |
| S9 | Constants: $c_H$, $M_0$, $C_1$, $n_0(M)$, arithmetic, dependence | `A1:sec:const`; A0f:11–46; A0d "Moreover" clause | 30 → 18 | BOOKKEEPING: $C_X$ does not depend on $\bar s$ and $M_X$, $n_X$ are nondecreasing in it, so $\max_{k\le s}C^{(k)}=C^{(s)}$, $M_{0\star}=M_X(s)$, $n_{0\star}=n_X(s)$: apply the core once at $\bar s=s$. The constants are the same numbers |
| S10 | Collect: $\mathfrak F_n\subseteq\mathcal G^c\cup\mathcal E^{+c}\cup\mathcal N$; one union bound; $(\alpha)$, $(\beta)$; $P^*(\mathcal N)=0$ | A1 Steps 2, 3, 5; A0f `prop:B-D-explicit` Steps 2, 3, 5; `lem:B-D-exc`(b),(c1),(c3); A0i:798–803 | 75 → 45 | DUPLICATE (the assembly is run in A0i, in A0f and in §A.2); TANGENT ($F_n^+$ digression, cross-check sentences) |
| S11 | Corollary 2(i): unique target; A9′, A10 make the candidate problem an instance; apply Theorem 1 | `A1:sec:cor`; `lem:B-red`(a)–(d); A0h:538–546; `A3:R` | 26 → 18 | DUPLICATE, WRITING |
| S12 | Signed notes 3, 5, 8 | A1:378–424; A0f `rem:B-D-as` | 47 → 25 | WRITING, DUPLICATE |
| | **Total** | | **1,336 → about 1,070 lines (22.0 → about 17.5 pp)** | |

So the same proof, stated once, is about 17.5 pp when every tool is proved for Theorem 1 alone. With the twins of §0
stated once for Theorems 1 and 2 (joint cell), about 250 of these lines move to a common block and Theorem 1's own text
is about 13.5 pp. The printed text that Theorem 1 answers for now is §A.2 (12.3 pp) plus the 17.7 pp it uses in §A.1.

**Where the present text takes a detour.**
- **D1 (the main one): the bound is proved through three stacked statements.** `prop:B-contract` (general
  $\sigma_*^2$, $\kappa_0$, a display with a remainder event, both clauses) → Prop `thm:th-dist` in A0f (same assembly,
  size clause dropped in Step 3) → §A.2, which runs the assembly again with the clause kept. §A.2 cannot use the middle
  statement (it lost the clause), so it goes back to the pieces: it restates them in a second notation ((I-1)–(I-7),
  105 lines) and proves the good-event bound again (`A1:lem:joint` = A0i:773–796 plus the clause).
- **D2: an interface between each pair of layers.** `prop:B-conc` → `lem:B-des` → (I-3) → (I-6) → Step 4; (R-a)–(R-d);
  constants $c_{\rm ct},C_{\rm ct},C'_{\rm ct},M_{\rm ct},n_{\rm ct}$ → $c_\star,C_\star,C'_\star,M_{0\star},n_{0\star}$ →
  $c_H,M_0,C_1$; the maxima over $k\le s$.
- **D3: two notations for every object.** §A.1 / §A.2: $(\theta,v)$ standardised and $\vartheta$ response scale /
  the reverse; $d_j$ / $\hat s_j$; $P^\perp_{\mathbf 1}$ / $C$; $\mathsf D_S$, $\mathrm{SS}_S$ / $D_S$, $Q_S$;
  $\mathcal E^{\rm if}_t,\mathcal E^{\rm tr}_t,\mathcal E^{\rm int}_t,\mathcal E^{\rm post}_t,\mathcal E^{\rm const},
  \mathcal E^M_{\rm des}$ / $G_t,\mathcal T_{1,t},\mathcal I_t,\mathcal H_t,\mathcal N,\mathcal E^+$. §A.3 uses the
  notation of §A.2. Three `\todo`s in §A.2 (lines 18, 119, 452) ask to check that the restated forms agree with §A.1.

**Lead's question: prove Theorem 1 once, with both clauses, and drop the older proposition as a separate step?**
I agree; it removes a duplicated step and changes no argument.
- The older statement is a two-line consequence: $\{d_H>\epsilon_n\}\subseteq B_n$, same $c_H$, $M_0$, $n_0(M)$, same
  exceptional set. This is signed note 3, already proved at A1:380–383.
- §A.2 uses nothing of A0f as a premise except `lem:B-D-exc`(b) (4 lines, which move to S10). It calls (c2), (c3)
  "cross-checks only (they are not premises)"; (a) is `lem:B-des`(i).
- No file outside §A.1 cites `thm:th-dist`, `prop:B-D-explicit`, `lem:B-D-exc`, `eq:B-D-constants` or `rem:B-D-as`
  (scan of A2–A7, B, B2 and `sections/`). Inside §A.1 the only uses are the older Cor 2 (`A0h`:538–546, superseded by
  `A1:sec:cor`), `lem:B-red`(d), a remark at A0c:289, the roadmaps of A0a, A0d, A0e and the tables.
- Lean already does this: `thm_th_dist_density` and `thm_th_dist_window_density` are obtained from the joint theorem
  by `measure_mono (density_failure_subset …)`.
- Nothing needs the older proposition as a separate statement. What must be kept: note 3 (two lines), and the
  two-line remark that Cor 3's Lemma D⁺ takes only display (2) and the constants.

## 5. Tangent list (OFF items, by size)

| # | Item | Size | Lost if cut | Referred to from outside §A.1–§A.2 |
|---|---|---|---|---|
| 1 | Older Theorem 2 inside §A.1: A0a:89–160, A0d:26–47, 160–209, A0e:90–288, A0g, A0i:190–202, 815–1109 | 862 l / 14.2 pp | nothing: §A.3 proves Theorem 2 without them | `lem:B-floor` at A4p1:726, 760 (in parentheses, written out there) |
| 2 | Older Theorem 3 / Cor 2 inside §A.1: A0h except `lem:B-pop`, `lem:B-red`; A0a:161–245 | 629 l / 10.2 pp | nothing: §A.4 is self-contained | none |
| 3 | Older Prop `thm:th-dist`: A0f; A0a:73–88 | 227 l / 3.7 pp | nothing (§4) | none |
| 4 | `A1:prop:C` and reading, A1:548–680 | 133 l / 2.4 pp | nothing: `prop:B-A5` in App. B is the same proposition with its own proof | none (`B2`:29 points to Section 3) |
| 5 | Notation tables, A0b:17–142 | 126 l / 2.6 pp | an index of symbols | none |
| 6 | "Results used" (I-1)–(I-7), A1:47–151 | 105 l / 1.9 pp | nothing once the lemmas are stated once in one notation | none |
| 7 | `A1:prop:S`, `A1:lem:super`, values of the constants, A1:456–547 | 92 l / 1.7 pp | the proof of one sentence of App. B2 ("any constants … satisfy $C_1\ge2c_H$", `B2`:21–23); notes 4, 6 are commentary | `B2`:21–23, no `\ref` |
| 8 | Setting restated, A0a:1–72 | 72 l / 1.1 pp | nothing (Section 2) | `eq:th-dens` is cited at A0c, A0h, A0i: redirect to the Section 2 display |
| 9 | `lem:B-des` as a second statement of `prop:B-conc`, A0e:18–89 | 50 l / 0.9 pp | nothing after the merge | label `lem:B-des` is cited by Cor 2G and Cor 3: keep the label |
| 10 | `lem:B-aux-below`, A0h:562–643 | 82 l / 1.3 pp | nothing: `prop:B-Cbeta` cites `A5:SH` | none |
| 11 | General $\sigma_*^2$, $\kappa_0$ and display `eq:B-contract`: A0d part of 123–159, A0i:789–814 | 45 l / 0.7 pp | nothing | none |
| 12 | A1:356–377 uniformity remark and where-used table; A0d:1–17, A0i:402–407, `A0_prel` roadmaps | 62 l / 1.0 pp | a reader's summary | none |

Items 1, 2 and 10 are not Theorem 1's to cut; they are listed because they are 26 pp of the 56 pp of §A.1.

## 6. Redirect list (draft)

| Item | Move / merge / restate | Consumers to check |
|---|---|---|
| `prop:B-conc` + `lem:B-des` | one design lemma under the label `lem:B-des`, items (P), (P$^+$), (i)–(v) kept as lettered | A4p1:238, 267; A4p2:510; A5:21, 517–521; A1 |
| `lem:B-score` | keep (a)–(h) as lettered | A4p1:31, 72, 117, 119, 127, 149; A5:20, 56 |
| `lem:B-scale` | keep (a)–(f) | A4p1:31, 51; A4p2:508 |
| `lem:B-hell` | keep (a) with the general target, (b) | A4p1:31, 141, 142; A5:20, 135 |
| `lem:B-aux-det`, `-prior`, `-tail`, `-ridge`, `-chi` | keep statements and lettering | A4p1:31–32, 116, 119, 123, 124, 127, 133, 156, 349; A4p2:437, 524, 681, 707 |
| `lem:B-post` | LATER only: not touched | A3:109; A4p1:30, 136; A4p2:105, 107, 584 |
| `lem:B-pop` | LATER only: not touched (twin `A3:M0`) | A5:21, 32 |
| `lem:B-red` | LATER only; §A.2 can cite `A3:R` or nothing (it writes (a)–(d) out) | A1:150, 435; A5:21, 607 |
| `lem:B-floor` | LATER only: not touched | A4p1:726, 760 |
| `lem:B-D-exc`(b) | 4 lines move into the collect step | A1 only |
| `prop:B-contract`, `lem:B-aux-core`, `lem:B-aux-transfer` | Theorem 1 is the only consumer; statements merge into S5–S8 | A1 only |
| `eq:th-dens`, `eq:th-truth`, `eq:th-pseudo`, `rem:th-thresholds` (A0a) | point to Section 2 / the theorem statement | inside §A.1 only |
| `app:prelim` | section label must survive | A4p1:30 |
| `app:thm1` | section label must survive | `sections/04`:41, 232; A3:10, 119, 663; A5:15 |
| `A1:prop:C` | replaced by `prop:B-A5` | none outside §A.2 |
| `A1:prop:S` | owner of the `B2` sentence decides: keep the proof (about 1 pp) or drop the sentence | `B2`:21–23 |
| Twins with §A.3 | joint cell: `lem:B-score`(a),(b),(d),(e) ↔ `A2:closedform`, `A2:invariance`, `A2:smoother`; `lem:B-aux-prior`/`-tail` ↔ `A2:weights`; `lem:B-aux-subg` ↔ `A2:scalar`; `prop:B-conc`(a),(c),(e) ↔ `A2:sampvar`, `A2:isometry`, `A2:eq:B.1`; `lem:B-aux-chi` ↔ `A2:chisq` | Theorem 2 team |

## 7. Errata found on the way

- A1:306 cites `def:B-msharp` for the cutoff $m_n(t)$. $m_n(t)$ is defined in the unnumbered display at A0d:67–72,
  after `def:B-fd`; `def:B-msharp` defines $m^\sharp_n$, which Theorem 1 does not use.
- A1 (I-3)(iii) states the floor as $g_0=c_\psi/8$; `lem:B-des`(iii) proves $c_\psi/4\ge g_0$. Consistent, but A4p1:267
  carries a `\todo` about the same two values.

## 8. Owner options (not carried out; nothing above rests on them)

- **O1. The design event can do the work of the transfer lemma.** On $\mathcal E_2(q)$, for every $a$ and every
  $u$ with $|\operatorname{supp}u|\le q$: $E_x(a+u^\top x)^2=a'^2+\operatorname{Var}(w^\top\zeta)\le\frac2n\sum_i(a+u^\top x_i)^2$
  ($w_j=\operatorname{sd}(x_j)u_j$, $a'=a+\sum_ju_jEx_j$). A draw outside $\mathcal U_t$ has
  $|\operatorname{supp}u|\le m_n(t)+s\le q_n(M)$ (core (2c), `prop:B-conc`(g)). So
  $E_x\min\{1,\Delta^2/4\}\le\bar\varepsilon^2/2+\|\hat\mu-\mu\|^2/(2n)$ with no remainder $\eta_n^2$. This would remove
  `lem:B-aux-transfer`, $\mathcal E^{\rm tr}_t$, $d_1$, $C_T$: about 65 paper lines (1 pp) and the Lean transfer chain.
  It changes the good event and the value of $C_\star$ (the signed statements, paper and Lean, are existential in
  $c_H$, $M_0$, $C_1$). A change of event: owner option only.
- **O2. Pointwise conditions in the core.** The design lemma proves the pointwise bound (DG) and the floor; the core
  asks for the average (ND) and uses Jensen, and for (C), which follows from (E) and the floor on $S_0$. Hypotheses
  "(E) and the Gram floor on the window" would drop (C), $M_C$, (ND), $c_D$ from the interface: about 20 lines. It
  changes an argument inside the core's Step 4.
- **O3. A published lower-isometry result for $\mathcal E_2$** (84 lines here, 46 in §A.3). I know none that states
  exactly this event (A4 on windows only, possibly singular correlation, the intercept direction $a$), so it is not an
  EXACT-CITATION today.

## 9. Open questions for the lead

1. The older Theorem 2 and Theorem 3 material in §A.1 (items 1, 2, 10 of §5; 26 pp) is cited by no result. In the
   manager's map it should come out UNUSED. Who cuts it?
2. Signed notes 3, 5, 8 stay as proved complements (0.9 pp → about 0.4). Confirm.
3. `A1:prop:S`: keep its proof for the `B2` sentence, or ask the Writing Dept to drop the sentence?
4. Joint cell: which copy of each twin survives? §A.3's are shorter and in the notation of §A.2.
5. One notation for §A.1's surviving tools touches the symbols that Cor 2G and Cor 3 read from §A.1 (D3 in §4). Is a
   notation change in LATER-ALSO items allowed in this campaign, or only cuts?
6. S9: applying the core once at $\bar s=s$ gives the same constants. I class it BOOKKEEPING. Lean (`dist1_good s`)
   already takes it at `s`. Confirm it is within the rule.
7. Targets for S5 (the core, 4.3 pp) are a placeholder; the core audit should replace my 250.
