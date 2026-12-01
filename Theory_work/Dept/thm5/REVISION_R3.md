# THM5 phase 1, revision 3 (prose only): response to the HQ API re-check of revision 2

Re-check: msgbatch_01RrjFQDTDuoUoVHKF69ZpZ7, report `_local/hq/thm5_api1/thm5_r2.md`. Base checked: 90d15fa3.
Verdict there: mathematics fixed; c-GAP1, c-GAP2, obs-F1 MINOR only; obs-F2 and ab-items OK; one GAP in PHASE1.md.
Changed files: `PHASE1.md`, `STATEMENT.tex`, `PROOF_PLAN.md`, `ENG_REQUEST.md`, this file, `LOG.md`. No mathematics changed.

| item | verdict | fix |
|---|---|---|
| PHASE1-accuracy: the scan "settles" use B; Decision 3 "if the scan shows use B holds" (PHASE1 l.71–79, 122–125) | GAP | PHASE1 §(b): "the static scan can refute use B or leave it compatible; it cannot confirm it"; certificate also needs the partial-model shell and mass bounds (not requested; screening bounds do not exist yet) and the logged re-run (run side). Decision 3 reworded: if the scan does not refute use B on most fits, use B is the candidate lead route pending those bounds and the re-run; otherwise use A leads |
| PHASE1 l.16–22: role of Construction 3 | MINOR | constructions 1–2 labelled "(the run property)", construction 3 "(the posterior property, taken over all models)"; "non-implication … in particular designs" |
| PHASE1 l.65: "removes the run condition entirely" | MINOR | holds when the cap ≥ number of predictors; our cap is 250, so only nearly; "not implied; fails in the design of construction 3" |
| PHASE1 l.69–70: "fully posterior-only: no" | MINOR | "through part 1: no for our SNR 1.5 fit (its trap model); unchecked for the other fits; not implied by Thm 2's assumptions; whether another posterior condition could do the job remains open" |
| PHASE1 l.63, 80–81: "use B fails" | MINOR | "for R ≥ 2 (stored record plus the start-mass report); R = 0, 1 undecided; what is shown is that any region containing the trap model is excluded" |
| PHASE1 l.39–40, 55: part 2's u needs ℓ; "posterior only"/"attainable" | MINOR | part 2 now mentions ℓ; the band paragraph says the posterior-only ℓ is expected to be uninformative at p = 10⁶ and that the example is constructed, not one of our data sets |
| PHASE1 l.106–107: "existing locked lemma" | MINOR | "for the S1/S2 engine; for the million-column engine the transfer rests on code reading and is stated as an assumption" |
| PHASE1 l.112: "all are confirmed" | MINOR | "all the claims we use were confirmed, some with corrections; BLM numbering checked only in a pre-publication draft; a few Gaussian facts in the constructions still need a source" |
| PHASE1 l.46: completed fit probability; bound on B | MINOR | "the joint probability that the fit completes and reports wrong …"; "a bounded number of neighbour moves per round" |
| STATEMENT l.109: uniform class | MINOR | class of settings RULES (maps from data and calibration to settings) sharing one B̄ |
| STATEMENT l.115–116: Remark 1 leftover | MINOR | "no hypothesis is stated in terms of the start law, the column order or π₀(z); b, β_j, b_n depend on them through the bridge; bounds hold for every endpoint vector and q, as functions of b or d̄ (and of q for a non-static ℓ)" |
| STATEMENT l.94, 101–102: d̄ on the whole space | MINOR | d̄_n defined on the SMC branch; d̄_n := b_n otherwise; (H-visit) "equivalently d̄_n → 0" |
| STATEMENT l.9–12, 88–90: degenerate data / z ∉ Ω in (c) | MINOR | b_n := 1 there (vanishing probability under the lock's convention); PROOF_PLAN C0 updated |
| STATEMENT l.30–31: 1M "completed ⇒ reported = potential" not locked | MINOR | new explicit IC-5 (locked Lemma PC for v3; code reading for 1M), in STATEMENT and PROOF_PLAN §3 |
| STATEMENT l.127–128; PROOF_PLAN l.180, 182: W = Ω | MINOR | posterior-only exactly only when K ≥ p_ret (for K < p_ret no deterministic posterior-only certificate exists); "not implied by A1–A7′; it fails in the O3 design" |
| PROOF_PLAN l.455: G_m, m ≥ 1 | MINOR | m ≥ 2 (O2's Y ∈ G_2); m = 1 needs LOCAL.md's data-chosen q |
| PROOF_PLAN l.566–573: β_j from logged pairs | MINOR | requires the round-start state in the log; added to PROOF_PLAN §8.4 and to ENG_REQUEST item 7 |
| PROOF_PLAN l.6: commit citation | MINOR | now cites rev 3 on dept/theory-thm5 (rev 2 as checked at 90d15fa3) |
| P(completed and wrong) is joint | MINOR | stated as a joint probability in STATEMENT (c) ("the joint probabilities") and PHASE1 part 3 |
