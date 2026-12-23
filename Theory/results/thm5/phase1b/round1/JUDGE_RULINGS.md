IMPORTANT: 5  NITPICK: 7

# Theorem 5, phase 1 (restart in the adopted form), round 1: Judge rulings

Judge: Fable 5.2 (Claude Work), 2026-12-06. Same seat for the whole Theorem 5 cycle.

**Read.** `Docs/HQ/THEORY_PROTOCOL.md` (main); `BRIEF_PROVERS.md`, `BRIEF_COUNCIL.md`, `MERGED.md` (ce43f5d6, in full),
`CITE_VERIFY.md`, `REVIEW_CF.md`, `REVIEW_CA.md`, `REVIEW_CN.md`; `Theory_work/LEDGER.md` (main, all rows);
`Theory_work/Dept/t4/THM4.md` §1.1, §1.3; Theorem 2 `PROPOSAL_FINAL.md` (statement, constants); T5U `PROPOSAL.md`
(row table) and `round3/JUDGE_RULINGS.md`. Not read: `DRAFT_A.md`, `DRAFT_F.md`.

**Checked myself.**
- *Engine.* `Scripts/SMC_BVS/core` at `dept/theory-t5` e17fcf6c has no diff from tag `method-v3.1.1-listpip`
  (7100bb3b). Read: `cpp/v3_ledger.h` (whole file), `cpp/v3_core.cpp:140–148, 268–278, 350–518`,
  `cpp/v3_engine.h:60–200, 270–422`, `cpp/v3_start.h:66–100`, `cpp/v3_util.h:115–128`, `v3_preprocess.R:14–26`,
  `v3_setup.R:55–81`, `v3_run.R:200–279`, `v3_fit.R:160–177`.
- *Lemma C.* Re-derived (C.1) from the score of `THM4.md` §1.3 (prior ratio, both Schur complements, the augmented
  least-squares decrement), (C.2), the count and level of (C.4)(d), (C.5)–(C.9), bounds (A1) and (A2). All hold.
  The margin is $\tfrac12(\varphi C_\beta-\sqrt{2u})^2-1$, positive exactly when $\varphi C_\beta>\sqrt{2u}+\sqrt2$.
- *Constants.* $C_{\rm sel}(1,1)=32\sqrt2=45.25$, $C_{\rm sel}(10,1)=106.13$; $C_{\rm cert}(16)=5\sqrt2=7.07$;
  $\varphi_{\rm cert}(1,1)=5/32$. S1: $14.14<45.25$. Equicorrelated arm: $10.0<45.25$. Both for every $(s,A)$.
- *Counterexample of §5.* Hypotheses of Theorem 2(b) hold; the limit is $\tfrac12(\varphi C_\beta)^2-1$ for the two
  true predictors and $-1$ for a null one. It covers $\varphi C_\beta<\sqrt2$ only.

**Verdict.** The mathematics stands: Theorem T, C1, Corollary G, Lemma C with $C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$,
Lemma D as a sketch, and the comparison $C_{\rm cert}/\varphi<C_{\rm sel}$ on both designs. Five items must be fixed:
how N5-d is carried (J1-1), its exact text (J1-2), the form of C2 (J1-3), the probability form of Corollary S
(J1-4), and the sharpness claims (J1-5). Nothing breaks a theorem.

---

## Remark table

27 remarks, merged into 5 IMPORTANT items and 7 NITPICK items. "Seat" is the seat's own tag.

