IMPORTANT: 2  NITPICK: 10

# Theorem 5, phase 2, round 1: Judge rulings

Judge: Fable 5.2 (Claude Work), 2026-12-06. Same seat as phase 1.

**Read.** `phase2/round1/MERGED.md` (be8e5dae; §1, §4.0 to §5 and §7 to §10 in full), `BRIEF_COUNCIL.md`,
`REVIEW_CF.md`, `REVIEW_CA.md`, `REVIEW_CN.md`; `phase1b/PROPOSAL_FINAL.md`; `phase1b/round2/JUDGE_RULINGS.md`;
`Theory_work/LEDGER.md` on main 761da5a9 (rows L-12, L-14, L-17, L-34 to L-42); `THM4.md` §2.2, §3.3, §3.12, §3.13,
§5. Not read: `DRAFT_A.md`, `DRAFT_F.md`.

**Checked myself.**
- *Frozen text.* I compared §1–§2 with the signed `PROPOSAL_FINAL.md` sentence by sentence. The only differences
  are the four owner substitutions (PathSearch and SP-1 removed; rows L-38, L-42 unused; cap $u=16$; check (H) and
  closure as post-processing). L-38 and L-42 are WITHDRAWN in the ledger; L-37 is kept by D-1(a).
- *Lemma M* against rows L-12, L-14, L-17 and `THM4.md` (M1), Lemma 1(b), Lemma 12, §3.12.
- *Lemma C* line by line, (C.1) to (C.10), with the named remainders; C2 (i), (i′), (ii); Corollary S (SP-0);
  the sufficient conditions of Corollary V; Proposition X; the one-predictor computation of CF-3.

**Verdict.** The statement is unchanged and no remark needs a change to it. Two proof steps are not complete as
written: Lemma M (the passage from fixed data to $\mathbb E_0$ and $P^*$) and the conclusion of Lemma C (its
index $n_C$). Both are fixed inside the proof. Nothing goes back to phase 1 and the ledger does not change.

---

## 1. Rulings on the remarks

17 remarks, merged into 2 IMPORTANT items and 10 NITPICK items. No remark is rejected.

| Remark | Seat | Ruling | Reason | Item |
|---|---|---|---|---|
| CF-1 | important | **IMPORTANT** | "Generated before" is not independence, and no row gives independence of the streams from the data. Lemma M is the only bridge to every $P^*$ statement. | J5-1 |
| CA-1 | important | **IMPORTANT** (same step as CF-1; it also limits the fix) | L-12 leaves the joint law of the $R$ streams free, so it may depend on the data. Independence of the whole stream vector from the data is then false in general, and the fix must not use it. | J5-1 |
| CN-1 | important | **IMPORTANT** (same lemma) | Lemma M is proved for bounded $g$ and is applied to $W_r\bar e_r$, $W_rb_r$, $\lvert W_r-1\rvert$, $(W_r-1)^2$, bounded only by a function of the data. Joint measurability in (data, calibration, streams) is asserted, not shown. | J5-1 |
| CA-3 | minor | NITPICK | True, and already how C1, C2, S, G are proved (event inclusions). The launch indicator needs one line. | N5-1 (inside the text of J5-1) |
| CA-2 | important | **IMPORTANT** | (A1) uses A7′(b), which holds only from $n_\beta$ on (L-07). (C.10) says the index depends only on the constants and the onset of A4. As written the last step of the central lemma is false. | J5-2 |
| CF-4 | minor | **IMPORTANT** (same list as CA-2) | Its four points are entries of the same list "for $n\ge n_C$". | J5-2 |
| CN-3 (2), (3) | minor | **IMPORTANT** (same list) | $(n-1)\lambda_n\ge1$ in (C.5); $n_\beta$ in (C.10). | J5-2 |
| CF-2 | minor | NITPICK | $S_0\notin\Omega$ on an event of vanishing probability; completeness only. | N5-2 |
| CF-3 | minor | NITPICK. **It does not touch the signed note (i)** (section 3). | Proposition X proves the sentence of note (i); the scope "classes with $s\ge2$" is a fact about the proof and is recorded there. | N5-3 |
| CF-5 | minor | NITPICK | Three small additions; none changes a step. | N5-4 |
| CF-6, CN-3 (1) | minor | NITPICK | $\epsilon_n$ is assigned twice in Lemma D; $p$ retained against the $p$ of A7′(b). | N5-5 |
| CA-4, CN-2 (2) | minor | NITPICK | The averaging step of condition (b) and the passage from $b_r$ to $b_n$ are compressed, not wrong. | N5-6 |
| CN-2 (1) | minor | NITPICK | The factor $1/\varepsilon$ is missing inside the minimum. | N5-6 |
| CA-5 | minor | NITPICK | The proof of SP-0 assumes $S_0\in\Omega$, which the signed sentence does not. It follows from A2 for $n\ge2s$. | N5-7 |
| CA-6, CN-3 (4) | minor | NITPICK | (E2) has a free $v$ on the right side. | N5-8 |
| CA-7 | minor | NITPICK | "At equality the proof gives nothing" overstates: the noise bound of (C.4)(d) keeps slack under A3. | N5-9 |
| CA-8 | minor | NITPICK | Theorem T and Corollary V allow the empty model as a target; $\delta_z$ is used both as a number and as a point mass. | N5-10 |

