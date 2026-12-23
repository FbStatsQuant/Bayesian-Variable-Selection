# Council R1 fix drafts for LOCK v1.1

Theory references are relative to `Theory_work/Dept/` at `e3a3ad85`. “Lock” means `wave1_plan/LOCKED_STATEMENTS.md`. Paper references are relative to `Docs/Writing/paper_smcbvs/` at `writing/main@0fd2cb7c`. Where an edit is to an existing fragment, OLD is its current body and the paper line is its **baseline target**. Short OLD strings are literal substring replacements.

## A. SOL-1 — when the structural condition implies A9′

**Lock:198–199, OLD**

```text
Under A1 it holds whenever the left-out signal is linear in the candidates plus independent
normal noise, whatever the law of the candidates.
```

**NEW**

```text
Under A1, if $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, A9′ holds whenever the left-out signal is affine in the candidates plus a centred normal term independent of them, possibly identically zero.
```

The candidate set is fixed before sampling (lock:180–181), so A1 supplies i.i.d. pairs. Its full error is independent of the entire design, hence also of the omitted-signal residual. Their variances add to $\sigma^2_{\mathcal C}=\sigma_*^2+\tau^2>0$, including when $\tau^2=0$. Duplicating a candidate preserves the structural form but destroys nonsingularity.

Two adjacent glosses also refer to the whole assumption. The following small edits make the scope consistent.

| Location | OLD | NEW |
|---|---|---|
| Lock:185 | `it is exactly A1 for the candidate data` | `given nonsingular candidate covariance, it is exactly A1 for the candidate data` |
| Lock:196 | `A9′ restricts only what the candidates leave unexplained.` | `The Gaussian part of A9′ restricts only what the candidates leave unexplained.` |

**Binary example, lock:199–201, OLD**

```text
Under A1 it fails when the only left-out signal is an active binary
predictor whose value stays random given the candidates: what the candidates leave is then a mixture of two normal
laws, not a normal law.
```

**NEW**

```text
Under A1, if the only left-out signal comes from an active binary predictor, A9′ fails whenever both values have positive conditional probability on a set of candidate values of positive probability: there the conditional response is a nontrivial mixture of two normals with distinct means and the same variance.
```

Failure of the Gaussian part suffices for failure of A9′, whatever the rank. The positive-probability qualification locates the mixture in the **conditional** distribution. “Only” matters because contributions from several omitted predictors can cancel.

**Other occurrences checked**

| Location | Claim or exact excerpt | Does the rank condition need adding? |
|---|---|---|
| Lock:180–189, 193–195 | `$\operatorname{Var}(x_{\mathcal C})$ is nonsingular`; `the candidates leave normal noise of constant variance` | The definition already includes both rank and positive variance. The plain-English noise description makes no converse claim. Use the small l.185 edit above. |
| Lock:196–198, 202–207 | `the candidates may have any law that the design assumptions allow`; `Assume A1 and that $\operatorname{Var}(x_{\mathcal C})$ is` followed by `nonsingular.` | Read the first as a statement about the Gaussian part, as corrected above. The equivalence and its joint-Gaussian special case **both already state** nonsingularity. |
| Lock:352–358, 371–373, 381–389 | `Assume A9′ and A10`; `Under A9′ the candidate data satisfy A1` | No. The corollary assumes A9′, including rank. Its A6 inheritance, coefficient identity and reduction to A1 do not infer A9′ from full-model A1. |
| `a6_snr/CHANGES.md:60–63,67–78,81` | `The preceding sentence also gains` “; joint Gaussianity is sufficient, not necessary”; `A9′ does **not** ask the predictors to be jointly Gaussian, exactly or approximately.` | No standalone structural sufficiency claim. The suffix reports an addition to the already rank-qualified sentence at lock:206–207. Keep the clause attached if quoted. The G-a quotation itself needs the B edit. |
| `wave2/M/PROOF.md:29–34,378–395,400–412` | `and assume A9′`; `this is A1 for the problem`; `A6 for the candidate problem follows from the full-model A1 and A6 whenever those hold` | No. The direction is A9′ ⇒ candidate A1, and the inherited assumption is A6. The proof at l.402 uses independence supplied by the assumed A9′. |
| `a6_snr/gauss/GAUSS_JOINT_2026-12-01.md:17,38` | `It restricts only the left-out signal given the candidates.`; `it holds when the left-out signal is linear in the candidates plus independent normal noise, whatever the law of the candidates` | Input record only. The first gloss describes the Gaussian part. The affirmative example needs full-model A1 and nonsingular candidate covariance when reused as a claim about all of A9′. The binary failure example needs no rank hypothesis. |
| `a6_snr/gauss/GAUSS_REVIEW_ASTRA_2026-12-01.md:27–28` | `For arbitrarily non-Gaussian candidates`; `A9′ holds exactly.` | Input record only. The affirmative example needs A1 and nonsingular covariance. The following line discusses coefficient identifiability separately. |
| `a6_snr/gauss/GAUSS_REVIEW_FABLE_2026-12-01.md:64,66` | `The candidates themselves may have any law allowed by A4. It also holds trivially when nothing relevant is left out.` | Input record only. A4 allows singular covariance. Even with zero omitted signal the affirmative claim needs A1 and nonsingularity. For the failure example at l.66 the sole active, conditionally nondegenerate binary contribution is the relevant case. |
| `a6_snr/gauss/COUNTEREXAMPLE_CHECK.md:39–47,55–56` and `COUNTEREXAMPLE_CHECK_ASTRA.md:9–11` | `$\operatorname{Var}(x_{\mathcal C})=I_p$`; the independent check gives identity covariance and positive pooled variance | No. Both check a particular design and demonstrate failure of the conditional residual law. Neither claims structural sufficiency. |

