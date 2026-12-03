# BENCH_DESIGN: how variable selection is benchmarked, and what our suite needs

*Theory Department, 2026-11-24. Owner's order via HQ; the advisor pointed us to JMLR 21 (2020) 19-536.*
*Inputs: a full read of 19-536 plus three Sonnet scout sweeps, `scout/S1_BVS.tsv`, `S2_FREQ.tsv` and `S3_GENOMICS.tsv`, with a fourth scout (`S4_LOCAL.tsv`) for papers the owner already had locally. It covers __NPAPERS__ unique papers, __NFULL__ of them read in full text. The per-paper setups are in [`PAPERS.md`](PAPERS.md), which is part of this report. The Haiku check log is in [`CHECK.md`](CHECK.md).*

---

## 0. Bottom line

1. **There is no single standard design, but there is a standard family.**
   - Rows are drawn as $x_i \sim N_p(0,\Sigma)$ with $\Sigma \in \{I,\ \rho^{|j-k|},\ \text{equicorrelated } \rho\}$.
   - The number of true signals is $s_0 \in [5,30]$, and signal strength is set on an SNR grid.
   - Each setting is repeated over 20–100 replicates.
   - The metrics are TPR/FDR, exact recovery, estimation or prediction error, and runtime.
2. **The Bayesian-sampler community has one de facto standard: the Yang–Wainwright–Jordan (YWJ) design family.**
   - Signal (YWJ 2016): $\beta^*=\mathrm{SNR}\sqrt{\sigma^2\log p/n}\,(2,-3,2,2,-3,3,-2,3,-2,3)$, $s_0=10$, $\mathrm{SNR}\in\{0.5,1,2,3\}$.
   - Covariance: YWJ's original is $\Sigma_{jk}=e^{-\lvert j-k\rvert}$ (AR with $\rho\approx0.37$), with $n\in\{500,1000\}$ and $p\in\{1000,5000\}$ in its tables. Griffin et al. (2021) switched to $0.6^{\lvert j-k\rvert}$ with $n\in\{500,1000\}$ and $p\in\{500,5000\}$, and the later sampler papers follow Griffin. We call that version **YWJ/Griffin**.
   - 8 papers use the YWJ $\beta$ vector (6 of them with its exact scaling). PIP efficiency is measured against an add–delete–swap baseline.
3. **The frequentist best-subset community uses the Hastie–Tibshirani–Tibshirani (2020) grid.** It combines AR(1) $\rho\in\{0,0.35,0.7\}$, the "beta-types", and ten log-spaced SNR values $\nu=\mathrm{Var}(x^\top\beta)/\sigma^2\in[0.05,6]$.
4. **At $p\ge 10^5$, almost every paper uses real genotypes with a synthetic phenotype.**
   - Only two published designs use a synthetic $X$ at $p=10^6$: Hazimeh & Mazumder (2020), "Gaussian 1M" ($n=200$, $k=20$, $\nu=10$), and Hazimeh et al. (2022) ($n=1000$, equicorrelation 0.1).
   - **Our 1M rung ($n=200$) sits right next to Hazimeh's Gaussian 1M cell.**
   - No paper runs a structured (AR or block) synthetic $X$ at $10^6$ with $n$ in the hundreds and scores the result with selection metrics. That slot is open.
5. **Our current suite is nonstandard in three ways:**
   - it uses our own $\beta$ vector with $s_0=5$;
   - it has no SNR grid;
   - it lacks the community's metrics: TPR/FDR, PIP-MSE against a gold standard, and time-standardised relative ESS.

   The fix (§6) is cheap: add the YWJ cell, the Hastie SNR grid, an equicorrelated arm, and riboflavin/PCR real-$X$ designs. Then keep our AR and block rungs to $10^6$ as the extension.

---

## 1. The advisor's paper: JMLR 21(73):1–61, paper 19-536

Johndrow, Orenstein & Bhattacharya (2020), *Scalable approximate MCMC algorithms for the horseshoe prior*. arXiv:1705.00841; JMLR gives no DOI.

