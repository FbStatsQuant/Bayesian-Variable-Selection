# CITE_VERIFY: T5U round 1, literature items of PROPOSAL.md §13

Role: citation verifier (Theory Dept protocol, credibility rule 1). Author of none of the items. Date of reading: 2026-12-05.
Each source below was read by me (Sonnet verifier), not by a helper. No Haiku helper was used (URLs were located by arXiv id).
No PDF is stored in the repo; only quotes (at most 3 sentences), page, number, match grade and version.
The owner's local library (`Papers/Core_bibliography`, etc.) holds none of the ten items (Song–Liang 2015 there is a different paper); nothing was read from it.
Quotes transcribe the typeset page; Greek and math symbols are rendered in plain Unicode. "Page" is the page of the arXiv PDF read (journal pagination is not available to me).
DOI check: all ten DOIs resolve (Crossref metadata) to the stated title, authors, journal, volume, issue and page range. No DOI error found. Two small notes: Song–Liang is dated 2022-10-14 online and sits in vol. 66(2), 2023; Vergé et al. is online 2013-11-05, print vol. 25(2), 2015. Both agree with the proposal's citations.

Our conditions (read from `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` lines 125–133 and PROPOSAL.md §3.1):
- **A7′(a):** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every $J$ outside $S_0$, $|J|\le j_0$, fixed $\varphi\in(0,1]$.
- **A7⁺(a):** the same floor for $|J|\le k_1=\max\{j_0,\min(p,k_{\rm fix})\}$, $k_{\rm fix}=\lceil(4s/\varphi^2)\log(4s^2D^2/\varphi^2)\rceil$. Sets contain $S_0$ (anchored), size fixed.
- **A7′(b):** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$, with $C_\beta>C_{\rm sel}(s,A)$ in the theorem.

## Summary

