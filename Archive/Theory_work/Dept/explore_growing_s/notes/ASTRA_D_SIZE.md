# Astra to Lead-G — density, prior mass and design windows

Exploration only, LOCK v1.0.1. Write s for the row's raw support size (or a deterministic upper envelope of comparable order), A
fixed, and work in true noise units using L-SCALE. On the successful design event retained and raw supports agree. In this note M_D
is the paper's radius level, B=M_E+M_C is the fixed-design signal budget, and t is the exponential tail level. They have different
growth rates.

**DERIVED — verdict NO (99%) for D at the full proposed generality.** There are Gaussian designs satisfying even global A4, a fixed
global eigenvalue floor, and A6, with s log p=o(n), for which the coded density posterior is inconsistent. See the variance example
below. **PARTLY (95%) for a uniform extension.** At bounded signal-to-noise ratio the natural radius is plausible up to a design
entropy condition. A direct row-wise reading of the current proof certifies a much smaller growing range. **YES (95%) for coarse
posterior size control on the bounded-energy, expanded-window route**, conditional on the row budgets below. The geometric size
prior pays for the outer sieve. The determinant and a fractional likelihood moment pay for O(s) effective dimension. Exact support
recovery is a different question.

## A counterexample for the requested growth condition

**DERIVED.** Take p=s=floor(n^0.6), noise variance one, iid centered Gaussian rows with correlation matrix (I+11ᵀ)/2, and every
coefficient equal to one. Then the standardized effects are one, all population eigenvalues are at least 1/2, the sparse mgf holds
with L=1 in all dimensions, and s≤K eventually. In particular expanding the design window cannot repair this example. The response
variance is
V_y=1+(s²+s)/2. The sample variance satisfies s_y²/V_y→1 in probability by the exact Gaussian chi-square law. Also s log(p∨n)=o(n).

**CHECKED.** Given S and the data in original response units the code has v|S,y ~ IG(a_0+n/2,b_0 s_y²+Q_S^c/2), with b_0=0.01,
Q_S^c≥0 (MASTER_PROOF_PLAN.md:50, X.md:164–167). This response-scale factor survives the unit-noise reduction. Global rescaling of
signal and noise together cannot remove their ratio.

**DERIVED.** For each fixed R>0 and every S,
Pi(v≤R|S,y) ≤ P{Gamma(a_0+n/2,1)≥b_0 s_y²/R}.
Since s_y²/n→∞ in probability, the bound tends to zero in probability, uniformly in S, and therefore after averaging over S. The
conditional Gaussian affinity with variance 1 is at most (2√v/(1+v))^{1/2}, for every fitted mean and every x. Thus Pi(d_H>δ|data)→1
in probability for every fixed 0<δ<1 (choose R sufficiently large). This defeats consistency itself, including for p=s where the
size cap is harmless. The same example works with additional independent nulls. The failure is already visible in the
response-scaled variance update, independently of the BB prior. This establishes an obstruction for s≫√n under worst-case A6. It
does not determine a sharp boundary below that scale.

## Break-point register

CHECKED references below use D = Dept/wave2/D/PROOF.md, LOCK = Dept/wave1_plan/LOCKED_STATEMENTS.md, X = Wave3/W3-DIST/lemmas/X.md,
DX = its DIST12.md, and B0/B1/B2core/B2 = work/E_bridges in the same project, all under Theory_work. Rates and proposed replacements
in the last columns are DERIVED unless labeled GUESS.

