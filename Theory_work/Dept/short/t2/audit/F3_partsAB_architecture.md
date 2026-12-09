# F3: Parts A and B of Theorem 2 (path graph, same-proof shortenings) and the one-copy architecture for the tools

F3, Team T2, CP-A phase, 2026-12-08. Design only; no file other than this one was written.
Sources read in full: `TEAM_RULES.md` (with OWNER RULE and SCOPE), `BRIEF.md`, `Dept/t2/THM2.md`; from the appendix:
`A0c_tools.tex`, `A0d_cited.tex`, `A0e_design.tex`, `A0i_cited_proofs.tex` l.1–444, and the citing passages of
`A1`, `A3`, `A4` (both parts), `A5`, `A7` (line numbers below are tex lines of those files; "md l." = line of THM2.md).

Classes used (TEAM_RULES): **SAME-PROOF** (kind: tangent / duplicate / inline / bookkeeping / writing), **CITATION-EXACT**,
**ROUTE-CHANGE** (owner option, not developed). Things I could not check are marked **UNVERIFIED**.

**Lengths now.** Part A: md l.171–279 (109 lines) = `A2_thm2.tex` l.43–203 (161). Part B: md l.281–430 (150 lines) =
tex l.204–388 (185). Lemma C.1: md l.472–483 (12) = tex l.434–452 (19).

---

# PART I. Parts A and B of Theorem 2

## I.0 Path graph: what Parts C and D consume, clause by clause

```
A1 (i.i.d. rows), A4 on single predictors ──► B.1 ──► B.2 (E_1) ──┐
A4 on sets ≤ q_n ──► B.1(ii) ──► B.3 (E_2) ──────────────────────┤──► identity (B.1) ──► B.5(iii) [A7'(a)]  = (F_λ)
A6, A7'(a) at J=∅ ──► B.4 ──► B.5(ii) = (E)                      │                  └─► B.5(iv)  [A5, A.5(d), A3] = (F_w)
E_1 ──► B.5(i), (v) ──► (vi) [threshold of A7'] = J_n ⊆ J^samp, BM(c);   B.2, B.3 ──► (o), (vii)
        B.5 (o)–(vii) ──► Step 2 (class membership) ──► Theorem FD (Part C) ──► Step 4 (Fubini) ──► Steps 5–7
A.1 ──► A.2 ──► A.3 ──► Steps 1, 3;     A.1, A.4, A.5 ──► Part C;     A.6 ──► Steps 5, 6;     A.7 ──► note 3 only
```

**Part A.** ON = on the path to §1.2–§1.3. NOTES = needed only by §1.4. OFF = consumed by nothing.