| # | Item | Supports | Verdict | Grade vs. ours (form / strength) |
|---|---|---|---|---|
| 1 | Zhang 2011, Thm 2.1, eq. (5) | SP-2(a); backing of A7⁺(a) | VERIFIED | form match; **stronger** (floor on all $s$-sparse supports, plus a $\rho_+$ ratio) |
| 2 | Yang–Wainwright–Jordan 2016, Assumption B, (8) | backing of A7⁺(a) and of the beta-min form | VERIFIED | floor: form match, **stronger** (all models up to $Ks^*$, plus an extra SI condition). Beta-min: same order, unspecified constant |
| 3 | Narisetty–He 2014, Condition 4.5 | context for A7⁺(a) | VERIFIED: not a match (Astra's reading confirmed) | **different** (min. nonzero eigenvalue, may shrink polynomially) |
| 4 | Song–Liang 2023, A1(3) | backing of A7⁺(a) | VERIFIED | form match; **stronger** (all models up to a diverging size $\bar p$, unstandardised Gram) |
| 5 | Bickel–Ritov–Tsybakov 2009, RE$(s,c_0)$ | SP-2(b) | VERIFIED | **different** (cone condition over all supports; positive but not a fixed floor; not anchored) |
| 6 | Belloni–Chernozhukov–Wang 2011, Thm 1 | SP-2(b) | VERIFIED with a correction to the constant "3" | $\bar c=(c+1)/(c-1)$, equals 3 only at $c=2$ |
| 7 | Fan–Lv 2008, Condition 4 ($\tau=0$) | SP-2(c) | VERIFIED for the form of Condition 4 only; the paper has **no theorem** for a residual screen | form match; the theorems around it need Conditions 1–3 |
| 8 | Fan–Song 2010, Cor. 1 and Thm 3 | remark of §8 | VERIFIED (statements exist as cited) | independence, not the Bayes-factor step; that step is ours |
| 9 | Vergé et al. 2015 | A-isl | NOT VERIFIED | the source has no end-of-run evidence-weighted pooling of independent islands |
| 10 | Clopper–Pearson 1934 | route V gates | UNREACHABLE | paywalled (Biometrika/JSTOR) |

---

## 1. Zhang (2011), OMP under RIP

Version read: arXiv:1005.2249v2 [cs.IT], 3 Jun 2011 (author manuscript). The journal version (IEEE Trans. Inform. Theory 57(9) 6215–6221) was not read; Crossref confirms the volume and pages. The proposal's "II.1 in the journal" numbering is not checked; in the manuscript the numbers are Theorem 2.1 and eq. (5), as the proposal says.

Page 2, eq. (4) (Definition 2.1 for the quadratic objective): "ρ₋(s)‖Δx‖₂² ≤ ‖AΔx‖₂² ≤ ρ₊(s)‖Δx‖₂²" holds for "∀Δx ∈ ℝᵈ such that ‖Δx‖₀ ≤ s".
Page 2, Theorem 2.1: "If there exists s such that s ≥ |F̄ ∪ F⁽⁰⁾| + 4|F̄ \ F⁽⁰⁾| (ρ₊(1)/ρ₋(s)) ln(20ρ₊(|F̄ \ F⁽⁰⁾|)/ρ₋(s)), then when k = k₀ = s − |F̄ ∪ F⁽⁰⁾|, we have Q(x⁽ᵏ⁾) ≤ Q(x̄) + 2.5ε_s(x̄)²/ρ₋(s) and ‖x⁽ᵏ⁾ − x̄‖₂ ≤ √6 ε_s(x̄)/ρ₋(s)."
Page 3, Corollary 2.1 ($F^{(0)}=\emptyset$): if ρ₊(k̄) ≤ 2ρ₋(31k̄) then $k_0=30\bar k$ steps give the same bounds with $s=31\bar k$.
Page 3 (Discussion): "…the result requires running the OMP algorithm for more than k̄ iterations, and hence doesn't recover the true support set of the ideal signal."

Match to ours:
- **Form:** match. A fixed lower sparse eigenvalue ρ₋(s) at a sparsity $s$ that is a constant multiple of the true size when $\rho_+/\rho_-$ is bounded. The window in (5) has the same shape as our $k_{\rm fix}$ ($4s\varphi^{-2}\log(\cdot)$).
- **Strength: stronger than A7⁺(a).** (4) holds for every $s$-sparse $\Delta x$, i.e. on all supports, not only supports containing $S_0$. It also needs the upper constants $\rho_+(1)$, $\rho_+(\bar k)$ (a ratio, not a number). Our floor is anchored at $S_0$. This confirms Astra's source check recorded in SP-2(a).
- **Gap for SP-2(a) (a derivation step that is ours, not in the source):** Theorem 2.1 gives an $\ell_2$ bound, not support inclusion. $S_0\subseteq F^{(k_0)}$ follows only if $\sqrt6\,\epsilon_s/\rho_-(s)<\min_{j\in S_0}|\beta_j|$ (since $\operatorname{supp}x^{(k)}\subseteq F^{(k)}$), with $\epsilon_s(\bar x)\le\sqrt s\,\|\nabla Q(\bar x)\|_\infty$ (Proposition 2.1, page 2). That is a beta-min step to add and check; the objective $Q=\|Ax-y\|_2^2$ is unnormalised, so the scales must be matched.
- The algorithm (Figure 1) is the fully corrective OMP with $j=\arg\max_i|\nabla Q(x^{(k-1)})_i|$, as SP-2(a) says; it differs from SP-1's forward least squares.

VERIFIED

## 2. Yang, Wainwright, Jordan (2016), computational complexity of Bayesian variable selection

Version read: arXiv:1505.07925v1 [math.ST], 29 May 2015 (preprint). The Annals version (44(6) 2497–2532) was not read, so the proposal's "p. 2506" and the numbering "(8)" are not checked against the journal. In the preprint the pages are 8–9.

Page 8, Assumption B: "The design matrix has been normalized so that ‖Xⱼ‖₂² = n for all j = 1,…,p; moreover, … there exist constants ν > 0 and L < ∞ such that" **Lower restricted eigenvalue (RE(s)):** "min_{|γ|≤s} λ_min((1/n) X_γᵀX_γ) ≥ ν" **and sparse projection condition (SI(s)):** "𝔼_Z[max_{|γ|≤s} max_{k∈[p]\γ} (1/√n)|⟨(I − Φ_γ)X_k, Z⟩|] ≤ ½√(Lν log p)".
Page 9, Theorem 1 uses "Assumption B with s = Ks*" (and Assumptions A, C, D(s*)). Condition (8): "C_β² ≥ c₀(L + L̃ + α + κ) σ₀² (log p)/n". Page 9 text: "The threshold condition (8) requires the set of influential covariates to have reasonably large magnitudes… We refer to it as the β_min-condition in the rest of the paper."

Match to ours:
- **Floor, form:** match (a fixed constant $\nu$ for the normalised Gram matrix, on a window that is a fixed multiple $K$ of the true size $s^*$).
- **Floor, strength: stronger than A7⁺(a).** The minimum is over all $\gamma$ with $|\gamma|\le s$ (all supports, not anchored at the true model). Assumption B also contains SI(s), a second condition with no counterpart in our A7⁺(a).
- **Beta-min (8):** same order as our A7′(b), $\sqrt{\log p/n}$. The constant $c_0$ is an unspecified universal constant that depends on $L,\tilde L,\alpha,\kappa$ (no explicit $C_{\rm sel}$); ours has the extra $\tfrac12\log n$ inside the root (unit-information prior), and $\varphi$ inside. So "same form, order matches, constants not comparable".
- Note: the source's own Assumption D and the prior hyperparameters enter the theorem; this item backs only the design floor and the order of the beta-min.

VERIFIED

## 3. Narisetty, He (2014), shrinking and diffusing priors

Version read: arXiv:1405.6545v1 [math.ST], 26 May 2014, typeset in the Annals format (Ann. Statist. 42(2), 789–817, DOI 10.1214/14-AOS1207 printed on page 1). Pages cited are those of the arXiv PDF.

Page 11, Condition 4.5 (Regularity of the design): "For some ν < δ, κ < (K − 1)δ/2, λᴹₙ ≺ ((nτ²₀ₙ)⁻¹ ∧ nτ²₁ₙ) and λᵐₙ(ν) ≳ ((n ∨ p²⁺²δₙ)/(nτ²₁ₙ) ∨ p⁻κₙ)."
Page 6 (definition): "mₙ(ν) = pₙ ∧ n/((2+ν) log pₙ) and λᵐₙ(ν) := inf_{|k|≤mₙ(ν)} φ#_min(X′ₖXₖ/n)", where φ#_min is the **minimum nonzero eigenvalue** (MNEV).
Page 16: "The condition is weaker than the assumption that the maximum and minimum nonzero eigenvalues of the Gram matrix are bounded away from infinity and zero, respectively."
Page 17: "…Condition 4.5, which only requires the minimum nonzero eigenvalues to be uniformly greater than p⁻κₙ. In particular, unlike the restricted isometry conditions which control the minimum eigenvalue, Condition 4.5 allows the minimum eigenvalue to be exactly zero to allow even perfect correlation among inactive (or active) covariates."

Match to ours: **different.** Condition 4.5 bounds the minimum *nonzero* eigenvalue from below by a quantity that can go to zero polynomially, and it is tied to the prior scales $\tau_{0n},\tau_{1n}$; it also needs an upper bound on the largest eigenvalue. It is not a fixed floor and not a floor on the (full-rank) correlation matrix, so it is **not a match** for A7⁺(a). The proposal's reading (§13 item 3 and §3.2) is confirmed.
Two extra facts that may help the authors. (i) Lemma 6.1 (page 16): for independent isotropic sub-Gaussian rows there is $\nu>0$ such that, with probability above $1-\exp(-w'n)$, $\inf_{|k|\le m_n(\nu)}\phi_{\min}(X_k'X_k/n)>0$; the paper calls this "stronger than Condition 4.5" (page 17). That is a random-design supply of a fixed positive floor on all sets up to $n/\log p$, but only "$>0$" is stated in the lemma, not a numeric constant. (ii) The paper's own identifiability condition 4.4 (page 11, $\Delta_n(K)>5\sigma^2|t|(1+\delta)\log(\sqrt n\vee p_n)$ for models of size $<K|t|$ not containing $t$) is an anchored signal-and-floor condition of the same flavour as A7′(a)+(b) (compare Remark 4, page 16: it holds if eigenvalues of submatrices of size $<(K+1)|t|$ exceed $c'\log(n\vee p_n)/n$). If the authors want a closer literature match for A7′, 4.4 is the better one to read as a combined floor and beta-min, not 4.5; I did not check it line by line against our constants.

