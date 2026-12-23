# Hand-off memo: Theorem 3 (`thm:mis`) and Corollary 2 (`cor:many`), Phase 1B reduction

To: the Lean Dept's per-result pod `lean/p1b-thm3-cor2`, through the Theory manager, HQ copied.
From: Pod 3 (`theory/p1b-thm3-cor2`). 2026-12-09. Paper file: `Manuscript/jrssb_draft/appendix/A3_thm3.tex` (§A.4).

**What the Lean pod has to do, in one paragraph.** Nothing for commit A. Commit B has two parts (HQ dropped B1, the
re-proof of Theorem 3 (i), on 2026-12-09; there is no `PartI` re-proof pod). **B3** (Cor 2) changes one proof body,
39 → about 20 lines. **B2** (Theorem 3 (ii), (iii)) needs no new Lean proof; an optional simplification is available.

## (a) Status

**Sources.** Main `daa0cf7f` holds `Lean/SmcBvs/ThmM/` and `Lean/SmcBvs/Cor2/` identical to the frozen tags
`lean-thm3-original` (`afd0e99a`) and `lean-cor2-original` (`d9f6abcb`). Line numbers below for `ThmM` and `Cor2` are
valid on both. Line numbers for baseline modules (`Dist`, `Posterior`, `LinAlg`, `Probability`, `ThmS`, `Cor2G`) are
those of main `daa0cf7f`. No module other than the root `Lean/SmcBvs.lean` imports `ThmM`.

**Statements and assumptions:** unchanged, word for word (lock check: empty diff outside A3 and the pod folder).

| State | A3 lines | §A.4 pages | Paper pages | Lean |
|---|---|---|---|---|
| Before Phase 1B (rebased) | 904 | 16.35 | 188 | frozen tags |
| **Commit A, merged to main `daa0cf7f`** | 611 | 10.57 | 182 | **zero-Lean** |
| **Commit B (B2 + B3), on main `daa0cf7f`; HELD on the branch** | 575 | ≈10.0 | 181 | B3 only (below) |