| item | consumed by | class |
|---|---|---|
| A.1 integral identity (general $a$, $v$) | A.2; Lemma C.2, display (C.2) (with $a=N$, $\mathsf A=X_{c,S}$) | ON |
| A.1 minimum formula, $Q\ge0$ | A.2 (rate $b_0+Q_S/2>0$); C.2 denominator ($Q^c_{S_0}\le E'+\rho$) | ON |
| A.2 closed form | (C.1); A.3; Step 3 | ON |
| A.2 last sentence (md l.197, "The shape $\nu$ …") | nothing | OFF (tangent) |
| prior identity after A.2 (md l.199–200) | nothing in §1.2–§1.3; it justifies a descriptive sentence of §1.1 | OFF for the conclusions |
| A.3(i) / A.3(ii) | Step 1 / Step 3 | ON |
| A.4(a) $\mathsf M=h(\mathsf A\mathsf A^\top)$ | proofs of (b), (c), (d) only | ON (internal) |
| A.4(b) $0\preceq\mathsf M\preceq\frac n{n+1}P$ | C.4(b), C.5, C.7(b) | ON |
| A.4(c) lower bound under a floor | C.4(c), C.5, C.7(b) | ON |
| A.4(d) monotone in the column set | C.5 (left inequality), C.7(a); A.7 | ON |
| A.4(e) $D\le(n+1)^k$ | C.2 (assembly) | ON |
| A.4(e) "$1\le D$" | nothing | OFF (half a clause) |
| A.4(e) $D'/D\le(n+1)^j$ | C.7(a); A.7 | ON |
| A.4(e) $D'/D\ge f(g)^j$ | C.5 (the factor $(n+1)^{-j/2}$ that gives the rate) | ON |
| paragraph after A.4 (md l.235–236) | restates (d), (e) for $X_S$ | bookkeeping |
| A.5 ratio, (a) | C.7(a) | ON |
| A.5(b) | A.5(d) only | ON (internal) |
| A.5(c), last bound | C.6(b) | ON; the case $s_0=0$ is OFF for Thm 2 (Part C has $s_0\ge1$) |
| A.5(d) | C.2 at $m=m^\sharp_n$; $C_m$ (after C.3); B.5(iv) | ON |
| A.6(1), "in particular" (PIP) | Step 6 (PIP inequality of (b)) | ON |
| A.6(1), general set $B$ | note 5 | NOTES |
| A.6(2) / A.6(3) | Step 6 (HPM, MPM) / Step 5 | ON |
| paragraph after A.6 (md l.267–269, extension by zero) | Step 6 | ON (one clause is enough) |
| A.7 rate lower bound | note 3 | NOTES |

**Part B.**

| item | consumed by | class |
|---|---|---|
| B.1(i) | B.1(ii); B.2 (tail of $\bar Z$) | ON |
| B.1(ii) | B.1(iv); B.3 "One direction" | ON |
| B.1(iii) | only to derive $L\ge1$ (B.2, B.3) and $K\ge1$ in (iv) | **redundant: A4 already says "a fixed $L\ge1$"** |
| B.1(iv) | B.2 | ON, but it is the $a=0$ case of an estimate redone inside B.3 (item S7) |
| B.2 lower half ($\hat s_j^2\ge\frac12\operatorname{Var}$), all $j$ | B.5(i) ($p_{\rm ret}=p$), (v) | ON |
| B.2 upper half ($\hat s_j^2\le2\operatorname{Var}$), all $j$ | B.5(ii) ($|\theta^*_j|\le\sqrt2b_j$); (B.1) ($\|\tilde u\|^2\ge\frac12\|u\|^2$) | ON |
| B.3 lower isometry | (B.1), hence B.5(iii), (iv) | ON |
| B.3, upper tail at the net points | the net step (bound on $\beta$) | ON |
| B.3, degenerate directions (kernel of $\Gamma^w$, Moore–Penrose root) | nothing: under the hypothesis of B.5, A5 holds at $n$ on all sets of at most $q_n$ predictors, so $\Gamma_T\succ0$ | OFF (generality beyond the statement) |
| B.3 measurability | B.5(vii) | ON |
| B.4 | B.5(ii) only | ON, single use |
| B.5(o) | Step 4 (with $n_{A,L}$: only "$P(\mathcal A_n^c)\le r_n$" is consumed); note 3 (only "$\to1$") | ON |
| B.5(i) | Steps 2, 3 | ON |
| B.5(ii) (E) | class; any fixed $M_E$ would do | ON |
| B.5(iii) (F$_\lambda$) | class; needed exactly up to $|J|\le j_0$; "$\varphi_0\le\frac12$" is not used (Part C asks $\varphi_0\le1$) | ON |
| B.5(iv) (F$_w$) | class; needed up to $|J|\le m^\sharp_n$ | ON |
| B.5(v) | (vi) only, and only for $j\in S_0$ | ON (internal) |
| B.5(vi) | Step 2 ($c>L_*$), Step 3 ($J_n\subseteq J^{\rm samp}$), BM($c$) | ON |
| B.5(vii) | Steps 3, 4 (Fubini) | ON |
| parenthesis md l.416–417; closing paragraph md l.429–430 | nothing | bookkeeping |

Every clause of B.5 is needed. The only clause stronger than its use is (o): Step 4 weakens the exponential bound to
$r_n$ at once; it costs nothing. The frozen window is respected throughout: A4, A5 are used only on sets of at most
$q_n\le(C_q+1)\log n$ predictors.

## I.A Same-proof shortenings of Parts A and B

All items keep the skeleton, the events $\mathcal E_1$, $\mathcal E_2(q_n)$, $\mathcal A_n$, the lemma roles and every
constant of the statement. Savings in lines of THM2.md (tex ≈ ×1.3).

| id | class (kind) | location | what | proposal | saving | risk / re-check |
|---|---|---|---|---|---|---|
| S1 | SAME-PROOF (tangent) | A.7, md l.271–279; tex l.188–203 | serves note 3 only | move A.7 out of Part A into the notes block of Part D (Step 8), next to its single use | Part A −9 (moved, not deleted; deleted from §A.1, see Part II row 10) | none |
| S2 | SAME-PROOF (tangent) | md l.197 last sentence; l.199–200 | remark on the shape; identity for the two descriptions of the prior | cut from the proof; if wanted, the identity is one line in the model section | −3 | the Beta-mixture sentence of §1.1 then has its proof outside the appendix proof: lead's call |
| S3 | SAME-PROOF (bookkeeping) | md l.235–236, l.267–269 | application paragraphs after A.4 and A.6 | one clause inside each statement ("applied to $\Pi(\cdot\mid D_n)$ extended by zero") | −3 | none |
| S4 | SAME-PROOF (duplicate: repeated hypothesis) | B.1(iii) md l.289, 294–295; "$L\ge1$" md l.302, 319 | $L\ge1$ is re-derived twice although A4 gives it | put "$L\ge1$" in the hypotheses of B.2, B.3 (it is in A4); drop B.1(iii) and "$K\ge1$" from (iv) | −3 | B.1(iii) has no other use in Parts B–D (checked) |
| S5 | SAME-PROOF (inline) | B.4, md l.354–360 | lemma used once, in B.5(ii) | inline its 2-line proof into the proof of (ii) (this is how `lem:B-floor` Step 2 already reads) | −4 | none |
| S6 | SAME-PROOF (tangent: dead generality) | B.3 "Reduction", md l.324–329 | kernel of $\Gamma^w$, range $R$, Moore–Penrose root | add to B.3 the hypothesis "$\Gamma_T\succ0$ for $|T|=q'$" (true in B.5: A5 at $n$); then $R=\mathbb R^{1+q'}$, $B=(\Gamma^w)^{-1/2}\hat W(\Gamma^w)^{-1/2}$; the rest verbatim | −4; "Moore–Penrose" leaves §8 | changes the hypothesis of B.3. Thm 2: fine. For the shared copy `prop:B-conc`(c): Thm 1 has A5 on the same sets (`A1_thm1.tex` l.71); Cor 3 not checked (**UNVERIFIED**, see LATER). T1 co-signs |
| S7 | SAME-PROOF (duplicate estimate) | B.1(iv) md l.289–298; B.2 md l.306–308; B.3 md l.336–340 | the Chernoff bounds for $n^{-1}\sum Z_i^2$ in B.2 are the case $a=0$, $u=e_j$ of the "One direction" bounds of B.3; B.1(iv) is the case $a=0$ of the two moment-generating bounds inside B.3 | state the one-direction bound once (before B.2) and use it in B.2 and B.3; delete B.1(iv) and the two computations of B.2. Algebra below | −8 | internal constants change: $c_1=1/576\to1/6912$, upper window of B.3 $2\to\frac43$. Statement constants untouched. Lean: `Design/B1.lean` numerals change. Lead's call |
| S8 | SAME-PROOF (bookkeeping) | B.5(iii), (iv), md l.405–407, 411–415 | the size check $|T|\le q_n$ is done twice with two computations | one check for both (algebra below) | −3 | arithmetic to be re-checked once |
| S9 | SAME-PROOF (bookkeeping) | B.5, md l.378, 392, 416–417, 425–430 | (v) is used only in (vi); "(Only the size clipped at $p$ …)"; closing paragraph; "$\varphi_0\le\frac12$" | fold (v) into the proof of (vi); cut the parenthesis (it is in §6.3) and the closing paragraph; (vii) in two lines | −5 | Cor 2G quotes "(v)" by content, not by label (`A4_cor2g_part1.tex` l.725, 741): unaffected |
| S10 | SAME-PROOF (writing) | Parts A, B | tightening only | — | −5 | none |
| — | not done | A.5(c), case $s_0=0$ | dead for Thm 2 alone | **keep**: the shared copy must serve Thm 1 ($s_0=0$ allowed, `lem:B-aux-tail`(c)) | 0 | — |

**Algebra for S7.** Keep B.3's setting: $X=a+Y$, $a^2+\sigma^2=1$, $EX^4\le128L^4$, $EX^{2k}/k!\le\frac32(8L^2)^k$ ($k\ge2$).
Lower tail unchanged: $P(n^{-1}\sum X_i^2\le\frac45)\le e^{-n/(6400L^4)}$. Upper tail at $\frac43$ instead of $2$: for
$0\le\lambda\le1/(16L^2)$, $Ee^{\lambda X^2}\le e^{\lambda+192\lambda^2L^4}$, so
$P(n^{-1}\sum X_i^2\ge\frac43)\le\exp\{n(-\lambda/3+192\lambda^2L^4)\}=e^{-n/(6912L^4)}$ at $\lambda=1/(1152L^4)\le1/(16L^2)$.
*B.2 from it* ($a=0$, $X=Z=\zeta_{ij}$): off three events of total probability $\le e^{-n/(6400L^4)}+e^{-n/(6912L^4)}+2e^{-n/(8L^2)}\le4e^{-n/(6912L^4)}$,
$\frac45<W<\frac43$ and $|\bar Z|<\frac12$, so $n(W-\bar Z^2)\ge0.55n\ge\frac{n-1}2$ and $n(W-\bar Z^2)\le\frac43n\le2(n-1)$ ($n\ge3$): $\mathcal E_1$ with $c_1:=1/6912$.
*B.3 net step with the window $[\frac45,\frac43]$:* $\beta\le\sqrt{4/3}+\beta/10$, so $\beta\le1.2831$;
$\|\xi\|_B\ge0.8944-0.1284=0.7660$, $\xi^\top B\xi\ge0.586\ge\frac12$. *Union bound:* per direction $2e^{-n/(6912L^4)}$; need
$(\log2+2+2\log21)c_2\le1/6912$, i.e. $8.79\times10^{-5}\le1.447\times10^{-4}$: holds with $c_2=10^{-5}$. $c_2\le c_1$ still holds, so (o) is unchanged.

**Algebra for S8.** $s_0+j_0\le(2A+2)s+2$ and $s_0+m^\sharp_n\le2s+1+\frac{sA+s/2+1}{\log2}\log n$ (as now). Both are at most
$B_n:=2s+2+\frac{2sA+2s+1}{\log2}\log n$ (use $\log n/\log2\ge1$). And
$C_q\log n-B_n=\frac{2s+7}{\log2}\log n-(2s+2)>0$. So in (iii) and (iv) alike $|T|\le\min\{p,\lceil C_q\log n\rceil\}=q_n$.

### Old ↔ new correspondence (Section A only)

| old | new | status |
|---|---|---|
| A.1 slab integral | A.1 | kept |
| A.2 closed form | A.2 | kept, compressed (S2) |
| A.3 invariance | A.3 | kept |
| A.4 smoother and determinant | A.4 | kept, compressed (S3) |
| A.5 prior weights, cutoff | A.5 | kept |
| A.6 posterior summaries | A.6 | kept, compressed (S3) |
| A.7 rate lower bound | lemma of the notes block (Step 8, note 3) | cut from the path as tangent (S1); text kept there |
| B.1 scalar facts | B.1 (i), (ii) + the one-direction bound | kept, compressed (S4, S7) |
| B.2 sample variances | B.2 | kept, compressed (S7): same event, same union over $j$ |
| B.3 lower isometry | B.3 | kept, compressed (S6, S7): same reduction, one direction, net, union |
| B.4 SNR and floor on $S_0$ | proof of B.5(ii) | inlined into B.5 (S5) |
| B.5 design event and floors | B.5 (o)–(iv), (vi), (vii) | kept, compressed (S8, S9); (v) inlined into (vi) |

### Target length from Section A alone

| | now (md / tex) | after Section A (md / tex, est.) |
|---|---|---|
| Part A | 109 / 161 | ≈ 92 / ≈ 136 (9 md lines of A.7 move to the notes block) |
| Part B | 150 / 185 | ≈ 120 / ≈ 148 |
| total | 259 / 346 | ≈ 212 / ≈ 284 (−18%; about one page of the 15) |

If S7 is declined: Part B ≈ 128 md. If S6 is declined: +4. Section A is small because Parts A and B are already tight:
their weight in the appendix comes from being printed twice (Part II).

## I.B Exact citations

| id | step | source | match | saving | verdict |
|---|---|---|---|---|---|
| X1 | C.1(a), the two chi-square tails (md l.477–481) | Laurent and Massart (2000), *Ann. Statist.* 28, 1302–1338, Lemma 1 (inequalities (4.3), (4.4)): $Y_i$ i.i.d. $N(0,1)$, $a_i\ge0$, $Z=\sum a_i(Y_i^2-1)$; for $x>0$, $P(Z\ge2|a|_2\sqrt x+2|a|_\infty x)\le e^{-x}$, $P(Z\le-2|a|_2\sqrt x)\le e^{-x}$ | exact with $a_1=\dots=a_d=1$ ($|a|_2=\sqrt d$, $|a|_\infty=1$). Hypotheses: standard normal, $a_i\ge0$, $x>0$: all hold. The proof step is the same Chernoff computation | −4 md (−6 tex), in Part C | **CITATION-EXACT.** Already the paper's own citation (`A0i_cited_proofs.tex` l.97). Statement recalled from memory; page and equation numbers **UNVERIFIED** against the PDF (DOI 10.1214/aos/1015957395). Costs the line "cites no paper" of THM2 §8 |
| X2 | B.1(i)–(ii) | Boucheron, Lugosi, Massart (2013), *Concentration Inequalities*, §2.3 and Theorem 2.1: centred $X$ with sub-Gaussian tails of variance factor $v$ has $EX^{2q}\le2\,q!\,(2v)^q$ | exact for (ii) with $v=\kappa^2$; needs $EY=0$ said (it follows from the hypothesis) | −3 md | available, **not recommended** (4 lines saved for one more hypothesis to state; wording **UNVERIFIED**) |
| X3 | B.3 net size $21^r$ | Vershynin (2018), *High-Dimensional Probability*, Cor. 4.2.13 ($\varepsilon$-net of the sphere of size $\le(1+2/\varepsilon)^d$) | exact at $\varepsilon=\frac1{10}$ | −1.5 md | **not recommended** (the inline proof is two lines; numbering **UNVERIFIED**) |
| — | B.2 + B.3 as a whole | Vershynin (2018), Thm 4.6.1 / Ex. 4.7.3 | **not exact**: $\psi_2$-norm hypothesis, operator-norm conclusion, unnamed absolute constants; our step is a lower bound for the augmented vector with $c_2=10^{-5}$ | — | would be a ROUTE-CHANGE (R4) |

Nothing else in Parts A, B is citable exactly (Gaussian integrals and interlacing are already "elementary facts", §8).

## I.C Route changes: options for the owner only (not developed)

- **R1. One concentration statement.** Cor 2G already proves it: `A4:lemE3` with `A4:lemB` (`A4_cor2g_part1.tex`
  l.177–263): a two-sided bound for $n^{-1}\sum(w^\top\zeta_i)^2$ and a bound for the mean, uniform over sparse $w$,
  by one Bernstein bound and one net; $\mathcal E_1$, $\mathcal E_2(q)$ and Thm 1's $\mathcal E_0$ then hold on one
  event (its item (ii)). In Thm 2 it would replace B.1–B.3, make B.4 unnecessary ($\|\mu\|^2\le2n\bar\kappa$ directly
  from A6) and give $P(\mathcal A_n^c)\le1/n$. I checked that $\varphi_0=\varphi/2$, $g_0=c_\psi/8$, $c=C_\beta^2/16$
  survive at level $\delta=\frac18$. Saving: Part B ≈ 120 → ≈ 70 md lines, and ≈ 150 more tex lines in the shared tools.
  Risk: a different good event and net, needs $\Gamma_T\succ0$ (A5), new Lean design module.
- **R2. Drop $\mathcal E_1$ as a separate event.** On the event of B.3 the net step already bounds every sparse
  direction from both sides ($\beta^2$ above), and coordinates are sparse directions; B.2 and its union over $p$ would
  go (≈ −15 md). Needs a narrower window to keep the budget $16=2\times4\times2$. Different good event. Contained in R1.
- **R3. The signal without the sample-variance loss; $C_{\rm sel}$ has a factor 2 of slack.** For $j\in S_0\setminus S$,
  $\theta^*_j\operatorname{sd}(x_j)/\hat s_j=\beta^*_j\operatorname{sd}(x_j)$ exactly, so the identity of B.5 and
  $\mathcal E_2$ give $\Delta_S\ge\frac n2\varphi^2b_j^2\ge\frac{C_\beta^2}4\log n$ for $j\in J_n$, against
  $\frac{C_\beta^2}{16}(1-\frac1n)\log n$ now. The same proof would then run with $C_{\rm sel}=2\sqrt{c_0}$.
  **A statement change (better constant): owner only.** Derived here, not second-checked (**UNVERIFIED**).
- **R4. B.3 by citation** (Vershynin Thm 4.6.1): ≈ −35 md; loses explicit constants and self-containedness; no Lean gain. Not recommended.
- **R5. A.4(b)–(d) from the minimum formula of A.1** (no functional calculus; (a) disappears): for $z=\frac n{n+1}PY$,
  $Q\ge\|(I-P)Y\|^2+\frac{\|PY\|^2}{n+1}$ and $Q\le\|(I-P)Y\|^2+\big[\frac1{n+1}+\frac n{(n+1)^2g}\big]\|PY\|^2$. Same
  length (≈ −2 md); a replacement derivation; Lean already has the spectral form. Not worth it.

**What Sections B, C would add to the target:** B: −4 md (X1, in Part C). C: R1 ≈ −50 md in Part B; R3 ≈ −4 md plus the constant; R5 ≈ −2.

---

# PART II. One copy of each tool

## II.1 Comparison of the two copies

"A2" = `A2_thm2.tex` (= THM2.md). Consumers: T1 = `A1_thm1.tex`, T3 = `A3`, C2G = `A4` parts 1, 2, C3 = `A5`,
core-D = `lem:B-aux-core`/`-transfer`/`-mix` (Thm 1's core, `A0i` l.402–814), old-S = the old selection proof in §A.1
(`A0g`, `lem:B-aux-fd`, `lem:B-unif`), old-M = `A0h`. A2 itself cites no §A.1 label (re-checked by grep).

| # | tool | A2 copy (tex lines) | §A.1 copy (file: lines) | comparison | who consumes the §A.1 copy |
|---|---|---|---|---|---|
| 1 | completed square, slab integral, minimum formula | `A2:slab` 45–64 (20) | no lemma; sketch inside the proof of `lem:B-score`(g) (`A0c` 79–88); minimum formula with a ridge parameter $c$ in `lem:B-aux-ridge`(a) (`A0i` 141–160) | A2 is the complete statement; `aux-ridge`(a) is the same formula with general $c$ | T3 (I-1), `A3:P` (import of THM2 A.1 marked `\todo`); core-D uses $c=\frac12,2$ (`A0i` 474–485) |
| 2 | closed form of the model posterior | `A2:closedform` 65–86 (22) | `lem:B-score`(a) (`A0c` 51; proof 79–89, by conjugacy and Sylvester, sketched) | same statement; A2's proof is complete | T1 (479, 609), C2G (p1: 72), C3 (56), T3 (I-2, `\todo` import), core-D, old-S, old-M; `B_assumptions.tex` l.14 already cites `A2:closedform` |
| 3 | conditional posterior given $S$ | none (Thm 2 does not need it) | `lem:B-score`(g), (h) | — | core-D, C2G (D9), C3; further copies: `A3:P` (A3 125–151), `A5:C` |
| 4 | invariance of the model marginal | `A2:invariance` 87–100 (14) | `lem:B-score`(e); `lem:B-scale` (`A0c` 128–211, 84) is the full-posterior version | A.3 = `B-score`(e); `B-scale`(a) last claim + (e) = A.3(i) + Step 1 of Part D | T1 ((d), (e), (f)), C2G ((a)–(d), (f); p2: 508), core-D |
| 5 | smoother | `A2:smoother`(a)–(d) (in 101–136) | `lem:B-score`(c), (f); `lem:B-aux-ridge`(b) | **A.4(b), (c) are strictly stronger than (f)**: (f) has $\mathsf M\preceq P$ and $I-\mathsf M\preceq(I-P)+\frac{1+1/g}{n+1}P$; A.4 gives the factor $\frac n{n+1}$ and $\frac1{n+1}+\frac n{(n+1)^2g}\le\frac{1+1/g}{n+1}$. A.4(d) = `B-score`(c) = `aux-ridge`(b) at $c=1$ | T1 (484; 600), C2G (D1: asks for the A.4 strength, `\todo port`; D4), C3 (own copy `A5:Q`), T3 (I-3, `\todo` import of A.4), core-D (general $c$), old-S |
| 6 | determinant ratio | `A2:smoother`(e) | `lem:B-score`(b), (d) (own interlacing proof, `A0c` 103–112); `lem:B-aux-det`(b) (Schur complement, `A0i` 73–81); iteration in `prop:B-conc`(f) (`A0i` 374–383) | A.4(e) gives both multi-step bounds by one interlacing argument and needs the floor on the largest set only; it implies all three §A.1 items | T1 (484; (DG) at 308), C2G (D2, (DG); p2: 524, 707 with `\todo port`), core-D (544, 569, 628), old-S |
| 6′ | `lem:B-aux-det`(a), (c) | none ((c) is the inline argument of C.8(a)) | `A0i` 49–85 | no duplicate in A2 | (a): `aux-mix`, T1 598; (c): C2G (D6), old-S; `A7` (E2) is another copy of (c) |
| 7 | prior weights | `A2:weights`(a)–(c) (in 137–163) | `lem:B-aux-prior` (`A0i` 103–120), `lem:B-aux-tail` (122–139) | A.5(a) = `aux-prior`(a); A.5(c) = `aux-tail`(c); `aux-prior`(b) is the $s_0\ge1$ form without the factor 2 (same proof); `aux-tail`(a), (b) are not in A2 | T1 (486), C2G (D3; p2: 524), core-D (541, 555, 569, 592, 628), old-S |
| 8 | size cutoff $m^\sharp_n$ | `A2:weights`(d) | `def:B-msharp` (`A0d` 26–39), `prop:B-cutoff` (41–46), proof (`A0i` 190–201) | identical at $\varrho=\frac12\log n$; **the general $\varrho$ is used nowhere** (grep) | `lem:B-floor` Step 4, old-S (T1 l.306 cites the label but uses $m_n(t)$, a different cutoff) |
| 9 | posterior summaries | `A2:summaries` 164–187 (24) | `lem:B-post` (`A0c` 7–34, 28) | A.6(1), (2), (3) = (a), (b), (d); **(c) has no consumer** (grep) | T3 (109), C2G (p1: 136; p2: 105–107, 584), old-S, old-M |
| 10 | rate lower bound | `A2:ratelb` 188–203 (16) | `prop:B-lb` (`A0d` 205–209), proof (`A0i` 1085–1109) | same statement | none ("not used in the proofs", `A0d` 209) |
| 11 | chi-square facts | `A2:chisq` 434–452 (19) | `lem:B-aux-chi` (`A0i` 87–101; (a) by citation of Laurent–Massart) | same (a), (b) | C2G (p1: 156 with other constants `\todo`, 349; p2: 437, 681), core-D, old-S |
| 12 | scalar sub-Gaussian facts | `A2:scalar` 210–228 (19) | `lem:B-aux-subg` (`A0i` 18–47, 30) | identical, item by item and proof by proof | only the proof of `prop:B-conc`; Cor 2G has a third version with other constants (`A4:lemB`) |
| 13 | sample variances, $\mathcal E_1$ | `A2:sampvar` 229–247 (19) | `prop:B-conc`(a) + proof (`A0i` 212–231) | identical ($c_1=1/576$) | via `lem:B-des`: T1, C2G, C3 |
| 14 | lower isometry, $\mathcal E_2(q)$ | `A2:isometry` 248–294 (47) | `prop:B-conc`(c) + proof (`A0i` 268–351, **84**) | identical statement, constants and steps; A2's text is half as long | as 13 |
| 15 | $n_B$, the window | inside `A2:design`(o) | `prop:B-conc`(d), `lem:B-window`(a), (b) | A2 is the level $M=1$ | T1 needs general $M$ |
| 16 | sample floor from a population floor | identity (B.1) in the proof of `A2:design` | `prop:B-conc`(e) (`A0i` 357–372); again in `lem:B-floor` Step 3 | (B.1) is the general statement; the other two are its instances $c_\psi/n$ and $\varphi^2$ | via `lem:B-des`(iii): T1, C2G (WF), C3 |
| 17 | bounded SNR, energy | `A2:snr` 295–308 + (ii) | `lem:B-floor` Step 2 | identical. Thm 1 uses another tool ($\mathcal E_0$, `prop:B-conc`(b), $M_E=2\bar\kappa$) | — |
| 18 | design event and floors | `A2:design` 309–388 (80) | `lem:B-floor` + setting (`A0e` 90–212, 123) + two remarks (214–258, 45) | identical items (o)–(vii) and constants | C2G (p1: 726, 760, where the two computations are written out again); old-S |
| 19 | fixed-design class | Part C setting (A2 389–410) | `def:B-fd`, `A0d` 160–177, `A0e` 260–273 | same (E), (F$_\lambda$), (F$_w$), BM, $J^{\rm samp}$; §A.1 adds (C), (ND) for Thm 1 | T1 ((E), (C), (ND)) |

Thm 4 (`A6`) cites nothing from §A.1 and has no copy of these tools (its lemmas concern the sampler). Thm 5 (`A7`)
cites nothing from §A.1 but has **a third design lemma**, `A7:design` (l.379–437), by another method, and (E2) =
`lem:B-aux-det`(c). Outside my task: §A.1 also holds a second complete proof of Thm 2 (`prop:B-fd`, `prop:B-fd-exp`,
`lem:B-aux-fd`, `lem:B-unif`, `sec:B-proof-S`, `prop:B-S-exp`); O4 has it.

## II.2 Architecture

One section "Tools" before Thm 1, each tool once, with the text of the copy named below. For rows 2, 4, 7(a, c), 8, 9,
10, 11, 12, 13, 14, 18 the two statements are the same, so every consumer changes its reference and nothing else. The
choice of copy is by length and completeness. **Lean already has this shape**: `SmcBvs/Design/{B1,B2,BR,LDes}`,
`LinAlg/{Ridge,Spectral*,Net}`, `Posterior/ClosedForm`, `Prior/Lemmas`, `Probability/{ChiSquare,SubExp}` are single
modules imported by both `ThmD` and `ThmS`. No Lean change follows from Part II.

| tool (rows) | copy kept | added to it so that other consumers are unchanged | deleted |
|---|---|---|---|
| posterior algebra (1, 2, 3) | A.1, A.2 | one sentence for the conditional laws (g), (h) (read off the completed square), ≈ +6 lines; Thm 2 does not use it | `lem:B-score`(a), (g), (h) with proof |
| invariance (4) | A.3 | — | `lem:B-score`(e). `lem:B-scale` stays (Thm 1, Cor 2G) and cites A.3 |
| smoother, determinant (5, 6) | A.4 | corollary line "(f′) hence $I-\mathsf M\preceq(I-P)+\frac{1+1/g}{n+1}P$"; `lem:B-aux-det`(a), (c) as two more items | `lem:B-score`(b), (c), (d), (f); `lem:B-aux-det`(b); the iteration in `prop:B-conc`(f) (10 → 2 lines) |
| prior weights, cutoff (7, 8) | A.5 | `aux-tail`(a), (b) and the $s_0\ge1$ form of (c), ≈ +5 lines | `lem:B-aux-prior`, `lem:B-aux-tail`, `def:B-msharp`, `prop:B-cutoff` |
| posterior summaries (9) | A.6 | — | `lem:B-post` (its item (c) is unused) |
| rate lower bound (10) | A.7 (in the notes block of Thm 2) | — | proof of `prop:B-lb` in `A0i` |
| chi-square (11) | `lem:B-aux-chi` if X1 is accepted, else C.1 | — | the other |
| scalar facts, $\mathcal E_1$, $\mathcal E_2$ (12–15) | B.1, B.2, B.3 | level $M$ in $n_B$ (one clause) | `lem:B-aux-subg`; proofs of `prop:B-conc`(a), (c), (d) |
| sample floor (16) | identity (B.1), stated as an item | — | proof of `prop:B-conc`(e) (17 → 2 lines) |
| design event and floors (17, 18) | B.4/B.5, **left in §A.3** (Thm 2's own lemma) | — | `lem:B-floor` and its two remarks (with the old selection proof, O4) |

**Thm 2's proof after this:** Part A, B.1–B.3 and C.1 stand in the Tools section, word for word (after Section A);
§A.3 keeps a label-only list "Tools used" (≈ 8 lines, no restatement), B.5, Part C, Part D. Skeleton, lemma roles and
constants are unchanged: SAME-PROOF (duplicate). The correspondence table of §I.A holds with "kept (in Tools)" for A.1–A.6, B.1–B.3.

**Where one copy cannot serve everyone without cost.**
1. *Ridge with general $c$* (`lem:B-aux-ridge`): only Thm 1's core needs $c\ne1$. Keep it as a Thm 1 tool next to
   `lem:B-aux-core`; A.1 and A.4(d) are its case $c=1$. Making it the single copy would put a more general statement
   in front of Thm 2 for no gain. T1 decides.
2. *$\mathcal E_0$, (ND), $m_n(t)$, general $M$* (`prop:B-conc`(b), (f), (g), `lem:B-des`, `lem:B-window`): Thm 1 only; stay.
3. *A.5(c)* must keep $s_0\ge0$ for Thm 1.
4. *S6* (no degenerate directions) needs $\Gamma_T\succ0$ from every consumer of the shared B.3: true for Thm 1 and
   Thm 2; Cor 3 unchecked. If T1 declines, B.3 keeps its 6-line reduction.
5. *Cor 2G* wants other constants in the chi-square and Gamma tails and has its own Bernstein lemma: see LATER.

## II.3 Redirects (reference only; no argument changes)

| consumer | now cites | after |
|---|---|---|
| Thm 2, Parts B–D | `A2:slab`, `A2:closedform`, `A2:invariance`, `A2:smoother`, `A2:weights`, `A2:summaries`, `A2:scalar`, `A2:sampvar`, `A2:isometry`, `A2:chisq` | the same statements in Tools (labels may be kept) |
| Thm 2, Step 1 (optional) | own check that A1–A7′ survive the rescaling (md l.698–699) | `lem:B-scale`(e): −2 md; same content |
| Thm 1 (T1 decides) | `lem:B-score`(a), (b), (c), (f); `lem:B-aux-det`(a), (b); `lem:B-aux-prior`; `prop:B-conc`(a), (c), (e) via `lem:B-des` | A.2; A.4(e), (d), (a)/(f′); kept items of `aux-det`; A.5; B.2, B.3, (B.1). Statements identical or implied by one line (rows 5, 6) |
| core-D (`A0i` 442–814) | `lem:B-score`(a), (b), (f), (h); `aux-det`(b); `aux-prior`(a); `aux-tail`(a), (b), (c); `aux-chi`(a); `aux-ridge` | A.2 + (g)/(h) sentence; A.4; A.5 with the added items; chi-square copy; `aux-ridge` unchanged |
| `B_assumptions.tex` l.14 | `A2:closedform` | unchanged |
| T3, C2G, C3 | `lem:B-post`, `lem:B-score`, `lem:B-aux-*`, `lem:B-des`, `lem:B-floor`(iii), (vi) | same statements under the kept labels (A.6, A.2/A.4, A.5, chi-square, `lem:B-des`, `A2:design`(iii), (vi)); nothing inside those proofs changes here |

## II.4 Savings (tex lines; 61 lines ≈ 1 page)

| | lines |
|---|---|
| duplicates deleted from §A.1: `lem:B-post` 28; `lem:B-score` 80; `aux-det`(b) ≈ 12; cutoff 34; `aux-prior` + `aux-tail` 38; `aux-chi` 15; `aux-subg` 30; proofs of `prop:B-conc`(a), (c), (d), (e), (f) ≈ 135; `lem:B-floor` + setting 123; proof of `prop:B-lb` 30 | ≈ −525 |
| the two remarks after `lem:B-floor` (values of $C_{\rm sel}$; $p$ a power of $n$): tangent | −45 (O4 / lead) |
| single copies: A2 Part A 161 + B.1–B.3 91 + C.1 19 = 271, plus ≈ 15 for items only other consumers need | 286 |
| **appendix total for these tools: 271 + 525 = 796 → 286** | **≈ −510 (≈ 8.4 pages)** |
| if the single copies stand in §A.1: §A.1 | −525 + 286 = **−239 (≈ 3.9 pp)** |
| §A.3 (`A2_thm2.tex`, 820 lines) | −271 + 8 = **−263 (≈ 4.3 pp)**; with Section A ≈ −300 |

Thm 2's own length (its file plus the tools it uses) does not change by Part II: the text moves. The gain is in the
appendix total and in Thm 1's count. Section A then applies to the single copies (≈ −60 tex more).

---

# LATER (outside Team T2's scope; one line each, not developed)

- T3, `A3_thm3.tex` l.89–111: (I-1)–(I-4) restate THM2 A.1, A.2, A.4, A.6 in full (with `\todo import`) → label citations; ≈ −18 lines.
- T3, `A3:P` l.125–151: conditional posterior given $S$ = `lem:B-score`(g), (h) → cite; ≈ −22.
- C2G, `A4_cor2g_part1.tex` l.111–171: (D1)–(D11) restate the tools, with five `\todo port` → citations of A.4, A.5, A.6; ≈ −30.
- C2G, l.742–765: (F$_\lambda$) and (S6) "written out" again = `A2:design`(iii), (vi) with $j_0^\varkappa$ → cite; ≈ −15.
- C2G, `A4:lemB` + nets + `A4:lemE3` l.177–263: a third concentration proof; it could be the single design lemma of the appendix (owner option R1); ≈ −150 in the shared tools.
- C2G, l.155–156, 267: constants of the chi-square, Gamma and floor bounds to reconcile with the shared copies (`\todo`); ≈ −5.
- C3, `A5:Q` l.250–264: ridge sandwich = `lem:B-score`(f) / A.4(b), (c) → cite; ≈ −13. `A5:C` (l.266 ff.) = conditional posterior: check against (g), (h).
- C3, l.514–523: uses `lem:B-des` with $M=1$; whether $\Gamma_T\succ0$ holds there (needed for S6) is unchecked.
- T5, `A7:design` l.379–437: third design lemma (entrywise, by Vershynin Prop. 2.5.2, Lemma 2.7.7, Cor. 2.8.3) → the shared $\mathcal E_1$/$\mathcal E_2$ lemma; ≈ −40 (a route change inside Thm 5).
- T5, (E2) l.357–360 = `lem:B-aux-det`(c) → cite; ≈ −3.
- T4 and C2G: Hoeffding's lemma proved twice (`A6:lemHoeff` l.460–469; `A4:lemHoef`, part 2 l.254–270) → one copy; ≈ −10.
- T1 (Team T1's call, not LATER): `A1_thm1.tex` l.47–150 restates its inputs (I-1)–(I-7) over ≈ 104 lines, with a `\todo` at l.119–123.

# Risks and unverified points

1. Laurent–Massart Lemma 1, BLM Theorem 2.1, Vershynin Cor. 4.2.13: statements from memory; numbers and wording **UNVERIFIED** against the sources.
2. S7 and S8 arithmetic: done once by me, no second check.
3. S6: Cor 3's use of the shared B.3 **UNVERIFIED**.
4. R3 (slack in $C_{\rm sel}$): my derivation only.
5. Line counts are from the label positions; savings are estimates (±15%).
6. I read `lem:B-aux-core` and later parts of `A0i` only through their citations (grep), not line by line: the claim "core-D needs only the listed items" rests on that grep.
