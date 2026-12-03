# Fable-2 — notes on F1 (B.11, B.12, B.13), F2, F3 and the F10 cross-flag

All line numbers are in the Writing checkout at c4255bef unless a Theory source is named.
Paths of Theory sources are relative to `Theory_work/Wave3/`.

## Files

| File | Target | Action |
|---|---|---|
| `F1_prop_B11.tex` | new `sections/05h_cited_proofs.tex`, 4th item | proof of Prop. B.11, with 5 auxiliary lemmas |
| `F1_prop_B12.tex` | same file, 5th item | proof of Prop. B.12 (three lines, from the main lemma) |
| `F1_prop_B13.tex` | same file, 6th item | proof of Prop. B.13 |
| `F2_csel_eq.tex` | `05c_cited.tex` l.151–159 | replace: eq. (B.3) with $C_{\rm fd}$ defined |
| `F2_csel_remark.tex` | `05d_design.tex` after l.191 | insert: Remark `rem:B-csel` (how $C_{\rm sel}$ enters; 775.55, 111.4, 49.8) |
| `F2_notation_row.tex` | `05a_notation.tex` l.71 | replace: notation-table row |
| `F3_below_threshold.tex` | `05g_proof_M.tex` after l.547 | insert: Lemma `lem:B-aux-below` with proof |

## Outcomes

| Item | Outcome |
|---|---|
| F1 / Prop. B.11 (`prop:B-fd`) | **PROVED**. Statement unchanged. |
| F1 / Prop. B.12 (`prop:B-fd-exp`) | **PROVED**. Statement unchanged. |
| F1 / Prop. B.13 (`prop:B-lb`) | **PROVED**. Statement unchanged. |
| F2 (eq. (B.3), $C_{\rm fd}$, 111.4 and 49.8) | **CORRECTED** (text of 05c l.151–159 and the table row) + supplement remark. All three numbers are derived. Nothing to drop. |
| F3 ($\abs{\mathcal C}=2$ example) | **PROVED** as stated. **No LOCK change.** |
| F10 (cross-flag) | The proof supports the **class-uniform** reading. Agrees with Astra's disposition. |

## F1 — Proposition B.11 and B.12

**Design.** One lemma, `lem:B-aux-fd`, is proved at each fixed $n$. There are $n_{\rm fd}$ and $C_{\rm E}$, depending
only on $(\sz,A,\mathsf B,\varphi_0,g_0,c_{\rm bm})$, such that for every $n\ge n_{\rm fd}$ and every fixed design that
satisfies $2\le p\le n^A$, (E), (F$_\lambda$), (F$_w$) at that $n$:
(i) $\int\Pi\{S\not\supseteq J^{\rm samp}_n(c_{\rm bm})\}\,d\P_e\le C_{\rm E}r_n$, and (ii) under (BM) also
$\int\{1-\Pi(\Sz)\}\,d\P_e\le C_{\rm E}r_n$. B.12 is (ii). B.11(a),(b) follow from (i),(ii) by Markov's inequality,
with $K_\varepsilon=C_{\rm E}/\varepsilon$ and threshold $\max\{n_{\rm s},n_{\rm fd}\}$. The threshold $n_{\rm fd}$ is
defined by the explicit list (`eq:B-fd-nfd`), which contains $n\ge c_{\rm bm}/\{c_{\rm bm}-c_0(\sz,A)\}$, as the
statement of B.11 says.

**Chain reproduced** (all in Appendix-B notation, unit noise): the score identity on the response scale
(`eq:B-fd-ratio`); the good event (G1)–(G4) with $\P_e(\mathcal G^c)\le5/n$; the size tail above $m^\sharp_n$ by one
change of measure; the superset sums with the truncated chi-square moment; the crude and the sharp bound for
underfitted models; the assembly.

**Where the draft is simpler than the sources** (each change was checked; none weakens the statement):
1. *Only Lemma B.2(f) is used for the ridge fit*, not the two-sided smoother lemma of [P3]. The cost is a constant
   factor $e^{\bar\rho}$, $\bar\rho=16(\mathsf B+1)$, where [P3] has $e^{\rho_n}$ with $\rho_n\to0$. For a bound
   $C_{\rm E}r_n$ this does not matter.
