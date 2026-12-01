# SMC-THM — Judge's ruling log (Theory Manager)

Owner order 2026-12-01 (via HQ): Theorems 4 and 5 (sampler guarantees). Judge's rule: NITPICKING IS FORBIDDEN.
Every council remark is ruled RELEVANT (correctness; misleading/unclear statement; assumption unjustified or stronger
than the proof needs; missing case that matters; citation not saying what is claimed) or NITPICK (dropped).
Done when a round produces no relevant issue.

| Round | Remark | Seat | Ruling | Reason |
|---|---|---|---|---|
| R1-pre | MA-1 Thm 5 limits are under the joint law (data, calibration, run); bounds are fixed-data | Maker-Astra | RELEVANT (CORRECTNESS) | probability statement was ambiguous; fixed at 2f9c39c6 |
| R1-pre | MA-2 necessity is for evidence on every N and grid; a weaker assumption must restrict N or the grid, or drop the evidence | Maker-Astra | RELEVANT (ASSUMPTION) | scope of the converse was overstated; fixed at 2f9c39c6 |
| R1-pre | MA-3 Thm 5 proof step 1: "at most", not equality | Maker-Astra | RELEVANT (CORRECTNESS) | fixed at 2f9c39c6 |
| R1-pre | MA-4 independent example needs s_0 < p | Maker-Astra | RELEVANT (MISSING-CASE) | fixed at 2f9c39c6 |
| R1-API | HQ API line check (Fable batch msgbatch_01UEqhxb…, on 5da5e5ee): T4a/T4b/T4c, T5c converse, EX1 OK; T5r MINOR ×2 | HQ API | — | counts as the independent check of the new derivations |
| R1-API | API-1 state the particle-rate condition in localised form, 1_𝒜·min(1, M_n(T+1)/N) → 0 in probability (T, N exist only on launches) | HQ API | RELEVANT (CORRECTNESS) | the unlocalised form is undefined off the launch event; for the R1 revision |
| R1-API | API-2 the TR example is existence only (L must dominate M_n, at least of order e^{cn}/(2(p−1)); not computable) | HQ API | RELEVANT (MISLEADING) | a reader could take it as a usable recipe; say so; for the R1 revision |
| R1-API | API-3 EX1 table: read A4/A5 as variance-normalised sparse-window conditions (λ_max(Σ) ≈ ρn) per lock v1.1 | HQ API | RELEVANT (MISLEADING) | a hypothesis check that cites the lock must match the lock's normalisation; for the R1 revision |
| R1-cite | C2 Marion–Mathews–Schmidler 2023: ALL CONFIRMED (Sonnet checker, full arXiv v3). Quotes at pp. 3, 5–6 verified; "every temperature" supported by Thm 1 cond. 2 (t ≥ max_s τ_s), Lemma 2 and the authors' own "global mixing condition" (p. 16); the "we do not claim" line is consistent | Cite-C2 | CONFIRMED | — |
| R1-cite | C2-s1 qualify "mixing time" as warm-start mixing to TV accuracy of order 1/(NS) | Cite-C2 | NITPICK | the qualifier makes the requirement stricter, so the cited point (we have no such bound) stands as written; the checker marked it optional |
| R1-cite | C2-s2 say "this theorem requires" rather than "a bound requires" | Cite-C2 | NITPICK | PLAIN already names Theorem 1, and the DRAFT sentence is accurate |
| R1-cite | C1 Chatterjee–Diaconis 2018: claims A (location, quotes), C (PLAIN, at abstract level) and D (the "we do not claim" line) CONFIRMED; claim B (DRAFT "Why this assumption") NOT CONFIRMED as worded | Cite-C1 | — | full arXiv v3 read; DOI matches Crossref |
| R1-cite | C1-B DRAFT says Thm 1.1 bounds the error with e^{L+t} draws and that the evidence estimate "fails" with e^{L−t}; both bounds carry tail terms P(log ρ(Y) > L+t/2), P(log ρ(Y) ≤ L−t/2) and say "about e^L" only when log ρ(Y) concentrates near L; "fails" means P(Î_n(1) ≥ 1−δ) is small | Cite-C1 | RELEVANT (CITATION) | the sentence states more than the theorem. Fix: state both bounds with their tail terms, or say "about e^L draws are needed when log ρ(Y) is concentrated around L". Do NOT add the checker's optional strengthening (concentration from Π(S₀|D)→1): it is a new, unchecked step, and necessity already rests on our own one-stage converse (HQ API: OK). Present C1 as the classical context, not as the proof |
| R1-cite | C1-C PLAIN (c)4 "needs about e^L draws" without the concentration condition | Cite-C1 | RELEVANT (MISLEADING) | the owner-facing text must not overstate; add a plain hedge, e.g. "typically needs about e^L draws (when the weights do not vary wildly)" |
| R1-cite | C1-A theorem quote starts at "Let Y" without an ellipsis | Cite-C1 | NITPICK | cosmetic; it does not change what is quoted |
| R1-cite | C3 Chopin 2004: ALL CONFIRMED (3/3) | Cite-C3 | CONFIRMED | — |
| R1-cite | C3-s1 Remark 4.1: add "fixed (non-adaptive) kernels and weights" | Cite-C3 | NITPICK | Remark 4.1 already fixes the data and the calibration, and the conventions say the calibration is frozen. The checker's resampling caveat does not arise: the judge checked the engine at tag method-v3.1.1-listpip, v3_engine.h:231 "Multinomial resampling … after every reweighting" |