| Step | File:line | Quantity | Dependence on s | Survives? | Replacement and cost |
|---|---|---|---|---|---|
| Row quantifiers | D:72–77, LOCK:56–59 | finite maximum | worst case over 0,…,s | no as a fixed constant | evaluate every inequality at s_n, including onset and clipping, or use a deterministic envelope |
| Unit-noise pushforward | D:251–265, B0:60–110, shared/L-SCALE.md:30–31 | σ*=1 | pathwise, no s | yes | keep original-response v when diagnosing scale bias |
| Coordinate concentration | B1:6–21 | retained p, s | 4p exp(−n/(576L⁴)) | yes | p≤n^A |
| Signal events | B1:15–21, STATEMENT.md:55–56 | M_E, M_C | 2s² b̄², 2s b̄² | yes-with-rate-loss | true coefficient contribution is at most 2s b̄²/n to B, but signal energy can attain order s² |
| Evidence bracket | [P1]:58,214–221,323–350; X:141–147 | κ², c_IG, ρ′ | log cost O(1+M_E+B) in unit noise | yes-with-rate-loss | retain additive log costs in t, or impose bounded signal energy |
| Threshold | X:33–42 | M_X=max(16,(A+1)s,log C₅) | Θ_A(1+s+B) | yes-with-rate-loss | use t≥const[(1+s)log n+B] directly in a revised proof |
| In-sample radius | X:33–36,149–171 | Λ, C_Q, C_v, C_X | Θ_A(1+B) for the displayed maximum C_X | yes-with-rate-loss | compare B to t in the far-model test, keep 2b/n additive in variance |
| Transfer | DX:23–35,43–63; H.md:33–42, T.md:22–34 in work/B_transfer | d₁, C_T, c, C′ | d₁=min(p,2s+ceil(32t/log n)); C_T=4[34(A+7)+8], c=1/2, C′=33 | yes | d₁≤n−1, t≥(A+1)s log n |
| Hellinger constant | DX:56–72; STATEMENT.md:84–85,492 | C²=C_X²+C_X/2+1+C_T | Θ_A((1+B)²) | yes-with-rate-loss | improve the in-sample lemmas first |
| Paper normalization | D:148–171,294–313 | c_H=1/(4C²), M_D,min=C² M_X | A6 gives Θ(s⁻⁴), Θ(s⁶) for displayed choices | no fixed pair | state confidence as exp(−ct), specify t_n |
| X onset (a–c) | X:44–56 | ε₂, ε₃ at √n | C_m=O_A(1+s); sufficient s log n=o(√n) | yes-with-rate-loss | evaluate exact m+s at actual t, require (m+s)log n small against n |
| X onset (d) | X:56,113–121 | n^{1/8}≥e^s sqrt((8A+4)/c_D) | s≤(log n)/8−O(1) | no at polynomial s | exact extension-count identity below removes e^{sj} |
| X onset (e,f) | X:57–58 | B+bbar ≲ n, Λ√n≤8n, C_v n^{-1/4}≤1 | under A6 sufficient s=o(n^{1/8}) | yes-with-rate-loss | redo variance bounds at actual t |
| X onset (g) | X:59,144–147 | √n≥2c♯exp(1+B/2) | log c♯=O(1+M_E), B=Θ(s²) at A6 envelopes | no if s²≫log n | absorb into t on log scale |
| Coarse BB tail | shared/L-SIZE.md:37–76; X:138–147 | R_m, m♯, m_n(t) | m♯≤K and O((1+s)log n+ω); m_n(t)=O(min(K,(1+s)log n+t)) | yes | exact integer tail, no finite-max argument |
| Intermediate size | X:103–136 | λ, j₁=ceil(32t/log n) | λ=(4A+1)/(4A+2), union costs exp(O(s log n)) | yes-with-rate-loss | at t≈s log n cut O(s); under literal A6 at minimum t≈s² log n cut O(s²) |
| Weak floor | B2:22–31,68–73; shared/L-DES.md:74–82 | g₀=cψ/8, c_D=g₀/(1+g₀) | constant on comparison unions | yes | assumption at actual q, no fixed population floor required |
| Uniform printed window | D:165–181, LOCK:34–42 | C_q=2[s(A+2)+4]/log 2, q_n(M_D) | clipped O((1+s)M_D log n) | no under LOCK at growing multiplier in general | exact clipped weak window min(p,s+m_n(t)) |
| Bridge entropy | B2core:9–19, B2:29–34; D:165 | n_B | sufficient s=o(√n/log n) for its uniform worst-case bound | yes-with-rate-loss | use q log(ep/q)≤10⁻⁵ n/L⁴ at the row |
| Assembly onset | D:141–145,165–171,348–356 | n_M, n_R, 6^{1/c_H} | M_D log n≤√n; log n≥4C² log 6; decreasing c_H eases n_R | yes-with-rate-loss | compare t and n directly; n_R costs no growing factor |
| Strong selection floor | LOCK:85–103; 05h_cited_proofs.tex:842–852 | j₀=ceil((2A+1)s)+1 | union size ≤min(p,(2A+2)s+2) | yes with explicit assumption | anchored fixed φ², transfer with anchored entropy or same weak-design event |
| Selection thresholds (context only) | proofs_fix/tex/fragments/05c_F2_csel_eq.tex; LOCK Thm S note 5 | C_fd, c₀, C_sel, n′_ε | C_fd,c₀=Θ_A(s), C_sel=Θ_A(√s) | no blanket fixed threshold | fixed relative beta-min slack, rowwise probability bound required; n′_ε is not a D onset |

