# Corollary 2 reduction review

Adopt all four cuts. Two qualifications matter for the rewrite. Use the measurable half-loss event to cover every choice of posterior mode. For the dense-target example, cite the projection calculation and supply the full-model assumptions locally. The estimated saving is **81–98 of 183 TeX lines**, or **1.46–1.77 pages** at the observed density. Only cut 2 proposes a Lean edit.

I checked the scout at `1e9b013a`, the manuscript at `0b66d91e` (identical to `051224fe` under `Manuscript/`), the signed proof in `Theory_work/Dept/t3/THM3.md`, and the Lean sources at `lean-cor2-original`, which peels to `d9f6abcb`. Below, A1, A3 and A5 refer to the corresponding proof appendices, Results to `04_main_results.tex`, and Model to `02_model_method.tex`. All line counts are inclusive, with headings, environment delimiters and blank lines charged to their original blocks.

## 1. Apply Theorem 2 once — CONFIRMED

Results 60–92 supplies the entire probabilistic input, including uniformity. Apply that statement to the rowwise sequence of candidate laws. R(a)–(c) gives A1–A3, with dimension $p'=|\mathcal C|$, support $T=S_0^{\mathcal C}$, and $1\le |T|\le s_{\mathcal C}$ under (ii). Candidate A4–A6 and A7′(a) are hypotheses. The standardized effects and threshold are exactly $b_j^{\mathcal C}$ and $t_{n,\mathcal C}$, hence the theorem's strong set is $J_n^{\mathcal C}$. The rate is $r_n=\sqrt{\log n/n}$. Use the strict $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$, with the eigenvalue floor $\varphi^2$ and multiplier $\varphi$. The A7′(a) anchor uses the actual support size. R(d) identifies the posterior, the dropped-column convention and the preimages of the candidate loss events.

