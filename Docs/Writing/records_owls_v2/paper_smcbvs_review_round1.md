# PAPER-DRAFT — Round 1 post-compile review (consolidated)

- **Date:** 2026-11-28
- **Object:** `Docs/Writing/paper_smcbvs/` in the WRITING worktree (`main.pdf`, 40 pp.; `main.tex`, `preamble.tex`, `macros.tex`, `refs.bib`, `sections/01–04`, `figures/`)
- **Reviewers (fresh, independent, read-only, one session):**
  - **[Fable]**: Claude Fable 5.2, high effort (claudeAgent_personal). Raw review: `.rc_tmp/review_r1_fable/review_fable.md`
  - **[Astra]**: GPT-6.2 Astra, high effort (codex). Raw review: `.rc_tmp/review_r1_astra/review_astra.md`
- **Format:** feedback only, with no scores, ratings or pass/fail grades. Line pointers are `file:line` in the paper folder; page, table and figure numbers refer to the compiled PDF.
- **Consolidated by:** the PAPER-DRAFT Review Task Lead (Opus 5.5). Both raw reviews are reproduced verbatim in Appendices A and B, so nothing is lost in the merge.

Tags: **[Both]** = both reviewers raised it independently. **[Fable]** or **[Astra]** = one reviewer only. **⚠ DISAGREE** = the reviewers conflict, with a lead note on how to resolve it.

---

## 0. Where the reviewers disagree or diverge (route these first)

| # | Topic | [Fable] | [Astra] | Lead note |
|---|---|---|---|---|
| D1 | Title, "high-dimensional" | Keep it only with a stated cost formula and practical range, otherwise drop it. Title should name the block-exact start law. | Keep "high-dimensional" (p = 5,000; p/n = 20; polynomial-dimension theory). Add the contribution: "Block-initialized sequential Monte Carlo for Bayesian variable selection in high-dimensional linear regression". | Both want the block idea in the title; they differ only on whether "high-dimensional" needs a cost statement to back it. If Lead 1 adds the cost paragraph (Fable 2.H4), both positions are satisfied. |
| D2 | Theorem 3.3(b): support bound of 2s | Accepts the bound. Says A2 for the candidate problem holds with 2s and asks only that the dependence of constants on 2s be stated. | **The bound does not follow.** 3.3(b) assumes A1 + A9, and A9 imports only A3–A6. Nothing bounds the support of the retained β*_C. Fix: add A2 (sparsity) for the original problem, or bound the candidate support directly. | **Lead check: Astra is right on the text as written.** At `03_theory.tex:268–272`, A9 imports `a:th-dim`–`a:th-bs` (A3–A6), and A2 (`a:th-sparse`, line 75) is not among them; Theorem 3.3(b) cites only A1 and A9 (line 290). Fable's reading silently assumes A2. Route to Lead 3 as a substantive fix. |
| D3 | Headline precision metric in S2 | Lead with **pooled precision (convention iv)**, which is always defined, needs no empty-share caveat and matches Song & Liang. Move conditional precision and empty share to the supplement. | Keep **conditional precision**, put the cost beside the benefit in the main text (ν = 2.07 example: 220/600 vs 412/600 nonempty; .869 vs .821 conditional; .319 vs .564 with empty = 0). Add nonempty counts and stratified SEs. | A real editorial choice for Lead 2 and the owner. Both agree the main text must say that the SMC-BVS vs ASI ordering flips under convention (iii). |
| D4 | Mentions of the sampler in Section 3 | "Keep it once, in the introduction" (`03:22–23`); the mention at `03:315` can go. Calls it a scope note, not a violation. | "One sentence identifying the exact posterior at the outset suffices"; drop the closing finite-run reference. | Effectively the same: keep one opening sentence, cut `03:313–316`. |
| D5 | Theorem 3.3(a) superset statement Π(S ⊇ S0^C) → 1 | Flags it as **screening under another name**, which the header says was pruned. Owner should decide. | Not raised. | Owner-scope decision (screening excluded). Route to Lead 3 and escalate to the owner. |
| D6 | How precision/recall map to Song & Liang's error rates | "Their rates are pooled ratios, i.e., convention (iv), not per-data-set means. Verify." | Not raised; says the definitions and alternative conventions are clear. | Needs a pin-check against Song & Liang (2015) before Lead 2 rewrites `02:73–74`. |
| D7 | Bibliography | Several entry defects: missing initial for "Tibshirani, R., & Tibshirani, R."; "Griffin, J." vs "Griffin, J. E."; article number; APA 6 cities; DOI font; missing citations. | Spot-checked Song & Liang (year, volume, pages, DOI) against the publisher: correct. Flags the APA 6 cities and the article number. | Complementary, not conflicting. Do the union. |

---

## 1. Overall & Cross-Section Cohesion (→ Writing Manager and all Leads)

### High-Impact / Substantive

1. **[Both] The evidence does not test the stated contribution (the sampler).** `01_model.tex:13–16` says the model and priors are standard and the sampler is new. Section 2 compares six complete procedures that use **different priors**, and itself attributes most misses to the posterior (37/41 in S1; 11,253/11,394 in S2). So it shows the prior is conservative; it does not show the sampler is accurate or that the block start helps.
   - [Fable] Add a sampler-accuracy study on the paper's own posterior: (i) small problems with enumeration and the sampler forced on, reporting PIP error, log Z error and lower-limit coverage; (ii) a long reference MCMC on S1-size problems; (iii) an ablation replacing the block start law with the prior.
   - [Astra] Run the block start vs prior start on the **same target** with an enumerated reference where feasible. Compare PIP error near ½, log-evidence error and cost at matched budgets. Until then, describe S1/S2 as comparisons of complete selection procedures (`02_simulations.tex:41–61`).
2. **[Both] The bibliography is split by about 15 pages of supplement floats.** The References start on p. 24 under "S1.2 Design S2" and resume on pp. 39–40 after Tables S9–S23 and Figure S1. Cause: `[p]` floats deferred past `\bibliography` (`main.tex:25–33`). Fix: place the bibliography before the supplement, or `\clearpage` / flush floats before it. Keep the S2 heading with Table S9 (`04_sim_supplement.tex:54–65`). [Astra] calls this the largest layout defect in the PDF; `main.log` gives no warning that would catch it.
3. **[Both] Title** (see D1). [Fable] The title is generic and close to Schäfer & Chopin's; the theory needs p ≤ n^A, narrower than Song & Liang's exponential growth; no cost formula is given. [Astra] Proposes "Block-initialized sequential Monte Carlo for Bayesian variable selection in high-dimensional linear regression".
4. **[Both] Missing framing: there is no introduction, and the distinction from prior work is not made.**
   - [Astra] The abstract and opening must explain, before the regression algebra, how this differs from split-and-merge: the blocks supply the starting law, and the bridge restores the full posterior over the capped model space. Cite the closest binary-space SMC and block-diagonal work there.
   - [Fable] The paper opens at "1 Model and method" with no introduction, discussion or data example. "SMC-BVS" is first used undefined at `01_model.tex:13`. Song & Liang has all of these. Add an introduction (problem, why SMC here, three contributions, honest limits), a short discussion and one real-data analysis.
5. **[Fable] The closest prior work gets one clause** (`01_model.tex:124–125`, Schäfer & Chopin 2013). Uncited but already in `refs.bib`: Shi & Dunson (2011), Duan (2019), Youssfi & Chopin (2025), Zanella & Roberts (2019), Papaspiliopoulos & Rossell (2017; block-diagonal exact computation, the nearest relative of the block start), Castillo et al. (2015), Rossell (2022), Shang & Clayton (2011). Add a related-work passage with a one-sentence difference for each, and at least one SMC or tempering competitor in Section 2.
6. **[Fable] Symbols collide across sections** (full table in Appendix A, item 1.H5): Δ, ν, ρ, ω, y/X raw vs standardised, N, m, D, C, Z, k, T, e. Other issues:
   - Section 3 uses mixed posterior notation (π(S0|y), Π(·|D_n), π(S0^C|D_n^C), Π(S⊇S0^C|D_n^C)) and both P and P* for one law (`03:141,223,296`).
   - Table 5 says "MAP model" where the text says "highest posterior model".
   - `macros.tex` defines θ* and θ*_min, which no section uses.
   - The Occam factor is ½ log n (`01:114`) vs (d/2) log(n+1) (3.3); the prior penalty is "about log(2p)" (`01:114`) vs "about log(2p/s0)" (`03:59`).
   - Fix: rename in Section 3 (R_n(S), λ_n, P_x, null set A with a = |A|); write X^r in Section 2; use one posterior notation; add a notation table.
   - [Astra, complementary] Give the original-scale residual variance its own symbol (σ² is currently reused before and after rescaling), state the fitted intercept, and say once that conditioning on y suppresses X (`01_model.tex:35–46, 249–263`; `03_theory.tex:38–44`). [Astra] The hats on HPM/MPM are informative; keep them. [Fable] agrees Ŝ, MPM and HPM are used consistently.
7. **[Fable] The design names S1/S2 collide with the supplement prefix S** ("S1.2 Design S2", "Table S2: Design S1", pp. 19–39). Rename the designs (Design A/B, or descriptive names) or renumber the supplement.
8. **[Fable] Section 3 mirrors one paper.** Song & Liang (2015) is cited 20 times in `03_theory.tex`; almost every assumption is introduced as "condition (k) of Song & Liang"; Table 5 maps theorem to theorem. This is the template-copy pattern the brief warns against. Cite Castillo, Schmidt-Hieber & van der Vaart (2015), Rossell (2022), Shang & Clayton (2011), and Rossell & Rubio (2018, JASA; not in `refs.bib`) for misspecified selection. State each result on its own terms; keep one comparison paragraph and Table 5.
9. **[Fable] Sections do not connect.** The S2 block-support failure is where the Section 3 selection margin fails; Section 2 may say so (Section 3 must not). The evidence, lower limit, list quantities and diagnostics take about a page of Section 1 (`01:265–299`) and are never evaluated in Section 2. Evaluate them or cut them to a few lines.

### Polish / Minor

- **Bibliography [Both/union]:**
  - "Tibshirani, R., & Tibshirani, R." (Hastie et al. 2020) needs Ryan J.'s initial [Fable].
  - "Griffin, J." vs "Griffin, J. E." [Fable].
  - Liang et al. article number prints as a page ("32(5), 84"); APA 7 wants "Article 84" [Both].
  - Publisher cities ("New York: Springer", in the Zellner chapter and the Del Moral book) are APA 6, but `preamble.tex:40–45` sets APA 7 [Both].
  - DOIs print in typewriter face; use `\urlstyle{same}` [Fable].
  - Song & Liang year, volume, pages and DOI match the publisher [Astra spot-check]. BibTeX is clean (30 entries).
- **Missing citations [Fable]:** Zellner–Siow and MC3 (`02:49`); extended BIC should cite Chen & Chen (2008), not "Song & Liang Sec. 2.1" (`03:189`); Beta(1,p)-type priors should cite Castillo & van der Vaart; R and package versions are absent.
- **Pin-cites [Fable]:** "Sec. 4.1" (Section 2), "Section 2.1" and "p. 951" (Section 3). `refs.bib:14–15` warns that page numbers came from arXiv versions. Verify p. 951 against the journal version.
- **Internal identifiers printed in the PDF [Fable]:** draft-status lines show "delivered thm:dist; registry row 2.1", "thm:post-random", "thm:omitted" (`03:145, 225–227, 299–302`).
- **Tone [Both]:** the prose is plain, without em-dash sprawl or tics [Fable]. Cut unsupported verdicts: "The gap is real", "The comparison is decided at ν ≥ 3.52", "diagnostics were quiet", "Design S2 is cheap" (`02:112–119, 139–142, 172–175, 216–222`); replace each with the number (paired difference, warning count, runtime quantile) [Both]. [Astra] Verdicts and repeated roadmaps weigh on the prose more than punctuation does. [Fable] All four sections open with "This section …". Section 3 sells unproved results ("It gives more than both", "A7 itself is sharper", "close to minimal", "These are the properties a method needs"). "which they note is hardly satisfied" reads as a dig.
- **Voice [Fable]:** "the method", "SMC-BVS", "our posterior" and "we" alternate without pattern; pick one.

---

## 2. Section 1 — Model & Sampler (`sections/01_model.tex`) (→ Lead 1)

