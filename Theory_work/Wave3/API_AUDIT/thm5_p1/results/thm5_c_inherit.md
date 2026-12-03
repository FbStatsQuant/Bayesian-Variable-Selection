stop_reason: end_turn
usage: Usage(cache_creation=CacheCreation(ephemeral_1h_input_tokens=0, ephemeral_5m_input_tokens=0), cache_creation_input_tokens=0, cache_read_input_tokens=0, inference_geo='global', input_tokens=89383, output_tokens=25937, output_tokens_details=OutputTokensDetails(thinking_tokens=22939), server_tool_use=None, service_tier='batch', speed='standard')

**Verdict on Theorem 5(c): the large-n argument is sound, but the statement has two gaps (quantifier scope of (H-visit), and b_n / the outputs being undefined off completed sampler runs).** I found no false inequality in the chain C1–C10.

## Steps checked and found correct

- **C1, hit decomposition** (PROOF_PLAN.md:242; HARD_STEPS.md:24, 30). For a fixed order sequence, the visited part of the law at step t+1 is the old visited part pushed through a π-preserving kernel plus the new first-hit mass at z. Both are dominated by π/π(z) times their mass, so the induction closes. Averaging over burn-in orders preserves it. The burn-in end is a deterministic time given the settings, so the bound persists through the measured rounds.
- **C2, exit from z** (PROOF_PLAN.md:243). A union over first departures in a fixed order gives ρ for all Gibbs labels together (distinct one-bit neighbours) plus ρ for each of the B+2 other labels. This matches locked ST-c (W3-SAMP/STATEMENT.md:121–124).
- **C3, marks at z** (PROOF_PLAN.md:244). Correct, including the cap case (mark 0, error 0).
- **C4, per-round bound** (PROOF_PLAN.md:245; DERIVATION.md:21–26). Per measured round the expected sup-mark error is at most ρ + (B+3)ρ + ρ; the sup of an average is at most the average of sups. There is no factor p, M or H, and the bound holds for L ≥ 0, H ≥ 1, M ≥ 1.
- **C5, endpoint form** (PROOF_PLAN.md:246). The bound is linear in b and ρ is data-only, so the expectation given endpoints is d̄ + (1−d̄)·min{1,(B+5)ρ}. The equivalence "b_n → 0 in probability iff d̄_n → 0 in probability" holds by boundedness and Markov in both directions.
- **C6–C9.** Thm S(b) is used within its hypotheses (LOCKED_STATEMENTS.md:261–267; STATEMENT.tex:66–67 matches). The lock's convention at LOCKED_STATEMENTS.md:65–67 counts data outside the proof domain as failures, and z ∉ Ω forces π(z)=0, so both have vanishing probability. C7 and C8 are correct. π(z) > ½ gives a unique maximiser.
- **C10, HPM** (PROOF_PLAN.md:251). (H-visit) gives P(b_n = 1) → 0, so some particle visits z with probability → 1. The "via the first particle" route of HARD_STEPS.md:97 needs the uniform d and does not follow from (H-visit), but the plan correctly uses {b < 1} instead.
- **D2** (DERIVATION.md:14–19). The bound E[wrong mark | hit] ≤ |π_j − 1_z(j)|/π(z), the one-sided tail, and w ≤ v are all correct. D2 is not on the path of (c).

The conclusion therefore follows, for the configuration sequence on which (H-visit) is assumed, with B bounded, and on runs where the terminal phase exists.

## Findings

**1. GAP — quantifier scope and uniformity (STATEMENT.tex:67–76; PROOF_PLAN.md:216–221).**
b_n is a functional of the run, so it depends on the start law, grid, N, R′, L, q and the data. The text assumes (H-visit) and then says "Then, for every start law, grid, N ≥ 1, R′ ≥ 1, L ≥ 0, H ≥ 1 …".

- If (H-visit) is assumed for one configuration and the conclusion claimed for all, the claim is false. The document's own O1 and O2 (STATEMENT.tex:92–99) describe configurations where the outputs fail.
- If (H-visit) is assumed for the same configuration, "for every" adds nothing, and no uniformity in N, R′, L is proved. Uniformity is inherited only from uniformity of E b_n → 0.
- Only H does not enter b_n.

