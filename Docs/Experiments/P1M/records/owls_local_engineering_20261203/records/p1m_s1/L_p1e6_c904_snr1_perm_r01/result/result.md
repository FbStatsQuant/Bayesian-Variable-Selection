# S1 result: P1M_S1_c904 (rep 1)

n = 500, p = 1000000, S0 = {1..10}, data seed 501904001; fit status completed

| quantity | value |
|---|---|
| MPM | size 1, = S0: **False**, true found 1/10, false positives 0 |
| HPM | differs from S0; size 1, true found 1/10, false positives 0; HPM = MPM: True |
| pi_hat(S0) | 5.105e-21 |
| F(S0) - F(HPM) | -46.36 (F(S0) -744.3396626, F(HPM) -697.9817347; sources {'S0': 'engine eval', 'HPM': 'engine eval', 'MPM': 'engine eval F_hpm (MPM = HPM)'}) |
| F(S0) - F(MPM) | -46.36 |
| failure_type | **statistical** |
| PIP: min true / max null (col) / null > 0.1 / null > 0.5 | 1.213e-07 / 0.006125 (383834) / 0 / 0 |
| min ESS/N (island, stage) | 0.8042 (island 3, stage 3) |
| flags E1 / E2 / E3 / low_ESS | False / False / False / False (checks_passed_final True) |
| log Z; sd of island log Z (sigma_hat) | -697.6155; 0.05946 |
| noise sigma-hat given MPM | NA |
| beta_min ratio; nu_pop; nu_sample | 2; 0.7098; 0.7718 |
| max null marginal abs z (col); min true abs z | 4.871 (898691); 0.1427 |
| billed core-h; critical-path wall | 204.3; 5298 s |
