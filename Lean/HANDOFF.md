# HANDOFF: the SMC-BVS Lean library

For whoever picks this project up. Read this first, then `README.md` (results, build, file map), `REVISION_2026-12.md` (current
state and open items), `PAPER_DELTA.md` (where the Lean statements of Theorems 1 and 2 differ from the paper; the other results: their
`CP1_*.md`) and `DECISIONS.md` (L-1 … L-11, T2-1 … T2-10).

## 1. What is proved

50 mains, listed with their files in `README.md`; `scripts/check.sh` audits all of them (`MAINS`). Final mode requires no
`sorry`/`admit`/`native_decide`/`axiom` keyword and `#print axioms` = `propext, Classical.choice, Quot.sound` for each.

A main is stated and proved in the `Proof.lean` of its folder (Lean proves a theorem in the file that states it); `Statement.lean`
holds the definitions it uses. `scripts/statement_guard.sh` compares the statements, and everything they rest on, with stored
baselines. A statement change is a decision of the paper's author, never a clean-up.

## 2. Proof chain of Theorem 1 and module map

```
thm_th_dist  ⇐  thm_th_dist_window + SubGaussian.mgf_le / NoNearCollinearity.lmin_ge at c = C_q M + 1
thm_th_dist_window (ThmD/Proof)
  ├─ scale        Scale/{Basic,Hellinger}  TruthSeq.affine, postProb_affineY, dH_affine: reduction to α = 0, σ = 1
  ├─ design       Design/{B1,B2,LDes,BR}   ldes_window: the design event and its conclusions at one sample size
  ├─ onsets       ThmD/Numeric, ThmD/E2Raw
  └─ contraction  Dist/Dist1Tests          dist1_good_tests (fixed design)
       ├─ tests   Dist/Tests/{Main,Size,VarMean}, Frame/{Comp,Noise,Qlaw,Test,TestDraw}
       ├─ noise and draws   Dist/Dist1/*
       └─ closed forms      Dist/LemmaX/*  (namespace SmcBvs.LX)
```

Theorem 2: `ThmS/{Reduce,Design,Integrate,Proof}` reduce to the fixed-design theorem `TS.thmFD` in `ThmS/FD/`. Corollary 2 uses
Theorems 1 and 2 through `Cor2/LemmaR.lean`. Theorem 5 uses the run and the kernel facts of Theorem 4 (`Thm4/Structure`, `Thm4/Glue*`).
For each result the step-by-step map from the paper is in the `CP1_*.md` file; for the shortened Theorems 1 and 2 also
`tasks/SHORT/HANDOFF_MAP.md` (a dated record).

Foundations used throughout: `Model/` (data, `TruthSeq`, exceptional data), `Prior/` (model prior, slab, lem:prior),
`Posterior/` (Bayes-formula posterior, closed forms, conditional laws), `LinAlg/` (λ_min, projections, lem:spec),
`Probability/` (Gaussian, χ², sub-exponential tails), `Assumptions/Basic` (the six paper assumptions, once each).

Proof sources (repo paths): `Archive/Theory_work/Dept/wave2/D/PROOF.md`; `Archive/Theory_work/Wave3/W3-DIST/{STATEMENT.md,
lemmas/DIST12.md, lemmas/X.md, work/B_transfer/T.md}`. Neon fidelity reads and module reviews: `plan/NEON_*.md`.

## 3. Conventions (do not change without reading DECISIONS)

* **Posterior** (L-2, D3): `postProb D E` = Bayes formula with ENNReal lintegrals on the standardised scale, turned
  into a real number by `toReal`. `postNum D E = Σ_S modelMass D S E` by `rfl` (useful for per-model slicing).
* **Probabilities of data events are outer measures** (L-3): `P n {D | …}` on arbitrary sets; no measurability side
  conditions. Where a proof needs Tonelli, pass to a measurable subset/superset (e.g. `toMeasurable`) or prove
  measurability (`Dist/Dist1/Meas.lean`).
* **Response scale**: `fitCent D S θ i = sy D * XSθ …`, `sigma2Orig D v = sy² v`. `DX X` turns a design into data
  with a dummy response; `Edes` reads only the x-part.
* **Instances**: the fixed-design results are stated at σ = 1, α = 0 (L-9); `Scale/` reduces to that instance.
* **Exceptional data** (`Exceptional D`: `p_ret < 2` or constant `y`) count as failures in the main statements.
* Assumption structures are taken as hypotheses; never add an assumption as an `axiom` or a new field.

## 4. Gotchas

* Builds on Owls: only `scripts/owls_build.sh` (its header has the rules; `--file x.lean` checks one file). Do not edit files
  while a build runs. With a cold disk cache the first `import Mathlib` is very slow, because the home directory is a network disk.
* Sorry audit by grep must strip comments first:
  `perl -0777 -pe 's{/-.*?-/}{}gs; s{--[^\n]*}{}g' FILE | grep -cE '\bsorry\b|\badmit\b|native_decide|^\s*axiom\s'`.
* `#print axioms` on helpers: write a scratch file (`import SmcBvs` + `#print axioms Full.Name`) under `Lean/.lake/check/`
  (git-ignored) and run it with `owls_build.sh --file`.
* Frozen states are tags (`lean-*-original` etc.; list, commits and provenance in `Lean/ARCHIVE_TAGS.md`); the in-tree
  snapshots were removed 12-11. Never move or re-create a tag.
* Scratch files stay in git-ignored folders; the repo is public (no personal paths or emails).
* `Real.log`, `Real.sqrt`, `x / 0 = 0` and `⌈·⌉₊` behave totally; constants like `c_IG` are defined with `sInf` and
  need an explicit positivity lemma (`cIG_pos`) before dividing.