| Remark | Seat | Ruling | What I verified | Item |
|---|---|---|---|---|
| CF-1 | important | **IMPORTANT** | No forward path with prefix scoring and no subset closure in `cpp/v3_core.cpp:443–480` or `cpp/v3_engine.h:379–419`. A code-property row cannot pass on code that does not exist. | J1-1 |
| CA-3 | important | **IMPORTANT** (same as CF-1) | Same. | J1-1 |
| CN-1 | important | **IMPORTANT** (same as CF-1). Its status "specification accepted, conformance pending" is **not** adopted. | Same. | J1-1 |
| CF-2 | important | **IMPORTANT** | All four points hold: the candidates of (H) are fixed nowhere in the row; "$K$" is not named; the ranking statistic is undefined; eligibility is exact only under (I1). | J1-2 |
| CA-4 | important | **IMPORTANT** | $y=x_1$ is valid data. The fit is then exact, the residual variance is zero and the $t$-statistic is $0/0$. | J1-2 |
| CN-4 | minor | (a) **IMPORTANT** (same as CA-4, prefix lengths added); (b) sustained, goes to the release gate | (b): under placement (i) a run can stop at a new checkpoint. | J1-2, J1-1 |
| CF-3 | important | **IMPORTANT** | §4.5 uses neither (IN), nor $C_{\rm sel}$, nor A5, nor a sampler row. Code: `cpp/v3_engine.h:394–399, 407–415`. | J1-3 |
| CN-3 | important | **IMPORTANT** | $S_0$ is add-stationary with probability tending to one (the converse of C2). Read over all of $\Omega$, "(H) passes at some $\hat S$" is then nearly certain and the display is false. | J1-3 |
| CA-2 | important | **IMPORTANT** | No row bounds $P^*(J_n)$ from below. Under the §1 convention a positive statement "with probability tending to one" is not what §4.7 proves. | J1-4 |
| CN-2 | important | **IMPORTANT** (same as CA-2) | Same. | J1-4 |
| CA-1 | important | **IMPORTANT** | The example covers $\varphi C_\beta<\sqrt2$. Between $\sqrt2$ and $\sqrt{2u}+\sqrt2$ nothing is proved. Note (i) of C2 says more. | J1-5 |
| CF-4 | minor | **IMPORTANT** (same as CA-1; raised, because note (i) is inside the statement to be signed) | Same. | J1-5 |
| CF-5 | minor | NITPICK | True. Its sentence is included in the text of J1-5. | N1-1 |
| CF-6, CA-5, CN-5 | minor | NITPICK | `CITE_VERIFY.md` "New" 1–3. The route itself (W-1 implies both rows) is valid. | N1-2 |
| CF-7, CA-6, CN-6 | minor | NITPICK | "$s+u\le K$" fails for fixed $p<s+u$; the feasibility claim itself is true. Exercise 2.7.10 is an exercise. | N1-3 |
| CF-9, CA-8, CN-7 | minor | NITPICK | Line references checked (see Ledger rulings). L-22's last sentence is used in the first claim of T(3). | N1-4 |
| CA-7, CN-8, CF-11 | minor | NITPICK | $5/32=0.15625$; $(\sqrt{54}+2)/0.5=18.70$; $\varphi_{\rm cert}(5,2)=0.0635$. | N1-5 |
| CF-8 | minor | NITPICK | The partition depends on the data. | N1-6 |
| CF-10 | minor | NITPICK | The cited Proposition 5.4(1) is in a superseded file. | N1-7 |

---

## Required fixes

Round 2 is a fix-check. The provers apply J1-1 to J1-5 exactly, and N1-1 to N1-7 as worded. The council re-checks
the J items only.

### J1-1. Row N5-d: two definition rows, a label, a release gate (CF-1, CA-3, CN-1, CN-4(b))

1. Delete row N5-d from §3.2. Insert rows **N5-d1** and **N5-d2** with the exact texts of "Ledger rulings" below.
   Tag each `NEW`, Route F, **definition of the augmented method**. Conformance cell, verbatim:
   "No: not implemented at `method-v3.1.1-listpip`."
2. In §1 ("The run") define two objects.
   - *Shipped method:* the uninterrupted final run of v3.1.1.
   - *Augmented method:* the shipped run followed by check (H) with its closure (N5-d1) and, where stated, by
     PathSearch (N5-d2).
   State once which results are about which: Theorem T, C1, C2(i), C2(i′), Corollary G, Corollary S in case SP-0
   and Corollary V hold for the shipped method (and for the augmented one). C2(ii) is about the augmented method
   with N5-d1. Corollary S in case SP-1 is about the augmented method with N5-d2.
3. Print this label with C2(ii) and with SP-1, verbatim: "**Statement about the augmented method. No released
   engine implements it (`method-v3.1.1-listpip` does not). It certifies no fit until release gate RG-5 passes.**"
4. Move the six implementation items and the four conformance checks of §3.2 into a new section
   "**Release gate RG-5**". It is not a ledger row and has no ledger status. Add to it:
   - bit-identity of `pip_primary`, `pip_r`, `mpm`, `log_Z`, `log_Z_r` and of the stream positions, searches on
     against off: under placement (ii) on every completed fit; under placement (i) on runs that complete under
     both settings;
   - the list of outputs that may change (`hpm`, `hpm_F`, provenance, `near_ties`, top store, list fields, flags;
     under placement (i) with PathSearch before the final local search also `local_search`, `hpm_before_local`,
     E3 and the LS0 fields);
   - under placement (ii): re-scoring every stored model reproduces its stored $F$ bit for bit;
   - a perfect-fit fixture ($y=x_1$) in which a later path coefficient is zero;
   - the numerical rule the code uses for "eligible", named with file:line;
   - under placement (i): the Route-F evidence of L-13, L-22 to L-27 and of N5-a, N5-b, N5-c, N5-e, N5-f is read
     again at the new tag. The row texts do not change, so no REVISIT.
   Until RG-5 passes, no fit is called certified by (H) and no text says that the engine runs (H) or PathSearch.
5. Delete §6.1 options (i) and (ii) and every occurrence of "specification accepted, conformance pending".
6. In the use maps (§3.1, §4.6, §4.7, the closing list of §4.8) replace "N5-d" by N5-d1 (C2(ii)) or N5-d2 (SP-1).

### J1-2. The definitions must be exact and total (CF-2, CA-4, CN-4(a))

The two row texts below are the specification. §2.2 (check (H)), §2.4 (SP-1) and the release gate use the same
words. In particular:
1. **Candidates.** Check (H) is applied to the list $\mathcal C_H$ of row N5-d1, fixed before any score of check
   (H) is made. "A deterministic function of the data and of the scored set" becomes "of the data and of the
   run's outputs at the time it runs".
