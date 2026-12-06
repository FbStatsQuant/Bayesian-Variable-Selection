Overall: every assumption of Theorem 2 and Corollary 1 has a valid credibility route and is used where the sketch says, no assumption is missing, and Δ0, Δ1, Δ2 rest on listed assumptions and proved steps; two points need a fix before the ledger can record a passed test (the literature basis of the beta-min form, CF-1, and the route of the Corollary 1 hypothesis, CF-2), and the rest are wording.

# Theorem 2 + Corollary 1, phase 1, round 1: review by Council-Fable2 (CF)

Reviewed: `MERGED.md` and `CITE_VERIFY.md` at dept/theory-t2 `b88f34ef`. Context read: `Theory_work/LEDGER.md` (rows L-01 … L-07), [LS] v1.1, [PF], [FL], `L-SCORE.md`, `L-POST.md`, `L-T03sharp.md`, [T03R], `a6_snr/BRIDGE.md` Lemma BS, `W3-POST2/lemmas/C_expectation.md` (statement), `W3-T03ACC/sources/P3/STATEMENT.md`, [P3] (iv), SDA E0, E4, E5, and the $p=10^6$ plan. Not read: the drafts and the other reviews.

## What I checked, and the result

| Item | Route proposed | Credibility | Use (steps and lines of §3.1 opened) |
|---|---|---|---|
| L-01 (A1) | Fundamental | Valid: the protocol's own example | As stated: [PF] Steps 0, 2, 3; [FL] Step 1; [T03R] Lemma B, T02(i♯) |
| L-02 (A2), $s_0\ge1$ | Literature; Fundamental also argued | Valid as Literature: items 1, 3, 16 verified, same form and strength. For conflict C2 I recommend recording Literature | As stated |
| L-03 (A3) | Fundamental | Valid: the protocol's own example | As stated |
| L-04 (A4) | Literature | Valid: implied by a verified stronger condition (items 10, 11), for centred rows. I re-derived the implication (CF-7) | As stated: probability of $\mathcal A_n$ only |
| L-05 (A5) | Literature | Valid: implied by (4.5) of item 9 with $c_\psi=\rho_*/\rho^*$ (re-derived); same type as item 13 | As stated: (F$_w$) only |
| L-06 (A6) | Literature; also Fundamental | Valid: item 15 verified, same form and strength after rescaling | As stated: Lemma BS, then (E) |
| L-07(a) | Literature | Valid: implied by (4.5) of item 9 with $\varphi^2=\rho_*/\rho^*$; same form as items 4, 5 (CF-6). The three "where it holds" derivations are correct | As stated: (F$_\lambda$), Lemma BS, the factor $\varphi$ in [FL] Step 5 |
| L-07(b) | Literature, form and rate | Valid, but the basis must be restated (CF-1, CF-3) | As stated: [FL] Step 5; [PF] Steps 4(b), 6 |
| Cor 1 hypothesis | Fundamental; comparators | Credible, but the route label is not valid as written (CF-2) | As stated: [PF] Step 5 |
| Δ1 | wording | Correct. The formula is `P3/STATEMENT.md:21`; I recomputed $c_0(5,2)=775.55$, $C_{\rm sel}(5,2)=111.39$, $49.82$, and the whole table of §4.3 | — |
| Δ0 | wording | Same object as `L-SCORE.md` Setting, (1)(a), (2)(a); the two prior descriptions agree (CF-10) | — |
| Δ2 | strengthening | Rests on [PF] Step 6 with $C_E=C^\circ+1$, $n_E=\max\{n'',n_{A,L}\}$, then Markov and `L-POST.md` 2. No new assumption (CF-11) | — |

Other checks, all passed: §2.2 equals the ledger rows L-01 … L-07 character for character; no Empirical route is needed (the study designs satisfy A4, A5 and A7′(a) by derivation: Gaussian rows, $\varphi^2=(1-\rho)/(1+\rho)$); every number of §4.4 and §4.5 reproduces (gap $G$, $c_{\rm ach}$, $c_{\max}$, the factors 24 to 26 and 53, the four values of $n^*$, the S2 line).

## Remarks