| Item | Setting |
|---|---|
| $X$ | rows $w_i\sim N_p(0,\Sigma)$, with $\Sigma=I$ or $\Sigma_{ij}=0.9^{\lvert i-j\rvert}$; $\Sigma$ is not stated for several figures |
| $\beta$ | $\beta_j=2^{(9-j)/4}$ for $j=1,\dots,23$ (from 4 down to about 0.088), else 0, so $s_0=23$ |
| noise | Gaussian, $\sigma^2=4$; the paper reports no SNR or $R^2$ (we compute $R^2\approx0.93$ for $\Sigma=I$) |
| sizes | largest $N=5000$, $p=50{,}000$; 20 random $(N,p)$ data sets per setting; an $N$-sweep over 200–2000 at $p=20{,}000$ with 10 reps |
| real data | maize GWAS (USDA Ames lines), $n=2267$, $p=98{,}385$; the data were shared privately and are not linked |
| metrics | MSE of $\beta$, coverage of 95% CIs, ESS and ESS/s, wall-clock; **no selection metrics (TPR/FDR/PIP)** |
| competitors | the authors' own exact and older samplers; lasso (maize only); no code released |

**Reading.** This is a *computation* paper. Its benchmark is scaling in $(N,p)$ and ESS per second, not selection accuracy.

Two of its pieces recur elsewhere:
- **The decaying signal** $2^{(9-j)/4}$ reappears in Biswas et al. (2022), logistic case.
- **The maize matrix** ($n=2267$, $p=98{,}385$) is reused by Biswas et al. (2022), who list $n=2266$, and by Jankowiak (2023). Jankowiak pads it with iid columns up to $p=7.5\times10^5$.

The maize matrix is the de facto large-$p$ real design for Bayesian samplers.

---

## 2. Recurring synthetic designs

Each count is the number of papers (out of __NPAPERS__) that use the design at least once. A paper can count in several rows. The counts come from a hand-cleaned keyword tally of the scout tables, so read them as ±2.

| Design | $\Sigma$ | Papers | Typical parameters | Examples |
|---|---|---|---|---|
| Independent | $I$ | ≈30 | — | Scott–Berger 2010; Su et al. 2017; Biswas 2022; Hazimeh 2020 (1M) |
| **AR(1) / Toeplitz** | $\rho^{\lvert j-k\rvert}$ | **32** | $\rho=0.5$ (15 papers), $0.9$ (11), $0.6$ (6, the BVS-sampler line), $e^{-1}\approx0.37$ (YWJ original, Zhou 2022) | Tibshirani 1996; Fan–Li 2001; YWJ 2016; Griffin 2021; Hastie 2020; Johndrow 2020 |
| **Equicorrelated** | $\Sigma_{jk}=\rho$ | ≈24 | $\rho=0.5$ is modal; ≈0.5 (George–McCulloch 1993); 0.25 (Johnson–Rossell 2012, Narisetty–He 2014, Song–Liang 2015); 0.6 (Ročková–George 2018); 0.8 (Dezeure 2015); 0.1 (Hazimeh 2022) | Friedman 2010 (glmnet timing); Shin 2018; Zhu 2020 |
| Block-diagonal | blocks of 10–20 | ≈11 | within-block $\rho$ from 0.5 to 0.9 | Dezeure 2015 ($20\times20$, equicorrelated); Zhou 2022 ($d=20$); Papaspiliopoulos–Rossell 2017 (10) |
| Factor | $\Lambda\Lambda^\top+I$ | 3 | 2–20 factors | Meinshausen–Bühlmann 2010; Zou–Hastie 2005; Wang–Leng 2016 |
| Adversarial | built to break a method | ≈7 | — | YWJ $\Sigma_{\rm bad}$; Zou 2006 "Model 0"; Bertsimas–Pauphilet 2020; Titsias–Yau 2017 (confounded pair); Zanella–Roberts 2019 (pair with $\rho=0.99$) |
| **Real $X$ + synthetic $\beta$** | real | ≈30 | genotypes (GTEx, UKB, WTCCC, maize), riboflavin, leukemia | §3, §5 |

**Signal conventions.** There are four, and they do not agree. This is the main source of non-comparability.

