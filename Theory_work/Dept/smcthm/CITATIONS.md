# SMC-THM · Citations for the independent checker

Three sources. For each: the full reference with DOI, an open full-text location, the version read, the location, the exact text, the sentence of ours that it backs, and what we do not claim it says. The texts were retrieved from the arXiv PDFs on 2026-12-01. Page numbers are those of the arXiv version; journal page numbers were not checked. Formulas are linearised from the typeset PDF. The DOIs were checked against Crossref on 2026-12-01. All three have an open full text on arXiv; none is PAYWALLED. **Status of all three: awaiting the checker.** Anything not confirmed is dropped or reworded.

## C1. Chatterjee and Diaconis (2018)

S. Chatterjee and P. Diaconis, "The sample size required in importance sampling", *The Annals of Applied Probability* 28(2), 1099–1135, 2018. DOI: 10.1214/17-AAP1326. Open full text: arXiv:1511.01437, https://arxiv.org/abs/1511.01437. Read: v3.

**Location.** Theorem 1.1, p. 3; notation on p. 1.

**Exact text.** Abstract (p. 1): "In this article it is shown that in a fairly general setting, a sample of size approximately exp(D(ν||µ)) is necessary and sufficient for accurate estimation by importance sampling, where D(ν||µ) is the Kullback–Leibler divergence of µ from ν."

Notation (p. 1): "Let µ and ν be two probability measures on a set X equipped with some sigma-algebra. Suppose that ν is absolutely continuous with respect to µ. Let ρ be the probability density of ν with respect to µ. Let X1, X2, . . . be a sequence of X-valued random variables with law µ." $I(f):=\int f\,d\nu$ and $I_n(f):=\frac1n\sum_{i=1}^nf(X_i)\rho(X_i)$.

Theorem 1.1 (p. 3): "Let Y be an X-valued random variable with law ν. Let L = D(ν||µ) be the Kullback–Leibler divergence of µ from ν, that is, L = D(ν||µ) = ∫ ρ(x) log ρ(x) dµ(x) = ∫ log ρ(y) dν(y) = E(log ρ(Y)). Let ‖f‖_{L²(ν)} := (E(f(Y)²))^{1/2}. If n = exp(L + t) for some t ≥ 0, then
E|I_n(f) − I(f)| ≤ ‖f‖_{L²(ν)} ( e^{−t/4} + 2 sqrt( P(log ρ(Y) > L + t/2) ) ).
Conversely, let 1 denote the function from X into R that is identically equal to 1. If n = exp(L − t) for some t ≥ 0, then for any δ ∈ (0, 1),
P(I_n(1) ≥ 1 − δ) ≤ e^{−t/2} + P(log ρ(Y) ≤ L − t/2) / (1 − δ)."

**Our sentences.** `DRAFT.md`, "Why this assumption": for importance sampling, the theorem bounds the error with $e^{L+t}$ draws and shows that the estimate of the normalising constant fails with $e^{L-t}$ draws, $L$ the Kullback–Leibler divergence between the target and the proposal. `PLAIN.md` (c) item 4 (from the abstract): for importance sampling the number of draws needed is about the exponential of that divergence.

**How it maps to our setting (our own step, not in the paper).** A run with a one-step grid is importance sampling with proposal $\mu=\pi_0$ and target $\nu=\Pi(\cdot\mid D_n)$; then $I_n(1)=\hat Z_r/Z$ with $n=N$. The bound $L\ge-\Pi(S_0\mid D_n)\log\pi_0(S_0)-\log2$ is our calculation.

**We do not claim** that the paper treats sequential samplers, several temperatures, or variable selection; nor that $e^{L}$ draws are needed without the concentration of $\log\rho(Y)$ that appears in the two bounds.

## C2. Marion, Mathews and Schmidler (2023)

J. Marion, J. Mathews and S. C. Schmidler, "Finite-sample complexity of sequential Monte Carlo estimators", *The Annals of Statistics* 51(3), 1357–1375, 2023. DOI: 10.1214/23-AOS2295. Open full text: arXiv:1803.09365, https://arxiv.org/abs/1803.09365. Read: v3.