2. **Path length.** PathSearch makes at most $K$ additions, $K=\min(p,\lfloor n/2\rfloor)$ of $\Omega$, and scores
   at most $K(K+1)/2$ models. SP-1 says that its guarantee needs $K\ge\min(p,k'_{\rm fix})$.
3. **Ranking.** "$|t|$-statistic" is replaced everywhere by
   $$\tau_j(F):=\frac{\lvert x_j^\top(I-P_{F\setminus\{j\}})\,y\rvert}{\lVert(I-P_{F\setminus\{j\}})\,x_j\rVert}\ =\ \frac{\lvert\hat\beta_j\rvert}{\sqrt{(G_F^{-1})_{jj}}},$$
   ties to the smallest index. It gives the order of the $|t|$-statistics whenever the residual sum of squares is
   positive, and it is defined on every valid data set, because eligibility keeps $G_F$ positive definite.
4. **Prefixes.** Lengths $1,\dots,k$ at step $k$.
5. **Eligibility.** Exact under (I1), like every comparison of the engine rows. The numerical rule is a release-gate
   line, not part of the row.

### J1-3. Theorem C2: tested candidates; containment split from the best-model claim (CF-3, CN-3, CF-11 second point)

Replace the definition of check (H) in §2.2 by:

> **Check (H)**, for a fixed cap $u\ge1$. A model $S\in\Omega$ is *add-stationary* when
> $\gamma(S\cup\{j\})\le\gamma(S)$ for every $j\notin S$ with $S\cup\{j\}\in\Omega$. The method tests a finite list
> $\mathcal C_H\subseteq\Omega$ of candidates, chosen from the data and the run before any score of check (H) is
> made (row N5-d1). **(H) passes at $\hat S\in\mathcal C_H$** when (H1) $|\hat S|\le u$ and (H2) $\hat S$ is
> add-stationary. The **subset closure** then scores every subset of every passing candidate. The closure is a
> search, not a pass condition.

Replace Theorem C2 by:

> **Theorem C2.** Let $C_{\rm cert}(u):=\sqrt{2u}+\sqrt2$.
>
> **(i) Containment (a property of the posterior).** Assume A1 to A4 and A6 with $1\le s_0\le s$, the floor of
> A7′(a) on the window $u$ (row A7′$^u$(a)), and A7′(b) with a fixed $C_\beta>C_{\rm cert}(u)/\varphi$. Then
> $$P^*\big(\text{some }S\in\Omega\text{ with }|S|\le u\text{ and }S\not\supseteq S_0\text{ is add-stationary}\big)\to0 .$$
> Hence, for every list of candidates, $P^*\big(\text{(H) passes at some }\hat S\in\mathcal C_H\text{ with }\hat S\not\supseteq S_0\big)\to0$.
> For $u<s_0$: (H) passes with vanishing probability.
>
> **(i′) Shipped engine (row N5-f; no code change).** Under the assumptions of (i),
> $$P^*\big(\text{a local search of the final run ends with `no\_improvement` at a model }C,\ |C|\le u,\ C\not\supseteq S_0\big)\to0 .$$
>
> **(ii) Best model (augmented method; row N5-d1).** Assume the hypotheses of Theorem 2(b), the floor of A7′(a)
> on the window $\max\{j_0,u\}$ (row A7′$^u$(a)), and A7′(b) with a fixed
> $C_\beta>\max\{C_{\rm sel}(s,A),\,C_{\rm cert}(u)/\varphi\}$. Then, for every calibration and all $N,R,T,L$, in the
> uninterrupted run of the augmented method,
> $$P^*\big(\text{(H) passes at some }\hat S\in\mathcal C_H,\ \ \hat H\ne S_0\big)\to0 .$$
> Hence the three bounds of C1(b) hold with "(H) passes at some $\hat S\in\mathcal C_H$" in place of
> "$S_0\in\mathcal S$" and $o(1)$ in place of $2C_Er_n$.
> *Converse (joint form).* $P^*\big(S_0\in\mathcal C_H,\ s_0\le u,\ \text{(H) fails at }S_0\big)\le2C_Er_n$.

Also:
- (ii) carries the label of J1-1. (i) and (i′) carry no label and use no N5-d row.
- Note (ii) of C2 is deleted (it is now the last sentence of (i)). Notes (iii) to (v) attach to (ii). Note (i) is
  replaced by the text of J1-5.
- §4.6 is split the same way: (i) is Lemma C; (i′) is (i) with N5-f; (ii) is (i), then N5-d1, (IN) and T(4).
- Use map: Lemma C and C2(i) do not use A5, (IN) or any engine row. C2(i′) uses N5-f. C2(ii) uses N5-d1, (IN),
  L-26.

### J1-4. Probability forms under the launch convention (CA-2, CN-2)

1. Add to the launch convention of §1: "Every probability statement of this file bounds an error event
   intersected with $J_n$. No statement says that a launched run succeeds with probability tending to one: no row
   controls $P^*(J_n)$."
2. Replace the display of Corollary S by:

> Then, for every calibration and all $N,R,T,L$, in the uninterrupted run,
> $$P^*\Big(\widehat{\mathrm{HPM}}\ne S_0\ \text{ or }\ \mathrm{MPM}^{\rm list}\ne S_0\ \text{ or }\ \max_j\big|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}\big|>1-\Pi(S_0\mid D_n)\ \text{ or }\ \frac{Z^{\rm list}}{Z}<\Pi(S_0\mid D_n)\Big)\to0 .$$
> So for every $\varepsilon>0$ there is $K_\varepsilon$ with
> $P^*\big(\max_j|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}|>K_\varepsilon r_n\big)\le\varepsilon$ and
> $P^*\big(|Z^{\rm list}/Z-1|>K_\varepsilon r_n\big)\le\varepsilon$ for all large $n$.