| Convention | Definition | Papers |
|---|---|---|
| (a) YWJ scaling | $\beta^*=\mathrm{SNR}\cdot\sqrt{\sigma^2\log p/n}\cdot(2,-3,2,2,-3,3,-2,3,-2,3,0,\dots)$, with $\mathrm{SNR}\in\{0.5,1,2,3\}$ and $\sigma=1$ | 6 with this exact scaling: YWJ 2016, Zanella–Roberts 2019 ($\Sigma=I$), Griffin 2021, Liang 2022, Zhou 2022, Staerk 2024. Two more use the bare vector, with no $\sqrt{\log p/n}$ factor: Wan–Griffin 2021 ($\beta=\mathrm{SNR}\cdot(2,-3,\dots)$, logistic) and Liang 2023 (no SNR factor) |
| (b) Variance-ratio SNR | $\nu=\mathrm{Var}(x^\top\beta)/\sigma^2$ and $\mathrm{PVE}=\nu/(1+\nu)$, with $\sigma^2$ solved from $\nu$; Hastie's grid is $\nu\in\{0.05,0.09,0.14,0.25,0.42,0.71,1.22,2.07,3.52,6.00\}$ | ≈9: Bertsimas 2016; Hastie 2020; Hazimeh 2020/2022; Bertsimas–Pauphilet 2020; Meinshausen 2009 ($\nu\in\{0.25,1,4,16\}$); Friedman 2010 ($\nu=3$); Wang–Leng 2016 ($R^2\in\{0.5,0.9\}$); Ishwaran–Rao 2005 ($R^2=0.75$) |
| (c) PVE / $h^2$ with random effects | $b_j\sim N(0,\tau^2)$ at random positions, with $\sigma^2$ set for the target PVE (SuSiE uses $\{0.05,0.1,0.2,0.4\}$) | ≈14, the genomics line: SuSiE, Guan–Stephens, Zhou 2013, Kim 2024, and others |
| (d) Fixed vectors | Tibshirani's $(3,1.5,0,0,2,0,0,0)$ (5 papers); $(0.6,1.2,1.8,2.4,3.0)$ (Johnson–Rossell, Narisetty–He); equal amplitude with random signs, $\pm A$ (knockoffs with $A=3.5$; best-subset $\pm1$; ≈7 papers); decaying $2^{(9-j)/4}$ (Johndrow, Biswas) | — |

**Sparsity, sample size and replicates.**
- **Sparsity:**
  - $s_0=5$ is the commonest choice at low and moderate $p$.
  - $s_0=10$ is used by YWJ, Hastie's high-10 setting and Hazimeh 2022.
  - $s_0$ of 20–60 appears in knockoffs and GWAS BVSR.
  - Fine-mapping uses 1–5 signals per region, and polygenic work uses $10^3$–$10^5$.
- **Sample size:** $n$ is 100–1000 whenever $p\le5000$. The sampler papers use $n\in\{500,1000\}$.
- **Replicates:**

  | Line of work | Usual replicates |
  |---|---|
  | Selection-accuracy papers | 50–200 data sets (100 is the mode) |
  | Sampler-efficiency papers | 1 data set × 50–200 independent runs (Schäfer–Chopin, Zanella–Roberts, Griffin, Staerk), or 20 data sets × several chains (YWJ) |
  | Best-subset papers | usually 10 (Bertsimas 2016, Hastie 2020, Hazimeh 2020); Zhu 2020 uses 100 |
  | Fine-mapping papers | 150–6000 data sets |

**Where our design sits.** Our design uses $\beta^*=a(1,-0.8,0.9,-0.7,0.6)$ with well-separated truths, so $\nu\approx a^2\sum\beta_j^2$. The table maps it onto the conventions above.

| Cell | $\nu$ | PVE | $\beta_{\min}/(\sigma\sqrt{\log p/n})$ at $n=200$, $p=10^6$ | YWJ-equivalent SNR (by $\beta_{\min}$) |
|---|---|---|---|---|
| ours, strong ($a=1$) | 3.30 | 0.77 | 2.28 | ≈1.1 |
| ours, weak ($a=0.6$) | 1.19 | 0.54 | 1.37 | ≈0.7 |
| YWJ/Griffin, $n=500$, $p=5000$, SNR = 1 / 2 / 3 ($\rho=0.6$) | 0.44 / 1.75 / 3.94 | 0.30 / 0.64 / 0.80 | 2 / 4 / 6 (at its own $n,p$) | 1 / 2 / 3 |
| YWJ original, same $n,p$, $\Sigma=e^{-\lvert j-k\rvert}$ | 0.63 / 2.52 / 5.67 | 0.39 / 0.72 / 0.85 | 2 / 4 / 6 | 1 / 2 / 3 |
| Hazimeh "Gaussian 1M" ($k=20$, $\nu=10$) | 10 | 0.91 | 2.69 | ≈1.3 |