VERIFIED (that it is context only, not a match)

## 4. Song, Liang (2023), nearly optimal Bayesian shrinkage

Version read: arXiv:1712.08964v2 [math.ST], 8 Oct 2022, in the Sci. China Math. template (header "Song, Q. et al. Sci China Math"; the arXiv copy still carries the placeholder DOI 10.1007/s11425-000-0000-0). Published: Sci. China Math. 66(2) 409–442, DOI 10.1007/s11425-020-1912-6 (Crossref confirms). Page numbers below are the arXiv PDF.

Page 4, A1(3): "There exist some integer p̄ (depending on n and pₙ) and a fixed constant λ₀ such that p̄ ≻ s and λ_min(X_ξᵀX_ξ) ≥ nλ₀ for any subset model |ξ| ≤ p̄."
Page 4, remark: "A1(3) has often been used in the literature to overcome the non-identifiability issue of β… In general, p̄ should be much smaller than n." A1(1) takes the columns in $[-1,1]^n$ (no standardisation to unit variance).
Appendix (the remark after Theorem A.6; page not recorded): "…in the proof of Theorem A.5, we need to bound the singular value of (XᵀX)⁻¹Xᵀ via condition A1(3)… in the proof of Theorem A.6, only matrix X(XᵀX)⁻¹Xᵀ gets involved… Thus condition A1(3) is redundant." So A1(3) is used for selection, not for prediction.

