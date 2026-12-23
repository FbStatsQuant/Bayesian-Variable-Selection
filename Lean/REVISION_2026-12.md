# Revision of the Lean code, December 2026

Scope: the 50 main theorems of `Lean/scripts/check.sh` and the modules they use. Branch `lean/revision-2026-12`, from
`88e6d501`. Base text for the statements: `Manuscript/jrssb_draft`.

## Result

- **All 50 mains are proved.** The final sources (`cdafd6b1`) build from an empty build folder: all 185
  modules. The source has no `sorry`, `admit`, `native_decide` or `axiom`, and every main depends only on `propext`,
  `Classical.choice` and `Quot.sound` ("three standard" in the tables).
- **No false statement was found.** Every main matches the paper, up to deviations that were already signed and three
  small unsigned points (O3, O5 and O6 below). O3 makes the Lean statements stronger. O5 is the weaker of two readings of
  one sentence. O6 leaves out three facts that hold for every calibration. The paper's conclusions stand in all three cases.
- **No statement changed.** The 50 statements and everything of this library that they rest on (503 constants in all, the 50
  included) were recorded from an untouched checkout of `88e6d501`. After the revision they are identical. The comparison
  is on the elaborated terms, not only on the text.
- **What changed:** stale comments and docs brought in line with the code; about 1,900 net lines of unused or duplicate
  helper lemmas removed, with two modules; linter warnings fixed and the options that hid them removed; one new example
  for Theorem 4, Part 4, in which the scored set is what the run drew. The deletion of
  `LX.dt`, `projSq*`, `lem_chi_a` and `ChiSqMgf.toLe` is recorded in `DECISIONS.md`.
- **Tools:** the statement guard now covers all 50 mains (it covered six), and `owls_build.sh --file` checks a single
  file. The guard was tested on two deliberate changes in a scratch copy: an extra hypothesis in `cor_coef_Ia`, and a
  different constant in the definition `CL` of Corollary 3. It failed on both, as it should.
- **Reviews:** the scripts, the edits and this report were each read by an AI agent that had not written them.

How the statement check was done: five AI agents, none of which had written the code, compared every main with the paper,
clause by clause and definition by definition. They read all statements and the definitions behind them. They read the
proofs only in samples; proofs are checked by Lean.

## The 50 mains

"Signed deviations" are listed in the `CP1_*.md` files, `PAPER_DELTA.md` and `PAPER_DELTA_thm2.md`. O1, O2, … are the open
items after the tables. "Fixed" also covers the helper modules of that theorem.

### Theorem 1 (`thm:dist`)

| Main | File (`Lean/SmcBvs/`) | Build | Axioms | Statement | Issues left | Fixed |
|---|---|---|---|---|---|---|
| `thm_th_dist` | `ThmD/Proof.lean:305` | ok | three standard | match, signed deviations (D1, D2, V1, L-3) | O4 | docstrings that named the old `dist1_good` |
| `thm_th_dist_window` | `ThmD/Proof.lean:45` | ok | three standard | match, signed deviations (same) | O4 | same; the inputs of `N(M)` listed correctly |
| `thm_th_dist_density` | `ThmD/Proof.lean:366` | ok | three standard | match, signed deviations (same); signed companion, not a separate paper claim | O4 | – |
| `thm_th_dist_window_density` | `ThmD/Proof.lean:346` | ok | three standard | match, signed deviations (same); signed companion | O4 | – |

### Theorem 2 (`thm:select`)

| Main | File (`Lean/SmcBvs/`) | Build | Axioms | Statement | Issues left | Fixed |
|---|---|---|---|---|---|---|
| `thm_th_select` | `ThmS/Proof.lean:64` | ok | three standard | match, signed deviations (D1–D3 as for Theorem 1; D-S1, D-S2) | unused `hφ1` (O8) | docstrings of `ThmS/*`; duplicate χ² lemmas removed |

### Corollary 1