2. *Size tail.* The sources go through the contrast model, the slab lemma and a separate scale event with a Chebyshev
   bound. The draft works directly on the hyperplane $\one^\perp$: Lemma `lem:B-aux-mix` shows that
   $u\mapsto\mathsf C_n(c)\mathsf D_S^{-1/2}\{2c+u^\top(I-\mathsf M_S)u\}^{-(a_0+n/2)}$ is a probability density, so its
   ratio to the true density has expectation one. The data-dependent rate $b_0s_y^2$ is sandwiched between two fixed
   rates on the good event itself (step (2c)), so no extra event is needed. The denominator bound is the Taylor
   argument of Lemma C1 of `C_expectation.md`.
3. *(G2)* is the single bound $\norm{P_{\Sz}\mathsf e}^2\le C_A\sz\log n$.
4. *Lemma `lem:B-aux-det`(b)* ($1\le\mathsf D_{S\cup\{j\}}/\mathsf D_S\le n+1$) is proved by Schur complements, without
   eigenvalue interlacing, so no citation is needed. The upper bound is not in Lemma B.2; B.11 (crude bound) and B.13
   both need it.

**Constants.** $C_{\rm fd}(\sz,A)=2\sz+3[Aj_0+\sz+\log(j_0+1)+1]$ comes out of the union bound for (G4); it is exactly
the $C_*$ of `P3/STATEMENT.md:21`. The two terms of $c_0$ are used in Step 5: $c_0\ge4C_{\rm fd}$ gives
$\mathsf w_S\ge\mathsf d_S/4$, and $c_0\ge32[\sz(A+1)+2]$ gives the factor $n^{-\sz(A+1)-2}$. So the paper's $c_0$ is
reproduced with no change of value.

**Prior constants.** The proof uses $0<a_0\le1$ and $b_0>0$ only, and $C_{\rm E}$, $n_{\rm fd}$ depend on $(a_0,b_0)$.
These are the fixed numbers $0.01$, so the statements "depending only on $(\sz,A,\mathsf B,\varphi_0,c_{\rm bm},g_0)$"
stand. The fragment says this in one sentence.

**Source map.**
- `W1-T03R/PROOF.md:74–99` (T02(i♯)) and `P1/PROOF_v3.tex:153–210, 313–384` → Lemma `lem:B-aux-mix`, Step 3.
- `P3/PROOF_v2.tex:122–168` → Lemmas `lem:B-aux-det`, `lem:B-aux-chi`, `lem:B-aux-prior`.
- `P3/PROOF_v2.tex:169–224` and `W1-T03R/PROOF.md` (C2),(C3) → Steps 1–2.
- `P3/PROOF_v2.tex:225–279` and (C4),(C5) → Step 4.
- `P3/PROOF_v2.tex:280–331` and (C6)–(C8) → Step 5.
- `P3/PROOF_v2.tex:332–381` and (C9),(C10) → Step 6.
- `W3-POST2/lemmas/C_expectation.md:20–55` → the expectation form (Lemma `lem:B-aux-fd`, B.12).

**Gaps or errors found.**
- No error in the sources. In the paper, $C_{\rm fd}$ was undefined (F2).
- "$\sz\le K$ eventually" in the preamble of B.11 is automatic: $\sz\le K$ holds as soon as $n\ge2\sz$ (and
  $n_{\rm fd}\ge2\sz$). No change needed.
- The proofs of B.11–B.13 use Lemma B.2(c),(d),(f) for sets that may have more than $K$ elements ($S\cup\Sz$). The
  lemma is stated for "a model", and a model is any subset of $\set p$ (01_model.tex), so this is covered. Astra's
  proofs of (c),(d),(f) hold for every subset.

## F1 — Proposition B.13

Short proof from Lemma B.2(a),(c) and `lem:B-aux-det`(b): each one-step superset has posterior odds at least
$\frac{\sz+1}{2p-1-\sz}(n+1)^{-1/2}$ against $\Sz$; there are $p-\sz$ of them, and
$(\sz+1)(p-\sz)-(2p-1-\sz)=(\sz-1)(p-\sz-1)\ge0$. Source: `W3-POST/lemmas/LB_rate_lower_bound.md` (whole file).
The statement is "for every data set in the proof domain". The proof adds one sentence for a data set in which a
column of $\Sz$ is constant: then $\Pin{\Sz}=0$ and the bound is trivial. In the other case "$\sz<p$" is implied by
"$\sz+1\le K$" for the retained columns. No change to the statement.

