# S1 result: P1M_S1_c901 (rep 1)

n = 500, p = 1000000, S0 = {1..10}, data seed 501901001; fit status completed

| quantity | value |
|---|---|
| MPM | size 10, = S0: **True**, true found 10/10, false positives 0 |
| HPM | = S0; size 10, true found 10/10, false positives 0; HPM = MPM: True |
| pi_hat(S0) | 0.2527 |
| F(S0) - F(HPM) | 0 (F(S0) -358.3768189, F(HPM) -358.3768189; sources {'S0': 'engine eval', 'HPM': 'engine eval', 'MPM': 'engine eval (MPM = S0)'}) |
| F(S0) - F(MPM) | 0 |
| failure_type | **none** |
| PIP: min true / max null (col) / null > 0.1 / null > 0.5 | 1 / 0.2213 (424316) / 2 / 0 |
| min ESS/N (island, stage) | 0.8206 (island 15, stage 3) |
| flags E1 / E2 / E3 / low_ESS | False / False / False / False (checks_passed_final True) |
| log Z; sd of island log Z (sigma_hat) | -357.00129; 0.02109 |
| noise sigma-hat given MPM | NA |
| beta_min ratio; nu_pop; nu_sample | 6; 6.388; 6.132 |
| max null marginal abs z (col); min true abs z | 6.953 (11); 0.1774 |
| billed core-h; critical-path wall | 404; 8968 s |
