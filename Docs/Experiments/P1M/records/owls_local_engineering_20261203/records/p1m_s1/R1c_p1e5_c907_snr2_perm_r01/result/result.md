# S1 result: P1M_S1_c907 (rep 1)

n = 500, p = 100000, S0 = {1..10}, data seed 501907001; fit status completed

| quantity | value |
|---|---|
| MPM | size 10, = S0: **True**, true found 10/10, false positives 0 |
| HPM | = S0; size 10, true found 10/10, false positives 0; HPM = MPM: True |
| pi_hat(S0) | 0.3913 |
| F(S0) - F(HPM) | -1.137e-13 (F(S0) -538.2601287, F(HPM) -538.2601287; sources {'S0': 'engine eval', 'HPM': 'engine eval', 'MPM': 'engine eval (MPM = S0)'}) |
| F(S0) - F(MPM) | 0 |
| failure_type | **none** |
| PIP: min true / max null (col) / null > 0.1 / null > 0.5 | 1 / 0.03297 (11562) / 0 / 0 |
| min ESS/N (island, stage) | 0.7432 (island 3, stage 2) |
| flags E1 / E2 / E3 / low_ESS | False / False / False / False (checks_passed_final True) |
| log Z; sd of island log Z (sigma_hat) | -537.32191; 0.02777 |
| noise sigma-hat given MPM | NA |
| beta_min ratio; nu_pop; nu_sample | 4; 2.366; 2.645 |
| max null marginal abs z (col); min true abs z | 5.992 (13045); 0.03579 |
| billed core-h; critical-path wall | 42.48; 690 s |