Repair: state "for any sequence of settings (start law, grid, N_n, R′_n, L_n, H_n, q_n), possibly data- or calibration-dependent but frozen before the final-island uniforms (IC-4), such that b_n → 0 in probability under the joint law". For a uniform version, assume sup over the class of E b_n → 0. The proof is unchanged, because the conditional bound is pointwise in the settings.

**2. GAP — b_n and the outputs are not defined on the whole probability space (STATEMENT.tex:21–23, 67–75; PROOF_PLAN.md:76 IC-5, 234; DERIVATION.md:3, 68; HARD_STEPS.md:99).**
(H-visit) is "in probability over the data and the sampler" and the conclusion is an unconditional "Pr(…) → 1". But the terminal phase and b_n exist only on completed sampler fits.

- IC-5 handles this by "convention: the statement concerns a fit that runs to completion". If that means conditioning on completion, the Markov and product-law steps (C1, C4) are not justified whenever a stop depends on the terminal path. DERIVATION.md:68 itself says the result "does not condition on post-hoc successful resource guards".
- The locked sampler statement (W3-SAMP/STATEMENT.md:33–35, 181) explicitly neither assumes nor claims P(completed) → 1. All its asymptotic conclusions have the form P(completed ∩ error) → 0 for potential runs, transferred by Lemma PC.
- The exact-enumeration branch (HARD_STEPS.md:99; DERIVATION.md:34 notes that for fixed p the driver eventually enumerates) has no particles, so b_n is undefined there. A3 allows such p.

Repair: define b_n on the potential (uninterrupted) run and set b_n := 1 where no terminal phase exists; treat the exact branch separately. Then either state the conclusions as P(completed ∩ {outputs wrong}) → 0, or add P(completed) → 1 as an explicit hypothesis. Prove C1–C5 for the potential run and transfer by a PC-type lemma.

**3. MINOR — the display conditional on the visit indicators (STATEMENT.tex:77–80; PROOF_PLAN.md:245 "No independence is used").**
The display is correct, but conditioning on all particles' visit indicators requires that particle i's post-hit evolution is unaffected by the other particles' burn-in events. That is the product law of §3 (IC-1, IC-3, IC-4). Only the endpoint form (C5), which suffices for the limit, is independence-free.

**4. MINOR — B is not bounded in the statement (STATEMENT.tex:72–79).**
The limit needs (B+5)ρ_n → 0. "B fixed, B ≤ 16" appears only in PROOF_PLAN.md:235. Add it to (c).

**5. MINOR — "visit" is not defined in the statement (STATEMENT.tex:67–68).**
The time resolution (elementary step or round end) and whether the endpoint counts are given only in PROOF_PLAN.md:234 and 366–369. The proof works for any set of deterministic times up to the end of burn-in, endpoint included, but the hypothesis should say which. With L = 0 it reads "share of endpoints ≠ z → 0".

**6. MINOR / not checkable from the supplied files.**
- C6 identifies π on Ω (retained columns, j ≤ p_ret) with the lock's Π (j ≤ p), and C9 uses the unique-mode step. Both rest on PROOF.md 167–178, which was not supplied.
- "A visit scores z" (C10) rests on ENGINE_MAP §5 and code lines, also not supplied. This matters especially for an endpoint visit when L = 0. I took it as the statement's definition of "scored" (STATEMENT.tex:33–34).

## Is (H-visit) fit to be a theorem hypothesis?

It is a legitimate hypothesis on the joint data-and-run law, of the same kind as NC_r in the locked sampler statement, and the proof uses it only through E b_n → 0 and P(b_n < 1) → 1. As written it is not yet precise: it needs the configuration sequence fixed (finding 1), a definition on the whole probability space (finding 2), and the definition of "visit" (finding 5). The endpoint form d̄_n → 0 recommended at PROOF_PLAN.md:274 is equivalent and cleaner.

CHECK thm5c-asymptotic-inheritance VERDICT=GAP FINDINGS=2