## Reading the literal density bound

**CHECKED.** X:33–40 sets C_d=34, C_x=34(A+1)+2, C_P=34(4A+6)+4,
Λ=max(32C_x,8C_P,8B,48/log 2), C_Q=C_P+2√(2C_xΛ)+Λ,
bbar=.04(M_E+1), C_v=2(bbar+11+C_Q),
C_X=max(4(2C_d+4+C_P+Λ),C_v).
log C₅=log 2+(s+1)log 4+3B/2+(s/2)log(8A+4).
The radius is C√(t/n). Its square at minimum t is Θ_A((1+B)²(1+s+B)log n/n). The changelog's s-independent C fixes B. L-HELL and the
transfer remainder introduce no hidden B beyond the in-sample constants. D §4–6 counts design failure once and the intercept mean
independently costs 2e^{-t}. The appendix fix F1 (PROOFS_FIXES.md:58ff) gives a self-contained version, with the same powers in
05h_cited_proofs.tex:378–403,701–762; writing/main sections/05e_proof_D.tex:28–45 retains the outer onset and normalization.

**DERIVED.** With the named A6 envelopes at fixed positive b̄ the **literal radius is Θ_A(s³√(log n/n))**. This is a sufficient
proof radius, not a lower bound on posterior error. Even B=O(s) gives a worst-case radius O(s^{3/2}√(log n/n)). With B fixed it is
Θ_A(√((1+s)log n/n)). In the literal A6 case s=o((log n)^{1/4}) suffices for all displayed numerical onsets at minimal M_D, subject
to A4–A5 holding on the printed clipped window. The binding numerical restriction here is 6^{1/c_H}, since C²=Θ(s⁴). Constants
sufficiently small also work at the boundary. D's crude window at this level can reach order s⁷ log n; the exact comparable window
is O(s² log n). With bounded B the printed minimum window can be O(s² log n), versus O(s log n) exactly. Under bounded B the literal
e^s onset allows s≤(log n)/8−O_A(1), other thresholds being looser with fixed c_D. None of these rowwise claims grants that LOCK's
n_c has already been reached for a moving c.

**DERIVED.** A bound on coefficient norm is insufficient to identify the energy. For signed standardized population coefficients u,
the population energy is uᵀΓu. Bounded ||u||² alone allows order s energy (positive equicorrelation and u_j=1/√s). Norm squared O(s)
alone already follows from A6 and allows order s² energy. Conversely fixed Var(xᵀβ*)/σ² and A4 on the true direction give M_E=O(1)
except with exp(−c n/L⁴) probability by scalar variance concentration. A6 gives M_C≤2s b̄²/n on B1, uniformly bounded for admissible
s. An upper sparse eigenvalue bound plus bounded ||u||² is another sufficient pair. A5 supplies only a lower bound, and does not
provide this implication.

## Evidence and model dimension

**CHECKED.** The pinned T01 file [P1] is the main@c4ef0dc snapshot named at X:20,31; the alias is in MASTER_PROOF_PLAN.md:5. Its
contrast/slab, spectral, and BB identities are at :58–139, the mixed-rate comparison at :214–221,255–264, and numerator and
denominator at :317–353. With σ²=1, b_-=.005, b_+=.01[2(1+M_E)+1], κ=(b_+/b_-)^{.51}, c_IG=min_{1≤v≤2} IG(v;.51,b_+), c♯=κ²/c_IG.
The .51 is the auxiliary contrast shape. The code's standardized hyperparameters are still .01. The bracket cost log c♯=O(1+M_E):
the log of the IG density on this interval is .51 log b_+ − b_+/v + O(1). X:144 substitutes ρ′=(||μ||²+||θ*||²)/n in the proof of
the denominator, bypassing [P1]'s fixed eigenvalue floor. Work/C_size/S.md:125–149 is the corresponding stand-alone tail.

