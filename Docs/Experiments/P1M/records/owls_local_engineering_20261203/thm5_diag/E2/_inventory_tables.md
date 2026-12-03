### A. S1/S2 (20 rds records; all values from the rds named in `provenance.json`/`ls0.json`)

| dataset | LS0 moves / termination / centre F / returned F | LS0 flags improved / hpm_changed / local_limit | HPM provenance (phase/stage/phi/mech) | hpm = S0 ? / MPM = S0 ? | F(S0) [hpm_F] | per-island PIP | per-round PIP | stage_table rows (pilot+diag+bridge) | n_stages_final / per-island | N, islands, L, H0, ell |
|---|---|---|---|---|---|---|---|---|---|---|
| S1_02_rep1 | not stored | False / False / False | not stored | False / False | -737.7515 [-705.0691] | not stored | not stored | 27 (3+12+12) | 12 / 3 | 2500, 4, 9, 512, 10 |
| S1_02_rep2 | not stored | False / False / False | not stored | False / False | -721.0867 [-694.7588] | not stored | not stored | 9 (1+4+4) | 4 / 1 | 2500, 4, 9, 512, 10 |
| S1_03_rep1 | not stored | False / False / False | not stored | True / True | -609.2258 [-609.2258] | not stored | not stored | 366 (14+264+88) | 88 / 22 | 2500, 4, 9, 512, 10 |
| S1_03_rep2 | not stored | False / False / False | not stored | True / True | -600.5048 [-600.5048] | not stored | not stored | 27 (3+12+12) | 12 / 3 | 2500, 4, 9, 512, 10 |
| S1_04_rep1 | not stored | False / False / False | not stored | True / True | -450.2078 [-450.2078] | not stored | not stored | 432 (16+312+104) | 104 / 26 | 2500, 4, 9, 512, 10 |
| S1_04_rep2 | not stored | False / False / False | not stored | True / True | -488.6406 [-488.6406] | not stored | not stored | 268 (12+192+64) | 64 / 16 | 2500, 4, 9, 512, 10 |
| S1_06_rep1 | not stored | False / False / False | not stored | False / False | -724.3998 [-704.7411] | not stored | not stored | 581 (9+520+52) | 52 / 13 | 5000, 4, 9, 1024, 13 |
| S1_06_rep2 | not stored | False / False / False | not stored | False / False | -726.3103 [-701.7055] | not stored | not stored | 813 (13+720+80) | 80 / 20 | 5000, 4, 9, 1024, 13 |
| S1_07_rep1 | not stored | False / False / False | not stored | True / True | -525.3065 [-525.3065] | not stored | not stored | 1107 (15+1008+84) | 84 / 21 | 5000, 4, 9, 1024, 13 |
| S1_07_rep2 | not stored | False / False / False | not stored | True / True | -556.0344 [-556.0344] | not stored | not stored | 859 (19+720+120) | 120 / 30 | 5000, 4, 9, 1024, 13 |
| S2_030_rep1 | not stored | False / False / False | not stored | False / False | -74.6793 [-72.8995] | not stored | not stored | 537 (9+480+48) | 48 / 12 | 2500, 4, 6, 512, 11 |
| S2_030_rep2 | not stored | False / False / False | not stored | True / True | -64.8117 [-64.8117] | not stored | not stored | 1192 (28+1084+80) | 80 / 20 | 10000, 4, 6, 512, 11 |
| S2_070_rep1 | not stored | False / False / False | not stored | True / True | -127.8658 [-127.8658] | not stored | not stored | 713 (17+596+100) | 100 / 25 | 2500, 4, 7, 512, 11 |
| S2_070_rep2 | not stored | False / False / False | not stored | False / False | -118.4322 [-117.4015] | not stored | not stored | 750 (38+616+96) | 96 / 24 | 10000, 4, 7, 512, 11 |
| S2_089_rep1 | not stored | False / False / False | not stored | False / False | -160.9890 [-146.5663] | not stored | not stored | 327 (7+300+20) | 20 / 5 | 10000, 4, 7, 512, 11 |
| S2_089_rep2 | not stored | False / False / False | not stored | False / False | -159.8325 [-147.7755] | not stored | not stored | 398 (10+368+20) | 20 / 5 | 10000, 4, 7, 512, 11 |
| S2_090_rep1 | not stored | False / False / False | not stored | True / True | -116.4327 [-116.4327] | not stored | not stored | 955 (19+832+104) | 104 / 26 | 2500, 4, 7, 512, 11 |
| S2_090_rep2 | not stored | False / False / False | not stored | True / True | -123.0122 [-123.0122] | not stored | not stored | 1264 (28+1136+100) | 100 / 25 | 10000, 4, 7, 512, 11 |
| S2_120_rep1 | not stored | False / False / False | not stored | False / False | -131.6310 [-97.8940] | not stored | not stored | 716 (12+640+64) | 64 / 16 | 2500, 4, 7, 512, 11 |
| S2_120_rep2 | not stored | False / False / False | not stored | False / False | -124.8521 [-91.8508] | not stored | not stored | 460 (12+392+56) | 56 / 14 | 2500, 4, 7, 512, 11 |

### B. 1M / p=1e5 / p=5000 (8 records; JSON only)