**Location.** Algorithm, p. 3; assumptions AS1–AS2 and Theorem 1, pp. 5–6.

**Exact text.** Algorithm (p. 3): "(i) Assign each particle an importance sampling weight … (ii) Sample a new set of particles with replacement according to the weights (multinomial resampling) … (iii) Apply t steps of the kernel Ks to each re-sampled particle". Mixing time (p. 3): "τ(ε, ω) = min{t : sup_{ν∈P_ω(µ)} ‖νK^t − µ‖_TV ≤ ε}".

"AS1. Let sup w_s(x) ≤ W and z_{s−1}/z_s ≤ Z so that for s = 1, …, S: (q_s(x)/z_s)/(q_{s−1}(x)/z_{s−1}) ≤ W · Z". "AS2. Ks has limiting distribution µs with mixing time τs(ε, ω)."

Theorem 1 (pp. 5–6): "Assume AS1 and AS2. Fix ε > 0 and sample X_0^{1:N} independently from µ0. Let 1. N ≥ (1/2) log(128S) · max{9W²Z², 1/ε²}. 2. t ≥ max_s τ_s(1/(8NS), 2). Then for any f ∈ F with |f| ≤ 1: |f̂ − π(f)| ≤ ε with probability at least 3/4."

**Our sentence** (`DRAFT.md`, "Why this assumption"; `PLAIN.md` (c) item 4). A published finite-sample bound for samplers of this kind requires that the moves be run, at every temperature, for at least their mixing time.

**We do not claim** that this is the only such bound, that the paper says anything about one move per temperature, or that its conditions fail for our sampler. We say only that we have no bound on the mixing time of our moves.

## C3. Chopin (2004)

N. Chopin, "Central limit theorem for sequential Monte Carlo methods and its application to Bayesian inference", *The Annals of Statistics* 32(6), 2385–2411, 2004. DOI: 10.1214/009053604000000698. Open full text: arXiv:math/0508594, https://arxiv.org/abs/math/0508594. Read: v1 (IMS reprint; it "differs from the original in pagination").

**Location.** Theorem 1, pp. 7–8; algorithm, pp. 4–5; the remark on bounded weights, p. 8.

**Exact text.** Algorithm (pp. 4–5): "The structure of a particle filter can be decomposed into three basic iterative operations, that will be referred to hereafter as mutation, correction and selection steps." Weights: "w_t^(j,H) ∝ υ_t(θ_t^(j,H)) = π_t(θ_t^(j,H))/π̃_t(θ_t^(j,H))".

Theorem 1 (pp. 7–8): "If the selection step consists of multinomial resampling, and provided that the unit function θ_t ↦ 1 belongs to Φ_t^(1) for every t, then for any ϕ ∈ Φ_t^(d), E_πt(ϕ), V_t(ϕ) and V̂_t(ϕ) are finite quantities, and the following convergences in distribution hold as H → +∞: H^{1/2} { Σ_j w_t^(j,H) ϕ(θ_t^(j,H)) / Σ_j w_t^(j,H) − E_πt(ϕ) } →D N{0, V_t(ϕ)}, H^{1/2} { H^{−1} Σ_j ϕ(θ̂_t^(j,H)) − E_πt(ϕ) } →D N{0, V̂_t(ϕ)}."

On the condition (p. 8): "In practice this assumption will be fulfilled, for instance, whenever each weight function υ_t is bounded from above".

**Our sentence** (`DRAFT.md`, Remark 4.1). A central limit theorem for the inclusion estimates is classical for particle systems with multinomial resampling.

**How it maps to our setting (our own step, not in the paper, and not written out).** Our step "reweight, resample, move" is the paper's cycle "mutation, correction, selection" with the index shifted. On a finite model space the weights are bounded. The measured rounds are treated as one last mutation on the space of paths.

**We do not claim** a central limit theorem for the evidence estimate from this source, nor any statement at a finite number of particles. Nothing in Theorems 4 and 5 uses this citation.