---

## 2. Readings or statement changes

**The Borel reading (§9 item 1): a READING.** The signed text defines $P^*$ as "the joint law of data, calibration
and streams" and $\mathbb E_0$ as a mean "given the data and the frozen calibration". A joint law exists only if
the partition, the graph and the calibration are measurable functions of what they are computed from. The reading
adds no condition on the law of the data, on the algorithm or on the randomness. It is of the kind of (M2) in
Theorem 4, ruled a reading there. All three seats agree.

**The stream reading of CF-1: a READING in its conditional, per-island form. The stronger form would be a
change and is not adopted.**
- *Accepted (reading R-C).* Rows L-11 to L-27 are statements at fixed valid data (L-17). With random data they are
  read at every valid data set. In particular, given the data and the outcome of the calibration stage, each
  island's final stream is iid $U[0,1)$. The signed statement already uses this: Theorem T is stated "for every
  valid data set, every frozen calibration" with $\mathbb E_0$ "given the data and the frozen calibration (over the
  final streams)", which has a meaning only if $\mathbb E_0$ at a data set is the fixed-data mean of Theorem 4.
  It adds no condition on the data law or on the algorithm.
- *Not accepted.* "The whole vector of the $R$ final streams is independent of the data" (one joint law of the
  streams for all data sets). L-12 and (M1) of Theorem 4 leave the joint law of the streams free; fixing it across
  data sets is a new condition on the randomness. It would go back to phase 1. It is not needed: every statement
  of Theorem 5 that involves several islands follows from single-island bounds by linearity and monotonicity.
  CF-1's two-line product formula is valid for the stream of one island and must not be written for the vector.

So nothing goes back to phase 1, provided Lemma M is rewritten as in J5-1.

---

## 3. CF-3 and the signed note (i)

**CF-3 does not touch note (i).** The note says: "when $\varphi\,C_\beta<\sqrt2$ there is a design satisfying every
hypothesis of Theorem 2(b) in which a wrong model is add-stationary with probability tending to one (§5)". That is
an existence statement, and Proposition X proves it. The note does not say that such a design exists in every
sparsity class. Its sentences "Outside the domain the theorem asks more than Theorem 2(b)" and "nothing is proved
either way" stay true. The note is kept word for word.

What CF-3 adds is correct and belongs to the proof, not to the statement (N5-3). I checked it: with one true
predictor, $M=\{j\}$ and $\alpha_j=d_jt_j$, so $|\alpha_j|\ge\sqrt{(n-1)\lambda_n}\,|t_j|\ge(1-o(1))\,C_\beta\sqrt{\ell_n}$.
The factor is $\varphi\,b_{\min}$, not $\varphi^2b_{\min}$. So in the class $s=1$ Lemma C holds as soon as
$C_\beta>\sqrt{2u}+\sqrt2$, which $C_\beta>C_{\rm sel}$ gives. C2(ii) is true there and asks more than it needs.
Dropping $C_{\rm cert}/\varphi$ from the maximum at $s=1$ would be a change of the statement. It is not made; it is
recorded as an open sharpening (N5-3).

---

## 4. Required fixes

### J5-1. Lemma M (CF-1, CA-1, CN-1; with CA-3)

*Location:* §4.0, Lemma M with its proof and "Measurability used"; §9 item 1; the places that invoke it (§4.2
"Large-sample readings", §4.8).