Match to ours:
- **Form:** match (a fixed constant floor on the Gram matrix over a window of sizes).
- **Strength: stronger than A7⁺(a).** All subsets up to size $\bar p$, with $\bar p\succ s$ (growing, not a fixed constant multiple of $s$), not anchored at the true model. It is stated for the unstandardised Gram matrix of bounded columns; ours is for the correlation matrix. The two agree up to the column scale, which the paper does not bound below; so the comparison is "same type, theirs stronger" and not an equivalence.

VERIFIED (as backing in the sense of a stronger fixed-floor condition used for selection consistency)

## 5. Bickel, Ritov, Tsybakov (2009), Lasso and Dantzig selector

Version read: arXiv:0801.1095v3 [math.ST], 9 Nov 2010 (Ann. Statist. 37(4) 1705–1732, DOI 10.1214/08-AOS620). Page numbers are the arXiv PDF; the proposal's "pp. 1710–1711" is not checked against the journal, but RE(s,c₀) sits in §3 of both.

Page 7, Assumption RE(s,c₀): "For some integer s such that 1 ≤ s ≤ M, and a positive number c₀ the following condition holds: κ(s,c₀) := min_{J₀⊆{1,…,M}, |J₀|≤s} min_{δ≠0, |δ_{J₀ᶜ}|₁≤c₀|δ_{J₀}|₁} |Xδ|₂/(√n|δ_{J₀}|₂) > 0."
Page 7: "Note that if Assumption RE(s,c₀) is satisfied with c₀ ≥ 1, then min{|Xδ|₂ : M(δ) ≤ 2s, δ ≠ 0} > 0. In words, the square submatrices of size ≤ 2s of the Gram matrix are necessarily positive definite."
Pages 8–9: Assumption 2, of the form φ_min(s+m) > c₀² (s/m) φ_max(m) (the exact exponents are garbled in my text extraction; I did not render that page), is a sufficient condition (Lemma 4.1(ii)). The Lasso theorem uses RE(s,3) (Theorem 7.2; the Dantzig theorem uses RE(s,1)).