For YWJ, $\beta_{\min}/\sqrt{\log p/n}=2\cdot\mathrm{SNR}$ by construction. By total signal ($\nu$), our strong cell is easy (about YWJ SNR 3). By the smallest signal, it is moderate (about YWJ SNR 1).

---

## 3. Canonical real datasets

| Dataset | $n$ | $p$ | Access | Used by (papers in this survey) |
|---|---|---|---|---|
| **Riboflavin** (*B. subtilis*) | 71 (Meinshausen–Bühlmann 2010 used earlier versions with $n=115$ and $158$) | 4,088 | public, R package `hdi` | 6: Meinshausen–Meier–Bühlmann 2009 (real $X$ + synthetic $\beta$); Meinshausen–Bühlmann 2010; Bühlmann 2014; Javanmard–Montanari 2014; Dezeure 2015; Hazimeh 2022 (with pairwise interactions, $p=8.36\times10^6$) |
| **PCR mouse** (Lan 2006, GSE3330) | 60 | 22,575 (22,576 in Griffin 2021) | public (GEO) | 8: Narisetty–He 2014; Song–Liang 2015; Shin 2018; Narisetty 2019; Griffin 2021; Liang 2022; Biswas 2022; Staerk 2024 |
| **Leukemia** (Golub 1999) | 72 | 7,129 probes (Staerk 2024 says 6,817 genes); 3,571 after preprocessing | public | 7: Zou–Hastie 2005; Fan–Lv 2008; Friedman 2010; Breheny–Huang 2011; Bertsimas 2016; Wan 2021; Staerk 2024 |
| Boston housing | 506 | 104 with interactions | public | 5: Schäfer–Chopin 2013, Griffin 2021, Liang 2022 (the 104-column interaction version); Hazimeh 2020 (interactions plus probes, $p=104{,}000$); Shin 2018 (10 continuous predictors + 1000 noise columns, $p=1010$) |
| Concrete / Protein | 1030 / 96 | 79 / 88 | public | 3: Schäfer–Chopin 2013; Griffin 2021; Liang 2022 |
| Tecator | 172 | 100 | public | 3: Griffin 2021; Liang 2022; Staerk 2024 |
| Lymph node (Hans 2007) | 148 | 4,514 | public | 3: Hans 2007; Narisetty 2019; Biswas 2022 |
| **Maize GWAS** (Romay 2013) | 2,267 (2,266 in Biswas 2022) | 98,385 | shared or panzea (verify) | 3: Johndrow 2020; Biswas 2022; Jankowiak 2023 (padded to $7.5\times10^5$) |
| Mouse SNP, testis weight | 993 | 79,748 | public (Carbonetto 2017) | 2: Griffin 2021; Liang 2022 |
| TGFB colon cancer | 262 | 10,172 | public (supplement) | 2: Zanella–Roberts 2019 ($p=10{,}172$); Papaspiliopoulos–Rossell 2017 (a 10-gene subset) |
| Scheetz rat eye (GSE5680) | 120 | 18,976 | public | Wang–Leng 2016, plus downstream papers we did not read |
| Ozone / Crime / Diabetes / Prostate | 203–442 / 47 | 8–134 | public | Liang 2008; Ray–Szabó 2022; Ishwaran–Rao 2005; Bertsimas 2016; Tibshirani 1996; Zou–Hastie 2005 |
| Bloom yeast BY×RM | 1,008 | 30,594 | public | data-source paper; a realistic $n\sim10^3$, $p\sim3\times10^4$ test bed |
| Atwell *Arabidopsis* | ≈96–199 | 216,130 | public (AraPheno) | data-source paper; **the only public design with $n$ in the hundreds and $p$ in the hundreds of thousands** |
| HS mice (Valdar 2006) | ≈2,000 | — | public | Zhou 2013 |
| WTCCC | ≈2–5k per disease | 3–4.4×10⁵ | **restricted** | 6: Carbonetto–Stephens 2012; Zhou 2013; Moser 2015; Zhu–Stephens 2017; Candès 2018; Sesia 2019 |
| UK Biobank | $10^3$–$5\times10^5$ | $5.9\times10^5$–$1.8\times10^7$ | **restricted** | 9: Qian 2020; Ge 2019; Lloyd-Jones 2019; Privé 2020; Weissbrod 2020; Sesia 2021; Zou 2022; Cui 2024; McCreight 2025 |
| GTEx genotypes | 287–574 | $10^3$–$1.2\times10^4$ | **restricted** (dbGaP) | Wang 2020 (SuSiE); Kim 2024 |

