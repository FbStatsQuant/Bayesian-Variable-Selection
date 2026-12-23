# T5 visit logging: output-neutrality test

Generated 2026-12-10 03:36:34 UTC on bb2u20c1 (R version 4.5.2 (2025-10-31)).

Clock projection regex (numeric leaves only): `(^|/)(timings|peak_memory_kb|[A-Za-z_0-9]*seconds[A-Za-z_0-9]*|elapsed[A-Za-z_]*|operation)(/|$)`

| case | status | branch | leaves | ref vs ref2 | ref vs off | ref vs on | off vs on | clock leaves projected | visit log | log checks | verdict |
|---|---|---|---|---|---|---|---|---|---|---|---|
| main_n200_p1e4_r42 | completed | smc | 2893965 | 2438 clock / 0 other | 2438 clock / 0 other | 2438 clock / 0 other | 2438 clock / 0 other | 2438 | present | clean | PASS |
|  | target `truth` {1,2,3,4,5,6,7,8,9,10}: b = 0.0138, endpoint 0.2662, end-burn 0.2614, measured occ 0.2636, ancestral 0.9995, offers 211197/103368/51837 |||||||||||
|  | target `empty` {}: b = 1.0000, endpoint 0.0000, end-burn 0.0000, measured occ 0.0000, ancestral 0.0000, offers 6712/0/0 |||||||||||
|  | seconds: ref 79023, ref2 78874, off 78988, on 79154 |||||||||||

**Overall: PASS (every engine output bit-identical with logging on, off and the unmodified engine, clock leaves aside)**