| dataset | LS0 moves / termination / centre F / returned F / n_evaluated | ls0_cap, mode_size | LS0 flags improved / hpm_changed / local_limit | HPM provenance (phase / island / stage / round / phi / mechanism / particle) | hpm = S0 ? / MPM = S0 ? | F(S0) | per-island PIP | per-round PIP | per-island logZ / min ESS |
|---|---|---|---|---|---|---|---|---|---|
| 901_perm | 1 / no_improvement / -478.7452 / -358.3768 / 21999800 | 30, 10 | False / False / False | pilot / 0 / 1 / 1 / 0.1105 / gibbs_flip / 2 | True / True | -358.3768 | not stored (only spread summary) | not stored | 16 stored / min 602, flagged: True |
| 901_idx | 0 / no_improvement / -358.3768 / -358.3768 / 10999900 | 30, 10 | False / False / False | table / 0 / 1 / 0 / 0.0000 / table / 0 | True / True | -358.3768 | not stored (only spread summary) | not stored | 16 stored / min 2051, flagged: False |
| 902_perm | 5 / no_improvement / -656.0811 / -532.4998 / 50999645 | 25, 5 | False / False / False | final_bridge / 1 / 6 / 6 / 0.2427 / gibbs_flip / 430 | True / True | -532.4998 | not stored (only spread summary) | not stored | 16 stored / min 776, flagged: True |
| 903_perm | 2 / no_improvement / -713.4908 / -696.5970 / 15999943 | 24, 4 | False / False / False | pilot / 0 / 9 / 9 / 0.8179 / gibbs_flip / 424 | True / True | -681.4305 | not stored (only spread summary) | not stored | 16 stored / min 1563, flagged: False |
| 904_perm | 0 / no_improvement / -697.9817 / -697.9817 / 1999999 | 21, 1 | False / False / False | table / 0 / 60248 / 0 / 0.0000 / table / 0 | False / False | -744.3397 | not stored (only spread summary) | not stored | 16 stored / min 2010, flagged: False |
| R1a | 0 / no_improvement / -525.3065 / -525.3065 / 54900 | 23, 10 | False / False / False | table / 0 / 1 / 0 / 0.0000 / table / 0 | True / True | -525.3065 | not stored (only spread summary) | not stored | 16 stored / min 2048, flagged: False |
| R1b | 0 / no_improvement / -538.2601 / -538.2601 / 1099900 | 27, 10 | False / False / False | final_bridge / 11 / 6 / 6 / 0.9092 / gibbs_flip / 1252 | True / True | -538.2601 | not stored (only spread summary) | not stored | 16 stored / min 2090, flagged: False |
| R1c | 2 / no_improvement / -574.9887 / -538.2601 / 2999755 | 25, 8 | False / False / False | final_bridge / 1 / 1 / 1 / 0.1075 / gibbs_flip / 413 | True / True | -538.2601 | not stored (only spread summary) | not stored | 16 stored / min 1858, flagged: False |

### C. 1M-family LS0 vs F(S0) (derived from the stored fields; each dataset's `ls0.json` carries value + source for every number)

| dataset | start-mode size | centre F (start mode) | returned F | F(S0) | centre - F(S0) | returned - F(S0) | hpm_F - F(S0) | returned == F(S0)? | centre == F(S0)? | fit.meta.ls (2nd summary): moves / termination |
|---|---|---|---|---|---|---|---|---|---|---|
| 901_perm | 10 | -478.7452 | -358.3768 | -358.3768 | -120.3684 | 0.0000 | 0.0000 | True | False | 0 / no_improvement |
| 901_idx | 10 | -358.3768 | -358.3768 | -358.3768 | 0.0000 | 0.0000 | 0.0000 | True | True | 0 / no_improvement |
| 902_perm | 5 | -656.0811 | -532.4998 | -532.4998 | -123.5813 | 0.0000 | 0.0000 | True | False | 0 / no_improvement |
| 903_perm | 4 | -713.4908 | -696.5970 | -681.4305 | -32.0603 | -15.1665 | 0.0000 | False | False | 0 / no_improvement |
| 904_perm | 1 | -697.9817 | -697.9817 | -744.3397 | 46.3579 | 46.3579 | 46.3579 | False | False | 0 / no_improvement |
| R1a | 10 | -525.3065 | -525.3065 | -525.3065 | 0.0000 | 0.0000 | 0.0000 | True | True | 0 / no_improvement |
| R1b | 10 | -538.2601 | -538.2601 | -538.2601 | 0.0000 | 0.0000 | 0.0000 | True | True | 0 / no_improvement |
| R1c | 8 | -574.9887 | -538.2601 | -538.2601 | -36.7285 | 0.0000 | 0.0000 | True | False | 0 / no_improvement |

### D. S1/S2 records where HPM != S0 (derived from rds extra$hpm vs support; F from extra$hpm_F, diag_post$logpost_S0)

| dataset | hpm miss / add | hpm_F - F(S0) | pi_S0 (diag_post$pi_S0) | best_rival (diag_post$best_rival) |
|---|---|---|---|---|
| S1_02_rep1 | 9 / 0 | 32.6824 | 0.0000 | 10 |
| S1_02_rep2 | 7 / 0 | 26.3280 | 0.0000 | 2,3,10 |
| S1_06_rep1 | 8 / 0 | 19.6586 | 0.0000 | 4,10 |
| S1_06_rep2 | 9 / 0 | 24.6048 | 0.0000 | 10 |
| S2_030_rep1 | 4 / 0 | 1.7799 | 0.0216 | 1000 |
| S2_070_rep2 | 0 / 1 | 1.0308 | 0.0643 | 1,112,223,334,445,556,667,778,845,889,1000 |
| S2_089_rep1 | 9 / 0 | 14.4228 | 0.0000 | 1 |
| S2_089_rep2 | 10 / 0 | 12.0570 | 0.0000 | (empty model) |
| S2_120_rep1 | 7 / 0 | 33.7370 | 0.0000 | 2,5,8 |
| S2_120_rep2 | 6 / 0 | 33.0013 | 0.0000 | 1,3,6,9 |