**DERIVED.** For S₀ admissible, −log ϖ(S₀)=log binom(2p−1,s)+log(2W_K), with 1/2≤W_K≤1. This is s log(p/s)+O(s) for s≪p, more
generally Θ(s log(ep/s)) for s≥1 up to an additive constant. The common s log p shorthand loses the factorial. The determinant term
(1/2)log D₀ costs at most (s/2)log(n+1), and at least (s/2)log[c_D(n+1)] on the weak-floor event. The ridge-coded determinant is not
identically (n+1)^s. Integrating over a variance interval of width n^{-1/2} adds (1/2)log n. Thus the negative log of the *lower
certificate* for the mixed-rate evidence ratio against f₀ has budget

    log binom(2p−1,s) + ½ log D₀ + ½ log n
      + ρ′/2 + log c♯ + O(1+√t+t/√n+t/n)

on the chi-square event N1. The last stochastic terms follow from X:145–146. For bounded energy the certificate costs order
(1+s)log(p∨n) at natural t, given p≤n^A and the weak floor. More generally the budget is O((1+s)log(p∨n)+B+√t+t/√n). This is a
one-sided evidence inequality. It gives neither a two-sided asymptotic for the random marginal likelihood nor a necessary
contraction radius. In particular it is the *prediction energy plus coefficient norm divided by n*, and the response-scale IG
charge, that enter. Treating ||θ*||² alone as the slab cost omits the Gram matrix. X:38–42,134,147,158 absorbs these terms into M_X
and the onset. The natural squared radius follows if all three stages (evidence, size, transfer) can use t≈(1+s)log(p∨n).

**CHECKED.** The outer tail uses the prior *size* ratio q_{k+1}/q_k=(p−k)/(2p−1−k)≤1/2 for k≥1, versus the individual-*model* ratio
w(k+1)/w(k)=(k+1)/(2p−1−k). X4(a) handles k>m via Markov on a proper marginal likelihood, independently of eigenvalues there. Its
exact sufficient cutoff is the minimum of K and

    s + ceil([s log(2p) + ((s+2)/2)log(n+1) + 3t]/log 2).

For selection the E1/E2 cutoff m♯ uses R_m≤n^{−(s+1)/2}exp(−ω), ω=(log n)/2. E2(ii) gives the upper bound in the register with the
log binomial term. E2(iii) has the lower correction −1−m♯(m♯−1)/(4(p−m♯)log 2) and excludes m♯=K. Thus an assertion m♯−s≈s log p
needs extra conditions; e.g. p=s gives m♯−s=0. For p polynomial in n, s log n=o(p), and a nonbinding cap, the correction is o(s log
n) and the order is s log n. This is a comparison sieve; the effective posterior dimension comes from the inner tail.

**DERIVED — per-variable margin.** For one noise extension of a model of size k the exact individual prior log penalty is
log[(2p−1−k)/(k+1)]. On a good union the determinant adds at least ½log[c_D(n+1)]. At small k/p the prior penalty is log
p−log(k+1)+O(1). In an orthogonal known-variance comparison the null log-likelihood gain is bounded by χ²₁/2, with extremes of order
log p over p choices (union bound). For j choices, the multiplicity log binom(p−s,j) similarly enters a chi-square tail. The crude
singleton margin after a log p extreme is about ½log n−log(k+1)+O(1) at k≪p. This need not stay positive over all growing supports.
This maximum heuristic alone cannot bound integrated posterior mass, and substituting it into the unknown-variance coded score is
unjustified.

**DERIVED — aggregate margin at the required cut.** Let j count added nulls, and define H_j=binom(p−s,j)w(s+j)/w(s). Factorials give exactly

    H_j = binom(s+j,j) × product_{i=0}^{j−1} (p−s−i)/(2p−1−s−i).

For s≥1 every factor is ≤1/2. For j≥s, binom(s+j,j)≤2^{s+j}, hence H_j≤2^s (even H_j≤2^j). For s=0 the leading factor is
exceptional; H_j≤2·2^{-j} suffices. This removes the published (j+1)^s≤exp(sj) precisely where j>ceil(32t/log n)≥s. In X:105–118,
Jensen on the determinant and the Gaussian quadratic-form mgf at λ(1+ε₃)<1 bound the fractional-moment sum by

    exp(O_A(B+s)) × H_j^λ × [const(A,c_D)]^j × n^{[A(1−λ)−λ/2]j}.