Replace Lemma M, its proof and the measurability paragraph by the following (wording may be tightened; content
may not be weakened).

> **Readings.** (R-B) The partition, the graph and the calibration stage are Borel functions of the data and of
> the calibration streams. (R-C) Rows L-11 to L-27 are statements at fixed valid data (L-17); with random data
> they are read at every valid data set. The outcome of the calibration stage is a point of $\mathfrak C\cup\{\partial\}$,
> $\partial$ meaning that no calibration is delivered. Given the data and that outcome, each island's final
> stream is iid $U[0,1)$ (L-12, L-14). Nothing is read about the joint law of the $R$ streams; it may vary with
> the data. Both are readings of the signed text (judge, phase 2, round 1).
>
> **Lemma M.** Fix an island $r$, with final stream $U^r$. Let $g$ be a measurable function of (data, calibration
> outcome, $U^r$) that is nonnegative, or satisfies $|g|\le k(\text{data})$ with $k$ finite on valid data. Put
> $\bar g(d,c):=\int g(d,c,y)\,\lambda(dy)$, $\lambda$ the law of an iid $U[0,1)$ sequence. Then $\bar g$ is
> measurable and $\mathbb E_0[g]=\bar g(\text{data},\text{calibration})$ almost surely.
> (a) If $\bar g(d,c)\le h(d,c)$ for every valid $d$ and every $c$, then $\mathbb E_0[g]\le h$ on $J_n$ and
> $E^*[\mathbf 1_{J_n}g]\le E^*[\mathbf 1_{J_n}h]$.
> (b) A quantity of several islands is handled by a pointwise bound by a sum of single-island terms, then
> linearity and monotonicity of $\mathbb E_0$. No joint law of the streams is used.

*Proof, to be written out.*
1. *Independence, one island.* By (R-C), for measurable $A$ (stream), $B$ (calibration outcome), $C$ (data):
   $P^*(U^r\in A,\ \text{outcome}\in B,\ \text{data}\in C)=\lambda(A)\,P^*(\text{outcome}\in B,\ \text{data}\in C)$.
   So $U^r$ is independent of the pair (data, calibration outcome), with law $\lambda$. Delete "the data are
   generated before any stream".
2. *Bounded $g$.* `THM4.md` Lemma 1(b) with $X$ = (data, calibration outcome) and $Y=U^r$.
3. *Extension.* For $g\ge0$ apply step 2 to $g\wedge m$ and let $m\to\infty$ (monotone convergence, on both
   sides). For $|g|\le k(\text{data})$ apply this to $g^+$ and $g^-$; both means are finite on valid data.
4. *$J_n$.* "Valid data" and "sampler branch" are functions of the data; "calibration delivered" is
   $\{\text{outcome}\ne\partial\}$. So $\mathbf 1_{J_n}$ is a function of (data, calibration outcome).
5. *Joint measurability.* Split the valid data sets and calibrations into the countably many Borel pieces on
   which the retained column set, the partition, the graph and $(T,N,L)$ are fixed (R-B). On a piece the scores
   and the cumulative sums $C_y(x,d,\xi)$ are continuous in $(d,\xi)$. The induction of `THM4.md` Lemma 12 then
   runs jointly in $(d,\xi,U_1,\dots,U_{\bar\kappa})$.
6. *What is not conditioned on (CA-3, N5-1).* The scored set can contain models inherited from the calibration.
   No statement about $\mathcal S$, $\mathcal T$, $\hat H$ or the checks uses Lemma M: C1, C2, Corollary S and
   Corollary G are inclusions of events, as in `THM4.md` §3.12 ("the event of part 4").

*Audit of every use, to be listed after the lemma:* T(1): $W_r\bar e_r$, $(1-W_r)^+$; the tail by
$\mathbf 1\{D_r>\theta,W_r\ge a\}\le W_r\bar e_r/(a\theta)$; the pooled form by
$\mathbf 1\{D>\theta,\min_rW_r\ge a\}\le(aR\theta)^{-1}\sum_rW_r\bar e_r$. T(2): $(1-W_r)^+$, $|W_r-1|$. T(3):
$V_ie_i$, $V_i$, $W_rb_r$, particle by particle and island by island. Corollary V: $b_r$, $(W_r-1)^2$.

