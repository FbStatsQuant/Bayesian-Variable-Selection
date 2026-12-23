# HANDOFF: Lean proof of Theorem 1 (`thm:th-dist`)

For whoever picks this project up. Read this first, then `README.md` (build and full file map), `PAPER_DELTA.md`
(every place the Lean statement differs from the paper text) and `DECISIONS.md` (L-1 … L-9).

## 1. What is proved

| Lean name | File | Meaning |
|---|---|---|
| `SmcBvs.thm_th_dist` | `ThmD/Proof.lean` | Theorem 1 as displayed in `03_theory.tex` l.229–237 (statement frozen at e91b0c75) |
| `SmcBvs.thm_th_dist_window` | `ThmD/Proof.lean` | Companion (remark l.84–92, 241–244): `n₀(M) = max{N(M), n_{C_q M+1}}`, `N(M)` chosen before the law |

`scripts/check.sh` audits both (`MAINS`). Final mode requires no `sorry`/`admit`/`native_decide`/`axiom` keyword
and `#print axioms` = `propext, Classical.choice, Quot.sound` for each.

The statements are stated and proved in `ThmD/Proof.lean` (Lean proves a theorem in the file that states it).
`ThmD/Statement.lean` keeps the paper quotation and reading conventions; `ThmD/Companion.lean` keeps the window
predicates `SubGaussianAt`, `NoNearCollinearityAt` and the companion's docstring.

## 2. Proof chain and module map

```
thm_th_dist  ⇐  thm_th_dist_window + SubGaussian.mgf_le / NoNearCollinearity.lmin_ge at c = C_q M + 1
thm_th_dist_window (ThmD/Proof)   PROOF.md §3, §6 Steps 0–5
  ├─ L-SCALE      Scale/Basic            TruthSeq.affine, iidLaw_affine, postProb_affineY, dH_affine
  ├─ L-DES v1.1   Design/{B1,B2,LDes,BR} ldes_window (per-n), ldes_truth, DesConclusions (i)–(iii),(iv)′,(v); BR = Lemma BR (E₀, P0, P, E, C)
  ├─ onsets       ThmD/Numeric           n_M = ⌈(4 max M 1)⁴⌉+3, ⌈6^{1/c_H}⌉, n_R
  └─ DIST-1       Dist/Dist1 (+Dist1/)   dist1_good: good event G ∩ 𝒯 ∩ 𝓘 ∩ 𝓗 (DIST12.md §D)
       ├─ Lemma T Dist/Transfer (+Transfer/{Comb,Rad,Ghost,PropR,Extend})   T.md
       ├─ Lemma H Hellinger/Reduction    dH_sq_le, H_id
       └─ Lemma X Dist/LemmaX (+LemmaX/)  X.md v0.4, namespace SmcBvs.LX
            Constants (Par, n₀ (a)–(g), Setting) · Contrast · Noise(+NoiseAux*) §2 · CondLaw · P1 ([P1] results)
            · Moment §3 · SizeTail §4 · Far §5 · Good §6 · LemmaX.lean §7 assembly (modelMass slices)
```

Foundations used throughout: `Model/` (data, `TruthSeq`, exceptional data), `Prior/` (model prior, slab, lem:prior),
`Posterior/` (Bayes-formula posterior, closed forms, conditional laws), `LinAlg/` (λ_min, projections, lem:spec),
`Probability/` (Gaussian, χ², sub-exponential tails), `Assumptions/Basic` (the six paper assumptions, once each).

Proof sources (repo paths): `Archive/Theory_work/Dept/wave2/D/PROOF.md`; `Archive/Theory_work/Wave3/W3-DIST/{STATEMENT.md,
lemmas/DIST12.md, lemmas/X.md, work/B_transfer/T.md}`. Neon fidelity reads and module reviews: `plan/NEON_*.md`.

## 3. Conventions (do not change without reading DECISIONS)

* **Posterior** (L-2, D3): `postProb D E` = Bayes formula with ENNReal lintegrals on the standardised scale, turned
  into a real number by `toReal`. `postNum D E = Σ_S modelMass D S E` by `rfl` (useful for per-model slicing).
* **Probabilities of data events are outer measures** (L-3): `P n {D | …}` on arbitrary sets; no measurability side
  conditions. Where a proof needs Tonelli, pass to a measurable subset/superset (e.g. `toMeasurable`, see
  `dist1_good`'s G₁ trick) or prove measurability (`Dist1/Meas.lean`).
* **Response scale**: `fitCent D S θ i = sy D * XSθ …`, `sigma2Orig D v = sy² v`. `DX X` turns a design into data
  with a dummy response; `Edes` reads only the x-part.
* **Instances**: DIST-1 and Lemma X are stated at σ = 1, α = 0, κ₀ = ½ (L-9); L-SCALE reduces to that instance.
* **Exceptional data** (`Exceptional D`: `p_ret < 2` or constant `y`) count as failures in the main statements.
* Assumption structures are taken as hypotheses; never add an assumption as an `axiom` or a new field.

## 4. Gotchas

* Builds: `nice -n 10 taskset -c 0-7 lake build` (Owls; lake has no `-j`). Two parallel workers split cores 0-3 / 4-7.
  Parallel `lake build` in one worktree works, but a build fails if another worker's file is mid-edit; retry.
* Sorry audit by grep must strip comments first:
  `perl -0777 -pe 's{/-.*?-/}{}gs; s{--[^\n]*}{}g' FILE | grep -cE '\bsorry\b|\badmit\b|native_decide|^\s*axiom\s'`.
* `#print axioms` on helpers: write a scratch file (`import SmcBvs` + `#print axioms Full.Name`) under `.rc_tmp/` and
  run `lake env lean` on it. Lemma X helpers are in namespace `SmcBvs.LX`, DIST-1 helpers in `SmcBvs.D1`.
* Lead-fixed statements (Lemma T, Lemma X, DIST-1, the two main theorems): workers fill proofs only. A statement
  check = whitespace-normalised diff of the declaration header against the fixing commit.
* Frozen states are tags (`lean-*-original` etc.; list, commits and provenance in `Lean/ARCHIVE_TAGS.md`); the in-tree
  snapshots were removed 12-11. Never move or re-create a tag.
* Scratch only under `<worktree>/.rc_tmp/` (git-ignored); the repo is public (no personal paths or emails).
* `Real.log`, `Real.sqrt`, `x / 0 = 0` and `⌈·⌉₊` behave totally; constants like `c_IG` are defined with `sInf` and
  need an explicit positivity lemma (`cIG_pos`) before dividing.
