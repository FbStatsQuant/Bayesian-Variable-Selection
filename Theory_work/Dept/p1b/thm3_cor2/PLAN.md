# Pod 3 reduction plan: Theorem 3 (`thm:mis`) + Corollary 2 (`cor:many`)

Branch `theory/p1b-thm3-cor2` (from main 051224fe). The estimates come from reading the sources, not from a rewrite. The
numbers to report are the measured PDF after the write wave. Sources: `plan/FABLE_THM3.md` (lead theorist, §§1–9),
`plan/ASTRA_THM3_SCOUT.md` (independent scout), `plan/ASTRA_CHECK_FABLE_THM3.md` (non-author check of Z1–Z8: all
confirmed, Z1–Z6 with fixes) and `plan/ASTRA_COR2_RECHECK.md` (re-verification of the Cor 2 scout: all 4 cuts adopted,
cuts 2 and 4 with a fix).

## Where the length is (baseline build: 190 pp, 0 errors/undefined/multiply-defined)
| §A.4 block | A3 lines | Pages | Frozen Lean |
|---|---|---|---|
| Thm 3 proof (conventions, inputs, P, M0, F1, F2, (ii), (i), (iii), setting/remarks) | 1–568 | 84–94 (≈10.0) | `ThmM/*`, 6561 lines (PostP 1124, PopM0 1123, LILCore 1076, LimitsF2 801, …) |
| Cor 2 (Lemma R, (i), Thm 2 restated, (ii)) | 569–751 | 94–97 (≈3.3) | `Cor2/*`, 3131 lines (Proof 290, LemmaR 945, witnesses 1824) |
| Cor 2 notes; three complements (Prop N + notes 2nd copy) | 752–904 | 97–100 (≈2.9) | — |

Main sources of length: (a) duplicates of material that §A.1 and App. B already contain (inputs (I-1)–(I-4), Lemma P,
Lemma H = `lem:B-hell`(a), Prop N and its notes = `prop:B-A8b`/`prop:B-Cbeta`/`app:B-mis`); (b) Part (i) argued twice;
(c) audit/cross-check prose; (d) Cor 2 restating and re-applying Thm 2 twice.

## Proposed changes (two commits)
**Commit A: zero-Lean.** Prose and route-neutral cuts; frozen Lean unchanged and still matches step by step.
| Item | Change | TeX lines | Pages |
|---|---|---|---|
| Thm 3 Z1 | Delete A3's 2nd copy of Prop N + notes (App. B keeps the complete copies, proof included) | −113..−116 | ≈−2.0 |
| Thm 3 Z2 | (i): cite `lem:B-hell`(a) for Lemma H; keep one route (posterior mean, as in Lean); drop `A3:hellred` route | −40..−52 | |
| Thm 3 Z3–Z7 | Setting/remarks keep only the proofs; inputs and Lemma P by citation of §A.1 (`A2:slab`, `A2:closedform`, `A2:smoother`, `A2:summaries`, `A0t:condlaw`, `A0t:ridgefit`); F1 proof by citation; remove audit prose; trims in (ii)/(iii) | −140..−173 | |
| Thm 3 Z8 (N3) | (I-6) restated as the UPPER Hartman–Wintner bound (= Lean `hartman_wintner_upper_eventually`); `A3:L` proof uses δ_j exactly as Lean's `lilSet_ae`; 3 matching phrases | +5 | |
| Cor 2 cuts 1, 3, 4 | Cite Thm 2 once by its STATEMENT (no Thm 2 internals; safe w.r.t. Pod 2's Part C rewrite); compress R(e) inheritance + both counterexamples (full-model checks kept); condense R(o)–(d) (self-contained rowwise argument, so no dependence on M0(a)'s proof) and the (i) pointer | −55..−68 | ≈−1.1 |
| Cor 2 side of complements | | −10..−12 | ≈−0.2 |
| **Commit A total** | | **≈ −353..−416** | **≈ −6.4..−7.5** |