*§9 item 1:* record both readings, (R-B) and (R-C), with the sentence "the joint law of the $R$ streams is left
free and may depend on the data".

### J5-2. Lemma C: the index $n_C$ and the list "for $n\ge n_C$" (CA-2, CF-4, CN-3 (2), (3))

*Location:* §4.5: statement of Lemma C; (C.4)(d); (C.5); (C.6); (C.7), display (A1); (C.8); (C.10); §9 item 6.

1. **(C.10).** Replace its first sentence by: "$n_C$ is the least index with
   $n_C\ge\max\{n_D,\ n_\beta,\ 2(s+u)\}$ from which the finitely many inequalities marked 'for $n\ge n_C$' hold.
   Each is an inequality between deterministic sequences. They involve only $n$, the fixed constants
   $(s,u,A,L,\varphi,\bar\kappa,C_\beta)$, the onset $n_1$ of A4 and the onset $n_\beta$ of A7′(b) (row L-07); not
   $S$ and not the data."
2. **Deterministic remainders.** $\epsilon_d$ and $\varrho_n$ contain the random $\lambda_n$. On $\mathcal G_n$
   use (f), $\lambda_n\ge\varphi^2/2$: $\epsilon_d\le16/(n\varphi^4)$ and
   $\varrho_n\le2^{3/2}\sqrt{c_y}/\{\varphi^3(n-1)\}$. Wherever $\ell_n$ or $\epsilon_n$ enters an inequality of the
   list, use $\tfrac12\log n\le\ell_n\le(A+\tfrac12)\log n$ and $\epsilon_n\le C_DL^2\sqrt{(A+1)\log n/n}$ (A3).
3. **(A1).** Mark its last step "for $n\ge n_\beta$ (L-07(b))".
4. **Statement.** "$P(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$ for $n\ge n_C$" (the term $4/n$ is Lemma D's, valid
   from $n_D$).
5. **(C.4)(d).** Define $h_{S,j}$ "when $\lVert(I-P_S)x_j\rVert>0$; otherwise the vector is left out". The union
   bound is unchanged.
6. **(C.5).** Add "(using $(n-1)\lambda_n\ge1$, true for $n\ge n_C$ by (f))". **(C.8).** Add "(using $\ell_n\ge1$)".
7. **§9 item 6** names the same three onsets.

The constant $C_{\rm cert}(16)=5\sqrt2$, the strict inequality and the separate index of the bound $2C_Er_n$ are
not affected.

### Nitpicks (apply as worded; not re-checked by the council)

- **N5-1 (CA-3).** Item 6 of the proof in J5-1.
- **N5-2 (CF-2).** §4.0 "Target" and §8: "If $z\notin\Omega$ put $\pi(z)=0$, $\delta_z=1$, $\rho_z=\infty$, $e\equiv1$,
  $b\equiv1$, $U\equiv0$. Every capped bound of parts 1 and 3 then holds trivially, and parts 4 and 5 are empty.
  $\{z_n\notin\Omega\}\subseteq\{\Pi(z_n\mid D_n)\le\tfrac12\}$, of vanishing probability." The bounds
  "$\le2C_Er_n$" are unaffected: their events contain $\{S_0\in\mathcal S\}$.
- **N5-3 (CF-3).** State Proposition X "for every $s\ge2$, $A\ge1$ and $C_\beta>C_{\rm sel}(s,A)$" (same design,
  $s_0=2\le s$, $n\ge p$). Add to §5 and to §9: "In the class $s=1$ no such design exists: with one true
  predictor (A1) holds with $\varphi\,b_{\min}$ in place of $\varphi^2b_{\min}$, so Lemma C holds as soon as
  $C_\beta>\sqrt{2u}+\sqrt2$. C2(ii) is true at $s=1$ and asks more than it needs. Dropping $C_{\rm cert}/\varphi$
  there would change the signed statement; it is not done (open sharpening)." Note (i) stays word for word.
- **N5-4 (CF-5).** Add (E7): for $X_n\ge0$ with $X_n\to0$ in probability,
  $E\min\{1,X_n\}\le\varepsilon+P(X_n>\varepsilon)$; cite it where "bounded convergence" is used. In (C.6) and (C.7)
  cite (E2) for the two inequalities. In Proposition X add the line on uniformity in $n$ (bounded fourth moments;
  both population variances at least 1).
