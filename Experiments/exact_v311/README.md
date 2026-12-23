# Version 3.1.1 against the exact posterior on small problems

How often does the released sampler return exactly the right top model and median model? The answer is checked against programs that list every model, on 200 small data sets with 18 or 20 predictors.

- `PROTOCOL.md`: the plan, frozen on 2026-12-23 before any job ran.
- `RESULTS.md` and `tables/`: the results.
- `DEVIATIONS.md`: every change after that date.
- `code/`: the scripts, with their own README and tests.

Status: finished on 2026-12-23. Verdict **supportive**: the exact top model in all 1,000 fits, the exact median model in 999. See `RESULTS.md` for the limits of this statement.
