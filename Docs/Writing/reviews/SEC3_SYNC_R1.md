# SEC3_SYNC_R1: Section 3 sync, feedback round 1

**Scope.** This round reviewed Section 3 (`sections/03_theory.tex`) of `paper_smcbvs` after the sync to LOCK v1.0.1
(`origin/dept/theory` f47c99eb). The review also covered the knock-on edits in `02_simulations.tex`, `macros.tex` and
`preamble.tex`.

**Reviewers.** There were two fresh reviewers, and neither scored nor edited:
- Fable 5.2 (high), tagged `F` below;
- Astra 6.2 (high), tagged `A` below.

Both received the same brief. The Task Lead (Opus 5.5) wrote all changes.

**Outcome.**
- 54 items were received: 21 from Astra and 33 from Fable. Items within one reviewer are counted as listed.
- 45 were adopted, 5 partially adopted and 4 declined. Each partial item is listed with the part declined.
- No declined item changes a formal statement.
- Three declined parts touch citations: F-30 (Johnson & Rossell; the current audited claim is kept), F-19 (no new
  unaudited citation added) and the Prop. NEC part of F-13.
- The only change inside a formal environment moves the A7′(a) set-size parentheticals into the statement, as the lock
  words it. They were previously in "In words".

The two reviewers agree that every assumption, theorem, corollary and remark matches LOCK v1.0.1.

## Astra

| # | Sev. | Item | Action |
|---|---|---|---|
| A-1 | blocking | A1 "use": the exact χ² claim reads as applying to the standardised score of Section 1, where $y^\top y=n-1$ | **Adopted.** The χ² law is now stated for the raw residual sum of squares given the design, divided by $\sigma_*^2$, with degrees of freedom equal to the rank. Gaussianity is credited to A1 and rank control to the design assumptions. |
| A-2 | blocking | A8 counterexample: unit variance alone does not give KL $=1/(2n)$ | **Adopted.** Independent $N(0,1)$ errors under both null and alternative, the same predictor law, and $E x_1^2=1$. |
| A-3 | should | Cap comparison extended to fixed $p$; C129/C302 cover a cap of order $n$ | **Adopted.** Restricted to $p\ge n/2$, where $K=\lfloor n/2\rfloor$. |
| A-4 | should | Rossell & Rubio "slower rates" is ambiguous; C434 says consistency at the same rates | **Adopted.** The C434 corrected form is used: Bayes factors remain consistent for the true model under a misspecified error law with a correct mean. The rate phrase from W8 is dropped. Note for Theory: W8 ("slower rates") and C434 ("same asymptotic rates") disagree. |
| A-5 | should | A3 "covers any realistic study" is a universal claim about a sequence condition | **Adopted.** The claim is dropped. The $n^5$ / $3\times10^{13}$ illustration is kept, as required. |
| A-6 | should | A5 "residual variance given the others" suggests conditional variance | **Adopted.** Now "after linear regression on the others". |
| A-7 | should | A6 "mild … with genuine noise" is too broad | **Adopted.** Now led by "the price of a fixed prior on the standardised scale". Diverging signal-to-noise ratio is said to be excluded; $\sigma_*\to0$ is still allowed. |
| A-8 | should | Section 2's sentence about the floor of A7′ conflates it with a conditional variance and ranks floors that were not evaluated | **Adopted.** The Section 2 sentence is rewritten: the theory does not settle the block case, a small floor asks for larger effects, and because the constant is not sharp no claim is made that the condition holds or fails. No Section 2 number changed. |
| A-9 | should | A7′ "use": "fixes the rank of deletions" and "absorbs rivals" are proof jargon | **Adopted.** Rewritten in plain words, tied to the two-predictor example. |
| A-10 | should | A9′: predictability of one omitted predictor need not move coefficients; intercept omitted; "truncated moment" unexplained | **Partly adopted.** The precise tests are given ($\gamma_j\ne0$ moves coefficient $j$; $\tau^2>0$ raises the variance), and $\alpha_{\mathcal C}=\alpha^*+\alpha_O$ is added. **Declined:** "the truncated moment" stays, because it is the locked wording of A9′'s use. |
| A-11 | should | The closing list excludes the empty model, though Thm M(iii) covers empty pseudo-true support; the opening "any response law" is unqualified | **Adopted.** The exclusion is restricted to Thm S and Cor M1(ii). The opening now says "any fixed response law with finite second moments". |
| A-12 | nit | A2 "use": counting models gives no lower bound on one model's mass | **Adopted.** Tied to the beta-binomial prior and A3. |
| A-13 | nit | A4 "tails no heavier than a Gaussian" reads as a pointwise tail comparison | **Adopted.** Now "a Gaussian-type exponential moment bound at its own standard deviation". |
| A-14 | nit | A8: the scale of the $O(\log\log n)$ fit gain is not stated | **Adopted.** Now "raises the log marginal likelihood through the fit". |
| A-15 | nit | A10: separator size should stay bounded; the discussion is too long | **Adopted.** "Of bounded size as $\mathcal C$ grows" is added, and the caveats are trimmed. |
| A-16 | nit | Drop the paragraph announcing the structure | **Partly adopted.** Cut to one line, which some readers need to parse the headings. |
| A-17 | nit | Shorten the repeated list of conclusions after Cor 3.7 | **Adopted.** The Cor M1 reading is shortened, with the E1 wording and the locked qualifiers kept. |
| A-18 | nit | "The target is a property of $S_0^{\mathcal C}$" is circular | **Adopted.** Removed. |
| A-19 | nit | Table: HPM=MPM needs its probability limit | **Adopted.** Now $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$. |
| A-20 | nit | The abstract is a placeholder, so there is nothing to reconcile | **Declined (no action).** The abstract is outside this task. |
| A-21 | nit | Section 1 "$p$ always denotes" retained predictors conflicts with Section 3's raw $p$ | **Adopted.** "Always" is dropped and a forward note added (`01_model.tex`). |

