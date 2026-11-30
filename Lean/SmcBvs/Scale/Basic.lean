/-!
# L-SCALE: scale reduction (`Theory_work/Dept/wave2/shared/L-SCALE.md` v1.0; B0, R′(a′))

Planned: `ystd_affine` (the standardised response is invariant under `y ↦ a + σ y`, `σ > 0`), hence
`postProb_affine` (R′(a′), items 1, 4, 6: the posterior of `(S, θ, v)` is unchanged and the map to original units
scales by `σ`), `fittedMean_affine` (item 2), `dH_affine` (item 3), `truth_affine` (item 5: A1–A6 transfer with the
same constants). Used in PROOF.md §6 Step 1 to reduce to `α* = 0`, `σ* = 1`.

Status: PLANNED (CP1 skeleton; no declarations yet). See `Lean/CP1.md` §3 for the dependency graph.
-/
