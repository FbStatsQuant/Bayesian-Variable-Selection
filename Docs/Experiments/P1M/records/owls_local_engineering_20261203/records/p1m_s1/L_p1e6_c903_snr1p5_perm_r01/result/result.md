# S1 result: P1M_S1_c903 (rep 1)

n = 500, p = 1000000, S0 = {1..10}, data seed 501903001; fit status completed

| quantity | value |
|---|---|
| MPM | size 10, = S0: **True**, true found 10/10, false positives 0 |
| HPM | = S0; size 10, true found 10/10, false positives 0; HPM = MPM: True |
| pi_hat(S0) | 0.848 |
| F(S0) - F(HPM) | 0 (F(S0) -681.4305068, F(HPM) -681.4305068; sources {'S0': 'engine eval', 'HPM': 'engine eval', 'MPM': 'engine eval (MPM = S0)'}) |
| F(S0) - F(MPM) | 0 |
| failure_type | **none** |
| PIP: min true / max null (col) / null > 0.1 / null > 0.5 | 0.997 / 0.1969 (963736) / 2 / 0 |
| min ESS/N (island, stage) | 0.6254 (island 1, stage 18) |
| flags E1 / E2 / E3 / low_ESS | False / False / False / False (checks_passed_final True) |
| log Z; sd of island log Z (sigma_hat) | -681.26563; 0.8378 |
| noise sigma-hat given MPM | NA |
| beta_min ratio; nu_pop; nu_sample | 3; 1.597; 1.404 |
| max null marginal abs z (col); min true abs z | 5.024 (757051); 0.1278 |
| billed core-h; critical-path wall | 430.8; 6343 s |