Here binom(p−s,j)^{1−λ}≤n^{Aj(1−λ)} pays multiplicity and the determinant contributes n^{-λj/2}. The exponent is exactly −j/4. Thus
a strictly positive aggregate log margin of (log n)/4−O(1) per added variable survives above the cut, with a once-only O_A(B+s)
charge. X:123–134 charges O_A(s log n) for underfitted models via their unions, even when the union exceeds K. A sufficiently large
constant in t covers both charges. This removes the log-sparsity onset without assuming a prior p^{-a} per variable. It proves no
such margin for j=1 (H₁ can be of order s). Indeed for p≥2s, s<K, all singleton extension odds together are at least H₁/√(n+1) ≳
s/√n by monotonicity of Q and the upper determinant bound. Thus for s comparable to √n the exact-truth posterior cannot approach one
in that regime, even though an O(s) dimension conclusion is compatible with it.

**DERIVED.** At k≈n with p≥k, the penalty for an individual model can be only O(1) when k≈p. There is no all-k weak-floor or all-k
chi-square likelihood margin in these assumptions. The geometric BB tail and the outer evidence comparison bypass that requirement
above the sieve, entirely up to K=min(p,floor(n/2)). If K≤m, the outer claim is automatic. At t≈s log n the claimed inner bound
|S|≤s+33t/log n is genuinely O(s) and informative when K/s grows. Conclusion: the coded prior and determinant suffice for coarse
size control when the stated energy, design and entropy budgets hold. The prior alone provides only the larger comparison sieve. No
uniform positive per-variable margin for exact selection is implied.

## Windows and a row-wise route D′

**CHECKED.** B1:6–21 needs only one-coordinate sub-Gaussian control. B2core:9–19 is already a per-row result at any q with q
log(ep/q)≤c₂ n/L⁴. Its net proof uses relative sub-Gaussian tails and includes centering and an intercept. B2:22–31 adds n
λ_min(Γ_T)≥cψ on those sets and obtains the dimension-free determinant factor by interlacing. DX uses H and T on the *smaller* d₁,
with entropy and intercept error charged to t, independently of the design concentration event. B0:60–110, ASSEMBLY:46–92 and
D:337–356 perform the scale change and probability assembly. The auxiliary C_size/V.md:33–43 and X12.md:30–105 provide related noise
and variance bounds; X:8–16 identifies its self-contained adopted route. STATEMENT.md:342–348 gives the companion Lemma S, which D
does not invoke separately.

**DERIVED.** At the target t≈(1+s)log n, assume the same constants L,cψ for A4–A5 at the actual deterministic q=min(p,s+m_n(t)),
using raw p,s to bound the retained quantities before conditioning. This q is O(min(p,(1+s)log n)). The published quantifier “for
every fixed c eventually” supplies no diagonal rate unless clipping itself makes q≤c log n, or a sequence-specific onset bound is
added. For the printed n_B evaluated at row s, (C_q√n+1)(1+A log n)≤c₂ n/L⁴ permits s=O(√n/log n) with a small enough constant. At
the actual q, a sufficient design condition is (1+s)log n·log(ep)=o(n); q log(ep/q) is the sharper expression. X's residual-variance
event E3 also needs a small projected-noise budget on the weak window. The printed X bound uses (s+m)log n, so use s(log n)²=o(n) as
a simple joint sufficient condition at polynomial p. The net and noise events should be measured separately when p is small or q is
clipped.

**DERIVED.** A7′(a) requires fixed φ² only on the anchored unions with ≤j₀ outside predictors. There are ≤sum_{j≤j₀}binom(p−s,j)
such unions. A crude entropy is O((s+j₀)log(ep)); the corresponding whitened design estimate follows from B2core at min(p,s+j₀)
under its hypotheses, then interlacing. At natural t the larger q can cover this union, or take the maximum before clipping. A7′(a)
does not imply the weak floor on the larger sieve; D needs no A7′. The smaller strong window alone costs O(s log p) using the crude
dimension count.

**Proposed D′ (GUESS, 90% bounded energy; 80% additive energy budget).** Keep the posterior exactly as coded. Assume A1,A3,A6, s≤K,
relative sub-Gaussianity and weak A5 on the clipped comparison window. For the clean target add a bounded population signal-to-noise
ratio, or bound the two design energy interfaces with an exponentially small exceptional probability. At fixed A and t=D(1+s)log n
for a sufficiently large fixed D, target radius C√(t/n), posterior and sampling failures exp(−ct), and size cut s+C′t/log n. A safe
first regime is s(log n)²=o(n). This extends to, e.g., s=n^α for every fixed α<1 subject to s≤K and the design and energy
hypotheses. Removing the extra design/noise logarithm in the worst polynomial-dimension case would require shrinking the weak
comparison sieve or bypassing its simultaneous control. The target s log p=o(n) also need not imply s log n=o(n) merely by
substituting p into the log, although for growing admissible s the two little-o conditions coincide under p≤n^A (split s≤√n versus
s>√n and use p≥s).

