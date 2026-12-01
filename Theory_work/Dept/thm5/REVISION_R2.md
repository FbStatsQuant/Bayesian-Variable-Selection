# THM5 phase 1, revision 2: response to the HQ API check

API check: msgbatch_019v7zoGTMwdpQQ7myHUYTWq; reports `_local/hq/thm5_api1/{thm5_ab_shell,thm5_c_inherit,thm5_obstructions}.md`
(= main `Theory_work/Wave3/API_AUDIT/thm5_p1/results/`). Base reviewed: dept/theory-thm5 @ b16f41ad.
Changed files: `STATEMENT.tex`, `PHASE1.md`, `PROOF_PLAN.md`, this file, `LOG.md`.

| API item | verdict | fix (where) |
|---|---|---|
| ab: "m_z>0 iff MPM=z" (STATEMENT l.14) | MINOR | now "m_z>0 implies MPM=z" (STATEMENT Setting; PROOF_PLAN) |
| ab-1: joint product law not in the implementation clause | MINOR | new IC-3 (product law: given data, settings, endpoints the M terminal paths are independent, own orders and uniforms) and IC-4 (1M kernel has the same JOINT law); Remark 1 cites IC-3 for (b) (STATEMENT; PROOF_PLAN IC section) |
| ab-2: completion | MINOR | all quantities for the potential uninterrupted run; reported outputs via P(completed ∩ event); locked Lemma PC cited (STATEMENT "The sampler and its potential run", (b) last sentence) |
| ab-3: G_r not intersected with Ω | MINOR | G_r := {z∪V : …} ∩ Ω (STATEMENT (b)) |
| ab-4: Remark 2 "posterior alone" too broad | MINOR | only a_j, c_j, τ and the static ℓ are posterior-only; general ℓ depends on q, graph, L, H (STATEMENT (b) parenthesis; Remark 2) |
| ab-5: what is fixed in advance | note | r, t fixed in advance; W may be chosen after the run (STATEMENT (a), (b)) |
| ab-7: proof-domain hypothesis unused in (a), (b) | MINOR | Setting now needs only ≥ 2 retained non-constant columns and z ∈ Ω; proof domain only for (c) |
| c-1: quantifier scope of (H-visit) | GAP | (c) now for any settings sequence frozen before the final-island uniforms, B_n ≤ B̄; conclusions claimed only for that sequence; uniform version with sup E b_n → 0 (STATEMENT (c)) |
| c-2: b_n and outputs undefined off completed runs / exact branch | GAP | b_n defined on the potential run; b_n := 1 on calibration failure, := 0 on the exact branch (which is handled by Thm 2(b) directly); conclusions as P(completed ∩ wrong) → 0 (STATEMENT (c)) |
| c-3: indicator-conditional display needs the product law | MINOR | display now in endpoint form with d̄ (independence-free); indicator form only in PROOF_PLAN under IC-3 |
| c-4: B not bounded in the statement | MINOR | B_n ≤ B̄ in (c) (method: B ≤ 16) |
| c-5: "visit" undefined | MINOR | defined: at z at some elementary step from the endpoint (included) to the end of burn-in |
| c-6: C10 "via the first particle" needs uniform d | note | PROOF_PLAN C10 uses {b_n < 1} |
| obs F1: meta-claim "no design/posterior condition can replace discovery" | ERROR | replaced by the non-implication statement (STATEMENT Remark 4; PHASE1 "What we learned"; PROOF_PLAN supplement section; decision text); new Remark 3: two uses of (a), and W = Ω as a posterior-only sufficient condition |
| obs F2: (H-visit) not shown to be a genuine restriction for the shipped method | GAP | marked OPEN in STATEMENT Remark 4, PHASE1 decision 2, PROOF_PLAN |
| obs F3: "O2 violates the shell condition" | MINOR | "for every W ⊇ G_1 (it holds for W = {z})" (Remark 4) |
| obs F4: O2 budget and quantifier | MINOR | "T_n ≤ C₀ log n rounds; sup over pre-data q outside the data probability; fails for q = π" (Remark 4) |
| HQ Do-3: posterior-only condition that plausibly holds? | question | answered in PHASE1 §(b) "Plain answer": fully posterior-only: no; posterior-only plus sparsity (truth lattice + shell, margin-free form): possibly, settled by the static scan (numbers listed); fails at 903 from the stored LS0 record |

Follow-ups from Fable's review of rev 2 (a73d5171): STATEMENT header points to the API results on origin/main and to
this file; (b) says W, a_j, c_j, τ, ℓ may be chosen after the run; Lemma PC noted as stated for the v3 core (1M: code
reading); Remark 3 handles the cap layer for W = Ω; PHASE1 says the 903 trap mark is "at most one half". Fable confirmed
the 903 lattice-route failure for R ≥ 2 (needs START_MASS's "−6/+0" for the start mode plus one column per move).
