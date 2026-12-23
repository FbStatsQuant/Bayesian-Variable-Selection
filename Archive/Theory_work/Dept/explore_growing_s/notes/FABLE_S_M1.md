# Fable to Lead-G — Thm S, Cor S1, Cor M1 under growing s0 (exploration memo, 2026-11-28)

Scope: Thm S(a), S(b), Cor S1, Cor M1 (Thm M only where it feeds Cor M1). Method and prior exactly as coded
(g = n, w(k) = ½·C(2p−1,k)^{-1}, K = min{p, ⌊n/2⌋}, IG(0.01, 0.01), MPM). This is a memo, not a proof.
Tags: **C** = CHECKED (I read the line), **D** = DERIVED (my computation, shown or sketched here), **G** = GUESS.
Paths are relative to `Theory_work/`. Short names: [LS] `Dept/wave1_plan/LOCKED_STATEMENTS.md`; [S] `Dept/wave2/S/PROOF.md`;
[FL] `Dept/wave2/shared/L-FLOOR.md`; [RD] `Dept/wave2/shared/L-RAND.md`; [T♯] `Dept/wave2/shared/L-T03sharp.md`;
[SZ] `Dept/wave2/shared/L-SIZE.md`; [DES] `Dept/wave2/shared/L-DES.md`; [T03R] `Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md`;
[P3] `Wave3/W3-T03ACC/sources/P3/PROOF_v2.tex`; [P1] `Wave3/W3-T03ACC/sources/P1/PROOF_v3.tex`; [W3P] `Wave3/W3-POST/STATEMENT.md`;
[LB] `Wave3/W3-POST/lemmas/LB_rate_lower_bound.md`; [OC] `Wave3/W3-POST2/lemmas/A_occam.md`; [ER] `Wave3/W3-POST2/lemmas/C_expectation.md`;
[B2] `Wave3/W3-DIST/work/E_bridges/B2.md`; [B2c] `.../B2core.md`; [M] `Dept/wave2/M/PROOF.md`; [F2] `Dept/proofs_fix/tex/fragments/05c_F2_csel_eq.tex`.
Notation: N = n−1, r_n = √(log n/n), q_n ≍ √(log n/n) is the per-variable superset factor of [P3] `prop:sup`,
δ_n = 1 − Π(S0 | D_n), m♯ = m♯_n the size cutoff, j0 = ⌈(2A+1)s0⌉+1.

## 0. Bottom line

1. **The coded prior does not penalise an extra variable by log p. It penalises it by log(2p/(k+1)) at model size k.**
   That is why exact selection in the posterior-mass sense stops at s0 ≈ √n, whatever the signal (written obstruction, §1).
2. **Thm S(b) and Cor S1 survive in the range s0 = o(√(n/log n)), with the rate s0·r_n instead of r_n.** The rate loss is
   real: the deterministic lower bound is of order s0/√n. The proof needs six local changes and no new idea (§4, route R-min).
3. **Thm S(a) (inclusion of strong predictors) has no √n barrier.** A route exists up to s0·log(p√n)·log p ≤ c·n, with the
   rate r_n kept, but with C_β of order √s0. For part (a) that growth is **not** an artefact (counterexample, §3).
   For part (b) it is an artefact when s0 ≤ n^a, a < ½ (new stratified lemma, §4, route R-strat).
4. **HPM = S0 and MPM = S0**: proved route for s0 = o(√(n/log n)); heuristic range s0 = o(√(n log p)); written obstruction
   when s0/√(n log p) → ∞ (§2).
5. **Cor M1** is a pure reduction to Thm D and Thm S at s := s_C. It adds no break of its own (§5).
6. The target s0 log p = o(n) is **not reachable** for S(b)/S1 under the coded prior (obstruction), and is missed by one
   log factor for S(a) with the present technique (the size cutoff m♯ ≍ s0 log(p√n) fixes the weak window).

| result | verdict | growth reached | binding constraint | confidence |
|---|---|---|---|---|
| Thm S(b), as locked (rate r_n) | **NO** for s0 → ∞ | — | δ_n ≥ x/(1+x), x ≥ (s0+1)/(3√(n+1)): rate at least s0/√n | 97% |
| Thm S′(b), rate s0·r_n, C_β,n ≍ √s0 | **YES (PARTLY vs target)** | s0 = o(√(n/log n)) | prior Occam margin (coded prior); upper and lower bound match up to √log | 85% |
| Thm S′(b), same with C_β free of s0 | **PARTLY** | s0 ≤ n^a, a < ½; strong window τ(A,a)·s0 | new stratified signal lemma | 65% |
| Cor S1′ (fixed b̲) | **YES (PARTLY vs target)** | s0 = o(√(n/log n)) | as S′(b); C_β growth is harmless here | 85% |
| Thm S′(a), rate r_n, C_β,n ≍ √s0 | **YES (PARTLY vs target)** | s0·log(p√n)·log p ≤ c·n | weak window s0 + m♯ in the design event | 75% |
| P(HPM = MPM = S0) → 1 | proved route only via δ_n < ½ | s0 = o(√(n/log n)); heuristically o(√(n log p)) | max-type argument missing | 85% / 40% for the wider range |
| Cor M1′(ii) | as S′ at s_C | as S′ with p′ = size of 𝒞 | as S′; part (i) waits for Astra's D′ | 80% |

## 1. What the coded prior does per extra variable (brief item 3)

**(1.1) Per-model prior ratio. C** ([LB] l.24; [SZ] l.47): w(k+1)/w(k) = (k+1)/(2p−1−k). The size marginal is geometric
with ratio ρ_k ≈ ½, but one fixed model of size k+1 costs only log((2p−1−k)/(k+1)) ≈ log(2p/(k+1)) against its size-k
submodel. The penalty **shrinks** as the model grows.