---

## 4. Standard metrics

| Family | Metric | Who uses it |
|---|---|---|
| Selection | TPR (power) and FDR (or FDP) at a threshold (PIP $>0.5$, MPM, or target $q$) | ≈25 papers: knockoffs, best-subset, BVS-prior, fine-mapping |
| | Exact recovery $\Pr(\hat S=S_0)$ | Johnson–Rossell 2012; Narisetty–He 2014; Narisetty 2019; Zhang 2010; Hazimeh 2020; Bertsimas–Van Parys 2020; Su 2017; Rossell 2021 |
| | FP and FN counts, model size | most frequentist papers |
| | Precision–recall or ROC curves | Shin 2018; Guan–Stephens 2011; Moser 2015; McCreight 2025 |
| | Sure-screening coverage | Fan–Lv 2008; Wang–Leng 2016 |
| Posterior / sampler | **PIP-MSE against a long-run gold standard** | Liang 2022, 2023; Staerk 2024 |
| | **Time-standardised relative ESS of PIP estimates**, $r_{A,B}=(\mathrm{ESS}_A/t_A)/(\mathrm{ESS}_B/t_B)$, estimated from the PIP variance over 50–200 independent runs and taken relative to an add–delete–swap baseline | Zanella–Roberts 2019; Griffin 2021; Wan 2021; Zhou 2022; Staerk 2024 |
| | Spread of PIPs over 200 runs | Schäfer–Chopin 2013 (the SMC precedent) |
| | Posterior probability of the true model; time to hit the MAP model | Johnson–Rossell 2012; Shin 2018; Zhou 2022; Hans 2007; YWJ 2016 (Gelman–Rubin) |
| | PIP calibration | Guan–Stephens 2011; SuSiE line; Weissbrod 2020; Cui 2024 |
| | Credible-set coverage, size and purity | SuSiE line: Wang 2020; Zou 2022; McCreight 2025 |
| Estimation / prediction | $\ell_2$ (or $\ell_1$) error of $\hat\beta$ | Bhattacharya 2016; Ray–Szabó 2022; Fan–Lv 2008; Zhu 2020 |
| | Relative risk or relative test error | Hastie 2020; Bertsimas 2016 |
| | Out-of-sample MSE, $R^2$ or AUC | most real-data analyses |
| | CI coverage and length | Johndrow 2020; Bhattacharya 2016; Dezeure 2015; Javanmard–Montanari 2014 |
| Cost | Runtime, ESS/s, iterations per second | nearly all papers |

**What we already have that is uncommon:**
- reliability curves and Brier scores for PIPs (only the genomics papers calibrate PIPs);
- Hellinger distance to the posterior;
- evidence diagnostics.

**Gaps we must close:**
- TPR/FDR and exact recovery;
- PIP-MSE against a gold standard;
- relative time-standardised ESS;
- $\ell_2$ error and prediction error.

---

## 5. Large-$p$ designs ($p\ge10^4$)

**A. Synthetic $X$**