3. In §2.1, large-sample reading of (1): replace "Hence $\widehat{\mathrm{MPM}}=z_n$ on that event with probability
   tending to one" by "Hence $P^*\big(\min_rW_r\ge a,\ \widehat{\mathrm{MPM}}\ne z_n\big)\to0$."
4. Any other sentence of the form "with probability tending to one, [a run output is right]" is rewritten as the
   probability of the error event tending to zero.

### J1-5. Sharpness claims (CA-1, CF-4; includes the sentence of CF-5)

1. §0(a): replace "The term $\sqrt2$ cannot be lowered: A's counterexample has an add-stationary empty model
   whenever $\varphi\,C_\beta<\sqrt2$." by "Lemma C fails when $\varphi\,C_\beta<\sqrt2$ (counterexample, §5).
   Whether the term $\sqrt{2u}$ is needed is open."
2. Note (i) of Theorem C2, verbatim:

> (i) **At Theorem 2's own constant.** The maximum in (ii) equals $C_{\rm sel}(s,A)$ exactly when
> $\varphi\,C_{\rm sel}(s,A)\ge\sqrt{2u}+\sqrt2$. On that domain the hypothesis on the signal is the one of Theorem
> 2(b) and nothing more. This is a comparison of two sufficient proof constants, at the present value of
> $C_{\rm sel}$, which is not sharp. Outside the domain the theorem asks more than Theorem 2(b). Some extra
> condition is needed for a check based on add-stationarity: when $\varphi\,C_\beta<\sqrt2$ there is a design
> satisfying every hypothesis of Theorem 2(b) in which a wrong model is add-stationary with probability tending
> to one (§5). For $\sqrt2\le\varphi\,C_\beta\le\sqrt{2u}+\sqrt2$ nothing is proved either way. The example
> concerns add-stationarity; it does not show that the conclusion of (ii) fails.

3. §4.5 reconciliation table, last row: "it shows the term $\sqrt2$ is exact" becomes "it shows that Lemma C
   fails below $\sqrt2/\varphi$".
4. §5, after the counterexample: "The term $\sqrt2$ in $C_{\rm cert}$ is exact." becomes "The level $\sqrt2/\varphi$ is
   necessary for Lemma C. The term $\sqrt{2u}$ is not shown to be needed: for $p\le n^A$ the same proof gives
   $\sqrt{4Au/(2A+1)}$ in its place (remark, not claimed in the statement)."
   The constant of the statement stays $\sqrt{2u}+\sqrt2$.

### Nitpicks (apply as worded; not re-checked by the council)

- **N1-1 (CF-5).** Covered by the text of J1-5(2).
- **N1-2 (CF-6, CA-5, CN-5).** §3.3 reproduces the Test texts of rows A7′$^u$(a) and A7⁺(a) as ruled below. Drop
  "Same form, stronger" for Yang–Wainwright–Jordan and "All three cited conditions are stronger than ours".
  Equicorrelation: add "$\rho\in[0,1)$".
- **N1-3 (CF-7, CA-6, CN-6).** Lemma D: add A2 ($|S_0|\le s$) to its hypotheses and bracket; add to its conclusion
  that every column of $S_0$ is retained; state the factor $n/(n-1)$ in step 4; for centring cite the two-line
  argument of `CITE_VERIFY.md` V-2, not Exercise 2.7.10. Lemma C, line after (C.4): replace
  "$|S|+1\le s+u\le K$ for large $n$" by "$|S|+1\le\min(p,s+u)\le K$ for $n\ge2(s+u)$".
- **N1-4 (CF-9, CA-8, CN-7).** §3.2 reproduces the conformance lines as ruled below. L-22 is tagged for both
  claims of T(3). N5-c "Used in": Corollary V only. §3.1: add §4.7 to the row of A1–A7′. §4.7: drop L-06 from the
  bracket of SP-1 (A6 enters Corollary S through (IN)), unless a direct use is shown.
- **N1-5 (CA-7, CN-8, CF-11).** Print $5/32$ (or $0.157$) where $0.156$ is used as a sufficient bound, and
  $0.064$ for $(5,2)$. §0: $18.70$, not $18.72$. §4.5 table, row "Constant": "A's condition implies it".
  Distinguish "$C_{\rm cert}/\varphi<C_{\rm sel}$" (strict, both designs) from equality of the maximum.