## B. SOL-2 — the coefficients with singular candidate covariance

**Lock:207–210, OLD** (substring within the historical parenthesis)

```text
Without
nonsingularity the best linear predictor from the candidates and its residual are still unique, as random variables;
only the coefficients (the intercept and $\beta^{\mathcal C}$), and hence the support $S_0^{\mathcal C}$, are not unique and
would need a convention.
```

**NEW**

```text
Without nonsingularity the best linear predictor from the candidates and its residual are still unique as random variables. The coefficient vector $(\alpha_{\mathcal C},\beta^{\mathcal C})$ is nonunique, so specifying the support $S_0^{\mathcal C}$ requires a convention.
```

For $x_{\mathcal C}=(Z,Z)$ with $EZ=0$ and $0<\operatorname{Var}Z<\infty$, the intercept equals $Ey$ for every minimiser, although adding $(a,-a)$ to the slopes preserves the fit. The projected random variable and residual are unique up to almost-sure equality.

**`a6_snr/CHANGES.md:67–69`, OLD** (quoted NEW lock wording)

```text
Without nonsingularity the best linear predictor from the candidates and its residual are still unique, as
  random variables; only the coefficients (the intercept and $\beta^{\mathcal C}$), and hence the support
  $S_0^{\mathcal C}$, are not unique and would need a convention.
```

**NEW** is the same two sentences as the lock above. At `CHANGES.md:133` replace `G-a: the intercept is also not unique` with `G-a: the intercept-and-slope vector is nonunique` for the same reason.

**Proposed `LOCK_03_Ga_remark.tex`**, including its substring anchor and complete body

```tex
% TARGET: sections/03_theory.tex l.518 at 0fd2cb7c (LOCK CHANGE); ACTION: replace substring
% OLD: Without nonsingularity $\beta^{\mathcal C}$ is not unique and the equivalence fails.
%%
Without nonsingularity the best linear predictor from the candidates and its residual are still unique as random variables.
The coefficient vector $(\alpha_{\mathcal C},\beta^{\mathcal C})$ is nonunique, so specifying the support $\Sz^{\mathcal C}$ requires a convention.
```

Use only the l.518 substring in the new LOCK entry. The opening `normals. ` on that line belongs to the preceding example. Leave the explicit “joint Gaussianity is sufficient, not necessary” to Writing at l.515–516. Its present “whenever” already asserts only sufficiency **with** `$\Var(x_{\mathcal C})$ nonsingular`. The l.518 body makes no affirmative sufficiency claim to qualify.

## C. G-b sites for Writing at `0fd2cb7c`

All rows are LOCK text in `sections/03_theory.tex`. OLD excerpts identify the passage; the third column gives the governing NEW lock wording, with source lines. Writing can adapt lock notation to paper macros and retain theorem labels and citations. The l.518 G-a substring belongs to B alone.