**CF-1. §2.3 L-07(b)(i), §4.2 first bullet, §6 row 3: a core item does not support the per-coefficient form.** [important]
- *Problem.* §2.3 cites Narisetty and He, Condition 4.4 and Remark 5, among the conditions that are "a lower bound … on every nonzero effect", and §6 row 3 says "Remark 5 gives the per-coefficient form". The verifier found otherwise (correction 1): Condition 4.4 is a bound on a projected signal of the whole vector, and Remark 5 is an $\ell_2$ bound, $\|\beta_t/\sigma\|_2^2\ge c'\log(n\vee p_n)/n$. Item 3 is one of the four core items for L-07(b). The other per-coefficient core items do not carry our second term: item 4, (9a), assumes $p\ge n$ and has $\log p$ only; item 5 has $\sqrt{\log p}/\|X\|$ only. The only verified statement that is per coefficient **and** has both terms is Rossell's (9), item 6, which is listed as supporting.
- *Why it matters.* As recorded, no core item matches "per coefficient, $\log p+\tfrac12\log n$". For $p$ fixed or slowly growing, our threshold $\sqrt{\log n/n}$ is larger than $\sqrt{\log p/n}$, so there the condition asks more than items 4 and 5 do, and the match in strength needs its own support. O-7 raises this; it has to be settled in the text, because it is what the ledger will record as the test of L-07(b).
- *Fix.* State the match by regime.
  1. $p\ge n^a$ for a fixed $a>0$: $t_{n,p}\asymp\sqrt{\log p/n}$. Per-coefficient form and rate: item 4, (9a), and item 5, Theorem 5.
  2. Smaller $p$: the rate is $\sqrt{\log n/n}$. Support: item 6, (9), promoted to core (per coefficient, both terms; it asks a diverging multiple, so ours with a fixed $C_\beta$ is the weaker condition in rate); item 3, Condition 4.4, cited for the two-term rate $\log(\sqrt n\vee p_n)$ in aggregate form only; and note 4 of §1.4 (a multiple of this rate is necessary for this posterior).
  3. Remove "Remark 5 gives the per-coefficient form" from §6 and drop Remark 5 from §2.3 and §4.2, or quote it as an $\ell_2$ statement.

**CF-2. §2.1 last row, §2.3 "Cor 1 hypothesis": the route label is not a valid Fundamental reason, and the hypothesis has no recorded test.** [important]
- *Problem.* The route is given as "Fundamental (it defines the corollary)". Every hypothesis defines its result, so this reason would pass anything. The tag "uses L-07, part (b) (sufficient special case; no new row)" does not transfer credibility either: $b_{\min}\ge\underline b$ is **stronger** than L-07(b) from $n^*$ on, and a stronger condition does not inherit the test of a weaker one.
- *Why it matters.* Corollary 1 is the one-to-one statement against Song and Liang. Safe stop needs a passed test in the ledger for every assumption, and this one would have none.
- *Fix.* Make Literature the route. The verified evidence is already there: item 15(b), Fan and Lv, Condition 3 at $\kappa=0$ with unit-variance predictors and fixed $\sigma$, "same form"; item 2, the proofs of Song and Liang's Theorem 3 and Theorem S treat $\min_i|\beta^*_i|$ as a constant; item 16, fixed coefficients (implicit there, as the verifier notes). Keep one sentence of Fundamental reading if wanted: fixed effects is the classical fixed-parameter setting. Then ask the judge for a row note on L-07 ("Cor 1 assumes the sufficient form $b_{\min}\ge\underline b$, fixed; test: Literature, items 15, 2"), so that the Haiku check finds the hypothesis in the ledger.

**CF-3. §2.3 L-07(b)(ii): say what the ledger records for the constant, and give the argument that is available.** [minor]
- *Problem.* "(ii) The constant is not part of the credibility claim" is honest but leaves the ruling open, and "does not match the literature" undersells the position. In every per-coefficient core item the constant is unspecified: "for sufficiently large $M$" (item 5), an unnamed universal $c_0$ times prior parameters (item 4), a diverging multiple (item 6). So the literature's form is "at least a large enough constant times the rate", which is the form of "a fixed $C_\beta>C_{\rm sel}(s,A)$". There is no numerical constant in those items to be weaker or stronger than.
- *Fix.* Add that sentence, and propose the Test text: "Literature, form and rate (items 4, 5, 6; 3 for the two-term rate). The admissible range of $C_\beta$ is a proof constant of Theorem 2, explicit and not sharp; the cited conditions leave their constants unspecified." With that I see no need for an Empirical route.