- **N1-6 (CF-8).** SP-0: "On the event that $S_0$ lies inside one block (which needs $s_0\le16$), $S_0\in\mathcal S$.
  For $s_0=1$ this event is the retention of one column, so (SP) holds." No probability is claimed for the event
  when $s_0\ge2$.
- **N1-7 (CF-10).** Corollary V: label the three conditions "sufficient conditions, not assumed". Mark the
  total-variation sentence "remark, not used", or delete it.

---

## N5-d

**Ruling.**
1. **N5-d as written is REJECTED.** A Route-F row states a property of code read at a tag. The code does not
   exist at `method-v3.1.1-listpip`. "Specification accepted, conformance pending" is a pending status under
   another name; it is not a ledger status and I do not adopt it.
2. **It is replaced by two definition rows, N5-d1 (check (H) and closure) and N5-d2 (PathSearch).** Each defines
   the method that the statement is about, as L-15 defines the sample space and L-26 the reported best model.
   The test of a definition is that it is exact, deterministic, defined on every valid data set, and stated
   plainly as not implemented. That is Route F, with the conformance cell "No: not implemented", as L-11 and L-12
   carry "conformance: No, idealisation". The rows pass this test when J1-1 and J1-2 are ruled resolved.
3. **Implementation is not a ledger matter.** The six implementation items and the checks go to release gate
   RG-5 (J1-1, item 4). Theorem 4's rows are untouched: L-15, L-26 and L-27 already cover "searches" and
   "search models", so no text changes and nothing is marked REVISIT.
4. **C2 is split** (J1-3). The containment part C2(i), and its reading for the shipped engine C2(i′), need no
   N5-d row. Only C2(ii) and SP-1 rest on a definition row. The adopted C2 is C2(ii), unchanged in content.

**Can "every assumption has a passed test" be met?**
- **In the letter: yes**, in round 2 at the earliest. After J1-1 to J1-5 every Theorem 5 row has a recorded
  passed test: N5-a, N5-b, N5-c, N5-e, N5-f by code read at the tag; the two window rows by literature; N5-d1
  and N5-d2 as definitions.
- **In substance: only if the owner accepts that reading.** A passed N5-d1 or N5-d2 says that the augmented
  method is well defined. It does not say that any engine performs it. No test of that exists, and none can
  exist in phase 1. I do not rule that the owner's condition is satisfied in the sense he intends. That is his
  decision.

**Owner decision D-1** (needed at the phase-1 signature, not before round 2):
- **(a)** Sign C2(ii) and SP-1 as statements about the augmented method, with the label and RG-5. Phase 1 can
  close. Phase 2 proves them from the definitions; no proof step depends on an implementation.
- **(b)** Sign only what holds for the shipped engine: Theorem T, C1, C2(i), C2(i′), Corollary G, Corollary S in
  case SP-0, Corollary V. C2(ii) and SP-1 leave Theorem 5, with N5-d1, N5-d2 and A7⁺(a), and come back through
  phase 1 when the code exists.
- **(c)** Have the searches written first and pass N5-d1 and N5-d2 by code read at the new tag. Phase 1 stays
  open meanwhile.

**Judge's recommendation: (a).** The adopted form already listed N5-d as "new code; design choice; conformance at
the new tag" (T5U `PROPOSAL.md`, row table), so (a) is the form the owner adopted, now with an honest status.

---

## Ledger rulings

The manager writes only from this section. "Evidence" for every row below: "T5 phase 1b R1 JUDGE_RULINGS.md
(`dept/theory-t5`, commit of this file)", plus the items named in the row. "Theorems using it": "Theorem 5
(phase 1, proposed)", with the part named in the row.

**Existing rows.** All tags "uses L-xx" are accepted: L-01 to L-07, L-11 to L-15, L-17, L-22 to L-27. No CHANGES.
No row text changes. The manager adds Theorem 5 to their "Theorems using it" cells. **Theorem 4 is not marked
REVISIT.** (IN), (SP), (V½), (V0) and the quantifiers on $C_\beta$ are not rows: accepted.

### N5-a: ACCEPT WITH TEXT. Status: passed
- **Exact statement.** "**N5-a (Top store and list outputs).** The store $\mathcal T$ holds the
  $\min\{|\mathcal S|,40p+1\}$ $\succ$-largest models of the scored set $\mathcal S$; in particular
  $\widehat{\mathrm{HPM}}\in\mathcal T$. The list outputs are the exact renormalisation of $\gamma=\varpi m$ on
  $\mathcal T$: $\mathrm{PIP}^{\rm list}_j=\sum_{S\in\mathcal T,S\ni j}\gamma(S)/\sum_{S\in\mathcal T}\gamma(S)$,
  $\mathrm{MPM}^{\rm list}=\{j:\mathrm{PIP}^{\rm list}_j>1/2\}$, $Z^{\rm list}=\sum_{S\in\mathcal T}\gamma(S)$."