| File and baseline lines | Current text (short quote) | Governing lock sentence or clause | Writing action |
|---|---|---|---|
| `03_theory.tex:10–13` | “when the omitted predictors leave” / “Gaussian noise behind” | Lock:371–372, “If the measured candidates leave normal noise of constant variance behind (A9′), the candidate problem is itself a Gaussian linear model, with coefficients $\beta^{\mathcal C}$ and noise variance $\sigma^2_{\mathcal C}$.” | Name the **measured candidates** and constant residual variance in the high-dimensional clause. The fixed-candidate approximation in l.10–12 is already correct. |
| `03_theory.tex:471–474` | “best Gaussian linear approximation built from them”; “selects exactly those candidates.” | Lock:341–342, “The limit is the best Gaussian linear approximation. It may differ from the true conditional law of the response: the theorem claims neither recovery of that law nor calibrated uncertainty” | Keep the inclusion and exact-selection conclusions. The first sentence already identifies the limit; add the second lock sentence. |
| `03_theory.tex:486–488` | “as \citet{GrunwaldVanOmmen2017} show empirically. The many-candidate result therefore asks” | Lock:394–396, “Grünwald and van Ommen are cited between Thm M and A9′ as **related work**: they show inconsistency empirically, for their models and priors. This is an analogy. It is not a result about this posterior or about many candidates” | Retain the citation for their empirical finding. End that thought before introducing this corollary’s assumption; remove “therefore”. |
| `03_theory.tex:488–490` | “whose signal is Gaussian and linear given the candidates, as when all the predictors are jointly Gaussian.” | Lock:196–198, “It does **not** ask the predictors to be jointly Gaussian, exactly or approximately: the candidates may have any law that the design assumptions allow.” Lock:206–207, “This holds whenever $(x_{\mathcal C},x_O)$ is jointly Gaussian with $\operatorname{Var}(x_{\mathcal C})$ nonsingular; joint Gaussianity is sufficient, not necessary.” | Use A’s corrected full-model example if kept. State rank when presenting a sufficient condition for the whole of A9′. |
| `03_theory.tex:501–502` | “the response is still Gaussian and linear. Only the coefficients and the noise variance change.” | Lock:193–195, “Given the measured candidates, the response is a linear function of them plus normal noise whose variance does not depend on them. Compared with A1, only the coefficients and the noise variance change.” | Replace the two-sentence gloss. The formal assumption at l.493–498 already states rank, independence and positive variance. |
| `03_theory.tex:504–507` | “It is exactly Assumption~\ref{a:th-gl} for the candidate data, and it covers omitted predictors whose signal is Gaussian and linear given the candidates.” | Lock:202–205, “Assume A1 and that $\operatorname{Var}(x_{\mathcal C})$ is nonsingular. Then A9′ is equivalent to the structural form” followed by the independent-normal residual formula. | Qualify the opening summary using A, or start directly with the already rank-qualified equivalence at l.505–508. Keep its Cramér citation and formula. |
| `03_theory.tex:515–516` | “This holds whenever” / “is jointly Gaussian with $\Var(x_{\mathcal C})$ nonsingular” | Lock:206–207, “This holds whenever $(x_{\mathcal C},x_O)$ is jointly Gaussian with $\operatorname{Var}(x_{\mathcal C})$ nonsingular; joint Gaussianity is sufficient, not necessary.” | Already correct as an implication. Writing owns the optional explicit final clause here. |
| `03_theory.tex:516–518` (through `normals.`) | “when a left-out true predictor is binary and independent of the candidates” | Lock:199–201, “Under A1 it fails when the only left-out signal is an active binary predictor whose value stays random given the candidates”; see A for the exact conditional-mixture wording. | “A” permits other omitted signals that could cancel the binary contribution. Specify the sole active omitted contribution, conditional nondegeneracy and the conditional law. |
| `03_theory.tex:574–576` | “If the measured candidates leave Gaussian noise behind” | Lock:371–373, “If the measured candidates leave normal noise of constant variance behind (A9′), the candidate problem is itself a Gaussian linear model, with coefficients $\beta^{\mathcal C}$ and noise variance $\sigma^2_{\mathcal C}$.” | Qualify the premise. “True joint density” at l.575–576 is correct **under A9′** (lock:388–389). |

**Other locations checked.** In `tab:sl-map`, `03_theory.tex:30–32` says “any response law, second moments” for M and “high-dimensional under Assumption~\ref{a:th-mis}” for M1. There is no G-b correction to that table. Lines 416–419, 433–440 and 467–469 already identify the working law or allow any response law. Lines 476–484 describe Song–Liang’s assumptions and the Bernoulli example. Lines 522–524 give the Gaussian-likelihood use under A9′; l.532–539 discuss a sufficient example for **A10**. None requires jointly Gaussian predictors for A9′. In Appendix B, `05a_notation.tex:89` says “pseudo-true density”; `05g_proof_M.tex:8–10` disclaims reliance on the true-density identity for M, and l.493–497,515–516 identify the true density only under the corollary’s A9′. No Thm M site calls its limit the true density.

