IMPORTANT: 3  NITPICK: 13  REJECT: 0

# Corollary 3, phase 2, round 1: judge rulings

Judge: Fable 5.2, effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md` ("Phase 2", "Safe stop").
Read: `phase2/round1/MERGED.md` in full (`dept/theory-cor3` `f6e550d0`), `BRIEF_COUNCIL.md`, the three reviews,
`phase1/PROPOSAL_FINAL.md` (header, §2.3, §3.4, §4), the ledger on main `45a9ef37` (rows L-01 … L-10, Note 4 on
L-10), [LS] v1.1 (Thm M, Cor M1), [PD] v1.1 §2.4, Lemma D-3.1, §6 Steps 0–5, L-SCALE §3, [DES] §3 (P), (P⁺), [PM]
Lemma L. Not read: `DRAFT_*.md`. Nothing of B1's theorem is used.

**Verdict in one paragraph.** No seat disputes that a statement is true, and I found no failing step. The proofs of
(I-a), (I-b), (II-a) and (II-b), Proposition SH and the constants are correct. The three IMPORTANT items are one
missing line on the headline's chain (the derivation of Lemma D⁺) and two places where the file asserts something
false about a signed sentence or a ledger note. All three are fixed by text inside the proof file. **No statement,
note or assumption changes; nothing goes back to phase 1.**

**What I checked myself.**
- **Lemma HL and the headline.** $E\min\{1,W^2\}\le1.582\,\epsilon^2$; Paley–Zygmund with Lemma M4 gives
  $P(W^2>\omega^2/2)\ge1/(512L^4)$; $810/841<1$; $\sqrt{25920}=160.997\le162$. C.6 Step 2: $|U|\le2s_{\mathcal C}+C_1M\le m_M$,
  and $n_0(M)\ge n_{C_qM+1}$ ([PD] §3.3, l.178), so A4 holds on $U$. The event inclusion and the probability follow.
- **Lemma D⁺ and scale (CF-1).** [PD] §6 Step 1 (l.313–319) states the invariance for $\mathfrak E_n$, which has the
  density clause only. $\mathrm{Bad}_t$ (Step 3) is defined after the reduction to unit noise. L-SCALE §3 item 4
  gives the invariance for every Borel $B$ and every set $\mathcal S$ of models, and item 5 keeps the support. So the
  lemma is true as pinned, and the derivation in C.6 lacks that line.
- **(I-a), (I-b).** Lemma SB ($p_0=\lambda_\Gamma/(2\rho_0^2)$), Lemma ID, (5.1), the bound
  $4k/\{\lambda_{\min}(R)\min_j\Sigma_{jj}\}$, and Step 3 with A8(b) used once.
- **(II-b).** (c) $n^2\lambda/\{(n+1)\lambda+1\}^2\le1/\lambda$; (d) $8\bar\kappa\sigma^2_{\mathcal C}/\{(n+1)^2\varphi^2\}$;
  (e) $E[s_y^2\mid\text{design}]\le(2\bar\kappa+1)\sigma^2_{\mathcal C}$; (f) $C_R=\{(24+32\bar\kappa)s_{\mathcal C}+4\bar\kappa\}/\varphi^2$.
- **Proposition SH.** Prior weights $1,\tfrac13,\tfrac13$; $D_S\ge\{(n+1)/2\}^k$; $(2b_0+Q_\emptyset)/(2b_0+Q_S)\le1/(1-t_S)$;
  log odds $\le-\tfrac12\log n\,(k-C_\beta^2/2)+o_P(\log n)$. Correct for both models that contain the weak predictor.
  **Numerical check (mine, independent of CF's):** exact Wishart draw of the centred Gram matrix of
  $(x_1,x_2,\varepsilon)$, the four probabilities from (P1), 4000 replications per cell, pure Python (appendix).
  Median of $\Pi(1\in S\mid D)$ at $n=10^3,10^4,10^5,10^6$:

  | $C_\beta$ | simulated median | formula at $Z=0$ |
  |---|---|---|
  | 0.8 | 0.041, 0.019, 0.008, 0.004 | 0.038, 0.018, 0.008, 0.004 |
  | 1.2 | 0.175, 0.134, 0.093, 0.065 | 0.173, 0.131, 0.099, 0.074 |
  | 1.35 | 0.315, 0.287, 0.274, 0.227 | 0.316, 0.294, 0.273, 0.253 |

  This agrees with CF's table and with the proposition.
- **Notes.** Note 1 ($0.4206$, $4/(\nu-2)$); Lemma N2 (disjoint balls, $EV=2c$, Jensen); Lemma N4(i), (ii) (the
  constants $M\sqrt{2\max_j\Sigma_{jj}}/\sigma_{\mathcal C}$ and $2M\sqrt{2s_{\mathcal C}}$); Lemma N5(a)–(e); note 7 with
  [PM] Lemma L (4.1), one event for all $M_n$.
- **CA-1.** Counterexample confirmed: two independent standard normal candidates, $y=\sqrt n\,e$. Then
  $\beta^{\mathcal C}=0$, $\sigma_{\mathcal C}=\sqrt n$, all hypotheses of (II-a) hold, $\phi_n(M)=1$, and the radius is
  $C_L\sqrt{M\log n}\to\infty$.
- **CA-2.** Signed §2.3 and ledger Note 4 carry the premises "sparse full model (A1, A2)" and "candidate set with
  nonsingular covariance". C.10 dropped both. CA's two counterexamples are correct.
- **CF-2, CA-4.** [LS] Thm M(iii) is almost sure and covers $S_0^{\mathcal C}=\emptyset$. So with an empty target and
  A8(b), $\Pi(\emptyset\mid D)\to1$ almost surely and every fixed multiplier works.
- **Pins recomputed** (LF-normalised sha256, first 16; last commit of the file): [PD] `917441014785cc60` @ `97b9b890`;
  [PM] `92a063a7dd52b1b4` @ `97b9b890`; [LS] `750278434503e4d0` @ `97b9b890`; [DES] `7574af0fb7d0be6d` @ `97b9b890`;
  [SC] `a24fa9fec91f7b1d` @ `3def1282`; [HL] `d37295316eda3ac8` @ `386c1992`; L-SCALE `86da8d247fc6ef2e` @ `514bc08d`.

## Remark table

Line numbers are those of `phase2/round1/MERGED.md` at `f6e550d0`.

| # | Remarks | Ruling | Reason (one line) | Fix |
|---|---|---|---|---|
| 1 | CF-1 | **IMPORTANT** | A step on the headline's chain is missing: the size clause must survive the reduction to unit noise, and the lines cited do not say so. | J6-1 |
| 2 | CA-1 | **IMPORTANT** | "Tends to 0 exactly then" is false when $\sigma_{\mathcal C}$ varies with $n$; the signed word "informative" needs a recorded reading. | J6-2 |
| 3 | CA-2 | **IMPORTANT** | C.8 and C.10 assert A9′ and A10 without the premises of signed §2.3 (nonsingular covariance, A2); ledger Note 4 points to this file for the derivations. | J6-3 |
| 4 | CF-2, CA-4 (F-1) | NITPICK | "May do" is vague; the fact is known (Thm M(iii)). The reading itself stands. | N-1 |
| 5 | CA-4 (F-2, F-3) | NITPICK | The readings stand; F-2 should state the per-model scope and the scope of "needs A8(b)". | N-2 |
| 6 | CA-3 | NITPICK | Quantifier reversed in the sentence after Lemma N2; the lemma itself is right. | N-3 |
| 7 | CF-3 | NITPICK | The Rademacher example has an empty target, so the posterior leaves the models it compares. | N-4 |
| 8 | CF-4 | NITPICK | The reported medians (8 to 20 replications) cannot show a decreasing trend; not a proof step. | N-5 |
| 9 | CF-5 | NITPICK | "$C$ cannot be below 1" holds for classes with $s_{\mathcal C}\ge1$ only. | N-6 |
| 10 | CF-6 | NITPICK | One line links Lemma ID to the quantity named in note 8. | N-7 |
| 11 | CF-7, CN-2 | NITPICK | Five elementary facts need one line each. | N-8 |
| 12 | CF-8, CN-1(4) | NITPICK | Record-keeping: pins, an unused item, a name clash. | N-9 |
| 13 | CF-9, CA-5 | NITPICK | Three sentences of the alternative argument do not hold as written; it is not the proof of record. | N-10 |
| 14 | CA-6 | NITPICK | The usage table omits a direct use of A9′; one check lacks a retention clause. | N-11 |
| 15 | CN-1(1)–(3) | NITPICK | Threshold $n\ge5$ against $n\ge4$; "nonempty $U$"; a reused symbol. | N-12 |
| 16 | Judge | NITPICK | Part A keeps the signed cross-references (§2.3, §3.4), which do not exist in this file. | N-13 |

## Required fixes

**J6-1 (C.6, derivation of Lemma D⁺, item 2, l.585–586; Parts D and G).** Append to item 2:

> $\mathrm{Bad}_t$ is defined in the unit-noise problem of [PD] §6 Step 1, and that step states the invariance only
> for $\mathfrak E_n$, which has the density clause alone. By L-SCALE §3 item 4 (with item 6, paper units), for every
> Borel $B\subseteq[0,1]$ and every set $\mathcal S$ of models,
> $\Pi(d_H(f,f_0)\in B,\ S\in\mathcal S\mid D)$ is the same for the original data and for the unit-noise data, and by
> item 5 the support $S_0^{\mathcal C}$ is the same. Take $B=[0,\epsilon_n]$ and
> $\mathcal S=\{|S|\le|S_0^{\mathcal C}|+C_1M\}$ and pass to the complement: the posterior probability of the bad set of
> Lemma D⁺ is the same in both problems. The exceptional data sets coincide ([PD] §6 Step 1, last sentence).

Add to Part D the row "L-SCALE §3 items 4–6 | checked lemma (cited by the pinned [PD] §6 Step 1) | cited in C.6,
derivation item 2", and to Part G, "Checked lemmas", `Dept/wave2/shared/L-SCALE.md` §3 items 4–6. The quoted block
of Lemma D⁺ stays as signed.

**J6-2 (C.8, bullet "§1.6", l.757–758; Part F).** Replace the sentence
"'Informative only when $\phi_n(M)\gg\log n/n$': the radius … tends to 0 exactly then." by:

> "Informative only when $\phi_n(M)\gg\log n/n$" is read in units of $\sigma_{\mathcal C}$ (§1.1, second bullet): for
> fixed $M$, the radius divided by $\sigma_{\mathcal C}$, $C_L\epsilon_n/\sqrt{\phi_n(M)}$, tends to 0 if and only if
> $n\,\phi_n(M)/\log n\to\infty$. In the units of the response the radius tends to 0 if and only if
> $\sigma^2_{\mathcal C}\log n/\{n\,\phi_n(M)\}\to0$. The two criteria differ when $\sigma_{\mathcal C}$ varies with $n$: with
> two independent standard normal candidates and $y=\sqrt n\,e$, $e$ standard normal and independent of them, all
> hypotheses of (II-a) hold, $\phi_n(M)=1$, and the radius is $C_L\sqrt{M\log n}$.

Add to Part F:

> **F-10. Reading of §1.6, "informative".** The word is read in units of $\sigma_{\mathcal C}$, the units in which §1.1
> states both norms and in which note 1 says the statement must be read. The display of (II-a) carries
> $\sigma_{\mathcal C}$ and needs no reading.

**J6-3 (C.8, bullet "§1.7", l.761–762; C.10, l.978–997).**
(i) C.8: replace "with $\mathcal C$ the full predictor set, A9′ is A1 and Lemma D⁺ is the display of the proof of
Theorem 1" by:

> with $\mathcal C$ the full predictor set, A9′ is A1 together with a nonsingular $\operatorname{Var}(x)$ (A1 alone does
> not give it; it allows duplicated columns), and Lemma D⁺ is the display of the proof of Theorem 1

(ii) C.10, opening: replace "Let A1 hold for the full predictor vector, with jointly Gaussian predictors, unit
variances, and" by:

> Let A1 and A2 hold for the full predictor vector (so $|S_0|\le s$, a fixed integer), with jointly Gaussian
> predictors, unit variances and a candidate set with nonsingular $\operatorname{Var}(x_{\mathcal C})$ (the premises of
> signed §2.3), and

and add after "Sparsity of $\gamma$ is a separate matter.":

> Both premises are needed. Without a nonsingular $\operatorname{Var}(x_{\mathcal C})$ (a duplicated candidate column is
> allowed by A1) $g^{(k)}$ is not defined and A9′ fails. Without A2 the counts below are not fixed bounds: with
> independent standard normal predictors, $p_n-1$ candidates, all $p_n$ coefficients equal to $p_n^{-1/2}$ and unit
> noise, the signal-to-noise ratio is 1, the blocks are singletons, and $|S_0^{\mathcal C}|=p_n-1$.

(iii) C.10, case 1: end with "$\le2s$: A10 holds with $s_{\mathcal C}=2s$ (the covariance is nonsingular for
$|\rho|<1$)". Case 2: "blocks of at most $b$ predictors, $b$ fixed", and end with
"$\le\max\{1,b-1\}\,s$: A10 holds with $s_{\mathcal C}=\max\{1,b-1\}s$". Case 3 is correct as written.

## Nitpicks (exact fixes)

- **N-1 (F-1, l.1084–1088).** Replace "a fixed multiplier may do" by: "under A8(a) and A8(b), Theorem 3(iii) gives
  $\Pi(\emptyset\mid D)\to1$ almost surely, so the display of (I-b) holds with every multiplier, even a bounded one."
  Add: "The sentence of note 4 is read as a statement about the class of laws the claim covers: a fixed multiplier
  fails for every law with a nonempty target (Lemma N4), which is every law in (II-b)."
- **N-2 (F-2, l.1089–1092; F-3).** Add to F-2: "The comparison is conditional on a fixed nonempty model
  $S\supseteq S_0^{\mathcal C}$, and the criterion for that model uses $\tilde x_S$. The identity for all candidates is
  equivalent to agreement for every such model at once ($S=\mathcal C$ included); agreement on one proper $S$ does not
  imply it. 'A finite sandwich covariance needs A8(b)' is exact for $S=\mathcal C$ (Lemma N5(e)); for a proper model
  the condition is A8(b) on the coordinates of $S$." F-3 needs no change.
- **N-3 (after Lemma N2, l.817–820).** Replace "So, choosing at each $n$ … contracts in $\|\cdot\|_{\rm pr}$ along it."
  by: "So for each fixed procedure, in particular the posterior of the method, choosing at each $n$ the law less
  favourable to that procedure gives a sequence of laws satisfying the hypotheses of (II-a) with fixed constants
  along which the procedure gives $\{\|\beta-\beta^{\mathcal C}\|_{\rm st}<b/\sqrt2\}$ mass above $\tfrac12$ with probability
  at most $\tfrac12(1+\tau)<1$ at every $n$; by (II-a) the posterior of the method contracts in $\|\cdot\|_{\rm pr}$ along
  that sequence. The sequence depends on the procedure: the point mass at $be_{k_n}$ succeeds on a preassigned $k_n$."
- **N-4 (Lemma N5(d), l.934–940).** Take $y=x_1+x_2+x_3+\sqrt{1+\tfrac12x_1x_2x_3}\,\xi$. Then
  $\beta^{\mathcal C}=(1,1,1)$, $S_0^{\mathcal C}=\mathcal C$, $u=\sqrt{1+\tfrac12x_1x_2x_3}\,\xi$, and the computation is
  unchanged. Rerun the enumeration check. Part A is not touched.
- **N-5 (Part E, numerical check, l.1066–1076).** Replace the numbers by a run with at least 1000 replications per
  cell and put the script in the repository (the appendix here may be used, with its table), or delete the
  paragraph. Delete "the medians over 8 to 20 replications are within noise".
- **N-6 (Proposition SH, closing paragraph, l.838–839; F-4, l.1097).** Write "for every choice of the constants
  with $s_{\mathcal C}\ge1$, the constant $C$ of the headline cannot be below 1", with the reason: "the example
  satisfies A3 and A4 with every $A\ge1$, $L\ge1$, A5 with every $c_\psi$ once $n\ge c_\psi$, and A6 with every
  $\bar\kappa>0$ once $\beta_n^2\le\bar\kappa$." Same scope in F-4.
- **N-7 (note 8, l.967).** Add: "$E_x\Delta^2=h^\top\Gamma h\le\lambda_{\max}(\Gamma)K_0^2\eta^2$."
- **N-8 (elementary facts).**
  (a) Lemma N2, l.810–814: "For two joint laws with the same design law, the total variation distance is the
  expectation of the conditional one (densities with respect to the design law times Lebesgue measure)."
  (b) Lemma N2, l.815: "(its derivative on $(0,\infty)$ is proportional to $t^{-1/2}\exp\{-b^2t/(8\sigma^2)\}$, which
  decreases)".
  (c) Lemma N4(i), l.896: "(Cauchy–Schwarz: $1=(e_j^\top\Sigma_S^{1/2}\Sigma_S^{-1/2}e_j)^2\le\Sigma_{jj}[\Sigma_S^{-1}]_{jj}$)".
  (d) Part D, classical row: add "given the design, $\|P_S\varepsilon\|^2\sim\sigma^2\chi^2_{|S|}$ and
  $\mathrm{RSS}_S\sim\sigma^2\chi^2_{n-1-|S|}$ for Gaussian noise independent of the design, when the centred columns
  of $S$ are linearly independent (true on $\mathcal E$, and almost surely in the examples)".
  (e) C.7 Step 2, l.656–658: "[DES] (P), second sentence, is applied with $M=1$; $1\le\sqrt n/\log n$ for every $n\ge3$".
- **N-9 (record-keeping).**
  (a) Header, l.38–39, add after the REVISIT sentence: "Also consumed, as checked lemmas at these pins: L-SCALE §3
  items 4–6 (`86da8d247fc6ef2e` @ `514bc08d`); [DES] v1.1 §3 (`7574af0fb7d0be6d` @ `97b9b890`); [SC] (1)(a), (1)(c),
  (2)(c) (`a24fa9fec91f7b1d` @ `3def1282`); [HL] §4 (`d37295316eda3ac8` @ `386c1992`); [PM] Lemma M0
  (`92a063a7dd52b1b4` @ `97b9b890`). A change to one of them marks the part that uses it REVISIT: C.6 for L-SCALE,
  C.7 for [DES]; C.3, C.5, C.7 and C.9 for [SC]; C.4 and C.6 for [HL]; Part I for Lemma M0."
  (b) (P3), l.295–296, Part D l.1010, Part G l.1128: delete the second half of (P3) and the items (1)(d), (1)(e),
  which are not used. In Proposition SH cite the product formula as "[SC] (1)(b)" or keep "definition of $D_S$ and
  the spectral theorem".
  (c) Header: "The names B1 and B2 inside [DES] and [PD] are the W3-DIST bridge lemmas
  (`Wave3/W3-DIST/work/E_bridges/`), not the theorem B1."
- **N-10 (C.7, "Alternative to [DES]", l.710–722).** Head it "Remark (not the proof of record)". Replace
  "uniformly over the laws allowed" by "along every sequence of laws allowed, from its A4 onset on (the bound at a
  given $n$ is uniform over the laws that satisfy the A4 window at that $n$)". Add: "On this event only the columns
  of $J$ are known to be retained; steps (b)–(f) use the columns of $T$ only, $T\in\Omega$ because
  $p_{\rm ret}\ge|J|\ge|T|$, and the event is a function of the design." In Part E, l.1049–1051, write "all columns
  of the models used are retained on the events used".
- **N-11 (Part B, row A9′, l.234; C.6 l.636; Part E l.1054–1055).** Row A9′: "(II-a): through Lemma D⁺, and directly
  for $\phi_n(M)>0$ (nonsingular $\operatorname{Var}(x_{\mathcal C})$; C.6, standardised coefficients) and for (0.1)".
  Same clause in "Where the hypotheses enter". Full-target check: "$T\in\Omega$ as soon as $n\ge2|\mathcal C|$ and all
  columns of $T$ are retained (Lemma SL(c); the event $\mathcal E$)".
- **N-12 (CN-1).** Lemma C, l.444 and l.459: "$n\ge4$" ($\nu=0.01+n/2\ge2.01>2$). Lemma N(a), l.317: "nonempty $U$".
  Lemma N4(i), l.894: name the event of Theorem 3(ii) $\Omega_{\rm inc}$.
- **N-13 (Part A heading, l.45).** Add to the heading note: "cross-references to §2.3 and §3.4 inside Part A are to
  `phase1/PROPOSAL_FINAL.md`; Lemma D⁺ is quoted in C.6." The copied text is not edited.

## The open readings

| Point | Ruling | Why |
|---|---|---|
| **F-1** (note 4, first sentence) | **Reading, not a change.** | The sentence explains why the claim, which covers all laws under its hypotheses, is written with $M_n\to\infty$. Lemma N4 proves that a fixed multiplier fails for every law with a nonempty target. For an empty target under A8(b) a fixed multiplier works, and the sentence does not say otherwise law by law. The statement of (I-b) is true for both. |
| **F-2** (note 5, "the centred candidates") | **Reading, not a change.** | The sentence names the model through $\operatorname{Var}(x_S)$, so $\tilde x=\tilde x_S$ is the natural parse and makes "exactly when" an equivalence (Lemma N5(c)). With all candidates it is true as a sufficient condition, and as an equivalence for all models $S\supseteq S_0^{\mathcal C}$ at once. No parse that the text supports makes it false. Reading of record: per model. |
| **F-3** (note 7 via [PM] Lemma L) | **No reading needed; no change.** | The signed note names [PM] Lemma L and is outside the statement. Part I uses only the conclusions of Theorem 3 and Lemma M0, as J1-6 required. |
| **F-10** (§1.6, "informative"; new, J6-2) | **Reading, not a change.** | §1.1 states both norms in units of $\sigma_{\mathcal C}$, and the display of (II-a) carries $\sigma_{\mathcal C}$. |

No reading alters what (I-a), (I-b), (II-a) or (II-b) claim.

## Ledger rulings

**None.** No row text, Test, Evidence, Status or "Theorems using it" cell changes. Rows L-01 … L-10 in Part B match
main `45a9ef37`. Note 4 on L-10 already carries the premises (A1, A2) that C.10 dropped, so J6-3 corrects the proof
file, not the ledger. No NEW row, no CHANGES. L-SCALE and the other pins of N-9 are checked lemmas, not assumptions.

## Pause check and safe stop

**Pause check: no pause.** Round 1 of 4. No seat and neither prover disputes that a statement is true. No empirical
result is involved.

**Is any issue unfixable within the signed statement? No.** Every fix is text inside the proof file. Part A, the ten
row texts and the Lemma D⁺ block stay as signed.

**Safe stop: not yet.** It needs:
1. J6-1, J6-2, J6-3 fixed and confirmed by the council in round 2 (fix-check only), and the judge's closure.
2. The thirteen nitpicks applied; I check them in the round-2 ruling.
3. Part A identical to the signed text by script, and the Haiku ledger check clean on the final file.
4. The owner's signature.

**Standing, unchanged from phase 1.** The headline rests on Lemma D⁺ as pinned; the Theorem 1 brief must ask for the
size clause in the statements of Theorem 1 and Corollary 2(i).

**For the signer, not owed by the provers.** Signed note 3 still says the lower bound is "to be written in phase 2
or the note dropped". Proposition SH now proves it. A text-only edit of that sentence at sign-off is the signer's
option, as was done for note 5 in phase 1.

## Appendix: script of the numerical check (pure Python 3, about one minute)

```python
import math, random, statistics
random.seed(20261206)
a0 = b0 = 0.01
def wishart3(df):                       # Bartlett draw of Wishart(df, I_3)
    A = [[0.0]*3 for _ in range(3)]
    for i in range(3):
        A[i][i] = math.sqrt(random.gammavariate((df - i)/2.0, 2.0))
        for j in range(i): A[i][j] = random.gauss(0, 1)
    return [[sum(A[i][k]*A[j][k] for k in range(3)) for j in range(3)] for i in range(3)]
