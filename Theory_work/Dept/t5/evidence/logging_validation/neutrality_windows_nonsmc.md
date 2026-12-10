# T5 visit logging: output-neutrality test

Generated 2026-12-06 00:04:39 UTC on DESKTOP-955G53S (R version 4.6.1 (2026-06-24 ucrt)).

Clock projection regex (numeric leaves only): `(^|/)(timings|peak_memory_kb|[A-Za-z_0-9]*seconds[A-Za-z_0-9]*|elapsed[A-Za-z_]*|operation)(/|$)`

| case | status | branch | leaves | ref vs ref2 | ref vs off | ref vs on | off vs on | clock leaves projected | visit log | log checks | verdict |
|---|---|---|---|---|---|---|---|---|---|---|---|
| exact_tiny | exact | exact | 433 | 4 clock / 0 other | 5 clock / 0 other | 5 clock / 0 other | 4 clock / 0 other | 5 | none | n/a | PASS |
|  | seconds: ref 1, ref2 1, off 1, on 1 |||||||||||
| preflight_stop | resource_limit | smc | 117 | 2 clock / 0 other | 2 clock / 0 other | 2 clock / 0 other | 2 clock / 0 other | 2 | none | n/a | PASS |
|  | seconds: ref 1, ref2 1, off 1, on 1 |||||||||||

**Overall: PASS (every engine output bit-identical with logging on, off and the unmodified engine, clock leaves aside)**
