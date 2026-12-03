# S1 result: P1M_S1_c902 (rep 1)

n = 500, p = 1000000, S0 = {1..10}, data seed 501902001; fit status completed

| quantity | value |
|---|---|
| MPM | size 10, = S0: **True**, true found 10/10, false positives 0 |
| HPM | = S0; size 10, true found 10/10, false positives 0; HPM = MPM: True |
| pi_hat(S0) | 0.3283 |
| F(S0) - F(HPM) | -2.274e-13 (F(S0) -532.4997703, F(HPM) -532.4997703; sources {'S0': 'engine eval', 'HPM': 'engine eval', 'MPM': 'engine eval (MPM = S0)'}) |
| F(S0) - F(MPM) | 0 |
| failure_type | **none** |
| PIP: min true / max null (col) / null > 0.1 / null > 0.5 | 1 / 0.0257 (736256) / 0 / 0 |
| min ESS/N (island, stage) | 0.3105 (island 16, stage 6) |
| flags E1 / E2 / E3 / low_ESS | False / False / False / True (checks_passed_final False) |
| log Z; sd of island log Z (sigma_hat) | -531.38583; 0.2244 |
| noise sigma-hat given MPM | NA |
| beta_min ratio; nu_pop; nu_sample | 4; 2.839; 2.813 |
| max null marginal abs z (col); min true abs z | 5.254 (431503); 1.176 |
| billed core-h; critical-path wall | 384.3; 5887 s |