**CF-4. §0 last bullet, §4.5: the beta-min scope is recorded honestly, with two gaps in coverage.** [minor]
- *Checked.* Constant not sharp: stated in §0, §1.4 note 1, §4.3, §4.5. Signals far below: the table reproduces. Strong set empty: correct for S1 and for the AR cells at $p=10^6$.
- *Problem 1.* "$J_n=\emptyset$ in every simulated cell" is shown only for the cells of the table. For S2 the text gives $b_{\min}$ only, which concerns part (b). It is true there too: the largest effect in S2 is $1.10$ (SDA `summ_E4.tsv`), so $c_{\max}\le1.10/t_{n,p}\le3.61<45.25$.
- *Problem 2.* The $p=10^6$ plan has cells that §4.5 does not name: ADJ-OPP at $10^6$; IND and BLK at $10^4$ and $10^5$; $n$ from 100 to 800 at $10^4$; a conditional $n=1000$ cell at $10^6$ (`EXPERIMENT_PLAN.md` l.110–114, `DECISIONS.md` H-1). All have unit variances, $\sigma_*=1$ and $b_{\max}\le1$, so $c_{\max}\le1/t_{n,p}\le7.98$ whatever the design and whatever $\varphi\le1$.
- *Problem 3.* §0 quotes S1 and $p=10^6$ and omits S2.
- *Fix.* Add the two lines above to "Part (a) is not reached either", and add S2 to §0 ("at least 36 in S2 before $\varphi$").

**CF-5. §2.3, §4.2, §6: the proposal predates the verification; carry the verifier's corrections into the text.** [minor]
- Item 14: the sentence is in §2.2.3, not §2.2.2; Corollary 2 needs $t_n\to\infty$, $s_n=o(t_n^2e_n^{-4})$ and the incoherent-design condition, so it is stronger in rate than a fixed $C_\beta$ and should not sit under "sufficient conditions of the same form" without that note.
- Item 18: Theorem 1 states the constant $2-\delta$ and needs $k\to\infty$, so it does not cover a fixed $s_0$. Drop it from §4.2, or say that it is outside A2.
- Item 12: the journal is *Statistica Sinica*. Item 1(d): Song and Liang's Condition 1 is "same type, not nested" with A4. Item 6: necessity is cited from item 7, never from Rossell.
- §2.3 L-07(b)(i), last sentence, "The rate is necessary for Gaussian designs": add the qualifiers that §4.2 already has (standard Gaussian design, support drawn at random, unspecified constant, and only the $\log p$ part).

**CF-6. §2.3 L-07(a), "Strength": the comparison with the sample-form items is by form, not by implication.** [minor]
- *Problem.* Items 4 and 5 are floors on the sample Gram matrix of a fixed design; ours is on the population correlation matrix. "Ours is implied by" is rigorous only against (4.5) of item 9. Against item 4 the set sizes are not compared either: theirs is $Ks^*$ with their $K$, ours is $s_0+j_0\le(2A+2)s_0+2$.
- *Fix.* Write: "same form as items 4 and 5 (a fixed floor on all sets up to a fixed multiple of the true size, assumed there directly for the sample matrix; our proof derives that sample floor, (F$_\lambda$), from A7′(a) and the design event); implied by item 9, (4.5)". Keep "strictly weaker" for the comparison with (4.5) only.

**CF-7. §2.3 L-04, L-05, L-07(a): "implied by a verified stronger condition" is the test; ask the judge to rule that it counts under rule 1, and write the Test cells that way.** [minor]
- *Checked.* (i) A4 from item 10: for centred isotropic $u$ with $\psi_2$ constant $\alpha$ and $x=m+Bu$, $w^\top\zeta$ is a linear form of $u$ whose $\psi_2$ norm is at most $\alpha$ times its standard deviation, and item 11 gives the inequality of A4 with $L=\max\{1,\sqrt2C\alpha\}$. (ii) A5 and A7′(a) from (4.5): $u^\top\operatorname{Corr}u\ge\rho_*\|D^{-1}u\|^2\ge(\rho_*/\rho^*)\|u\|^2$. Both hold at every $n$ and for every window, so the "for every fixed $c$" form of the rows is covered.
- *Problem.* Centring is needed in (i) and is not part of Rudelson and Zhou's definition (verifier, item 10). Without it the variance of the form can be much smaller than $\|B^\top w\|^2$ and the implication fails.
- *Fix.* Keep "for centred rows" wherever the implication is stated, and record the Test cells as "implied by …, derivation in §2.3", not as "match".

**CF-8. §2.3 L-05: add the comparison with Song and Liang's own condition, and repair one sentence.** [minor]
- The verifier found (item 1(e)) that Song and Liang's identifiability Condition 3, p. 955, has the sufficient form of a **population** smallest-eigenvalue floor on sets of $\bar r_n+1$ predictors that stays above $\bar r_n\epsilon_n^2$. That is above $c_\psi/n$ and on larger sets, so A5 is weaker than what the reference paper assumes. Add it as a supporting item: it is the comparison a reader of a one-to-one paper looks for.
- "A5's rate $c_\psi/n$ is below $c/\log n$ and $\succ\log p/n$ of the first two" does not parse. Suggested: "A5's floor $c_\psi/n$ is below the floors of the first two items, $c/\log n$ and a sequence $\succ\log p/n$."

