# F2: Parts C and D of THM2 (fixed-design core and transfer)

Author: F2 (second Fable, Team T2), 2026-12-08, CP-A phase (design only). Source: `Theory_work/Dept/t2/THM2.md`
(signed; line numbers below are lines of that file). Sorted under the owner rule relayed by the lead on 2026-12-08:
**same proof, only shorter**. Section A is the product. Section B lists exact citations. Section C lists route changes
as options for the owner only; they are not adopted and not developed.

Status of every claim in this file: derived and checked by one seat (me), by hand, with no second reader yet. Section D
lists what is unverified.

## 0. Headline

| | Part C (lines 432–687) | Part D (lines 689–782) | C + D |
|---|---|---|---|
| now | 256 | 94 | 350 |
| after Section A (same proof) | ≈ 190 | ≈ 66 | ≈ 256 (−27%) |
| Section B would add | −6 | 0 | −6 |
| Section C would add (C1–C6; C7(i) would add −8 more in Part D) | ≈ −38 | ≈ −2 | ≈ −40 |
| floor if A + B + C1–C6 all taken | ≈ 146 | ≈ 64 | ≈ 210 (−40%) |

Line counts after shortening are estimates from the drafted text in A.4 and from per-block counts (A.1); read them as
±10%. In the appendix tex (`A2_thm2.tex`: Part C = lines 389–714, Part D = 715–820) one THM2.md line is about 1.25 tex
lines, so Section A alone is about 7 pp → 5.2 pp for Part C and 2 pp → 1.4 pp for Part D.

Three findings:
1. Under the same-proof rule the gain in Parts C and D is bookkeeping, single-use lemmas and duplicated cases. It is
   worth about a quarter of the length. No step of the argument changes, the good event (G1)–(G4) and Theorem FD's
   statement stay as signed, so **no Lean statement and no frozen constant moves**.
2. The large further cuts are all route changes (Section C, about 38 more lines in Part C): the size-tail lemma C.2
   can drop from 41 to about 15 lines
   (I re-derived the lead's note L1 independently and it holds, with a two-line self-contained Gamma bound in place of
   a Stirling citation), and the good event can lose both (G2) and (G4).
3. One correction to `LEAD_NOTES.md` L2: (G4) does **not** need its own union bound. It follows from (G3) with its
   unrounded threshold plus one chi-square event for $S_0$, and the frozen $C_*$ still suffices (C4 below). This is a
   route change, so it is listed only.

Part B interface: I checked whether a different interface from the design event would shorten the core. It would not.
Lemma B.5 (o)–(vii) is kept as is (Section E).

---

## A. Same-proof shortenings (main product)

Allowed kinds, used as tags in the last column of A.2: **K1** cut a tangent; **K2** remove a duplicated step or
estimate; **K3** inline a lemma used once; **K4** compress bookkeeping; **K5** tighten the writing.

### A.1 Length ledger, Part C and Part D, by block

| Block (lines of THM2.md) | now | after A | what happens |
|---|---|---|---|
| Setting, class, losses (434–450) | 17 | 15 | K5; null event $\{Cy^r=0\}$ said once (K2) |
| Theorem FD and the "$n\ge n_0$" convention (452–457) | 6 | 6 | kept verbatim |
| Contrast coordinates, (C.1), notation (459–470) | 12 | 11 | K5 |
| Lemma C.1 (472–483) | 12 | 12 | kept (see B1 for the citation option) |
| Lemma C.2 (485–525) | 41 | 34 | K4, K5: only the bound at $m^\sharp_n$ is stated; weights $w$ in place of $\varpi$ |
| Good event, Lemma C.3, remark (527–549) | 23 | 19 | K5; remark "where $C_*$ comes from" cut (K1) |
| Sequences $\delta_n,\delta''_n,\rho_n$ (551–555) | 5 | 3 | K4: only $\delta_n$ keeps a name |
| Lemma C.4 (557–573) | 17 | 15 | K4 |
| Lemma C.5, $\epsilon_n$, Lemma C.6 (575–602) | 28 | 19 | K3 (C.5 into C.6), K4 ($\upsilon_n$, $\epsilon_n$ lose their names) |
| Lemmas C.7, C.8 (604–631) | 28 | 25 | K3: one lemma; it also absorbs "The signal" paragraph of the FD proof |
| Lemma C.9 and remark (633–648) | 16 | 0 | K3: inlined into the proof of Theorem FD; remark cut (K1) |
| Threshold $n_0$ (650–654) | 5 | 5 | kept, updated; the repeat at 656–657 goes (K2) |
| Proof of Theorem FD (656–681) | 26 | 15 | K2: one underfitting display serves $Z^{\rm(iv)}$ and $Z^{\rm(i)}$ |
| "Use of the class hypotheses" (683–687) | 5 | 0 | K1 (recap; §3 already says where assumptions enter) |
| blank lines | 15 | 11 | |
| **Part C** | **256** | **≈ 190** | |
| Step 1 (693–703) | 11 | 8 | K5 |
| Steps 2–3 (705–721) | 17 | 12 | K5; one tangent sentence (K1) |
| Step 4 (723–735) | 13 | 10 | K5; by-product sentence cut (K1; §7 P2-1 keeps it) |
| Steps 5–6 (737–760) | 23 | 16 | K2: the Markov argument written once |
| Step 7 (762–766) | 5 | 4 | K5 |
| Step 8 (768–782) | 15 | 9 | K2 (note 7 is Step 6), K5 |
| header, blank lines | 10 | 7 | |
| **Part D** | **94** | **≈ 66** | |

### A.2 Audit table, Parts C and D

Tags R/L/D/T as in `TEAM_RULES.md`. Column "sec." says where the item is filed: A = same proof (adopted in this
plan), B = citation, C = route change (owner option, not adopted). Savings are lines of THM2.md.