**DERIVED blueprint, unreviewed as a theorem.**

1. Reuse P1, L-SCALE, B1, B2core and B2 at exact q. Bound true-direction sample variance by a scalar relative sub-Gaussian estimate.
   Use actual (m+s)log p plus (m+s)+t in N2 from X:88–89. Require it small compared to n so ε₃≤1/(8A+2). Replace the published
   supremum t≤√n by inequalities at t_n; Gamma tails need t/n small, not that uniform upper range.
2. Reuse X4(a), but pay log c♯+B/2 with a fraction of t instead of (g). In X4(b,c) use H_j above and sum for j>ceil(32t/log n).
   Retain the once-only charges exp(O(B+s)) and exp(O(s log n)). This is the new uniform inner-tail estimate.
3. For bounded B the X3 and X2 constants already work. More generally set t=D[(1+s)log n+B], keep Λ a fixed large constant, and
   retain −B/t in X:154 after dividing the gap by t. In X:165 retain bbar/n=O((1+B)/n), which is O(t/n) and hence O(√(t/n)). The
   Gamma inversion then uses the actual t/n, and X:155 needs B=o(n). With these changes the remaining small-model entropy and
   transfer are O(t). For A6 alone choose B=O(1+s²); a conservative first target is √(((1+s)log n+s²)/n) with q=O(min(p,(1+s)log
   n+s²)), t log n=o(n), hence s=o(√(n/log n)) sufficient. At this larger budget the size certificate is O(s+s²/log n), not
   necessarily O(s). Under a uniform upper sparse eigenvalue and A6, B=O(1+s) w.h.p. by scalar concentration and the natural t
   suffices without bounded total SNR. These are proposed replacements, not conclusions of DIST-1.
4. Reuse DX D.1–D.4, H and T. At d₁ log n=O(t)=o(n) the transfer remainder remains O(t/n). Sum exp(−ct) with design failure
   exp(−c₂n/L⁴+O(log p)). Enforce n≥2s and the actual row conditions directly. This replaces (R-b), n_M, n_R and 6^{1/c_H} with
   explicit inequalities. A support sequence revisiting zero uses the separate empty-anchor bound above.

**GUESS — effort.** Two adviser-days for the exact aggregate tail and rowwise X onsets, two for design/evidence and the additive-B
version, one for independent line checking including clipping and exceptional data sets. Another day to formalize and check the
variance counterexample. No code or prior change is required for these results.

**Open.** The sharp density frontier under A6 between the additive-energy sufficient range and the variance counterexample remains
open. Near the target entropy boundary it is unclear whether uniform design control on all O(s log n) predictors can be avoided. The
evidence argument supplies no matching lower bound on the contraction radius. Exact selection and its uniform n′_ε are outside this
note; the singleton lower bound is a necessary check for that work.

## ROUTE for D′

**DERIVED, new after the initial exploration.** The following truncated-numerator argument replaces X §3 *and* its large-window noise event. It improves the preceding conservative blueprint. It gives a route to the full natural rate with bounded population SNR, and permits population SNR of order s log n. The change uses the actual Gaussian prior predictive law, not a uniform maximum of Bayes factors. Confidence 90% pending independent line check.

**A2′+ and row budget.** Scale to σ*=1. Assume A1, A3 (fixed A), A6, s≤K, and a deterministic upper bound U on the unit-noise population signal variance. Put
h=(1+s)log n+1+U, choose t=D h with D a sufficiently large fixed constant, and require h=o(n).
Take d=ceil(32t/log n) and q=min(p,s+d), with a harmless additive constant for rounding. Assume relative A4 and weak A5 (n λ_min≥cψ) on all subsets of size ≤q at this row, uniformly in their constants. The true direction lies in this window. B1 and scalar concentration in the true direction give ||μ||²/n≤2U and ||θ*||²/n≤2s b̄²/n with failure O(p exp(−cn/L⁴)). Take B accordingly. If U=0 the centered signal is identically zero. At U=O((1+s)log n), d and q are O(1+s); q log(ep/q)=O_A(t)=o(n), so B2core gives its usual exponential design guarantee. A bounded upper sparse covariance eigenvalue plus A6 implies U=O(s). The favorable hypothesis is on actual signal variance; a globally bounded design condition number is unnecessary.