Match to ours: **different.** RE is a cone condition over all $J_0$ with $|J_0|\le s$ (all supports); it gives only $\kappa>0$ (no numeric floor is fixed by the definition, though $\kappa$ is a constant in the asymptotics). It is implied by a sparse-eigenvalue floor on all sets of size $s+m$ together with a bounded $\phi_{\max}$ (Lemma 4.1(ii)); it is not implied by our anchored A7⁺(a) and does not imply it. For SP-2(b) this is what the proposal says: "a restricted eigenvalue condition RE(s,3)". Whether our designs satisfy RE through their population floors is a claim about our designs (a concentration step from the population to the sample Gram matrix is needed); I did not check it.

VERIFIED

## 6. Belloni, Chernozhukov, Wang (2011), square-root lasso

Version read: arXiv:1009.5689v5 [stat.ME], 18 Dec 2011 (Biometrika 98(4) 791–806, DOI 10.1093/biomet/asr043; the journal version was not read).

Page 5, eq. (15) (penalty options): "λ = cΛ_F(1 − α | X) … λ = cΛ(1 − α) = c n^{1/2} Φ⁻¹(1 − α/2p), which we call the exact, semi-exact, and asymptotic options". The exact option for normal errors is eq. (14). Lemma 1 (page 5): the exact option implements "λ ≥ cΛ" with probability at least $1-\alpha$.
Page 8, Theorem 1: "Consider the model described in (1)–(4). Let c > 1, c̄ = (c+1)/(c−1), and suppose that λ obeys the growth restriction λs^{1/2} ≤ nκ_c̄ρ, for some ρ < 1. If λ ≥ cΛ, then ‖β̂ − β₀‖_{2,n} ≤ A_nσ{E_n(ε²)}^{1/2}λs^{1/2}/n, A_n = 2(1+1/c)/(κ_c̄(1−ρ²))."
Page 7: κ_c̄ = min_{δ∈Δ_c̄} s^{1/2}‖δ‖_{2,n}/‖δ_T‖₁, with Δ_c̄ = {δ: ‖δ_{Tᶜ}‖₁ ≤ c̄‖δ_T‖₁}, $T$ the true support; and Condition RE: κ_c̄ ≥ κ and κ̃_c̄ ≥ κ for all large n.

Match to ours and one correction:
- The theorem needs the restricted eigenvalue with cone constant $\bar c=(c+1)/(c-1)$. "RE$(s,3)$" in the proposal corresponds to **$c=2$ only**; the authors recommend $c=1.1$ (page 5), for which $\bar c=21$. So SP-2(b) should say "RE$(s,\bar c)$ with $\bar c=(c+1)/(c-1)$ for the chosen penalty multiplier $c$", or fix $c=2$.
- The source's $\kappa_{\bar c}$ is taken over cone vectors for the fixed true support $T$ (not all $J_0$). By $\|\delta_T\|_1\le\sqrt s\|\delta_T\|_2$ (my own one-line check), BRT's RE$(s,\bar c)$ implies $\kappa_{\bar c}\ge\kappa(s,\bar c)$. So BRT's RE is the stronger of the two, and RE$(s,\bar c)$ suffices for the theorem.
- What Theorem 1 gives is a prediction-norm (and, via $\tilde\kappa_{\bar c}$, $\ell_2$) error bound, with the growth restriction $\lambda s^{1/2}\le n\kappa\rho$. A ranking guarantee for nested prefixes needs a beta-min larger than this error; that is the extra constant the proposal already says "certifies nothing at S1's multipliers". Not in the source.

VERIFIED (with the correction on the constant 3)

## 7. Fan, Lv (2008), SIS

Version read: arXiv:math/0612857v2 [math.ST], v2 text (J. R. Stat. Soc. B 70(5) 849–911, DOI 10.1111/j.1467-9868.2008.00674.x; journal not read).

