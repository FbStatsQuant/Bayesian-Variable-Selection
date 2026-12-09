# W2a evidence (SHORT cleanup, wave 2: ThmD/Proof, ThmD/Numeric, Size/**, root import)

Branch `lean/short-cleanup-w2a`. NOTHING WAS BUILT (HQ order: no builds tonight; lead compiles on NOTS). Edits are
text-only and were chosen to be locally checkable by reading. Length figures: `python Lean/scripts/lean_length.py
--compare lean-thm2-original` (code lines, now vs `lean-thm2-original`).

| commit | item | Thm 1 code | Thm 2 code | delta Thm 1 / Thm 2 |
|---|---|---:|---:|---|
| start (a6741f15) | - | 13942 | 15531 | -356 / -573 |
| C4 | `max_le_iff` ladder | 13937 | 15531 | -361 / -573 |
| C6 | delete `Size/Tail.lean` | 13937 | 15531 | -361 / -573 (0 code lines) |
| C5 | inline `log_le_four_rpow` | 13936 | 15530 | -362 / -574 |

## Removed / merged declarations
| name | file:line (at a6741f15) | code lines | kind | usage evidence | paper-named? |
|---|---|---:|---|---|---|
| `SmcBvs.log_le_four_rpow` | ThmD/Numeric.lean:19 | 5 | merged into `exists_window_onset` (single use, inlined at x = n) | `git grep -nw log_le_four_rpow` (excl. archive): 2 hits before (def, use l.46), 0 after | no |
| `ThmD/Proof.lean` hM/hn ladder (10 lines, 9 `have`s) | ThmD/Proof.lean:76-85 | 10 -> 5 | replaced by `max_le_iff.1` destructuring; same hypotheses, same names and types | names `hM1 hMCs hn0s hnB hn6 hnR hnM` all kept | no |
| `Size/Tail.lean` (file) | Size/Tail.lean:1-9 | 0 (docstring only) | dead placeholder (no declarations) | `git grep -n "Size\.Tail\|Size/Tail"` outside `archive/`, `tasks/`, docs: only root import `SmcBvs.lean:25` (removed); `scripts/`, `lakefile.toml`: 0 | no |

`Size/` is now an empty directory (removed by git). `README.md:44` still lists the file (lead's doc; not edited).

## Not done
- **C3** (scale pull-back, ThmD/Proof l.176-243): DEFERRED. `postProb_scaleY` / `exceptional_scaleY` live in
  `ThmS/Reduce.lean` (namespace `SmcBvs.TS.PD`, Theorem-2-only; its imports reach `ThmS.Statement`). Proof.lean cannot
  import it without pulling `ThmS.*` into Theorem 1's closure, and a new shared leaf file would ADD lines to Thm 1's
  closure while the usable saving in Proof is only about 5 code lines: `key` (3 lines) and the `rw [key, e2]; rfl`
  proof of `key'` are the only places the lemmas fit (the rest of l.176-243 is the three restatements of the event
  `hincl`/`h1`, which are not instances of those lemmas, and the goal after `show` is stated for the raw lambda
  `fun D i => ...`, not for `scaleY`, so `rw [postProb_scaleY]` on the goal is unsafe). The right home for both lemmas
  is `Scale/Basic.lean` (C1/other worker owns it); then Proof could save about 5 lines and Reduce loses 12 (Thm 2).
- **C5 merges** of `exists_onset_six` / `exists_onset_design` / `exists_window_onset`: not done. Their statements are
  different (six: all `M ≥ 1`; design: `M log n ≤ √n`; window: onset itself), each is used once in `thm_th_dist_window`
  and `exists_onset_design` also in `ThmS/Integrate.lean:217` with its current statement; a merged statement would save
  only the repeated `refine`/`hn1` preambles (about 4 lines each) at the cost of rewriting three call sites. Mathlib
  `isLittleO_log_rpow_atTop` route skipped (rule: no new asymptotics).
- **C2** (BoundedSNR proved twice): deferred, needs `Scale/Basic.lean` (other worker).
- `ThmD/Statement.lean`, `ThmD/Companion.lean`, `ThmD/NonVacuity.lean`, Proof.lean l.141-156: untouched.

## Modules to build (lead, NOTS)
`SmcBvs.ThmD.Numeric SmcBvs.ThmD.Proof SmcBvs.ThmS.Integrate SmcBvs` (Reduce unchanged; Integrate is the importer of
Numeric on the Thm 2 side; root `SmcBvs` for the dropped import). Builds run: none.
