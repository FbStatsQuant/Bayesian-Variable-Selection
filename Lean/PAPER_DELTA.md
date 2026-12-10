# PAPER_DELTA — where the Lean proof differs from the paper and PROOF.md

Owner order (11-30). A running file: every gap filled, step fixed, constant changed or definition clarified by the
Lean work gets one entry. It is the input for the paper update after CP3.

Locations: **T** = `Docs/Writing/paper_smcbvs/sections/03_theory.tex`, **M** = `.../01_model.tex` (both at
`writing/main` 954a81f1); **PROOF** = `Theory_work/Dept/wave2/D/PROOF.md` v1.0 (v1.1 for row V1). Lean paths are relative to `Lean/`.

Kinds: *statement* (changes what Theorem 1 says), *definition* (makes a definition precise), *gap* (a step the
paper or PROOF.md leaves out), *fix* (a step that was wrong as written; also reported to the manager under the
counterexample rule), *constant* (a changed or newly explicit constant), *scope* (a remark not encoded).

| # | Kind | Paper / PROOF.md | Lean | What changed | Why | Proposed paper action |
|---|---|---|---|---|---|---|
| D1 | statement | T l.140, `a:th-dim`: "$2\le p\le n^A$ for a fixed $A\ge1$" | `SmcBvs/Assumptions/Basic.lean`, `Dimension.bounds` | The bound is required only for $n\ge2$ | At $n=1$ the display is false for every law ($1^A=1<2$), so the literal assumption would make the theorem vacuous. A weaker hypothesis gives a stronger theorem | Add "for $n\ge 2$" to `a:th-dim` |
| D2 | definition | T l.183–188, `a:th-nec`: $\lambda_{\min}\{\mathrm{Corr}(x_T)\}$ | `SmcBvs/LinAlg/LambdaMin.lean`, `lambdaMin` | $\lambda_{\min}(C)$ is defined as $\inf_{w\ne0} w^\top Cw/w^\top w$ | Avoids depending on an eigenvalue ordering in Mathlib. For symmetric $C$ this equals the smallest eigenvalue; that is guard lemma G-c, proved by CP2 | None (the notation stands). A footnote is optional |
| D3 | definition | T l.58–61 ("the resulting exact posterior"); M l.56–58; eqs. `condpost`, `marglik` | `SmcBvs/Posterior/Basic.lean`, `postProb`; closed forms and G-a proved in `Posterior/ClosedForm.lean` (`marginal_lik_lintegral`, `postNum_univ_pos_lt_top`, `postProb_mem_Icc`) | The posterior is fixed as the Bayes-formula version, pointwise in the data: $\sum_{S\in\Omega}\int_{v>0}\int \mathbf 1_E\,\pi\cdot\text{slab}\cdot\text{IG}\cdot\text{lik}$ divided by the same with $E$ = everything. The closed forms are proved from it, not assumed | A conditional law is defined only up to a version; the theorem is pointwise in the data, so one version must be fixed. Guard lemma G-a (proved: normaliser in $(0,\infty)$ for every data set, $n\ge1$) shows this is a probability | One sentence: "$\Pi_n$ denotes the version given by Bayes' formula" |
| S1 | scope | T l.88–90, 241–244: remark that $n_0(M)$ depends on the sequence only through $n_c$ at one window | not in `SmcBvs.thm_th_dist`; stated as the companion `SmcBvs.thm_th_dist_window` (HQ ruling Q1, 11-30), proved in `ThmD/Proof.lean`, and `thm_th_dist` is derived from it | The remark is prose, not part of the theorem display; the Lean main theorem leaves $n_0$ existential | Matches the displayed theorem. The stronger, sequence-uniform form is the companion theorem (in check.sh MAINS) | After CP3: cite the companion theorem for the remark, or state it as a corollary |
| G1 | gap | `Theory_work/Wave3/W3-DIST/work/E_bridges/B1.md` B1.0(ii) (stated for κ > 0); used by `B2core.md` (3), which treats σ = 0 by a separate remark (l.51–53: Y = 0 a.s.) | `SmcBvs/Probability/SubExp.lean`, `SubG.lintegral_pow_le` | The even-moment bound is proved for variance proxy `v ≥ 0`, so one lemma covers both the σ > 0 and σ = 0 cases of B2core (3) | Unifies the two cases; the σ = 0 case also holds by continuity (v → 0) | Source docs only (shared lemma L-DES); no paper text changes |
| V1 | definition | LOCK v1.1 `a:th-bs` (`03_theory.tex` after `lock_03.diff` l.206–207): `$\Var(x^\top\bstar)\le\bar\kappa\,\sigs^2$` | `SmcBvs/Assumptions/Basic.lean`, `BoundedSNR` (`CP1_v1.1.md` row 21′) | `Var` is the extended variance (`evariance`, $=\infty$ if $x^\top\beta^*\notin L^2$), so A6 itself says the signal variance is finite | Mathlib's real `variance` is $0$ off $L^2$, which would make A6 vacuous for such laws. Under `a:th-subg` every $x_j\in L^2$, so the two readings agree on every law Theorem 1 covers | None |
| G2 | gap | `B1.md` B1(a) (l.11–14) and B1(c) (l.16–19) | `SmcBvs/Design/B1.lean`, `B1a_prob` (with `Probability/SubExp.lean`, `SubG`), `B1c` | `B1c` states the implicit hypotheses n ≥ 2, b̄ ≥ 0, σ* ≥ 0; `B1a_prob`/`SubG` read (SG₁) with a finite expectation. `B1c` omits the bound L_{S₀} ≤ (‖μ‖²+‖θ*‖²)/n, which neither L-DES nor PROOF.md Step 4 uses | Implicit in the source; all hold under the paper's assumptions (a:th-dim, a:th-subg, a:th-bs) | None (implicit hypotheses made explicit). *v1.1:* `B1c` (old A6) is removed; the density route uses Lemma BR (`Design/BR.lean`) |