| Main | File (`Lean/SmcBvs/`) | Build | Axioms | Statement | Issues left | Fixed |
|---|---|---|---|---|---|---|
| `cor_fixed_effects` | `ThmS/Proof.lean:190` | ok | three standard | match, signed deviations (as Theorem 2) | two hypotheses that the proof does not need (O8) | docstrings |

### Theorem 3 (`thm:mis`)

| Main | File (`Lean/SmcBvs/`) | Build | Axioms | Statement | Issues left | Fixed |
|---|---|---|---|---|---|---|
| `thm_mis` | `ThmM/Proof.lean:34` | ok | three standard | match, signed deviations (D-M1 to D-M8, D3) | O3 | stale line numbers and labels; unused wrappers in `PopM0` |

### Corollary 2 (`cor:many`)

| Main | File (`Lean/SmcBvs/`) | Build | Axioms | Statement | Issues left | Fixed |
|---|---|---|---|---|---|---|
| `cor_many_dist` | `Cor2/Proof.lean:198` | ok | three standard | match, signed deviations (D1–D3, D-S1, D-S2, D-C1 to D-C4) | O3 | file names in headers; unused lemmas in `LemmaR` |
| `cor_many_dist_window` | `Cor2/Proof.lean:218` | ok | three standard | match, signed deviations (same) | O3 | same |
| `cor_many_select` | `Cor2/Proof.lean:244` | ok | three standard | match, signed deviations (same) | O3 | same |

### Corollary 2G (`cor:manyG`)

| Main | File (`Lean/SmcBvs/`) | Build | Axioms | Statement | Issues left | Fixed |
|---|---|---|---|---|---|---|
| `cor2g_part1_dist` | `Cor2G/Proof.lean:29` | ok | three standard | match, signed deviations (D-G1, D-G2, D-G5) | O1, O3 | header that said "not yet compiled"; unused lemmas |
| `cor2g_part1_select` | `Cor2G/Proof.lean:60` | ok | three standard | match, signed deviations (same) | O1, O3 | same |
| `cor2g_part2_dist_fg0` | `Cor2G/Proof.lean:107` | ok | three standard | match, signed deviations (D-G3, D-G4, D-G5) | O1, O3 | docstrings attached to the wrong definitions |
| `cor2g_part2_dist_fgh` | `Cor2G/Proof.lean:132` | ok | three standard | match, signed deviations (D-G4, D-G5) | O1, O3 | same |
| `cor2g_part2_dist_fj` | `Cor2G/Proof.lean:156` | ok | three standard | match, signed deviations (D-G4, D-G5) | O1, O3 | – |
| `cor2g_part2_select_fg0` | `Cor2G/Proof.lean:182` | ok | three standard | match, signed deviations (D-G3, D-G4, D-G5) | O1, O3 | as `dist_fg0` |
| `cor2g_part2_select_fgh` | `Cor2G/Proof.lean:222` | ok | three standard | match, signed deviations (D-G4, D-G5) | O1, O3 | as `dist_fgh` |
| `cor2g_part2_select_fj` | `Cor2G/Proof.lean:260` | ok | three standard | match, signed deviations (D-G4, D-G5) | O1, O3 | – |

### Corollary 3 (`cor:coef`)

| Main | File (`Lean/SmcBvs/`) | Build | Axioms | Statement | Issues left | Fixed |
|---|---|---|---|---|---|---|
| `cor_coef_Ia` | `Cor3/Proof.lean:28` | ok | three standard | match, signed deviations (D-C3-1 to D-C3-12) | O3 | – |
| `cor_coef_Ib` | `Cor3/Proof.lean:43` | ok | three standard | match, signed deviations (same) | O3 | notes on two differences from the paper that no longer exist |
| `cor_coef_IIa_transfer` | `Cor3/Proof.lean:70` | ok | three standard | match, signed deviations (same) | O3 | – |
| `cor_coef_IIa` | `Cor3/Proof.lean:105` | ok | three standard | match, signed deviations (same; D-C3-11) | O3 | docstring that promised more than the statement |
| `cor_coef_IIa_window` | `Cor3/Proof.lean:143` | ok | three standard | match, signed deviations (same) | O3 | – |
| `cor_coef_IIb` | `Cor3/Proof.lean:181` | ok | three standard | match, signed deviations (same) | O3 | one note on a difference that no longer exists |

