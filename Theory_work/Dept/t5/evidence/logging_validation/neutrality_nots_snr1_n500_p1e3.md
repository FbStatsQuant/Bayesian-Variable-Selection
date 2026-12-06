# T5 visit logging: output-neutrality test

Generated 2026-12-06 01:32:31 UTC on bb2u20c1 (R version 4.5.2 (2025-10-31)).

Clock projection regex (numeric leaves only): `(^|/)(timings|peak_memory_kb|[A-Za-z_0-9]*seconds[A-Za-z_0-9]*|elapsed[A-Za-z_]*|operation)(/|$)`

| case | status | branch | leaves | ref vs ref2 | ref vs off | ref vs on | off vs on | clock leaves projected | visit log | log checks | verdict |
|---|---|---|---|---|---|---|---|---|---|---|---|
| snr1_n500_p1e3 | completed | smc | 411745 | 893 clock / 0 other | 891 clock / 0 other | 893 clock / 0 other | 894 clock / 0 other | 894 | present | clean | PASS |
|  | target `truth` {1,2,3,4,5,6,7,8,9,10}: b = 1.0000, endpoint 0.0000, end-burn 0.0000, measured occ 0.0000, ancestral 0.0003, offers 65/86/46 |||||||||||
|  | target `empty` {}: b = 0.9998, endpoint 0.0000, end-burn 0.0000, measured occ 0.0000, ancestral 0.0001, offers 40065/99440/44106 |||||||||||
|  | seconds: ref 449, ref2 450, off 450, on 456 |||||||||||

**Overall: PASS (every engine output bit-identical with logging on, off and the unmodified engine, clock leaves aside)**