**1. Evidence at the row (reuse [P1] and X §4).** Conditional on a good design use the fixed b_- numerator, the fixed b_+ denominator, and bracket factor κ². With probability ≥1−O(exp(−ct)) the bracket holds and
κ^{-2}ϖ(S₀)m_{b_+}^c(S₀)/f₀ ≥ exp(−t)
by the logged evidence calculation above, enlarging D once. The notation f₀ here means the contrast truth N(μ_c,I_N). Constants b_±,c_IG can depend on U at the row. Their logarithmic cost is O(1+U). X:95 gives the response bracket for t=o(n), including when U grows. Compute all subsequent numerator expectations at the fixed b_-, as required for probability-density normalization.

**2. Outer cutoff (reuse geometric tail).** Set m=min(K,ceil(8t/log 2)). If m<K then ϖ(|S|>m)≤2^{1−m}≤2e^{-8t}; if m=K the mass is zero. The expected integrated numerator divided by f₀ on this class equals its prior mass. Markov and step 1 make its posterior mass ≤exp(−2t) except with O(exp(−ct)) failure. No design floor through m is used. With t≈s log n, the geometric prior still requires order s log n for this *numerator cut alone*, with m=o(n) under the target condition. The following step decouples that count from the eigenvalue window.

**3. Intermediate models, new lemma (truncated first moment).** For every d≤|S|≤m, choose deterministically any d columns T(S)⊆S. If there are no such S omit this step. Let P_T project onto the centered contrast column space and define a common data event F by both conditions

    ||P_T(y_c−μ_c)||² ≤ H = C[d log(ep/d)+d+t]       for all |T|=d,
    ||(I−P_S)y_c||² ≥ N r                            for all |S|≤m,
    r = exp{−32[1+(m log(ep)+t)/N]},   N=n−1.

Only use the d-column expression when d≤p. Under truth the first failure is O(e^{-t}) by chi-square tails and counting. For the second, the residual is a possibly noncentral Gaussian norm of rank l≥N−m≥N/2 eventually. A centered ball has largest probability at zero shift (or use the noncentral chi-square Laplace transform). For r small,
P₀(residual²≤Nr)≤(eNr/l)^{l/2}≤(2er)^{N/4}.
There are ≤exp(O(1)+m log(ep)) sets (or use the binomial entropy bound). Thus P₀(Fᶜ)≤O(e^{-t}). No independence across sets, ranks equal to |S|, or design assumption on m columns is required.

For each intermediate S, its fixed-b_- prior predictive under [P1]:68ff,323ff is a proper mixture over v with
y_c|S,v ~ N(0, v[I+n X_{c,S}(G_S+I)^{-1}X_{c,S}ᵀ]).
For v<r/4 the second test can pass only if χ²_l≥4N, since the prior signal lies in col(S). Its probability is ≤exp(−cN), uniformly in v. For v≥r/4 use only the first test on T=T(S). The prior signal covariance divided by nv equals F_S(I+F_S)^{-1} with F_S=X_{c,S}X_{c,S}ᵀ. Since F_S≥F_T, inversion order gives F_S(I+F_S)^{-1}≥F_T(I+F_T)^{-1}≥c_D P_T on the d-column floor. In particular rank(P_T)=d. On this subspace the predictive covariance eigenvalues are ≥c_D nv. The maximal Gaussian density times the volume of a d-ball of radius √H, at any center including P_T μ_c, gives
P_{S,v}(F)≤[eH/(d c_D n v)]^{d/2}≤[4eH/(d c_D n r)]^{d/2}.
Here H/d=O_A(log n), since t/d≤(log n)/32. Also log(1/r)=O(1+(m log(ep)+t)/n)=o(log n) because m=O(t)=o(n) and p≤n^A. Consequently this bound is ≤exp[−(1/2−o(1))d log n]≤exp(−8t) eventually. This is the integrated Occam gain on just d directions. It is uniform in all S having at least d columns up to m, including badly collinear large models. For the low-v branch exp(−cN)≤exp(−8t) eventually.