## Log of additions

- 2026-11-30 — File started with D1, D2, D3 (approved at CP1, e91b0c75) and S1.
- 2026-11-30 — G1, G2 (W1, L-DES B1): implicit cases/hypotheses of B1.md made explicit; no false step.
- 2026-11-30 — Neon CP2b read (M2): G1, G2, D3 wording corrected; no new rows needed.
- 2026-12-01 — LOCK v1.1 A6 (bounded SNR): V1 added; G2 note (B1c removed). No lock step false; no statement row.
- 2026-12-07 — THM1_SIZE (signed Theorem 1 with the size clause, `THM1.md` L-Δ1…L-Δ10; `CP1_thm1_size.md`): no new
  row. The Lean statement follows the signed text with no deviation; `C1` is bound before `L` (the signed "C₁ can be
  taken to depend on (s,A,c_ψ,κ̄) only"). D1–D3, S1, G1, G2, V1 stand.

## SHORT (proof-shortening campaign, 2026-12-08/09; Lean tip e65714b7)

| # | Kind | Paper (short proof) | Lean | What differs | Status |
|---|---|---|---|---|---|
| SH-O1a | interface | T1 short proof, contraction step (old `prop:B-contract`, now merged into the proof of Theorem 1) under O1a: window q_n(M), event E₁∩E₂(q) in place of the transfer event, finite positive variances | `Dist/Dist1Tests.lean` `dist1_good_tests`; `Dist/Dist1/Pointwise.lean` `D1.dH_sq_good`; `ThmD/E2Raw.lean` `E2_raw`, `window_O1`, `supSize_le_qwin_O1`; `Dist/Transfer*` deleted | Lean's `dist1_good_tests` assumes the raw second-moment inequality E(a+uᵀx)² ≤ (2/n)Σ(a+uᵀxᵢ)² for supports ≤ 2s+⌈32t/log n⌉ (Lean's size clause, C′=32) plus `MemLp 2` (= finite variance, already a Thm 1 hypothesis); the caller derives it from E₂(q_n(M)) (window check t ≤ M log n in the caller, by `supSize_le_qwin_O1`: the window is q_n(M); there is no cutoff m_n(t) in this route). `D1.dH_sq_good` is used at C_T = 0 (no C_T slack in C_⋆); C_⋆ = (C_X² + C_X/2 + 1)^{1/2}. Six mains byte-identical | approved by HQ/owner (O1a; O1b not approved); gate "tactic-level OK", NOTS job 3164335; shortened version merged at e0c82374 (tags lean-thm1-short2 / lean-thm2-short2). Exact statements: `Lean/tasks/SHORT/O1/O1_REPORT.md` |
| SH-S3 | route detail | T1 core Step 3 (models larger than m; A0i l.532–563): denominator via Γ(a+1) ≥ (a/e)^a | `Dist/LemmaX/SizeTail.lean` `F1ev`, `F1_prob`, `sizeTail_det`; denominator `LX.lemDenRho`, `DenAux.den_analytic`, `window_ineq` | same event H₁, Markov bound, envelope `thmTa` and role; only the true-model denominator sub-lemma uses the [P1] `lem:den` window instead of the Γ inequality | HQ-approved option (ii), documented: `Lean/tasks/SHORT/STEP3_NOTE.md`; aligning = optional follow-up (≈ −50…−90 lines) |
| SH-Z | granularity | T2 Theorem FD: Z^(i) bound via Z^(iv)'s (merged) | `ThmS/FD/Main.lean` `Ziv_expect`, `Zi_expect` (two proofs), `ThmS/FD/Assembly.lean` `postProb_split_msharp` (shared split) | Lean keeps two expectation proofs (the merge `Z_expect` did not elaborate: Decidable instance in the statement; reverted) | Lean finer than the paper; allowed (T2 handoff: Lean lemmas may stay finer) |
| SH-C | constants | C_X (tex 10,344; X.md 12,672), C_T (tex 4[34(A+7)+8]) | `Dist/LemmaX/Constants.lean:116` `LX.Par.C` (= 12,672 at A=1), `Dist/Dist1.lean` C_T = 4(34(A+9)+2) | numerical witnesses differ | accepted (existential statements); `Lean/tasks/SHORT/LEDGER.md` |

- 2026-12-09 — SHORT rows SH-O1a, SH-S3, SH-Z, SH-C added (lead, SHORT Thm 1/Thm 2).
- 2026-12-09 — doc pass: SH-O1a refreshed to the merged route (`dist1_good_tests`, window q_n(M) by `supSize_le_qwin_O1`, `dH_sq_good` at C_T = 0, C_⋆ = (C_X² + C_X/2 + 1)^{1/2}; merged at e0c82374).