### Theorem 4 (`thm:smc`)

| Main | File (`Lean/SmcBvs/`) | Build | Axioms | Statement | Issues left | Fixed |
|---|---|---|---|---|---|---|
| `thm_smc_part1` | `Thm4/Proof.lean:22` | ok | three standard | match, signed deviations (D-T4-8) | – | docstrings from before the proofs |
| `thm_smc_part2` | `Thm4/Proof.lean:40` | ok | three standard | match, signed deviations (D-T4-9) | – | same |
| `thm_smc_part3` | `Thm4/Proof.lean:69` | ok | three standard | match, signed deviations (the shared ones, D-T4-1 to D-T4-5) | – | same |
| `thm_smc_part4` | `Thm4/Proof.lean:96` | ok | three standard | match, signed deviations (D-T4-6) | – | new witness: the hypotheses also hold when the scored set is what the run drew |
| `thm_smc_part5` | `Thm4/Proof.lean:116` | ok | three standard | match, signed deviations (D-T4-10) | – | docstrings |
| `thm_smc_random_calib_fixedN` | `Thm4/Proof.lean:149` | ok | three standard | match, signed deviations (D-T4-11), except three facts left out (**unsigned**) | O6 | docstrings |
| `thm_smc_random_calib_asymp` | `Thm4/Proof.lean:222` | ok | three standard | match, signed deviations (D-T4-11), except three facts left out (**unsigned**) | O6 | docstrings |
| `thm_smc_guarded` | `Thm4/Proof.lean:272` | ok | three standard | match, signed deviations (D-T4-7) | – | docstrings |
| `thm_smc_worst_case` | `Thm4/Proof.lean:309` | ok | three standard | match, signed deviations (D-T4-12, D-T4-13), except one **unsigned** reading | O5 | docstrings |

### Theorem 5 (`thm:bridge`)

| Main | File (`Lean/SmcBvs/`) | Build | Axioms | Statement | Issues left | Fixed |
|---|---|---|---|---|---|---|
| `thm_bridge_T1` | `Thm5/Proof.lean:41` | ok | three standard | match | – | duplicate helper lemmas merged |
| `thm_bridge_T2` | `Thm5/Proof.lean:75` | ok | three standard | match | unused `hR` (O8) | same |
| `thm_bridge_T3` | `Thm5/Proof.lean:87` | ok | three standard | match | – | same |
| `thm_bridge_T4` | `Thm5/Proof.lean:102` | ok | three standard | match | – | same |
| `thm_bridge_T5` | `Thm5/Proof.lean:112` | ok | three standard | match | – | same |
| `thm_bridge_T_large` | `Thm5/Proof.lean:133` | ok | three standard | match, signed deviations (D-T5-1, -2, -5, -8) | O2 | duplicate helper lemmas merged |
| `thm_bridge_S0` | `Thm5/Proof.lean:172` | ok | three standard | match, signed deviations (D-T5-1, -2) | O2 | docstring of `CertS0` |
| `thm_bridge_C1a` | `Thm5/Proof.lean:220` | ok | three standard | match, signed deviations (D-T5-15) | – | – |
| `thm_bridge_C2i` | `Thm5/Proof.lean:234` | ok | three standard | match, signed deviations (D-T5-1) | unused `hL`, `hφ1` (O8) | – |
| `thm_bridge_retained` | `Thm5/Proof.lean:253` | ok | three standard | match (bounds deviation D-T5-1; not a separate paper claim) | – | – |
| `thm_bridge_C2i_search` | `Thm5/Proof.lean:262` | ok | three standard | match, signed deviations (D-T5-1, -3) | O2 | – |
| `thm_bridge_C2ii` | `Thm5/Proof.lean:282` | ok | three standard | match, signed deviations (D-T5-1, -2, -3) | O2 | duplicate helper lemma merged |
| `thm_bridge_guarded` | `Thm5/Proof.lean:315` | ok | three standard | match, signed deviations (D-T5-12) | O2 | – |