The complete baseline TeX tree, including table inputs, has no further G-b site. `main.tex:27–29` contains an abstract placeholder; its inputs at l.31–44 contain no separate introduction, discussion or Section 6. The opening material in `01_model.tex` and the simulation sections have no G-b claim.

**Handoff correction, `a6_snr/CHANGES.md:86–88`.** OLD

```text
**No paper fragment** is
produced for G-a or G-b (Writing rewords the prose; one site to check is `03_theory.tex` l.574, "leave Gaussian noise
behind").
```

NEW (use the table above with this sentence)

```text
The G-a correction is the LOCK substring fragment `LOCK_03_Ga_remark.tex` at `03_theory.tex:518`. Writing owns the G-b prose at the Section 3 LOCK sites in the following table (lines at `0fd2cb7c`).
```

At lock:28, the change-history gloss has the same target distinction as the theorem. OLD `the limit is the best Gaussian linear approximation, not the true density` → NEW `the limit is the best Gaussian linear approximation and may differ from the true conditional law`. The approximation can coincide with the true conditional law.

## D. Old-A6 sweep of the patched paper

| Baseline location and owner | OLD in the patched copy | NEW |
|---|---|---|
| `sections/05f_proof_S.tex:24–25`, Appendix B | `the assumptions are statements` / `about $x$, the $b_j$, $\Sz$ and the noise law` | Use the exact two-line edit in F1. Scaling preserves the signed signal’s variance ratio even when unsigned effects alone do not determine it. |
| `sections/05d_design.tex:131–136`, Appendix B, existing `A6_05d_floor_step2.tex:9–10` (patched paper:146–147) | `For (ii), Assumption~\ref{a:th-bs} first bounds every` / `effect.` | `For (ii), Assumptions~\ref{a:th-bs} and~\ref{a:th-id}(a) together bound every standardised effect.` |

The `05d` wording was introduced by the fragment at the baseline l.131 insertion point. Its derivation at patched l.148–150 already uses the floor at $J=\emptyset$; only the opening attribution needs changing. **There are no further old-A6 hits in `05*.tex` beyond these two wording sites.**

The two intended `\bar b` passages are the `03_theory.tex:214–218` comparison (patched l.217–218) and the `05d_design.tex:131–136` derivation (patched l.150,153). Keep both. `05a_notation.tex:66` lists $\bar\kappa$ for A6; the $b_j$ row at l.33 defines the standardised effect. `05b_tools.tex:155–156` and `05e_proof_D.tex` Step 1 already preserve the ratio. The one-signal example at `05g_proof_M.tex:570–573` has ratio $\beta_n^2$ with unit noise and unit predictor variance. No remaining per-effect-cap assertion in Section 3 or in other Writing-owned text, tables or captions. The two distinct Section 3 wording issues about bounded SNR and the slab are F3–F4.

## E. SOL-5 — one-null odds and the zero residual column

All locations are in `a6_snr/gauss/COUNTEREXAMPLE_CHECK.md`. Apply these literal substitutions.

| Location | OLD | NEW |
|---|---|---|
| Verdict, l.16 | `the log odds of the best spurious superset` | `the largest log odds against the truth among one-null additions $S_0\cup\{j\}$` |
| Simulation definition, l.137 | `"max" = $\log\{\pi(S_{j^*})/\pi(S_0)\}$` | `"max" = $\max_{1\le j\le p-1}\log\{\pi(S_j)/\pi(S_0)\}$` |
| Simulation reading, l.152 | `the odds of the best spurious superset` | `the odds of the best one-null addition against the truth` |
| RSS display qualifier, l.76, immediately after the quotient on l.75 | `(raw columns; $My=Mu$).` | `(raw columns; $My=Mu$; interpret the quotient as zero when $Mx_j=0$, since the added column then leaves the fitted space unchanged).` |

Section 6, l.177–179, maximises over $S_0\cup\{j\}$. The simulation maximises the coded posterior odds, whereas the $j^*$ of l.101–102 maximises a score numerator. Since $x_j^\top Mx_j=\|Mx_j\|^2$, l.76 covers exactly the zero denominator; the positive pair-Gram event used later already excludes it.

## F. Checks of the Lead’s drafts

**F1 — OK.** `sections/05f_proof_S.tex:24–25`, OLD (the preceding line ends with “the same”)