| Paper | $X$ | $n$ | $p$ | $s_0$ | Signal | Selection metrics? |
|---|---|---|---|---|---|---|
| **Hazimeh & Mazumder 2020** (L0Learn) | iid $N(0,1)$ | 200 | **$10^6$** | 20 | $\nu=10$, equal ones, equally spaced | yes (TP/FP, support recovery) |
| | AR $\rho=0.5$ / equicorrelated $\rho=0.3$ | 1000 | $5\times10^4$ / $10^5$ | 100 / 50 | $\nu=10$ / $\nu=100$ | yes |
| **Hazimeh, Mazumder & Saab 2022** (L0BnB) | equicorrelated $\rho=0.1$ | 1000 | $10^3$–**$10^6$** | 10 | $\nu=5$ | timing and optimality gap |
| Bertsimas & Van Parys 2020 | Toeplitz $\rho=0.1$ | up to $10^5$ | $2\times10^5$ | 10–30 | $\pm1$, SNR $\{3,7,20\}$ | accuracy and false-alarm rates |
| Bertsimas, Pauphilet & Van Parys 2020 | Toeplitz $\rho\in\{0.2,0.7\}$ | 500–3700 | $2\times10^4$ | 100 | $\pm1$, $\nu$ grid | TPR, FDR |
| Johndrow et al. 2020 (19-536) | iid / AR 0.9 | ≤5000 | $5\times10^4$ | 23 | $2^{(9-j)/4}$, $\sigma=2$ | no |
| Liang, Livingstone & Griffin 2022 | **YWJ/Griffin, AR 0.6** | 500, 1000 | **$5\times10^4$** | 10 | YWJ SNR $\{0.5,1,2,3\}$ | PIP-MSE |
| Biswas, Mackey & Meng 2022 | iid | 1000 | $5\times10^4$ | 10 | $\beta_j=2$, $\sigma=2$ | TPR, FDR |
| Shin, Bhattacharya & Johnson 2018 | equicorrelated / AR 0.5 / iid | 400 | $2\times10^4$ | 5 | $(0.5,\dots,1.5)$, random signs, $\sigma=1.5$ | PR curves |
| Fan & Lv 2008 | iid | 800 | $2\times10^4$ | 18 | $a=5\log n/\sqrt n$ | screening coverage |
| Wang & Leng 2016 | iid / equicorrelated / AR / factor | 200 | $10^4$ | 5 | $R^2\in\{0.5,0.9\}$ | screening coverage |
| Kim et al. 2024 (Mr.ASH) | iid / equicorrelated | 500 | $10^4$ | 20 | PVE 0.5 | prediction only |
| Friedman, Hastie & Tibshirani 2010 | equicorrelated | 100 | $5\times10^4$ ($10^5$ logistic) | dense | $\nu=3$ | timing only |
| **Song & Liang 2015** | equicorrelated $\rho=0.25$ on the first 2,000 columns, independent elsewhere | 100 | **$5\times10^5$** | 5 | $\beta=(0.2,\dots,0.6)$, $\sigma^2=0.25$ | yes (100 data sets) |
| Hans, Dobra & West 2007 | real 8,408 columns + iid padding | 41 | $2.5\times10^4$ | 4 | $\sigma^2=0.5$ | time to find $S_0$ |

**B. Real (or realistically simulated) genotype $X$ + synthetic $\beta$ (the dominant large-$p$ protocol)**

| Paper | $X$ source | $n$ | $p$ | $s_0$ | Signal |
|---|---|---|---|---|---|
| **Jankowiak 2023** | maize + iid padding | 2,267 | **$7.5\times10^5$** | 20 | $U([-1,-0.1]\cup[0.1,1])$, $\sigma=0.5$ |
| **Guan & Stephens 2011** | PARC chips | ≈980 | $3.17\times10^5$, $5.5\times10^5$ | 30 | PVE 0.01–0.5 |
| Zhou, Carbonetto & Stephens 2013 | height cohort / PARC / WTCCC | 3,925 | ≈$3$–$5.5\times10^5$ | 10–$10^4$ | PVE 0.2, 0.6 |
| Hoggart et al. 2008 | FREGENE simulated haplotypes | 2,000 | $4.8\times10^5$ | 10 | risk ratio 2 |
| Moser et al. 2015 | height cohort | 3,924 | 287,854 | 3,000 | $h^2\in\{0.2,0.5,0.8\}$ |
| Lloyd-Jones 2019 / Ge 2019 / Privé 2020 | UKB HapMap3 | $10^4$–$3\times10^5$ | ≈$0.8$–$1.1\times10^6$ | $10^2$–$3\times10^5$ | $h^2$ 0.1–0.8 (prediction) |
| Sesia et al. 2021 | UKB | ≈489k | 592,000 | 4,000 | heritability grid (knockoffs) |

**C. The gap.** Four designs have both $p\ge 5\times10^5$ and selection scoring:
- Hazimeh 2020 (Gaussian 1M): iid $X$, $n=200$.
- Song–Liang 2015: $p=5\times10^5$, $n=100$, with correlation confined to 2,000 columns.
- Jankowiak 2023 (padded maize): real $X$, $n=2267$.
- Sesia 2021 (KnockoffGWAS): real UKB $X$, $n\approx4.9\times10^5$, $p=592{,}000$ (power and FDP).

**No published design uses a correlated synthetic $X$ (AR or block) with $n\le10^3$ at $p=10^6$.** Our AR and block 1M cells fill exactly this slot.

---

## 6. Recommendations for our suite

