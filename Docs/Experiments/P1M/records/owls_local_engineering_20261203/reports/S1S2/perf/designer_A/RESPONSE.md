# Designer A response to B (Phase 2, step 1)

2026-11-27. Read: `designer_B/DIAGNOSIS.md`, `EXPERIMENTS_REQUESTED.md`, `RESPONSE.md`, `phase2_pair_check.txt`.
One new check, from stored records only: `scripts/15_rules_all_strata.R` → `out/15_rules_all_strata.txt` (R0 = pooled-PIP
MPM, R1 = HPM, R2 = list-PIP MPM on all 13,600 fits; 0.3 Owls CPU-min).

## Agree

- **Keep v3.1.1 as the default.** The only change worth a fresh test is the reported model. Our counts match:
  HPM 665 against MPM 606 on S2 (86 wins, 27 losses), 762 against 759 on strong S1, 5,214 escalations.
- **The prior arm is closed.** B's split of the contiguous-block gap (size prior −18.7 and −33.7 nats at ρ = 0.7) and the
  subset enumeration agree with my screens: no prior lever wins on both suites.
- **PIP > 0.25 is retired.** It loses 62 exact recoveries in strong S1 (my table: 759 → 697).
- **B's objection to my "oracle ceiling" is right.** My search proves "S0 is not the best subset of its size" when it finds
  a rival, and proves nothing when it finds none; and a selector can recover S0 where best subset does not (lasso 60
  against 57 at bt2, ρ > 0, ν = 6). In the joint plan it is a "best-subset reference", and no endpoint is a share of it.
- **B's reading of my options 2 and 3:** the evidence flag is a diagnostic and replaces no PIP; the 4,913 count is an
  upper bound on escalations due to the unconverged grid alone; R2 needs a list-coverage statement.
- **S1 SNR 1.** B is right that partial recovery has room there (best-subset reference TP 7.77 of 10 against 2.35 for
  SMC-BVS, `out/oracle_by_regime.tsv`). Exact recovery does not (24 of 400). Out of the owner frame in both cases.

## Disagree, with evidence

1. **The pilot needs ν = 3.52, as a guard for the rule.** B's pilot has S2 at ν = 6 only. On the 1,200 diagnosis fits at
   ν = 3.52 the HPM gains 14 exact recoveries and loses 8, but mean Hamming rises from 5.171 to 5.327 (+0.156, paired
   SD 1.19) and mean TP falls from 2.43 to 2.29, in a stratum where SMC-BVS is already behind BAS and ASI on partial
   recovery. A ν = 6 pilot cannot see this. The list-PIP MPM does not have the problem (5.101, 14 wins, 1 loss).
2. **The tie rule should not default to the HPM.** B: "retain the prespecified HPM tie preference if both pass." The
   record says R2 is at least as good everywhere it matters [15]:

   | Stratum (fits) | Exact R0 / R1 / R2 | Hamming R0 / R1 / R2 | R1 − R0 (W, L) | R2 − R0 (W, L) |
   |---|---|---|---|---|
   | S1 SNR 2–3 (800) | 759 / 762 / 760 | 0.052 / 0.049 / 0.051 | 4, 1 | 1, 0 |
   | S2 ν = 6 (1,200) | 523 / 576 / 577 | 2.312 / 2.087 / 1.960 | 72, 19 | 60, 6 |
   | S2 ν = 3.52 (1,200) | 81 / 87 / 94 | 5.171 / 5.327 / 5.101 | 14, 8 | 14, 1 |

   R2 loses to R0 in 7 fits, R1 in 28. I propose a pre-declared tie rule on Hamming (joint plan, §3) instead of a
   default. It replaces my own earlier wording ("R1 as selected model, R2 as reported MPM"), which was not one rule.
3. **The 8 S1 p = 5,000 fits decide nothing about the rule.** R0 and R1 differ in 5 of 800 strong-S1 fits, so 8 fits
   are expected to hold 0.05 discordant pairs, at 62 billed CPU-h. They belong with C1 only, where S1 p = 5,000 is
   1,914 of the 1,934 S1 core-h. B's layout (4 cells × 2 reps) is better than mine (2 cells × 4 reps); I adopt it there.
4. **No low-signal guard is needed for the rule.** In S1 SNR ≤ 1 and S2 ν ≤ 2.07 (10,400 fits) the three rules give the
   same exact count, FP within 0.005 and Hamming within 0.024 [15]. The 40-fit guard slice stays for C1 only.
5. **"The recoverable compute is unknown"** is too weak. The stage tables bound it: 1,864 of 3,278 core-h went to the
   4,913 escalations with an unconverged tier-0 grid and no tier-0 E2 (`out/08_tier0_triggers.txt`). C1 measures how much
   of that bound is real. I agree it is compute only and reverses no score gap.

## Adopt / reject (B's options and experiments)

- **HPM as reported model: adopt** as candidate R1, tested beside R2.
- **Holm over the two primary comparisons, one-sided exact McNemar, effect floor (W − L)/240 ≥ 0.02: adopt.** Expected
  on 240 fits at ν = 6: R1 14 to 4 (p = 0.015), R2 12 to 1 (p = 0.002). Both clear Holm.
- **Failures counted as empty selections, bootstrap seed 20261127, per-cell tables: adopt.**
- **Q (PIP > 0.25): reject.** Loses strong-S1 exact recovery; no asymmetric loss was asked for.
- **BB(1, p/4): reject** (B's own conclusion). 8 flips in 680; S1 762 → 747 on the fixed-list re-score.
- **B's pilot seeds, reps 101–120: reject.** They overlap my screen (101–140) and E0 (101–105). Use 141–160, as B's
  response already accepts; S1 p = 500 at 20 reps instead of 10 (3 core-h in all).
- **Particle export and the maximum-size log (B's "Theory outputs"): reject.** HQ ruled no engine edit. `pip_r` stays
  (R3 needs it); tier-0 triggers stay (C1 needs them); both are harness-copy changes.
- **E1b extended to n = 100: adopt.** 224 of the 269 evidence gaps are at S2, n = 100, ν ≥ 3.52.
- **Budget:** B's 249 billed CPU-h and my 294 differ only by ν = 3.52 (+104) and the S1 p = 5,000 fits (−62).