Page 25, Condition 4: "There exist some τ ≥ 0 and c₄ > 0 such that λ_max(Σ) ≤ c₄nᵗ." Next lines: "This condition rules out the case of strong collinearity. The largest eigenvalue of the population covariance matrix Σ is allowed to diverge as n grows."
Page 24: "For simplicity, all the predictors X₁,…,X_p are assumed to be standardized to have mean 0 and standard deviation 1," so Σ is the population correlation matrix.
Page 25, Theorem 1: "Under Conditions 1–4, if 2κ + τ < 1 then there exists some θ < 1 − 2κ − τ such that when γ ∼ cn⁻θ with c > 0, we have … P(M_* ⊂ M_γ) = 1 − O(exp(−Cn^{1−2κ}/log n))." Condition 3 is "min |β_i| ≥ c₂/n^κ and min |cov(β_i⁻¹Y, X_i)| ≥ c₃", which "rules out the situation in which an important variable is marginally uncorrelated with Y, but jointly correlated with Y"; Condition 2 asks z spherically symmetric with Property C and Gaussian noise.
Conclusion of the paper: ISIS (the iterative residual version) "is proposed to enhance the finite sample performance"; it then asks "to what extent does ISIS relax the conditions for SIS to have the sure screening property?" and whether "the sure screening property holds for a greedy algorithm such as the stepwise addition or matching pursuit". Theorems 1–3 are for marginal correlation ranking and for ITRRS (a thresholded ridge screener), not for a residual screen.

Match to ours: **form match for the spectrum assumption.** With $\tau=0$, Condition 4 is $\lambda_{\max}(\operatorname{Corr}x)\le c_4$, which is the same as the proposal's $\Lambda$. **But** the sure-screening theorems that surround it need Conditions 1–3 (Gaussian-type design, marginal signal, $p>n$ regime), and no theorem in the paper covers a "branching residual screen". So Condition 4 supports the *form* of the spectrum assumption in SP-2(c) only; SP-2(c) as a theorem has **no support in this paper**. The proposal's wording "(Fan–Lv 2008, Condition 4)" is accurate for the spectrum; the authors should not cite the paper for the screen's guarantee. The proposal's checks (S1: $\Lambda\le4$; equicorrelated arm fails) concern our designs and were not checked here.

VERIFIED (for the Condition 4 form only)

## 8. Fan, Song (2010), SIS in GLMs

Version read: arXiv:0903.5255v5 [stat.ME], 13 Nov 2012, in the Annals format (Ann. Statist. 38(6) 3567–3604, DOI 10.1214/10-AOS798; pages below are the arXiv PDF). Used only for the remark in §8 (Candidate 3) on restricted designs.

Page 8, Corollary 1: "If the partial orthogonality condition holds, that is, {Xⱼ, j ∉ M⋆} is independent of {Xᵢ, i ∈ M⋆}, then βᴹⱼ = 0, for j ∉ M⋆." (βᴹⱼ is the population marginal regression coefficient.)
Page 8, Theorem 3: "If |cov(b′(Xᵀβ⋆), Xⱼ)| ≥ c₁n⁻κ for j ∈ M⋆ and a positive constant c₁ > 0, then there exists a positive constant c₂ such that min_{j∈M⋆}|βᴹⱼ| ≥ c₂n⁻κ, provided that b″(·) is bounded or [a tail condition]."

Match: the two statements exist as cited. They are population statements about the marginal GLM coefficient: with independence of nulls from actives, the null marginal coefficients are exactly zero; with detectable marginal covariance the active ones are of size $n^{-\kappa}$. In §8 the proposal uses them for "singleton blocks with actives independent of nulls and detectable marginal signals". The step from there to the sampler's marginal Bayes factor / start law ($o_0(S_0)\to0$) is **not in the source** (nothing there about Bayes factors); it is the authors' own, and the §8 sentence should be read that way. Note too that Fan–Song's partial orthogonality is *independence* (stronger than zero correlation); in the linear model uncorrelatedness would suffice, but that is not what the source states.

