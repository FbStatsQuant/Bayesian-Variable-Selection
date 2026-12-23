# Pod 4 commit-B stack (HELD for `lean-thm4-original`)

Branch `theory/p1b-thm4-b`, from `origin/theory/p1b-thm4` at `cd2b6f80c`. Its A6 is byte-identical to `0710e3b5` and to `origin/main` (blob `c387bda8`, CRLF, 863 lines).
Each commit changes only `Manuscript/jrssb_draft/appendix/A6_thm4.tex`. R4 also adds one line to `tools/stepstable_exceptions.txt`.

| # | SHA | Change | A6 lines | Lean memo |
|---|---|---|---|---|
| base | `cd2b6f80c` | — | 863 | — |
| R1 | `bad273d496f365137f553fafeb820c4de6ede4ca` | state `A6:e-exb` for every `t`; derive (c) from (b) at `t=T-1` | 859 | `b/R1_LEAN_MEMO.md` |
| R2 | `2a9915ea48100d23b8e08143b57715f667baa8c0` | move `\mathcal A_N` and `A6:e-tail` into Part 3; Part 5 cites them | 856 | `b/R2_LEAN_MEMO.md` |
| R3 | `d71912728fc7f918a8f68f8a8a82586539f0fa42` | random calibration through one conditional-law kernel `\mathcal K` | 848 | `b/R3_LEAN_MEMO.md` |
| R4 | `2431c4bad404eeb1f5d8e76e870b6858a904ee4e` | drop the unused finite-values and L2 hypotheses of `A6:lemGauss` | 844 | `b/R4_LEAN_MEMO.md` |

Net change: −19 A6 lines.

## How the patches were ported
- Paths were re-targeted from the scratch names to the A6 path, and the `index` lines were dropped.
- All hunk lines were normalised to CRLF. R1 and R2 were mixed CRLF/LF; R3 and R4 were LF only and were written against the LF blob `bd0e9647`, which is the same text.
- After this normalisation, all four patches applied in order with `git apply` with no fuzz and no hand edits. The stacking failures came only from line endings; no hunk contexts overlap.
- **No wording was changed while porting.** For each commit, parent + `R<k>.patch` (normalised) is byte-identical to that commit's A6. The final A6 is byte-identical to applying R1–R4 to `0710e3b5` in a scratch copy.
- Every commit's A6 keeps CRLF line ends (checked with `file`).
- `stepstable_exceptions.txt` (R4) gains the line `A6:lemGauss   # commit B exception (R4, Lean-impacting, HELD): …`.

## Checks
- After each commit, `STEPSTABLE=0 bash tools/lockcheck.sh` (base `b8cf10e53`, the merge-base with `origin/main`) gives LOCKCHECK PASS. No out-of-scope files changed, and all 62 locked spans are present.
- After each commit, labels were compared with `grep -o '\\label{[^}]*}' | sort | diff` against the base. All 45 base labels are present and none were added.

## Full build after R4 (`tools/build.sh`)
- 177 pages: 0 errors, 0 undefined refs, 0 undefined cites, 0 multiply-defined labels.
- `app:thm4` p.128; parts 1–5 on pp.135, 136, 138, 139, 140; `A6:random` p.142, `A6:guard` p.143, `A6:worst` p.144, `app:thm5` p.145.