- **Used in.** T(5); Corollary S.
- **Test.** "Route F (Fundamental): definition of the list outputs; design fixed in the code. v3 conformance at
  tag method-v3.1.1-listpip: Yes, given I1, for a completed fit; read by the three council seats and the judge.
  `cpp/v3_ledger.h:35–57` (order; the store keeps the capacity-best of everything offered), `:78` (capacity
  $40p+1$, HPM order), `:89–94` and `:104–113` (every fresh score is offered to the best-model record and to the
  store); `cpp/v3_util.h:121–126` (the same order as the best-model rule); `cpp/v3_core.cpp:407–409` (ledger and
  cache are created inside the final run), `:427` (inherited models are offered to the record and the store
  through `offer_stores`; they do not enter the cache), `:358–362, 366, 510` (the store is returned);
  `v3_run.R:210, 220, 245–268`; `v3_fit.R:176` (list fields only on a completed fit). Two exceptions, neither on a
  completed fit's path to the store: `cpp/v3_core.cpp:502` offers to the best-model record alone, in the
  numerical-failure branch; the centre of the final local search enters the cache without a score event
  (`cpp/v3_engine.h:382`, called at `cpp/v3_core.cpp:456`), and it is the current best model, already offered."

### N5-b: ACCEPT (SP-0 only). Status: passed
- **Exact statement.** "**N5-b (Block tables scored).** Every block submodel $U\subseteq C_b$ with $|U|\le K$
  belongs to the scored set of the final run."
- **Used in.** Corollary S, case SP-0 only.
- **Test.** "Route F (Fundamental): design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes,
  given I1; read by the three council seats and the judge. `cpp/v3_start.h:76–98` (every $U\subseteq C_b$ with
  $|U|\le K$ is scored; larger ones are left NaN); `cpp/v3_core.cpp:372–387` (every non-NaN table entry is a fresh
  score event), `:408` (called in the final run, before the islands)."

### N5-c: ACCEPT WITH TEXT. Status: passed
- **Exact statement.** "**N5-c (Occupied models scored).** Every model occupied by a particle of a final island at
  any time, and every feasible candidate actually formed by a final move, accepted or not, belongs to the scored
  set. (An infeasible Gibbs addition and a neighbour step with no candidate form no candidate.)"
- **Used in.** Corollary V only ("visited implies scored").
- **Test.** "Route F (Fundamental): design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes,
  given I1; read by the three council seats and the judge. `cpp/v3_engine.h:89–101` (`eval` emits one score event
  per evaluated model), `:286–292` (every start state is evaluated). A candidate is evaluated before it can
  become the state: Gibbs `:120–122`, then `:131`; uniform swap `:152–153`, then `:158`; neighbour swap
  `:172–174`, then `:179`; independence `:184–186`, then `:191`. Resampling copies evaluated states (`:324–327`)."

### N5-d: REJECT as written. Replaced by N5-d1 and N5-d2

### N5-d1: ACCEPT WITH TEXT, as a definition. Status: accepted, pending J1-1, J1-2 and owner decision D-1
- **Exact statement.** "**N5-d1 (Check (H) and subset closure; definition of the augmented method).** After the
  final run the augmented method applies check (H), with the fixed cap $u$, to exactly these candidates, fixed
  before any score of check (H) is made: the best scored model at that time; the returned model of the final
  local search; the returned model of LS0, when LS0 is run. A candidate $\hat S$ passes when $|\hat S|\le u$ and
  $\gamma(\hat S\cup\{j\})\le\gamma(\hat S)$ for every $j\notin\hat S$ with $\hat S\cup\{j\}\in\Omega$. Every subset of
  every passing candidate joins the scored set. Check (H) is a deterministic function of the data and of the
  run's outputs at the time it runs; it reads no variate and changes no particle, weight, evidence factor or
  recording. $\widehat{\mathrm{HPM}}$, the store $\mathcal T$ and the list outputs are those of the enlarged
  scored set."
- **Used in.** C2(ii).
- **Test.** "Route F (Fundamental): definition of the augmented method, by construction. Conformance at tag
  method-v3.1.1-listpip: **No, not implemented**; stated plainly in the theorem file with C2(ii). The row says
  that the method is well defined, not that an engine performs it. Implementation is checked at release gate
  RG-5, which is not a ledger status."

### N5-d2: ACCEPT WITH TEXT, as a definition. Status: accepted, pending J1-1, J1-2 and owner decision D-1; removed if the owner drops PathSearch
- **Exact statement.** "**N5-d2 (PathSearch; definition of the augmented method).** After the islands the
  augmented method runs PathSearch on the standardised data. $F^{(0)}=\emptyset$. For $k=1,\dots,K$, with
  $K=\min(p,\lfloor n/2\rfloor)$: a column $j\notin F^{(k-1)}$ is eligible when $(I-P_{F^{(k-1)}})x_j\ne0$; if none
  is eligible the path stops; otherwise $F^{(k)}$ adds the eligible column with the largest
  $\{x_j^\top(I-P_{F^{(k-1)}})y\}^2/\lVert(I-P_{F^{(k-1)}})x_j\rVert^2$, ties to the smallest index. The members of
  $F^{(k)}$ are ordered by decreasing
  $\tau_j=\lvert x_j^\top(I-P_{F^{(k)}\setminus\{j\}})y\rvert/\lVert(I-P_{F^{(k)}\setminus\{j\}})x_j\rVert$, ties to the
  smallest index, and the nested prefixes of lengths $1,\dots,k$ are scored with the exact scorer. At most
  $K(K+1)/2$ models are scored; each lies in $\Omega$ and joins the scored set. PathSearch reads no variate and
  changes no particle, weight, evidence factor or recording. $\widehat{\mathrm{HPM}}$, the store $\mathcal T$ and
  the list outputs are read after it."
