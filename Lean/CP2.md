# CP2 (midpoint) — shared lemmas proved

Branch `lean/thm1`. Plan and module numbering: `CP1.md` §3. Item-level status: `STATUS.md`. Deviations: `PAPER_DELTA.md`.

## 1. What is proved (0 sorry in these modules; `#print axioms` = propext, Classical.choice, Quot.sound)

| Plan # | Module | Content |
|---|---|---|
| 1 | guard lemmas | G-a `postNum_univ_pos_lt_top`, `postProb_mem_Icc`; G-b `hellAff_mem_Icc`; G-c `lambdaMin_eq_min_eigenvalues`; G-d `nonvacuous_general` (all constant tuples) |
| 2 | `Posterior/` | lem:IGint, k-dim Gaussian integral, lem:slab, prop:closed eq. (m), conditional law of v |
| 3 | `Scale/Basic` | L-SCALE |
| 4 | `Hellinger/Reduction` | L-HELL (H-pop), (H-id) |
| 5 | `LinAlg/` | lem:spec (a)–(e), λ_min = min eigenvalue, colProj trace = rank, det ratios (rank-one updates instead of interlacing), 1/10-net |
| 6 | `Probability/Gaussian` | (F3), (F4), rotation invariance, χ² mgf of projections |
| 7 | `Probability/ChiSquare` | (F1), (F2) = lem:chi(a), Laurent–Massart, Gamma tails (mgf-characterised, DECISIONS L-8; Cochran avoided) |
| 8 | `Probability/SubExp` | B1.0, B1.1, Chernoff tails for i.i.d. sums |
| 9 | `Design/` | L-DES: B1(a)–(c), B2(a)–(e), B2-core, `ldes_truth` (P(E_desᶜ) ≤ 5p e^{−c₂n/L⁴}, (i)–(v) on E_des) |
| 11 | `Prior/Lemmas`, `Design/B2` | [P1] lem:prior (a)–(e), size tail, window arithmetic, cutoff `mcut`, D-1.1 `qwin_le_log` |

Neon CP2b statement read (`plan/NEON_CP2b_STATEMENT_READ.md`, at 490b6492): **MATCH, 9.5/10, 0 blocking**; M2 fixed in
`PAPER_DELTA.md`; M1 and N3 (six structures preserved under `TruthSeq.affine`, for Step 1) are CP3 items; N4 (`colVec` in
`B1.lean`) is cosmetic.

Full `scripts/check.sh --allow-sorry` passes; the only `sorry` is the main theorem `thm_th_dist`. ≈ 8.5k lines.
L-SIZE is not on Theorem 1's chain (companion only); its size-tail instance goes with Lemma X.
No paper step found false. Deviations so far: D1–D3, S1 (CP1, approved), G1–G2 (implicit hypotheses made explicit).

## 2. Remaining gaps (CP3)

| Plan # | Item | Planned agent-days |
|---|---|---|
| 2 (rest) | orthonormal contrast basis U, density f₀ of y_c, contrast identity T01(i); export the conditional law θ_S \| S, v, y (Neon CP2b M1, for X.md §6) | 2–4 |
| 10 | `Dist/Transfer`, Lemma T (Dudley VC bound, Sauer–Shelah, Prop. R ghost sample + swaps, layer cake) | 12–20 |
| 12 | `Dist/LemmaX`, X.md §0–§8: X1–X4, [P1] lem:num, lem:den, thm:Ta, T01(ii) envelope, size-tail instance R_m | 23–40 |
| 13 | `Dist/Dist1` (DIST12 §D.0–D.5) | 4–6 |
| 14 | `ThmD/Proof` (PROOF.md §3–§6, D-1.2, D-3.1, design-then-noise plumbing) | 6–10 |
| Q1 | companion theorem, n₀(M) sequence-uniform (HQ ruling 11-30) | 1–2 |
| 15 | Neon module reviews, final audit, fidelity council | 5–8 |
| | **Total remaining** | **53–90** |

## 3. Revised estimate

CP2 covered plan items worth 50–80 agent-days in about 3.2 h of wall clock (09:26–12:39 commit times, 11-30) with
two Sonnet workers. The CP1 unit was far too pessimistic for library-style lemmas. The remaining items are the hard
ones: Lemma T's ghost-sample symmetrisation on product measures, and Lemma X (longest chain, X4 fractional moments).
A hardness factor of 3–5 over the CP2 rate gives **CP3 in about 2–5 working days** of wall clock with two workers.
Risks that could double it: measurability of the sup event in Prop. R (fallback: outer-measure version, already the
D3 convention); the conditional Normal–IG laws in X2 (built on `cond_law_integral`); constant tracking in X4.
