# T5 logger fixture: first_visit vs reference trace

Generated 2026-12-05 23:59:07 UTC on DESKTOP-955G53S (R version 4.6.1 (2026-06-24 ucrt)). Fixture n = 12, p = 30, seed 4242, 466 targets (all models of size <= 2).

| check | result | detail |
|---|---|---|
| SMC branch, completed, all columns retained | PASS |  |
| L at its minimum (4) | PASS | L = 4, N = 2500, islands = 4 |
| first_visit = reference, every target x island x particle | PASS | 0 mismatches in 4660000 comparisons |
| end_burn = reference | PASS | 0 mismatches |
| fixture has entry-state visits | PASS | 7499 (target, particle) pairs |
| fixture has visits later lost | PASS | 57331 (target, particle) pairs at a target at some point, not at it at the end of burn-in |
| fixture has rejected proposals of a target | PASS | 694839 offers of a target not taken |
| trace distinct counts = engine terminal_table (burn-in) | PASS | 0 of 16 (island, round) mismatches |
| trace build fit = production build fit (clock aside) | PASS | 10870 leaves, 153 clock differences |
| trace build visit log = production build visit log | PASS |  |
| visit-log internal checks (production build) | PASS |  |

**Overall: PASS**
