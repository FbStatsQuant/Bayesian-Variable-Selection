# SMC-PERF Phase 2: designer exchange and ONE joint plan (manager, 2026-11-27)

Both independent diagnoses are done:
- `designer_A/DIAGNOSIS.md` + `EXPERIMENTS_REQUESTED.md`;
- `designer_B/DIAGNOSIS.md` + `EXPERIMENTS_REQUESTED.md`.

Also read:
- `PROJECT_BRIEF.md`, especially "Owner framing" and "Theory cost map";
- `experiments/E0_subset_enum/E0_REPORT.md`;
- `../theory_checks/` (TH-CHECKS E1 margin, in progress) when it lands.

## Step 1 — responses (both designers, in parallel)
Write `designer_<X>/RESPONSE.md`, at most 1.5 pages:
- **Agree:** the points of the other diagnosis you accept.
- **Disagree:** each disagreement with your evidence (file and number). If you can settle it from existing data in under an hour of Owls time, do so and say what you found.
- **Adopt / reject:** of the other's options and experiments, which you would adopt and which you reject, one line each with a reason.

## Step 2 — the joint plan (Designer A holds the pen; Designer B reviews and signs)
`JOINT_PLAN.md` in this folder.

**Contents:**
1. **Limiting factor:** one paragraph, with evidence.
2. **Ranked options.** Each option has:
   - the spec block `slab: … | model prior: … | truncation: … | σ² prior: … | tempering/MCMC kernel: … | selection rule: …` ("unchanged (v3.1.1)" where nothing changes);
   - expected gain, cost, theory cost class (CHEAP / MODERATE / ROUTE-BREAKING, per the Theory map), and risk.
   - "Keep v3.1.1 as is" must be one of the options.
3. **Experiment list:** only experiments that DECIDE between options. For each one:
   - purpose, the option(s) it decides, settings, reps, fits, billed CPU-h (= 2 × core-h), and the ≤ 100 NOTS slots;
   - pre-declared definitions, endpoints, decision rule and stop rule;
   - the order of runs.
   - Give a minimum package and a full package.
4. **Seeds:**
   - Fresh, and disjoint from anything already looked at: A's Owls screen used reps 101–140; E0 used 101–105.
   - One shared fresh baseline arm serves every comparison; no duplicate baseline runs.
5. **TH-CHECKS piggy-back** at 0 extra fits.
   - The harness copy used for the pilot keeps the engine's per-island `pip_r` and, if the engine already returns them, the final particle models (for particle π̂(S0), max |S|, per-island PIPs).
   - State whether this needs any engine edit. An engine edit is not allowed in the baseline arm.
6. **Owner framing:** apply it. Feasible cells only (no S1 SNR ≤ 1, no S2 ν ≤ 2.07, except a small low-signal guard slice if an option could add false positives there). Simple, principled changes. Stop once the answer is clear.

**Budget:** the 1,500 billed CPU-h soft cap covers the whole project. The manager sends the plan to HQ before any experiment over 200 CPU-h runs.

**Rejections:** list each rejected proposal from either designer in ONE line with its reason.

**Sign-off:** Designer B adds a final section "B sign-off": agree, or a list of objections. Unresolved objections stay in the plan, with both positions, for the committee.

**Manager finding for item 5 (checked in the core):**
- `pip_r` (per-island PIPs) IS returned by the engine (`v3_run.R:160-162`); the S1S2 adapter simply did not store it. Keeping it needs only a harness-copy change, with no engine edit.
- The final particle states are NOT returned: `IslandResult` in `cpp/v3_engine.h:31-45` has no particle models. Particle π̂(S0) and max |S| over the particles would need an output-only patch on an engine COPY. That patch must be verified by bit-identical outputs against the frozen engine on the same seeds, and it is an HQ/owner call.
- Plan on `pip_r` only, unless HQ approves the patch.

**Update (owner scope ruling via HQ, 2026-11-27):**
- Theory's E7 (per-island PIPs, N-ladders) is DROPPED, because the particle-limit theorem is deferred. Do not plan N-ladders.
- Keep `pip_r` in the pilot harness copy only if one of YOUR options needs it (e.g. A's R3 Ẑ-weighted MPM).
- The particle-state export (for Theory's E3 particle π̂(S0) and E5 max |S|) is still pending an HQ decision.

**HQ ruling (2026-11-27):**
- No engine edit and no replay fits for TH-CHECKS.
- The final particle states are not exposed without an edit, so E3 and E5 use the list-view proxies.
- The pilot needs NO particle export. Keep `pip_r` only if one of your options needs it.

**SUPERSEDES the HQ note above (HQ, 2026-11-27, later):**
- The output-only particle-export patch on an engine COPY is APPROVED, for the pilot arm only. It must be bit-identical to the frozen engine, verified before use.
- A worker is building it now: `E/perf_engine/` (smcbvs_core_export plus harness_pilot, which keeps `pip_r`, the final particle models and max |S| visited).
- Plan the pilot to run on that harness copy. The pilot's baseline arm then serves Theory's E3/E5 at 0 extra fits.
- If the verification fails, the pilot runs on the frozen engine with `pip_r` only.

**Owner reactions to the diagnoses (HQ, 2026-11-27). Binding for the joint plan:**
1. HPM, and the list-PIP MPM variant, as the selection rule: OK to carry into the joint plan. Confirm on FRESH seeds (101+); archived-seed gains are diagnosis only.
2. The escalation fix (no escalation on the unconverged-rebuild trigger alone): OK to carry into the joint plan. Validate on fresh seeds that accuracy is unchanged, and measure the actual core-h saving.
3. The 269 fits with log Ẑ below the certified list lower bound: the owner delegates this to the designers. A and B decide JOINTLY whether it is a bug, an estimator property or a bound artifact, and what (if anything) to do. Put the conclusion and its evidence in the joint plan.

**Owner update on the 269 fits with log Ẑ below the lower bound (HQ, 2026-11-27). SUPERSEDES item 3 above: FIX it, do not only diagnose it.**
- **Bug in the engine or estimator:** fix it on an engine COPY (a separate copy from the output-only export copy, or a clearly separated patch). Show that the 269 cases resolve and nothing else regresses, on the same seeds; then confirm on fresh seeds.
- **Artifact of the bound or the check:** fix the bound or check, and document why.
- **Either way:** flag any theory impact (unbiasedness or consistency of Ẑ) in the joint plan.
- The frozen v3.1.1 and the deploy folder stay untouched until the owner signs the final plan.
- Same-seed reruns of the affected fits are diagnostic runs on seeds 1–100 (allowed). Put their cost in the experiment list.

**Manager position on the evidence fix (2026-11-27, sent to A and B):**
- **Flag-only does not meet the owner's FIX order.**
- **max(Ẑ, Z_list) is a reporting projection.** Adopt it only after the cause is classified with evidence from existing records (gap vs tier/N, escalations, ESS, list mass outside the particle support) as one of:
  - (a) bug: list or LS0 mass never weighted by the particles;
  - (b) estimator property: finite-N downward bias of log Ẑ;
  - (c) artifact of the bound or the check.

  If (a), fix the engine copy, not the reporting.
- **The full same-seed rerun of the 269 (343 billed) is NOT approved for an output-only change.** The replay plus the 2-fit e2e check (`designer_B/evidence_fix/check_e2e/`) suffice. Same-seed reruns are justified only for an algorithmic change, on the smallest deciding subset.
- **Quantify the C1 vs evidence interaction:** are escalations concentrated in the low-Ẑ fits, and do they close the gap?
- **Theory line:** state what is reported and what is kept (raw Ẑ for unbiasedness).