## F2 — eq. (B.3), $C_{\rm fd}$, 111.4 and 49.8

**What was wrong.** 05c l.158 calls $C_{\rm fd}$ "a numerical constant of the proof". It is not a number: it depends
on $(k,A)$, and it was defined nowhere in the paper.

**Fix.** `F2_csel_eq.tex` replaces l.151–159. Old text (l.152–159):
~~~tex
  c_0(k,A):=\max\{4C_{\rm fd},\ 32[k(A+1)+2]\}\quad(k=1,2,\dots),\\
  C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)},\qquad c_0(s,A)=\max_{1\le s'_0\le s}c_0(s'_0,A),
  ...
where $C_{\rm fd}$ is a numerical constant of the proof of Proposition~\ref{prop:B-fd}. The last equality holds because
$c_0(k,A)$ is nondecreasing in $k$; in particular $c_0(\sz,A)\le c_0(s,A)$ when $\sz\le s$.
~~~
New text: $j_0(k):=\lceil(2A+1)k\rceil+1$, $C_{\rm fd}(k,A):=2k+3[Aj_0(k)+k+\log\{j_0(k)+1\}+1]$,
$c_0(k,A):=\max\{4C_{\rm fd}(k,A),32[k(A+1)+2]\}$, the same $C_{\rm sel}$, and the reason for monotonicity (both
terms are nondecreasing in $k$). The label `eq:B-csel` is kept, so Theorem 3.3's reference "given in (B.3)" is
unchanged. No LOCK change. `F2_notation_row.tex` updates the row of Table B-not-2.

**Numbers (checked by hand and by script).** At $s=5$, $A=2$: $j_0=26$, $C_{\rm fd}=193.8875$, $4C_{\rm fd}=775.55$,
$32\cdot17=544$, so $c_0=775.55$ and $C_{\rm sel}=4\sqrt{775.55}=111.39$. With $p=n^2$:
$\sqrt{8c_0/2.5}=49.82$.

**How $C_{\rm sel}$ enters Theorem 3.3** (written in `rem:B-csel`). The fixed-design results need
$c_{\rm bm}>c_0(\sz,A)$. Step 5 of the proof of Lemma B.15 (05d l.173–184) gives $c_{\rm bm}=c_\beta=C_\beta^2/16$,
where $16=2\times4\times2$: sample versus population standard deviation on $\mathcal E_1$; $\varphi_0=\varphi/2$;
$\log(p\sqrt n)\ge\frac12\log n$. So $C_\beta>4\sqrt{c_0(s,A)}$ is equivalent to $c_\beta>c_0(s,A)\ge c_0(\sz,A)$.

**In which sense each value is sufficient.** Both multiply $\sqrt{\log(p\sqrt n)/n}$ in the lower bound on
$\varphi\bbmin$ (Assumption A7′(b)). 111.4 is sufficient for every $2\le p\le n^2$ (it is the constant of the
theorem). 49.8 is sufficient only when $p=n^2$: then the third factor 2 is not lost, because
$\log(p\sqrt n)=2.5\log n$. The remark states the general form: if $p\ge n^a$, then $C_\beta>C_{\rm sel}/\sqrt{2a+1}$
suffices, since the proof of Theorem 3.3 uses $c_\beta$ only through $c_\beta>c_0(s,A)$,
$J_n\subseteq J^{\rm samp}_n(c_\beta)$ and (BM; $c_\beta$) (I checked every use of $c_\beta$ in 05d and 05f). Neither
value is claimed necessary or sharp. The theorem is stated and proved with $C_{\rm sel}$ only.

## F3 — the $\abs{\mathcal C}=2$ example (03_theory.tex l.567–569)

**Outcome: PROVED as stated; no LOCK change.** A short rigorous proof exists, so the sentence can stay.

