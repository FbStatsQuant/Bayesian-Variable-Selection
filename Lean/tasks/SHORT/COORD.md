# SHORT Thm 1 / Thm 2: coordination (file ownership, build queue, merges)

Maintained by the Neon controller for the SHORT lead (opened by the lead 2026-12-08). Rule: two workers never edit
the same file at once. A worker edits ONLY the files its row owns; anything else is a request to the lead via this
table (append a line under "Requests").

## Branches
| branch | base | purpose | push owner |
|---|---|---|---|
| `lean/short-cleanup` | 854013f3 | workstream A (cleanup), shared by both theorems | each worker pushes its OWN sub-branch; the lead merges |
| `lean/short-cleanup-c1` / `-c2` / `-c3` | 854013f3 | cleanup worker sub-branches | that worker |
| `lean/thm1-short-o1` | 854013f3 (rebased on cleanup as it lands) | workstream B (O1a, approved by HQ) | O1 worker |
| `lean/thm1-short`, `lean/thm2-short` | 854013f3 | merge targets | the lead only |

## File ownership (wave 1)
| owner | files (under `Lean/SmcBvs/`) |
|---|---|
| C1 (Opus): import pruning LN-4 + core-tree cleanup | `Dist/LemmaX.lean`, `Dist/LemmaX/**`, `Hellinger/**`, `Scale/**`, `ThmS/FD/Frame.lean`, `ThmS/FD/Defs.lean`, new leaf files under `Dist/LemmaX/` |
| C2 (Sonnet): Thm 2-side cleanup + gram_floor_one | `ThmS/**` except `ThmS/FD/Frame.lean`, `ThmS/FD/Defs.lean`; `Design/**` |
| C3 (Sonnet): shared dead code, foundations | `LinAlg/**`, `Probability/**`, `Prior/**`, `Posterior/**`, `Model/**`, `Assumptions/**` |
| O1 (Opus): O1a | `Dist/Dist1.lean`, `Dist/Dist1/**`, `Dist/Transfer.lean`, `Dist/Transfer/**`, `ThmD/**`, `SmcBvs.lean` (root), `Size/**` |
| Step 3 sizing (Opus) | read-only |
| lead | `Lean/tasks/SHORT/{LEDGER,COORD}.md`, `Lean/{STATUS,LOG,DECISIONS,PAPER_DELTA}.md` |

Never edited by anyone: `Lean/scripts/check.sh` MAINS/check logic, `Lean/tasks/SHORT/guard/`, `Lean/archive/`, tags,
`main`.

## Build queue
- Desktop: `Lean/scripts/desktop_build.sh` (one build at a time, shared lock). Owls: `Lean/scripts/owls_build.sh`
  (one at a time). NOTS: lead only, `nots_submit.sh short_check_job.sh`, ≤ 2 jobs / 32 cores for this project.

## Requests / flags
(append: time, who, what)