**Current suite** (EXPERIMENT_PLAN):
- **Designs:** IND, AR 0.6 (primary), BLK (20 columns, $\rho=0.5$) and FAC (equicorrelated 0.3, contingent).
- **Signal:** $s_0=5$ with $\beta^*=a(1,-0.8,0.9,-0.7,0.6)$, $a\in\{1,0.6\}$, $\sigma=1$.
- **Sizes:** $n\in\{100,\dots,800\}$; rungs at $10^4$, $10^5$ and $10^6$.
- **Competitors:** lasso, MCP/SCAD, L0Learn, SuSiE.
- **Real data:** riboflavin.

### 6.1 Must include, to be standard

| # | Add | Exact spec | Why |
|---|---|---|---|
| **S1** | **YWJ/Griffin cell** | $x_i\sim N(0,\Sigma)$, $\Sigma_{jk}=0.6^{\lvert j-k\rvert}$; $n\in\{500,1000\}$; $p\in\{500,5000\}$; $s_0=10$ (first 10 coordinates); $\beta^*=\mathrm{SNR}\sqrt{\log p/n}\,(2,-3,2,2,-3,3,-2,3,-2,3)$; $\mathrm{SNR}\in\{0.5,1,2,3\}$; $\sigma=1$ | It is the sampler community's standard (8 papers). The Griffin/Liang/Zanella code is public, so we can run the competitors ourselves. Note that YWJ's original uses $e^{-\lvert j-k\rvert}$ ($\rho\approx0.37$); label our cell "YWJ/Griffin, $\rho=0.6$". |
| **S2** | **Hastie et al. grid** | AR(1) $\rho\in\{0,0.35,0.7\}$; $(n,p,s)\in\{(50,1000,5),(100,1000,10)\}$; beta-types 1 and 2 (3 optional); the 10-point $\nu$ grid from 0.05 to 6 | It is the frequentist standard, and it gives an SNR curve instead of two points. |
| **S3** | **Equicorrelated** | $\Sigma_{jk}=0.5$ (the standard), plus 0.8 (Dezeure, hard); $s_0\in\{5,10\}$ | Upgrades our contingent FAC arm (0.3) to the common setting. |
| **S4** | **Real $X$ + synthetic $\beta$ (riboflavin)** | Dezeure 2015 protocol: riboflavin $X$ ($n=71$; their $p=500$ top-variance columns, plus the full 4,088); $s_0\in\{3,15\}$; $\beta$ from $U(0,2)$, $U(0,4)$, $U(-2,2)$ or fixed $\{1,2,10\}$ at random positions; $\sigma=1$ | The standard semi-real design. We already ship riboflavin. |
| **S5** | **Real data used by the samplers** | PCR mouse (GSE3330, $n=60$, $p=22{,}575$); Schäfer–Chopin's Boston ($p=104$), concrete (79) and protein (88); Tecator (100) | These are where our closest prior art (Schäfer–Chopin 2013 SMC) and the ASI/PARNI papers report. A long-run gold standard is feasible for all of them. |
| **S6** | **Standard metrics** | TPR, FDR and exact recovery for the reported model $\hat S$ and the MPM; PIP-MSE against a gold standard; $r_{A,B}$ relative to add–delete–swap; $\ell_2$ error; out-of-sample prediction error; runtime | Lets us state results in the field's units. Keep our sup-PIP error, Brier/reliability, Hellinger and evidence metrics as extras. |
| **S7** | **Replicates** | ≥50 data sets per cell for selection rates (100 if cheap), with Monte Carlo standard errors; for efficiency, 1 data set × ≥50 independent runs | Matches the norms in §2. |
| **S8** | **Report SNR three ways** | For every cell: $\nu$, PVE, and $\beta_{\min}/(\sigma\sqrt{\log p/n})$ | Makes our cells comparable to all four conventions. |
| **S9** | **Competitors** | Add add–delete–swap MC3 (baseline), ASI (Griffin 2021), PARNI (Liang 2022) and wTGS (Zanella–Roberts 2019), all with public code, plus varbvs. Run the Schäfer–Chopin SMC if its scripts can be obtained. | These are the Bayesian baselines reviewers will expect. Our frequentist set (glmnet, ncvreg, L0Learn, SuSiE) is already standard. |

### 6.2 Extension to $p=10^6$