**Law, made explicit** (Lemma `lem:B-aux-below`): $p=2$, rows i.i.d., $x\sim\Normal_2(0,I_2)$,
$\yr=\beta_nx_1+\varepsilon$, $\varepsilon\sim\Normal(0,1)$, $\beta_n=C_\beta\sqrt{\log(2\sqrt n)/n}$,
$0<C_\beta<\sqrt2$. Then $\Sz=\{1\}$, $b_1=\beta_n$ (since $\sd(x_1)=\sigs=1$), $\varphi=1$, and A7′(b) holds with
equality. All other hypotheses of Theorem 3.3(b), and of Corollary 3.7(ii)(b) with $\mathcal C=\{1,2\}$, hold.

**Mode of convergence:** $\Pin{\Sz}\to0$ in $\P^*$-probability and in expectation; in fact
$\P^*\{\Pin{\Sz}\le n^{-\kappa}\}\to1$ for every $\kappa<\frac12-C_\beta^2/4$.

**Proof idea.** $\Pin{\Sz}\le\Pin{\{1\}}/\Pin{\emptyset}$. By Lemma B.2(a),(b),(f) with $w(0)=\frac12$,
$w(1)=\frac16$, $\mathsf D_{\{1\}}=n$: the odds are at most $\frac1{3\sqrt n}(1-\hat r^2)^{-(a_0+n/2)}$, with $\hat r$
the sample correlation. On an event of probability tending to one, $(n-1)\hat r^2\le(1+\eta)^3C_\beta^2\log(2\sqrt n)
+O(\log\log n)$, so the log odds are at most $-\frac12(1-\theta)\log n+O(\log\log n)$ with $\theta<1$.

**Check of $\sqrt2$ and of the units.** The gain in the log score is about $\frac n2b_1^2=\frac12C_\beta^2\log(p\sqrt n)$.
The cost is $\log(p\sqrt n)+O(1)$: prior odds about $1/(2p)$ and the Occam factor $n^{-1/2}$. They balance at
$C_\beta=\sqrt2$, in the units $\varphi b_j$ against $\sqrt{\log(p\sqrt n)/n}$ of A7′(b). This is the extended-BIC
scaling; the fragment cites `ChenChen2008` (already in `refs.bib`). Nothing is claimed at $C_\beta=\sqrt2$ or between
$\sqrt2$ and $C_{\rm sel}$.

**Optional, for the Lead:** add the pointer "(Lemma~\ref{lem:B-aux-below})" at the end of the Section 3 sentence.
It is a cross-reference only. If any edit of Section 3 counts as a LOCK change, leave the sentence as it is: the
appendix paragraph already says which sentence it proves.

## F10 (cross-flag): which reading does the B.11 proof support?

**The class-uniform reading.** In `lem:B-aux-fd`, $n_{\rm fd}$ and $C_{\rm E}$ depend on
$(\sz,A,\mathsf B,\varphi_0,g_0,c_{\rm bm})$ only, and the bound holds at each $n\ge n_{\rm fd}$ for every fixed design
that satisfies the hypotheses at that $n$. No property of a sequence is used. So the sentence at 05c l.168–169 is
correct, and Lemma B.17 follows directly with $K_\eta=C_{\rm E}/\eta$ and $N_\eta=n_{\rm fd}$ (which does not depend
on $\eta$). The subsequence argument in the proof of B.17 (05d l.226–254) is valid but not needed.

This agrees with Astra's `F10_fd.tex` and `F10_unif.tex`. Two small suggestions for the Lead when merging:
- In `F10_unif.tex`, the body can cite Lemma `lem:B-aux-fd` and name $K_\eta=C_{\rm E}/\eta$, $N_\eta=n_{\rm fd}$.
- The only sequence-dependent index is $n_{\rm s}$, the first $n$ at which the given sequence satisfies its
  hypotheses. The proof of B.11 writes the threshold as $\max\{n_{\rm s},n_{\rm fd}\}$.

## Auxiliary lemmas (labels) and overlaps