| id | tag | sec. | location | what | proposal | est. saving | risk / what must be re-checked |
|---|---|---|---|---|---|---|---|
| A1 | R | A (K2) | 446–447, 464–465, 657 | the null event $\{Cy^r=0\}$ is discussed three times | say it once, in the Setting | 2 | none |
| A2 | D | A (K4) | C.2 statement, 488–490 | bound for general $m$ and explicit $C_T$; only $m=m^\sharp_n$ is used | state only $E_e\pi(\lvert S\rvert>m^\sharp_n)\le C_Tn^{-1/2}$, $C_T=C_T(s_0,M,\varphi_0)$; keep the general display inside the proof | 2 | Lean `SizeTail.lean` may state general $m$ (not read) |
| A3 | L | A (K4) | C.2, 497, 501, 520–522 | normalised weights $\varpi$ are introduced and cancel | write (C.3) with $w(\lvert S\rvert)/w(s_0)$ directly | 2 | none |
| A4 | L | A (K5) | C.2, 492–525 | six titled sub-steps with repeated set-up | tighten; no step changes | 3 | none |
| A5 | D | A (K1) | 549, 647–648, 663–664 | three remarks "this is where $C_*$ / $j_0$ / $L_*$ comes from" | cut; §6.2 row Δ1 already records $C_*$ and $c_0$; keep six words for $j_0$ in the FD proof | 5 | paper: check the main text does not point to these remarks |
| A6 | L | A (K4) | 551–555, C.4(c), (d) | $\delta''_n$ and $\rho_n$ are named, bounded by 1 in $n_0$, and used only through that bound | C.4(c): "$N/2\le E_n\le2N$"; C.4(d): "$\le8(M+1)/(N\varphi_0^2)\le1$ if $B\ge N/2$"; write $e$ for $e^{\rho_n}$ | 5 | re-check each use: C.5 ($B=2b+Q^c_S\ge N/2$), C.7(b) ($B=E_n\ge N/2$). Done in A.4.1 |
| A7 | L | A (K3) | C.5, 575–585 | used once (C.6(a)) | becomes step (a) of C.6 | 4 | none |
| A8 | L | A (K4) | 577, 587–588, 591 | $\upsilon_n$, $\epsilon_n$ carried through statements; used only via $e^{2\epsilon_n}\le4$ | $n_0$ condition "$(\upsilon_n-1)C_A\log n\le2\log2$"; $\Upsilon_n$ defined with $2^j$ in place of $e^{j\epsilon_n}$; $q_n$ free of $\epsilon_n$ | 5 | $\Upsilon_n$, $q_n$ are redefined (larger by a bounded factor). $c_q$ unchanged. Checked in A.4.2 |
| A9 | L | A (K3) | C.7, C.8, (C.5) at 659–664 | C.7(b) used once (C.8(b)); C.8 used once ((C.5)); (C.5) is their only output | one lemma C.7: (a) crude ratio, (b) "$\ell(S)/\ell(S')\le e\,n^{-2}$ if $S$ misses a member of $J^{\rm samp}$"; same four steps in the same order | 11 | generic $L\ge4C_*$ of C.8(b) is specialised to $L_*$ (it is used only there). Checked in A.4.3 |
| A10 | L | A (K3) | C.9, 633–645 | used only in the FD proof; the generic $\mathcal U$ and $\kappa_n(\mathcal U)$ exist for the two calls | inline as the first paragraph of the FD proof | 9 | none |
| A11 | R | A (K2) | 666–681 | the $Z^{\rm(iv)}$ and $Z^{\rm(i)}$ paragraphs repeat one display | prove the display once for $\mathcal U:=\{S\in\Omega:\lvert S\rvert\le m^\sharp_n,\ S\not\supseteq J^{\rm samp}\}$; $Z^{\rm(i)}$ adds the superset term | 8 | for $Z^{\rm(iv)}$ this uses the argument the signed proof uses for $Z^{\rm(i)}$ ("each $S\in\mathcal U$ misses some $j$") in place of $\bigcup_j\mathcal U_j$; the factor $s_0$ leaves $C_{\rm FD}$. Strict fallback: keep $\mathcal U_j$ (+3 lines) |
| A12 | R | A (K2) | 650–657 | $n_0$ conditions listed, then two of them repeated | keep the list once | 2 | list must be updated for A6, A8 (A.4.4) |
| A13 | D | A (K1) | 683–687 | recap of where class hypotheses are used | cut | 5 | none (§3 "Where each assumption enters" stays) |
| A14 | L | A (K5) | Steps 1–3 | prose | tighten; Steps 2 and 3 as one step | 6 | none |
| A15 | D | A (K1) | 720–721, 735, 745–747 | tangents: "no quantity that depends on the response…", the by-product sentence, the two closing remarks of Step 5 | cut | 5 | by-product stays recorded in §7 P2-1 |
| A16 | R | A (K2) | Step 5 (737–742), Step 6 (752–754), note 7 (779–780) | the Markov / failure-event argument is written three times | one statement (M), A.4.5; Steps 5, 6 and note 7 cite it | 7 | indices: (a) $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$, (b) adds $n_\beta$. Checked in A.4.5 |
| A17 | L | A (K5) | Step 4, Step 8 | prose; note 8 and note 5 first claim are one line each | tighten | 6 | none |
| B1 | T | B | C.1(a) proof, 477–481 | both chi-square tails proved from the mgf | cite Laurent–Massart (2000), Lemma 1 | 6 | **citation never checked against the source in this project** (Section B) |
| C1 | T | C | C.2 denominator, 510–519 | Laplace window, Taylor, event $\{E'\le2N\}$ | closed form (C.2) + a Gamma lower bound, valid for every $e$ | 10 | new proof of step (C.4) |
| C2 | R | C | C.2 scale event, 502–506, and C.4(a) | $b\le{\rm const}$ is proved twice (Chebyshev on $\mathcal B_n$; (E)+(G1) on $\mathcal G_n$) | $\mathcal G_n\subseteq\mathcal B_n$; drop the Chebyshev step | 8 | changes the decomposition of $E_e\pi(\lvert S\rvert>m^\sharp_n)$ and the order C.2 / good event. Borderline with K2: lead to rule |
| C3 | R | C | (G2), 533, 540–543 | (G2) is used only for $T\supseteq S_0$, where $\lVert P_Te_c\rVert^2=\lVert P_{S_0}e_c\rVert^2+\chi^2_J$ | replace (G2) by one event for $S_0$ | 2 | changes the good event |
| C4 | R | C | (G4), 535, 544–547 | $N_S\le\lVert P_{S'}e_c\rVert^2=\lVert P_{S_0}e_c\rVert^2+\chi^2_{J'}$ | (G4) follows from (G3) and the event of C3, with the frozen $C_*$ | 6 | changes the good event and the reading of $C_*$ |
| C5 | L | C | C.4(c), (d), C.5, C.7(b) | $\eta_n$ corrections, $E_n$, the $\min(V_S/8,n/5)$ step | one two-sided bound on $Q^c_T$; a monotone substitution | 10 | different algebra in two steps |
| C6 | R | C | Theorem FD, class $\mathcal X^{\rm BM}_n$ | two losses, two classes | one loss $Z:=\pi(S\not\supseteq J^{\rm samp})+\pi(S\supsetneq S_0)$ | 4 | changes Theorem FD's statement (Lean black box `FDConclusion`) |
| C7 | D | C | Step 8, notes 3 and 5 | complements proved inside the proof | move out (owner; lead note L3) | 8 | notes are part of the signed text |

Sum of Section A items: A1–A13 ≈ 63 lines in Part C; with blank lines and one line of K5 tightening in the notation
block this is the ledger's 256 → ≈ 190. A14–A17 ≈ 24 lines in Part D; with header and blank lines, 94 → ≈ 66.

### A.3 Old ↔ new correspondence (every main step)

| Signed item | Role | After Section A | Kind |
|---|---|---|---|
| Setting of Part C, class $\mathcal X_n(p)$, $\mathcal X^{\rm BM}_n(p)$, losses $Z^{\rm(iv)}$, $Z^{\rm(i)}$ | objects | kept | K5 |
| Theorem FD (both bounds) | the fixed-design result | **kept verbatim** | none |
| Contrast coordinates, (C.1) | score in $\mathbb R^N$ | kept | K5 |
| Lemma C.1 (a), (b) | chi-square tails; truncated mgf | kept, statement verbatim | none (B1 optional) |
| Lemma C.2: contrast marginals, envelope, scale event, numerator, denominator, assembly | size tail | kept, same six steps, compressed; statement only at $m^\sharp_n$ | K4, K5 |
| Good event (G1)–(G4) | noise event | **kept verbatim** | none |
| Lemma C.3 | $P_e(\mathcal G_n^c)\le5/n$ | kept | K5 |
| $\delta_n$ | denominator slack | kept | none |
| $\delta''_n$, $\rho_n$ | slacks used through "$\le1$" | names removed; their bounds stay in $n_0$ | K4 |
| Lemma C.4 (a), (b) | $\lVert y_c\rVert^2$; $Q^c_S\ge N(1-\delta_n)$ | kept verbatim | none |
| Lemma C.4 (c), (d) | $2b+Q^c_S\le E_n+V_S$; ridge correction | kept, restated with constants ($N/2\le E_n\le2N$; "$\le1$") | K4 |
| Lemma C.5 | one superset | inlined into C.6 as step (a), same proof | K3 |
| $\upsilon_n$, $\epsilon_n$ | exponent slack | names removed; one condition in $n_0$ | K4 |
| Lemma C.6 (a), (b) | superset sums, $\Upsilon_n$, $q_n$ | kept; $\Upsilon_n$, $q_n$ with $2^j$ for $e^{j\epsilon_n}$ | K4 |
| Lemma C.7 (a) | crude ratio $S$ against $S'$ | kept verbatim, as C.7(a) | none |
| Lemma C.7 (b) | ratio with $V_S$ | kept as the step "Fit" in the proof of the new C.7(b) | K3 |
| Lemma C.8 (a) | $\Delta_S\ge N\varphi_0^2\lVert\theta^*_J\rVert^2$ | kept as the step "Signal" of C.7(b) | K3 |
| Lemma C.8 (b) | $V_S\ge\Delta_S/4$, hence the ratio bound | kept as the step "Noise" of C.7(b), at $L=L_*$ | K3 |
| (C.5) in the FD proof | $\ell(S)/\ell(S')\le e\,n^{-2}$ | becomes the statement of C.7(b) | K3 |
| Lemma C.9 | assembly of the underfitting mass; $j_0$ tail | inlined into the proof of Theorem FD, same two cases $\lvert J'\rvert\le j_0$, $>j_0$ | K3 |
| Threshold $n_0$ | all "large $n$" conditions | kept as one list | K2 |
| Proof of Theorem FD: $Z^{\rm(iv)}$, $Z^{\rm(i)}$ | final expectation bounds | kept; one display, then the superset term for $Z^{\rm(i)}$ | K2 |
| "Use of the class hypotheses" | recap | cut as tangent | K1 |
| Step 1 | unit noise; losses | kept | K5 |
| Steps 2, 3 | design event ⇒ class; posterior is a fixed-design posterior | kept, one step | K5 |
| Step 4, (D.1) | Fubini; $C_E$, $n_E$ | kept; by-product sentence cut | K1, K5 |
| Step 5 | part (a) | kept; cites (M) | K2 |
| Step 6 | part (b): expectation, $O_P$, PIP, HPM/MPM | kept; cites (M) | K2 |
| Step 7 | Corollary 1 | kept | K5 |
| Step 8 | notes 3, 5, 7, 8 | kept, compressed; note 7 = (M) in Step 6 | K2, K5 |

### A.4 Shortened text of the items that are restated

Notation is that of THM2.md Part C. In all of A.4 the proofs are the signed ones; what is shown is the new wording
and the check that it is the same inequality.

#### A.4.1 Sequences and Lemma C.4 (A6)

Replace lines 551–555 by:

> Put $\delta_n:=3\sqrt{\log n/N}+C_A(m^\sharp_n+s_0)\log n/N$. By Lemma A.5(d) and $p\le n^A$,
> $m^\sharp_n+s_0\le C_m\log n$ with $C_m:=2s_0+1+\frac{s_0A+(s_0+2)/2}{\log2}$, so $\delta_n\log n$ is bounded by a
> sequence that tends to 0 and depends only on $(s_0,A)$ and $n$.

Lemma C.4: (a) and (b) verbatim. Then:

> (c) For every underfitting $S$ with $|S|\le m^\sharp_n$ and $|J'(S)|\le j_0$: $2b+Q^c_S\le E_n+V_S$, where
> $E_n:=2b+\|e_c\|^2+\frac2{n+1}\|y_c\|^2$ satisfies $N/2\le E_n\le2N$.
> (d) If $B\ge N/2$, then $\nu\frac n{n+1}\frac{\eta_n\|y_c\|^2}B\le\frac{8(M+1)}{N\varphi_0^2}\le1$.

Check against the signed text. (c): the signed bound is $N(1-\delta_n)\le E_n\le N(1+\delta''_n)$ with
$\delta_n\le\frac12$ and $\delta''_n\le1$ from $n_0$; the new statement is its consequence, and the proof line is
unchanged: $E_n\ge\|e_c\|^2\ge N(1-3\sqrt{\log n/N})\ge N/2$ by (G1), and
$E_n\le12b_0(M+1)+N+3\sqrt{N\log n}+8(M+1)\le2N$ once $(12b_0+8)(M+1)+3\sqrt{N\log n}\le N$ (this is "$\delta''_n\le1$").
(d): the signed proof uses its hypothesis $B\ge N(1-\delta_n)$ only through $B\ge N/2$: with $\nu\le n$,
$\eta_n\|y_c\|^2\le\frac{4n(M+1)}{(n+1)N\varphi_0^2}$ and $n^3\le(n+1)^2(n-1)$, the left side is at most
$\frac{8(M+1)}{N\varphi_0^2}\cdot\frac{n^3}{(n+1)^2N}\le\frac{8(M+1)}{N\varphi_0^2}=\rho_n$, and $\rho_n\le1$ is in $n_0$.
Uses downstream: C.6(a) with $B=2b+Q^c_S\ge N(1-\delta_n)\ge N/2$; C.7(b) with $B=E_n\ge N/2$. Wherever the signed text
writes $e^{\rho_n}$ the new text writes $e$; the signed FD proof makes the same replacement at lines 669–670.

#### A.4.2 Lemma C.6 with C.5 inlined (A7, A8)

> **Lemma C.6 (supersets).** For $J\subseteq[p]\setminus S_0$ with $1\le|J|=j\le m^\sharp_n$ put
> $$a_J:=\frac{w(s_0+j)}{w(s_0)}\Big[\frac{4(1+1/g_0)}{n+1}\Big]^{j/2},\qquad\Upsilon_n:=\sum_Ja_J\,e^{\chi^2_J/2}\mathbf 1\{\chi^2_J\le\tau_{|J|}\},\qquad q_n:=\Big[\frac{eC_A(1+1/g_0)\log n}{n+1}\Big]^{1/2},$$
> $\Upsilon_n^{>j_1}$ the part of the sum with $|J|>j_1$, $K_{s_0,j_1}:=\sum_{i\ge0}(j_1+2+i)^{s_0}2^{-i}$,
> $c_q:=\sqrt{eC_A(1+1/g_0)}$. For $n\ge n_0$ and every integer $j_1\ge0$:
> (a) on $\mathcal G_n$, $\ell(S_0\cup J)/\ell(S_0)\le e\,a_J\,e^{\chi^2_J/2}$ for every such $J$ (inside $\Omega$ or
> not); hence $\sum_{|J|>j_1}\ell(S_0\cup J)/\ell(S_0)\le e\,\Upsilon_n^{>j_1}$;
> (b) $q_n\le\min\{\frac12,c_qr_n\}$ and $E_e\Upsilon_n^{>j_1}\le2K_{s_0,j_1}q_n^{j_1+1}$.
>
> *Proof.* (a) [The proof of the signed Lemma C.5, lines 578–585, word for word, with C.4(d) in the form "$\le1$".] It
> gives $\ell(S)/\ell(S_0)\le\frac{w(s_0+j)}{w(s_0)}\big[\frac{1+1/g_0}{n+1}\big]^{j/2}\exp\{\frac{\upsilon_n}2\chi^2_J+1\}$ with
> $\upsilon_n:=\frac{1+(0.02n+1)/(n^2-1)}{1-\delta_n}$. On $\mathcal G_n$, $\chi^2_J\le\tau_j=C_Aj\log n$ by (G3), and
> $(\upsilon_n-1)C_A\log n\le2\log2$ for $n\ge n_0$ (as $\upsilon_n-1\le2(\delta_n+\frac{0.02n+1}{n^2-1})$ and
> $\delta_n\log n\to0$ uniformly), so $\frac{\upsilon_n-1}2\chi^2_J\le j\log2$. (b) $q_n^2=c_q^2r_n^2\frac n{n+1}$, and
> $q_n\le\frac12$ for $n\ge n_0$. Each $\chi^2_J$ is exactly $\chi^2_j$, so by Lemma C.1(b) its term has expectation at
> most $a_J(eC_A\log n)^{j/2}$; by Lemma A.5(c), $\sum_{|J|=j}a_J(eC_A\log n)^{j/2}\le2(j+1)^{s_0}q_n^j$. Sum over
> $j>j_1$. ∎

Check against the signed text. The signed $\Upsilon_n$ has $e^{j\epsilon_n}$ where the new one has $2^j$, and
$\epsilon_n=(\upsilon_n-1)C_A\log n/2$, so "$(\upsilon_n-1)C_A\log n\le2\log2$" is the signed $n_0$ condition
"$e^{2\epsilon_n}\le4$". The signed $q_n=[\frac{eC_A\log n}{4(n+1)}(1+\frac1{g_0})e^{2\epsilon_n}]^{1/2}$ is at most the new
$q_n$, and the signed proof bounds it by exactly the new one. Arithmetic of (b):
$2(j+1)^{s_0}2^{-j}\cdot[4(1+1/g_0)/(n+1)]^{j/2}\cdot(eC_A\log n)^{j/2}=2(j+1)^{s_0}q_n^j$. The object $\Xi_j$ is no
longer needed. Statement (a) now carries the factor $e$ that the signed text writes as $e^{\rho_n}$.

#### A.4.3 Lemma C.7 with C.8 and (C.5) inlined (A9)

> **Lemma C.7 ($S$ against $S'$).** Let $S$ be underfitting, $J=J(S)$.
> (a) For every data set with $Cy^r\ne0$: $\ell(S)/\ell(S')\le(2p)^{|J|}(n+1)^{|J|/2}\le(2p)^{s_0}(n+1)^{s_0/2}$.
> (b) For $n\ge n_0$, on $\mathcal G_n$: if $|S|\le m^\sharp_n$, $|J'(S)|\le j_0$ and $J\cap J^{\rm samp}\ne\emptyset$, then
> $\ell(S)/\ell(S')\le e\,n^{-2}$.
>
> *Proof.* (a) [signed lines 608–610]. (b) Fix $j\in J\cap J^{\rm samp}$; put $\Delta_S:=\|(I-P_S)\mu_c\|^2$.
> *Signal* [signed C.8(a), lines 626–628]: $\Delta_S\ge N\varphi_0^2\|\theta^*_J\|^2\ge N\varphi_0^2\theta^{*2}_j\ge(1-\frac1n)c\log n\ge L_*\log n$,
> as $n\ge c/(c-L_*)$. *Noise* [signed C.8(b), lines 628–630, with $L=L_*$]: $\sqrt{V_S}\ge\sqrt{\Delta_S}-\sqrt{N_S}$ and,
> by (G4) and $L_*\ge4C_*$, $N_S\le C_*\log n\le\frac14\Delta_S$; so $V_S\ge\frac14\Delta_S\ge\frac{L_*}4\log n$. *Fit* [signed
> C.7(b), lines 610–618, with C.4(c), (d) as in A.4.1]: the last factor of (C.1) is at most
> $\exp\{-\min(\frac{V_S}8,\frac n5)+1\}$. *Conclusion* [signed lines 630–631 and 660–662]: by (a),
> $(2p)^{|J|}(n+1)^{|J|/2}\le e^{s_0(A+1)\log n}$; $L_*/32\ge s_0(A+1)+2$ and $n/5\ge(s_0(A+1)+2)\log n$ give
> $\ell(S)/\ell(S')\le\exp\{s_0(A+1)\log n+1-(s_0(A+1)+2)\log n\}=e\,n^{-2}$. ∎

Check: the four steps are the signed ones in the signed order with the signed constants ($\frac14$, $\frac18$,
$\frac n5$, $\frac1{32}$); the only change is that $L$ is fixed at $L_*$ and $\rho_n$ is replaced by its bound 1. The
objects $\kappa_n(\mathcal U)$ and the generic $L$ disappear.

#### A.4.4 Proof of Theorem FD with C.9 inlined, and the threshold (A10, A11, A12)

> **The threshold $n_0$.** For all $n\ge n_0$: $n\ge16$; $N\ge4\log n$ and $3\sqrt{\log n/N}\le1$;
> $3\sqrt{\log n/N}+C_AC_m(\log n)^2/N\le\frac12$; $N\varphi_0^2\ge8(M+1)$; $(12b_0+8)(M+1)+3\sqrt{N\log n}\le N$;
> $(\upsilon_n-1)C_A\log n\le2\log2$ (with $\delta_n$ replaced by its bound in $(s_0,A)$ and $n$) and $q_n\le\frac12$;
> $n\ge c/(c-L_*)$; $n/5\ge(s_0(A+1)+2)\log n$. Each depends only on $(s_0,A,M,\varphi_0,g_0,c)$.
>
> **Proof of Theorem FD.** Let $n\ge n_0$ and $\mathcal U:=\{S\in\Omega:|S|\le m^\sharp_n,\ S\not\supseteq J^{\rm samp}\}$; its
> members are underfitting. *Underfitting mass.* On $\mathcal G_n$, for $S\in\mathcal U$ write
> $\frac{\ell(S)}{\ell(S_0)}=\frac{\ell(S)}{\ell(S')}\cdot\frac{\ell(S')}{\ell(S_0)}$. A given $S'=S_0\cup J'$ arises from at most
> $2^{s_0}$ models $S$, and $|J'|\le|S|\le m^\sharp_n$. If $|J'|\le j_0$ the first factor is at most $e\,n^{-2}$
> (Lemma C.7(b)), and the second, summed over the distinct $S'$, is at most $1+e\Upsilon_n$ (Lemma C.6(a); the 1 is
> $J'=\emptyset$). If $|J'|>j_0$ the first factor is at most $(2p)^{s_0}(n+1)^{s_0/2}$ (Lemma C.7(a), which needs no
> eigenvalue condition), and the sum of the second is at most $e\Upsilon_n^{>j_0}$. By (C.1),
> $$\pi(\mathcal U)\le2^{s_0}e\,n^{-2}(1+e\Upsilon_n)+2^{s_0}e\,(2p)^{s_0}(n+1)^{s_0/2}\Upsilon_n^{>j_0}\qquad\text{on }\mathcal G_n.\tag{C.5}$$
> *$Z^{\rm(iv)}$.* $\{S\in\Omega:S\not\supseteq J^{\rm samp}\}\subseteq\{|S|>m^\sharp_n\}\cup\mathcal U$, so
> $Z^{\rm(iv)}\le\pi(|S|>m^\sharp_n)+\mathbf 1_{\mathcal G_n^c}+[\text{right side of (C.5)}]$. Take expectations: Lemma C.2,
> Lemma C.3, and Lemma C.6(b) at $j_1=0$ and $j_1=j_0$, that is $E_e\Upsilon_n\le2K_{s_0,0}c_qr_n$ and, with
> $(2p)^{s_0}\le2^{s_0}n^{As_0}$ and $\frac{j_0+1}2\ge s_0(A+\frac12)+1$ (the role of $j_0$),
> $E_e[(2p)^{s_0}(n+1)^{s_0/2}\Upsilon_n^{>j_0}]\le2K_{s_0,j_0}2^{3s_0/2}c_q^{j_0+1}(\log n)^{(j_0+1)/2}/n$. With
> $(\log n)^{j_0/2}n^{-1/2}\le(j_0/e)^{j_0/2}$ every term is at most a constant times $r_n$.
> *$Z^{\rm(i)}$ under BM($c$).* Now $J^{\rm samp}=S_0$, and every $S\in\Omega\setminus\{S_0\}$ has $|S|>m^\sharp_n$, lies in
> $\mathcal U$, or is a superset with $|S|\le m^\sharp_n$; the supersets have mass at most $e\Upsilon_n$ on $\mathcal G_n$
> ((C.1), Lemma C.6(a)). So $Z^{\rm(i)}$ is at most the bound for $Z^{\rm(iv)}$ plus $e\Upsilon_n$, and
> $e\,E_e\Upsilon_n\le2eK_{s_0,0}c_qr_n$; this is the only term of order $r_n$. Let $C_{\rm FD}$ be the larger constant and
> $n_{\rm FD}:=n_0$. ∎

Check against the signed text. The first paragraph is the proof of the signed Lemma C.9 (lines 639–645) with
$\kappa_n(\mathcal U)\le e\,n^{-2}$ already inserted; the display is the signed display of line 679 without its first
three terms. The expectation of the $j_0$ tail is line 637 with its proof lines 643–645:
$E_e\Upsilon_n^{>j_0}\le2K_{s_0,j_0}(c_q^2\log n/n)^{(j_0+1)/2}$ and
$n^{As_0}(n+1)^{s_0/2}n^{-(j_0+1)/2}\le2^{s_0/2}n^{-1}$. For $Z^{\rm(iv)}$ the signed text takes the union over
$j\in J^{\rm samp}$ of $\mathcal U_j$ and pays a factor $s_0$; $\mathcal U=\bigcup_j\mathcal U_j$, every member of $\mathcal U$
misses some $j\in J^{\rm samp}$, and Lemma C.7(b) applies to it directly, which is how the signed text itself treats
$Z^{\rm(i)}$ (line 677). If $J^{\rm samp}=\emptyset$ then $\mathcal U=\emptyset$ and $Z^{\rm(iv)}=0$, as signed. Count
$2^{s_0}$ per fibre in place of $2^{s_0}-1$: the signed display already uses $2^{s_0}$.

#### A.4.5 Part D: the Markov step written once (A16), and the compressed steps

> **(M)** Let $Z_n\in[0,1]$ be a loss that equals 1 on excluded data sets, with $E^*Z_n\le C_Er_n$ for every $n\ge n_1$,
> where $n_1\ge n_E$. For $\varepsilon>0$ put $K_\varepsilon:=C_E/\varepsilon$ and let $n'_\varepsilon$ be the least $n\ge n_E$ with
> $C_Er_n<\varepsilon$. Then for every $n\ge\max\{n_1,n'_\varepsilon\}$: $K_\varepsilon r_n<1$ (as $r_n$ decreases on $n\ge3$), so
> every excluded data set lies in $\{Z_n>K_\varepsilon r_n\}$, which is therefore the failure event, and by Markov's
> inequality its probability is at most $C_Er_n/(K_\varepsilon r_n)=\varepsilon$.

- Step 5 becomes: "(M) with $Z_n=Z^{(a)}_n$, $n_1=\max\{n_{C_q+1},n_E\}$ and (D.1) is
  $\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n)$ in the sense of the statement; $n_\beta$ is not used. Lemma A.6(3) gives the
  PIP claim. If $J_n=\emptyset$ every model contains $J_n$." (4 lines.)
- Step 6 becomes: "Expectation: (D.1). In probability, and note 7: (M) with $Z_n=Z^{(b)}_n$,
  $n_1=\max\{n_{C_q+1},n_\beta,n_E\}$. Inclusion probabilities: Lemma A.6(1) (unchanged sentence). HPM and MPM:
  unchanged sentence." (8 lines.)
- Index check for (M): in (a) the statement asks for $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$, and $n'_\varepsilon\ge n_E$, so
  this is $\max\{n_1,n'_\varepsilon\}$; in (b) the same with $n_\beta$. $K_\varepsilon$ and $n'_\varepsilon$ are those of note 7.
- Steps 2–3 as one step: "Let $n\ge\max\{3,2s,n_B,n_{C_q+1}\}$. By Lemma B.5 (i)–(iv), (vi), on $\mathcal A_n$:
  $(X,\theta^*)\in\mathcal X_n(p)$ for the constants $(s_0,A,M_E,\varphi_0,g_0,c)$, $c>c_0(s,A)\ge L_*(s_0,A)$, and
  $(X,\theta^*)\in\mathcal X^{\rm BM}_n(p)$ if A7′(b) holds at $n$. On $\mathcal A_n$, $p_{\rm ret}=p$ and
  $Cy^r=X\theta^*+Ce$, so by Lemma A.3 the posterior is $\pi_{X,\theta^*,e}$ off the null event $\{Cy^r=0\}$; hence a.s.
  on $\mathcal A_n$: $Z^{(b)}_n=Z^{\rm(i)}$ and $Z^{(a)}_n\le Z^{\rm(iv)}$ (as $J_n\subseteq J^{\rm samp}_n(c)$, B.5(vi)).
  $e$ is independent of $X^r$, hence of $\mathcal A_n$, $(X,\theta^*)$ and $J^{\rm samp}_n(c)$ (B.5(vii))." (8 lines for
  the present 16.)
- Step 4: unchanged argument; cut the sentence at line 735.
- Step 8: "Note 3" keeps its four sentences; "Note 5" two sentences; "Note 7: (M) in Step 6; $C_E=C^\circ+1$ is an
  existence constant"; "Note 8" one sentence.

### A.5 The frozen constants under Section A

Nothing in Section A touches a statement, an assumption, an event or a constant of the signed proof. For the record,
where each frozen constant enters Parts C and D after Section A:

- $C_*(s_0,A)$: threshold of (G4) (Lemma C.3, unchanged); used in Lemma C.7(b), step "Noise", through $L_*\ge4C_*$.
- $c_0(s,A)=\max_k\max\{4C_*,32[k(A+1)+2]\}$: Step 2 gives $c=C_\beta^2/16>c_0(s,A)\ge L_*(s_0,A)$ (Lemma B.5(vi)).
  $4C_*$: step "Noise". $32[k(A+1)+2]$: step "Conclusion", $L_*/32\ge s_0(A+1)+2$. Strictness $c>L_*$: the $n_0$
  condition $n\ge c/(c-L_*)$, step "Signal".
- $j_0$: window of (F$_\lambda$) in C.4(c) and C.7(b); count in (G4); tail exponent $\frac{j_0+1}2\ge s_0(A+\frac12)+1$
  in the proof of Theorem FD.
- $C_q$: not used in Parts C and D except through the index $n_{C_q+1}$ (Steps 2, 4). Its two windows are Lemma
  B.5(iii), (iv).
- Every $C_\beta>C_{\rm sel}(s,A)$: only $c>c_0(s,A)$ is used, with $C_{\rm FD}$, $n_{\rm FD}$ depending on $c$. Unchanged.
- Theorem FD keeps its two bounds and two classes, so the Lean black box `FDConclusion` (`ThmS/Integrate.lean`) and
  the six signed mains are untouched. Section A needs no Lean change.

---

## B. Exact citations

**B1. Lemma C.1(a), both tails.** Source: B. Laurent and P. Massart (2000), "Adaptive estimation of a quadratic
functional by model selection", *Ann. Statist.* 28(5), 1302–1338, Lemma 1 (§4.1). Statement as I recall it: for
$Y_1,\dots,Y_D$ i.i.d. $N(0,1)$, $a_1,\dots,a_D\ge0$ and $Z=\sum_ia_i(Y_i^2-1)$, for every $x>0$:
$P(Z\ge2|a|_2\sqrt x+2|a|_\infty x)\le e^{-x}$ and $P(Z\le-2|a|_2\sqrt x)\le e^{-x}$. With $a_i=1$, $i\le d$
($|a|_2=\sqrt d$, $|a|_\infty=1$) this is exactly the first two displays of Lemma C.1(a). Hypotheses to check: independent
standard normal coordinates (ours: $\chi^2_d$ is by definition such a sum); $a_i\ge0$; $x>0$. The other two claims of
C.1(a) ($d+2\sqrt{dx}+2x\le2d+3x$; monotonicity in $d$) and all of C.1(b) stay proved. Saving: 6 lines (477–481).
**Status: NOT VERIFIED against the source.** I have no access to the paper here, and the repo records the same gap
twice: `Docs/Theory/legacy_pre_v3/_audit/PLAN.md:48` ("rests on recall, not access; kept unverified") and
`Docs/Theory/proofs/T03_A2_selection_consistency/review/CHANGES_v1_to_v2.md:7` (attribution removed, bounds proved in
full). Under rule 2 it counts only after someone reads Lemma 1 in the PDF. Lean already has both tails proved
(`Probability/ChiSquare.lean`, `ThmS/FD/Chi.lean`), so the citation saves paper lines only.

**No other exact citation exists for Parts C and D.** Checked and rejected: (i) the truncated moment of C.1(b) is a
density integral, shorter than any citation; (ii) the Fubini step of Step 4 is elementary; (iii) no published
selection-consistency theorem has this posterior (Beta$(1,p)$ size prior with cap $K$, slab $n\sigma^2(X_S^\top X_S+I)^{-1}$,
IG$(0.01,0.01)$ on a standardised response) with these constants, so nothing replaces Theorem FD or a lemma of it.
(iv) Stirling's lower bound (NIST DLMF 5.6.1) states no step of the signed proof; it belongs to the route change C1.

---

## C. Route changes: options for the owner only (not adopted, not developed)

Each would be a different argument at one step, a different good event, or a different decomposition. Savings are on
top of Section A. The appendix at the end keeps the derivations I had before the owner rule arrived, for the record.

**C1. Denominator of Lemma C.2 by the closed form (lead note L1; re-derived independently, agrees).** (C.2) gives
$m^c_{b_+}(S_0)$ in closed form, and $\Gamma(\nu)x^{-\nu}e^x\ge e^{-1/2}\nu^{-1/2}$ for every $x>0$, so (C.4) holds for every
$e$. The event $\{E'\le2N\}$, the window $I$, Taylor's formula, $c'_{\rm IG}$ and $n\ge16$ go. The Gamma bound has a
two-line proof (appendix), so no citation is needed. Saving ≈ 10 lines; Lean: most of `FD/SizeDen.lean` (344 lines).
Risk: a new proof of step (C.4); $C_T$ changes (existence constant); checked by one seat.

**C2. Scale event merged into $\mathcal G_n$ (lead note L1.4; agrees).** On $\mathcal G_n$, $b\le6b_0(M+1)$ is Lemma
C.4(a), and $\|y_c\|^2\ge\|(I-P_{S_0})e_c\|^2\ge N/2$ by (G1), (G2), so $b\ge b_0/2$: $\mathcal G_n\subseteq\mathcal B_n$. The
Chebyshev paragraph goes; Lemma C.2 moves after the good event and bounds $E_e[\pi(|S|>m^\sharp_n)\mathbf 1_{\mathcal G_n}]$.
Saving ≈ 8 lines (C1 and C2 together bring C.2 from 34 to about 15); Lean: `FD/SizeScale.lean` (180 lines). Risk: the
decomposition of the size-tail expectation and the lemma order change. Borderline: half of it is a duplicated estimate
(the upper bound on $b$ is proved twice in the signed text), so the lead may rule it kind K2.

**C3. (G2) replaced by one event for $S_0$ (lead note L2; agrees).** (G2) is used only in C.4(b), for $T\supseteq S_0$,
and $\|P_{S_0\cup J}e_c\|^2=\|P_{S_0}e_c\|^2+\chi^2_J$. So (G3) plus "$\|P_{S_0}e_c\|^2\le2s_0+3\log n$" suffices. Saving
≈ 2 lines. Risk: changes the good event; $\delta_n$ changes by a bounded term.

**C4. (G4) is implied by (G3) and the event of C3, with the frozen $C_*$ (new; corrects lead note L2).** For an
underfitting $S$ with $|J'|\le j_0$: $N_S\le\|P_{S'}e_c\|^2=\|P_{S_0}e_c\|^2+\chi^2_{J'}$. With (G3) at its unrounded
threshold $5j+3j\log p+3\log n$ this is at most $(3Aj_0+6)\log n+5j_0+2s_0\le C_*\log n$ for $n\ge n_0$, because
$C_*-3Aj_0-6=5s_0+3\log(j_0+1)-3>0$. Saving ≈ 6 lines; Lean: the (G4) half of `FD/GoodG34.lean` (≈ 100 lines). Risk:
changes the good event and the union-bound structure; $C_*$ is then "a sufficient constant" and no longer visibly the
chi-square bound for the rivals, which the paper may want to keep readable; a new $n_0$ condition.

**C5. A two-sided bound on $Q^c_T$ and a monotone substitution.**
$\|(I-P_T)y_c\|^2\le Q^c_T\le\|(I-P_T)y_c\|^2+\frac2{n+1}\|y_c\|^2$ (right side when $\lambda_{\min}(G_T)\ge1$) replaces the
$\eta_n$ corrections, C.4(c), (d) and $E_n$; in C.7(b) monotonicity of $u\mapsto\frac{u+\bar\epsilon}{u+V}$ replaces the
case analysis and $\min(V_S/8,n/5)$, and gives $\ell(S)/\ell(S')\le e^{2(M+1)}n^{-s_0(A+1)-4}$. Saving ≈ 10 lines. Risk:
different algebra in C.5 and C.7(b); constants $e^{8(M+1)}$ in place of $e$ (existence constants only).

**C6. One loss.** $Z:=\pi(S\not\supseteq J^{\rm samp})+\pi(S\supsetneq S_0)\in[0,1]$; Theorem FD states $E_eZ\le C_{\rm FD}r_n$
on $\mathcal X_n(p)$; $Z^{(a)}_n\le Z$ always and $Z^{(b)}_n=Z$ when $J_n=S_0$. The class $\mathcal X^{\rm BM}_n(p)$ goes.
Saving ≈ 4 lines (2 in C, 2 in D). Risk: changes the statement of Theorem FD, which is internal but is the Lean black
box `FDConclusion`.

**C7. Statement-level options (owner).** (i) Move the proofs of notes 3 and 5 out of the proof of Theorem 2 (Step 8;
with Lemma A.7): ≈ 8 lines here, 9 in Part A; the notes are part of the signed text (lead note L3). (ii) If A7′(a) held
on sets of size $O(\log n)$ the split at $j_0$ would go (C.7(a), second term of (C.5), ≈ 10 lines): a stronger
assumption. (iii) By-products that would improve constants but change the frozen text, with no line saving: with C5
the factor 32 in $c_0$ could be 16; with C4 $C_*$ could be smaller. (iv) Fixing $s_0$ (no maximum over $s_0'\le s$ in
Step 4): 2 lines, a weaker statement.

**Not available even as an option.** (a) Dropping the size cutoff $m^\sharp_n$: the density argument of C.2 is the only
tool for models beyond $O(\log n)$ predictors, where A5 gives no floor. (b) Using the density argument for supersets
too: it loses the factor $(n+1)^{-j/2}$ and cannot give $r_n$. (c) Dropping the truncation at $\tau_j$:
$E\,e^{\chi^2_j/2}=\infty$. (d) Dropping (F$_w$): the determinant factor for supersets with $j_0<|J|\le m^\sharp_n$ needs
it. So the three-regime skeleton (size tail, supersets, underfitting with the $j_0$ split) is minimal as it stands.

---

## D. Risks and unverified points

1. **UNVERIFIED (second seat needed):** every check in A.4 was done by me alone. The three places where a statement
   is reworded and an error could hide: (a) C.4(d) under the weaker hypothesis $B\ge N/2$ (A.4.1); (b) the redefined
   $\Upsilon_n$, $q_n$ and the equivalence of the $n_0$ condition (A.4.2); (c) $\mathcal U$ in place of
   $\bigcup_j\mathcal U_j$ for $Z^{\rm(iv)}$ (A.4.4).
2. **UNVERIFIED:** line counts "after A" are estimates (±10%). Only the texts in A.4 were drafted; the blocks marked K5
   were counted, not rewritten.
3. **UNVERIFIED:** citation B1 (Laurent–Massart Lemma 1) against the source; see Section B.
4. **UNVERIFIED:** A5 and A13 cut remarks; I did not check whether the main text of the paper or
   `B2_result_remarks.tex` points to them. My search of `t3/THM3.md`, `b1/COR2G.md`, `cor3/COR3.md`, `t4/THM4.md`,
   `t5/THM5.md` found no reference to THM2's Part C lemmas or to Theorem FD, and no Lean file outside `ThmS/` imports
   `ThmS/FD`; the lead's label graph (`TARGET_MAP.md` §1) says the same for the tex. I did not read those files in full.
5. **UNVERIFIED:** Lean figures. I read file headers and declaration lists of `Lean/SmcBvs/ThmS/FD/*` (4744 lines) and
   `Lean/PAPER_DELTA_thm2.md`, not the proofs. Section A is presentation only on the Lean side (same lemmas, same
   event), so I expect at most `FD/Threshold.lean`-level bookkeeping savings there; the Lean line savings quoted in
   Section C are file sizes, not measured deltas.
6. Section C items are derived by one seat and are options only. The one I am least sure a reader would accept without
   a careful check is C4 (the inequality $5j_0+2s_0\le(5s_0+3\log(j_0+1)-3)\log n$ is true for large $n$ for every
   $(s_0,A)$, but it makes $n_0$ grow like $e^{2A}$).
7. Not a risk, a note: the Lean proof already differs from the paper at two points of C.2 (R2: scale event by
   exponential tails; G-C2: window by $\log v\le v-1$) and at C.1(a) (G-C1). None shortens the paper.

## E. The Part B interface

Lemma B.5 (o)–(vii) is kept. What Parts C and D use: (o) in Step 4; (i) for $p_{\rm ret}=p$, $s_0\le K$; (ii) (E), in the
scale event and $\bar\rho$ of C.2 and in C.4(a); (iii) (F$_\lambda$) at $J=\emptyset$ and at $|J|\le j_0$; (iv) (F$_w$) for
$|J|\le m^\sharp_n$; (vi) for $c>L_*$, $J_n\subseteq J^{\rm samp}_n(c)$ and BM($c$); (vii) for Fubini. (v) is used only
inside B.5. I looked for an interface that would shorten the core and found none: the core needs exactly one energy
bound, one fixed floor on the $j_0$ window, one weak floor on the $m^\sharp_n$ window, and the sample beta-min. One
remark for whoever holds Part A: $m^\sharp_n$ is defined as a minimum and then only its upper bound is used, so an
explicit cutoff $s_0+\lceil(\log\binom p{s_0}+\frac{s_0+2}2\log n)/\log2\rceil$ clipped at $K$ would serve; that is an
internal object, but it is shared with Theorem 1's cutoff in Lean (`PAPER_DELTA_thm2.md` R4), so I leave it.

---

## Appendix. Derivation notes for Section C (done before the owner rule; kept for the record, not developed further)

**C1, C2 (size tail in about 15 lines).** On $\mathcal G_n$, $b_-:=b_0/2\le b\le b_+:=6b_0(M+1)$. For $S\in\Omega$,
$\pi(S)\le\frac{w(|S|)}{w(s_0)}\cdot\frac{h_S(y_c)}{k(y_c)}$ with $h_S(x):=D_S^{-1/2}(2b_-+Q^c_S(x))^{-\nu}$ and
$k:=D_{S_0}^{-1/2}(2b_++Q^c_{S_0}(y_c))^{-\nu}$ (the score decreases in $b$).
(1) $\int_{\mathbb R^N}h_S=\pi^{N/2}\Gamma(0.51)(2b_-)^{-0.51}/\Gamma(\nu)=:I$ for every $S$: write
$B^{-\nu}=\Gamma(\nu)^{-1}\int_0^\infty u^{\nu-1}e^{-uB}du$, use Tonelli and $\int D_S^{-1/2}e^{-uQ^c_S(x)}dx=(\pi/u)^{N/2}$
(Lemma A.1 integrated over $Y$, $v=1/(2u)$), and $\nu-N/2=0.51$. Hence $E_e[h_S(y_c)/f_0(y_c)]=I$.
(2) $Q^c_{S_0}\le E'+\bar\rho$ for every $e$ (signed lines 510–512). With $x:=b_++(\bar\rho+E')/2$:
$k/f_0(y_c)\ge D_{S_0}^{-1/2}(2\pi)^{N/2}2^{-\nu}e^{-b_+-\bar\rho/2}\,x^{-\nu}e^x$, and $x^{-\nu}e^x\ge\nu^{-\nu}e^\nu$ (minimum of
$x-\nu\log x$ at $x=\nu$) $\ge e^{-1/2}\nu^{-1/2}/\Gamma(\nu)$ by (3).
(3) $\Gamma(\nu)\ge e^{-1/2}\nu^{\nu-1/2}e^{-\nu}$ for $\nu>0$: with $g(t):=\nu\log t-t$, $g'(\nu)=0$ and $g''(t)=-\nu/t^2\ge-1/\nu$
for $t\ge\nu$, so $g(t)\ge g(\nu)-\frac12$ on $[\nu,\nu+\sqrt\nu]$ and $\Gamma(\nu+1)\ge\int_\nu^{\nu+\sqrt\nu}e^{g}\ge\sqrt\nu\,e^{-1/2}\nu^\nu e^{-\nu}$.
(4) So $E_e[\mathbf 1_{\mathcal G_n}h_S(y_c)/k]\le I/\inf(k/f_0)=D_{S_0}^{1/2}\,\Gamma(0.51)\,b_-^{-0.51}e^{b_++(\bar\rho+1)/2}\sqrt\nu$
(using $2^{\nu-N/2}(2b_-)^{-0.51}=b_-^{-0.51}$), and $\nu\le n$. Summing over $|S|>m^\sharp_n$:
$E_e[\pi(|S|>m^\sharp_n)\mathbf 1_{\mathcal G_n}]\le C_T'\sqrt n\,(n+1)^{s_0/2}R_{m^\sharp_n}\le C_T'2^{s_0/2}n^{-1/2}$. The cutoff
$m^\sharp_n$ and Lemma A.5(d) are unchanged.

**C4 (arithmetic).** (G3) from Lemma C.1(a) with $x_j=j(\log p+1)+\log n$: threshold
$2j+3x_j=5j+3j\log p+3\log n\le\tau_j$. Event for $S_0$: $\|P_{S_0}e_c\|^2\le2s_0+3\log n$ off probability $1/n$. Then for
$|J'|=j\le j_0$: $N_S\le2s_0+3\log n+5j_0+3Aj_0\log n+3\log n$, and
$C_*\log n=(3Aj_0+5s_0+3\log(j_0+1)+3)\log n$; the difference is $(5s_0+3\log(j_0+1)-3)\log n-5j_0-2s_0\ge0$ for
$n\ge n_0(s_0,A)$ (coefficient $\ge5+3\log5-3>0$, as $j_0\ge4$). For $J'=\emptyset$: $N_S\le2s_0+3\log n\le C_*\log n$.

**C5 (arithmetic).** With $R:=\|(I-P_{S'})e_c\|^2\le\|e_c\|^2$, $\bar\epsilon:=8(M+1)$: $Q^c_{S'}\le R+\bar\epsilon$,
$Q^c_S\ge R+V_S$, so the last factor of (C.1) is at most $\big(\frac{u+\bar\epsilon}{u+V_S}\big)^\nu$, $u:=2b+R$. For
$V_S\ge V_0:=\frac{L_*}4\log n\ge\bar\epsilon$ this increases in $u$ and decreases in $V_S$; with
$u\le\bar u:=12b_0(M+1)+N+3\sqrt{N\log n}$, $\bar u+V_0\le2N$ and $\nu\ge N/2$ it is at most
$\exp\{-(V_0-\bar\epsilon)/4\}=e^{2(M+1)}n^{-L_*/16}$, and $L_*/16\ge2s_0(A+1)+4$. For supersets:
$\frac{2b+Q^c_{S_0}}{2b+Q^c_S}\le1+\frac{\chi^2_J+\bar\epsilon}{N(1-\delta_n)}$ with $Q^c_S\ge\|(I-P_{S_0})e_c\|^2-\chi^2_J$.
