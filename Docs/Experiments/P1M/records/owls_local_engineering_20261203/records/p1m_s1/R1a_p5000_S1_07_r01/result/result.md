# S1 result: S1_07 (rep 1)

n = 500, p = 5000, S0 = {1..10}, data seed 501007001; fit status completed

| quantity | value |
|---|---|
| MPM | size 10, = S0: **True**, true found 10/10, false positives 0 |
| HPM | = S0; size 10, true found 10/10, false positives 0; HPM = MPM: True |
| pi_hat(S0) | 0.2306 |
| F(S0) - F(HPM) | 0 (F(S0) -525.3064641, F(HPM) -525.3064641; sources {'S0': 'engine eval', 'HPM': 'engine eval', 'MPM': 'engine eval (MPM = S0)'}) |
| F(S0) - F(MPM) | 0 |
| failure_type | **none** |
| PIP: min true / max null (col) / null > 0.1 / null > 0.5 | 1 / 0.3005 (1370) / 2 / 0 |
| min ESS/N (island, stage) | 0.8192 (island 6, stage 4) |
| flags E1 / E2 / E3 / low_ESS | False / False / False / False (checks_passed_final True) |
| log Z; sd of island log Z (sigma_hat) | -523.83956; 0.02237 |
| noise sigma-hat given MPM | 0.956 |
| beta_min ratio; nu_pop; nu_sample | 4; 1.75; 1.832 |
| max null marginal abs z (col); min true abs z | 6.732 (11); 0.4074 |
| billed core-h; critical-path wall | 3.212; 211 s |