**CF-9. §1.2, §1.3, §1.5: three edits to the locked text are not listed as proposals.** [minor]
- *Problem.* §1.5 says that everything else is unchanged, but:
  1. (b) adds "for every data set" to the PIP inequality. On an excluded data set §1.1 defines no posterior, so the phrase is not true as written. [PF] Step 4 proves it "for every data set in the domain".
  2. (a) replaces "(vacuous if $J_n=\emptyset$)" by "the inclusion event has posterior probability one and there is nothing to prove". Excluded data sets still count as failures, so the claim that their probability is at most $\varepsilon$ remains, and it uses A4 through $\mathcal A_n$.
  3. Corollary 1 moves the parenthetical of [LS] into the statement ($C_\beta:=C_{\rm sel}+1$, $n^*$).
  Also §0 announces two proposals and §1.5 lists three.
- *Why it matters.* Phase 2 freezes the statement exactly as approved.
- *Fix.* (1) "for every data set with a non-constant response and at least two non-constant predictors". (2) "If $J_n=\emptyset$, the inclusion event has posterior probability one on every such data set." (3) List these and the Corollary 1 wording under one extra line of §1.5 (wording, no content), and make §0 say three.

**CF-10. §1.1 "Posterior" (Δ0) and O-5.** [minor]
- Δ0 agrees with `L-SCORE.md`: $K=\min(p_{\rm ret},\lfloor n/2\rfloor)$, $w(k)=\tfrac12/\binom{2p_{\rm ret}-1}{k}$, the prior on $\beta_S$, IG$(0.01,0.01)$, the $n$-dimensional working likelihood. Two additions would stop a reader from "correcting" it: `L-SCORE.md` assumes $n\ge3$, and its (2)(c) records that the shape is $a_0+n/2$ because the centred response is treated as $n$-dimensional. One clause each.
- O-5: I agree that the posterior is a definition and needs no credibility test. If the judge wants symmetry with Theorem 4's rows, one row "Posterior (definition), Fundamental by construction" costs nothing. Either choice leaves the rulings on L-01 … L-07 unchanged.

**CF-11. §1.2 Δ2 box and §1.4 notes 3, 5.** [minor]
- *Checked.* The expectation bound is [PF] Step 6 with the loss set to 1 off the domain; $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_Er_n$ follows from Markov at level $\tfrac12$ and `L-POST.md` 2; the rule "$\mathrm{PIP}_j>q$" in note 5 follows from `L-POST.md` 1 on $\{1-\Pi(S_0\mid D_n)<\min(q,1-q)\}$. Dependence of $C_E$, $n_E$ as stated.
- *Problem.* "holds with the explicit constant $K_\varepsilon=C_E/\varepsilon$": $C_E=C^\circ+1$ and $C^\circ$ is an existence constant of Prop. ER ([PF] T-14). Write "with $K_\varepsilon=C_E/\varepsilon$".
- *Recommendation on O-1.* Adopt Δ2. It adds no assumption and the step is already council-passed.

**CF-12. `CITE_VERIFY.md`, sources read: for several core items the numbers are those of the arXiv version.** [minor]
- Items 4 (core for L-07(a), (b)), 10 and 11 (core for L-04) and 15 (core for L-06) were read in arXiv or author-draft versions; the verifier says the journal or print numbering may differ. Item 16 was read from a third-party posting of the publisher's file (provenance noted for the owner); L-02 does not depend on it, since items 1 and 3 suffice.
- *Fix.* Record in the ledger Evidence cell which version each number belongs to, and let the paper cite that version by number or re-check the numbering against the journal text. No route changes.

**CF-13. §1.4 note 4 and §4.5 "Reading": the $\sqrt2$ side.** [minor]
- *Problem 1.* Note 4 travels with the statement and cites a paper lemma "fixed in `PROOFS_FIXES_R2.md` G2, G5" with no check record. For phase 2 every such item needs one. The record exists (`Dept/proofs_fix/COUNCIL_R1`, `COUNCIL_R2`: `lem:B-aux-below` passed); cite it, or mark note 4 as a remark outside the theorem.
- *Problem 2.* "just above the necessary side $\sqrt2$" compares S1 cells ($p\ge n$) with a constant proved in one example, $p=2$ with independent predictors. Write "above $\sqrt2$, the value below which failure is proved in the two-predictor example of note 4".
