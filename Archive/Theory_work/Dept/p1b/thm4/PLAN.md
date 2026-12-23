# Pod 4 reduction plan: Theorem 4 (`thm:smc`), §A.6

Branch `theory/p1b-thm4`, from main 757c3eab.

Sources:
- `plan/FABLE_THM4.md` (lead theorist, §§1–9);
- `plan/ASTRA_THM4_SCOUT.md` (independent scout; 17 candidates, adjudicated in FABLE §8);
- `plan/LEAN_MAP.md` (Astra B);
- `plan/THEORY_HANDOFF_be52dff4.md` (the Lean Dept's lock list).

The estimates come from reading the sources. The number to report is the measured PDF after the write wave.

## Headline
| | TeX lines | §A.6 pages | Lean lines |
|---|---|---|---|
| Baseline (build 757c3eab: 182 pp, §A.6 pp.128–148) | 1003 | ≈19.7 | 13.2k integrated + 7.2k draft |
| **Commit A**, zero-Lean: Z1–Z6 | −70..−105 | −1.4..−2.1 | 0 |
| **Commit A-F1**, zero-Lean, its own commit: Gaussian block by Lévy's theorem (HQ-approved, Lean-confirmed) | −85..−92 | −1.7..−1.8 | 0: Lean already does this (PD-T4-3) |
| **A + A-F1** | **−155..−197** | **≈19.7 → 15.9–16.6** | **0** |
| **Commit B**, Lean-impacting, held until `lean-thm4-original`: R1–R4 | −23..−33 | −0.45..−0.65 | 0..+50 (wrappers only) |
| **All** | **−178..−230 (→ 773–825)** | **≈19.7 → 15.2–16.2** | ≈0 |
| OPTION-HQ F4 (not counted) | −60..−75 more | −1.2..−1.5 | 0..+25 |

**Split:** about 85% zero-Lean and 15% Lean-impacting.

**Main finding.** No cut shortens the Lean. Where the paper is long, the Lean has already taken the short route: Lévy, Mathlib Hoeffding, PD-T4-1/2, and `lem9` per horizon. A6 cites no §A.1 item and the signed proof was already compressed, so zero-Lean wording alone gives only 7–10%. The big gain is the Gaussian block.

## Where the length is
Full table in FABLE §1. The largest blocks:
| Block | Lines | Pages | Note |
|---|---|---|---|
| Part 2 | 143 | 2.85 | three tail optimisations; Hoeffding re-proved |
| Setting | 126 | 2.55 | l.22–38 repeat §2; (M1)–(M3) is signed text |
| Gaussian block | 96 | 1.76 | a standard theorem proved in full; not formalised |
| Lemmas 5–6 | 76 | 1.40 | |
| Random calibration | 76 | 1.66 | |
| Part 3 | 74 | 1.58 | |
| Part 5(d) | 64 | 1.41 | |

## Commit A: zero-Lean, step-stable and label-stable
The gate is `tools/lockcheck.sh` = out-of-scope files unchanged + 62 lock spans + `stepstable.py`. `stepstable.py` checks:
- every A6 label is kept;
- the 16 lemma and definition environments keep their order and their bodies byte-identical;
- the 13 labelled displays are unchanged;
- the 54 Lean-cited names in `tools/lean_cited.txt` (Lean Dept lock list §1) are present.

The cuts:
- **Z1** (−15..−17): l.22–38 by pointer to `eq:HS`, `eq:score`, `eq:posterior`, `eq:summaries`, `eq:start`, `eq:Mn` and `eq:recursion`; the resolved `\todo` removed; one copy of μ(g).
- **Z2** (−6..−8): audit sentences.
- **Z3** (−5..−7): arguments written twice: (P2) at t=T, the Lemma 10 (H) lower case, and the Borel–Cantelli pointer.
- **Z4** (−40..−67): wording inside proofs only; no step, constant or display is dropped.
- **Z5** (0): the Lean Dept's prose fixes PD-T4-1 (case test of ε_*) and PD-T4-2 (l.135). HQ approved them.
- **Z6** (−4..−6): the proof of Lemma 1(b) by the product measure and Fubini, citing the already verified Durrett Thm 1.7.1/1.7.2 and Example 4.1.7.
- **Hoeffding** (−6..−7): `A6:lemHoeff` keeps its statement and label; its proof becomes an exact citation (HQ-approved). The verifier is fixing the citation number.

Kept word for word: the signed reading (M1)–(M3), l.91–118. It is A6's only printed copy of THM4.md §2.2.

## Commit A-F1: separate, so it is easy to drop
Lean lead confirmation received; HQ condition met.
- **Stays:**
  - the labels `A6:lemG` and `A6:lemGauss`;
  - the definition of ⇒ and of N_d(0,Γ), singular Γ allowed;
  - (G1);
  - the first identity of (G3);
  - the statement of `A6:lemGauss`, unchanged in A.
- **Goes:**
  - (G2), (G4) and their proofs;
  - Steps A–E. The proof of `A6:lemGauss` becomes Lévy's continuity theorem in R^d, cited by its exact Durrett 2019 theorem number, which the verifier is checking.
  - Step 5 normalises by continuous mapping, which is Lean's `normalized_charFun`.
- `stepstable` lets the lemG body change (`tools/stepstable_exceptions.txt`). Its label and the kept items are enforced.

## Commit B: Lean-impacting
Each item is prepared as its own commit with a Lean memo and held until `lean-thm4-original` is frozen and the item has been checked against it.
| Id | Change | Lines | Lean |
|---|---|---|---|
| R1 | Lemma 9(b) for every horizon; (c) is its case t=T−1, and display `A6:e-exb` changes | −4..−5 | 0: `Flow.Run.lem9 (ht : t ≤ T)` |
| R2 | one simultaneous event `A6:e-tail`, proved in Part 3 and reused in 5(a) | −6..−8 | 0..+25 |
| R3 | random calibration kernel-first (Q_N^g once); paragraph heads stay; Borel–Cantelli on {T=τ} kept | −8..−12 | 0: `RandomCalibCore` is kernel-first |
| R4 | drop the unused hypotheses of `A6:lemGauss` ("finitely many values", sup E|Y_N|²≤C₂) and l.757–763 | −5..−8 | 0: the Lean lead says the Lean already omits them |

## Shared items and consumers
- **No §A.1 or App. B item is touched.** Z1 adds read-only pointers to §2 equations, all on the Lean lock list.
- **A7_thm5.tex:** all 9 cited labels, the item letters (b), (c), (P2), (a) and (a),(c), the paragraph "The event of Part 4", the measurability induction in Lemma 12 and the setting notation are unchanged in A, A-F1 and B. No redirect is needed. `A6:lemG` has no consumer outside A6.
- **Lean comment line numbers** after l.773 go stale. The Lean Dept refreshes them at the freeze; the hand-off memo gives an old → new line map.

## Options for HQ (not done)
- **F4:** one signed Chernoff calculation for all tails, merging `A6:lemHoeff`, `lem8`, `lem9` and `lem10`. −60..−75 lines; Lean 0..+25. The lead checked that it reproduces every printed exponent. Decide at the freeze.
- **F3:** Lemma 1 without stopping indices. −13..−17 lines, but 150–500 Lean lines touched if the Lean follows. Not now.
- **Rejected:**
  - a cited martingale-array CLT, because Mathlib has none;
  - a law-level reading of I2/I3/S1/S2, because it would change the signed reading and `Statement.lean`;
  - moving (M)/(C) to App. B, because it edits App. B;
  - rewording (M1)–(M3).

## Write wave
Owner order: the lead plans and reviews; workers write.
- **Units:** 11 disjoint base-line units (FABLE §9). Each worker writes `tex/U<k>.tex` for its range only, and the manager splices them with `tools/splice.py`.
- **Owners:** Opus for U3, U6, U7, U8, U9-F1 and U10; Sonnet for U1, U2, U4, U5 and U11; a Haiku mechanical pass after the splice.
- **Waves:** 3–4 workers per wave.
- **Gates per commit:**
  - a full build with 0/0/0/0;
  - `lockcheck.sh`;
  - a non-author step check: Astra until 06:34 CT, then a non-author Fable CP;
  - the lead's integration review.
- **A goes first:** its SHA goes to the Theory manager on the non-author PASS; then A-F1; then the B drafts, held.

## Decisions for the Theory manager
1. Approve A (Z1–Z6 + Hoeffding), A-F1, and the B drafts R1–R4, which stay held.
2. Confirm that (M1)–(M3) stays word for word. This is the lead's call, and the reason A is below the scout's 135–147.
3. F4 goes to HQ at the freeze.
