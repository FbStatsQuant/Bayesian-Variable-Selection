# T5 visit logging: output-neutrality test

Generated 2026-12-06 01:31:30 UTC on bb2u20c1 (R version 4.5.2 (2025-10-31)).

Clock projection regex (numeric leaves only): `(^|/)(timings|peak_memory_kb|[A-Za-z_0-9]*seconds[A-Za-z_0-9]*|elapsed[A-Za-z_]*|operation)(/|$)`

| case | status | branch | leaves | ref vs ref2 | ref vs off | ref vs on | off vs on | clock leaves projected | visit log | log checks | verdict |
|---|---|---|---|---|---|---|---|---|---|---|---|
| main_n200_p1e3 | completed | smc | 363606 | 2349 clock / 0 other | 2349 clock / 0 other | 2349 clock / 0 other | 2349 clock / 0 other | 2349 | present | clean | PASS |
|  | target `truth` {1,2,3,4,5,6,7,8,9,10}: b = 0.0089, endpoint 0.3025, end-burn 0.3043, measured occ 0.3026, ancestral 0.9998, offers 151015/107606/53962 |||||||||||
|  | target `empty` {}: b = 1.0000, endpoint 0.0000, end-burn 0.0000, measured occ 0.0000, ancestral 0.0000, offers 19/0/0 |||||||||||
|  | seconds: ref 3145, ref2 3153, off 3137, on 3155 |||||||||||

**Overall: PASS (every engine output bit-identical with logging on, off and the unmodified engine, clock leaves aside)**