- **N5-5 (CF-6, CN-3 (1)).** Lemma D: write "$4\epsilon'_n\le C_DL^2\sqrt{\log(pn)/n}=\epsilon_n$", and "(i)–(iii)
  hold with the larger value". (C.2): say once that on $\mathcal E_n$ the retained $p$ equals the $p$ of A7′(b).
- **N5-6 (CA-4, CN-2).** §4.2, reading of (2): $\min\{1,\mathbb E_0|W_r-1|/\varepsilon\}$. §4.8: state that every
  island has the same conditional marginal, so $\mathbb E_0b_n=\mathbb E_0b_r$. For (b) write the step out:
  $E^*[\mathbf 1_{J_n}b_n]\le P^*(W_1<a)+a^{-1}E^*[\mathbf 1_{J_n}\delta_{z_n}]$; take $\limsup_n$ (the last term
  tends to zero because $0\le\delta\le1$), then $a\downarrow0$, then Markov. No independence between islands.
- **N5-7 (CA-5).** §4.7, SP-0: start from the signed hypothesis alone. "$S_0\subseteq C_b\subseteq[p]$, so every
  true column is retained and $s_0\le p$; by A2, $s_0\le s\le\lfloor n/2\rfloor$ for $n\ge2s$; so $S_0\in\Omega$ and
  N5-b applies." Mark "a block has at most 16 predictors" as a remark on the shipped code
  (`cpp/v3_core.cpp:145–148`), not a proof step. Do not add a row.
- **N5-8 (CA-6, CN-3 (4)).** (E2): "for every $v$, $\lVert X_Mt-X_Sv\rVert^2\ge\lambda_{\min}(G_{S\cup M})(\lVert t\rVert^2+\lVert v\rVert^2)\ge\lambda_{\min}(G_{S\cup M})\lVert t\rVert^2$;
  minimise over $v$."
- **N5-9 (CA-7).** §8 item 9: "The displayed argument is for the strict inequality, which is the signed
  hypothesis. At equality the bound of (C.4)(d) still leaves slack under A3; this is not claimed." §5 last
  paragraph: the same wording.
- **N5-10 (CA-8).** §8 item 6: "$s_0=0$ is outside Theorem 2(b), Lemma C and C2. Theorem T and Corollary V allow
  $z_n=\emptyset$ as a target." Lemma 4.2 and the proof of T(3): write $\operatorname{Dirac}(z)$ for the point mass.

---

## 5. Ledger

**None.** No row statement, Test, Evidence or status changes. No row is added (N5-7 deliberately adds none).
Nothing is marked REVISIT. The two readings live in the theorem file (§4.0 and §9 item 1), in plain view for the
owner's signature, as (M2) does in Theorem 4.

---

## 6. Safe-stop check (phase 2)

| Condition (protocol, "Safe stop", phase 2) | Holds? | Basis |
|---|---|---|
| The judge rules every approved issue resolved | **No** | J5-1 and J5-2 are open. Round 2 is a fix-check of these two. |
| Every step complete; every lemma proved, an input from another theorem, or a verified citation | **Not yet** | Complete except Lemma M (proof invalid as written, integrand class, joint measurability) and (C.10) of Lemma C. Everything else was checked by three seats and, for the parts listed above, by me. Inputs: Theorem 4 at the named lemmas; Theorem 2(b) as (IN). Citations: V-1 to V-3, verified; no new one. |
| The statement is unchanged from phase 1 | **Yes** | Word for word, up to the four owner substitutions (three seats and my own comparison). |
| The Haiku ledger check is clean | Not yet run | After the last round. |
| The owner signs | Not yet | |

**Is any issue unfixable within the signed statement? No.**
- J5-1 needs two readings and no new assumption. The reading that would be a change (one joint law of the streams
  for all data) is not needed by any statement.
- J5-2 is bookkeeping inside the proof; the lemma's conclusion and constant stand.
- CF-3 leaves note (i) true as signed.
- No statement, hypothesis, constant or ledger row changes. Nothing returns to phase 1.

**Pause check.** No seat disputes that the statement is true. No cap is reached (round 1 of 4). No pause.

**Verdict.** Phase 2 is not at safe stop: two IMPORTANT items, both fixable in the proof. Round 2: the provers
apply J5-1 and J5-2 exactly and the ten nitpicks as worded; the council checks J5-1 and J5-2 only.