| # | Cell | Spec | Status in the literature |
|---|---|---|---|
| **L1** | **Hazimeh "Gaussian 1M", verbatim** | iid $N(0,1)$; $n=200$; $p=10^6$; $k=20$ equally spaced ones; $\nu=10$ ($\sigma^2=2$) | Published, with L0Learn as the authors' own competitor. Our 1M engine already runs $n=200$. **The highest-value single cell.** |
| **L2** | Hazimeh 2022 | equicorrelated $\rho=0.1$; $n=1000$; $p\in\{10^4,10^5,10^6\}$; $k=10$; $\nu=5$ | Published (timing only), so we add selection metrics. |
| **L3** | **YWJ scaled up** | S1 with $p\in\{5\times10^4,10^5,10^6\}$, $n\in\{500,1000\}$, $\mathrm{SNR}\in\{1,2\}$ | Liang 2022 stops at $5\times10^4$, so this continues the standard into new territory. |
| **L4** | Our AR 0.6 and BLK at 1M | as planned ($n=200$, $s_0=5$), but reported in S8 units | The open slot from §5C (correlated synthetic, $n\le10^3$). |
| **L5** | Real genotype $X$ + synthetic $\beta$ | **public sources only:** Atwell *Arabidopsis* ($n\approx199$, $p=216{,}130$); Bloom yeast ($n=1008$, $p=30{,}594$); optionally maize ($n=2267$, $p=98{,}385$) padded with iid columns to $10^6$, extending Jankowiak's padding, which stopped at $7.5\times10^5$ (first confirm the maize data can be downloaded). Use the Guan–Stephens protocol: $s_0\in\{10,30\}$, $b_j\sim N(0,1)$ at random positions, $\sigma^2$ set for PVE $\in\{0.1,0.3,0.5\}$. | The field's dominant large-$p$ protocol. Avoid UKB, WTCCC and GTEx: they are restricted, and our repo is public. |

### 6.3 What to do with the stopped AR-0.6 replicate block

Restart it as **S1 at $p=5000$** (≥20 data sets × SNR $\{0.5,1,2,3\}$, $n\in\{500,1000\}$). Then step up in $p$ (L3) and run L1.

Keep our $s_0=5$ strong and weak cells as a secondary family. They are not a standard, but they are well defined and already in the theory (our A7 results, Thms 1–4, quote $\beta_{\min}$). Report them in S8 units so readers can place them.

---

## 7. Gaps, caveats, paywalled papers

**Paywalled must-haves, fetched by the owner and read in full** (scout S5, owner-fetched copies on Owls, not committed):
- George & McCulloch (1993), *Variable selection via Gibbs sampling*, JASA 88(423):881–889, DOI 10.1080/01621459.1993.10476353. It has two small simulations: (n, p, s0) = (60, 5, 2) with iid $X$, and (120, 60, 45) with pairwise correlation ≈0.5. It also has three real data sets, all with $p\le15$.
- Ročková & George (2014), *EMVS*, JASA 109(506):828–846, DOI 10.1080/01621459.2013.869223. This is the journal version, replacing the thesis chapter read earlier. Simulations: AR(1) $\rho=0.6$, $n=100$, $p=1000$, $\beta=(3,2,1,0,\dots)$, $\sigma^2=3$; and a structured three-group example with equicorrelation 0.8 ($p=99$). Real data: the yeast motif set ($n=1568$, $p=8192$).

**Paywalled, but read in full from local copies on Owls** (scout S4): Clyde, Ghosh & Littman 2011 (10.1198/jcgs.2010.09049); Ročková & George 2018, *The spike-and-slab LASSO* (10.1080/01621459.2016.1260469), read from the author manuscript dated 7 August 2015; Song & Liang 2015 (10.1111/rssb.12095), with its supplement.

**Not covered:** Rossell & Telesca 2017; Nikooienejad, Wang & Johnson 2016; Bondell & Reich 2012; Lamnisos, Griffin & Steel 2013; Nott & Kohn 2005; Zanella 2020 (informed proposals); BGLR; BOLT-LMM. These are Bayesian-prior and sampler papers whose designs, from what we know of them, follow §2 patterns. They do not change the recommendations.

**Weaker evidence:**
- Wu 2009: the tables were garbled in text conversion, so its $(n,p)$ grid is incomplete.
- Titsias–Yau 2017: the simulation details live in a supplement we did not read.
- Scheetz, Atwell, Bloom and Valdar are data-source papers, not benchmarks.
- Bühlmann et al. 2014 was read from the author preprint.

---

## 8. Sources

Read levels: F = full text, A = abstract only. Fields: S = BVS sampler, P = BVS prior, F = frequentist penalised, B = best subset, K = knockoffs, Sc = screening, G = fine-mapping/GWAS, R = review/benchmark, O = other.

__SOURCES__
