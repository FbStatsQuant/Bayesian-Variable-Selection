# Theory

One folder per result in `results/`. In each, `THM*.md` or `COR*.md` is the current text, `STATE.md` the record of how
it was reviewed, and `phase1/`, `phase2/` the rounds. Which paper uses what: table in [`../INVENTORY.md`](../INVENTORY.md).

| Folder | Result | Label in the long draft |
|---|---|---|
| `results/thm1` | Theorem 1, fitted density | `thm:dist` |
| `results/thm2` | Theorem 2, model selection; Corollary 1, fixed effects | `thm:select`, `cor:fixed` |
| `results/thm3_cor2` | Theorem 3, misspecified errors; Corollary 2, many settings | `thm:mis`, `cor:many` |
| `results/cor2g` | Corollary 2G, Parts 1 and 2 | `cor:manyG` |
| `results/cor3` | Corollary 3, coefficients | `cor:coef` |
| `results/thm4` | Theorem 4, the sampler's estimates | `thm:smc` |
| `results/thm5` | Theorem 5, reaching the target model; Corollary 4, visiting it | `thm:bridge`, `cor:visit` |

- `locked_statements/`: locked statements and the master proof plan. Frozen.
- `dept/`: the department's brief, decisions, log, queue and protocol. HQ's theory protocol is [`../Docs/HQ/THEORY_PROTOCOL.md`](../Docs/HQ/THEORY_PROTOCOL.md).
- `FOLLOW_UPS.md`, `PAPER_ARGUMENTS.md`: later ideas; arguments for the papers.

Signed texts keep the paths they were written with (`Theory_work/Dept/t1/...`): use `python3 Tools/where.py <old path>`.
The Lean versions are in [`../Lean/`](../Lean/README.md). Older theory is in `Archive/Theory_work` and `Archive/Docs/Theory`.