- **Used in.** Corollary S, case SP-1 only.
- **Test.** As N5-d1, with "Corollary S, case SP-1" in place of "C2(ii)".

### N5-e: ACCEPT WITH TEXT. Status: passed
- **Exact statement.** "**N5-e (Move count).** $B_n=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)\le16$."
- **Used in.** Every large-sample statement about the primary inclusion estimates (T(1), T(3), Corollary V).
- **Test.** "Route F (Fundamental): design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes;
  read by the three council seats and the judge. `v3_preprocess.R:22` (the rule, on the retained $p$);
  `v3_setup.R:66–70` (the production setup uses this single $B$); `cpp/v3_core.cpp:410` (the engine receives it);
  `cpp/v3_core.cpp:145–146, 274` (the engine rejects every $B$ outside $1..16$, so $B\le16$ holds for every
  setup)."

### N5-f (proposed by CF-3): ACCEPT WITH TEXT. Status: accepted, pending J1-3
- **Exact statement.** "**N5-f (Certified endpoints are add-stationary).** A local search of the final run (the
  final local search; LS0, when it is run) that terminates with `no_improvement` at a model $C$ has scored every
  $C\cup\{j\}$, $j\notin C$, when $|C|<K$, and none of them has $\gamma(C\cup\{j\})>\gamma(C)$. So (H2) holds at $C$."
- **Used in.** C2(i′); the reuse of a completed scan for (H2) in the release gate.
- **Test.** "Route F (Fundamental): design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes,
  given I1; read by Council-Fable and the judge, the other two seats to confirm in round 2.
  `cpp/v3_engine.h:394–399` (every flip is scanned; an addition is skipped only when $|C|\ge K$), `:407–415`
  (`no_improvement` only when no scanned neighbour has $F>F(C)$), `:97` ($F=\log\varpi+\log m$);
  `cpp/v3_core.cpp:456, 476` (the two searches)."
- It passes when C2(i′) is in the theorem file, tagged, and the other two seats have confirmed the lines.

### A7′$^u$(a), the floor on $\max\{j_0,u\}$: ACCEPT WITH TEXT. Status: passed
- **Exact statement.** "**A7′$^u$(a) (Small-set floor on the certificate window).** A7′(a) with $j_0$ replaced by
  $\max\{j_0,u\}$, for the fixed cap $u$ of check (H)."
- **Used in.** C2 (Lemma C on the window $u$; C2(ii) with Theorem 2(b)). New only when $u>j_0$.
- **Test.** "Route L (Literature), the route of L-07(a) and L-31: implied by a verified stronger condition, (4.5)
  of Zhang and Huang (2008), arXiv:0808.0967v1 p. 14, for centred predictors (zero mean is assumed in their
  Proposition 2, not printed with (4.5)), with $\varphi^2=\rho_*/\rho^*$ (derived); that condition bounds every
  finite set, so the window is covered. Same type, not a match: Yang, Wainwright and Jordan (2016), Assumption
  B, RE$(s)$ with $s=Ks^*$, arXiv:1505.07925v1 pp. 8–9 (a fixed floor on an uncentred normalised sample Gram
  matrix over all supports up to a fixed multiple of the true size; it backs the type of window, and the
  paper's own $K$ is not claimed to cover ours); Song and Liang (2023), A1(3), arXiv:1712.08964v2 p. 4 (a fixed
  floor on an uncentred, unstandardised sample Gram matrix of bounded columns over all subsets up to a diverging
  size; no floor and no value of $\varphi$ transfers). It holds on every window for correlation $\rho^{|j-k|}$
  with $\varphi^2=(1-|\rho|)/(1+|\rho|)$ and for equicorrelation $\rho\in[0,1)$ with $\varphi^2=1-\rho$ (derived,
  as in L-07). The passage from the population floor to the sample Gram matrix is Lemma D of the theorem file,
  not a claim of a cited paper."
- **Evidence, in addition.** T5 phase 1b R1 `CITE_VERIFY.md`, items W-1, W-2, W-3; T2 phase 1 R1 `CITE_VERIFY.md`,
  item 9(c).

### A7⁺(a), the floor on the path window: ACCEPT WITH TEXT. Status: passed; removed if the owner drops PathSearch
- **Exact statement.** "**A7⁺(a) (Small-set floor on the path window).** A7′(a) with $j_0$ replaced by
  $k'_1:=\max\{j_0,k'_{\rm fix}\}$, $k'_{\rm fix}=s\,\lceil(4s/\varphi^2)\log(4s^2/\varphi^2)\rceil$."
