# Gaussian-noise assumptions: independent review (HQ Fable adviser, 2026-12-01)

Read-only, at `origin/dept/theory` 08a68107. Written before reading Astra's report. Numbering: Theorem 1 (density), Theorem 2 (selection), Corollary 1 (fixed effects), Theorem 3 (misspecification, fixed candidates), Corollary 2 (many candidates). Paths are relative to the repo root; `W2` = `Theory_work/Dept/wave2`. **UNVERIFIED** marks my own derivations or anything not checked against proof text.

## Verdict

- **Keep both Gaussian assumptions as stated.** The proofs use exact normality in four places that have no cheap substitute. Song and Liang assume the same Gaussian model.
- **The real enemy is unequal noise variance, not the bell shape.** For a residual that is independent of the candidates but not normal, I expect selection to survive (unproved). For a residual whose variance depends on the candidates, selection can genuinely fail when there are many candidates (heuristic, with an explicit example below).
- **Theorem 3 cannot be extended to polynomially many candidates without a new condition**, for that reason. It can plausibly be extended to slowly growing candidate sets.
- **Cheapest improvement:** replace the Grünwald–van Ommen sentence by our own short proposition showing the failure, plus one sentence saying what the Gaussian-residual assumption does and does not require. No theorem changes.
- **One deeper point:** under non-normal noise Theorem 1's target is no longer the true density, so relaxing normality changes the statement, not only the proof.

## 1. Where exact Gaussianity is used

**Theorem 2 and Corollary 1 (A1).**

| # | Use | For what | Where |
|---|---|---|---|
| S1 | contrasts of the noise are exactly $N_{n-1}(0,\sigma_*^2I)$ | everything below | `Docs/Theory/proofs/T03_A2_selection_consistency/PROOF_v2.tex:71, 82`; `W2/S/PROOF.md:80–82` |
| S2 | exact $\chi^2$ law of the noise fitted by added predictors; $\chi^2$ tails | the good event; union bounds over rivals | T03 `PROOF_v2.tex:157, 171, 183–195` |
| S3 | exact truncated moment $E[e^{\chi^2_d/2}\mathbf 1\{\chi^2_d\le\tau\}]=(\tau/2)^{d/2}/\Gamma(d/2+1)$ | the superset sum, hence the rate $\sqrt{\log n/n}$ | T03 `PROOF_v2.tex:158, 165–166, 271–273` |
| S4 | the true density of the data is the Gaussian $f_0$, so $E[m_b(S)/f_0]=1$; $\chi^2_{n-1}$ in the denominator bound | the size tail: models of any size up to $n/2$, with no design condition | `Docs/Theory/proofs/T01_T02_contrast_dimension/PROOF_v3.tex:315–322, 324–360, 362–379`; `W2/shared/L-SIZE.md:177–178` |
| S5 | $\chi^2_{n-1}$ variance of $s_y^2$ (only second moments and sign symmetry are used) | the scale event | T01/T02 `PROOF_v3.tex:234–251` |
| S6 | noise independent of the design | conditioning on the design | `W2/S/PROOF.md:117–122` |

**Theorem 1 (A1).**

| # | Use | For what | Where |
|---|---|---|---|
| D1 | the truth $f^*$ is itself a Gaussian conditional law | the target of the theorem | `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md:27, 186–188` |
| D2 | noise tails (Gamma/$\chi^2$, normal) | noise events of the fixed-design core | `Theory_work/Wave3/W3-DIST/lemmas/X.md:27–29, 88–90` |
| D3 | exact Gaussian moment $E\exp(z^\top Az/2)=\det(I-A)^{-1/2}$ | fractional moments of Bayes factors (size localisation) | `X.md:30, 108` |
| D4 | $E[m_b(S)/f_0]=1$ and the Gaussian denominator | size tail above the cutoff | `X.md:143–147` |

Not uses of A1, although they look Gaussian: the closed-form marginal likelihood and the conditional posterior laws (`X.md:166–167`) are properties of the working model and hold for any data; the Hellinger lemma compares two Gaussian laws and does not need the target to be the truth (`W2/shared/L-HELL.md:58`); the sample-to-population transfer is distribution-free.

**Theorem 3:** no Gaussianity. It uses the strong law and the law of the iterated logarithm only (`W2/M/PROOF.md:57–62, 442`).

**Corollary 2 (A9′):** a single use. A9′ makes the candidate data an instance of A1 (`W2/M/PROOF.md:373–399`); Theorems 1 and 2 are then applied. So it inherits S1–S6 and D1–D4.

## 2. Can A9′ be weakened, or Theorem 3 extended?

All rates and costs below are **UNVERIFIED** estimates.