### Corollary 4 (`cor:visit`)

| Main | File (`Lean/SmcBvs/`) | Build | Axioms | Statement | Issues left | Fixed |
|---|---|---|---|---|---|---|
| `cor_visit` | `Thm5/Proof.lean:333` | ok | three standard | match, signed deviations (D-T5-1, -3, -8) | O2 | duplicate helper lemmas merged |

### Remark `rem:search`

| Main | File (`Lean/SmcBvs/`) | Build | Axioms | Statement | Issues left | Fixed |
|---|---|---|---|---|---|---|
| `rem_search` | `Thm5/Proof.lean:371` | ok | three standard | match, signed deviations (D-T5-1, -2) | O2 | – |
| `rem_search_P2` | `Thm5/Proof.lean:402` | ok | three standard | match | – | – |
| `rem_search_SP` | `Thm5/Proof.lean:412` | ok | three standard | match, signed deviations (D-T5-1) | O2 | – |


## Open items for the owner, most serious first

**Update 2026-12-23.** The owner approved O1 to O6 as proposed. O1, O2, O3, O5 and O6 are done on the branch
`lean/nonvacuity-2026-12` (a "Settled" line under each); O4 is a paper edit and is with Writing. No statement changed.
O7 to O11 stay as they are. The rest of this report describes the state of 2026-12-22.

None of these blocks the use of the results. The first two are missing checks in Lean, the next four concern the paper or a
signature, and the rest are upkeep of the code.

**O1. Corollary 2G has no Lean example showing that its hypotheses can hold together.** The other results have one, for
Theorem 5 and Corollary 4 only in part (O2). Four examples are written out by hand in `CP1_cor2g.md` §3. An AI reviewer
checked them; one step, the constant `L = 1` in A4 for one example, was not fully proved, and a larger `L` is allowed there.
*Proposed:* add `Cor2G/NonVacuity.lean`.
*Settled 2026-12-23:* `Cor2G/NonVacuity.lean`, four examples that cover the eight mains ((FG-0) for the weights 1/3, 1/3, 1/3 only). A4 holds with `L = 1` in that example.

**O2. Theorem 5 and Corollary 4: the example for the conditions on the sampler output is only in words**
(`CP1_thm5.md` §3). Lean proves that the assumptions on the data and on the run can hold; it does not prove that the
output conditions can hold with them. An AI reviewer found no conflict.
*Proposed:* formalise it.
*Settled 2026-12-23:* `Thm5/NonVacuityOutput.lean`, with condition C2(ii) for the augmented method, for settings
with `B ≤ 16`. The conditions (V½), (V0) and that of T(2) are shown only for one block (`J = 1`). Limits: `CP1_thm5.md` §3.

**O3. Sample size in "defined posterior" (`n ≥ 3`) is not signed for Theorem 3 and Corollaries 2, 2G and 3.** The paper
asks `n ≥ 3`; the Lean predicate `Exceptional` (`Model/Data.lean`) does not. Lean therefore also covers `n = 2`, which is
stronger, and all large-sample claims start later anyway. For Theorem 2 it is recorded (note N2 of `CP1_thm2.md`).
*Proposed:* one signed line in `DECISIONS.md` for the other four results. Do not change the definition: it is under every
main.
*Settled 2026-12-23:* signed line in `DECISIONS.md`.

**O4. The paper's A3 cannot hold at `n = 1`.** `2 ≤ p ≤ n^A` gives `2 ≤ 1` there. Lean assumes it for `n ≥ 2` (signed, D1).
*Proposed:* add "for `n ≥ 2`" to A3 in the paper. No Lean change. This concerns every result that
assumes A3; the tables mark it at Theorem 1 only.