- **Used in.** Corollary S, case SP-1 only.
- **Test.** "Route L (Literature), the route of L-07(a) and L-31: implied by (4.5) of Zhang and Huang (2008),
  arXiv:0808.0967v1 p. 14, for centred predictors, with $\varphi^2=\rho_*/\rho^*$ (derived); that condition
  bounds every finite set, so this window is covered. Same type, not a match: Song and Liang (2023), A1(3),
  arXiv:1712.08964v2 p. 4 (uncentred, unstandardised; its size bound diverges, so every fixed window is
  eventually inside it); Yang, Wainwright and Jordan (2016), Assumption B, arXiv:1505.07925v1 pp. 8–9 (backs the
  type only). Narisetty and He (2014), Condition 4.5, is not a match and is not cited. $k'_1$ is a fixed integer
  for fixed $(s,A,\varphi)$: 11,810 at $s=10$, $\varphi^2=0.25$. When $p-s_0\le k'_1$ the row is the floor on the
  correlation matrix of all predictors. It holds on every window for correlation $\rho^{|j-k|}$ and for
  equicorrelation $\rho\in[0,1)$ (derived, as in L-07)."
- **Evidence, in addition.** As for A7′$^u$(a).

### Summary

| Row | Ruling | Status |
|---|---|---|
| N5-a | ACCEPT WITH TEXT | passed |
| N5-b (SP-0 only) | ACCEPT | passed |
| N5-c | ACCEPT WITH TEXT | passed |
| N5-d | REJECT as written | replaced |
| N5-d1 | ACCEPT WITH TEXT (definition; conformance: No) | accepted, pending J1-1, J1-2, D-1 |
| N5-d2 | ACCEPT WITH TEXT (definition; conformance: No) | accepted, pending J1-1, J1-2, D-1; removed if PathSearch is dropped |
| N5-e | ACCEPT WITH TEXT | passed |
| N5-f | ACCEPT WITH TEXT | accepted, pending J1-3 |
| A7′$^u$(a) | ACCEPT WITH TEXT | passed |
| A7⁺(a) | ACCEPT WITH TEXT | passed; removed if PathSearch is dropped |
| L-01 to L-07, L-11 to L-15, L-17, L-22 to L-27 | "uses" accepted; no text change | unchanged; Theorem 4 not REVISIT |

---

## Pause check

**No pause.**
- No seat disputes that the statements are true in their joint, error-event form, and I verified Lemma C and the
  constant myself.
- Three passages are false or over-stated as written: "(H) passes at some $\hat S$" read over all of $\Omega$
  (J1-3); the positive form of Corollary S under the launch convention (J1-4); the sharpness sentences (J1-5).
  Each has a corrected form that the sketch proves and that no seat contests. These are fixes, not a dispute.
- This form has no empirical row, so no threshold can fail. Round 1 of 5.
- If a prover contests in round 2 that C2(i), C2(i′) or the error-event form of Corollary S is true, that is a
  dispute and the cycle pauses.

**Safe-stop state after round 1.** Not reached: five J items are open; N5-d1, N5-d2 and N5-f are pending; D-1
is the owner's.

---

## Owner choices

**Choice 1: the cap $u$.** Verified: $C_{\rm cert}(12,16,20)=6.31,\ 7.07,\ 7.74$; the worst-case smallest $\varphi$
with Theorem 2's own constant is $0.140,\ 5/32,\ 0.171$; a closure costs at most $4{,}096,\ 65{,}536,\ 1{,}048{,}576$
scores. The comparison $C_{\rm cert}/\varphi<C_{\rm sel}$ holds on S1 and on the equicorrelated arm for every cap
up to 225, so $u$ does not affect it. A pass at the truth needs $u\ge s_0$ ($s_0=10$ in S1). The rows and
statements are written for a general fixed $u$: the choice changes one printed number and no row text.
**Recommendation: $u=16$** (both provers; one closure then costs what one block table of 16 predictors costs).

**Choice 2: where the added searches run.** The theorem covers both and prefers neither.
- (i) Inside the guarded call: a new engine tag; every Route-F conformance line is read again at that tag; a run
  can stop at a new checkpoint and return nothing; new fits for every changed field.
- (ii) Post-processing of a completed fit: the sampler outputs stay bit-identical and no Theorem 4 evidence is
  touched; it needs the full top store in each archive (the S1/S2 records keep the top 50, so those need
  replays).
**Recommendation from the theory side: (ii).** The cost side is HQ's and the owner's.

**Choice 3: whether PathSearch is written at all.** If it is dropped: N5-d2, A7⁺(a) and SP-1 leave; Corollary S
stays for the shipped engine in case SP-0. SP-1 is the only sketch that is not line-checked, with a window of
11,810 nulls and a constant near $1.3\times10^4$ at S1's values. No recommendation; it is a product choice.

**Decision D-1** (section "N5-d"): (a), (b) or (c). Recommendation: (a).