def post_incl(n, cb):                   # Pi(1 in S | D) from (P1)
    Ln = math.log(2*math.sqrt(n)); bn = cb*math.sqrt(Ln/n)
    W = wishart3(n-1)                   # centred Gram of (x1, x2, eps); y = bn*x1 + eps
    g11, g12, g22 = W[0][0], W[0][1], W[1][1]
    g1y = bn*W[0][0] + W[0][2]; g2y = bn*W[0][1] + W[1][2]
    gyy = bn*bn*W[0][0] + 2*bn*W[0][2] + W[2][2]
    m = n - 1.0; nu = a0 + n/2.0
    r12 = g12/math.sqrt(g11*g22); r1 = g1y/math.sqrt(g11*gyy); r2 = g2y/math.sqrt(g22*gyy)
    def lw1(r):
        H = (n+1)*m + 1; D = H/(m+1); Q = m - n*(m*r)**2/H
        return -math.log(3) - 0.5*math.log(D) - nu*math.log(2*b0 + Q)
    lw0 = -nu*math.log(2*b0 + m)
    h11 = (n+1)*m + 1; h12 = (n+1)*m*r12
    detH = h11*h11 - h12*h12; detG1 = (m+1)**2 - (m*r12)**2
    a, b = m*r1, m*r2
    quad = (h11*a*a - 2*h12*a*b + h11*b*b)/detH
    lw12 = -math.log(3) - 0.5*(math.log(detH) - math.log(detG1)) - nu*math.log(2*b0 + m - n*quad)
    l = [lw0, lw1(r1), lw1(r2), lw12]; mx = max(l); w = [math.exp(v - mx) for v in l]
    return (w[1] + w[3])/sum(w)
def formula(n, cb):                     # {1} against the empty model at Z = 0
    o = math.exp(-math.log(3) - 0.5*math.log(n) + 0.5*cb*cb*math.log(2*math.sqrt(n))); return o/(1+o)
for cb in (0.8, 1.2, 1.35):
    ns = (10**3, 10**4, 10**5, 10**6)
    print(cb, [round(statistics.median(post_incl(n, cb) for _ in range(4000)), 3) for n in ns],
          [round(formula(n, cb), 3) for n in ns])
```