### High-Impact / Substantive

1. **[Both] Say what Z is the evidence of.** After centring, y lies in an (n−1)-dimensional subspace, but (1.4) uses an n-dimensional Gaussian working likelihood, so the exponent is a0 + n/2 rather than a0 + (n−1)/2 as integrating out the intercept would give. Scaling by s_y makes the IG(0.01, 0.01) prior data-dependent [Fable]. This is harmless for selection, but log Z is reported with a confidence limit and cannot be compared with evidence from other software (`01:35–59, 85–105`; Fable `42–46, 55–59, 96–99`).
   - Fix: identify Z as the normalizer of the standardised working model (two sentences) [Both].
   - If evidence for the raw sampling model is intended, derive the intercept and scale treatment [Astra].
   - State the input convention for zero response variance [Astra].
2. **[Both] Blocks and start-law recursion need an executable definition** (`01:133–146`).
   - Complete linkage gives a hierarchy; specify the cut or merge rule that enforces the cap B, the correlation-tie ordering and the label ordering [Both].
   - Print the recursion: a_k(s) = Σ_{U⊆C_k, |U|=s} h_k(U); convolve over blocks; weight by w(s); sample backwards; max-product for the mode, with a tie rule [Both].
   - [Fable] "The same recursion gives the mode" is not literally true.
3. **[Both] Calibration cannot be reimplemented; write it as pseudocode or an algorithm float** (`01:185–200`, Table 1).
   - What does "ESS computed exactly on a candidate set" mean: equal mass, or restricted current-temperature mass? The two give different grids [Both].
   - How is the grid built from the pilot temperatures, and what role do they play [Fable]?
   - "20p best models by γ0 and by F": 20p each or in total? Merge and dedup rule? Is this the same set as the 40p+1 returned list [Both]?
   - Size of the four diagnostic islands (N^c?) [Fable].
   - "Stops changing": what equality tolerance [Both]?
   - Terminal and forced-step rules; what are "forced minimum step", "failed grid", "unconverged grid" [Both]?
   - Order of diagnostic runs and searches before escalation; what counts as an unsuccessful rebuild; which grid survives escalation [Astra].
   - The local searches appear among calibration warnings but are introduced only "after the islands" (`01:210`) [Fable].
   - [Astra] These choices drive the final particle budget and the runtime tail. [Fable] Use one algorithm float for calibration and one for the final run.
4. **[Both] Unbiasedness and the Markov lower limit under resource stopping** (`01:199–219, 265–290`; Fable `205–208, 281–286`).
   - Unbiasedness holds for the uninterrupted run with a frozen, independently calibrated grid. Conditioning on finishing before a deadline changes the sampling law [Both].
   - Distinguish: the hypothetical uninterrupted estimator; the probability of issuing an erroneous limit per attempted run; and coverage conditional on issue, which needs a separate argument [Astra].
   - The 95% is over the sampler's random numbers given the data and grid, not statistical uncertainty [Fable].
   - The Markov limit equals the estimate minus log 20 ≈ 3.0; say so [Fable].
   - The list bound holds pointwise; the max with that bound and the gap flag are reporting operations; describe them as such [Astra].
5. **[Both] Moves and local search are under-specified** (`01:168–183, 210–215, 259–263`).
   - Give the member and eligible-neighbour sampling probabilities and the reverse proposal ratio after symmetrization [Both].
   - Handle the cases: empty S, or j with no eligible pair (self-transition); infeasible neighbours at the cap K [Both].
   - The symmetrized neighbour sets may exceed B [Fable].
   - Local search: tie ordering among equally improving neighbours; whether the last permitted move gets a final scan before certification [Astra].
   - [Astra, positive] Keep the two search starts, their budgets and the local-max restriction of the certificate.
   - [Astra filed item 5 under Polish; Fable filed it under Substantive.]
6. **[Fable] No cost statement.** Each round does p inclusion updates per particle (rank-one updates); with N = max(2500, n, p), work per temperature grows at least like p² × model size². No operation count, memory count or typical T is given. Add one paragraph: cost per step, typical T, memory, and which part of the 8 GiB default binds. (This also supports the title; D1.)
7. **[Fable] Say why the MPM is reported and what the local searches are for.** The searches change only the stored best model, the list and the diagnostics, never the reported model. Give one sentence on each (`01:210–215, 256–263`). This ties into S2 §3 item 1 (mode criterion vs MPM).
8. **[Fable] Report the MPM's Monte Carlo error.** Four islands give a between-island SE per PIP at no cost. Where PIPs sit near ½ (block averages 0.39–0.61 in Section 2), the reported model is MC-noise dependent. Report SEs and flag predictors whose interval covers ½.
9. **[Fable] Justify the defaults** in Table 1 (2500, 512/2500, 0.90, 20p, 40p+1, 16, four islands, four rounds, ×4 escalation, 1000 ∨ ℓ_n²) and add a sensitivity table. "The user sets only a random seed" is strong when the base tier fails its own checks in 41% of S2 fits and 27% of S1 fits at p = 5000.

### Polish / Minor

- **[Astra] Ridge wording** (`01:75–99`): large diagonal Gram entries do not rule out small eigenvalues. Replace "it barely changes the prior otherwise" with "the ridge has little effect in directions whose Gram eigenvalues are large relative to one."
- **[Both] π = 3.14 in C_n** (`01:99`): [Astra] remove the gloss and use the space for the inverse-gamma scale convention; [Fable] rename the prior/posterior or write the constant differently.
- **[Fable] Outputs and diagnostics are over-long** (`01:265–299`):
  - List-renormalised PIPs and the median model are "reported beside" the particle estimates with no word on which to trust.
  - Tie tolerances (10⁻⁹) and duplicate-column thresholds (1 − 10⁻¹⁰) are software documentation.
  - The seven calibration warnings and four run-time flags overlap; replace them with a small warning × stage table and say what the user should do when a flag is set.
- **[Fable] Exact runs** (`01:288–290`): a "lower limit" log(0.05 Z) for a known Z is an output-format artefact. Drop it, or say it is kept only for uniform output.
- **[Fable]** Other items:
  - Move the Song & Liang sentence (`01:100–101`) out of the derivation between (1.9) and F.
  - The fall of the prior odds with p comes from Beta(1,p) as much as from random q (`01:71–73`; Scott & Berger default Beta(1,1)); cite the Beta(1,p^u) literature.
  - Expand the case for SMC over MCMC (`01:120–126`): evidence estimate, independent islands, a start that already knows the within-block structure.
  - Add one clause on why resampling is multinomial at every step (`01:164–165`).
  - Say whether memory and time checks can stop a run that already has estimates (`01:217–219`).
  - "Slab" is never defined (`01:100`, `03:116`).
  - Note that β and σ² draws are available from (1.8) given particles (Section 3 studies (S, β, σ²)).
  - Table 1 at the top of p. 5 cuts the schedule paragraph; consider placing it at the end of §1.3.

---

## 3. Section 2 + Supplement + Figures (`02_simulations.tex`, `04_sim_supplement.tex`, `figures/`) (→ Lead 2)

### High-Impact / Substantive

1. **[Both] "Search failure" vs "posterior preference" is a mode criterion applied to an MPM, so the attribution is overstated** (`02:117–120, 196–209`; `01:249–263`).
   - The classification compares log scores of Ŝ vs S0. That shows S0 is not the posterior **mode**. It cannot show that the exact **MPM** differs from S0, because PIPs depend on mass over all models. "A better search would not have found S0" is too strong [Both].
   - Affected claims: 37/41 strong-S1 misses; 3,988/3,992 block-support misses; 141 S2 "search failures" [Astra].
   - Define the term [Fable]. Restate as "S0 is not the posterior mode in …" [Fable] or "report the score ordering as observed" [Astra].
   - To diagnose MPM error, compare with exact PIPs where feasible, or independent high-budget PIP estimates with uncertainty at the ½ threshold [Astra].
   - The block-support count pools all ten ν levels and holds trivially at weak signal; give the ν = 6 count alone [Fable].
   - Pooled mean PIPs cannot show within-fit posterior dispersion [Astra].
2. **[Both] Block-support mechanism: nominal ν is not comparable across support types** (`02:196–209`).
   - [Astra] Fixing ν raises the noise variance as same-sign signal correlation grows; the adjacent-block explanation is plausible.
   - [Fable] Quantified: β'Σβ ≈ 41 vs 10 (ρ = 0.7, 10 adjacent), so the noise variance is about 4× higher at the same ν, while each member's conditional variance is about ⅓ of its marginal; the identifying signal per member is about a tenth of the spread case. This explains why all Bayesian methods fail together.
   - [Fable] "The failures come from the posterior, not from the search" reads as an excuse: the prior is part of SMC-BVS. Say BB(1,p) causes it, as the cost of its low false-positive rate. "These data sets" (ρ = 0.7, 22.5%) and "this case" (ρ > 0, 60/64) at `02:207–208` refer to different sets. Add one sentence linking to the Section 3 selection margin.
   - [Fable, positive] This is the best-argued paragraph in the section; it names the weakest case first and reports that the lasso wins (22.5% vs 0%).