**O5. Theorem 4, worst case, third claim (`thm_smc_worst_case`): the example may depend on `N`.** In the paper's proof the
weights depend only on `a` and `M`. The sentence in the paper can be read both ways, and both support the conclusion that
about `M_n` particles are needed.
*Proposed:* one sentence in D-T4-12 of `CP1_thm4.md`. Optional: prove the stronger order (`∃` before `∀ N`); this changes a
main's statement, so it needs your decision. The existing examples do not use `N`, so it should be provable.
*Settled 2026-12-23:* sentence added to D-T4-12; the optional stronger statement is not taken.

**O6. The two random-calibration mains of Theorem 4 leave out three deterministic facts** that Parts 2, 4 and 5 state
(two bounds, and that `Σ` is positive semidefinite). They hold for every calibration, so nothing is lost.
*Proposed:* one sentence in `CP1_thm4.md`.
*Settled 2026-12-23:* sentence added to D-T4-11.

**O7. About 3,300 lines (some 360 declarations) are used by no main and by no example, and were kept.** The count is
approximate. Some state parts of paper lemmas that no theorem needs. The rest are older routes: much of
`Thm4/ReversibilityCore.lean`, `Cor2/LemmaR.lean` and `Thm4/AbstractStreamCore.lean`, and the `full_to_cand_*` lemmas of
Corollary 2.
*Proposed:* keep the paper facts, delete the older routes. Your decision, because some were kept on purpose.

**O8. Hypotheses that the proofs do not use:** `φ ≤ 1` in `thm_th_select` and `thm_bridge_C2i`; `1 ≤ L` in
`thm_bridge_C2i`; and, through these two, the same ones in `cor_fixed_effects` and `thm_bridge_C2i_search`. Also `1 ≤ R` in
`thm_bridge_T2`, and the lower bound `b̲` in parts (ii) and (iv) of `cor_fixed_effects`. They are the paper's own conditions.
*Proposed:* keep them. Removing them changes statements and gains nothing.

**O9. Duplicates that remain.** Small lemmas proved twice in different parts (`Qscore_smul`, `modelPrior_pos_of_mem`,
`exceptional_scaleY`, `pad_quad`, and others), and `cD` defined twice with the same body. Harmless; merging them means moving
lemmas between parts.
Also left: `gramHn` and `TransferIneqK` are each defined twice inside Corollary 2G, joined by a bridge lemma; `epsN` is the
paper's `ε_n` in `Hellinger/Basic.lean` but an unrelated error term in `ThmS/FD/Frame.lean` (rename the second); one case
split in `Cor2G/Part2/Bridge.lean` has a branch that cannot occur; some proofs use `simp` before other steps, which may
need repair when Mathlib is updated.

**O10. Build time.** A build from an empty folder takes about 13 minutes on 10 cores. The slowest module took 41 seconds
(`Cor2G/Part2/FGReductions.lean`); times change with the load of the machine. Of the 21 raised heartbeat limits (all in
Corollary 2G), 20 were not needed and are gone; the one at `fg0_implies_fg` went from 4,000,000 to 400,000.
*Proposed:* nothing now.

**O11. The title of `ThmS/Statement.lean` still says "(CP1)", with two empty headings.** The older six-main guard compares
this file byte by byte, so a comment fix there needs a new hash.

## Not checked, or checked only in part

- **Proof texts** were read in samples only; Lean checks them. The statement comparison is by reading, not by machine.
- **Guard test:** the two deliberate changes were caught. The third step (the restored scratch copy must pass) was stopped
  by a time limit; the pass on the final code takes its place.
- **Intermediate commits:** only the last commit was built from an empty build folder. The commits up to `62d3a20b` between the
  clean-up steps do not all build, so squash them when merging, or skip them in a `git bisect`.
- **Linter:** the compiler still prints two warnings, for the unused hypotheses `hφ1` (`thm_th_select`) and `hR`
  (`thm_bridge_T2`), which belong to main statements. Mathlib's stricter linter also lists about 25 helper lemmas and definitions
  with an unused instance argument, and one simp lemma not in normal form (`rescalePips_inv`). These were left. Eleven helper
  lemmas keep an unused hypothesis whose name starts with `_`.