| Label | Content | Used by |
|---|---|---|
| `lem:B-aux-det` | (a) $I-\mathsf M_S=\{I+nX_S(G_S+I)^{-1}X_S^\top\}^{-1}$, $\det=1/\mathsf D_S$; (b) $1\le\mathsf D_{S\cup\{j\}}/\mathsf D_S\le n+1$; (c) $\norm{(I-P_{X_S})X_Tu}^2\ge\lmin(G_{S\cup T})\norm u^2$ | B.11, B.13 |
| `lem:B-aux-chi` | Laurent–Massart tails; truncated moment of $e^{\chi^2_d/2}$ | B.11 |
| `lem:B-aux-prior` | $w(k)/w(k')\le(2p)^{k'-k}$; $\binom{p-\sz}jw(\sz+j)/w(\sz)\le(j+1)^{\sz}2^{-j}$ | B.11 |
| `lem:B-aux-mix` | the mixture density on $\one^\perp$ | B.11 |
| `lem:B-aux-fd` | fixed-design bound at each $n$ | B.11, B.12, (B.17) |
| `lem:B-aux-below` | the $p=2$ example (F3) | remark `rem:B-csel`, Section 3 sentence |

Other new labels: `eq:B-fd-ratio`, `eq:B-fd-nfd`, `rem:B-csel`.

- **Astra.** B.11 uses Proposition B.7 (`F1_cutoff.tex`) and Lemma B.2(c),(d),(f). `lem:B-aux-det`(a) overlaps
  Astra's proof of B.2(f) (same matrix, different facts); no conflict. The Lead may prefer to move
  `lem:B-aux-det` into 05b as further items of Lemma B.2; the proofs do not depend on where it sits.
- **Fable-1.** At my last look `drafts/fable1/` had B.9 and Lemma B.4 only, with one auxiliary lemma
  (`lem:B-aux-subg`); no duplicate. If the proof of B.10 needs chi-square tails or the density on $\one^\perp$, it can
  cite `lem:B-aux-chi` and `lem:B-aux-mix`. If it also cites Laurent–Massart, please use the key
  `LaurentMassart2000` (BibTeX block in the header of `F1_prop_B11.tex`).

## Checks done

- **Compile.** `ROOT/.rc_tmp/fable2/apply_and_build.sh` copies the paper to `ROOT/.rc_tmp/fable2/build/`, applies the
  seven fragments and the bib entry, and runs pdfLaTeX (draft mode, no PDF written) with BibTeX. Result: no errors, no
  undefined or multiply defined labels, no overfull boxes in the new text. No new package.
- **Numerics (sanity only).** `ROOT/.rc_tmp/fable2/sanity.py`: the constants 193.8875 / 775.55 / 111.39 / 49.82 and
  the monotonicity of $c_0$; `lem:B-aux-det` on 300 random designs (0 violations); `lem:B-aux-prior`(b) for all
  $p<40$ (0 violations); the truncated moment formula; the density of `lem:B-aux-mix` integrates to 1 ($n=3$); the
  F3 example by exact enumeration of the four models: median $\Pin{\Sz}$ falls with $n$ for $C_\beta=1.0$ and $1.3$,
  and tends to one for $C_\beta=2.5$.

## For the Lead to decide

1. **Heading style in 05h.** I used `\paragraph{Proof of Proposition ...}` as Astra did for B.7. The B.11 block
   contains lemmas and two inner paragraphs ("Notation of the proof", "Constants"); a `\subsubsection` may read
   better there.
2. **Place of `rem:B-csel`.** I put it after the proof of Lemma B.15, where the factor 16 arises. It could also follow
   eq. (B.3), but then it refers forward to Lemma B.15.
3. **Scope of the 49.8 remark.** I state the general form ($p\ge n^a$) and the case $p=n^2$. If only the LOCK note is
   wanted, the paragraph can be cut to the $p=n^2$ sentence.
4. **Section 3 pointer for F3** (see above): optional cross-reference.
5. **Wording of 05c l.5–17 and the title "Results used without proof".** These need to change once the proofs are in
   (Astra's integration note says the same). Not drafted here.
6. **Length.** The B.11 block is about five pages in the build. It can be shortened by about half a page if the
   threshold list `eq:B-fd-nfd` is replaced by "for all large $n$, depending only on …", but then the threshold is no
   longer explicit; I recommend keeping the list.