3. **[Both] Conditional precision: put its cost beside its benefit** (`02:72–85, 156–160, 179–190`; Table 4; Table S21). See D3 for the headline-metric choice.
   - The definition is unambiguous; the algebra linking conventions is right [Both].
   - Main text must state that under (iii) (empty = 0) SMC-BVS falls below ASI at ν = 2.07 and 3.52: spread support .319 vs .564 and .616 vs .749; block support .724 vs .797 and .833 vs .863 [Both]. Worked example: SMC-BVS selected something in 220/600 fits vs ASI 412/600; conditional precision .869 vs .821 [Astra].
   - Conditional precision averages over different data sets (220 vs 412; SMC-BVS's are the easier ones). The paired both-nonempty differences (0.05–0.08; 0.04–0.16) are in no table and differ from the gaps a reader computes from Table 4 (up to 0.10, 0.20); explain why and add them to Table S21 [Fable]. Give the jointly nonempty denominators [Astra].
   - Table S5 (S1) needs nonempty counts or empty shares [Astra].
   - Table 4 conditional-precision SE: use a setting-stratified bootstrap or a ratio-estimator variance consistent with the fixed grid (`build_sim_outputs.R:232–239`) [Astra].
   - Letter clash: k is the number of nonempty selections, then "fewer than k = 20" (`02:84`), and k also indexes positions (`02:29`). Write "fewer than 20 non-empty selections" [Fable].
   - Song & Liang equivalence at `02:73–74` may be wrong (see D6) [Fable].
4. **[Both] Runtime tail and fairness of the reruns.**
   - [Fable] **Asymmetric scoring:** ten SMC-BVS first attempts hit the 24 h limit and were rerun and counted, while failed BAS fits are scored Ŝ = ∅ (`02:84–86` vs `02:139–140`). By Section 1's own rule (`01:217–219`) such a run reports nothing. The 18.0 h maximum is below the limit those attempts exceeded. State it plainly: how many, which settings, how rerun (seed, node, limit), and what Table 3 shows under the BAS rule; score both the same way or report both versions.
   - [Astra] Report the tail per submitted data set: retry rule, any change in allocation or seed, first-attempt completion rate, total time through completion. In S2, SMC-BVS's 90th percentile is better (14.7 vs 35.1 min) but its maximum is worse (1.87 vs 1.20 h); name the quantile instead of "the tail is longer".
   - [Astra, positive] The S1 median advantage, ASI's accuracy edge, the moderate-signal recall deficit and the correlated-block failure are all visible in the text.
5. **[Fable] The runtime comparison shows one competitor and pools over signal** (`02:133–142`, Tables 3, S8, S23).
   - (a) Only ASI appears in the main text. Table S8 has BAS, SuSiE, SCAD and the lasso at 0.01–3 min vs SMC-BVS at 2–3 h. At S1 SNR = 3, SuSiE matches ASI's 391/400 in under 0.3 min and BAS reaches 352 in under 0.5 min. S2 has no times for the other four methods although `numbers.tsv` has them (BAS median 0.1 min vs 4.0). "Design S2 is cheap" holds vs ASI only.
   - (b) "At p = 5000 the medians are 1.8 and 2.6 h" pools signal levels: SMC-BVS takes 5–7 min at SNR 0.5 and 137–183 min at SNR ≥ 2. Where recovery is possible, SMC-BVS is slower than ASI at (500, 5000) (183 vs 156; 164 vs 154) and faster at (1000, 5000).
   - (c) No explanation of why cost rises 20–40× with signal, or why n = 50 is 5× slower than n = 100 in S2.
   - (d) "Heterogeneous nodes" (`02:61`) confound wall times unless methods were randomised over nodes.
   - Fix: one main-text table of all six methods' median times; SMC-BVS vs ASI by SNR; a mechanism sentence (T, escalation); a node-allocation sentence.
6. **[Both] Use the paired design correctly and say where the S2 lead comes from.**
   - [Astra] The 16 S1 disagreements are about exact-recovery indicators; two methods can both miss with different models. In S2, SMC-BVS and ASI both finished on every data set, yet their paired test drops data sets where BAS failed. Compare the pair on all common fits and keep the six-completer analysis as a sensitivity check. Write "SMC-BVS succeeded and ASI missed" instead of "SMC-BVS alone". (Checks: 759 vs 773 of 800; ν = 6 total 523/1,200 match the ledger.)
   - [Fable] **The S2 headline is one grid level.** 523 of SMC-BVS's 606 S2 exact recoveries are at ν = 6. At ν = 3.52 it trails ASI (81 vs 95, p = 0.09); at ν = 2.07 it trails significantly (2 vs 8; 0 vs 6 discordant; p = 0.031), a result that appears only in the Table S22 caption. The text says it separates pooled cases, then closes on the pooled count with p < 0.001. Only 3 of 12 (support, n, ρ) settings differ significantly (`numbers.tsv`). At ν = 6 spread support, recall is equal (0.81); the whole gain is fewer false positives (0.14 vs 0.53). ASI used prior expected size 10 (its S1 setting) on s0 = 5 or 10, so the gain may be a prior effect. Fix: say SMC-BVS leads at the top of the grid and trails below; put ν = 2.07 in the text; drop "The comparison is decided at ν ≥ 3.52".
7. **[Fable] Small numerical errors in the S1 text.**
   - `02:127`: "one BAS fit in 1,600" should be **800** (SNR ≤ 1). [Astra] flags the same.
   - `02:115`: "about one data set in a hundred" should be 14 in 800 (≈ 1.75%).
   - `02:133`: "1.2 minutes" is the pooled median while Table 3 shows 1.4 and 1.2; say "pooled over n".
8. **[Fable] The comparison set is weak on the penalised side and off-label for some Bayesian methods.**
   - CV-tuned lasso and SCAD target prediction and over-select. The S2 source paper's methods (best subset, forward stepwise, relaxed lasso) are absent; add relaxed lasso or BIC/EBIC tuning, or say CV is not meant for support recovery. The lasso uses 1-SE and SCAD uses min.
   - "Each at the settings of its authors" (`02:42–43`) is inaccurate:
     - BAS iteration counts are this study's choice;
     - BAS-ZS runs at p = 1000, n = 50, outside its range (81 failures);
     - ASI's S1 settings are reused on S2;
     - SuSiE runs with L = 20 and is scored by the median model, while its authors report credible sets.
   - Song & Liang's own method is not compared.
   - State whether ASI's slab variance is σ²-scaled and whether ASI saw standardised data (S2 noise variance spans two orders of magnitude).
9. **[Fable] Escalation and warnings are listed, not interpreted** (`02:141–142, 221–222`).
   - 4,974/12,000 S2 fits (41%) and 212/800 S1 fits at p = 5000 escalated; 574 S2 fits raised run-time warnings; the per-setting median of min ESS/N is as low as 0.70 vs the 0.90 target. S1 diagnostics are nonetheless called "quiet".
   - Are warned fits less accurate? Which warning drives escalation? Why does the realised ESS fall below target?
   - Add an accuracy table by escalated/warned status and two sentences.
10. **[Both] The supplement's opening inventory overclaims** (`04_sim_supplement.tex:5–10`: "every setting … every measure").
    - S2 lacks per-setting FN, Hamming, F1 and wall time [Both]; S1 lacks model size and empty share [Fable].
    - F1 is defined but used only in Table S7; drop it if unused [Fable].
    - [Astra] The figure pipeline reads private absolute paths (`sim_data.R:19–35`), so the aggregate checks are not an independent regeneration from replicate records.
11. **[Astra] Narrow the SuSiE initialisation claim** (`02:211–214`). The higher objective in 31/40 oracle-assisted starts supports an initialisation problem in the two settings examined. Name them, and distinguish a better objective value from better support recovery.

### Polish / Minor

- **Tables, pooled entries [Both]:**
  - Table 4 mixes whole percentages (exact, empty) with proportions (precision, recall); a printed 0 can hide SuSiE's rare recoveries. Use counts out of 600 or one decimal, put units in headers, label conditional precision explicitly [Astra].
  - Bold the best entry per column or match method order to the text [Fable].
  - Table 3 mixes minutes and hours in one column; Tables 2 and 3 land a page after their text [Fable].
- **Redundancy [Fable]:** S1 exact recovery at SNR 2 and 3 appears in Figure 1 (top), Table 2 and Table S1; drop Table 2.
- **Figure 1 (p. 9) [Both]:** SMC-BVS, ASI and BAS overprint; black vs gold strong-signal points and intervals are hard to separate [Astra]; the lower row hides SMC-BVS at SNR ≥ 2 [Fable]. Use larger offsets, open markers or difference-from-SMC-BVS plots; the upper axis runs past 100% [Fable]; point readers to the paired counts [Astra].
- **Figure 2 (p. 11) and Figure S1 (p. 37) [Both]:**
  - The two intermediate strong signals share one marker per method, and "filled" does not describe plus or cross symbols. Use distinct markers or labels, keep the endpoint ring, enlarge the legend, and state that each path connects separate simulated settings [Astra].
  - The square-root axis is good, but curves below ν = 2.07 pile up at the origin (SuSiE vs SMC-BVS); add an inset or a log(1+x) axis. The shared "Recall" label sits between rows; tick labels 0 and 0.25 collide in the lower-right panel [Fable].
- **Supplement grids [Both]:**
  - S9–S20 are 12 pages at `\scriptsize`; putting n = 50 and n = 100 side by side would halve this; S15–S16 are mostly dashes [Fable].
  - Repeat the β type at each correlation block across 60 rows (Table S9, p. 25) [Astra]. The grids fit without clipping [Astra].
- **Design wording [Astra]:** describe S2 type 1 as having negligible active-predictor correlation when ρ > 0; distinguish the S1 coefficient multiplier from the S2 variance-ratio definition of signal strength (`02:16–33`).
- **Labels [Fable]:** "BAS (MC3)" / "Lasso (CV)" in tables vs "BAS" / "the lasso" in text; "bt" in the supplement; "beta-type 1/2" in text vs "spread/block support" in Table 4. Use descriptive names throughout.
- **[Fable] Billed CPU hours** (`02:79–80, 139–140`, Table 3, Table S23): a single-core job counts as two CPUs, so the figure is 2× wall time plus noise, and for SMC-BVS in S1 it rests on 300/400 fits. Remove it.
- **[Fable] Further items:**
  - The MD5 sentence (`02:35–36`) should be one clause or go to the supplement.
  - Wall time "including data generation" (`02:79`) inflates the fastest methods' times; quantify or exclude.
  - The ν ≤ 0.25 false-positive list omits SuSiE (0.04, at most 1), the only method matching SMC-BVS there (`02:166–170`).
  - "> 0.5" vs "> 1/2" (`02:58`).
  - State R and package versions and seeds.

---

## 4. Section 3 — Theory (`sections/03_theory.tex`) (→ Lead 3)

### High-Impact / Substantive

1. **[Both] Proved and unproved results must look different.**
   - The section opening (`03:17–23`), theorem headings, comparison prose (`03:229–235, 304–311`) and Table 5's "Difference" column claim general selection consistency and both misspecification results as improvements over Song & Liang. Only the trailing status notes (`03:145, 225–227, 299–302`) disclose that Theorem 3.2 is "target; proof path open" and Theorem 3.3(a,b) are "target".
   - [Fable] The `03:144` comment says those notes are "to be removed at submission"; once removed, nothing distinguishes proved from target.
   - No proof or proof sketch is in the paper or folder, so "proved and independently checked" (Theorem 3.1) cannot be assessed [Both].
   - Fix [Both]: state as theorems only what is proved:
     - Theorem 3.1;
     - the delivered selection special case (fixed effects, fixed eigenvalue floor);
     - the delivered jointly-Gaussian omitted-predictor case.
   - Label the general forms as conjectures everywhere, including Table 5. Remove comparative claims that rest on them. Add a proof supplement and short sketches.
2. **[Astra] Theorem 3.3(b) lacks a sparsity hypothesis for the retained true effects** (see D2; lead-verified).
   - A9 imports A3–A6 only, not A2. Counterexample: independent Gaussian predictors, many small nonzero retained coefficients and one independent omitted effect give γ = 0, yet the candidate support exceeds the cap, so the 2s bound fails.
   - Add A2 for the original problem, or bound the candidate support directly.
   - Define the pseudo-true vector as the unique sparse representation when the candidate covariance may be singular.
   - Specify the graph of the marginal vector actually projected if the graphical interpretation is kept.
   - [Fable] (complementary) The constants of (b) depend on 2s; say so. The parenthesis at `03:274–276` breaks the sentence.
3. **[Both] Joint Gaussianity does not give sparse γ** (`03:277`). It gives the linear form and an independent Gaussian remainder; sparsity of γ is an extra restriction on the projection coefficients.
   - [Fable] Write "The linear-Gaussian part holds whenever …; γ is then sparse when …".
   - [Astra] Give one sufficient example (joint Gaussian with sparse candidate projection). Also: common factors alone do not imply a dense projection, so soften "fails under strong common factors".
4. **[Astra] Define the fixed-dimension target for arbitrary response laws** (`03:239–262, 283–289`).
   - A8 admits discrete responses, for which truth-to-Gaussian KL is infinite for every candidate. The least-squares projection still uniquely minimises expected Gaussian negative log-likelihood; use that characterisation under A8 and keep KL language only under domination and integrability.
   - State i.i.d. sampling for the fixed candidate problem.
   - Specify the marginal law of x_C in the Hellinger comparison; the two densities compared are fitted Gaussian laws even when the truth is discrete.
5. **[Both] Rate and order statements are stronger than the assumptions.**
   - `03:91`: "log p and log n are of the same order" should be log p = O(log n), since A3 allows fixed p; then the per-deletion price still contains ½ log n [Both].
   - `03:59`: "pen_n(d) grows like d log p" should be "like d log(p√n)" [Fable].
   - `03:202–203`: "The order log p cannot be avoided" is justified by lower bounds only for the log p part; the ½ log n part is the cost of the unit-information prior, an honest limit to say aloud [Fable].
   - `03:87`, `03:23`: "lets p exceed n by any fixed power" should be "p may grow like any fixed power of n" [Fable].
   - `03:215`: the verbal restatement drops (1+η) and writes √n for √(n+1) [Fable].
   - [Astra] **A4 with k_n > n:** A4 allows a fixed multiplier L, and the k_n condition only restricts growth from below. With p ≥ k_n > n, an identity population correlation on a k_n-set cannot be uniformly operator-norm close to its singular sample counterpart. Identify the actual maximum support size used in the proofs and the concentration regime needed there; a smaller logarithmic working cutoff may suffice without strengthening A4 globally (`03:83–108`).
6. **[Both] Leakage depends on β\*, not on Σ_n alone** (`03:161–182, 205–216`; Fable `03:170`).
   - For |D| ≥ 2 the leakage depends on the direction of β*_D (Astra gives a concrete example with independent actives and one correlated null).
   - Write "computable from Σ_n, S0 and the direction of β*_D" [Fable] or "from the covariance and the true coefficient vector" [Astra]. Describe A7 as a population condition [Astra].
   - Limit the eigenvalue-based β-min inequality to the rival sizes its eigenvalue hypothesis covers [Astra].
7. **[Fable] A7 is tailored to an unwritten proof** (`03:171–183`, (3.5)–(3.6)).
   - (a) ω(ρ) = min{1, (2ρ)^½} has no derivation or intuition; state A7 with a generic non-decreasing ω until the proof lands.
   - (b) The m added nulls already pay a prior and Occam price of order m log p; explain why that does not cover the chance gain.
   - (d) Leakage is 0/0 when Δ_n(S0∖D) = 0; define it or note that A5 with β*_D ≠ 0 excludes it.
   - (e) (3.3) needs π(S0) > 0, i.e. s0 ≤ K.
   - (f) A7 needs s0 ≥ 1, so Theorem 3.2 excludes the null model; add that case.
   - (g) "For all sufficiently large n" inside a triangular-array assumption: may the threshold depend on anything besides the fixed constants?
8. **[Fable] Theorem 3.1 quantifiers and dependence** (`03:137–142`).
   - The n-threshold presumably depends on M; say so.
   - The constants also depend on k_n, a0 and b0, not "only (s, A, L, c_ψ, b̄)".
   - "A fixed sequence k_n" (`03:94–95`) conflicts with the paper's meaning of "fixed"; write "a given sequence".
   - ȳ and x̄ in the fitted density (`03:38–40`) are undefined sample means, so f is random beyond the posterior draw; say so.
   - (3.1) uses y for the raw response while Section 1 uses y^r.
9. **[Fable] Possible overstatements against Song & Liang.**
   - `03:148–149` "no lower bound on the effects is needed": their density theorems may not need β-min either; verify.
   - `03:153` and Table 5 "explicit rate": theirs is explicit given ε_n; the real difference is that no tuning sequence must be chosen.
   - `03:87–89`: "their" is ambiguous, and Shin et al. (2018) treat the ultrahigh-dimensional case; verify and reword.
   - `03:70–71` "It makes the marginal likelihood of every model exact": (1.9) is exact whatever the truth. A1 gives correct specification of the working model, up to standardisation (see Section 1 item 1).
10. **[Both] Scope compliance** (owner scope: true distribution, true model, misspecification only).
    - **Remove** `03:91–92` "Whether our results hold for log p = o(√n) is open." This is a deferred extension [Both].
    - Sampler mentions at `03:22–23` and `03:315`: keep one opening sentence, cut the closing one [Both; see D4].
    - Theorem 3.3(a)'s superset statement is screening under another name; owner decision [Fable; see D5].
    - The β-min paragraph (`03:205–216`) is a display plus an unproved inequality chain (Fable checked the chain: correct). Cut it to two sentences or restore it as a proposition with proof [Fable]. [Astra] Move the extended literature comparison and the sufficient β-min calculation to a remark.
    - The closing paragraph (`03:313–316`) restates limits; cut it or keep one sentence [Both].
    - The TeX source header lists screening and pruned extensions; scrub it if the scope rule covers source [Astra].
    - No other screening, particle-limit or deferred-extension content was found [Fable].
11. **[Both] Generality is clean.** No reference to S1/S2, to simulation results or to an empirical origin of any assumption in the printed text. Examples are generic (duplicated columns, common factors, counts, heteroscedastic errors) [Both].

### Polish / Minor

- **Assumption commentary length [Both]:**
  - [Fable] A1, A2, A4, A6 and A8 are the right size. A5 (`03:114–122`, nine lines with two literature asides) and A3 (literature list plus an open question) run long. A7's commentary (`03:185–216`, about a page: constant 2 and EBIC, literature, β-min) is an essay. Keep: two sentences on the margins, one on fairness, one on ω, one β-min display.
  - [Astra] A2 and A8 are economical. For A5, describe the **order** of the Occam penalty: the unit ridge changes a weak-direction determinant by a constant factor when the Gram eigenvalue stays bounded away from zero. For A7, keep the deletion break-even calculation plus one sentence on the multiplicity of substitute sets.
- **A6 [Both]:**
  - [Astra] Bound the variance **relative to the true noise scale**, since A1 lets σ* vary with n.
  - [Fable] "Its use is technical" does not persuade; say it excludes the noiseless limit and bounds no effect from below (`03:128–133`).
- **[Fable] Other items:**
  - A4 (`03:106`): "bounded" should be "uniformly bounded by a fixed constant"; "independent predictors" at `03:171, 213` can be "uncorrelated".
  - A8 requires |C| ≥ 2 with no reason given.
  - `03:288–289` mixes Π(S ⊇ …) and π(S0^C | …) in one sentence.
  - Convergence modes vary without comment: explicit bounds in 3.1 and 3.3(b), in probability without a rate in 3.2, almost surely in 3.3(a).
  - The 3.3(a) status note invokes a LIL that needs E(Z_j² u²) < ∞, imposed only for the last claim; check that the first two claims need only second moments.
  - Table 5: "MAP model" should be "highest posterior model"; the "Difference" column claims gains for unproved results.
  - `03:234` "which they note is hardly satisfied" should be neutral ("which they describe as restrictive").
  - Add a forward pointer to the proofs once the supplement exists.
  - Keep `03:147–148` (exp(−c1 n ε_n²) = n^(−c1 M) at our rate), which is helpful.

---

## Reviewer-declared limits

- [Fable] Could not check: the Section 3 proofs (none in the folder); pin-cites into Song & Liang (2015) and Narisetty & He (2014); how the ten timed-out S1 fits were rerun. `main.log` is clean (no overfull or underfull boxes, no undefined refs) and BibTeX is clean. Every Section 2 number checked against `numbers.tsv` and the tables agrees except the items listed.
- [Astra] Bibliography verification was a spot check. Theorem 3.1 was assessed for its formulation only (no proof available). The numbers checks are not an independent regeneration, because the pipeline reads private paths.


---

# Appendix A — [Fable] raw review (verbatim)

Child thread: PAPER-DRAFT R1 review — Fable 5.2 (claude-fable-5-2, high)

## Referee review, Round 1 (post-compile) — SMC-BVS paper draft

Read: `main.pdf` (40 pp., rendered and inspected), `main.tex`, `preamble.tex`, `macros.tex`, `refs.bib`, `sections/01`–`04`, `figures/tables/*`, `figures/numbers.tsv`, `figures/SOURCES.md`, `figures/scripts/build_sim_outputs.R` (parts), `main.log`, `main.blg`.

What I could not check: the proofs behind Section 3 (none are in the folder), the pin-cites into Song & Liang (2015) and Narisetty & He (2014) (condition, equation and page numbers), and how the ten timed-out S1 fits were rerun. These are marked "verify" below.

Build state: `main.log` has no overfull/underfull boxes and no undefined references; BibTeX is clean (30 entries cited). Every number I checked in Section 2 against `numbers.tsv` and the generated tables agrees, except the items listed in 3.H.

File pointers are `file:line`; equation, table and page numbers are those of the compiled PDF.

---

### 1. Overall & Cross-Section Cohesion

#### High-Impact / Substantive

**1.H1 The paper claims a new sampler and then tests a prior.**
- Where: `01_model.tex:13-16` ("The model and priors are standard. What is new is the sampler"); all of Section 2.
- What: Section 2 measures support recovery of six methods that each use a different prior. The text itself says so (`02_simulations.tex:59-61`) and then shows that almost every miss is a property of the posterior, not of the search (37 of 41 in S1; 11,253 of 11,394 in S2). So the experiments show that the BB(1,p) prior with a unit-information slab is conservative. They show nothing about whether the sampler is accurate, needed, or better than existing samplers.
- Why it matters: a JASA/JRSS-B referee will ask what evidence supports the one stated contribution. There is none yet: no check of the inclusion probabilities or of the evidence estimate against a known answer, no comparison of samplers on one posterior, no ablation of the block start law.
- Fix: add a sampler-accuracy study on the paper's own posterior. Three cheap pieces would do: (i) problems small enough for the built-in enumeration, with the sampler forced on, reporting the error of the inclusion probabilities and of log Z, and the coverage of the lower limit; (ii) the same posterior sampled by a long reference MCMC run on S1-size problems; (iii) the start law replaced by the plain prior (no blocks), to show what the blocks buy. Then say in Section 2 which results are about the prior and which about the sampler.

**1.H2 The closest prior work is one clause.**
- Where: `01_model.tex:124-125` ("Schäfer & Chopin (2013) use the same idea on binary spaces").
- What: Schäfer & Chopin is SMC for Bayesian variable selection. The draft does not say how SMC-BVS differs, and does not compare with it. `refs.bib` already holds the other relevant work, all uncited: Shi & Dunson (2011), Duan (2019), Youssfi & Chopin (2025), Zanella & Roberts (2019), Papaspiliopoulos & Rossell (2017, block-diagonal exact computation, the nearest relative of the block start law), Castillo et al. (2015), Rossell (2022), Shang & Clayton (2011).
- Fix: a related-work passage that states the differences in one sentence each (exact block start law in place of a fitted parametric proposal family; frozen grid; Gibbs plus swap moves), and at least one SMC or tempering competitor in Section 2.

**1.H3 There is no introduction, discussion, or data example, and the paper never names its method.**
- Where: `main.tex:16-22`; "SMC-BVS" first appears undefined at `01_model.tex:13`.
- What: the paper opens at "1 Model and method". The abstract and authors are placeholders (acknowledged). No section states the problem, the gap, the contributions, or the limits; no real data set is analysed. Song & Liang, the stated floor, has all of these.
- Fix: an introduction (problem, why SMC here, three contributions, honest limits), a short discussion, one real-data analysis. Define the name where it first appears.

**1.H4 Title: "high-dimensional" is earned in the p > n sense only.**
- What: the largest problem is p = 5000 (S1), where the median fit takes 1.8 h on one core, the slowest 18 h, and ten first attempts hit the 24 h limit. The draft itself notes that Liang et al. run the same design to p = 50,000 (`02_simulations.tex:23-24`). The theory needs p ≤ n^A, narrower than Song & Liang's exponential growth. The paper gives no cost formula, so a reader cannot tell how far the method reaches.
- Also: the title is generic and close to Schäfer & Chopin's. It does not name the idea that is new.
- Fix: keep "high-dimensional" only together with a stated cost in (n, p, N, T) and a stated practical range, or drop it. Consider a title that names the block-exact start law, for example "Sequential Monte Carlo for Bayesian variable selection from an exact block-wise start".

**1.H5 Symbols collide across sections.** Each section is tidy alone; together the paper reuses a dozen letters.

| Symbol | Section 1 | Section 2 | Section 3 |
|---|---|---|---|
| Δ | tempering exponent Δ(S) (`01:150`) | — | residual signal Δ_n(S) (3.2) |
| ν | — | signal-to-noise ratio | law of x (`03:33`) |
| ρ | — | design correlation | leakage ρ_n(D,m) (3.4) |
| ω | particle weight ω_v^(t) | — | ω(ρ) = min{1,(2ρ)^½} |
| y, X | standardised; raw are y^r, X^r | "rows of X" are raw (`02:17,26`) | y, x are raw (3.1) |
| N | particles | — | set of null predictors |
| m | marginal likelihood m(S) | — | number of nulls |
| D | scaling matrix | — | deleted set |
| C | blocks C_k, constant C_n | — | candidate set C |
| Z | evidence | — | vector (1, x_C')' (`03:252`) |
| k | block index, model size | position index; number of non-empty selections | k_n |
| T | number of grid steps | — | sparse set T |
| e | — | share of empty selections | error e in A9 |

- Posterior notation in Section 3 alone: π(S0 | y) in Theorem 3.2, Π(· | D_n) in 3.1, π(S0^C | D_n^C) and Π(S ⊇ S0^C | D_n^C) in 3.3; P and P* for the same law (`03:141,223,296`).
- Reported model: Ŝ, the estimated MPM and HPM are used consistently (good). Table 5 says "MAP model" where the paper says "highest posterior model".
- `macros.tex` defines θ* and θ*_min but no section uses them; Section 3 uses β*_j sd(x_j)/σ* instead. Remove the macros or use them.
- Occam factor: Section 1 says ½ log n (`01:114`, exact for an orthogonal standardised column with the unit ridge); Section 3 uses (d/2) log(n+1) (3.3). Prior penalty: "about log(2p)" (`01:114`) against "about log(2p/s0)" (`03:59`). Pick one form each and say when it is exact.
- Fix: rename in Section 3 (for example residual signal R_n(S), leakage λ_n, law of x as P_x, null set A with a = |A|); write X^r in Section 2; one posterior notation; add a short notation table.

**1.H6 Designs named S1/S2 collide with the supplement prefix S.**
- Where: PDF pp. 19–39: "S1.2 Design S2", "Table S2: Design S1: …", "Table S1 … Design S1".
- Fix: rename the designs (Design A/B, or "decaying-correlation design" and "Hastie design"), or number the supplement differently.

**1.H7 Section 3 is organised as a mirror of one paper.**
- What: Song & Liang (2015) is cited 20 times in `03_theory.tex`; nearly every assumption is introduced as "condition (k) of Song & Liang"; Table 5 maps theorem to theorem. This reads as a template copy, which is what the brief says to avoid. It also crowds out the literature that a referee will expect for these statements: Castillo, Schmidt-Hieber & van der Vaart (2015), Rossell (2022), Shang & Clayton (2011), and for misspecified selection Rossell & Rubio (2018, JASA; not in `refs.bib`).
- Fix: state each result on its own terms; keep one comparison paragraph and Table 5; cite the wider literature.

**1.H8 Sections 2 and 3 do not speak to each other, and Section 1 describes outputs that Section 2 never uses.**
- The block-support failure in S2 is the case where the selection margin of Section 3 fails. Section 2 may say so (Section 3 must not, and does not, refer back).
- The evidence estimate, its lower limit, the list quantities and the diagnostics take about a page of Section 1 (`01:265-299`) and are never evaluated. Either evaluate them (1.H1) or cut them to a few lines.

#### Polish / Minor

- **Reference list is split by 15 pages of tables.** It starts on p. 24 under "S1.2 Design S2", stops, and resumes on pp. 39–40 after Tables S9–S23. Cause: `[p]` floats deferred past `\bibliography` (`main.tex:25-33`). Fix: put `\bibliography{refs}` before the supplement and `\clearpage` after the supplement's floats.
- **Bibliography details.** "Tibshirani, R., & Tibshirani, R." (Hastie et al., 2020): give Ryan J. his initial. Liang et al. (2022): "Griffin, J." against "Griffin, J. E." in the 2021 entry; article number printed as a page ("32(5), 84"), APA 7 wants "Article 84". Publisher cities ("New York: Springer") are APA 6; `preamble.tex:45` says APA 7. DOIs print in typewriter face; `\urlstyle{same}` is calmer.
- **Missing citations.** Zellner–Siow prior and MC3 (`02:49`); extended BIC is credited to "Song & Liang, Section 2.1" (`03:189`) and should cite Chen & Chen (2008); Beta(1,p)-type model priors should cite Castillo & van der Vaart; R and package versions are absent.
- **Internal identifiers in the printed PDF.** The draft-status lines print "delivered thm:dist; registry row 2.1", "thm:post-random", "thm:omitted" (`03:145,225-227,299-302`). Section 1's header forbids these.
- **Tone.** The prose is plain and free of the usual tics (no em-dash sprawl, no "crucially/notably/robust"). Remaining items: every section opens "This section …" (four of four); verdict phrasing without support ("The comparison is decided at ν ≥ 3.52", "The sampler's own diagnostics were quiet", "Design S2 is cheap for SMC-BVS"); salesmanship in Section 3 on unproved statements ("It gives more than both", "Assumption A7 itself is sharper", "close to minimal", "These are the properties a method needs"); "which they note is hardly satisfied" reads as a dig.
- **Voice.** "the method", "SMC-BVS", "our posterior", "we" alternate without pattern. Choose one.
- **Pin-cites.** "Sec. 4.1" in Section 2, "Section 2.1" and "p. 951" in Section 3; `refs.bib:14-15` says page numbers came from arXiv versions and should not be quoted. Verify p. 951 against the journal version.

---

### 2. Section 1 (Model & Sampler)

#### High-Impact / Substantive

**2.H1 The calibration cannot be reimplemented from the text.**
- Where: `01_model.tex:185-197`.
- Undefined: (a) how the grid is "built" from the pilot's temperatures, and what role those temperatures play once the target is "computed exactly"; (b) what "ESS computed exactly on a candidate set" means (which distribution over the candidate set, which weights); (c) "the 20p best models found so far by γ0 and by F": 20p each or in total, and is this set the same as the returned list of 40p+1 models in Table 1?; (d) the size of the four diagnostic islands (the enumeration threshold at `01:128` implies N^c, the text does not say); (e) "stops changing" (exact equality?); (f) three of the seven warnings: "a forced minimum step", "a failed grid", "an unconverged grid"; (g) the local searches appear among the calibration warnings, but the text introduces them only "after the islands" of the final run (`01:210`).
- Fix: one algorithm float for the calibration and one for the final run, with the pilot rule, the exact-ESS formula and the stopping rules written out; the prose can then shrink.

**2.H2 Blocks and the start-law recursion are asserted, not given.**
- Where: `01_model.tex:133-146`.
- What: complete-linkage clustering does not by itself give blocks of at most B predictors; the rule that enforces the cap is missing. The "recursion over blocks and model sizes" that yields the normalising constant, exact draws and the mode is not written. It is short: with a_k(s) the sum of h_k(U) over subsets U of C_k of size s, convolve the a_k over blocks and weight by w(s); sample backwards; replace sums by maxima for the mode. "The same recursion gives the mode" is not literally true.
- Fix: state the capping rule and print the recursion (three displays, or a supplement algorithm).

**2.H3 Moves are under-specified.**
- Where: `01_model.tex:168-183`.
- What: in the neighbour swap, how the member j and the neighbour l are drawn, and what happens when S is empty or j has no non-member neighbour, are not stated, so the Hastings ratio cannot be written. The uniform swap is undefined for the empty model. After the neighbour relation is "made symmetric", sets may exceed B; say so.
- Fix: give each proposal distribution and its acceptance ratio in one line.

**2.H4 No cost statement.**
- What: a round costs p inclusion updates per particle, each a rank-one score update; with N = max(2500, n, p) the work per temperature grows at least like p² times the model size squared. The paper gives no operation count, no memory count, and never reports how many temperature steps T a run takes. Section 2's run times cannot be interpreted without this, and neither can the title (1.H4).
- Fix: one paragraph: cost per step, typical T, memory, and what part of the 8 GiB default is binding.

**2.H5 The working likelihood is not the likelihood of model (1.1), and Z is not the evidence of model (1.1).**
- Where: `01_model.tex:42-46, 55-59, 96-99`.
- What: after centring, y lies in an (n−1)-dimensional subspace, yet (1.4) treats its n coordinates as independent, so the exponent in (1.9) is a0 + n/2 where integrating out the intercept would give a0 + (n−1)/2. Scaling y by s_y makes the IG(0.01, 0.01) prior depend on the data. Both are harmless for selection, but the paper reports log Z with a confidence limit, and that number is the evidence of the working model for the standardised response. It cannot be compared with evidence from other software.
- Fix: two sentences saying exactly this.

**2.H6 Unbiasedness and the lower limit: tighten the conditions.**
- Where: `01_model.tex:205-208, 281-286`.
- What: (a) the evidence estimate is unbiased for the algorithm that is never stopped; conditional on completing within the time limit it is not exactly unbiased, because stopping depends on the run. "for a run that is not stopped" blurs this. (b) The 95% is over the sampler's random numbers given the data and the frozen grid, not statistical uncertainty; a reader will assume the latter. (c) The Markov limit is the estimate minus log 20 ≈ 3.0. Say so; it tells the reader how much the limit is worth.
- Fix: reword (a) and (b); add (c).

**2.H7 Why the MPM is reported, and what the local searches are for, is never said.**
- Where: `01_model.tex:210-215, 256-263`.
- What: the two searches change only the stored best model, the list and the diagnostics; they cannot change the reported model. The reader has to infer this. No reason is given for reporting the MPM over the best model found. The two rules also sit uneasily with Section 2, which classifies misses by comparing log scores (a mode criterion) for a method that reports the MPM (see 3.H6).
- Fix: one sentence on each.

**2.H8 The MPM is reported without Monte Carlo error.**
- What: four islands give a between-island standard error for each inclusion probability at no cost. Where inclusion probabilities sit near ½ (Section 2 reports block averages of 0.39–0.61), the reported model depends on Monte Carlo noise. Report the standard error and flag predictors whose interval covers ½.

**2.H9 Defaults have no justification or sensitivity analysis.**
- Where: Table 1 (p. 5). 2500, 512/2500, 0.90, 20p, 40p+1, 16, four islands, four measured rounds, the factor 4 on escalation, 1000 ∨ ℓ_n².
- What: "The user sets only a random seed" is a strong claim. Section 2 reports that the base tier fails its own checks in 41% of S2 fits and 27% of S1 fits at p = 5000. That suggests the base tier is too small or the warnings too sensitive.
- Fix: one line of reasoning per constant and a small sensitivity table in the supplement.

#### Polish / Minor

- **Over-long: outputs and diagnostics** (`01:265-299`). The list-renormalised inclusion probabilities and median model are "reported beside" the particle estimates with no word on why or which to trust. The diagnostics paragraph lists tie tolerances (10^-9) and duplicate-column thresholds (1 − 10^-10); that is software documentation. The seven calibration warnings and four run-time flags overlap; a small table (warning × calibration/final run) would replace two dense parentheses. State what a user should do when a flag is set.
- **Exact runs** (`01:288-290`): a "lower limit" log(0.05 Z) for a quantity known exactly reads as an output-format artefact. Drop it from the paper or say it is kept only for a uniform output.
- `01:99`: "where π = 3.14… in C_n" patches a clash between the constant and the prior. Rename the prior/posterior or write the constant differently.
- `01:100-101`: the Song & Liang sentence interrupts the derivation between (1.9) and the definition of F. Move it to the end of the subsection.
- `01:71-73`: the fall of the prior odds with p comes from the Beta(1, p) choice as much as from q being random; Scott & Berger's default is Beta(1,1). Cite the Beta(1, p^u) literature.
- `01:120-126`: the case for SMC over MCMC is one sentence. Say what SMC gives here (an evidence estimate, independent islands, a start that already knows the within-block structure).
- `01:164-165`: multinomial resampling at every step, although the ESS is held at 0.90 N. One clause on why (simplicity; unbiasedness holds for any unbiased scheme).
- `01:217-219`: say whether the memory and time checks can stop a run that has already produced estimates.
- "slab" is used (`01:100`, `03:116`) but never defined.
- Section 3 studies draws (S, β, σ²); the sampler never draws β or σ². Say that they are available from (1.8) given the particles.
- Table 1 sits at the top of p. 5 and cuts the schedule paragraph mid-sentence; acceptable, but placing it at the end of Section 1.3 reads better.

---

### 3. Section 2 + Supplement + Figures

#### High-Impact / Substantive

**3.H1 Timed-out SMC-BVS fits were rerun; failed BAS fits were scored as empty.**
- Where: `02_simulations.tex:84-86` (BAS: "A fit that failed is counted as Ŝ = ∅") against `02:139-140` ("ten first attempts that hit the 24-hour limit and were rerun"), a subordinate clause in a sentence about billing.
- What: by Section 1's own rule (`01:217-219`) a run that exceeds its allocation "stops and reports no estimates". Ten SMC-BVS fits did that under the default allocation. They were rerun and counted; the wall-time table then reports a slowest fit of 18.0 h, below the limit those ten first attempts exceeded.
- Why it matters: this is the one place where the comparison is not even-handed, and it is half hidden.
- Fix: state it plainly in the S1 text: how many fits, at which settings, how they were rerun (same seed? faster node? longer limit?), and what Table 3 would show under the BAS rule. Either score both methods the same way or report both versions. (Verify the rerun details; I could not.)

**3.H2 The run-time comparison shows one competitor and pools over signal strength.**
- Where: `02:133-142`, Table 3 (p. 10), Table S8 (p. 23), Table S23 (p. 39).
- (a) Only ASI appears in the main text. Table S8 shows BAS, SuSiE, SCAD and the lasso at 0.01–3 minutes where SMC-BVS takes 2–3 hours. At S1, SNR = 3, SuSiE equals ASI's 391 of 400 in under 0.3 minutes per fit and BAS reaches 352 in under half a minute. For S2 no table gives the other four methods' times at all, although `numbers.tsv` has them (BAS median 0.1 min against 4.0). "Design S2 is cheap for SMC-BVS" holds against ASI only.
- (b) "At p = 5000 the medians are 1.8 and 2.6 hours" pools four signal levels. Table S8 shows SMC-BVS at 5–7 minutes when SNR = 0.5 and 137–183 minutes when SNR ≥ 2. Where recovery is possible, SMC-BVS is slower than ASI at (500, 5000) (183 against 156 min; 164 against 154) and faster at (1000, 5000).
- (c) The text does not explain why cost rises 20- to 40-fold with signal, or why n = 50 is five times slower than n = 100 in S2.
- (d) Fits ran on "heterogeneous nodes" (`02:61`). Unless methods were randomised over nodes, wall times are confounded.
- Fix: one main-text table with all six methods' median times; SMC-BVS against ASI by SNR; a sentence on the mechanism (number of temperature steps, escalation); a sentence on node allocation.

**3.H3 Conditional precision is defined clearly, but its consequence is not stated, and the Song & Liang equivalence is wrong for it.**
- Where: `02:72-78, 180-184`; Table 4; Table S21.
- (a) The definition is unambiguous and the algebra linking the conventions is right. What is missing is the conclusion: under conventions (i), (ii) and (iv) SMC-BVS is more precise than ASI in all six cells; under (iii), empty scored as zero, it is below ASI at ν = 2.07 and 3.52 (0.319 against 0.564 and 0.616 against 0.749 for spread support; 0.724 against 0.797 and 0.833 against 0.863 for block support). The main text never says that the ranking depends on the convention.
- (b) Conditional precision compares methods on different data sets: SMC-BVS is averaged over the 220 data sets where it selected anything, ASI over 412. Those 220 are the easier ones. The paired comparison on both-non-empty sets (`02:181-183`) addresses this, but its numbers (0.05–0.08; 0.04–0.16) are in no table and differ from the gaps a reader computes from Table 4 (up to 0.10 and 0.20). Say why.
- (c) `02:73-74`: "Precision and recall are one minus the false selection rate and one minus the negative selection rate of Song & Liang". As I recall, their rates are pooled ratios over data sets. That is convention (iv), not the per-data-set mean. Verify.
- (d) Letter clash: k is the number of non-empty selections, then "fewer than k = 20" (`02:84`); k also indexes positions in `02:29`.
- Fix: lead with pooled precision (iv): it is always defined, needs no empty-share caveat, and matches Song & Liang. Keep (i) with the empty share in the supplement. Add the paired differences to Table S21. State (a) in one sentence. Write "fewer than 20 non-empty selections".

**3.H4 The S2 headline is one level of the grid.**
- Where: `02:172-176, 191-194`.
- What: of the 606 exact recoveries of SMC-BVS over S2, 523 are at ν = 6. At ν = 3.52 it trails ASI (81 against 95, p = 0.09), and at ν = 2.07 it trails significantly (2 against 8; SMC-BVS alone 0, ASI alone 6; p = 0.031). The ν = 2.07 result is only in the caption of Table S22. The text says "Pooled counts mix very different cases, so we separate them" and then closes with the pooled count and p < 0.001. In the paired results by design setting (in `numbers.tsv`, not in the paper) only 3 of the 12 (support type, n, ρ) settings differ significantly.
- Also: at ν = 6 with spread support the two methods have the same recall (0.81); the whole gain is fewer false positives (0.14 against 0.53). ASI ran with a prior expected model size of 10 on designs with s0 = 5 or 10, a setting its authors chose for S1. The gain may be a prior effect.
- Fix: say that SMC-BVS leads at the top of the grid and trails below it; put ν = 2.07 in the text; drop "The comparison is decided at ν ≥ 3.52"; note the prior setting of ASI as a possible cause.

**3.H5 Small errors and one understatement in the S1 text.**
- `02:127`: "apart from one BAS fit in 1,600". At SNR ≤ 1 there are 800 data sets per method (Table S1 shows the fit at (1000, 500), SNR = 1). Write 800.
- `02:115`: "the gap is real, and it is about one data set in a hundred". The paragraph's denominators are the 800 data sets at SNR ≥ 2 (759 against 773), so the gap is 14 in 800, about 1.75 in a hundred. The 16 disagreements all lie in those 800.
- `02:133`: "At p = 500 the median fit of SMC-BVS takes 1.2 minutes" is the pooled median; Table 3 shows 1.4 and 1.2. Say "pooled over n" so the reader does not see a mismatch.

**3.H6 "Search failure" is undefined and is a mode criterion applied to a median model.**
- Where: `02:117-120, 199-201, 209`.
- What: the text never defines a search failure. From `numbers.tsv` a miss is "statistical" when the posterior scores the selected model at least as high as S0. That shows S0 is not the posterior mode. It does not show that the exact MPM differs from S0, so "a better search would not have found S0" is too strong for a method that reports the MPM. For block support the count (3,988 of 3,992) pools all ten signal levels, and at weak signal the criterion holds trivially.
- Fix: define the term; restate the conclusion as "S0 is not the posterior mode in …"; give the block-support count at ν = 6 alone.

**3.H7 Block support: the mechanism is half told, and "from the posterior, not from the search" reads as an excuse.**
- Where: `02:196-209`.
- What is good: this is the best-argued paragraph in the section. It names the weakest case first, gives the inclusion probabilities, and reports that the lasso wins (22.5% against 0%).
- What is missing: in this design the noise variance is β'Σβ/ν. For a block of ten adjacent predictors at ρ = 0.7, β'Σβ is about 41 against 10 for spread support, so at the same ν the noise variance is four times larger, while each block member's variance given its neighbours is about a third of its marginal variance. The signal that identifies an individual member is roughly a tenth of the spread-support case. Nominal ν is not comparable across the two support types. That is the mechanism, and it explains why every Bayesian method fails together.
- "The failures come from the posterior, not from the search": the prior is part of SMC-BVS. For a user this is a failure of the method. Say that the BB(1, p) prior causes it and that this is the cost of the prior's low false-positive rate.
- `02:207-208`: "these data sets" (ρ = 0.7 only, 22.5%) and "this case" (ρ > 0, 60 of 64) refer to different sets.
- Link to theory: this is where the selection margin of Section 3 fails; one sentence here would connect the sections.

**3.H8 The comparison set is weak on the penalised side and off-label for two Bayesian methods.**
- Lasso and SCAD are tuned by cross-validation, which targets prediction and is known to over-select; "the lasso never recovers S0" then shows little. The S2 source paper is about best subset, forward stepwise and the relaxed lasso; none is included. Add the relaxed lasso or a BIC/EBIC-tuned fit, or say that cross-validated tuning is not meant for support recovery. Tuning rules also differ between the two (one-standard-error for the lasso, minimum for SCAD).
- "each at the settings of its authors" (`02:42-43`) is not accurate: BAS's 120,000 + 60,000 iterations are a choice of this study; BAS with a Zellner–Siow prior is run at p = 1000, n = 50, outside its design range (hence the 81 failures); ASI's S1 settings are reused on S2; SuSiE runs with L = 20 (not its default) and is scored by a median model, where its authors report credible sets.
- Song & Liang's own method, the stated quality floor, is not compared.
- State whether ASI's slab variance is scaled by σ² and whether ASI saw standardised data; in S2 the noise variance ranges over two orders of magnitude.

**3.H9 Escalation and warnings are reported and not interpreted.**
- Where: `02:141-142, 221-222`.
- What: 4,974 of 12,000 S2 fits (41%) and 212 of 800 S1 fits at p = 5000 failed a calibration check and ran at four times the size. 574 S2 fits raised a run-time warning. The smallest ESS/N has a per-setting median as low as 0.70 against a design target of 0.90. The text lists these and moves on; for S1 it calls the diagnostics "quiet".
- Questions a referee will ask: are warned fits less accurate? Which warning drives escalation? Why does the realised ESS fall below the target?
- Fix: a small table (accuracy by escalated/not and warned/not) and two sentences.

**3.H10 The supplement's opening claim is false.**
- Where: `04_sim_supplement.tex:7-8` ("every setting … for every measure of Section 2.3").
- What: S2 has no per-setting tables for false negatives, Hamming distance, F1 or run time; S1 has none for model size or the empty share. F1 is defined in Section 2.3 and used only in Table S7.
- Fix: list what is given, or add the missing tables; drop F1 if it is not used.

#### Polish / Minor

- **Billed CPU hours** (`02:79-80, 139-140`; Table 3 "CPU-h"; Table S23): the scheduler "counts a single-core job as two CPUs", so the figure is twice the wall time plus accounting noise, and for SMC-BVS in S1 it rests on 300 of 400 fits per cell. It adds nothing a reader can use. Remove it from the paper.
- **Redundancy.** Exact recovery in S1 at SNR 2 and 3 appears three times: Figure 1 (top), Table 2, Table S1. Drop Table 2.
- **Figure 1 (p. 9).** SMC-BVS, ASI and BAS overprint in most panels; the lower row hides SMC-BVS at SNR ≥ 2. Use larger offsets or open markers, or plot the difference from SMC-BVS. The upper axis runs past 100%.
- **Figure 2 (p. 11).** Readable, and the square-root axis is a good choice. Curves below ν = 2.07 pile up at the origin, where SuSiE and SMC-BVS cannot be told apart; an inset or a log(1 + x) axis would help. The direction of travel is marked only by the circled end point. The shared "Recall" label sits between the rows. Tick labels 0 and 0.25 collide in the lower-right panel.
- **Table 3 (p. 10).** One column mixes minutes and hours; use one unit per block. Tables 2 and 3 land a page after the text that discusses them.
- **Table 4 (p. 12).** Clear. The caption carries the standard errors well. Bold the best entry per column, or order methods identically to the text.
- **Supplement tables S9–S20.** Twelve full pages at `\scriptsize`; n = 50 and n = 100 side by side would halve this. Tables S15–S16 are mostly dashes at weak signal.
- **Labels.** "BAS (MC3)" and "Lasso (CV)" in tables, "BAS" and "the lasso" in text; "bt" in the supplement; "beta-type 1/2" in text, "spread/block support" in Table 4. Use the descriptive names throughout.
- `02:35-36`: the MD5 sentence is a provenance detail; one clause, or the supplement.
- `02:79`: wall time "including data generation" inflates the fastest methods' times; say how much, or exclude it.
- `02:166-170`: the list of false positives at ν ≤ 0.25 omits SuSiE (0.04, at most 1), the only method that matches SMC-BVS there.
- `02:58`: "> 0.5" against "> 1/2" in Section 1.
- State the R and package versions and the seeds.

---

### 4. Section 3 (Theory)

#### High-Impact / Substantive

**4.H1 (d, status) Two of three theorems are unproved, and the prose around them reads as if they were proved.**
- Where: status lines at `03:145, 225-227, 299-302`; prose at `03:17-23` ("This section gives the large-sample properties … There are three"), `03:229-235` ("It gives more than both … are not needed"), `03:304-311`, `03:313-316`, Table 5 (p. 18).
- What: the status lines are honest: Theorem 3.1 proved; Theorem 3.2 "target; proof path open"; Theorem 3.3(a) and (b) "target". But the comment at `03:144` says the lines are "to be removed at submission". Once removed, nothing on the page distinguishes the proved result from the two targets. The section introduction, the comparison paragraphs and the "Difference" column of Table 5 already claim improvements over Song & Liang on the strength of the unproved statements.
- Also: no proof and no proof sketch is in the paper or the folder, so "proved and independently checked" cannot be assessed by a reader.
- Fix: until the proofs exist, state as theorems only what is proved: Theorem 3.1, the delivered special case of selection (fixed effects, fixed eigenvalue floor), and the delivered Gaussian omitted-predictor case. Present the general forms as conjectures or as "expected to hold" remarks, and remove comparative claims that rest on them. Add a proof supplement and a short sketch after each theorem.

**4.H2 (d) Assumption A7 is tailored to a proof that is not written.**
- Where: `03:171-183`, (3.5)–(3.6).
- (a) ω(ρ) = min{1, (2ρ)^½} appears with no derivation and no intuition for the factor 2 or the square root. Since the theorem is open, the form is provisional. Say where it comes from, or state the assumption with a generic non-decreasing ω and fix it when the proof lands.
- (b) The substitution condition charges the rival for the chance gain of the best of the null sets, but the m added nulls also pay their own prior and Occam price, which is of the same order (m log p). A reader will ask why that price does not already cover the chance gain. One sentence.
- (c) `03:170`: "computable from Σ_n alone". The leakage is a ratio of residual signals, which depend on β*. For |D| = 1 the ratio is free of β*; for |D| ≥ 2 it depends on the direction of β*_D. Write "from Σ_n, S0 and the direction of β*_D".
- (d) The leakage is 0/0 when Δ_n(S0 \ D) = 0. Define it there, or note that A5 with β*_D ≠ 0 excludes the case.
- (e) The price (3.3) needs π(S0) > 0, that is s0 ≤ K. True for large n; say it.
- (f) A7 requires s0 ≥ 1, so Theorem 3.2 excludes the null model, the one case that needs no margin. Add it.
- (g) "for all sufficiently large n" inside an assumption on a triangular array: say whether the threshold may depend on anything but the fixed constants.

**4.H3 (d) Loose statements of order.**
- `03:91`: "Under Assumption A3, log p and log n are of the same order." A3 gives only log p ≤ A log n; p = 2 is allowed. Write "log p = O(log n)".
- `03:59`: "pen_n(d) grows like d log p." With p small against n the Occam term (d/2) log n dominates. Write "like d log(p√n)".
- `03:202-203`: "The order log p cannot be avoided" cites information-theoretic lower bounds. Those justify the log p part. The ½ log n part is the cost of the unit-information prior and is not forced by any lower bound. Say so; it is an honest limit of the result.
- `03:87` and `03:23`: "lets p exceed n by any fixed power" is not a sentence about growth. Write "p may grow like any fixed power of n".
- `03:215`: the verbal restatement drops (1+η) and writes √n for √(n+1).

**4.H4 (d) Theorem 3.1: quantifiers and dependence.**
- Where: `03:137-142`.
- "for every M ≥ M0 and all sufficiently large n": the threshold on n presumably depends on M. State it.
- The constants are said to depend "only on (s, A, L, c_ψ, b̄)". They also depend on the sequence k_n and on the hyperparameters a0, b0.
- `03:94-95`: "a fixed sequence k_n" conflicts with the paper's own definition of "fixed" (does not depend on n). Write "a given sequence".
- The fitted density (`03:38-40`) uses ȳ and x̄ without defining them. They are sample means, so f is random beyond the posterior draw and the intercept is plugged in. Say so.
- (3.1) uses y for the raw response; Section 1 uses y^r for that and y for the standardised one (see 1.H5).

**4.H5 (a, scope) Content outside the owner's three topics.**
- `03:91-92`: "Whether our results hold for log p = o(√n) is open." A deferred extension. Remove.
- `03:22-23` and `03:315`: the sampler is mentioned twice ("which the sampler of Section 1 approximates"; "not a finite run of the sampler"). No particle limit is claimed, so this is a scope note and not a violation; keep it once, in the introduction.
- Theorem 3.3(a), "Π(S ⊇ S0^C | D_n^C) → 1": this is a superset statement, which is what screening means, under another name. The header says sure screening was pruned. It is the counterpart of Song & Liang's Corollary 2, so it may be intended; the owner should decide whether it stays.
- `03:205-216`: the header says the beta-min proposition was "kept as a sentence of justification". It is a paragraph with a display and an unproved chain of inequalities. I checked the chain and it is correct. Cut it to two sentences, or restore it as a proposition with a proof.
- `03:313-316`: the closing paragraph restates limits already given with each assumption. Cut it, or keep one sentence.
- No screening step, particle-number limit or other deferred extension appears elsewhere.

**4.H6 (b, generality) Clean.** I found no reference to the simulation designs, to simulation results, or to an empirical origin of any assumption in the printed text. Examples are generic (duplicated columns, common factors, counts, heteroscedastic errors). The assumptions refer to the method's own constants (K, the unit ridge, g = n), which is proper.

**4.H7 (d) Assumption A9 and Theorem 3.3.**
- `03:277`: "The assumption holds whenever (x_C, x_O) is jointly Gaussian." Joint Gaussianity gives the linear form and the independent Gaussian remainder. It does not give the sparsity of γ, which the next clause then treats as a further condition. Write "The linear-Gaussian part holds whenever …; γ is then sparse when …".
- `03:274-276`: the parenthesis "(the minimiser with at most 2s nonzero entries, unique by Assumption A5)" breaks the sentence. A2 for the candidate problem holds with 2s, so the constants of part (b) depend on 2s; say it.
- A8 requires |C| ≥ 2 with no reason given.
- `03:288-289`: Π(S ⊇ …) and π(S0^C | …) in one sentence.
- Convergence modes differ without comment: explicit probability bounds in 3.1 and 3.3(b), "in probability" with no rate in 3.2, almost surely in 3.3(a).
- The status line for (a) invokes a law of the iterated logarithm; that needs the fourth-moment-type condition E(Z_j² u²) < ∞, which the theorem imposes only for the last claim. Check that the first two claims need only second moments.

**4.H8 (d) Possible overstatement against Song & Liang.**
- `03:148-149`: "First, no lower bound on the effects is needed." I believe their density theorems also need no beta-min condition. If so this is not a difference. Verify.
- `03:153`: "Third, the rate is explicit" (also Table 5, "explicit rate"). Their rate is explicit given ε_n. The real difference is that no tuning sequence has to be chosen. Say that.
- `03:87-89`: "Shin et al. (2018) note that their results continue to hold when p grows polynomially": "their" is ambiguous, and Shin et al. treat ultrahigh dimension. Verify and reword.
- `03:70-71`: "It makes the marginal likelihood of every model exact." The marginal likelihood (1.9) is exact whatever the truth. What A1 gives is correct specification of the working model, up to the standardisation of 2.H5. Reword.

#### Polish / Minor

- **(c) Length of the explanations.** A1, A2, A4, A6 and A8 are the right size: what it says, why it is fair, what it buys, in three to five sentences. A2 is the model. A5 (`03:114-122`, nine lines with two literature asides) and A3 (literature list plus an open question) are longer than they need to be. A7's commentary runs from `03:185` to `03:216`, about a page: the paragraph on the constant 2 and the extended BIC, the literature paragraph, and the beta-min paragraph. That is an essay. Keep: what the two margins say (two sentences), why a population condition is fair (one), what ω does (one), the beta-min special case (one display).
- A6 (`03:128-133`): "Its use is technical" does not persuade. Say what it excludes (the noiseless limit, where the standardised noise variance tends to zero) and that it bounds no effect from below (already there).
- A4 (`03:106`): "bounded" coordinates should be "uniformly bounded by a fixed constant"; "independent predictors" at `03:171, 213` can be "uncorrelated".
- `03:147-148`: "their bound exp(−c1 n ε_n²) equals n^(−c1 M) at our rate" is a helpful line; keep.
- Table 5 (p. 18): floats at the end of the section after the closing paragraph, fine. "MAP model" should be "highest posterior model". The "Difference" column claims gains for unproved results (4.H1).
- `03:234`: "which they note is hardly satisfied": neutral wording, for example "which they describe as restrictive".
- The section has no forward pointer to proofs ("Proofs are in Supplement …"); add one when the supplement exists.

---

# Appendix B — [Astra] raw review (verbatim)

Child thread: PAPER-DRAFT R1 review — Astra 6.2 (gpt-6.2-astra, high)

### 1. Overall & Cross-Section Cohesion

#### High-Impact / Substantive

- **Keep “high-dimensional,” and put the contribution in the title.** S1 reaches 5,000 predictors, S2 includes a predictor-to-observation ratio of 20, and the density result allows polynomial dimension. The current title could also describe an existing binary-space SMC sampler. “Block-initialized sequential Monte Carlo for Bayesian variable selection in high-dimensional linear regression” identifies what the authors built. Use the unfinished abstract and opening to explain the distinction from split-and-merge selection: the blocks supply the starting law, and the bridge restores the full posterior over the capped model space. A reader should encounter that distinction before the regression algebra. Cite the closest binary-space SMC and block-diagonal variable-selection work there. [main.tex, lines 9–22, p. 1](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/main.tex:9) · [01_model.tex, lines 120–157, pp. 3–4](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/01_model.tex:120) · [Song and Liang (2015)](https://doi.org/10.1111/rssb.12095)
- **Match the empirical evidence to the computational claim.** Section 2 carefully explains that the Bayesian methods use different priors. A support-recovery advantage can therefore come from the target posterior, the decision rule, or the approximation. A small experiment comparing the block start and a prior start on the *same* target, with an enumerated reference where feasible, would test the paper’s distinctive contribution. Compare PIP error near one-half, log-evidence error, and cost at matched computational budgets. In the present draft, describe S1/S2 as comparisons of complete selection procedures. [01_model.tex, lines 12–16, p. 1](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/01_model.tex:12) · [02_simulations.tex, lines 41–61, pp. 7–8](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/02_simulations.tex:41)
- **Resolve the split bibliography.** Page 24 starts the S2 supplement and immediately switches to References. Tables S9–S22 and Figure S1 then occupy pp. 25–38. Table S23 opens p. 39, where the reference list resumes halfway through the alphabet. This is the largest layout defect in the PDF. Put the bibliography before the supplement, or flush all supplement floats before starting the bibliography. Keep the S2 heading with Table S9. The compile log has no overfull, underfull, or undefined-reference warning that would catch this. [main.tex, lines 25–33](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/main.tex:25) · [04_sim_supplement.tex, lines 54–65, pp. 24–25](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/04_sim_supplement.tex:54)

#### Polish / Minor

- **Carry the unit convention into the symbols.** The conversion from standardized coefficients to original units is explicit. The residual variance still appears as the same σ² before and after multiplication by the squared response scale. Give the original-scale variance its own symbol and state the fitted intercept alongside it. Likewise, define once that conditioning on *y* in model probabilities suppresses *X*. The hats on HPM and MPM are already informative. Preserve that distinction throughout the results. [01_model.tex, lines 35–46 and 249–263, pp. 1, 6](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/01_model.tex:35) · [03_theory.tex, lines 38–44, p. 13](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/03_theory.tex:38)
- **Use the journal’s chosen bibliography convention consistently.** The Song–Liang issue year, volume, pages and DOI agree with the publisher, including the 2015 issue year despite online publication in 2014. The visible APA discrepancy is the older publisher-location form in the Zellner chapter and Del Moral book alongside an explicit APA 7 citation setting. If APA 7 is intended, remove publication locations and render the Liang et al. article number as “Article 84.” BibTeX reports no missing-field warning. This was a spot check, not independent verification of every bibliographic record. [preamble.tex, citation settings](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/preamble.tex:40) · [refs.bib, lines 34–43, 113–121, 206–214, pp. 24, 39–40](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/refs.bib:34) · [publisher record](https://academic.oup.com/jrsssb/article/77/5/947/7040600)
- **Cut verdicts where the numbers already tell the story.** “The gap is real,” “the comparison is decided,” “diagnostics were quiet,” and “Design S2 is cheap” impose judgments on different accuracy and cost measures. Use a paired difference, warning count, or runtime quantile in each place. The prose burden comes chiefly from these verdicts and repeated roadmaps, rather than from punctuation. [02_simulations.tex, lines 112–119, 139–142, 172–175, 216–222, pp. 8–13](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/02_simulations.tex:112)

### 2. Section 1 (Model & Sampler)

#### High-Impact / Substantive

- **Define what the evidence measures.** Centering places the response in an (n−1)-dimensional subspace, and sample scaling fixes its norm. Equation (1.4) uses a full *n*-dimensional Gaussian working likelihood. The conjugate integration is internally consistent for that chosen score, including its *n*/2 exponent. It does not by itself derive the raw-data marginal likelihood for an unknown intercept. Identify *Z* throughout as the normalizer for the specified standardized working model. If evidence for the original sampling model is intended, derive the treatment of the intercept and scale and reconcile the resulting exponent and constants. State the input convention for zero response variance. [01_model.tex, lines 35–59 and 85–105, pp. 1–3](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/01_model.tex:35)
- **Give an executable definition of the block partition and recursion.** Complete linkage determines a hierarchy. Several cuts satisfy the block-size cap and give different starting laws. Specify the cut or merge rule, correlation-tie ordering, and label ordering. A short recursion would justify both “exact” claims: sum the block subset weights by size, convolve over blocks, then apply the global model prior by final size. Describe backward sampling and the corresponding max-product calculation with a tie rule for the start mode. [01_model.tex, lines 133–146, p. 3](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/01_model.tex:133)
- **Write the calibration algorithm as pseudocode.** “ESS … computed exactly on a candidate set” leaves unspecified whether candidates receive equal mass or the restricted current-temperature mass. Those rules give different grids. Give the actual equation, how the two top lists are merged and deduplicated, the terminal and forced-step rules, the grid equality tolerance, and the order of the diagnostic runs and searches before escalation. State what constitutes an unsuccessful rebuild and which successful grid survives escalation. These choices affect both the final particle budget and the long runtime tail. [01_model.tex, lines 185–200 and Table 1, pp. 4–5](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/01_model.tex:185)
- **Qualify unbiasedness under resource stopping.** For fixed data, a frozen independently calibrated grid, and an uninterrupted final SMC run, the usual normalizing-constant identity supports the raw estimate and the Markov lower limit. Conditioning on finishing before a deadline changes the sampling law if runtime depends on the particle paths. Distinguish the hypothetical uninterrupted estimator, the probability of *issuing an erroneous limit per attempted run*, and coverage conditional on an estimate being issued. Only claim the last with a separate argument. The list bound itself holds pointwise even though the list is random. The maximum with that bound and the gap flag are reporting operations and should be described that way. [01_model.tex, lines 199–219 and 265–290, pp. 5–6](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/01_model.tex:199)

#### Polish / Minor

- **Finish the transition-kernel and local-search definitions.** Give the member/eligible-neighbour sampling probabilities and the reverse proposal ratio after symmetrization. Specify a self-transition when a swap has no eligible pair, and exclude infeasible neighbours at the cap. State how equally improving neighbours are ordered and whether a last permitted move receives a final neighbourhood scan before certification. The two search starts, their different budgets, and the restriction of the certificate to a local maximum are worth keeping. [01_model.tex, lines 168–183, 210–215, 259–263, pp. 4–6](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/01_model.tex:168)
- **Use eigenvalues to describe the ridge.** Large diagonal Gram entries do not preclude a small eigenvalue for nearly collinear columns. Replace “it barely changes the prior otherwise” with “the ridge has little effect in directions whose Gram eigenvalues are large relative to one.” Remove the explanation that π is 3.14 and use the space to specify the inverse-gamma scale convention. [01_model.tex, lines 75–99, pp. 2–3](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/01_model.tex:75)

### 3. Section 2 + Supplement + Figures

#### High-Impact / Substantive

- **Withdraw the attribution of missed MPMs to search versus posterior preference.** The data support a pairwise statement about the score difference between the reported and true models. The reported model thresholds *marginal* inclusion probabilities, which depend on mass across all models. Even exact scores for these two models cannot determine the exact MPM. This affects the claims about 37 of 41 strong-S1 misses, 3,988 of 3,992 correlated-block misses, and 141 S2 “search failures.” Report the score ordering as observed. To diagnose MPM error, compare against exact PIPs where feasible, or report independent high-budget PIP estimates and uncertainty at the threshold. The adjacent-block explanation is plausible, especially since fixing ν increases the noise variance as same-sign signal correlation grows. Mean PIPs pooled over fits cannot by themselves demonstrate within-fit posterior dispersion. [02_simulations.tex, lines 117–120 and 196–209, pp. 8, 11–12](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/02_simulations.tex:117) · [01_model.tex, lines 249–263, p. 6](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/01_model.tex:249)
- **Put the cost of conditional precision beside its benefit.** The definitions and alternative conventions are clear. Use one numerical example in the main text. At ν = 2.07 with spread support, SMC-BVS selected anything in 220/600 fits and achieved conditional precision .869, versus 412/600 and .821 for ASI. Counting empty selections as zero reverses that ordering (.319 versus .564). This explains how higher conditional precision coexists with lower recall. Table S5 also needs nonempty counts or empty shares for S1. Give the jointly nonempty denominators for paired precision differences. For Table 4, compute the conditional-precision standard error using a setting-stratified bootstrap or ratio-estimator variance consistent with the fixed design grid. [02_simulations.tex, lines 72–85, 156–160, 179–190, pp. 8, 11–12](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/02_simulations.tex:72) · [Table S21, p. 38](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/figures/tables/supp_s2_prec_conventions.tex:8) · [build_sim_outputs.R, lines 232–239](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/figures/scripts/build_sim_outputs.R:232)
- **Use the paired design and name the paired event.** The 16 S1 disagreements concern *exact-recovery indicators*. Two methods can both miss while selecting different models. The strong-signal totals check against Table 2 (759 versus 773 of 800), and the S2 ν = 6 total checks against the ledger (523/1,200). In S2, both SMC-BVS and ASI finished on every data set, yet their paired test excludes observations on which BAS failed. Compare the pair on all their common fits and retain the six-completer analysis as a sensitivity check. “SMC-BVS alone” should say “SMC-BVS succeeded and ASI missed” when the other four outcomes play no part. [02_simulations.tex, lines 82–86, 112–116, 172–175, 186–194, pp. 8–11](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/02_simulations.tex:112) · [Table S22 construction](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/figures/scripts/build_sim_outputs.R:369)
- **Report the runtime tail at the level of a data set submitted for fitting.** The S1 median advantage, ASI’s accuracy edge, the moderate-signal recall deficit, and the correlated-block failure are all visible. The 18-hour maximum, however, describes completed attempts, while ten first attempts reached 24 hours. State the retry rule, any change in allocation or seed, first-attempt completion rate, and total time through completion for those data sets. In S2 the 90th percentile favors SMC-BVS (14.7 versus 35.1 minutes), while its maximum is higher (1.87 versus 1.20 hours). Specify the quantile instead of calling the entire tail longer. [02_simulations.tex, lines 104–108, 133–142, 216–222, pp. 9–10, 12–13](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/02_simulations.tex:133)

#### Polish / Minor

- **Make pooled table entries interpretable without the caption.** Table 4 uses whole percentages for “exact” and “empty,” and proportions for precision and recall. A printed zero can hide a success, including SuSiE’s rare recoveries. Use counts out of 600 or one decimal place, put units in the headers, and label conditional precision explicitly. In the weak-S1 paragraph the single BAS success is among **800** weak-signal data sets. Also describe S2 type 1 as having *negligible* active-predictor correlations when ρ is positive, and distinguish the S1 coefficient multiplier from the S2 variance-ratio definition of signal strength. [02_simulations.tex, lines 16–33, 127–130, 155–160, 176–178, pp. 7, 9–12](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/02_simulations.tex:16)
- **Adjust figures at print size.** Figure 1’s four-column layout makes the gross SNR trend easy to see, but the black and gold strong-signal points and intervals are hard to separate. Point readers to the paired counts for that small difference. In Figures 2 and S1, the two intermediate strong signals share the same marker within each method, and “filled” does not describe the plus and cross symbols. Give the two signal levels distinct markers or labels, keep the endpoint ring, and enlarge the legend. State that each path connects separate simulated signal settings. The tall grid tables fit the page without clipping, but repeating the beta type at each correlation block would ease lookup down 60 rows. [Figures 1–2 and S1, pp. 9, 11, 37](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/figures/scripts/build_sim_outputs.R:53) · [Table S9, p. 25](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/figures/tables/supp_s2_exact_n50.tex:1)
- **Narrow two claims to what was measured.** The higher SuSiE objective in 31/40 oracle-assisted starts supports an initialization problem in the two examined settings. Name those settings and distinguish better objective value from improved support recovery. The supplement promises every metric for every setting, but the S2 grids omit, for example, per-setting F1 and wall time. Revise the inventory or supply the missing measures. The tables and numbers ledger support the aggregate checks above. The figure pipeline reads private absolute paths, so those checks do not constitute an independent regeneration from replicate records. [02_simulations.tex, lines 211–214, p. 12](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/02_simulations.tex:211) · [04_sim_supplement.tex, lines 5–10, p. 19](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/04_sim_supplement.tex:5) · [sim_data.R, lines 19–35](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/figures/scripts/sim_data.R:19)

### 4. Section 3 (Theory)

#### High-Impact / Substantive

- **Give proved results and proposed results visibly different standing.** The opening, theorem headings, comparative prose and Table 5 assert general selection consistency and both misspecification conclusions. Only the trailing notes disclose open proofs. Present the delivered special cases under their precise hypotheses, with proofs or a citable proof supplement. Label the broader statements as conjectures wherever summarized, including Table 5. For Theorem 3.1 the draft reports an independent check but supplies no proof in the inspected material. I could assess its formulation, not verify that proof. [03_theory.tex, lines 17–23, 137–153, 218–235, 283–329, pp. 13, 15–18](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/03_theory.tex:218)
- **Theorem 3.3(b) lacks a sparsity hypothesis for the retained true effects.** Its stated assumptions are A1 and A9. A9 imports A3–A6 for the candidate problem and bounds the support of γ. Neither bounds the number of nonzero entries in the retained part of the true coefficient vector. For example, independent Gaussian predictors, many small nonzero retained coefficients and one independent omitted effect give γ = 0 while the candidate support can exceed the model cap. The claimed bound of 2*s* does not follow. Add A2 for the original problem or directly bound candidate support. Define the pseudo-true vector as the unique sparse representation where the full candidate covariance may be singular. Joint Gaussianity gives an independent projection residual, but ensuring sparse γ requires an additional restriction on the projection coefficients. Specify the graph for the marginal vector actually being projected if using the graphical interpretation. [03_theory.tex, lines 239–248, 268–296, p. 17](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/03_theory.tex:268)
- **Define the fixed-dimensional target for arbitrary response laws.** A8 admits a discrete response, for which the true conditional law can be singular relative to every Gaussian candidate. Ordinary truth-to-Gaussian KL divergence is then infinite for all candidates. The displayed least-squares projection and its residual variance still uniquely minimize expected Gaussian negative log likelihood. Use that characterization under A8, retaining KL language only under suitable domination and integrability. State i.i.d. sampling for the fixed candidate problem and specify the marginal law of the candidate predictors in the Hellinger comparison. The two densities compared there are fitted Gaussian laws, even when the truth is discrete. [03_theory.tex, lines 239–262, 283–289, p. 17](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/03_theory.tex:239)
- **Repair two rate explanations that are stronger than the assumptions.** A3 permits fixed *p*, so it gives log *p* = O(log *n*), not equivalence in order. The per-deletion price then still contains half log *n*. A4 allows a fixed multiplier *L* in the sub-Gaussian scale, and its *kₙ* condition has only a lower growth restriction. With *kₙ* > *n*, an identity population correlation matrix on such a set cannot be uniformly close in operator norm to its singular sample counterpart. Identify the *actual* maximum proof support size and the concentration regime needed there. A smaller logarithmic working cutoff may suffice without strengthening A4 globally. [03_theory.tex, lines 54–59, 83–108, pp. 13–14](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/03_theory.tex:83)
- **Correct what leakage depends on.** For multiple omitted signals, the residual being projected depends on their coefficient vector. With independent standardized active predictors and a null predictor correlated only with the first, leakage for deleting both varies with their relative effect sizes even at fixed covariance. Write “computable from the covariance and the true coefficient vector,” and describe A7 as a population condition. Limit the eigenvalue-based beta-min inequality to the rival sizes covered by its eigenvalue hypothesis. [03_theory.tex, lines 161–182 and 205–216, pp. 15–16](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/03_theory.tex:161)

#### Polish / Minor

- **Keep the three requested theory topics and trim the detours.** The mathematical statements are design-general and the rendered section does not invoke S1 or S2 as justification. The sentence on the open dimension regime is an explicit deferred extension. Remove it. One sentence identifying the exact posterior at the outset suffices, so the closing reference to a finite sampler run can go. The private source header also lists screening and pruned extensions if the ownership rule covers the TeX source. [03_theory.tex, lines 3–13, 22–23, 87–95, 313–316, pp. 13–14, 18](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/03_theory.tex:87)
- **Shorten assumption commentary while sharpening its meaning.** A2 and A8 explain their purpose economically. For A5, the unit ridge changes a weak-direction determinant by a constant factor when the Gram eigenvalue stays bounded away from zero. Describe the *order* of the Occam penalty. For A6, bound the variance relative to the true noise scale, since A1 permits that scale to vary with *n*. For A7, keep the deletion break-even calculation and one sentence about the multiplicity of substitute sets. Move the extended literature comparison and sufficient beta-min calculation to a remark. For A9, give one sufficient example, such as joint Gaussianity with a sparse candidate projection. Common factors alone do not imply a dense projection. [03_theory.tex, lines 110–133, 185–216 and 274–281, pp. 14–17](/home/fb31/Bayesian-Variable-Selection/_wt/WRITING/Docs/Writing/paper_smcbvs/sections/03_theory.tex:110)
