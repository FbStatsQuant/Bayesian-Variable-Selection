# PAPER_DELTA — where the Lean proof differs from the paper and PROOF.md

Owner order (11-30). A running file: every gap filled, step fixed, constant changed or definition clarified by the
Lean work gets one entry. It is the input for the paper update after CP3.

Locations: **T** = `Docs/Writing/paper_smcbvs/sections/03_theory.tex`, **M** = `.../01_model.tex` (both at
`writing/main` 954a81f1); **PROOF** = `Theory_work/Dept/wave2/D/PROOF.md` v1.0. Lean paths are relative to `Lean/`.

Kinds: *statement* (changes what Theorem 1 says), *definition* (makes a definition precise), *gap* (a step the
paper or PROOF.md leaves out), *fix* (a step that was wrong as written; also reported to the manager under the
counterexample rule), *constant* (a changed or newly explicit constant), *scope* (a remark not encoded).

| # | Kind | Paper / PROOF.md | Lean | What changed | Why | Proposed paper action |
|---|---|---|---|---|---|---|
| D1 | statement | T l.140, `a:th-dim`: "$2\le p\le n^A$ for a fixed $A\ge1$" | `SmcBvs/Assumptions/Basic.lean`, `Dimension.bounds` | The bound is required only for $n\ge2$ | At $n=1$ the display is false for every law ($1^A=1<2$), so the literal assumption would make the theorem vacuous. A weaker hypothesis gives a stronger theorem | Add "for $n\ge 2$" to `a:th-dim` |
| D2 | definition | T l.183–188, `a:th-nec`: $\lambda_{\min}\{\mathrm{Corr}(x_T)\}$ | `SmcBvs/LinAlg/LambdaMin.lean`, `lambdaMin` | $\lambda_{\min}(C)$ is defined as $\inf_{w\ne0} w^\top Cw/w^\top w$ | Avoids depending on an eigenvalue ordering in Mathlib. For symmetric $C$ this equals the smallest eigenvalue; that is guard lemma G-c, proved by CP2 | None (the notation stands). A footnote is optional |
| D3 | definition | T l.58–61 ("the resulting exact posterior"); M l.56–58; eqs. `condpost`, `marglik` | `SmcBvs/Posterior/Basic.lean`, `postProb`; closed forms in `Posterior/Conjugacy.lean` (planned) | The posterior is fixed as the Bayes-formula version, pointwise in the data: $\sum_{S\in\Omega}\int_{v>0}\int \mathbf 1_E\,\pi\cdot\text{slab}\cdot\text{IG}\cdot\text{lik}$ divided by the same with $E$ = everything. The closed forms are proved from it, not assumed | A conditional law is defined only up to a version; the theorem is pointwise in the data, so one version must be fixed. Guard lemma G-a (normaliser in $(0,\infty)$ on non-exceptional data, $n\ge2$) shows this is a probability | One sentence: "$\Pi_n$ denotes the version given by Bayes' formula" |
| S1 | scope | T l.88–90, 241–244: remark that $n_0(M)$ depends on the sequence only through $n_c$ at one window | not in `SmcBvs.thm_th_dist`; companion theorem at CP3 (HQ ruling Q1, 11-30) | The remark is prose, not part of the theorem display; the Lean main theorem leaves $n_0$ existential | Matches the displayed theorem. The stronger, sequence-uniform form is a CP3 deliverable | After CP3: cite the companion theorem for the remark, or state it as a corollary |

## Log of additions

- 2026-11-30 — File started with D1, D2, D3 (approved at CP1, e91b0c75) and S1.
