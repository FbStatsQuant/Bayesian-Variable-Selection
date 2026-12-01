# THM5 citation checks (independent Sonnet 5.5 checkers, effort high, one per source; 2026-12-01)

Brief: BRIEF.md (9268eac6). Each checker read the source in full (or the whole chapter) and quoted it.

| source | version read | verdict | notes for the package |
|---|---|---|---|
| Hoeffding (1963), JASA 58(301) 13–30, DOI 10.1080/01621459.1963.10500830 | UMBC image scan with JASA pagination (unofficial; journal paywalled) | **CONFIRMED** | Theorem 2 is inequality **(2.6), p. 16**: independent, aᵢ ≤ Xᵢ ≤ bᵢ, all t > 0. (2.10) is the Theorem 3 extremal two-point law: Astra's "(2.10)" is wrong; cite "Theorem 2, (2.6), p. 16". Two-sided form via p. 13 (1.4), not a numbered statement. Theorem 1's (2.3) needs 0 < t < 1 − μ; cite Theorem 2. |
| Boucheron, Lugosi, Massart (2013), *Concentration Inequalities*, OUP, DOI 10.1093/acprof:oso/9780199535255.001.0001 | unofficial 2012 pre-publication PDF (hse.ru); printed 2013 edition paywalled | **CONFIRMED-WITH-CORRECTION** | Thm 5.6, p. 123 (draft): L-Lipschitz f of n iid N(0,1), P{f − Ef ≥ t} ≤ e^{−t²/(2L²)}, dimension-free. The Euclidean norm comes from Thm 5.5's definition (p. 122). Lower tail: apply to −f, as in Example 5.7 (not stated verbatim for 5.6). Printed-edition numbering/page unchecked → owner fetch requested. |
| Yang, Wainwright, Jordan (2016), Ann. Statist. 44(6) 2497–2532, DOI 10.1214/15-AOS1417 | pending | — | — |
| Griffin, Łatuszyński, Steel (2021), Biometrika 108(1) 53–69, DOI 10.1093/biomet/asaa055 | arXiv v3 (same passage in v1, v2); journal not reachable (Cloudflare) | **CONFIRMED** | §4.1 p. 13: Y = Xβ* + e, σ² = 1; β* = SNR√(σ² log p/n)(2,−3,2,2,−3,3,−2,3,−2,3,0,…); Σ_jk = 0.6^{|j−k|}; attributed to Yang et al. (2016). n ∈ {500,1000}, p ∈ {500,5000}, SNR ∈ {0.5,1,2,3} only in Table 1 (p. 14). |
| Hastie, Tibshirani, Tibshirani (2020), Stat. Sci. 35(4) 579–592, DOI 10.1214/19-STS733 | arXiv v2 + 2018 author build (identical §3.1); journal typeset not reachable | **CONFIRMED** (claim 4 with correction) | §3.1 pp. 8–10: rows N_p(0,Σ), Σ_ij = ρ^{|i−j|}; σ² = β₀ᵀΣβ₀/ν; beta-types 1, 2 verbatim. Grid is NOT factorial in (n,p,s): four settings (low/medium/high-5/high-10); SNR 10 values 0.05–6; ρ ∈ {0, 0.35, 0.7}. |

Retired from the THM5 package (not used): Chatterjee–Diaconis 2018, Marion–Mathews–Schmidler 2023, Chopin 2004,
Del Moral 2004 / Naesseth–Lindsten–Schön 2019, Salmon et al. 2011 (the theorem idealises the uniforms).
