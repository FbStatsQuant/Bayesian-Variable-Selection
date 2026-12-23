# Sol line check for Thm S, note (7)

**Base** `6ebf8b7b` · **Head** `1a104165` · **Overall verdict** VERIFIED-WITH-AMENDMENTS

**Counts** 18 VERIFIED, 4 VERIFIED-WITH-AMENDMENTS, 0 ERROR. Four NITPICK amendments.

## Item table

| Item at head | Verdict | Check |
|---|---|---|
| N01 · Version, line 4 | VERIFIED | `1a104165` carries PROOF@0.4-draft dated 2026-11-28. `5da5aea7` and `b1527ade` carry PROOF@0.1 and @0.2. `f47c99eb` is LOCK v1.0.1. The dedicated check was pending at the reviewed head. |
| N02 · Scope and locked quotation, lines 33–38 | VERIFIED | The note (7) quotation matches [LS] lines 243–245 after normalizing whitespace. The expectation claim applies to (b) using case (i) and the prescribed per-row inequality. Note (5), lines 227–240, retains its sequence formulation. |
| N03 · Prop. ER statement and proof spans, line 50 | VERIFIED | `W3-POST2/STATEMENT.md` lines 83–94 and `C_expectation.md` lines 8–15 give the bound at a single row for every qualifying fixed pair with one common onset and constant. In case (i) the dependence is exactly restricted to the listed parameters, with $g_0$ used for the wide floor. Lines 44–55 assemble size-tail, superset, underfitting and bad-noise-event bounds. |
| N04 · Prop. ER registry, checks and file hashes, line 50 | VERIFIED | Registry line 362 is `W3-POST2:C@1.0.7`, with the exact quoted status `PROVED-CHECKED, conditional on W2-APP:POST`. Line 153 records `W2-APP:POST@1.0.7` as PROVED-CHECKED. The K-BC and K2 records confirm the attributed v1 and v2 verdicts. The C1 disposition and both C2 reviews confirm PASS. Whole-file LF-normalized SHA-256 prefixes are `cb6c71d2b4fd81d6` for `STATEMENT.md` and `24ee17138fbafae7` for `C_expectation.md`. The adjacent, unchanged W2-APP:POST proof pin is also correct, `38d0d65010d1c3cc`. |
| N05 · L-DES sentence, lines 53–56 | VERIFIED-WITH-AMENDMENTS | NITPICK N05. `94b7ee11` on `dept/theory` contains the DEFINITIVE v1.0 `L-DES.md` with whole-file LF-normalized SHA-256 prefix `30c2ababb7e4b1a6`. L-FLOOR uses B1/B2-core/B2 directly. The prose can identify which L-DES facts this proof needs, since L-DES also exports other bounds. |
| N06 · Step 6 claim and domain, lines 177–183 | VERIFIED-WITH-AMENDMENTS | NITPICK N06. The Step 0 loss is identical on the proof domain and equal to one on its complement, so it dominates each measurable convention for the loss with values in $[0,1]$. The onsets $n_{C_q+1}$ and $n_\beta$ belong to the sequence of laws. Step 6 claims the bound for (b) along such a sequence. |
| N07 · Step 6(1), case (i) hypotheses and target, lines 185–192 | VERIFIED | L-RAND Setting lines 24–34 gives $n\ge3$, fixed $A\ge1$, $2\le p\le n^A$, a centered design with all column norms squared $n-1$, and $1\le s_0'\le K$. Its energy bound and both anchored floors match L-T03♯ lines 21–24 and [W3P] lines 66–75 with the actual support size. The BM subclass adds BM($c$). $J=\emptyset$ in (F$_\lambda$) gives (F$_0$), as stated in the cited lines 24–25 and 47 of W3-POST2's statement. The locked maximum gives $c>c_0(s,A)\ge c_0(s_0',A)$. The response $X\theta^*+e$ gives G at $\sigma_*^2=1$ and zero intercept. W3-POST2 lines 15–16 import the coded target of [W3P] §0, which is L-RAND's kernel by L-SCORE(1). Conditionally on each pair, constant response is a Gaussian null event. Thus the integral of $Z^{\rm(i)}$ is the expectation of $\delta_n$ in Prop. ER. |
| N08 · Step 6(1), finite maxima, lines 192–193 | VERIFIED | Take the maxima of $C(s_0')$ and $n_0(s_0')$ over $s_0'\in\{1,\ldots,s\}$. Each bound applies to its row as soon as the common onset is reached, including when $s_0(n)$ varies. With the unit noise fixed, both maxima depend only on $(s,A,\kappa)$, hence only on $(s,A,\bar b,\varphi,c_\psi,C_\beta)$. |
| N09 · Step 6(2), design event and onset, lines 194–196 | VERIFIED | The terms $3$, $2s$, $n_B$ and $n_{C_q+1}$ give the L-FLOOR row hypotheses used in Step 1. From $n_\beta$ on, L-FLOOR (vi) gives BM on $\mathcal A_n$, so membership holds at the actual $s_0(n)$. The threshold $n^\circ_E$ permits ER at that size. Step 2 supplies the almost-sure equality of losses on the event. $n_B$ adds dependence on $L$ to the allowed parameters for $n''$. |
| N10 · Step 6(3), zero extension and Fubini, lines 197–200 | VERIFIED | L-FLOOR (vii) gives a Borel raw-design event and a Borel pair on the full-retention set containing it. L-RAND gives the Borel fixed-design loss. The zero extension is Borel and bounded on the product space. Independence of $X^r$ and $e$ gives the product law, so Fubini yields the displayed integral. The inner integral is bounded by $C^\circ r_n\mathbf1_{\mathcal A_n}$ by N08–N09. The remaining contribution of $Z^{(b)}_n$ is at most $P(\mathcal A_n^c)$ because the loss is bounded by one. Conditioning on the raw design uses exactly the event measurability needed for this argument. |
| N11 · Step 6(3), exponential remainder, lines 200–202 | VERIFIED-WITH-AMENDMENTS | NITPICK N11. L-FLOOR (o) gives $5n^Ae^{-c_2n/L^4}$ with universal $c_2=10^{-5}$. For $r_n=\sqrt{\log n/n}$ its ratio to $r_n$ tends to zero at fixed $(A,L)$. The elementary exponential comparison adds $n_{A,L}$ to the existing Step 6 onsets when stating the resulting bound for the expectation. |
| N12 · Route and MPP pointer, lines 203–205 | VERIFIED | MPP lines 104–106 name the per-row ER case-(i) bound for (b). Lines 106–110 separately require the (a) step for S-4alt and its associated note (5) remark. Step 6 proves the note (7) addition for (b) only. The earlier steps do not use it. |
| N13 · T-5, line 217 | VERIFIED | The noise in Step 6(3) is independent unit Gaussian after the deterministic scaling. The event and pair entering the integral depend only on the raw design. |
| N14 · T-7, line 219 | VERIFIED | Step 6(1) takes both maxima explicitly over the possible support sizes. The existing Step 3 reference covers the corresponding note (5) argument. |
| N15 · T-10, line 221 | VERIFIED | Full retention on $\mathcal A_n$ identifies the raw and retained dimensions in ER. Step 6 bounds the Step 0 loss with value one on every data set outside the proof domain. |
| N16 · T-14, line 224 | VERIFIED | The Step 6 dependence of $C^\circ$ and $n''$ matches N08–N09. The ER constants are existence constants. The rest of the row is inherited from the earlier check. |
| N17 · T-23/T-26, line 229 | VERIFIED | The listed maximum is the starting index for Step 6's per-row bound. The lemma onset and the design probability onset within $n''$ depend on fixed parameters. The A4–A5 and A7′(b) onsets come from the law sequence. |
| N18 · T-24, line 230 | VERIFIED | The quoted restriction matches the checklist's line 31, with sentence capitalization and punctuation adapted. The approved route uses a Borel zero extension of the integrand in Steps 3 and 6(3) and charges $P(\mathcal A_n^c)$. |
| N19 · T-31, line 234 | VERIFIED | L-T03♯ remark (2) describes the data-free rate in T02(i♯). `C_expectation.md` lines 35–36 use the same data-free $b_-$ in the numerator identity for Lemma C2. The identity applies to the integrated numerator ratio before restriction to the good event. |
| N20 · T-33, line 235 | VERIFIED | L-T03♯ remark (3) and `C_expectation.md` lines 45–53 have the stated scope. [T03R] (C8), checked in `W3-T03ACC/sources/W1-T03R/PROOF.md` lines 194–197, factors the score ratio for each underfitting $S\in\Omega$ through the comparison score at $S\cup S_0$. This is valid even when the union exceeds the cap. |
| N21 · §6 note (7), line 240 | VERIFIED | The new pointer correctly gives Step 6 and limits the expectation addition to (b). |
| N22 · Lean annotations, lines 176 and 244 | VERIFIED-WITH-AMENDMENTS | NITPICK N22. The tiers are correct. MPP §5's per-step deliverable at line 224 also calls for the named axioms. Record the named inputs behind ER case (i) and keep Fubini in tier 2. |

## Amendments

### N05 · NITPICK · L-DES scope

Old

```markdown
because every conclusion of Thm S is a statement about $\Pi(S\mid D_n)$; L-DES (Lead-D) — its content for $q=q_n(1)$ is
derived directly from the checked bridges B1/B2-core/B2 inside L-FLOOR (o)–(iv); L-DES@1.0 (Lead-D, DEFINITIVE, sha 30c2ababb7e4b1a6,
`dept/theory` 94b7ee11) is not consumed; L-FLOOR (o)–(iv) keep the direct derivation from the checked bridges. Not cited as premise:
```

New

```markdown
because every conclusion of Thm S is a statement about $\Pi(S\mid D_n)$; L-DES@1.0 (Lead-D, DEFINITIVE, sha 30c2ababb7e4b1a6,
`dept/theory` 94b7ee11). For $q=q_n(1)$, L-FLOOR (o)–(iv) obtain the design-event probability and the design bounds used here
directly from the checked bridges B1/B2-core/B2 together with the locked assumptions. Not cited as premise:
```

### N06 · NITPICK · Measurable convention

Old

```markdown
first inequality holds for any $[0,1]$-valued convention off the domain.)
```

New

```markdown
first inequality holds for any measurable $[0,1]$-valued convention off the domain.)
```

### N11 · NITPICK · Onset of the simplified expectation bound

Old

```markdown
by (1) at $s_0$. L-FLOOR (o) bounds $P(\mathcal A_n^c)$. Finally $5n^Ae^{-c_2n/L^4}/r_n\to0$, so the right side is $O(r_n)$; explicitly
it is at most $(C^\circ+1)r_n$ for every $n\ge n_{A,L}$, where $n_{A,L}$, depending on $(A,L)$ only, is such that
$5n^Ae^{-c_2n/L^4}\le r_n$ for all $n\ge n_{A,L}$ (it exists because the ratio tends to $0$). ∎ (note (7))
```

New

```markdown
by (1) at $s_0$. L-FLOOR (o) bounds $P(\mathcal A_n^c)$. Since $5n^Ae^{-c_2n/L^4}/r_n\to0$, there is an $n_{A,L}$ depending
only on $(A,L)$ such that $5n^Ae^{-c_2n/L^4}\le r_n$ for every $n\ge n_{A,L}$. Thus $E^*Z^{(b)}_n\le(C^\circ+1)r_n$ for every
$n\ge\max\{n_{C_q+1},n_\beta,n'',n_{A,L}\}$, which gives the claimed $O(r_n)$ bound. ∎ (note (7))
```

### N22 · NITPICK · Name the Lean dependencies

Old, in the Step 6 heading

```markdown
*[Lean: tier 3 (cited Prop. ER) + tier 2 (Fubini).]*
```

New

```markdown
*[Lean: tier 3 (Prop. ER case (i), P1/P2/P4) + tier 2 (Fubini).]*
```

Old, in §7

```markdown
Step 6: tier 3 (cited W3-POST2:C) + tier 2 (Fubini).
```

New

```markdown
Step 6: tier 3 (W3-POST2:C case (i), P1/P2 for the χ² facts and P4 for the Gamma/IG bounds) + tier 2 (Fubini).
Prop. ER also uses the fixed-$b$ marginal identity (Lean module 3b, with G1(c) if needed). The design probability bound comes from Step 1 (P3).
```