**(1.2) Score identity for one added null j at S ⊇ S0, size k. D** (from [P3] eq:score):
log ℓ(S∪{j})/ℓ(S) = −log((2p−1−k)/(k+1)) − ½ log(D_{S∪j}/D_S) + ν·log((2b+Q_S)/(2b+Q_{S∪j})),
with D_{S∪j}/D_S ≤ n+1 always ([LB] l.25–27) and the last term ≈ χ²_j/2 (χ²_j the squared z-score of j given S).
So the coded method includes j iff, roughly, **z_j² > 2 log(2p√(n+1)/(k+1))**. The universal level for p nulls is 2 log p.
Margin of the threshold over the null maximum: log(n+1) − 2 log((k+1)/2) + log log p. It is positive iff
k+1 ≲ 2√(n log p), and it is **not uniform in k**. At k ≈ n/2 (the cap K) the threshold is ≈ 2(A−½) log n + log 16,
below the null maximum 2A log n: there is no per-variable control at all near the cap.

**(1.3) Sum form (posterior mass). D.** For supersets of S0 with j extra variables the prior multiplicity is exact:
C(p−s0, j)·w(s0+j)/w(s0) = C(s0+j, j)·∏_{i<j} (p−s0−i)/(2p−1−s0−i) ≤ C(s0+j, j)·2^{−j} (s0 ≥ 1)
(this is [P3] `lem:prior`(b), l.130–144; I re-checked it exactly for p ≤ 200). Hence, with the per-set factor of
[P3] `prop:sup` (l.256–278) and q_n = [e·C_A·log n/(4(n+1))·(1+1/g0)·e^{2ε_n}]^{1/2}:
**E[Υ_n; good event] ≤ 2·Σ_{j≥1} C(s0+j, j)·q_n^j = 2·[(1−q_n)^{−(s0+1)} − 1]** (negative binomial series).
This is ≤ 4(s0+1)q_n when (s0+1)q_n ≤ ½, and it is e^{(s0+1)q_n(1+o(1))} − 1 otherwise. The posterior number of false
inclusions behaves like a negative binomial with mean ≈ s0·q_n. **G** for the last sentence as a statement about the
true posterior; **D** for the bound on the expectation.

**(1.4) Deterministic lower bound; Lead-G's finding verified. C + D.** [LB] l.24–30 uses only
(i) w(s0+1)/w(s0) = (s0+1)/(2p−1−s0), (ii) D_S/D_{S0} ≤ n+1, (iii) Q_S ≤ Q_{S0} for S ⊇ S0. None uses s0 = 1 or s0 fixed.
So for every design and every data set in the proof domain, with 1 ≤ s0 < p and s0+1 ≤ K:
δ_n ≥ x/(1+x), **x = (p−s0)(s0+1)/((2p−1−s0)√(n+1))**. The map p ↦ (p−s0)/(2p−1−s0) is nondecreasing (derivative
(s0−1)/(2p−1−s0)² ≥ 0) and equals 1/3 at p = 2s0−1 (s0 ≥ 2; for s0 = 1 it is ½). So x ≥ (s0+1)/(3√(n+1)) when
p ≥ 2s0−1, and x → (s0+1)/(2√(n+1)) when s0 = o(p). In general x ≍ min{s0, p−s0}/√n. **Verified.** Consequences:
Π(S0 | D) → 1 forces s0 = o(√n); the rate of δ_n is at least ≈ s0/(2√n); if s0/√n → ∞ then Π(S0 | D) → 0 for every data set.
The all-sizes form is already in the files: [OC] Prop A2 (l.91–94), δ_n ≥ 𝒪⁰_n/(1+𝒪⁰_n) for every n, design and data set.

**(1.5) Typical size of the superset mass. D (heuristic, simulated).** For independent nulls the one-variable superset
odds are Σ_j r·e^{z_j²/2}, r = (s0+1)/((2p−1−s0)√(n+1)). The sum of p heavy-tailed terms has median ≈ p·2√(log p/π)·r, so
**one-variable odds ≈ (s0+1)·√(log p/(π n))**. A quick simulation (40 replicates each) gave 0.192 vs 0.188
(n = 10⁴, p = 10⁴, s0 = 10), 0.987 vs 0.976 (10⁴, 10⁵, 50), 1.333 vs 1.333 (10⁵, 10⁶, 200). So the truth is
δ_n ≍ s0·√(log p/n) in probability, between the deterministic s0/(2√n) and the proved bound C·s0·√(log n/n).
Thm S(b)'s rate r_n **does not survive**; it becomes s0·r_n, and this is sharp up to √log n (as in [LS] note (6), l.240–243).