**Commit A is zero-Lean.** Every surviving paper step is the step the frozen Lean formalises. Three places moved the
paper *towards* Lean: the Hellinger bound is cited from `lem:B-hell`(a) (Lean: `hellinger_sq_le`); F1's RSS bound goes
through the ridge-fit bound with $(1+1/g)/(n+1)$ at $g=1$ (Lean: `one_sub_Msmooth_le_of_gram`); (I-6) is the upper
Hartman–Wintner bound and Lemma L uses Lean's $\delta_j$ (`hartman_wintner_upper_eventually`, `lilSet_ae`).
One inherited difference at commit A (review `R_A_THM3_P1`): in (ii) the paper bounded the score ratio from below by
an RSS ratio, while `PartII.lean:186–220` takes the limit of the actual ratio $(2b_0+Q_S)/(2b_0+Q_\Cc)$ from F2(b).
Same midpoint and same conclusion. **B2 removes this difference** (the paper now takes the Lean's limit).

**Commit B, by part.** Each part has a patch in `patches/` (B1's patch is kept there for the record only; it is NOT
in the commit).

| Part | Paper change | Lines | Pages | Lean |
|---|---|---|---|---|
| **B2** `B2_thm3_logodds.patch` | (ii), (iii): one log-odds comparison; F1(ii) removed | −10 | −0.22 | none required; optional −60 to −140 |
| **B3** `B3_cor2_markov.patch` | Cor 2 (ii)(b): transfer the loss once, Markov at 1/2 | −26 | −0.32 | est. −14 to −22 (`Cor2/LemmaR`) |

**B1 dropped (HQ, 2026-12-09):** it made the paper 18 lines longer, and Theorem 3's Lean is already green. Part (i)
keeps commit A's posterior-mean route, which is the frozen Lean route.

Reviews (non-author Astra): commit A PASS (fixes applied); B2 PASS-WITH-FIXES (paper mathematics passes; the
fixes were to this record and two nits, applied); B3 PASS (B1 was also reviewed, PASS-WITH-FIXES, before it was dropped). Records: `review/`, `WRITE_A_THM3.md`, `WRITE_A_COR2.md`,
`WRITE_B_THM3.md`.

## (b) Old → new step map, with the frozen Lean declarations

### Theorem 3

| Paper step (new A3) | Commit A | Commit B | Frozen Lean |
|---|---|---|---|
| Conventions, regular index, `A3:rss`, `A3:std` | notation cited from §A.1; two standardisation identities displayed | — | `ThmM/Statement`; `ScoreF1` `IsRegular`, `isRegular_not_exceptional`, `rssRaw_eq_sy_sq_mul_rssStd` |
| Inputs (I-1)–(I-6) | by citation (`A0t:condlaw`, `A2:closedform`, `A2:smoother`, `A0t:ridgefit`, `A2:summaries`); (I-6) = upper bound | B2: (I-3) states the determinant *ratio* bounds | baseline; `LILCore.hartman_wintner_upper_eventually` |
| Lemma P | response-scale laws from `A0t:condlaw`(b) + inverse-gamma moments | — | `PostP` §1 (moments), §4 (`BS`, `betaBar`, `theta_lintegral_le`) |
| Lemma M0 (a)–(e) | unchanged | — | `PopM0` (`popRisk_eq_sigma2C_iff`, `integral_x_mul_epsC_eq_zero`, `lemma_M0_c/d/e`) |
| Lemma F1 | same statement; proof by citation | B2: item (ii) (one-model determinant bound) removed; RSS bound is now (ii) | `ScoreF1` `lemma_F1_o`, `lemma_F1_i`, `lemma_F1_ii`, `lemma_F1_iii` |
| Lemma F2, `A3:lim` | unchanged | reference renumbered | `LimitsF2` `Omega0`, `lemma_F2_lim`, `lemma_F2_a/b/c` |
| (ii) | proof unchanged | B2: `A3:logodds` with comparator $\Cc$; limit of $q_S/q_\Cc$; `A3:ex` as a $\limsup$ | `PartII` `postModel_le_exp`, `tendsto_postModel_zero_of_not_superset`, `thm_mis_partII` |
| (i) Step 1 | `lem:B-hell`(a) + plug-in intercept → `A3:draw` | — | `PostP` `lemma_H`, `ex_delta_sq_le`, `delta_sq_le`, `draw_hell_sq_le`; `PartI` `postProb_hellinger_le_split` |
| (i) Steps 2–4 | posterior mean of $d_H^2$ → 0, Markov (one route) | — | `PostP` `postProb_slice_hellinger_le`; `PartI` `tendsto_condMeanV/VarV`, `tendsto_spread`, `tendsto_hellMeanBound_zero`, `tendsto_postProb_slice_hellinger_zero` |
| Lemma L, `A3:lil` | same statement; proof with $\delta_j$ | — | `LIL` `Omega1`, `lilSet_ae`, `lemma_L` |
| (iii) Step 1, `A3:gain` | $\mathrm{RSS}_T\le\norm{\mathsf u}^2$, $\mathrm{RSS}_S=\norm{\mathsf u}^2-\norm{P\mathsf u}^2$ | — | `ScoreF1.rssRaw_sub_le_proj_Zmat`; `PartIII` `colProj_quad_le_div`, `rssRaw_gain_le` |
| (iii) Step 2, `A3:odds` | unchanged but for one clause | B2: `A3:logodds` with comparator $T$; nested determinant ratio; $\nu/q_S$ convergent | `PartIII` `mul_log_le_quarter`, `tendsto_postModel_zero_of_ssuperset` |
| (iii) Step 3 | unchanged | — | `PartIII` `OmegaStar`, `thm_mis_partIII`; `ThmS/Summaries` `TS.hpm_mpm_of_half` |
| Setting and remarks | proofs of remarks 3, 4, 6 only | — | conclusion (0) = `lemma_M0_e`; `PartII.eventually_not_exceptional_of_mem_Omega0` |
| Complements (Prop. N, notes) | removed; Appendix B holds the only copies | — | not formalised |

### Corollary 2 (`Cor2/*`, identical on main and at `d9f6abcb`)

| Paper step (new A3) | Commit A | Commit B | Frozen Lean |
|---|---|---|---|
| Lemma R(o): the target is well defined | excess risk over the pair of A9$'$; independence and centring remove the cross term | — | `CandGaussianResidual.blp_unique` (`LemmaR.lean:243`), with `res_mean_zero`, `res_var_eq`, `res_orth` (`:192–213`) |
| R(a)–(c): candidate law, support, A2–A3 | condensed | — | `rowLaw_eq` (`:273`), `candLaw_eq` (`:303`), `toGaussianLinearModel` (`:318`), `toSelAssumptions` (`:334`) |
| R(d): posterior and law of the candidate data | kept (Borel events and bounded Borel losses, exact pushforward) | — | `map_DnC_eq_iidLaw` (`:310`), `measure_preimage_le/eq_iidLaw` (`:359, 368`) |
| R(e): what follows from the full model; two counterexamples | compressed; A10 example cited from Appendix B with the full-model checks kept | — | `full_to_cand_subGaussian` (`:633`), `full_to_cand_noNearCollinearity` (`:655`), `full_to_cand_boundedSNR` (`:921`); `Cor2/Counterexamples.lean` |
| (i) | pointer to the proof in Appendix A.2 (`A1:sec:cor`) | — | `cor_many_dist`, `cor_many_dist_window` (`Proof.lean:198, 218`) |
| (ii) Steps 1–3 | Theorem 2 cited once, by its statement | — | `cor_many_select_uncond` (`Proof.lean:101`), `cor_many_select` (`:244`) |
| (ii) Step 4: mean loss and HPM/MPM | A: direct transfer per candidate-data rule + half-loss cross-check | **B3:** transfer the mean loss once; failure for any tie rule ⊂ $\{\mathcal L_n\ge\frac12\}$; Markov on the full space | `outerExpLE_comp` (`LemmaR.lean:376`), `integral_lossExact_le_of_outerExpLE` (`:405`), `hpm_mpm_of_outerExpLE` (`:426–473`) |

## (c) Lean delta

**Commit A: 0.** (Docstrings in `ThmM` quote old A3 line numbers; a comment-only refresh.)

**B2 (`ThmM/PartII`, `PartIII`, `ScoreF1`). Nothing must change.** The two terminal limits already prove what the
new text needs (§(d)). If the optional simplification is done:
- **bypassed, each used only inside its own terminal proof:** `postModel_le_exp`, `half_mul_log_succ_le`
  (`PartII.lean:84, 152`); `mul_log_le_quarter` (`PartIII.lean:169`);
- **bypassed, no other proof callers at the tag:** `F1_half_le_f`, `lemma_F1_ii_upper`, `lemma_F1_ii_lower`,
  `lemma_F1_ii` (`ScoreF1.lean:443–484`, 42 lines); callers of `lemma_F1_ii` are `PartII.lean:113–114` and
  `PartIII.lean:289–290` only;
- **kept, used elsewhere:** `log_scoreW`, `scoreW_pos`, `lemma_F1_o`, `lemma_F1_i`, `lemma_F1_iii` (keep the name; it
  is the paper's F1(ii) now), `rssRaw_gain_le`, `lemma_L`, the two terminal limits, `thm_mis_partII`,
  `thm_mis_partIII`.
- **Estimate:** −60 to −140, unmeasured.

**B3 (`Cor2/LemmaR`).** Restated body only: `CandGaussianResidual.hpm_mpm_of_outerExpLE` (`:426–434` header kept,
`:435–473` body, 39 lines → 17–25). Nothing removed. Its caller `Cor2/Proof.lean:164–184` keeps its witness,
integrability proof and both bounds. **Estimate:** −14 to −22.

**Optional Lean-only tidying (no paper change; the Lean pod decides).**
- Unused `ThmM` declarations (name scan, 90 lines): `LILCore.hartman_wintner_upper_lil` (32); `PopM0`
  `integrable_x_mul_x`, `integrable_x_mul_y`, `integrable_y_sq`, `one_sub_rho2S_ge`, `lambdaMin_popCovX_pos_of_A8a`,
  `lambdaMin_popCorrX_pos_of_A8a`, `lemma_M0_c_of_A8a`, `lemma_M0_d_of_A8a` (43); `ScoreF1.rssRaw_antitone` (15).
  Also `PostP` `gram_quad_empty`, `gram_quad_of_le_lambdaMin` (l.1001–1013): documentation mentions only.
- `PopM0.phi_inj`: identify the two parameters from $\ell(1)+\ell(-1)-2\ell(0)=-1/s$ and $\ell(1)-\ell(-1)=2m/s$
  for $\ell=\log\phi(\cdot;m,s)$; `phi_at_mean` then unused. −12 to −24.
- Factor the full-measure events (`Omega0`, `Omega1`, `OmegaStar`) through one constructor,
  $\bigcap_i(\mathrm{toMeasurable}_P(E_i^c))^c$; keep the three names as wrappers. −8 to −25.
- `Omega0`, `Omega1`, `OmegaStar` take proof arguments they do not use (verifier note N5).
- A future Cor 3 formalisation will want `PopM0` (M0(a), (b)) and possibly `lemma_L`; keep their names.

## (d) Lean-proof sketch per part

**Locks.** `SmcBvs.thm_mis`: header `ThmM/Proof.lean` l.34–59, 26 lines, 1586 bytes, sha256
`f327c3b7948092c49ad7a0592cf7accceb54da6a27c53f871ea1b80cc9b11bca`, and the definitions of `ThmM/Statement.lean`.
`cor_many_dist`, `cor_many_dist_window`, `cor_many_select` (`Cor2/Proof.lean:198, 218, 244`) and
`Cor2/Statement.lean`. All byte-identical. **Gate:** `check.sh` FINAL; 0 `sorry`/`admit`/`native_decide`/`axiom`;
standard axioms only; statement guard.

**Suggested order:** B3 (small, isolated); B2's optional simplification only if `PartII`/`PartIII` are opened anyway.

### B3 — `CandGaussianResidual.hpm_mpm_of_outerExpLE`

- **Reuse:** `CandGaussianResidual.outerExpLE_comp` (`Cor2/LemmaR.lean:376–386`); `TS.PD.markov_real`
  (`ThmS/Proof.lean:29–35`), which takes an arbitrary set and a pointwise lower bound;
  `TS.one_le_of_not_exceptional` (`ThmS/Summaries.lean:27`); `TS.hpm_mpm_of_half` (`:129`). Model: the analogous
  19-line proof at `ThmS/Proof.lean:162–180`.
- **Proof:** apply `markov_real` to `h.outerExpLE_comp n hE` at threshold $1/2$ with exactly the failure set of
  l.433. Pointwise bound: on exceptional data the loss is 1; otherwise a loss below $1/2$ gives the target more than
  half the mass, so `hpm_mpm_of_half` and `hhpm` contradict either mismatch. Simplify $b/(1/2)=2b$.
- **Risk: Low.** The signature already quantifies over an arbitrary full-outcome choice; keep it.

### B2 — no new proof; what the frozen proofs establish

- **(ii).** `tendsto_postModel_zero_of_not_superset` (`PartII.lean:175–245`) takes the limit of the actual ratio from
  `lemma_F2_b` and the gap from `lemma_M0_d` (l.187–222), then a fixed midpoint with `postModel_le_exp` (l.84–88).
  Lean proves exponential decay with a fixed midpoint. The paper's sharp display `A3:ex` follows by applying the
  parameterised bound for each $1<m<L$ and letting $m\uparrow L=\sigma^2_S/\sigC^2$; the zero limit, which is all
  (ii) uses, is proved.
- **(iii).** `tendsto_postModel_zero_of_ssuperset` (`PartIII.lean:193–394`) proves the limit with the comparator $T$,
  the gain `rssRaw_gain_le`, $\log t\le t-1$, the one-model determinant bounds ($d\log(n+1)-\abs S\log2$) and an
  eventual denominator floor. The paper now has $d\log2$ and a convergent $\nu/q_S$; these are differences of
  constants, not of route.
- A3:ex/A3:odds intermediate constants are sharper than Lean's lemma_F1_ii; no signed statement depends on them (HQ accepted 2026-12-09; optional Lean B2 simplification queued for Lean Phase 2).
- **Optional simplification** (if wanted): (1) one comparison lemma for a pair $(S,U)$ from `log_scoreW`
  (`PartII.lean:65`), `scoreW_pos` (`:53`), `lemma_F1_o` (`ScoreF1.lean:406`); (2) determinant ratios from
  `Dfac_ratio_le` (`LinAlg/SpectralDet.lean:458`) and `Dfac_ratio_ge_lambdaMin` (`:487`, with $g=1$ and the F1(i)
  floor of the larger model; `Dfac_ratio_ge`, `:466`, for $f(1)^d$), through the definitional bridge
  `Aof_eq_colSub`, `DS_eq_Dfac_colSub` (`Cor2G/DetFacts.lean:632, 637`, both `rfl`; `ThmM` does not import that file,
  so restate the two locally); (3) `Tendsto` of $\nu/q_S$ from `lemma_F2_b` and $\log\log n=o(\log n)$ from
  `Real.isLittleO_log_id_atTop`, replacing the floor and `mul_log_le_quarter`.
- **Risk: none if nothing is changed; Low–Medium for the simplification** (real logarithms at small indices; work
  on the eventually regular tail).

## Open points for the Theory manager

- B1 dropped by HQ (2026-12-09); its patch and review (`review/R_B1_ASTRA.md`) are kept for the record only.
- After B2, the paper has no item for the one-model determinant bound; Lean's `lemma_F1_ii` is then either removed
  (optional simplification) or stays as an internal helper.
- The usage map `Theory_work/Dept/short/A1_USAGE_MAP.md` is stale for Theorem 3: it now cites, read-only,
  `sec:B-posttools`, `A0t:condlaw`, `A2:slab`, `A2:closedform`, `A2:smoother`(b), (e), `A0t:ridgefit`, `A2:summaries`
  (with `lem:B-post`), `lem:B-hell`(a); and Appendix B's `prop:B-A8b`, `prop:B-Cbeta`, `app:B-mis` are the only copies
  of the complements.