Theorem 2(a) then gives both the simultaneous inclusion and PIP rates from $\max\{n_{C_q+1},n'_\varepsilon\}$. For empty $J_n^{\mathcal C}$, inclusion has mass one on defined data and the PIP clause is vacuous. Introduce candidate A7′(b) only in Step 4. Its exact-support tail starts at $\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$. Both parts use the same $K_\varepsilon,n'_\varepsilon$ chosen before the law, depending only on $\varepsilon$ and $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$. The window is the candidate A4/A5 window with $C_q$ evaluated at $s_{\mathcal C}$. Signed 807–850 makes precisely these substitutions. Frozen `Cor2/Proof.lean:145–163` calls `thm_th_select` once, keeps the two pointwise conclusions, and pulls back three failure bounds. Pod 2 can replace the whole Part C argument independently.

Keep both numbered headings and give `A3:sec-T2` a sentence that identifies the constant and points to the theorem's uniformity paragraph. Preserve short Step 3 and Step 4 markers for the notes. The 12–16 replacement lines are plausible with compact Steps 1–2.

## 2. Transfer the exact loss and use the half threshold — CONFIRMED-WITH-FIX

For each $n$, define $L(d)=1-\Pi(T\mid d)$ on defined candidate data and $L(d)=1$ otherwise. $T$ is deterministic at that $n$. Model 40–49, 54–57 and 156–159 give boundedness, Borel measurability and the exceptional-data convention. With $P'_n$ the pushforward law of the candidate data, R(d) and Theorem 2(b) give the signed transfer equality of Signed 861–870

$$
E^*L(D_n^{\mathcal C})=\int L(d)\,dP'_n(d)\le C_E r_n,
\qquad n\ge\max\{n_{C_q+1},n_\beta,n_E\}.
$$

On the measurable event $G=\{L(D_n^{\mathcal C})<1/2\}$, the posterior exists and $\Pi(T\mid d)>1/2$. Every other model has smaller mass. Each $j\in T$ has PIP above half and each $j\notin T$ has PIP below half. Thus every maximiser and the strict-threshold MPM equal $T$ throughout $G$, simultaneously. For **any** choice $h(\omega)$ satisfying the maximiser condition on defined data, its failure set (including exceptional outcomes) is contained in $G^c$. Markov gives $P^*(G^c)\le 2 E^*L\le 2 C_E r_n$, with the same $C_E,n_E$. Equality at half belongs to $G^c$. This proves Results 212–216 and delivers the ordinary success probability whenever the rule is measurable. Even an arbitrary nonmeasurable choice succeeds on a measurable set of probability at least $1-2 C_E r_n$, so its failure has outer probability at most $2 C_E r_n$.

**Wording fix.** R(d)'s Borel preimage identities apply to candidate-data statistics. A selector using the full outcome can differ on two outcomes with the same candidate data. Remove A3:733–735's assertion that its success event is necessarily a candidate-data event. Read R(d) in its stated candidate-posterior setting and add the preceding qualification in the proof of (d) or in Step 4. This retains the signed lemma and avoids imposing measurability on the selector. The exact-support tail and the PIP inequality on *all* defined data come directly from Results 72–80. The latter includes dropped candidates by extension of the posterior by zero. The exact-support tail's failure event explicitly includes exceptional data, whatever the value of $K_\varepsilon r_n$.

**Lean estimate.** The public header at `Cor2/LemmaR.lean:426–434` already allows `hpm : Ω n → Finset (Fin (tr.p n))`, with only `hhpm` on nonexceptional outcomes. Its body is exactly 39 lines (435–473). I checked the following declarations at the tag.

| Declaration | Inputs and output used by the shortened body |
|---|---|
| `TS.PD.markov_real`, `ThmS/Proof.lean:29–35` | An `OuterExpLE μ (fun x => ENNReal.ofReal (f x)) (ENNReal.ofReal b)`, $0<t$, any set $E$, and $\forall x\in E,\ t\le f(x)$ give `μ E ≤ ENNReal.ofReal (b / t)`. There is no measurability premise on $E$. |
| `CandGaussianResidual.outerExpLE_comp`, `Cor2/LemmaR.lean:376–386` | `h.outerExpLE_comp n hE` gives the required outer bound on `Pstar n` for the composed loss. |
| `TS.hpm_mpm_of_half`, `ThmS/Summaries.lean:129–130` | Takes `1 ≤ n`, `D`, `¬ Exceptional D`, `S0`, and `1 / 2 < postModel D S0`. Returns `(∀ S, IsHPM D S → S = S0) ∧ mpm D = S0`. Obtain `1 ≤ n` from `TS.one_le_of_not_exceptional`. |

Use $t=1/2$ and the full-space set at line 433. In the exceptional branch the loss is one. Otherwise a loss below half contradicts failure by the last declaration and `hhpm ω`. Real arithmetic gives $b/(1/2)=2b$. The analogous proof at `ThmS/Proof.lean:162–180` occupies **19 lines** on the data space. This supports 17–25 lines after composition on the full space, a saving of **14–22**. The imports exist at `Cor2/LemmaR.lean:3–4` and `Cor2G/RefAndTransfer.lean:3`. This is reuse of general Markov and finite-posterior lemmas. The paper has no dependency on the implementation of Theorem 2. Check helper availability against the merged Lean tree at hand-off. Preserve `Cor2/Proof.lean:164–184`'s integrability, Bochner and outer bounds and common witness `max CE 0`. The 14–22 is a source-based forecast. The frozen build certifies the old body.

## 3. Shorten R(e) and retain both witnesses — CONFIRMED

* **Inheritance.** Zero-extend a candidate vector for A4, preserving its support size, standardized linear combination and variance. For A5 each candidate block has exactly the same correlation matrix as its full-design block. The same $L,c_\psi,n_c$ work. For A6 let $P$ be the rowwise $L^2$ projection onto the span of 1 and the candidate coordinates and $g=x^\top\beta^*$. Centered independent full noise projects to zero, so the fitted response is $\alpha^*+Pg$. Since constants are in the span, $E(g-Pg)=0$, and orthogonality gives $\operatorname{Var}(Pg)\le\operatorname{Var}(g)$. The residual is $g-Pg+\varepsilon$, with zero cross term, hence $\sigma_{\mathcal C}^2=\sigma_*^2+E[(g-Pg)^2]$. Consequently $\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})=\operatorname{Var}(Pg)\le\operatorname{Var}(g)\le\bar\kappa\sigma_*^2\le\bar\kappa\sigma_{\mathcal C}^2$. This uses only full A1/A6 in the A9′ setting and keeps the same SNR constant.
* **A7′.** Keep the i.i.d. rows of the cancellation design at A3:631–640 with fixed $0<\rho<1$. Full A1–A3 follow from the Gaussian noise model, at most two signals and fixed $p=3$, for example $A=2$ for $n\ge2$. Gaussian A4 has $L=1$. The full correlation floor $1-\rho$ gives A5 and A7′(a), and the signal variance $1-\rho^2+n^{-2}\le2$ gives A6 with unit noise. Eventually both full effects are at least $\rho/2$, so full beta-min holds for every fixed positive $C_\beta$. Regressing $x_1$ on $(x_2,x_3)$ leaves $x_1-\rho x_2$ independent of both. Candidate A9′ has residual variance $2-\rho^2$, and candidate A10 holds with one active coefficient. Its standardized effect $1/(n\sqrt{2-\rho^2})=o(t_{n,\mathcal C})$ defeats candidate A7′(b) for every admissible floor. Here the candidate correlation matrix is the identity. Failure of (b) suffices for failure of the conjunction. The different anchoring sets alone establish no separate counterexample to (a).
* **A10.** Cite the A10 paragraph of Appendix `app:B-mis`, specifically `B_assumptions.tex:517–519,524–525`. Take independent rows, unit-variance jointly Gaussian predictors with fixed equicorrelation $0<\rho<1$, fixed positive noise variance, and one fixed nonzero full coefficient $\beta_1^*$ on the omitted predictor. For $3\le p_n\le n^A$ with $p_n\to\infty$, the formula gives $\beta^{\mathcal C}_j=\beta_1^*\rho/[1+(p_n-2)\rho]\ne0$ on all $p_n-1$ candidates. No retained full coefficient can cancel it. The polynomial dimension bound and full support size one give A3 and A2. Independent Gaussian noise gives A1, Gaussian predictors give A4, every nonempty correlation block has floor at least $1-\rho$ for A5 and A7′(a), and full SNR is $(\beta_1^*)^2/\sigma_*^2$. The fixed full effect exceeds $C_\beta t_{n,p}/\varphi$ eventually. Candidate covariance is positive definite, and the jointly Gaussian projection residual is independent of the candidates with variance at least $\sigma_*^2>0$, giving A9′. Thus A10 fails for every fixed $s_{\mathcal C}$. The appendix supplies the coefficient computation. Keep the full-model checks in R(e).