VERIFIED (statements as cited; the application is the authors')

## 9. Vergé, Dubarry, Del Moral, Moulines (2015), island particle model

Version read: arXiv:1306.3911v1 [math.PR], 17 Jun 2013 (Stat. Comput. 25(2) 243–260, DOI 10.1007/s11222-013-9429-x; journal not read). Pages are the arXiv PDF.

What the paper contains on pooling (what I found; the item asked for "evidence-weighted pooling of islands"):
- Page 12, Algorithm 1 (double bootstrap): islands interact at every step $p$; "Selection step between islands: Sample $I_p$ multinomially with probability proportional to $\big(\tfrac1{N_1}\sum_j g_p(X_p^{i,j})\big)_i$"; the final output is the equal-weight average $\tfrac1{N_1N_2}\sum_{i,j}f_n(X_n^{i,j})$. So island weights are the island's mean potential at each step, used for resampling, not for a final weighted average.
- §4.2 (Algorithm 3; Algorithm 2 is on page 22): selection between islands only when an island-level ESS falls below a threshold.
- Page 17–18, Theorem 6 and its text: for independent islands "define the estimator of η_n(f_n) … given by the empirical mean across islands", $\tilde\eta_n^{N_2}(f_n)=\tfrac1{N_2}\sum_i f_n(\tilde X_n^i)$, an **equal-weight** average. The paper's comparison (pages 5–6, 18) is bias versus variance of interacting versus independent islands.
- Theorem 1 (page 9): the island process has the right marginals; the unnormalised island estimator is unbiased for the Feynman–Kac measure.

Match to A-isl: **not found.** I find no result on pooling independent islands with weights $\hat Z_r$ at the end. The identity behind such pooling (the unnormalised estimator $\gamma_n^N(f)$ is unbiased, so $\sum_r\hat\gamma_r(f)/\sum_r\hat\gamma_r(1)$ is a ratio of unbiased estimates) is standard Feynman–Kac theory, and is the closest the source comes (its island-level selection weights multiply to the island evidence over time), but it is not stated in this paper as a pooling rule and the paper does not treat islands with different proposals. A-isl's bound in §6.4 is the authors' own derivation and rests on their Lemmas, not on this citation. Suggested wording: "island decomposition and island-level weights follow Vergé et al. (2015); the end-of-run evidence-weighted pooling of independent islands is derived here".

NOT VERIFIED: the source has no evidence-weighted pooling of independent islands; it uses equal-weight averages for independent islands and per-step island weights for interacting ones.

## 10. Clopper, Pearson (1934)

Full reference: C. J. Clopper and E. S. Pearson (1934), "The use of confidence or fiducial limits illustrated in the case of the binomial", *Biometrika* 26(4), 404–413. DOI 10.1093/biomet/26.4.404 (Crossref confirms title, volume, issue and pages; the DOI landing page returns HTTP 403 to automated access). No open copy found (publisher, JSTOR); not in the owner's library listing. I did not read it, so no quote, page or form-and-strength grade is recorded.

For reference only, not a source reading: the repo already uses the exact (Clopper–Pearson) one-sided bound $1-0.05^{1/n}$ for zero events in several records (for example `Old_Projects/New_BVS_Headquarters/03_results_and_conclusions.md:206`), which is the standard exact binomial interval; this does not replace a read of the paper.

UNREACHABLE

---

## Notes for the authors (corrections, none changing a theorem)

1. §13 item 6 / SP-2(b): replace "RE$(s,3)$" by RE$(s,\bar c)$, $\bar c=(c+1)/(c-1)$ (equal to 3 only for the penalty multiplier $c=2$).
2. SP-2(a): Zhang's theorem is an $\ell_2$ bound; support inclusion needs the extra beta-min step noted in item 1.
3. SP-2(c): Fan–Lv give no guarantee for a residual or iterative screen; cite them for the spectrum condition only.
4. A-isl: Vergé et al. do not contain end-of-run evidence-weighted pooling of independent islands (item 9).
5. Journal pagination ("p. 2506", "II.1", "pp. 1710–1711") was not checked; only the arXiv versions listed above were read.