```tex
support $\Sz$, and the same standardised effects $b_j=\abs{\beta^*_j}\sd(x_j)/\sigs$; the assumptions are statements
about $x$, the $b_j$, $\Sz$ and the noise law, so they hold for it with the same constants.
```

**NEW**

```tex
support $\Sz$, the same standardised effects $b_j=\abs{\beta^*_j}\sd(x_j)/\sigs$ and the same ratio $\Var(x^\top\bstar)/\sigs^2$; the assumptions are statements about $x$, the $b_j$, this ratio, $\Sz$ and the noise law, so they hold for it with the same constants.
```

Indeed $\Var\{x^\top(\bstar/\sigs)\}=\Var(x^\top\bstar)/\sigs^2$ and the rescaled noise variance is one. Keep the following “From now on” sentence.

**F2 — OK.** `a6_snr/tex/fragments/A6_05c_conc_b.tex:9`, baseline `sections/05c_cited.tex:94–95`. Keep the preceding event and hypotheses. OLD

```tex
$\norm{\DX\bstar}^2\le2\bar\kappa\,\sigs^2(n-1)/g_0$.
```

**NEW**

```tex
$\norm{\DX\bstar}^2\le\norm{P^\perp_{\one}\Xr\bstar}^2/g_0\le2\bar\kappa\,\sigs^2(n-1)/g_0$.
```

The first inequality is the true-support Gram lower bound; the second is signal energy control. These are precisely the two steps of BRIDGE:62–65,101–108.

**F3 — OK.** `a6_snr/tex/fragments/LOCK_03_A6_fair.tex:8–9`, baseline `sections/03_theory.tex:214–218`. OLD `diverges, and no others.` → NEW `is unbounded, and no others.` A6 quantifies over one finite bound for the whole sequence. SNR equal to $1$ at even indices and $n$ at odd indices violates it.

**F4 — qualify the variance by the conditioning and the Gram eigenvalue.** `a6_snr/tex/fragments/LOCK_03_A6_use.tex:7–10`, baseline `sections/03_theory.tex:220–223`. OLD

```tex
It keeps the true noise variance on the standardised scale, $\sigs^2/\Var(\yr)$, above
$1/(1+\bar\kappa)$. With Assumption~\ref{a:th-nec} it also bounds the true coefficients on that scale: their squared
length is at most a fixed multiple of $n$, which is the prior variance of the slab~\eqref{eq:slab} in a direction of
near-collinearity.
```

**NEW**

```tex
It keeps the population-standardised noise variance $\sigs^2/\Var(\yr)$ at or above $1/(1+\bar\kappa)$.
With Assumption~\ref{a:th-nec}, the squared length of the population-standardised coefficient vector is at most a fixed multiple of $n$.
For fixed $v>0$, the conditional slab variance~\eqref{eq:slab} also has order $n$ in a direction of $G_S$ with bounded eigenvalue $\lambda$, where it equals $nv/(1+\lambda)$.
```

Under A1 the variance floor is attained at equality in A6. On the true support the population A5 floor gives $\sum b_j^2\le n\bar\kappa/c_\psi$ for large $n$; changing the response unit from $\sigs$ to $\sqrt{\Var(\yr)}$ only reduces that squared length. For sample-standardised predictors BRIDGE:62–68,101–108 gives its bound **on the design event**. The paper’s slab conditional on $S,v$ is $nv(G_S+I)^{-1}$ (`sections/01_model.tex:105–115`); a “near-collinear” direction with $\lambda=o(n)$ but $\lambda\to\infty$ need not have order-$n$ variance. This is why “the order of the prior variance” alone is insufficient.

**F5 — the lock already gives the inclusive, uniform bound and makes no slab-variance comparison.** The only potentially weak wording is lock:113, OLD `and rules out $R^2\to1$.` This is a true consequence, not an “and no others” characterisation. For a precise one-clause restatement use NEW `and keeps $R^2$ uniformly below one.` Lock:110–112 already says “There is a fixed $\bar\kappa>0$” and “is at most $\bar\kappa/(1+\bar\kappa)<1$.” Lock:122–123 says only that the proofs bound signal energy and coefficient cost.

Lock:229–231 explicitly places both inequalities “on a design event of probability at least” the stated level and uses $\|\theta^*\|^2\le(16\bar\kappa/c_\psi)\sigma_*^2n$. There is no strict noise floor, divergence-only characterisation, or equality between $n$ and a slab variance to repair in the §1a A6-column note.