**Commit B: route changes** (each droppable on its own; disjoint text and Lean modules).
| Item | New route | TeX lines | Lean lines | Risk |
|---|---|---|---|---|
| B1 Thm 3 (i) | Two conditional tails (gamma tail for v, Gaussian tail for the slab draw) on each model, using the verified `Dist/LemmaX/CondLaw` (`igMeasure_tail`, `cond_theta`, no data hypotheses) with the `good_cond` slice/normaliser template; replaces the posterior-moment calculation | 0..−10 | −450..−600 (`PostP`, `PartI`) | Medium |
| B2 Thm 3 (ii)+(iii) | One log-odds comparison against a comparator model (C for underfits, T for strict supersets), with limits instead of explicit envelopes; determinant ratios from `LinAlg/SpectralDet` | −8..−14 | −60..−140 (`PartII`, `PartIII`, `ScoreF1`) | Low–Med |
| B3 Cor 2 (ii) | Transfer the bounded loss once, then Markov at 1/2 on the full space: any-tie-rule failure ⊂ {L ≥ 1/2}, probability ≤ 2C_E r_n with the stated onset | −26..−30 | −14..−22 (`Cor2/LemmaR` 435–473) | Medium |
| **Commit B total** | | **−34..−54** | **−524..−762** | |

**Plan total (A+B):** §A.4 904 → ≈434–517 source lines; ≈16.3 → ≈7.8–9.3 pp (−7.0..−8.5 pp). Lean: `ThmM` 6561 → ≈5820–6050;
`Cor2` −14..−22. Optional Lean-only tidying for the Lean pod's choice (no paper change): about 90 unused `ThmM`
declarations, factor the full-measure events, `phi_inj`, up to ≈ −140. Not adopted: ridge centre + score limit
together (0..−4 TeX, −30..−80 Lean, Medium); weaker LIL (rejected: no paper gain, `LILCore` is verified).

## Risks
- B1 is the only sizeable Lean re-proof (joint-slice numerator, ENNReal conversion, ν − √(2νt) > 0 eventually). If
  it fails in Lean, commit A stands alone (that is why A is a complete zero-Lean state and (i) is rewritten twice).
- Citation-only steps depend on §A.1 item letters that Pods 1 and 2 may renumber (see below).
- B3: the pushforward identity holds for candidate-data events only; the tie-rule argument goes through {L ≥ 1/2}.
- Readability gate: each cited item must match hypotheses exactly (IG convention, empty-model cases, nonempty
  guards in F1); Astra C listed the fixes, and the writer applies them.

## Shared items and consumers
- **No edits** to §A.1, App. B, `B2_result_remarks`, `sections/`, A1/A5 or `Lean/`. Lock check = empty diff outside
  A3 + verbatim lock spans; statements print nowhere in A3.
- **A3 labels removed (no consumer outside A3):** `A3:H` → `lem:B-hell`(a); `A3:hellred` (no redirect needed);
  `A3:N`, `A3:sec-N`, `A3:sec-comm` → `prop:B-A8b`, `app:B-mis`.
- **Kept with item letters fixed:** `A3:M0` (a)–(e) (Cor 3: A5 l.21, 32); `A3:R` (o),(a)–(e) (A1 l.619; A5 l.21, 530,
  607); `app:thm3`; `A3:sec-T2`, `A3:sec-cor2i`, `A3:sec-cor2ii`; `A3:sec-P`; (I-4) items 1, 2.
- **§A.1 items that become read-only Thm 3 dependencies (item letters must not move):** `A2:closedform`,
  `A2:smoother`(e), `A0t:condlaw`(b), `A0t:ridgefit`, `A2:summaries` via `lem:B-post` items 1, 2, `lem:B-hell`(a),
  `sec:B-posttools` notation. All are already used by Thms 1–2/Cor 2G. The usage map is stale for Thm 3 and needs a refresh.

## Decisions for the Theory manager
1. Approve the plan: commit A, and commit B with B1, B2 and B3.
2. Agree that App. B's copies of Prop N and the notes become the only copies (Z1). No App. B edit.
3. Freeze the item letters of the seven §A.1 items above for Pods 1 and 2.
4. Options only (statement-adjacent, outside the pod, not done): signed note 2 wording "through the upper bound in
   the LIL" (`B2_result_remarks` l.74–76, `B_assumptions` l.389–390); move the proofs of notes 3–5 to App. B
   (−18..−26 more lines, edits App. B).

## Write wave (after OK)
Fable lead writes the Thm 3 parts of A and B in A3_thm3.tex. An Astra writes the Cor 2 parts in a staging file, and
the manager splices them in. Each commit gets a full build (0/0/0) and `tools/lockcheck.sh`. A non-author Astra and a
Fable review it (correctness, then clarity). Then the hand-off memo. All Astra work is committed by 06:10–06:25 CT 12-10.
