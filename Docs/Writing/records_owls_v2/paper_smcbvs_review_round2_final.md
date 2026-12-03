# PAPER-DRAFT — Round 2 (FINAL) verification review (consolidated)

- **Date:** 2026-11-28
- **Object:** a frozen snapshot of `Docs/Writing/paper_smcbvs/` taken at WRITING HEAD `cda9d661`, at `.rc_tmp/review_r2_final_20261128/paper_smcbvs/`.
  - `main.pdf` has 44 pages; sha256 `3de2ad0d…1211f97`, byte-identical to the live file when the snapshot was taken.
  - Sources: `main.tex`, `preamble.tex`, `macros.tex`, `refs.bib`, `sections/01–04`, `figures/`.
- **Reviewers.** Both are fresh and independent, worked read-only in one session, and did not take part in Round 1.
  - **[Fable]**: Claude Fable 5.2, high effort (claudeAgent_personal). Thread: [R2 final review — Fable](t3-thread://v2/b18966a3-98dd-4510-a488-d5dfb1650daa/thread:delegated-task:command%3Amcp%3A6fe1d95c-3b6f-484a-95e2-7586424de1fc%3Adelegate-task%3Apaper-draft-r2-final-fable-20261128). Raw review: `.rc_tmp/review_r2_final_20261128/review_fable.md`, reproduced in Appendix A.
  - **[Astra]**: GPT-6.2 Astra, high reasoning (codex). Thread: [R2 final review — Astra](t3-thread://v2/b18966a3-98dd-4510-a488-d5dfb1650daa/thread:delegated-task:command%3Amcp%3A6fe1d95c-3b6f-484a-95e2-7586424de1fc%3Adelegate-task%3Apaper-draft-r2-final-astra-20261128). Raw review: `.rc_tmp/review_r2_final_20261128/review_astra.md`, reproduced in Appendix B.
- **Format:** feedback only. There are no scores, ratings or pass/fail grades.
- **Out of scope.** The following were not re-litigated:
  - the deferred "next" items: Introduction, Discussion, real-data example, proof supplement, new compute, and the same-target sampler ablation;
  - D5 (the inclusion statement of Conjecture 3.6(a)), which stays as ruled by HQ and Theory.
- **Pointers.** `01:` = `sections/01_model.tex`, `02:` = `02_simulations.tex`, `03:` = `03_theory.tex`, `04:` = `04_sim_supplement.tex`; `p.` = page of `main.pdf`.
- **Tags.** **[Both]** = both reviewers raised it independently; **[Fable]** or **[Astra]** = one reviewer only. **⚠ DISAGREE** = the reviewers differ on substance or severity; a lead note says how to resolve it. **Lead-verified** = the Review Task Lead checked the item against the source, the rendered page, the method specification (`Docs/Writing/manuscript/spec/sections/sp4_algorithms.tex`) or the Song & Liang (2015) journal text.

---

## 0. Where the reviewers disagree, with lead resolutions

| # | Topic | [Fable] | [Astra] | Lead resolution |
|---|---|---|---|---|
| X1 | Algorithms 1–2 | Consistent with the prose, Table 1 and the cost formula. | Must-Fix ×2, checked against the method specification: (a) Algorithm 2 enumerates (line 2) before the memory/time preflight (line 3), and has no exit for zero predictors or a constant response; (b) BuildGrid snaps ξ′ to 1 without re-checking progress or the ESS threshold, and never returns the grid. | **Astra is right.** Fable compared the algorithms with the prose only. Lead-verified: the specification checks resources before enumeration (`sp4_algorithms.tex:21–31`) and re-checks `v>u` and ρ ≥ 0.90 after the snap (`:165–172`). p. 1 itself says a constant response returns the empty model, but Algorithm 2 has no such step. Treat (a) as **Must-Fix**. (b) changes the temperature by at most 10⁻¹² but is a mismatch with the specification, so it is a **cheap Must-Fix** (one clause plus `return grid`). |
| X2 | Table 1 cell for the returned list 𝒯 (p. 9), which shows the candidate-set bound | Must-Fix | Polish | **Must-Fix**: it is a factual error in a table. |
| X3 | Table A21 denominator (4,675 vs 4,775) | Polish: note it in the caption | Must-Fix: compute both rates on the same overlap and print 4,675 as the comparison denominator | **Must-Fix**, minimal form: the caption must state that the expected rate uses 4,675 of 4,775 fits. Recomputing on the overlap is preferred if the builder allows it; this uses stored records only, with no new compute. |
| X4 | Song & Liang setting: 03:311 calls A8 "the setting of Theorem 4", while 03:363 says Theorem 4 is "stated there for Gaussian data with omitted predictors" | Must-Fix: internal inconsistency, source not available to Fable | Not raised; notes that A8 allows discrete responses (Song & Liang text checked) | **Fable is right, and the source settles it.** Lead-verified against the journal text (pp. 956–957): Song & Liang's full model (1) is Gaussian linear, the subset model is misspecified only by leaving predictors out, and Theorem 4 assumes their Condition 4, a moment condition. A8 allows any response law, so it **extends** their setting. Fix 03:311, for example: "A8 keeps the moment condition of Theorem 4 of Song & Liang (their Condition 4) but drops their Gaussian linear full model". 03:363 is correct. |
| X5 | Theorem 3.5 rank condition | Not raised | Must-Fix: the theorem lists only a sparse-eigenvalue floor, so the global argmin may not be unique | **Gap in how the statement is written, not in its logic.** 03:263–265 already says the minimiser "is unique when Var(x_C) is nonsingular, as all the results below assume", so the theorem inherits the condition. A reader of the theorem alone does not see it. **Must-Fix (one clause):** add "Var(x_C) nonsingular" to the hypotheses of Theorem 3.5. |
| X6 | "We prove three results" (03:3, 03:385) | Must-Fix: no proof or pointer in the document | Not a finding; the proof supplement is outside the review | **Must-Fix (one sentence), without re-opening the deferral.** Add a pointer such as "Proofs are given in the supplementary material". No proofs are requested. |
| X7 | 03:314–315, "the method is run on at least two predictors", against Section 1's p = 1 enumeration (01:39–40) | Polish | Must-Fix | **Must-Fix (wording):** this is the cross-section consistency check named in the brief. Say the results cover candidate dimensions ≥ 2, and that the one-predictor case is enumerated. |
| X8 | Table A20 coverage | Wrong denominator only | Wrong denominator, plus A20 is two-method (SMC-BVS and ASI) while Table 3 has all six | The denominator is a **Must-Fix [Both]**. **Owner/Lead 2 decision:** A20 is built for two methods (`build_sim_outputs.R:484–497`). The brief described "all-6-method runtime Table 3 & A20", but Table 3 is the six-method table. Either extend A20 from stored records (no new compute) or leave it as SMC-BVS vs ASI, which the caption already says. |

No other substantive disagreements. Where only one reviewer raised a point below, the other did not contradict it.

---

## 1. Overall

- **[Both]** Most Round 1 findings are closed and **nothing regressed**. The remaining defects are local wording, caption, cross-reference, notation and layout fixes, plus one imprecise mathematical claim (the start law) and one false cost bound. **None needs new compute or any deferred item.**
- **[Both]** Numbers check out wherever the reviewers recomputed them; only the text describing them is wrong.
  - [Fable] recomputed every count, percentage, McNemar p-value and runtime it checked against `figures/numbers.tsv` and the generated tables. All match.
  - [Astra] reproduced the full 12,000-fit paired comparison from the checksum-matched Engineering records: 446 / 160 / 90 / 11,304, and 445 / 160 / 90 / 11,224 after dropping the 81 BAS failures. It also reproduced the exact binomial p-values (0.03125, 0.09246, 2.11×10⁻¹¹; overall 1.129×10⁻⁵; S1 1 vs 15 gives 0.000519; retry sensitivity 1 vs 25 gives 8.05×10⁻⁷).
- **[Both]** `main.log` is clean: no undefined references or citations, no overfull boxes. The references on pp. 26–28 are contiguous. Both algorithms fit on p. 7. Figures 1, 2 and A1 and Tables 3, 4 and A17–A21 show no clipping, overlap or legend/caption mismatch.
- **[Both]** Section 3 has no leaks of S1/S2 or of any empirical origin. Theorem and conjecture labels (Theorems 3.1/3.2/3.5, Conjectures 3.4/3.6, Table 5) are correct throughout.
- **Lead note.** The layout bugs (title orphan, displaced equation numbers) show on the rendered pages only, not in the log. Lead-verified on pp. 1–2.

### Must-Fix count after merging (each item counted once)

| Section | Must-Fix |
|---|---|
| Section 1 + scaffold | 9 |
| Section 2 + Appendix A | 9 |
| Section 3 | 8 |

---

## Round 1 closure (merged register)

Status is the merged reading of both reviewers. A Round 1 item is "half-fixed" if either reviewer found a residual defect.

| Round 1 item | Status | Residual (→ Must-Fix item below) |
|---|---|---|
| D1 title and cost framing | Half-fixed [Both] | Title orphan (S1-1); false local-search bound (S1-4). |
| D2 sparsity / unique target | Half-fixed [Astra]; Closed [Fable] | A10 is added and cited. Theorem 3.5 does not state nonsingularity in its own hypotheses (S3-5; ⚠ X5). |
| D3, D6 precision conventions | Closed for the ASI comparison [Both] | "All six cells" is unqualified, and SuSiE leads in four (S2-3). |
| D4 sampler mentions in Section 3 | Closed [Both] | — |
| D5 inclusion statement | Closed by ruling [Both] | Stated in probability, consistent with Song & Liang Corollary 2, p. 957. Astra and the lead checked the journal text. |
| D7 references | Closed except DOI font [Both] | DOIs still print in typewriter face (polish). |
| O1/O4/O5 comparison scope, framing, related work | Closed within scope [Both] | The start-law exactness claim needs qualifying (S1-3). Youssfi & Chopin is still uncited [Fable]. |
| O6 notation | Half-fixed [Fable]; Closed [Astra] | New collisions in Section 3: `v`, `s_C` (S3-1, S3-2). Unused macros remain (polish). |
| O8 Song & Liang over-citation | Closed [Fable] | 13 citations, down from 20. |
| O9 outputs not evaluated | Half-fixed [Fable]; Closed at draft scope [Astra] | The text does not overclaim. No action at this scope. |
| S1.1/S1.4 evidence, unbiasedness, lower limit | Closed [Both] | Both checked the unbiasedness (01:365–369) and the lower-limit event (01:471–480): correct as stated. |
| S1.2/S1.3/S1.5 reproducibility, calibration | Half-fixed [Astra] | Algorithm 2 order and checks; BuildGrid re-check (S1-6, S1-7; ⚠ X1). |
| S1.6 cost | Half-fixed [Both] | Local-search bound (S1-4); no typical grid length cited (polish). |
| S1.7–9 PIP noise, reporting | Half-fixed [Astra] | The "by Monte Carlo chance" inference (S1-8); exact-run list fields (S1-9). |
| S2.1 MPM vs mode score | Half-fixed [Both] | "and the sampler missed it" (S2-6). |
| S2.2 block mechanism | Half-fixed [Astra] | The averaging convention behind 0.38; the "each member lost to the prior" inference (S2-7, S2-8). |
| S2.4/S2.5 runtime | Half-fixed [Both] | A20 denominator (S2-1); 2.2-minute maximum (S2-5); SNR ≤ 1 pooling (S2-4). |
| S2.6 full paired test | Closed, with a new bug [Both] | The "3 of 12" pointer cites A19, which does not show those 12 (S2-2). |
| S2.9 escalation | Half-fixed [Astra]; Closed [Fable] | Table A21 compares unequal populations (S2-9; ⚠ X3). |
| S2.10/S2.11 inventory, SuSiE | Half-fixed [Astra] | The SuSiE local-optimum claim generalises beyond the two settings checked (S2-8). |
| T1 status labels | Closed in labelling [Both] | No proof pointer (S3-3; ⚠ X6). |
| T3/T4 pseudo-truth | Half-fixed [Astra] | Graphical sufficient condition; scope of the Cramér equivalence (S3-6). |
| T5–T7 growth, leakage, A7 | Closed, except phrasing [Both] | Conjecture-3.4 rationale stated as fact (S3-4). |
| T7(f) s₀ = 0 | Open, polish [Fable] | One excluding sentence. |

---

## 2. Section 1 — Model & Sampler + scaffold (`01_model.tex`, `main.tex`, `macros.tex`, `refs.bib`, `preamble.tex`)

### Must-Fix

- **S1-1 [Fable, lead-verified p. 1] Title line break.** The manual `\\` at main.tex:9, combined with automatic wrapping, leaves "selection" alone on line 2. Fix: break as `…for Bayesian\\ variable selection in high-dimensional linear regression`, or drop the manual break.
- **S1-2 [Fable, lead-verified p. 2] Three equation numbers drop to their own line:** (1.5) at 01:89 on p. 2, (1.12) at 01:197–201 on p. 5, and (1.14) at 01:271–274 on p. 6.
  - Fix (1.5) and (1.14): use `\quad` instead of `\qquad`, or move the trailing piece into the text (the w(k) integral; the range 0 ≤ ξ < ξ′ ≤ 1).
  - Fix (1.12): split it with `aligned`.
- **S1-3 [Both] The start law is not "exactly the posterior if the blocks are treated as unrelated"** (01:15–17, 01:154–163, 01:185–195).
  - Why: integrating out the *shared* residual variance couples blocks even under exact orthogonality.
    - [Astra] The full ratio has [(D−a−b)/D] raised to a negative power, while the product uses [(D−a)(D−b)/D²].
    - [Fable] With r₁ = r₂ = 0.3c and n = 100, the correction e^Δ is about e^{10}.
  - Fix: describe the start law as an exactly sampled **product of single-block marginal-likelihood ratios against the empty model**, coupled by the size prior. Say the tempering path restores both the between-block correlation and the coupling through the shared variance. 01:194–195 and 01:216 already say this correctly; bring 01:15–17 and 01:161–163 in line.
  - Also replace "strongly correlated predictors therefore share a block" with "tend to share a block": the cap B can cut a cluster. [Both; Fable lists this as polish.]
- **S1-4 [Both, lead-verified] The local-search cost bound (ℓ_n+K+1){p+K(p−K)} is false when K > p/2** (01:390). k(p−k) peaks at k = p/2.
  - Since K = min(p, ⌊n/2⌋) (01:1.3), the bound fails for S1 settings with n = 1000, p = 500, where K = p and the bound term is 0.
  - Fix: use max_{k≤K} k(p−k), or the simple p + ⌊p²/4⌋.
  - [Astra] Also label the island count per tier and add the initial calibration work after an escalation.
- **S1-5 [Both; ⚠ X2 on severity] Table 1, wrong cell** (01:420–421, p. 9). The Role cell of the 𝒯 row reads "|𝒱| ≤ 40p + 1", which is the candidate-set bound. Fix: move it to the 𝒱 row and give 𝒯 its own role ("the 40p+1 best models by F, Section 1.4").
- **S1-6 [Astra, lead-verified against the specification; ⚠ X1] Algorithm 2 order and early exits** (01:336–340, p. 7).
  - Line 2 enumerates before the line-3 preflight.
  - There is no exit for zero retained predictors or a constant response, although p. 1 promises one.
  - Fix: after dropping constant columns, exit for p = 0 or a constant response; then choose the branch and check its allocation before enumerating or sampling.
- **S1-7 [Astra, lead-verified against the specification; ⚠ X1] BuildGrid** (Algorithm 1, 01:315–321).
  - After the snap `ξ′ ← 1`, re-check `ξ′ > ξ` and `ρ(ξ, ξ′) ≥ 0.90` (fail otherwise), and `return` the grid.
  - Qualify the universal grid claim at 02:172–175 for the pilot fallback, which can contain forced pilot steps.
- **S1-8 [Astra] PIP uncertainty overstated** (01:447, p. 9). The island SD divided by two estimates the SD of the four-island mean on the frozen calibration. A ±2 SE interval that crosses ½ *flags* a threshold decision as sensitive to Monte Carlo variability. It does not show that a predictor is "in or out … by Monte Carlo chance", and it does not diagnose finite-particle bias. Reword as a flag.
- **S1-9 [Astra, lead-verified against the specification] Exact-run list fields** (01:482–485). In the exact branch, pip_𝒯 and mpm_𝒯 are copies of the full-enumeration PIP and MPM; only log Z_𝒯 and the list metadata come from the 40p+1 retained models (`sp4_algorithms.tex:282–284`). State this exception.

### Optional Micro-Polish

- **[Both] Cite typical grid lengths in the cost paragraph** (01:383–395). This is the brief's question, and both reviewers answer yes.
  - Give 4 at SNR 0.5 vs 64–92 at strong S1 signal, and 4–56 across the S2 groups (02:157–158, 02:281–286).
  - [Astra] Do not present 56 as a global maximum.
- **[Fable] Memory constant.** Two p×p doubles are 16p² bytes, not 24p². And 8 GiB / 24 bytes gives p ≈ 18,900, while the text says "about 18,000". Name the third array or correct the constant.
- **[Both] DOI font** (preamble.tex:53–54; pp. 26–28). apacite resets `\urlstyle` to `APACtt`. Use `\AtBeginDocument{\urlstyle{APACsame}}`, or set the style inside the `\doi` redefinition.
- **[Fable] Mode recursion.** State the maximum as over 0 ≤ a ≤ K, and tidy "M₀(a) := 0 for a = 0".
- **[Fable] Floats.** Table 1 lands on p. 9, five pages after its first reference. Multi-line rows in Tables 1–2 need row spacing.
- **[Fable] Housekeeping.** Unused macros (`\tstar`, `\tmin`, `\Rhat`, …); 15 uncited bib entries. These do not print. Youssfi & Chopin is still uncited.

**Checked and found correct.**
- [Both] w(k) and its ratio; (1.8)–(1.9); the DP convolution (1.12) with backward sampling (the probabilities telescope to the model mass, including the size prior) and the max-product mode; ρ in (1.14); the swap and independence acceptance ratios; Ẑ.
- [Both] The unbiasedness statement (01:365–369), conditional on the data and on the independent frozen calibration with uninterrupted final sampling. The text correctly disclaims unbiasedness on the log scale and conditional coverage.
- [Both] The lower limit max{log Z − log 20, log Z_list} keeps its event, because Z_list ≤ Z pointwise.
- [Fable] Coded (θ_S, v) vs raw (β, σ² = s_y² v) notation is consistent within Section 1.
- [Both] p ≥ 2 at 01:39 matches A3, A8 and Theorem 3.5 (the wording at 03:314–315 is a separate item, S3-7).
- [Both] Bibliography entries follow APA 7, apart from the DOI font.

---

## 3. Section 2 + Appendix A + Figures (`02_simulations.tex`, `04_sim_supplement.tex`, `figures/`)

### Must-Fix

- **S2-1 [Both] Table A20 caption: "out of 200 in S1" should read 400** (04:151, p. 44). Each S1 row pools four SNR levels × 100 fits. The builder sums `exact` over all four, and the time quantiles use all four too; Escalated 104 + 108 = 212 of 800. As written the caption doubles the apparent recovery rate. For the six-method coverage question, see ⚠ X8.
- **S2-2 [Both] "3 of the 12 combinations … (Table A19)"** (02:216–217). A19 pools over n and keeps ν; the 12 combinations of support type × n × ρ (pooled over ν) appear only in the ledger (`S2.paired.all.by_bt_n_rho.sig`, numbers.tsv:1178). [Fable] Two of the 12 have no discordant pairs. Fix: add the 12 rows to A19, or drop the table pointer and say that two combinations cannot be tested.
- **S2-3 [Both] "Conditional precision favours SMC-BVS in all six cells"** (02:228) **and "Pooled precision … keeps SMC-BVS ahead in all six cells"** (02:233–234). Both are true against ASI only. SuSiE leads SMC-BVS in four cells on conditional precision (0.880 vs 0.869, 0.986 vs 0.976, 0.994 vs 0.972, 0.981 vs 0.979) and in four on pooled precision. Fix: "over ASI in all six cells" in both sentences, plus one clause noting SuSiE is at or above SMC-BVS in four.
- **S2-4 [Fable] "At SNR ≤ 1 … 10 to 12 minutes" pools a roughly tenfold split at p = 5000** (02:153–154, Table 3). The medians are about 6.7 and 4.9 minutes at SNR 0.5, and 95 and 70 minutes at SNR 1, where 54% of fits escalate (Table A9, numbers.tsv). Fix: report SNR 0.5 and SNR 1 separately in the text, and split or footnote those Table 3 rows.
- **S2-5 [Both] "At most 2.2 minutes at any (n, p) and signal strength"** (02:150–151). True only for the pooled cells of Table 3; the per-setting maximum is 2.9 minutes (SCAD, n = 1000, p = 5000, SNR 0.5, A9). Fix: "in every cell of Table 3", or give 2.9.
  - [Astra, same paragraph] Label the Table 3 counts as submitted data sets and the medians as completed-attempt times (02:115–118; the S2 builder drops missing times).
  - [Astra] At 02:162–165, say "summed attempt runtimes", since the figure excludes waiting between submissions.
- **S2-6 [Both] "S₀ scores higher and the sampler missed it"** (02:130). The reported Ŝ is the MPM, which need not be the top-scoring model, so the clause contradicts the caveat in the next sentence. Fix: drop "and the sampler missed it" and say only that S₀ scored higher in those 4 cases.
- **S2-7 [Astra] Block-average variance** (02:247–253). 0.38 is the mean over the ten positions. For AR(1) with ρ = 0.7, the two end positions have conditional variance 0.51 and the eight interior ones 0.342, giving a mean of 0.376. Call 0.38, and the 0.09 signal ratio derived from it, *position averages*.
  - At 02:221–222, write "negligibly correlated" for spread support at ρ > 0, consistent with 02:28–33.
- **S2-8 [Astra] Residual causal overclaims.**
  - 02:255–258: a comparison of whole-model scores does not show that *each* extra member lost because of the model prior, since the integrated likelihood carries its own Occam penalty. Present it as a plausible explanation.
  - 02:269–275: limit the SuSiE local-optimum inference to the two settings checked with paired warm starts, not to all of n/s₀ ≤ 10 and every default fit.
- **S2-9 [Both; ⚠ X3 on severity] Table A21 unequal denominators.** At S2, n = 100, the non-escalated row compares observed recovery over 4,775 fits with an expected rate standardised over 4,675 (numbers.tsv `esc.S2n=100.not_escalated`; `build_sim_outputs.R:521–535`). Minimal fix: state 4,675 as the comparison denominator in the caption. Preferred fix: compute both rates on the overlap.

### Optional Micro-Polish

- **[Fable] Table A19 caption.** "A failed fit counts as a miss" applies to neither method in the table; delete it.
- **[Fable] 02:204–206.** "At this level" and "per level" are ambiguous: the 26–37 non-empty selections are at ν ≤ 0.14.
- **[Fable] 04:7, 04:15.** "This section" should read "This appendix".
- **[Fable] Escalated S2 fits at n = 50** (4.2% exact vs 6.5% expected) are reported without comment, while S1 says escalated fits are "not less accurate". One clause would reconcile the two.
- **[Fable] Figure 2, lower-right panel.** Crowded but readable; no label overlap.

**Checked and found correct.**
- [Both] Precision conventions in Table 4, A17 and A18: 220/600 × 0.869 ≈ 0.319 and 412/600 × 0.821 ≈ 0.564; A18 restricts to 220 jointly non-empty pairs, giving +0.047.
- [Astra] The largest standard errors in Table 4 match the ledger, using the linearised ratio SE.
- [Both] The full 12,000-fit paired test (A19) is described correctly: counts, the complete-case sensitivity (11,919) and p-values.
- [Fable] Exact recovery and MPM vs mode-score counts in S1 (37/41 vs 4).
- [Both] Figures 1, 2 and A1: legends, markers and captions match the data; no clipping.

---

## 4. Section 3 — Theory (`03_theory.tex`)

### Must-Fix

- **S3-1 [Fable] `v` has two meanings, plus `v̄`.** At 03:29–30, `v` is the coded variance (σ² = s_y² v, as in Section 1); in A4 (03:76), `v ∈ ℝ^p` is a direction vector; Theorem 3.5 (03:281, 284) adds a bound `v̄`. Fix: rename the A4 vector (u or w) and rename `v̄`.
- **S3-2 [Fable] `s_C` has two meanings.** Theorem 3.5 (03:281) sets s_C = |S₀^C|, an exact size; A10 (03:329) and 03:372 use |S₀^C| ≤ s_C, an upper bound. Fix: write s₀^C for the exact size, or say once that the theorem takes equality.
- **S3-3 [Fable; ⚠ X6] "We prove three results"** (03:3, 03:385) with no proof or pointer anywhere in the document. Fix: add one sentence on where the proofs are (for example "in the supplementary material"). No proofs are requested; the supplement stays deferred.
- **S3-4 [Both] Rationale for unproved results stated as fact.**
  - 03:216–218: "Rivals with more nulls than ū_d need no condition: their prior price offsets the noise…" is a step of the argument for Conjecture 3.4. Phrase it as the rationale for the cutoff ("we expect…").
  - [Astra] 03:370–373: say that the selection of proxies is the *conjectured* conclusion under the relevant hypotheses.
- **S3-5 [Astra; ⚠ X5] Theorem 3.5 should list "Var(x_C) nonsingular" in its own hypotheses** (03:277–295). It is stated globally at 03:263–265, but the theorem lists only the sparse-eigenvalue floor (i), and the gloss after it uses Var(x_C)⁻¹.
- **S3-6 [Astra, lead-verified] Graphical sufficient condition and Cramér scope** (03:334–342).
  - Conditional independence of x_O from x_{C∖V} given x_V does not force the *linear* projection γ onto V. Counterexample: x_C = (X, X²) and x_O′β*_O = X² + Gaussian noise. A9 holds, and x_O ⫫ X² | X, yet γ is supported on X², not V = {X}.
  - Fix: add "with (x_C, x_O) jointly Gaussian", or require a conditional mean that is linear in x_V.
  - Cramér's theorem gives only the clause "residual Gaussian and independent of x_C". A9 also carries nonsingularity and A3–A6 for the candidate problem. Narrow "is the same as" accordingly.
- **S3-7 [Both; ⚠ X7 on severity] 03:314–315, "the method is run on at least two predictors"**, against Section 1's p = 1 enumeration (01:39–40). Reword: "these results cover candidate dimensions |C| ≥ 2; the one-predictor case is enumerated (Section 1.3)."
- **S3-8 [Fable; lead-verified against Song & Liang pp. 956–957; ⚠ X4] A8 vs "the setting of Theorem 4"** (03:311). Song & Liang's full model is Gaussian linear, and their Condition 4 is a moment condition on x_s. A8 drops the Gaussian full model, so it *extends* their setting. Reword 03:311 as in X4. 03:363 is correct as written.

### Optional Micro-Polish

- **[Fable] A7:** state |B| ≤ K explicitly.
- **[Fable] Summary of convergence modes** (03:377–381): add that the Conjecture 3.6(a) inclusion holds in probability.
- **[Fable] "Twice its price":** say that this is in units of σ*².
- **[Fable] Constants:** 5(A+1)(s₀+1) log n in Theorem 3.2 vs 3(A+1)(s_C+1) log n in Theorem 3.5. Confirm the difference is intended against Theory final 448d236a; neither reviewer compared with it.
- **[Fable] s₀ = 0:** add one sentence excluding it from the selection result (Round 1 T7(f)).
- **[Fable] Length:** Remark 3.3 is long; the uncorrelated special case could become a footnote.

**Checked and found correct.**
- [Both] pen_n and its d = 1 value; the chord h with λ^{1/2} ≤ h ≤ (2λ)^{1/2} for λ ≤ 3/4; the positive deletion margin keeping A7's denominator positive.
- [Fable] The beta-min sufficiency in Remark 3.3; the A6 bound.
- [Astra] A8 allowing discrete responses through expected Gaussian loss. A10 supplying the candidate sparsity for Conjecture 3.6(b), which closes Round 1 D2.
- [Both, lead-confirmed] The in-probability inclusion in Conjecture 3.6(a) agrees with Song & Liang Corollary 2 (p. 957) and remark (c) (p. 958).
- [Both] The sampler is mentioned once (03:10). Cross-section notation (P_x, R_n, λ_n, σ² coded vs raw) is consistent, apart from S3-1 and S3-2.

---

## Reviewer-declared limits

- **Proofs:** neither reviewer audited them. Theorems were checked for how they are stated, their assumptions and the visible algebra.
- **Theory final 448d236a:** neither reviewer diffed Section 3 against it.
- **[Fable]** No access to Song & Liang or Narisetty & He. It viewed 26 of 44 pages as images; the rest from text extraction and the clean log.
- **[Astra]** Checked Song & Liang pp. 951 and 957–958 and §4.2 in the local publisher-text extraction. Rendered pp. 7, 13–16, 26–28, 34 and 42–44. Used the Engineering records for the paired test. Did not rerun fits or check every bibliographic field against the publisher.
- **Lead:** checked X1, X4, X5, X6 and S1-4 against the source, the method specification and the Song & Liang journal text, and rendered pp. 1–2. Did not audit the R builders beyond the lines the reviewers cited.

---

## Appendix A — [Fable] raw review (verbatim)

## Round 2 (final) verification review: reviewer Fable

Object: frozen snapshot `paper_smcbvs/` (main.pdf, 44 pages, sha256 3de2ad0d…1211f97 confirmed).
Pointers: `01:` = sections/01_model.tex, `02:` = 02_simulations.tex, `03:` = 03_theory.tex, `04:` = 04_sim_supplement.tex; `p.` = page of main.pdf.
Verification tags: [source] = read the .tex; [render] = looked at the rendered page; [recomputed] = recomputed from figures/numbers.tsv, the generated tables, or by hand.

### Overall

Most Round 1 findings are closed. What remains is a short list of local defects. None needs new compute or any of the deferred items.

- **Section 1** has 5 Must-Fix items: one imprecise mathematical claim about the start law, one false cost bound, one misplaced table cell and two layout bugs (the title, and three displaced equation numbers).
- **Section 2 and Appendix A** have 6 Must-Fix items, all wording, caption or cross-reference errors against numbers that are themselves correct. Every count, percentage, McNemar p-value and runtime I recomputed matches the tables and numbers.tsv.
- **Section 3** has 5 Must-Fix items: two notation collisions, a claim of proof with no proof or pointer in the document, an inconsistent description of the Song and Liang setting, and unproved proof-step claims about Conjecture 3.4 stated as fact.

The log is clean: no undefined references or citations, no overfull or underfull boxes, and BibTeX reports no warnings. The displaced equation numbers do not show up in the log, so they were found only on the rendered pages.

Things I checked and found correct:

- **Section 1 [source, recomputed]:** the model-prior weight w(k) = 1/(2·C(2p−1,k)) and its ratio; the marginal likelihood (1.9) and conditional posterior (1.8); the orthogonal-column price (Occam term exactly ½ log n); the DP recursion (1.12) with backward sampling and the max-product mode; the ESS ratio ρ in (1.14); the neighbour-swap and independence-move acceptance ratios; the estimator Ẑ; the unbiasedness statement (01:365–369) and the lower-limit statement (01:471–480).
- **Algorithms 1–2 [source, render p.7]:** consistent with the prose, with Table 1 and with the cost formula.
- **Coded vs raw notation:** (θ_S, v) and (β, σ² = s_y² v) are used consistently within Section 1.
- **p ≥ 2:** consistent between 01:39 and A3, A8 and Theorem 3.5.
- **References [render pp. 26–28]:** contiguous, and the entries follow APA 7 apart from the DOI font noted below.
- **Figures 1, 2, A1 and Tables 3, 4, A10, A16–A21 [render]:** no clipping or overlap; legends and captions match the content.

### Round 1 closure

Only items that are not fully closed get more than a line.

| Round 1 item | Status | Pointer and note |
|---|---|---|
| D1 title and cost framing | Closed | main.tex:9; cost paragraph 01:383–395. New layout bug in the title (Section 1, Must-Fix 1). |
| D2 missing sparsity assumption | Closed | A10 added (03:328–330) and cited in Conjecture 3.6(b) (03:352). |
| D3 conditional precision | Closed | 02:228–239, Tables A17/A18 put the cost beside it. New wording bug against SuSiE (Section 2, Must-Fix 3). |
| D4 | Closed | |
| D5 Conjecture 3.6(a) inclusion | Closed by ruling | Stated "in probability" (03:349), consistent with 03:368. |
| D6 | Closed as reworded | 02:84–86. I could not check the source. |
| D7 references | **Half-fixed** | Bibliography is unbroken, but DOIs still print in typewriter font (Section 1, polish). |
| §1.1 end-to-end claim | Closed within scope | Disclaimer at 02:69–71. |
| §1.2, 1.3, 1.7 | Closed | main.tex:34–42; Appendix A numbering. |
| §1.4 | Closed within scope | 01:13–21. |
| §1.5 | Closed | 01:156–163. Youssfi and Chopin is still in refs.bib but uncited. |
| §1.6 notation | **Half-fixed** | Mostly consistent, but a new `v` collision in Section 3 (Section 3, Must-Fix 1); unused macros remain. |
| §1.8 Song and Liang over-citation | Closed | 13 citations in Section 3, down from 20. |
| §1.9 outputs not evaluated | **Half-fixed** | A7 link added (02:263–264). Evidence, lower limit and the returned list are still not evaluated in Section 2; the text does not claim otherwise. |
| §2.1–2.5, 2.7–2.9 | Closed | 01:73–81; 01:174–210; Algorithm 1; 01:236–261, 371–381; 01:446–447; Table 1 caption. |
| §2.6 cost | **Half-fixed** | Paragraph added, but the local-search bound is wrong (Section 1, Must-Fix 4) and no typical T is given. |
| §3.1 MPM vs mode score | **Half-fixed** | 02:130 still says "the sampler missed it" (Section 2, Must-Fix 6). |
| §3.2–3.4, 3.7–3.8, 3.10–3.11 | Closed | 02:133–137, 162–165, Table A20; 04:7–13; 02:269–275. |
| §3.5 runtime summaries | **Half-fixed** | "SNR ≤ 1" pools two very different settings at p = 5000 (Section 2, Must-Fix 4). |
| §3.6 full paired test | Closed, with a new bug | Counts and tests are right; the "3 of 12" sentence cites a table that does not show it (Section 2, Must-Fix 2). |
| §3.9 escalation | Closed | Table A21. Triggers are recorded for 719 of 5,214 escalations only, which the text states. |
| §4.1 theorem vs conjecture labels | Closed in labelling | No pointer to the proofs (Section 3, Must-Fix 3). |
| §4.2–4.6, 4.8–4.11 | Closed | |
| §4.7 | Closed except (f) | The s₀ = 0 case of the selection result is still not covered (Section 3, polish). |

Nothing regressed.

### Section 1 (Model & Sampler + scaffold)

#### Must-Fix

1. **Title line break (main.tex:9; p.1) [render].** The manual `\\` plus automatic wrapping leaves "selection" alone on a line. Fix: break as `…for Bayesian\\ variable selection in high-dimensional linear regression`, or remove the manual break.

2. **Three equation numbers pushed off their line [render pp. 2, 5, 6].** The displays are too wide, so the tag drops to its own line below: (1.5) at 01:89, (1.12) at 01:197–201, and (1.14) at 01:271–274. Fix: for (1.5) and (1.14) replace `\qquad` with `\quad` or move the last piece (the integral for w(k); the range 0 ≤ ξ < ξ′ ≤ 1) into the following text; split (1.12) over two lines with `aligned`.

3. **The start law is described as exact for unrelated blocks; it is not (01:15–17, 01:161–163) [source, recomputed].** The text says the start law "computes exactly the posterior that results if the blocks are treated as unrelated", and that the path "removes that assumption". With v integrated out, Δ(S) ≠ 0 even when the blocks are exactly orthogonal, because all blocks share one residual variance.
   - Check: two orthogonal predictors in different blocks, c = 2b₀ + y′y, reductions r₁, r₂. Then e^Δ = [(c − r₁ − r₂)c / ((c − r₁)(c − r₂))]^{−(a₀+n/2)}. With r₁ = r₂ = 0.3c and n = 100 this is about e^{10}.
   - Fix: say the start law multiplies exact block-wise Bayes factors against the empty model, and that the path restores both the between-block correlation and the coupling through the shared variance. Lines 01:194–195 and 01:216 already say this correctly.

4. **Local-search cost bound is false for K > p/2 (01:390) [recomputed].** The bound (ℓ_n + K + 1){p + K(p − K)} uses K(p − K) as the largest swap neighbourhood, but k(p − k) is maximised at k = p/2. Example: p = 100, n = 1000 gives K = 100 and a bound term of 100, while a model of size 10 has 100 + 10·90 = 1000 neighbours. Fix: replace K(p − K) with max_{k ≤ K} k(p − k), or with K·p.

5. **Table 1, wrong cell (01:420–421; p.9) [source, render].** The Role cell of the row for the returned list 𝒯 reads "|𝒱| ≤ 40p + 1", which describes the candidate set. Fix: move that bound to the 𝒱 row and give 𝒯 its own role ("the 40p + 1 best models by F, Section 1.4").

#### Optional Micro-Polish

- **Cost paragraph should cite typical grid lengths.** Yes: Section 2 reports medians from 4 steps up to 64–92 in S1 and 4–56 in S2 (02:157–158, 02:284–285). One forward reference in the cost paragraph makes the T·N·p term concrete.
- **Memory figure (cost paragraph).** "24p² bytes" is given next to two named p × p matrices, which is 16p² in doubles; and 8 GiB / 24 bytes gives p ≈ 18,900, where the text says "about 18,000". Name the third array or fix the constant.
- **Mode recursion.** State the maximum as over 0 ≤ a ≤ K, and tidy "M₀(a) := 0 for a = 0".
- **"Strongly correlated predictors therefore share a block."** Not true when a correlated cluster larger than B is cut; add "when the cluster fits in a block".
- **DOI font (preamble.tex:53–54; pp. 26–28) [render].** `\urlstyle{same}` is overridden because apacite resets the style to `APACtt`. Fix: `\AtBeginDocument{\urlstyle{APACsame}}`, or set the style inside the `\doi` redefinition.
- **Float placement.** Table 1 lands on p.9, five pages after its first reference; multi-line rows in Tables 1–2 have no extra row spacing.
- **Housekeeping.** Unused macros in macros.tex (`\tstar`, `\tmin`, `\Rhat` and others); 15 uncited entries in refs.bib (harmless, since they do not print).

### Section 2 + Appendix A + Figures

#### Must-Fix

1. **Table A20 caption gives the wrong denominator (04:151) [source, recomputed].** "exact recovery (out of 200 in S1 …)": each S1 row pools all four SNR levels, which is 400 fits. The build script sums `exact` over `method == m & n == nn`, and the Escalated column (104 + 108 = 212) is likewise out of 800. Fix: "out of 400 in S1".

2. **"3 of the 12 combinations … (Table A19)" cites a table that does not show it (02:216–217) [source, recomputed].** Table A19 is by ν × support type × ρ pooled over n. The 12 combinations of support type, n and ρ pooled over ν appear only in numbers.tsv (line 1178), and two of the 12 have no discordant pairs. Fix: add the 12 rows to A19, or drop the table citation and say the two empty combinations are untestable.

3. **"In all six cells" is true against ASI but not SuSiE (02:228, 02:233–234) [recomputed from Tables 4 and A17].** SuSiE is ahead of SMC-BVS in four cells on conditional precision (0.880 vs 0.869, 0.986 vs 0.976, 0.994 vs 0.972, 0.981 vs 0.979) and in four on pooled precision (0.881 vs 0.858, 0.984 vs 0.963, 0.993 vs 0.963, 0.984 vs 0.979). Fix: write "over ASI in all six cells" in both sentences, and add one clause that SuSiE is at or above SMC-BVS in four.

4. **"At SNR ≤ 1 … 10 to 12 minutes" hides a tenfold split at p = 5000 (02:153–154, Table 3) [recomputed from Table A9 and numbers.tsv].** The medians are 6.7 and 4.9 minutes at SNR 0.5, and 95 and 70 minutes at SNR 1, where 54% of fits are escalated. The pooled median describes neither setting. Fix: report SNR 0.5 and SNR 1 separately in the text, and split or footnote the Table 3 rows.

5. **"At most 2.2 minutes at any (n, p) and signal strength" (02:150–151) [recomputed].** True for the pooled cells of Table 3 only. The largest per-setting median is 2.9 minutes (SCAD at n = 1000, p = 5000, SNR 0.5, Table A9). Fix: "in every cell of Table 3", or use 2.9.

6. **"S₀ scores higher and the sampler missed it" (02:130) [source].** The selection is the median probability model, which need not be the highest-scoring model even when sampling is exact. The next sentence gives this caveat, so the two contradict each other. Fix: delete "and the sampler missed it".

#### Optional Micro-Polish

- **Table A21:** the "expected" value for non-escalated S2 fits at n = 100 is standardised over 4,675 of 4,775 fits; say so in the caption.
- **Table A19 caption:** "A failed fit counts as a miss" applies to neither method in the table (no SMC-BVS or ASI fit failed); delete it.
- **02:204–206:** "at this level" and "per level" are ambiguous. The 26–37 non-empty selections are at ν ≤ 0.14; at ν = 0.25, k = 75.
- **04:7, 04:15:** "This section" should read "This appendix".
- **Escalated fits in S2 at n = 50:** 4.2% exact against 6.5% expected is reported without comment, while S1 says escalated fits are "not less accurate". One clause would square the two.
- **Figure 2, lower-right panel:** crowded but readable; nothing overlaps a label.

### Section 3 (Theory)

Labels are correct throughout: Theorems 3.1, 3.2 and 3.5; Remark 3.3; Conjectures 3.4 and 3.6; Assumptions A1–A10; Table 5. No heading or table entry calls a conjecture proved. There are no leaks of S1/S2 or of any empirical origin, and the sampler is mentioned once (03:10). The algebra I re-derived is correct: pen_n and its d = 1 value, the chord h with λ^{1/2} ≤ h ≤ (2λ)^{1/2} for λ ≤ 3/4, the beta-min sufficiency in Remark 3.3, and the A6 bound.

#### Must-Fix

1. **Symbol `v` has two meanings, plus `v̄` [source].** At 03:29–30, v is the coded variance draw (σ² = s_y² v, as in Section 1). In A4 (03:76), v ∈ ℝ^p is a direction vector. Theorem 3.5 (03:281, 284) adds a bound v̄. Fix: rename the A4 vector (for example u or w) and rename v̄.

2. **`s_C` has two meanings [source].** Theorem 3.5 (03:281) sets s_C = |S₀^C| ≥ 1, an exact size. A10 (03:329) uses |S₀^C| ≤ s_C, an upper bound, and 03:372 uses the bound sense. Fix: write s₀^C for the size and keep s_C for the bound, or state once that the theorem takes equality.

3. **"We prove three results" with no proof or pointer (03:3, 03:385) [source].** The document has no proof, sketch or reference to where the proofs are. The proof supplement is deferred and I am not asking for it, but as written the text claims something only the supplement supports. Fix: one sentence saying where the proofs are or will be (for example "Proofs are in the supplementary material").

4. **The Song and Liang setting is described two ways [source].** 03:311 says A8 "is the setting of Theorem 4 of Song & Liang: a fixed subset of predictors with finite second moments". 03:363 says Theorem 4 and Corollary 2 are "stated there for Gaussian data with omitted predictors", and Table 5 says "any response law". If their result is Gaussian, A8 extends their setting; it is not their setting. Fix: reword 03:311 to "A8 extends the setting of …" or reconcile both lines against the source.

5. **Proof-step claims about Conjecture 3.4 stated as fact (03:210–218) [source].** For example: "Rivals with more nulls than ū_d need no condition: their prior price offsets the noise". These are steps of an argument for a statement that is not proved. Fix: prefix with "we expect" or "in the argument we have in mind".

#### Optional Micro-Polish

- **03:314–315 vs 01:39–40:** "the method is run on at least two predictors" reads as a property of the method, but Section 1 enumerates p = 1. Word it as a convention of this section.
- **A7:** state |B| ≤ K explicitly.
- **Modes of convergence (03:377–381):** the summary omits that the Conjecture 3.6(a) inclusion is in probability.
- **"Twice its price":** say that this is in units of σ*².
- **Constants:** the set-size bound is 5(A+1)(s₀+1) log n in Theorem 3.2 and 3(A+1)(s_C+1) log n in Theorem 3.5. If the difference is intended, no change; I could not check it against the Theory final.
- **s₀ = 0:** still not covered by the selection result (Round 1 §4 item 7f); one sentence excluding it would close this.
- **Length:** Remark 3.3 is long for a remark; the uncorrelated special case could move to a footnote.

### Reviewer-declared limits

- **Sources.** I had no access to Song and Liang (2015) or Narisetty and He (2014). I could not check the pin-cites (p. 951, pp. 957–958), the mode of convergence in their Corollary 2, their Theorem 4 setting, or Condition 4.4. Section 3 Must-Fix 4 is an internal inconsistency; which of the two descriptions is right I cannot say.
- **Proofs.** None were available, so the three theorems are checked only for statement consistency and for the algebra visible in the text.
- **Theory final (448d236a).** I did not compare Section 3 against it.
- **Numbers.** Checks are against figures/numbers.tsv and the generated tables, not against the replicate-level records.
- **Bibliography.** Entries were checked for form and from memory, not against publisher pages.
- **Pages viewed as images:** 1, 2, 3, 5, 6, 7, 8, 9, 11, 13, 14, 15, 16, 22, 24, 25, 26, 27, 28, 29, 34, 35, 41, 42, 43, 44 (26 of 44). For the rest I relied on the text extraction and the clean log. A displaced equation number on an unviewed page of Section 3 would show in the text extraction, and none did.


## Appendix B — [Astra] raw review (verbatim)

### Overall

#### Must-Fix

Section 1 has six findings, Section 2 and Appendix A have seven, and Section 3 has four. The principal issues are the interpretation of the block start, the S1 recovery denominator in Table A20, and the assumptions behind the projected coefficients in Theorem 3.5. Findings are counted once, in their owning section.

#### Optional Micro-Polish

The references are contiguous on pp. 26–28. Both algorithms fit on p. 7. Figures 1, 2 and A1 have readable axes and legends, and the tables inspected have no clipped columns. The dense paired-precision table on p. 42 fits above the folio.

### Round 1 closure

#### Must-Fix

Pointers below are to the frozen manuscript. O1–O9 denote the nine substantive overall items in the Round 1 report. S1, S2 and T denote the numbered substantive items in its three section reviews. The itemized corrections follow this register.

|Round 1 item|Status and verification|
|---|---|
|D1, O3, S1.6, title and cost|Half-fixed. The title names the block start, and the cost paragraph now counts scores, memory and limiting resources. One search bound needs correction (01_model:383–395).|
|D2, T2, retained sparsity and unique target|Half-fixed. A10 directly bounds candidate support, and Conjecture 3.6(b) invokes it with constants depending on that bound (03_theory:321–359, 370–372). The separate Theorem 3.5 omits the full-rank assumption invoked by its setup.|
|D3, D6, S2.3, precision|Closed for the comparison with ASI. Table 4 gives empty counts, A17 gives all four conventions, A18 gives paired denominators and standard errors. The ranking reverses as described. Song & Liang §4.2 defines the rates for a selected model, as 02_simulations:84–90 now says.|
|D4, O7, T10–11, scope and labels|Closed for printed scope. One opening sampler note, no closing sampler discussion, no empirical origins or S1/S2 leakage in theory. Appendix A avoids the previous S1/S2 label collision (main.tex:14–22, 03_theory:3–11, 377–396). D5 inclusion retained as directed.|
|D7, O2, references|Closed for the split bibliography, author initials, publisher locations and Article 84 (rendered pp. 26–28). Zellner–Siow, MC3 and extended BIC have citations. DOI typography remains optional.|
|O1, O4–5, comparison scope and framing|Half-fixed. 02_simulations:65–72 explicitly compares complete procedures. 01_model:13–21, 149–163 defines SMC-BVS and compares split-and-merge, binary-space SMC and block-diagonal computation. Its new account of what is exact needs the qualification below.|
|O6, notation|Closed for substantive scale collisions. 01_model:42–57, 112–134 and 03_theory:24–40, 156–185 consistently distinguish coded and raw variances, fitted intercept, predictor law, residual signal and leakage. The two Occam expressions are reconciled at 03_theory:169–173.|
|O8–9, positioning and links|Closed at draft scope. The section compares other priors and designs (03_theory:127–129, 220–236, 247–250, 373–375). Section 2 links the weak block case to the deletion margin. The evidence and diagnostics have distinct uses (pp. 9–11, 15, 18).|
|S1.1, S1.4, evidence and stopping|Closed for the mathematical claim. 01_model:73–81, 358–369 and the evidence paragraph on p. 10 distinguish the working-model normalizer, the uninterrupted estimator, and the per-attempt limit. The positive list bound holds for every realized list. Algorithm 2 still omits two stop checks.|
|S1.2, S1.3, S1.5, reproducibility|Block construction, convolution, backward sampling, max-product, swap ratio, caps and final search scan are closed (01_model:174–221, 236–261, 371–381). Calibration is half-fixed. The pilot, candidates, diagnostic islands, tier changes and fallback are specified, but the final accepted-step check is missing on p. 7.|
|S1.7–9, reporting, PIP noise and defaults|Closed for the distinction between the reported MPM and stored mode, and for the SE recipe and disclosure of untested budgets (pp. 8–10). Half-fixed for interpretation of an individual near-threshold PIP, below. No per-fit flag or separate sensitivity study is demonstrated.|
|S2.1–2, MPM attribution and block mechanism|Half-fixed. The within-fit counts and score ordering are separate (02_simulations:127–131, 246–268). Two causal/algorithmic inferences remain stronger than those counts. The numerical block example needs its averaging convention.|
|S2.4–5, retries and runtime|Half-fixed. The ten reruns, seeds, hardware, alternative scoring and time charged for the first attempt appear on pp. 14–15. Table 3 gives six methods and separates signal bands, A9 and A16 give setting-level medians. A20 is still two-method and its S1 denominator is wrong.|
|S2.6–7, paired comparisons and counts|Closed for the S1 800-fit denominator, 14-fit difference, S2 all-pairs comparison, complete-case sensitivity and signal-specific reversals (pp. 13–17, 43). One table pointer and one runtime maximum still need correction.|
|S2.8, competitor settings|Closed for the documented configurations. 02_simulations:45–72 states the departures, prior scale, preprocessing, CV objective, software versions and reuse of ASI settings.|
|S2.9, escalation and warnings|Half-fixed. Counts and partial trigger coverage are reported (02_simulations:281–293). Table A21 has one comparison on unequal populations.|
|S2.10–11, inventory and SuSiE|Inventory closed (04_sim_supplement:5–19). The warm-start result names two settings and distinguishes objective and recovery, but its opening generalization remains (02_simulations:269–275).|
|T1, T8–9, status, quantification and comparison|Closed for theorem/conjecture labels, thresholds and fixed hyperparameters, comparison of rates and tuning, and removal of internal IDs (03_theory:3–11, 109–129, 137–154, 239–250, 344–396). The proof supplement remains outside this review.|
|T3–4, pseudo-truth|Closed for expected Gaussian loss, finite-KL qualification, i.i.d. sampling and common predictor marginal (03_theory:254–275). Gaussian residuals and sparse projection are separate assumptions. One graphical sufficient condition still needs qualification.|
|T5–7, growth, leakage and A7|Closed for logarithmic working sets, log p = O(log n), coefficient-dependent leakage, candidate sizes in the beta-min remark, positive denominator, feasible true support and the sequence-dependent threshold (03_theory:62–96, 165–236). Results about nonempty support now explicitly require it. The multiplicity explanation still speaks as if a conjectural trade-off had been established.|

#### Optional Micro-Polish

The new Appendix A grids put the two sample sizes side by side. Figure 1 offsets markers. Figures 2 and A1 distinguish the three largest signals by size and ring the endpoint. The captions explain that paths connect separate settings. No further visual changes are necessary for those Round 1 points (pp. 13, 16, 34–41).

### Section 1 (Model & Sampler + scaffold)

#### Must-Fix

1. **Specify what the start law factors.** The opening and comparison to exact block-diagonal computation imply that simply making blocks uncorrelated gives the exact posterior in (1.11) (01_model:15–18, 154–163, 185–195). With orthogonal blocks, determinant contributions factor, but integration over the *shared* variance leaves one nonlinear residual factor. Writing single-block fit gains as a and b and the null residual quantity as D, the full ratio contains [(D−a−b)/D] to a negative power. The product uses [(D−a)(D−b)/D²] to that power. They differ even under exact orthogonality. Describe an exactly sampled **product of single-block marginal-likelihood ratios** coupled by the size prior. Scores relative to the empty model are exact for models contained in one block. The marginal distribution of the block in the joint posterior is a different object. Also replace “therefore share a block” by “tend to share a block,” since the cap can separate tied or highly correlated predictors. Verified from (1.9)–(1.13).
2. **Restore the two early checks in Algorithm 2.** At 01_model:336–340 (p. 7), constant responses reach division by zero, and enumeration returns before the memory/time preflight. After dropping constant columns, exit for zero retained predictors or a constant response, then determine the branch and check its allocation before enumeration or sampling. Verified against 01_model:35–45 and the cited method specification, sp4_algorithms.tex:21–31.
3. **Validate BuildGrid after snapping the endpoint.** Algorithm 1 line 19 (01_model:315–321) can replace an accepted point below 1 by 1 even when that step violates the ESS condition. The specification checks strict progress and the ESS threshold again before appending. Add both checks, return the completed grid explicitly, and qualify the universal grid claim at 02_simulations:172–175 for pilot fallback. The fallback can contain forced pilot steps. Verified against sp4_algorithms.tex:165–172 and the tier-1 rule.
4. **Correct the upper bound on local-search work.** At 01_model:383–395 the maximum of k(p−k) on 0≤k≤K need not be K(p−K). For example, K=p makes the latter zero, while a half-full model has about p²/4 swaps. Use p+max over k≤K of k(p−k) for a scan, or the simple upper bound p+floor(p²/4). Label the island count per tier and add the initial calibration work when escalating. Verified by counting deletions, admissible additions and swaps.
5. **Qualify the PIP uncertainty statement.** The island SD divided by two estimates the standard deviation of the four-island average on the frozen calibration. A two-SE interval crossing 1/2 flags a threshold decision sensitive to sampling variability. It does not establish that a predictor is “in or out ... by Monte Carlo chance,” or diagnose finite-particle bias (01_model, p. 9, paragraph following (1.16)). Replace the categorical inference with that flag interpretation.

6. **Correct the exact-run list outputs.** 01_model:482–485 says the list fields are computed from the top 40p+1 models. In the exact branch, list PIPs and the list MPM are copies of the full-enumeration PIPs and MPM. Only the list evidence and list metadata come from the retained store. These can differ when enumeration is feasible but the store truncates. Verified in the method specification sp4_algorithms.tex:282–284 and the cited evidence-fix implementation, designer_B/evidence_fix/core/v3_run.R:288–294. State this branch exception.

#### Optional Micro-Polish

- Cross-reference observed grid lengths in the cost paragraph (01_model:383–395). Use **4–56 in the reported S2 groups** and **4 at SNR 0.5 versus 64–92 at strong S1 signal**, rather than giving 56 as a global upper endpoint (02_simulations:157–158, 281–286 and figures/numbers.tsv).
- Table 1, p. 9, gives the bound on the calibration candidate set in the row for the returned list. Change the role cell to the bound on the returned list. On pp. 26–28 the DOIs still look monospaced despite preamble.tex:53–54. This is typographical. The journal, volume, issue, article number, publisher location changes and DOI-link form in the entries checked are consistent with the requested bibliography revisions.

The size convolution, backward probabilities and max-sum recursion in 01_model:196–210 agree algebraically. The backward probabilities telescope to the stated model mass, including the total-size prior. The four-island evidence estimate on its original scale, conditional on data and independent frozen calibration with uninterrupted final sampling, has the stated unbiasedness property. Taking the maximum with list mass preserves the lower-limit event because list mass is bounded by Z pointwise. Neither conditional-on-issue coverage nor unbiased log evidence follows, and the text now says so.

### Section 2 + Appendix A + Figures

#### Must-Fix

1. **Fix Table A20's denominator and method coverage.** The S1 rows each pool four SNRs with 100 fits each, hence 400 per method, not 200 (04_sim_supplement:150–156, p. 44). For example, the first SMC-BVS row has 187 successes out of 400. A denominator of 200 describes strong-signal-only recovery for these two methods, but the builder sums over all four SNRs and the time quantiles also use all four. Table 3 includes six methods. A20's builder explicitly loops over SMC-BVS and ASI (build_sim_outputs.R:484–497). For six-method A20 coverage, add the four other methods using the stored records, distinguishing failed or censored BAS submissions from time to a completed fit.
2. **Use comparable denominators in Table A21.** At S2, n=100, the non-escalated row compares observed recovery over 4,775 fits with an expected rate standardized over only 4,675. A setting with no escalated comparison fit drops out of the expected column alone. Retain all 4,775 in descriptive columns, but calculate both comparative rates on the same overlap and print 4,675 as the comparison denominator. Verified from figures/numbers.tsv, entry esc.S2n=100.not_escalated, and build_sim_outputs.R:521–535. The cited escalated comparisons themselves have full coverage.
3. **Remove residual diagnostic overclaims.** “The sampler missed it” (02_simulations:129–131) does not follow from a reported MPM scoring below the truth. The truth could have been visited and a different MPM reported. Say that the truth scored higher in the four cases. At lines 255–258 the comparison between whole model scores does not establish that *each* additional member lost specifically because of the model prior. The integrated likelihood includes its own Occam penalty. Describe the noise and penalties as a plausible explanation. Likewise at lines 269–275 limit the SuSiE local-optimum inference to the two checked settings and paired warm starts. The broader condition n/s₀≤10 and a diagnosis for every default fit go beyond the comparison.
4. **Distinguish SNR groups from individual runtime cells.** 02_simulations:150–152 says 2.2 minutes is the maximum at any size and signal strength. A9 has 2.9 minutes for SCAD at (1000,5000), SNR 0.5. Specify the Table 3 pooled signal bands, or give 2.9 for per-setting medians. At 02_simulations:115–118 label the Table 3 counts as submitted data sets and its medians as completed-attempt times where available (the S2 builder uses missing-time removal, lines 463–466). At lines 162–165 describe summed attempt runtimes, since the calculation excludes waiting between submissions.
5. **Identify the block-average variance.** At 02_simulations:247–253, 0.38 is the average across the ten positions. For AR(1) with ρ=0.7 the two ends have conditional variance 0.51 and each of eight interior positions has 0.51/1.49≈0.342. Their mean is 0.376. Describe 0.38 and the derived 0.09 signal ratio as position averages (verified algebraically and against build_sim_outputs.R:351). At lines 221–222 use “negligibly correlated” for spread support at positive ρ, consistent with lines 28–33.
6. **Correct the pointer for the 3-of-12 comparison.** The result at 02_simulations:216–217 is pooled over ν, retaining n. Table A19 instead pools over n and retains ν in its subgroup rows. Remove that pointer from this sentence or append the twelve subgroup comparisons. The ledger key S2.paired.all.by_bt_n_rho.sig supplies the count. The pooled McNemar tests printed in A19 are correctly described.
7. **Identify the comparator in the precision headline.** At 02_simulations:228, conditional precision favours SMC-BVS in all six cells *against ASI*. As an unrestricted statement about the six-method table it is false. For example, at ν=2.07 on spread support SuSiE has 0.880 versus 0.869 for SMC-BVS (A17). Put “over ASI” in the opening sentence.

#### Optional Micro-Polish

Table 4 and A17 reconcile the different precision conventions. For spread support at ν=2.07, 220/600 × 0.869 ≈ 0.319, compared with 412/600 × 0.821 ≈ 0.564. A18 restricts this contrast to 220 jointly nonempty pairs and gives +0.047. Table 4's largest standard errors match the ledger, and the builder linearizes the conditional-precision ratio with setting-specific variances (build_sim_outputs.R:244–255).

I paired the two procedures by setting and replicate in the checksum-matched Engineering records. In S2, 446 both succeeded, 160 only SMC-BVS succeeded, 90 only ASI succeeded, and 11,304 both missed, totaling 12,000. Removing 81 BAS failures leaves 445, 160, 90 and 11,224. The exact two-sided binomial probabilities from discordant counts are 0.03125, 0.09246 and 2.11×10⁻¹¹ at the three strongest levels, and 1.129×10⁻⁵ overall. S1's 1 versus 15 gives 0.000519. The retry sensitivity of 1 versus 25 gives 8.05×10⁻⁷. Figures 1, 2 and A1 and Tables 3, 4, A17–A21 have no visual overlap affecting these readings.

### Section 3 (Theory)

#### Must-Fix

1. **State the rank condition used by Theorem 3.5.** 03_theory:263–265 says all results assume nonsingular candidate covariance. Theorem 3.5 (lines 277–295) imposes a sparse eigenvalue floor only, and the following interpretation uses the ordinary inverse of the full covariance. For large candidate dimension a single exact relation involving many columns can coexist with every required small submatrix being well conditioned. As written the global argmin can then have multiple supports. Add full nonsingularity explicitly to this theorem's hypotheses, or define the uniquely identifiable sparse representation throughout and revise the inverse formula accordingly.
2. **Narrow the graphical sufficient condition and Cramér equivalence.** At 03_theory:334–342, conditional independence given a few candidates does not by itself force the *linear* projection to be supported on them. For example, let X be bounded continuous, a second candidate be X², and omitted signal be X² plus independent Gaussian noise. Given X the omitted variable is conditionally independent of the second candidate, but its linear regression uses X². Qualify the separator argument by joint Gaussianity or an appropriate linear conditional mean. Cramér's theorem characterizes only the independent-Gaussian residual clause under A1, not the nonsingularity and A3–A6 clauses also in A9. Limit the claimed equivalence accordingly.
3. **Qualify explanatory claims attached to conjectures.** 03_theory:216–218 gives a categorical explanation that larger rivals' penalties offset their gains. A7 imposes no condition on these rivals, but the resulting selection control is conjectural. Phrase the offset as the rationale for the cutoff. Likewise lines 370–373 should say that selection of proxies is the conjectured conclusion under the relevant selection hypotheses. The opening, environments and Table 5 otherwise distinguish Theorems 3.1/3.2/3.5 from Conjectures 3.4/3.6 correctly.
4. **Distinguish the theoretical dimension restriction from the algorithm's domain.** 03_theory:314–315 states that the method is run on at least two predictors. Section 1 explicitly implements one-predictor enumeration (01_model:35–40). Say that these results cover candidate dimensions of at least two, and that the one-predictor case is enumerated.

#### Optional Micro-Polish

The geometric factor in A7 is the capped chord length for cosine √(1−λ), and the positive deletion margin makes its denominator positive on the constrained bases (03_theory:175–215). A8 allows discrete responses through expected Gaussian loss. A10 separately supplies the candidate sparsity needed for Conjecture 3.6(b). Conjecture 3.6(a) states inclusion in probability, agreeing with Song & Liang's Corollary 2, journal p. 957. Their p. 958 remark also discusses the effect of truncating the model space. No change to the inclusion statement is needed.

### Reviewer-declared limits

#### Must-Fix

No independent proof audit. The classifications concern theorem statements, assumptions and the logic of the accompanying explanations.

#### Optional Micro-Polish

I verified the frozen PDF's SHA-256, checked main.log for overfull boxes and undefined references/citations, extracted all 44 pages, and inspected the 110-dpi renders of pp. 7, 13–16, 26–28, 34 and 42–44. Numerical checks used stored records, table-building source, tables and the ledger. I did not rerun fits, regenerate every figure, test implementation in floating-point arithmetic, or verify every bibliographic field against its publisher. For Song & Liang I checked the journal text at pp. 951, 957–958 and §4.2 in the local publisher-text extraction. No manuscript or frozen-source edits were made.