| Option | What survives | Rate | Proofs reopened | Person-days | Risk |
|---|---|---|---|---|---|
| a. Keep A9′; add a failure proposition and a clarifying sentence | everything | unchanged | none (one new proposition) | 3–5 | low |
| b. Nearly Gaussian residual | selection conclusions, with an added total-variation term for the whole sample (`Theory_work/Wave3/W3-MISR/STATEMENT.md:94–104`, model posterior only) | unchanged plus that term | none | 1–2 | low; narrow: needs per-observation Hellinger distance $o(n^{-1/2})$ |
| c. Independent sub-Gaussian residual | selection plausible; density only towards the Gaussian projection $f_0$ | at best unchanged; with worst-case tail bounds, slower by $p^{\varrho-1}$ and needing $(\varrho-1)A<\tfrac12$ ($\varrho$ = variance proxy over variance) | S2, S3 (Hanson–Wright in place of $\chi^2$), S4 and D3–D4 (the identity is lost: new size-tail argument or a size cap), Theorem 1's target | 20–40 | high |
| d. Heteroskedastic or mean-zero-only residual | not in general (see below); with a budget condition, as (c) | — | as (c), plus sandwich variances | 25–45 | high |
| e. Theorem 3 with slowly growing candidates | plausible for $\log|\mathcal C|=o(\log n)$, in probability, under uniform moment and eigenvalue conditions | no almost-sure form | none reopened; a new proof | 10–20 | medium |

**Why heteroskedasticity is a real obstruction (heuristic; this is the proposition proposed in option a).** Let the candidate rows be $x_i=\rho_iw_i$ with $w_i$ standard normal vectors and $\rho_i\in\{1,3\}$ with probability $\tfrac12$ each, and let the residual be $u_i=\rho_iz_i$, $z_i$ standard normal. Then A3–A5 hold, the residual has mean zero given the candidates, and its variance depends on them. (Correction after the exchange with Astra: $\rho_i$ is not a function of $x_i$ at finite $p$, so given the candidates the residual is a two-scale normal mixture, not exactly normal; it is normal given $(x_i,\rho_i)$. Astra's gate construction is exactly conditionally normal.) Given $(\rho_i,u_i)$, each null score $x_j^\top u$ is exactly normal and independent across $j$, with variance inflated by $\varrho=E\rho^4/(E\rho^2)^2=1.64$. The best of $p$ nulls gains about $2\varrho\log p$ in twice the log likelihood, against a price of $2\log p+\log n$. With $p=n^A$ the null wins when $(\varrho-1)A>\tfrac12$, here $A>0.78$. Exact conditional normality should make this a short rigorous proof. For a fixed number of candidates the price $\log n$ always wins, which is why Theorem 3 needs no such condition.

**Why an independent non-normal residual is probably harmless.** For a null predictor, $x_j^\top u/\|x_j\|$ is a normalised sum over $n$ rows, and the relevant deviations are of order $\sqrt{\log p}=O(\sqrt{\log n})$, inside the range where normal tail approximations hold. So the Gaussian shape looks like a proof artefact there. Proving it means replacing S2–S4, which is option (c).

## 3. A1

Keep. It is the model of Song and Liang (Gaussian errors in their model (1); recorded in `Theory_work/Dept/song_assumptions/ASSUMPTIONS_AND_PROOF_PATHS.md`, A-GL defence, and `Theory_work/Wave3/W3-DIST/STATEMENT.md:20`; not re-read by me) and of the other papers the package cites for it. Relaxing it costs option (c) and changes Theorem 1's statement.

## 4. Subtleties and wording to fix

1. **Theorem 1's target.** Every fitted law is Gaussian given $x$. If the noise is not normal, the distance to the true density stays bounded away from zero, so "recovers the true density" is false and the statement must become "converges to the Gaussian projection", as Theorem 3(i) already says. Nothing is wrong as written under A1.
2. **A9′ is weaker than "jointly Gaussian predictors".** It restricts only the left-out signal given the candidates. The candidates themselves may have any law allowed by A4. It also holds trivially when nothing relevant is left out. The brief's gloss undersells it.
3. **The Grünwald–van Ommen backing.** The repo's citation audit records that their evidence is empirical and for "bad" misspecification (`Theory_work/Dept/cite_audit/CITE_AUDIT.md`, F8–F9). It is not a theorem about our posterior or about many candidates. The lock already says necessity is not claimed (`LOCKED_STATEMENTS.md:147–148`); the paper sentence should not read as if the citation proves the need for A9′.
4. **What fails in practice.** A left-out binary predictor independent of the candidates gives an independent, non-normal residual (option c: probably fine, unproved). A left-out predictor that depends on the candidates non-linearly gives a residual whose variance depends on them (option d: can fail).