These are the two witnesses of Signed 774–790. Frozen `Cor2/Counterexamples.lean:992–1007,1248–1267` exports both, using $1/(n+1)$ for the first and $p_n=n+2,\rho=1/2$ for the second. The inheritance declarations are in `Cor2/LemmaR.lean:612–662,703–916,921–934`. Allow 23–28 TeX lines including the proof terminator, and credit zero Lean lines.

## 4. Condense R(o)–(d) and the density proof pointer — CONFIRMED-WITH-FIX

A9′ gives finite second moments for each candidate and a square-integrable Gaussian residual, hence $y\in L^2$ at each $n$. An independent one-line proof of existence and uniqueness is to minimize in the intercept first. The remaining quadratic has positive-definite Hessian $2\operatorname{Var}(x_{\mathcal C})$ and unique solution $\operatorname{Var}(x_{\mathcal C})^{-1}\operatorname{Cov}(x_{\mathcal C},y)$. This survives deletion or relocation of M0(a)'s proof. A9′ gives the i.i.d. candidate row law with conditional Gaussian response. Its predictor marginal times that conditional density is $f_0$. Support and effects follow by definition. A10 and the dimension bound give (c). For (d) cite Model 40–49, 54–57 and 156–159 for the identical data-dependent posterior and exceptional convention. State the pushforward identities for Borel candidate events and bounded Borel losses, with the tie-rule qualification from cut 2.