## Fable

| # | Sev. | Item | Action |
|---|---|---|---|
| F-1 | should | "Part (a) keeps the form of their Theorem 3" overstates; SL Thm 3 is an exponential bound (C068/C403) | **Adopted.** Part (a) is now described as weaker in form: a rate in probability, with a floor anchored at all of $S_0$. It is joint over strong predictors, and "no lower bound on the other effects" refers to effect sizes. The table row is clarified to match. |
| F-2 | should | `02_simulations.tex` sentence implies A7′ is checked elsewhere | **Adopted.** Same rewrite as A-8. |
| F-3 | should | Threshold bookkeeping is too long, and Remark 3.4 carries Thm D and $s_0=0$ material | **Partly adopted.** The $n_0(M)$ text for Thm D is moved out of the remark into a short paragraph after Thm D. **Declined:** $C_q$, $n_{C_q+1}$, $n_\beta$ and the $O_P$ meaning stay in the main text, because they are locked Remark content (Thm S note). |
| F-4 | should | Disclaimers written for an internal reviewer | **Partly adopted.** Removed: "the assumption only names $C_\beta$", "the two windows … are not merged", "nothing more is claimed", and the A9′ bookkeeping sentences. **Declined:** the locked qualifiers in the Cor M1 reading and the data-split remark stay (POLICIES §4: qualifiers are carried downstream). The latter is rephrased as "we state this as a remark, not as part of the corollary". |
| F-5 | should | Repetition around Cor 3.7 | **Adopted.** The reading is shortened, the early stand-in/cancellation sentence is dropped, and $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ is no longer repeated in the target paragraph. |
| F-6 | should | No motivation for restricting to candidate sets | **Adopted.** One opening sentence: unmeasured predictors, or a panel chosen in advance. |
| F-7 | should | "When the working model is wrong" and "the misspecification it allows is real" are defensive; the summary omits the floor | **Adopted.** Cor 3.7 is called an omitted-predictor result. A9′ now "trades a wrong full model for a change of target". The summary mentions the small-group floor. |
| F-8 | should | The SL p. 951 remark next to the $2^{-k}$ tail suggests it licenses our cap (C132) | **Adopted.** Presented as an analogy: "in the same spirit, our proof handles the large cap directly". |
| F-9 | should | Section 1 "$p$ always denotes" | **Adopted.** Same edit as A-21. |
| F-10 | c | A2 "use" needs A3 | **Adopted.** Same edit as A-12. |
| F-11 | c | A3 "fair" consists of assertions | **Adopted.** It now says what the condition buys (one fixed untuned prior, one rate) and that $A$ enters the constants and the threshold. |
| F-12 | c | A4 also excludes bounded predictors with vanishing variance (rare binary); it is not weaker than SL's condition | **Adopted.** "The two conditions differ, and neither is weaker." The examples are moved to "fair". |
| F-13 | c | A5: say what fails without it; use Prop. NEC | **Partly adopted.** A direct argument is added: a zero eigenvalue contributes a factor one, so a duplicate column enters at no Occam cost. **Declined:** citing Prop. NEC, which is a fixed-design sharpness lemma and not a paper statement in the lock. |
| F-14 | c | A5 "close to" | **Adopted.** Now "within a constant factor of". |
| F-15 | c | A6 "fair" | **Adopted.** Same edit as A-7. |
| F-16 | c | A7′: is a fixed $\varphi$ needed or only sufficient? | **Adopted.** "The example rules out a floor of order $1/n$; we do not claim that a fixed floor is necessary." |
| F-17 | c | A7′: where $(2A+1)$ comes from | **Declined.** It is a proof constant and belongs in the supplement. |
| F-18 | c | A7′ "use" is jargon; χ² laws credited to A4–A5 there but to A1 at l.98 | **Adopted.** Same edit as A-9. χ² is credited to A1, and A4–A5 give full rank. |
| F-19 | c | A8: add a sentence placing the result against classical fixed-$p$ misspecification results | **Declined.** It would need a new citation outside CITE-AUDIT. |
| F-20 | c | A9′: give one concrete excluded case | **Adopted.** A binary left-out predictor independent of the candidates leaves a mixture residual. |
| F-21 | c | A9′ "use" lists proof devices without meaning, and l.487–488 is bookkeeping | **Adopted.** The bookkeeping is removed. The locked list of three devices is kept. |
| F-22 | c | A10 too dense | **Adopted.** Same edit as A-15. |
| F-23 | nit | l.41 "of the method as coded" | **Adopted.** Removed. |
| F-24 | nit | The no-constant-column claim needs A3+A4, not A4+A5 | **Adopted.** Changed at both places. |
| F-25 | nit | The quantifier-order sentence belongs in a remark | **Adopted (variant).** It is now a short paragraph after Thm D, together with $n_0(M)$, rather than a new remark. |
| F-26 | nit | "No posterior" should be "no procedure" | **Adopted.** Now "No method". |
| F-27 | nit | A7′(a) set-size parentheticals belong in the statement, as in the lock | **Adopted.** Moved into A7′(a), in the lock's wording. |
| F-28 | nit | A proof sketch sits inside the Cor S1 "In words" | **Adopted.** It is now its own paragraph. |
| F-29 | nit | Wainwright sentence | Already fixed in the earlier pass ("for Gaussian designs"); no action. Counted as adopted. |
| F-30 | nit | Johnson & Rossell also impose an eigenvalue ceiling | **Declined.** The current claim (a fixed floor; C193 SUPPORTED) is correct as stated, and the ceiling is not the text of any audit row. |
| F-31 | nit | Extended-BIC match holds only at $\gamma=1$ | **Adopted.** Now "extended BIC with $\gamma=1$" (C033/C408). |
| F-32 | nit | Inheritance: A7′(a) is not inherited because its anchor changes | **Adopted.** |
| F-33 | nit | "Three short paragraphs" is not true of A7′/A9′/A10; Table 5 floats to p. 29; "Section 2 of SL" collides with our Section 2 | **Adopted.** The announcement is cut to one line, the table is moved to the start of the section (it is now on p. 20, cited on p. 19), and the caption reads "Results of Song and Liang (2015), main text and supplement". |

## Checks after revision

- **Statements.** Every assumption, theorem, corollary and remark environment was diffed against the pre-round file.
  - Only two environments changed.
  - In A7′(a), the parentheticals the lock includes were moved into the statement.
  - In Remark (Thresholds), the Thm D $n_0(M)$ sentence was moved out, unchanged, to the text after Thm D.
  - Both changes were rechecked against f47c99eb.
- **Lock.** `git fetch` shows `origin/dept/theory` at 50a2ac5b. `LOCKED_STATEMENTS.md` and `cite_audit/` are unchanged
  since f47c99eb.
- **Build and hygiene.**
  - `latexmk -C && latexmk -pdf main` exits 0, with 0 warnings, 0 bad boxes and 0 undefined or duplicate references.
  - BibTeX `warning$ -- 0`.
  - DOIs are in the text font: there is no typewriter font in the PDF.
  - "ultra" appears only in two verbatim bibliography titles.
  - There are no S1/S2 or simulation mentions in Section 3.
  - There are no paths, usernames or emails in the sources or the PDF.
