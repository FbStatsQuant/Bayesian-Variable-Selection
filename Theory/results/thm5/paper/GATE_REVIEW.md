# T5 paper wording: non-author gate

**Gate.** Fable 5.2 on Claude Personal (`claude-personal` / `claude-fable-5-2`, effort high), non-author, read-only.
**Commit reviewed:** 9a5430c0. **Base:** origin/main 3fb6b30c.
**Sources checked against:** T5_RESULTS_REPORT.md, gates.tsv and fits.tsv (sha256 equal to the report's), and
MERGED.md §5.

**Verdict: GATE: PASS.** There are no REQUIRED findings.

## Numbers (item a)

Every number in H1 and in `appendix/C_visits.tex` matches the report and `gates.tsv`. The reviewer recomputed them
from `gates.tsv` and `fits.tsv`. There is no mismatch.

The numbers checked:
- **Counts per setting:** completed, $\#\{\pi^{\rm ub}\ge\tfrac14\}$, $\#\{\pi^{\rm ub}\ge\tfrac12\}$, and $x$ for
  both checks.
- **Controls:** the counts for both control settings.
- **Bounds:** $U_{50}(4)=0.174$, and $x=5$ with $U_{50}=0.199$.
- **The rep-12 miss:** $\nu=0.99986$, $\pi^{\rm ub}=0.291$, 15.9 h.
- **Sensitivity analysis:** $x=1$ of 47, with 33 fits at $\pi^{\rm ub}\ge\tfrac14$.
- **Run times:** 8.7, 17.4, 35.6, 33.3, 43.8 and 71.0 h.
- **Run time against $\nu$:** correlation $-0.02$; mean $\nu$ 0.095 for the faster half and 0.100 for the slower
  half.
- **Limits:** the 72 h wall-time limit, and the probe estimates (about 20 h, more than 100 h, weeks).
- **Rule constants:** every threshold in the pre-registered rule.

## Items (b)–(f)

| item | check | result |
|---|---|---|
| (b) | The rule is stated before the results and faithful to §5.3–5.4 | PASS |
| (c) | No claim beyond the signed dispositions: (V½) not passed; (V0) not established; sensitivity labelled; compute-budget reading an inference; equicorrelated arm not run (cost); OOM rerun disclosed | PASS |
| (d) | HQ's wording fixes present; SNR defined in Section 5; "locked constant" absent | PASS |
| (e) | B_assumptions, B2 and 04_main_results byte-identical; notation consistent; lockcheck passes | PASS |
| (f) | Appendix C ≈ 1.45 pp with exactly one table | PASS |

## OPTIONAL findings and how they were handled (commit after 9a5430c0)

**Applied in `appendix/C_visits.tex` (unlocked):**
1. l.20 now reads "counts as an occurrence of every event checked in its setting".
2. After the 0.45 threshold: "(that is, $\varepsilon=0.05$ in (V½))".
3. The equicorrelated settings are now specified ($p=n\in\{200,500,1000\}$, pairwise correlation 0.5, one true
   predictor), and the probe is described as "a short probe, extrapolated".
4. "Table 13." now reads "Table 13 gives the counts."
5. The header comment date was corrected.

**Not applied (locked; needs HQ):**
- **H1 wording, recommended.** Replace "the majority condition (V½) held in 5 of 6 settings. At $n=200$, $p=10^4$ it
  was not passed:" with "the check of the majority condition (V½) passed in 5 of 6 settings. At $n=200$,
  $p=10^4$ it failed:". The reason: (V½) is a limit statement, so the signed result says the check passed, not that
  the condition held.
- **H1, "autoregressive".** The paper uses this word only here. The suggested replacement is "the results on the
  autoregressive design of Section 5".

**Note.** The tracked `main.pdf` was not rebuilt.

After the optional fixes: the 3-pass build gives 169 pp and 0/0/0/0, with overfull boxes unchanged from base (2).
Appendix C is on pp. 168–169, about 1.47 pp. Lockcheck PASS.