Point `A3:sec-cor2i` directly to the numbered `A1:sec:cor` at A1:615–628. A1 invokes only the independently proved R(o)–(d) before applying Theorem 1, so there is no circular proof. That application preserves the joint density/size event, actual center $|T|$ including zero, $C_1$'s independence of $L$, and candidate onset $n_{C_qM+1}$. Keep the exceptional inner posterior probability of one in (i). This is Signed 752–758,793–805 and frozen `Cor2/LemmaR.lean:226–253`, `Cor2/Proof.lean:59–71,88–98`. The fix is the scope of (d)'s event claim. Keep the R statement, clause letters and both section anchors. The two pieces together can fit 10–14 lines.

## Manuscript consumers and coordination with Theorem 3

An exact-token scan across the entire `Manuscript/` source tree found five label definitions in 569–751. The table lists **uses only**, excluding the definition itself.

| Label (definition in A3) | References in the current source |
|---|---|
| `A3:sec-R` (569) | A3:11,64 |
| `A3:R` (574) | A1:619 (o, a–d). A3:663 (o, a–d), 692 (a–c), 695 (b), 699,726 (d), 755 (a,b), 763 (o), 767 (a–c), 770 (e). A5:21 (inventory), 530,607 (a). |
| `A3:sec-cor2i` (659) | A3:11,756,767 |
| `A3:sec-T2` (669) | A3:705,749,772 |
| `A3:sec-cor2ii` (687) | A3:12,756,757,767. A3:757 also names Steps 3 and 4 in prose. |

The B appendices contain no direct references to those labels. `B2_result_remarks.tex:100–105` nevertheless states the inheritance and both nonimplications, and 106–115 discusses the target and the constant. Preserve the relevant clauses and give every surviving reference a meaningful numbered endpoint. The duplicate inventory at A3:767–769 could be shortened to a citation if the pod also edits the notes. Its saving is outside the four-cut total.

A3:9–12,64–69,84–86,119–120 introduce the Cor 2 proof route, rowwise varying laws and measurability conventions, and the theorem inputs (I-7)/(I-8). Preserve their substance or cite the original statement/model sections directly. A3:599 currently uses only the finite-dimensional argument of M0(a), stated at 155–162 and proved at 174–181. The formula in cut 4 removes that dependency without importing A8 or a common sample sequence. A3:715 and 736,740–745 use (I-4)(1),(2) at 109–111. If that list changes, cite `lem:B-post`(a),(b) directly (`A0c_tools.tex:11–15`, backed by `A0t_tools.tex:255–270`) or include the two half-mass inequalities in Step 4. Either route survives Pod 2's Part C rewrite. Cor 2 consumes no almost-sure event, SLLN, LIL or conclusion of Theorem 3. The fixed-law comparison in A3:883–891 is a separate remark.

## Adopted cuts and savings

The four spans cover 154 lines. The 29 lines at 569–597 (setting and Lemma R statement) remain, yielding 183 in all. The checked-in PDF places the R heading at $y=520.5$ pt on page 140 and the next heading at $y=75.4$ pt on page 144 (body begins around 72.6 pt). This confirms about 3.3 pages, or 55–56 source lines per page. The estimates below use 55.5. Actual pagination and the future Lean diff require the rewritten sources.

| Cut | Old TeX lines (count) | Replacement | TeX lines saved | Pages saved | Lean lines saved | Risk | Implementation |
|---|---|---:|---:|---:|---:|---|---|
| 1. Theorem 2 statement once | 669–710 (42) | 12–16 | 26–30 | 0.47–0.54 | 0 | Low — anchors and windows | Zero-Lean citation |
| 2. Exact loss and half threshold | 711–751 (41) | 11–15 | 26–30 | 0.47–0.54 | 14–22 estimated | Medium — arbitrary tie rules | Proof route using full-space Markov |
| 3. Inheritance and witnesses | 616–658 (43) | 23–28 | 15–20 | 0.27–0.36 | 0 | Medium — full assumptions of witnesses | Zero-Lean compression |
| 4. R(o)–(d) and (i) pointer | 598–615, 659–668 (18 + 10) | 10–14 | 14–18 | 0.25–0.32 | 0 | Low — rowwise uniqueness and R(d) scope | Zero-Lean compression |
| **Total** | **154 of 183** | **56–73** | **81–98** | **1.46–1.77** | **14–22 estimated** | | **85–102 TeX lines remain** |