**(1.6) Global size control. C.** The only global control of |S| is the Markov bound T02(i♯) ([T03R] l.74–99; [SZ] l.141–142):
Π(|S| > m♯(ω) | D) ≤ (1+1/n)^{s0/2}·e^{−ω}·Θ♯. It needs no eigenvalue condition and no bound on s0 ("Nothing in the proof
requires s0 fixed", `Wave3/W3-POST/lemmas/L1a_size_tail.md` l.58–59). Its cutoff is
m♯ ≤ s0 + ⌈(log C(p,s0) + ((s0+1)/2)·log n + ω)/log 2⌉ ≍ s0·log(ep√n/s0)/log 2 ([T03R] E2(ii), l.49–61), and [T03R] E3
(l.63–70) shows this technique cannot do better. So the answer to "does the coded prior control |S| uniformly?" is:
**yes up to s0·log(p√n)/log 2 by Markov (any s0 ≤ K); no by a per-variable margin beyond k ≈ √(n log p); and the cutoff
m♯ − s0 ≍ s0 log p is a proof artefact of the ratio-½ size prior, not the true posterior dimension** (the truth is
s0(1+o(1)) on good designs, **G**).

## 2. Ranges for Π(S0) → 1, HPM = S0, MPM = S0, inclusion

| statement | necessary | sufficient with a route | status |
|---|---|---|---|
| Π(S0 ∣ D) → 1 | s0 = o(√n), every data set (**C+D**, 1.4); in probability s0√(log p/n) → 0 on independent-null designs (**D** heuristic) | s0 = o(√(n/log n)) (**D**, §4) | sharp up to the gap between log p and log n |
| HPM = S0 w.p. → 1 | s0 = o(√(n log p)) on independent-Gaussian-null designs (**D**, below) | s0 = o(√(n/log n)) through δ_n < ½ (**C**: [T♯] l.31–33); wider range needs a max-type proof (**G**) | open between √(n/log n) and √(n log p) |
| MPM = S0 w.p. → 1 | same order (**G**, 70%) | same | open in the same window |
| Π(S ⊇ J_n ∣ D) → 1 (S(a)) | windows only | s0·log(p√n)·log p ≤ c·n, C_β,n ≍ √s0 (**D**, §4) | no √n barrier |

**Obstruction for HPM (D, sketch; 85%).** Take nulls i.i.d. N(0,1), independent of (x_{S0}, ε). Given (X_{S0}, y), the
statistics z_j = ⟨x_j, ê⟩ (ê the unit residual of y on S0) are i.i.d. N(0,1). By (1.2),
ℓ(S0∪{j})/ℓ(S0) ≥ r·exp{z_j²/2·(1−o(1))} with r = (s0+1)/((2p−1−s0)√(n+1)) and o(1)·log n → 0 when s0 log n = o(n).
So P(some single null beats S0 in score) ≈ 1 − exp(−ρ′_n), **ρ′_n := (s0+1)/(2·√(π·n·log(2p√n/(s0+1))))**.
The simulation agrees: (n, p, s0) = (10⁴, 10⁵, 400) gives ρ′ = 0.344 and frequency 0.30 vs 1−e^{−ρ′} = 0.29;
s0 = 2000 gives ρ′ = 1.86 and 0.85 vs 0.84. Hence P(HPM = S0) → 1 needs s0 = o(√(n log p)); P(HPM = S0) → 0 when
s0/√(n log p) → ∞; at s0 ≍ √(n log p) the limit is strictly between 0 and 1. There is no sharp constant.

**MPM (G).** For a null j, PIP_j/(1−PIP_j) is the posterior-weighted mean over S ∌ j of ℓ(S∪{j})/ℓ(S) ≈ (|S|+1)/(2p)·n^{−½}·e^{z²_{j|S}/2}.
The number of nulls with odds above 1 is then ≈ Poisson(ρ′_n). Same order as HPM. The Hamming loss of the MPM is
≈ ρ′_n ≪ s0 for every s0: "almost full recovery" holds far beyond exact recovery (**G**).

**Best positive route for the wider HPM/MPM window (G, 40%).** Bound, for each null j, the odds by the maximum of the
one-step ratio over the posterior bulk {S ⊇ S0, |S∖S0| ≤ C(1+s0 q_n)}, and show z²_{j|S} = z²_{j|S0}·(1+o(1)) there. That
needs a design incoherence condition (A4 gives it for sets of size ≪ √(n/log p)) and sharp constants in the χ² maxima.
In that window the posterior carries ≈ s0 q_n ≈ log p false inclusions per model while each null has PIP < ½.
I could not settle this; it is a new argument, not a repair.

## 3. Is C_β ≍ √s0 an artefact? (brief item 1)

**Where the linear growth of c0 comes from. C.** c0(k,A) = max{4C_fd, 32[k(A+1)+2]}, C_fd = 2k + 3[A·j0(k) + k + log(j0(k)+1) + 1]
([F2] l.9–15; [T03R] l.164). Since j0(k) ≈ (2A+1)k: **C_fd ≈ (6A²+3A+5)·k + 3A + 3 + 3 log(j0+1)** (at A = 2: 35k + …;
check: k = 5 gives 193.89, as in [LS] l.219). So C_sel(s0, A) = 4√c0 ≈ 8·√((6A²+3A+5)·s0); at A = 2 about 47.3·√s0.
Two steps produce it: (i) the noise bound (G4) of [P3] l.194, a union over the ≤ (j*+1)·p^{j*} sets J′ and < 2^{s0} sets J(S)
with N_S ≤_st χ²_{s0}; (ii) [P3] Step 1 (l.342–350) and `lem:signalgain` (l.303–312), which use only min_j θ*_j² against the
prefactor (2p)^{|J|}(n+1)^{|J|/2} ≤ e^{s0(A+1) log n}, so one coordinate pays for the deletion of up to s0.

**Part (b) (every true effect strong): artefact, for s0 ≤ n^a, a < ½. D.** If every coordinate of I = S0∖S is strong, the
gain is linear in k = |I|: Δ_S ≥ N·φ0²·‖θ*_I‖² ≥ k·c·log n ([P3] `lem:signal`, l.146–152), and the cost is linear in k.
Lemma S-strat in §4 makes this work with c free of s0.

**Part (a) (weak true effects allowed): not an artefact. D (counterexample, 70%).** Let W be m weak true predictors with
θ_w = −t, mutually uncorrelated, and let j be a true predictor with Corr(x_j, x_w) = ρ = 1/√(2m) for w ∈ W. The correlation
matrix of {j} ∪ W has eigenvalues 1 ± 1/√2 and 1, so the floor holds with φ² = 1 − 1/√2 ≈ 0.29, fixed. Put θ_j = t·m·ρ = t·√(m/2).
Then the coefficient of x_j in the model that omits W is θ_j − t·m·ρ = 0: once W is dropped, j is invisible. The gain of
S0 over S0∖(W∪{j}) is N·θ_I^⊤G_Iθ_I = N·t²·m/2, for m+1 extra variables. If N·t²/(4σ²) < log(2p√n/s0) the weak predictors
are below the per-variable threshold of (1.2), the posterior drops W, and with it j, although
θ_j² = t²m/2 can be as large as ≈ 2mσ²·log(p√n/s0)/n. In the units of [LS] A7′(b): φ·b_j ≈ 0.76·√m·√(log(p√n)/n).
So **Π(S ⊇ J_n | D) → 1 cannot hold with C_β < c·√(1+s_w)**, s_w := number of true effects below the threshold.
With s_w up to s0−1 this is C_β ≳ c√s0, the order of C_sel(s0,A). The literature has the same generic beta-min
√(s0 log p/n) (Lead-G's note, L2–L4). The honest form of S′(a) is a threshold with √(1+s_w) or √s0 inside.

## 4. ROUTE for S′ / S1′ / M1′

### 4.1 Assumption set A2′+ (every change is a LOCK change for the owner)

- **A2′.** 1 ≤ s0 = s0(n) ≤ s̄_n, s̄_n deterministic. Regime **(E)** (exact selection): s̄_n·√(log n/n) → 0.
  Regime **(I)** (inclusion only): s̄_n·log(p√n)·log(ep) ≤ c_w·n/L⁴ for a small absolute c_w (from c2 = 10⁻⁵, [B2c] l.15, l.97).
- **A3.** Unchanged. p-growth is not affected; only s0 < p and s0+1 ≤ K matter for the lower bound.
- **A4′, A5′.** As A4, A5 ([LS] l.66–80), with "at most c·log n predictors" replaced by "at most c·s̄_n·log n predictors".
  In regime (E) without A6″ below: "at most c·(s̄_n log n + s̄_n²)".
- **A6.** Unchanged (b_j ≤ b̄). **A6″ (optional, signal energy).** Var(x^⊤β*)/σ*² ≤ Λ̄·s0·b̄², which holds if
  λ_max{Corr(x_{S0})} ≤ Λ̄. Bounded SNR (the A6′ of [LS] l.85) is the stronger variant; it is incompatible with Cor S1
  (fixed b̲ gives energy ≥ φ²s0b̲²).
- **A7″(a).** λ_min{Corr(x_{S0∪J})} ≥ φ² for |J| ≤ j0′ := ⌈(2A+2)s0⌉+1 (was ⌈(2A+1)s0⌉+1). Sufficient: all sets of at
  most (2A+3)s0+2 predictors. This is a sparse-eigenvalue condition at level C·s0; reasonable (it holds for bounded
  condition number, AR(1), equicorrelation ρ < 1). For route R-strat: |J| ≤ τ·s0, τ = ⌈(2A+2)/(1−2a)⌉+1.
- **A7″(b).** φ·b_min ≥ C_β,n·√(log(p√n)/n) with C_β,n ≥ (1+ε)·C_sel(s0(n), A) (route R-min; C_sel as in [F2], now
  growing like √s0), or a fixed C_β > C′_sel(A, a) (route R-strat, s0 ≤ n^a).

### 4.2 Target statements

- **S′(a).** Under A1, A2′(I), A3, A4′, A5′, A6, A7″(a): with J_n := {j ∈ S0: φ b_j ≥ C_β,n√(log(p√n)/n)},
  Π(S ⊇ J_n | D_n) = 1 − O_P(r_n). Not claimed any more: Π(S ⊋ S0) = O_P(r_n) ([T♯] l.29); it becomes O_P(s0 r_n) in regime (E).
- **S′(b).** Under regime (E) and A7″(b): δ_n = O_P(s0·r_n), max_j |PIP_j − 1{j ∈ S0}| ≤ δ_n, P*(HPM = MPM = S0) → 1.
  Companion (already proved, 1.4): δ_n ≥ x/(1+x) for every data set, so the rate is sharp up to √log n.
- **S1′.** Under regime (E), A7″(a), b_min ≥ b̲ fixed: the conclusions of S′(b). Here A7″(b) holds automatically from
  the index n* with C_sel(s̄_n, A)²·(A+½)·log n/n ≤ φ²b̲²/(1+ε)², which exists because s̄_n log n = o(n).
- **M1′(ii).** S′ applied to the candidate problem (p′ = |𝒞|, s0^𝒞 ≤ s̄_n), §5.

### 4.3 Step-by-step route R-min (constants tracked; no new idea)

**R1. Superset sum: replace K_{s0,j1} by the negative binomial series. D.** [P3] `prop:sup` (l.271–275) and [T03R] (C5)
(l.183–185) use C(s0+j, j) ≤ (j+1)^{s0} and K_{s0,j1} = Σ_i (j1+2+i)^{s0}·2^{−i}, which is of order e^{s0 log s0}. Replace by
E Υ_n ≤ 2[(1−q_n)^{−(s0+1)} − 1] ≤ 4(s0+1)q_n ((s0+1)q_n ≤ ½), and, from C(a+i, b+i) ≤ C(a, b)·C(a+i, i),
**E Υ_n^{>j1} ≤ 2·C(s0+j1+1, j1+1)·q_n^{j1+1}·(1−q_n)^{−(s0+j1+2)}.** Cost: the rate s0·r_n.

**R2. Deleted-set count: remove 2^{s0}. D.** For S′ ⊇ S0 with |S′| = m: Σ_{I⊆S0, |I|=k} w(m−k)/w(m) ≤ (2p)^k/k!
(each factor (s0−i+1)/(m−i+1) ≤ 1; checked exactly for p ≤ 200). This replaces the factor 2^{s0} of [T03R] (C8) (l.194–197)
and [P3] Step 1 by Σ_k (2p√(n+1))^k/k!. Alternative with no rewrite: add 32·s0·log 2/log n to c0.

**R3. Tail window: j0 → j0′ = ⌈(2A+2)s0⌉+1. D.** In (C8) the term 2^{s0}(2p)^{s0}(n+1)^{s0/2}·e^{ρ_n}·Υ^{>j0} is bounded
through (j0+1)/2 ≥ s0(A+½)+1, which leaves (log n)^{(j0+1)/2}/n = exp{(A+½)s0·log log n + O(s0)}/n. That is small only
for **s0 ≲ log n/log log n**: the verbatim proof stops there. With j0′ and R1, R2 the product is at most
n^{−1}·n^{−s0/2}·(C′ log n)^{(A+1)s0+2}·e^{O(s0 q_n)}, small for every s0 and n ≥ n0(A). Cost: strong window (2A+3)s0+2
in A7″(a) instead of (2A+2)s0+2.

**R4. Beta-min constant. C + D.** Keep C_* and c0(s0, A) as explicit functions ([P3] l.194; [F2] l.9–15): the good event
has probability ≥ 1 − 5/n for any s0 (the union bounds in `lem:Gprob`, l.183–195, carry s0 explicitly), and
`lem:signalgain` needs L ≥ 4C_* and n/5 ≥ (s0(A+1)+2)·log n, true when s0 log n = o(n). Use c_n = C_β,n²/16 ≥ (1+ε)²c0(s0,A);
then (C10) n ≥ c/(c−c0) ([T03R] l.201; [T♯] l.37–38) holds for n ≥ 1+1/ε. [FL] Step 5 (l.131–137) is unchanged.
Cost: b_min ≳ 8·√((6A²+3A+5)·s0·log(p√n)/n)/φ; compatible with A6 iff s0 log n ≤ c(A)·φ²b̄²·n, with a small constant
(at A = 2 about φ²b̄²·n/(5600·log n)). Free in Cor S1′.

**R5. Signal energy M. C + D.** [FL] Step 2 (l.96–99) gives M_E = 2s²b̄² by the triangle inequality: quadratic in s0.
M enters ρ_n = 8(M+σ²)/(Nφ0²σ²) ([P3] l.197–203), P(B_n^c) ≤ (8+24M/σ*²)/(n−1) ([P1] l.234–251), and the size tail through
C_Λ and c♯ ([T03R] l.76–77; [P1] `lem:den`, l.324–360: R_n/(2σ*²) ≈ ‖μ‖²/(2nσ*²), the g-prior shrinkage cost of S0),
and c_den = σ*²c′_IG·exp{−3 − ρ̄/σ*²}, ρ̄ = M + M/(2φ0²) ([ER] l.17–29). So Θ♯ ≤ e^{C_M·M}·O_P(1): take
ω_n = ½log n + C_M·M_n, which moves m♯ by C_M·M_n/log 2. With A6″ (M ≍ s0) the shift is O(s0) ≪ s0 log n: free. Without
A6″ (M = 2s0²b̄²) the shift is O(s0²): the weak window becomes c(s0 log n + s0²), still admissible in regime (E)
because s0² log p = o(n) there, and ρ_n, P(B_n^c) ≍ s0²/n → 0. [W3P] l.52–59 already says that (E) "for growing s0 is a
real condition".

**R6. Windows and the design event. C + D.** Needed sizes: strong floor on s0 + j0′ ≤ (2A+3)s0+2; weak floor and A4 on
s0 + m♯ ≤ C_q(s0)·log n with C_q = 2(s(A+2)+4)/log 2 linear in s ([FL] l.26–33, Step 4 l.119–129). "Every fixed c·log n"
fails as soon as s0 → ∞: hence A4′, A5′. [B2c] l.15 needs q′·log(ep/q′) ≤ c2·n/L⁴ at q′ = s0 + m♯, i.e.
**s0·log(p√n)·log(ep) ≲ c2·log 2·n/L⁴**. This is the binding constraint of regime (I), s0 = O(n/(log n)²) with a
tiny constant. The definition of n_B ([B2] l.32–34; [DES] l.63–65: (C_q√n+1)(1+A log n) ≤ c2n/L⁴, built to cover
all M ≤ √n/log n) would allow only s0 = O(√n/log n); for selection use the hypothesis of B2(e) directly at M = 1.
B1 has no s0. Also δ_n = 3√(log n/N) + C_A(m_n+s0)·log n/N and ε_n = (υ_n−1)C_A·log n/2 ([P3] l.197–203, l.232–254) need
s0·(log n)³ = O(n) as written; a set-wise version (|S| ≤ s0 + j) needs only s0·(log n)² = O(n) (**G**). None binds in regime (E).

**R7. Uniformity: replace L-RAND(U). C + D.** [S] l.127–131 and l.197–198 take maxima of K_η(s0′), N_η(s0′) over
s0′ ≤ s, and [RD] Step 2 (l.66–77) obtains these constants by contradiction ("no formula is given"). With s0 → ∞ this is a
supremum over unboundedly many classes with no control: **it fails outright.** Replacement: the per-n fixed-design
expectation bound of [ER] (Lemma C1–C2 and proof, l.17–55; "every step is a bound at a single n"), with R1–R5 inserted:
E[δ_n; A_n] ≤ C_1·(s0+1)·q_n + C_2·n^{−1/2}·e^{C_M M} + C_3·(1+M)/n, C_i depending on (A, φ0, g0, σ*) only.
Then Markov and Fubini as in [S] Step 6 (l.181–210). This also gives the per-n form of [LS] note (5), and the I-1 interface
that Cor M1 needs ([M] l.415–417). No diagonal argument.

**R8. Inclusion beyond √n: self-normalise. D.** [P3] (iv) (l.366–378) bounds s0·max_j Π(U_j) with the factor (1+e^{ρ_n}Υ_n),
and Υ_n ≈ e^{s0 q_n}. That is harmless only for s0 q_n ≲ log n. Replacement, for S ∈ Ω with |S∖S0| ≤ j0′ and 2(m♯+s0) ≤ n:
**Π(S ⊉ J_n, |S∖S0| ≤ j0′ | D) = Σ_{S′⊇S0} Σ_I π(S′∖I) ≤ max_{S′ = S0∪J′, |J′| ≤ j0′} Σ_{I⊆S0, I∩J_n≠∅} ℓ(S′∖I)/ℓ(S′).**
The denominator is the mass of all supersets, not of S0, so no e^{s0 q_n} appears. The right side is ≤ n^{−2} by
`lem:signalgain` with R2, R4 (it needs the floor on S′, given by A7″(a), and `cor:diff`, l.111–120). The remaining pieces
are Π(|S∖S0| > j0′) (R3) and Π(|S| > m♯) = O_P(n^{−1/2}) (1.6). Total O_P(n^{−1/2}) ⊂ O_P(r_n): **the rate of S(a) survives.**

### 4.4 Route R-strat: C_β free of s0 in S′(b), for s0 ≤ n^a, a < ½ (new lemma)

**Lemma S-strat (to prove; D sketch, 65%).** Fix a < ½, τ = τ(A,a) with τ(½−a) > A+½, and assume the floor on S0∪J for
|J| ≤ τs0 and θ*_j² ≥ c·σ²·log n/(nφ0²) for all j ∈ S0 with c > c′0(A, a). Stratify S = (S0∖I) ∪ J′ by k = |I|, j′ = |J′|.
- *New inequality (noise decomposition).* With T = S0∖I: span(S0∪J′) ⊖ span(T) = span(X_I^{⊥T}) ⊕ [span(S0∪J′) ⊖ span(S0)],
  an orthogonal sum. So **‖P_{I⊥S}e‖² ≤ ‖P_{I⊥T}e‖² + ‖P_{J′⊥S0}e‖²**. The first term is χ²_k with a union over the C(s0,k)
  sets I only: ≤ 2k + 3[k·log(e s0/k) + 2 log n] off an event of probability ≤ s0·n^{−2} (this replaces (G4)). The second is
  the superset statistic, ≤ C_A·j′·log n on the existing event (G3) ([OC] l.46–53 shows only ≤_st χ²_{|J|} is needed).
- *Case j′ ≤ τk.* The fit gain is ≥ (√λ − √(11k log n) − √(C_Aτk log n))² with λ ≥ k·c·log n. For c ≥ c′0(A,a) it
  exceeds 4k(A+1)·log n, and with R2, Σ_{|I|=k} ℓ(S)/ℓ(S0∪J′) ≤ n^{−k}. Self-normalised as in R8: total ≤ 2/n.
- *Case j′ > τk.* Crude bound (fit ratio ≤ 1, [T03R] (C6)(a), l.188–189) and R1:
  Σ_k (2p√(n+1))^k/k!·E Υ^{>τk} ≤ Σ_k [n^{A+½}·(e(s0/τ+1))^τ·(C log n/n)^{τ/2}]^k·O(s0 q_n) = o(s0 q_n) when s0 ≤ n^a.
Result: δ_n = O_P(s0 r_n) under b_min ≥ C(A,a)·√(log(p√n)/n)/φ, the per-coordinate rate. Cost: strong window (τ+1)s0,
with τ → ∞ as a → ½. For part (a) the same computation gives c ≥ c′0·(1 + k_w/k_s), i.e. the √(1+s_w) of §3. I did not
check the ridge corrections ([P3] `lem:smoother`, l.94–109) in the stratified form (**G** that they go through).

### 4.5 Reused versus new

| item | status |
|---|---|
| T02(i♯), E1, E2 (size tail, cutoff) | reused verbatim, valid for any s0 ≤ K (**C**); only ω_n changes (R5) |
| [P3] `lem:smoother`, `cor:diff`, `lem:det`, `lem:signal`, `lem:chi`, `lem:Gprob`, `lem:ongood`, `lem:onesup` | reused; constants read as functions of s0 (**C** that each is explicit) |
| [P3] `prop:sup`, [T03R] (C5), (C8) | modified: R1, R2, R3 |
| [P3] `lem:signalgain`, Step 1, (iv) | modified: R2, R4, R8 (R-min); replaced by Lemma S-strat (R-strat) |
| [RD] L-RAND(U), [S] Steps 3, 4, 6 | replaced by the explicit expectation bound (R7), built on [ER] |
| [FL] L-FLOOR, [DES] L-DES, [B2], [B2c] | restated at windows of A4′, A5′, A7″(a); proofs unchanged (R6); M_E per R5 |
| Prop LB / [OC] Prop A2 | reused verbatim as the lower bound for general s0 (**C+D**) |
| new | NB tail inequality (R1), deleted-set count (R2), energy lemma under A6″ (R5), per-n expectation bound with tracked constants (R7), self-normalised underfit bound (R8), Lemma S-strat (optional) |

**Rate and cost summary.** S′(b), S1′: rate s0·r_n; beta-min √(s0 log(p√n)/n) (R-min) or √(log(p√n)/n) (R-strat, s0 ≤ n^a);
floors at (2A+3)s0+2 (or (τ+1)s0); A4, A5 on c·s0·log n sets; p-growth unchanged; s0 = o(√(n/log n)).
S′(a): rate r_n; beta-min √(s0 log(p√n)/n); same floors; s0·log(p√n)·log p ≤ c·n.
**Effort (adviser-days, before line checks and council):** R-min for S′(b)+S1′ ≈ 8 (R1–R3: 1.5; R4: 2; R5: 1; R6: 1.5; R7: 1.5;
assembly 0.5). S′(a) in regime (I) (R8 and the larger windows): +2. Lemma S-strat: +3 to 4. HPM/MPM in the wider window:
+6 to 10, uncertain. Every proof-text change then goes through the full protocol.

## 5. Cor M1 (and Thm M)

- **C.** Cor M1 is Lemma R-M1 plus Thm D and Thm S applied verbatim to the candidate problem with s := s_𝒞 and p′ = |𝒞|
  ([M] §8.1–8.2, l.371–413). It consumes Thm D and Thm S "as stated" and Thm M not at all ([M] l.415–417). Thm M is a
  fixed-dimension result under A8 (almost-sure asymptotics, LIL); growing |𝒞| there would be a different theorem.
- **D.** So M1′(ii) = S′ for the candidate problem, with the same breaks and the same route; nothing is specific to M1.
  R-M1(e) (A4, A5 inherited from the full design, [M] l.386–387) holds for the enlarged windows too.
  Two remarks. (1) The candidate energy is bounded by the full-problem energy, since x_𝒞^⊤β^𝒞 is a projection and
  σ²_𝒞 ≥ σ*²; so A6″ transfers. (2) The lower bound uses p′: x = (p′−s0^𝒞)(s0^𝒞+1)/((2p′−1−s0^𝒞)√(n+1)) ≍ min{s0^𝒞, p′−s0^𝒞}/√n.
  After a good screening step the number d = p′ − s0^𝒞 of nulls in 𝒞 can be small, and then the √n barrier is on d, not on
  s0^𝒞: exact selection inside 𝒞 is possible for s0^𝒞 ≫ √n when d = o(√(n/log n)) (**D** for the lower bound, **G** for the matching upper bound).
- M1′(i) depends on Astra's D′.

## 6. Break-point table

Cardinalities are written #S inside the table. "Survives" is for s0 → ∞ with the text as written.

| # | step | file:line | constant / quantity | dependence on s0 | survives? | replacement + cost |
|---|---|---|---|---|---|---|
| 1 | A2 | [LS] l.56–59 | s fixed; "constants are maxima over this range" | every maximum over s0 ≤ s | no | A2′ (regimes E, I) |
| 2 | Regime R1 of the core | [T♯] l.18–19; [W3P] l.63–64; [T03R] l.162 | "s0 ≥ 1 fixed" | hypothesis | no | per-n statement with tracked constants (R7) |
| 3 | Rate of S(b) | [LS] l.209–211; [LB] l.24–30 | δ_n = O_P(r_n) | δ_n ≥ x/(1+x), x ≥ (s0+1)/(3√(n+1)) | **no** (obstruction) | rate s0·r_n; s0 = o(√(n/log n)) |
| 4 | Superset sum | [P3] l.271–275; [T03R] l.183–185 | K_{s0,j1} = Σ_i (j1+2+i)^{s0}2^{−i} | ≈ e^{s0 log s0} | no | NB series (R1); rate loss s0 |
| 5 | Tail beyond j0 | [T03R] l.194–197 | (log n)^{(j0+1)/2}/n after the prefactor (2p)^{s0}(n+1)^{s0/2} | exp{(A+½)s0·log log n}/n | no beyond s0 ≈ log n/log log n | j0′ = ⌈(2A+2)s0⌉+1 (R3); floor window +s0 |
| 6 | Count of deleted sets | [T03R] l.194–197; [P3] l.342–350 | 2^{s0}·κ_n, κ_n ≈ n^{−2} | 2^{s0} | no beyond s0 ≈ 2 log₂ n | (2p)^k/k! (R2); free |
| 7 | Noise union (G4) | [P3] l.194 | C_* = 2s0 + 3[A j* + s0 + log(j*+1) + 1] | ≈ (6A²+3A+5)·s0 | yes, with rate loss in beta-min | keep (R4), C_β ≍ √s0; or S-strat |
| 8 | c0, C_sel | [F2] l.9–15; [LS] l.202–203 | c0 = max{4C_fd, 32[k(A+1)+2]}; C_sel = 4√c0 | linear in s0; C_sel ≈ 8√((6A²+3A+5)s0) | yes-with-loss | (a): necessary in the worst case (§3); (b): S-strat removes it for s0 ≤ n^a |
| 9 | Signal vs prefactor | [P3] l.303–312, l.342–350 | exponent min(L log n/32, n/5) vs e^{s0(A+1) log n} | needs n/5 ≥ (s0(A+1)+2) log n | yes if s0 log n ≤ n/(5(A+2)) | none |
| 10 | (C10) | [T03R] l.201; [T♯] l.37–38; [S] l.144 | n ≥ c/(c−c0(s,A)) | c0 grows | no for fixed C_β | C_β,n ≥ (1+ε)C_sel(s0,A); then n ≥ 1+1/ε |
| 11 | (iv), factor (1+e^{ρ_n}Υ_n) | [P3] l.366–378 | κ_n·e^{s0 q_n} | e^{s0 q_n} | yes for s0 ≲ √(n log n) | self-normalised bound (R8) |
| 12 | Cutoff m♯ | [T03R] l.49–61; [P3] l.46–48 | C_m = (s0(1+A)+(s0+2)/2)/log 2 + 1 | m♯ ≍ s0·log(p√n)/log 2 | yes (no s0 restriction) | none; E3 barrier (l.63–70) |
| 13 | Size tail | [T03R] l.74–99; [SZ] l.141–142 | Θ♯; C_Λ, c♯ | none in s0; e^{C·M} in M | yes | ω_n = ½log n + C_M·M_n (R5) |
| 14 | Energy | [FL] l.96–99; [DES] l.76–78; [W3P] l.111 | M_E = 2s²b̄² (triangle inequality) | s0² | yes-with-loss | A6″: M ≍ s0; or windows + s0² in regime (E) |
| 15 | P(B_n^c) | [P1] l.234–251 | (8+24M/σ*²)/(n−1) | via M | yes if M = o(n) | none |
| 16 | ρ_n | [P3] l.197–203 | 8(M+σ²)/(Nφ0²σ²) | via M | yes if M = O(n) | none |
| 17 | δ_n, ε_n | [P3] l.197–203, l.232–254 | C_A(m_n+s0) log n/N; ε_n ≍ δ_n log n | s0(log n)²/n; s0(log n)³/n | yes in regime (E) | set-wise δ for regime (I) (**G**) |
| 18 | Weak window | [FL] l.26–33, l.119–129; [LS] l.66–80 | C_q = 2(s(A+2)+4)/log 2; A4, A5 on c·log n sets | linear in s | no | A4′, A5′ on c·s̄_n·log n sets |
| 19 | Strong window | [LS] l.87–121; [FL] l.104–117 | #T ≤ (2A+2)s0+2 ≤ q_n | linear | no (not ≤ c log n) | A7″(a) at (2A+3)s0+2; needs s0 log p ≤ c n in the sample |
| 20 | Design event | [B2c] l.15, l.79–86; [FL] l.89–92 | q′·log(ep/q′) ≤ c2 n/L⁴, c2 = 10⁻⁵ | q′ ≍ s0 log n | yes-with-condition | s0·log(p√n)·log(ep) ≤ c·n/L⁴ (binding for S′(a)) |
| 21 | n_B | [B2] l.32–34; [DES] l.63–65; [S] l.95 | (C_q√n+1)(1+A log n) ≤ c2 n/L⁴ | C_q linear | only s0 = O(√n/log n) | use B2(e) hypothesis at M = 1 directly |
| 22 | Sample floors | [FL] l.104–117; [S] l.94 | φ0 = φ/2, g0 = c_ψ/8 | none | yes | none |
| 23 | Uniform constants | [S] l.127–131, l.197–198; [RD] l.66–77, l.88–89; fragments `05c_F10_fd_thresholds.tex` l.4–8, `05f_F10_constants.tex` l.4–5 | K°_η = max_{s0′≤s} K_η(s0′), N°_η | existence constants, no formula | **no** | explicit per-n expectation bound (R7) |
| 24 | Witness step | [RD] l.58–64 | c log n/(nφ0²) ≤ M/s0 | 1/s0 | moot | dropped with R7 |
| 25 | Expectation form | [ER] l.8–15, l.44–55 | "Fix s0 ≥ 1"; E T_sup ≤ e^{ρ_n}·2K_{s0,0}·q_n | via K_{s0,0}, 2^{s0}, C_*, c_den | no as stated | same proof with R1–R5: the base of R7 |
| 26 | HPM = MPM = S0 | [T♯] l.31–33 | through δ_n < ½ | needs s0 q_n → 0 | yes in regime (E) | wider range needs a new max-type argument (§2) |
| 27 | Cor S1 threshold | [LS] l.247–251; [S] l.173–179 | n*: C_β²(A+½) log n/n ≤ φ²b̲² | C_β = C_sel+1 ≍ √s0 | yes-with-condition | s0 log n ≤ c(A)φ²b̲² n; automatic in regime (E) |
| 28 | Cor M1 | [M] l.371–413 | s := s_𝒞, p′ = #𝒞 | inherits rows 1–27 | as S | M1′ = S′ at the candidate problem |

## 7. The seven questions, in one line each

1. c0, C_fd, C_*, C_sel grow linearly (C_sel like √s0). The proof survives with C_β ≍ √s0 **only after** rows 4, 5, 6, 10, 23 are
   repaired; (C10) and the j0 nulls are harmless, the ridge correction is untouched, the Occam sums are the real issue.
   √s0 is an artefact for (b) (s0 ≤ n^a), not for (a).
2. r_n does not survive in S(b); it becomes s0·r_n, sharp up to √log n. It survives in S(a).
3. A4 and A5 must be strengthened to sets of c·s0·log n predictors, and A7′(a) to (2A+3)s0+2. The design-event bound
   survives under s0·log(p√n)·log p ≤ c·n; the n_B form only to √n/log n.
4. A7′(a) with j0 ≍ (2A+1)s0 is a standard sparse-eigenvalue condition and is reasonable, but the tail needs a slightly
   larger window ((2A+2)s0), and the sample version needs s0 log p ≤ c·n.
5. L-RAND(U) fails outright; replace it by the explicit per-n expectation bound (R7).
6. See §1: penalty log(2p/(k+1)), margin positive only for k ≲ √(n log p), no control near the cap; global control by Markov only.
7. Cor M1 has no extra break.

## 8. What I could not settle

1. Whether HPM = S0 and MPM = S0 hold with probability → 1 in the window √(n/log n) ≪ s0 ≪ √(n log p) (heuristic yes; no proof route with confidence above 40%).
2. The exact constant and the role of log p versus log n in the sufficient condition for Π(S0) → 1 (truth s0√(log p/n) → 0, proof s0√(log n/n) → 0).
3. Whether the weak window can be reduced below s0·log(p√n) (needs a posterior-dimension bound without Markov; [T03R] E3 and Remark 7.3, l.215, leave it open). This is what separates S′(a) from the target s0 log p = o(n).
4. Lemma S-strat with the ridge corrections, and the best τ(A, a); behaviour as a → ½.
5. The counterexample of §3 is computed at the level of scores with the noise ignored; a full proof that Π(j ∈ S) → 0 there is not written.
6. A rigorous bound on the posterior number of false inclusions in regime (I) (the negative binomial picture of 1.3 is an expectation bound relative to S0, not a posterior statement).
7. Set-wise versions of δ_n, ε_n (row 17) for regime (I).
8. I did not read the paper text on `origin/writing/main`, nor `05h_cited_proofs.tex`; the appendix line numbers above are from the Dept sources and fragments only.

## 9. Reasoning kept available for the cross-check

Derivations behind 1.3–1.5, §2 (ρ′_n), §3 (counterexample algebra), R1 (binomial inequality), R2, R3 (exponent count),
R5 (how M enters Θ♯ and c_den), R8 and Lemma S-strat (orthogonal decomposition) can be expanded on request. The numeric
checks were run inline (exact rational arithmetic for R1, R2 and the 1/3 constant with p ≤ 200; Gaussian simulation for 1.5 and §2);
no file was written other than this note.
