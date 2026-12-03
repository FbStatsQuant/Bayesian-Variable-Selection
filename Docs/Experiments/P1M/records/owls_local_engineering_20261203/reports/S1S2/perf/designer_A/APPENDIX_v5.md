# JOINT_PLAN draft 5: appendix (Designer A's folder)

Detail moved out of `JOINT_PLAN.md` to keep draft 5 no longer than draft 4. Nothing here is a gate or a package item
unless the plan says so. Sources as in the plan ([A-NN] = `designer_A/out/NN_*`).

## A1. Deferred: list-informed kernel (fix M, X6, gate G-M)

**Status (lead ruling, `committee/v4/REQUIRED_v5.md` §E).** M, X6a, X6b and gate G-M are removed from the plan and
from every package. Reasons: Opus asked for removal, Neon blocked it, Sol called it a mechanism study, Q1 came out in
between, and the owner said to stop digging. Nothing in this section runs.

**What M is.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: start π_0, tempering path, grid, calibration, Gibbs and swap steps unchanged (v3.1.1); in the final run the independence step (v3_engine.h:181) proposes from q = ½ π_0 + ½ q_L instead of π_0, with q_L(S) ∝ exp F(S) on the models the final run inherits from the frozen calibration, and accepts with probability min{1, γ_φ(S′) q(S) / (γ_φ(S) q(S′))} | selection rule: unchanged (v3.1.1)`

**What stays in the plan (descriptive, no gate, no decision).** On the fresh X1 exports the plan reports, per fit:
the top-50 u, the whole-list u, the list mass on models that no final particle holds ("absent"), `raw_gap > 0`, and
the particle share on the HPM. u = Σ_k max(0, w_k − m_k) / Σ_k w_k, with w_k the list weight and m_k the pooled share
of the exported final particles on model k.

**Conditions for M to return, as its own plan version** (committee v4: Opus 6, Sol 4, Neon 6; B's sign-off of draft 4):

1. The fresh readouts show the form (a) broadly: list mass that the final particles do not hold, in fits where the
   list is complete (`raw_gap > 0`), not only in fits chosen for their outcome.
2. A **re-seeded v3.1.1 control** on the same data sets (method seed + 5,000,000), so that regression to the mean is
   separated from an effect of M.
3. An **outcome-independent dual-suite test**: every fit of S2 n = 100 at ν = 6 (120 fits) plus every strong-S1
   p = 500 fit (80 fits), about 127 billed CPU-h, with frozen criteria for raw evidence, accuracy, run time and stop.
4. **Normalised proposal densities**: q = ½ π_0 + ½ q_L with both components normalised (Z̄_0 and the list sum), a hash
   lookup of S and S′ in the inherited list, and a rule for an empty list. Neon suggests capping q_L at a fixed
   top-M subset to bound the hash cost at p = 5,000.
5. **Theory notes**: T11(iii) (Q_f draws i.i.d. from π_0) and the π_0 minorisation constant of T09 need a CHEAP
   update; "no consistency statement changes" in draft 4 was wrong on these two.
6. Theory's rating and HQ's approval of a fourth engine copy.

**Q1, the quick check that was run** (`experiments/Q1_cause_check/readout.tsv`; 8 same-seed reruns on Owls, 0 billed).
Declared reading: form (a) confirmed if u ≥ 0.5 in at least 5 of the 6 discrepant fits and u < 0.2 in both contrasts.
Result: all 8 reruns reproduce the stored gaps to four decimals. The 6 discrepant fits have whole-list u = 0.81 to
1.00. The 2 contrasts have u = 0.447 and 0.627, not below 0.2: **the declared outcome is "in between"**. Absent mass
exceeds one half in 2 of the 6. The HPM is in the inherited calibration list in 8 of 8 (`hpm_in_calib_list`), and that
list carries 98.2% to 100% of the final list mass (`w_calib_list`). The particles hold the HPM with frequency 0% to
5% in the 6 fits against a list weight of 8% to 30%. Five of the 8 fits were tier 0 with no calibration trigger and
gaps of 7.2 to 12.4 nats. Eight chosen fits give no rate.

**Former gate and tests (draft 4, for the record).** Gate G-M: top-50 u ≥ 0.5 in at least 5 of the 240 fresh ν = 6
fits and the MPM differs from the list-PIP MPM in a strict majority of those. X6a: M on the 59 archived fits with PIP
difference ≥ 0.5, 16 controls and a re-seeded baseline arm (134 fits, 66 billed). X6b: M on the 120 fresh fits of S2
n = 100, ν = 6 (121 billed). Full text: `JOINT_PLAN_draft4.md` §3 X6.

## A2. C1 against the evidence: what the archive shows

Counts from [A-18] and `designer_B/evidence_fix/CAUSE.md` (the same). These are observed transitions between runs with
different budgets and random numbers, not the effect of the policy (B). X4 measures the effect, paired.

- Escalations are concentrated in the low-Ẑ fits: 204 of 5,214 escalated fits are flagged (3.9%) against 65 of 8,386
  tier-0 fits (0.8%).
- Escalating closes few gaps. The tier-0 diagnostic estimate was more than 1 nat below the final list in 250
  escalated fits; after the escalation 187 remain, 63 close and 17 open. Median rise of log Ẑ in the 250: +1.14 nats.
- C1 leaves most flagged escalations alone: 147 of the 204 had a tier-0 E2 and 7 another trigger. At most 50 are
  C1-changed fits.
- Among the 4,913 fits in the stage-table superset of the C1-changed set, the tier-0 gap exceeded 1 nat in 74; 50
  remain after the escalation, 24 close, none opens. So C1 can worsen the raw evidence by about 24 raw gaps per
  campaign (0.5% of the changed fits), 23 of them in feasible cells and 16 at S2, n = 50, ν = 6 (25 → 9 of 231).
- Under fix E the reported point stays at or above the list bound with C1 too.
- If the evidence criterion of X4 is the only failure, the next candidate is C1 plus one trigger, "tier-0 estimate
  more than 1 nat below the calibration's list sum". The 1 nat is the engine's existing evidence-flag convention
  (`log_Z_list − log_Z > 1`), not a value set from S1/S2. It is not run in this plan.
- Why compute matters: up to 1,864 of the campaign's 3,278 core-h went to escalations with an unconverged tier-0 grid
  and no tier-0 E2 [A-08]. The count is an upper bound, because the campaign records do not keep the other tier-0
  triggers. In the feasible cells the saving is at most 37% of the fit time; most of the campaign-wide saving is in
  low-signal cells and S1 p = 5,000.

## A3. Where the detail of each argument is

| Plan section | Detail |
|---|---|
| §2, nothing material beyond option 1 | `designer_A/MATERIAL.md`, `designer_B/MATERIAL.md`, [A-21], [A-23] |
| §2 and §8, the slab (Q2) | `designer_A/Q2_SLAB.md`, `designer_B/Q2_SLAB.md`, `designer_A/out/24_q2_slab_screen.txt` |
| §3 X2 | `experiments/X2/X2_RULE_v5.md` (locked) and `X2_RULE_v5_LOCK.md`; operating characteristics [A-22] |
| §3 X3/X4 | `experiments/X4/X4_SPEC_v5.md` (locked) |
| §4 | [A-17], [A-18], `designer_B/evidence_fix/README.md` and `CAUSE.md`, `experiments/Q1_cause_check/` |
| §8, rejected items of drafts 1–4 not repeated in draft 5 | `JOINT_PLAN_draft4.md` §8 |