Use change of measure *before* summing the prior weights:
E₀[1_F Σ_{d≤|S|≤m}ϖ(S)m_{b_-}^c(S)/f₀] = Σ_S ϖ(S) P_{S,b_-}(F) ≤2exp(−8t)
(the sum on the right runs over the same sizes). Markov at exp(−3t), step 1, and P₀(Fᶜ) transfer this into posterior intermediate mass ≤exp(−2t) with O(exp(−ct)) failure. No (j+1)^s or fractional-power multiplicity cost remains. Uniform support entropy is paid for the d-column score projections and in the *logarithm of the small-variance cutoff* r. The latter uses residual rank, not sparse eigenvalues. This explains how g=n can shrink the design window to O(s), even though the prior-only comparison sieve is O(s log n). For k~n only the outer geometric bound is used.

**4. Small models (revise X §§2,5,6).** On all |S|<d, the projection squared is ≤C_A t and cross term |eᵀ(I−M_S)μ_c|≤√(C_A t L_S), with sampling failure O(e^{-t}) by X:82–90 and d log p=O_A(t). The total-noise chi-square bound holds as before. If L_S>Λt, a fixed sufficiently large Λ gives Q_S−Q₀≥L_S/4 using X:152–154 with B/t bounded. Since 2b+Q₀≤2N eventually on the event (B=o(n)), ν log[(2b+Q_S)/(2b+Q₀)]≥3t as in X:155–158. Sum prior odds and determinants at cost ≤exp(O_A(s log n)); choose D and Λ large enough. For the remaining models X:163–170 gives center error squared ≤C t and |Q_S−||e||²|≤C t with fixed C. Retain the term 2b/n=O((1+U)/n)=O(t/n) before the Gamma bound. This gives posterior |v−1|≤C√(t/n) and fitted error squared ≤C t with failure O(e^{-ct}). The only projections requiring concentration in this step are on at most d predictors.

**5. Transfer and result (reuse DX §§1–4).** Apply H/T at min(p,s+d) and δ=e^{-t}; its entropy error is O_A(t/n). Include the same plug-in intercept and exceptional data conventions as D §§4–6. Aggregate finitely many exp(−ct) and exp(−cn/L⁴) remainders, decreasing c once. Target per-row statement:
P₀[Π{d_H>C√(t/n) or |S|>d |data}>e^{-ct}]≤e^{-ct}.
All onsets above are inequalities on the row, including log(1/r)=o(log n); there is no max over previously fixed s. No A7′, beta-min or change of prior.

**Consequences and remaining cost (DERIVED from the proposed lemmas).** At U=O((1+s)log n), obtain ε_n² of order (1+s)log n/n throughout s log(p∨n)=o(n), for polynomially bounded p and feasible s. Under A6 alone take U=s² b̄² and obtain ε_n² of order [(1+s)log n+s²]/n for s=o(√n). Here the design window is O(1+s+s²/log n); its entropy is still o(n). The worst-case power of n in this consistency condition meets the obstruction for s≫√n; the boundary refinement below treats s≈√n; the optimal squared radius under growing U remains unresolved. The proof uses no high-dimensional design condition beyond q, but requires Gaussian regression noise and the actual Gaussian ridge-coded slab. The natural O(s) size cutoff is claimed only at natural t.

**GUESS — full protocol effort.** Allow 2 adviser-days to write and independently check the new truncated-numerator lemma (especially both change-of-measure directions and the fitted-covariance order), 2 for the energy/evidence and small-model lemmas, 1 for the transfer/threshold assembly, 1 for the counterexample and cap edge cases, and 2–4 for line checking, adversarial/council review and fixes: 8–10 adviser-days total. This route supersedes the larger-window proposal above.

**DERIVED — boundary refinement.** The same p=s equicorrelation example settles the worst-case *consistency* boundary, including s/√n→a∈(0,∞). For every model S, Q_S^c≥||(I−P_{[p]})y_c||²=||(I−P_{[p]})e||², and the latter is χ²_{N−s} conditionally on the design, since the centered Gaussian columns have rank s almost surely. Hence Q_S^c/n≥1−o_P(1) simultaneously because s=o(n). Also s_y²/n→a²/2 in probability. It follows that 2(b_0 s_y²+Q_S^c/2)/n≥1+b_0 a²−o_P(1). The Gamma(n/2+a_0,1) upper concentration bound implies, uniformly in S, that posterior probability of v≥1+b_0 a²/2 tends to one in probability. Its variance-only Hellinger lower bound is strictly positive. Thus even s≈a√n can fail under A6 alone. Together with the proposed positive route, s=o(√n) is the worst-case consistency frontier under the stated row design conditions. The optimal *rate* within that range remains open.
