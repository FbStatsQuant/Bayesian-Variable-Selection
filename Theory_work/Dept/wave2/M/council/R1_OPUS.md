# Proof Council R1 — OPUS (Opus 5.5, high)
Commit reviewed: 2b76d181
SCORE_THM_M:  9.2 / 10   (bar 8.5)
SCORE_COR_M1: 8.9 / 10   (bar 8.5; as a reduction, given Thm D and Thm S as locked)
PROMISING (Cor M1, pending Thm D / Thm S): yes
BLOCKING findings: 0

## Scope and method
I read PROOF.md v0.3 in full, the locked statements ([LS] v1.0.1 §1, §2: A3–A10, Thm D, Thm S, Thm M, Cor M1), [MPP] §3 (M-1 … M-5),
the checklist rows that apply to M, `reviews/LC_sol.md`, and the cited sources: [P1] `PROOF_v3.tex` l.35–200, `H.md` l.30–80,
`I4_SL_corollaries.md` l.18–40, and L-POST@1.0 at `5da5aea7`. I re-derived every KEY step independently (below). Hash
checks: [P1] LF-normalised sha16 `585fe943e7766bf0` (file is CRLF; raw sha differs, as RECONCILIATION T2 records), `H.md`
`1ca0d39c24eebd49`, `I4_SL_corollaries.md` `8c7f8dadd2025258`, L-POST.md at `5da5aea7` `ae4e89f0b5377bb3`. All match §0a.

**Re-derivations (all agree with the text):**
- *M0.* $\Gamma_S\succ0$ via $(a+m_S^\top b)^2+b^\top\Sigma_Sb$; (c) feasibility + uniqueness; (d) padding argument; (e) profile
  derivative $(\sigma^2_{\mathcal C}-s^2)/(2s^4)$, and law-level uniqueness via $\operatorname{Var}((b-b')^\top x)=0$. Correct.
- *F1.* (ii) $f(\lambda)\ge(n+1)\lambda/(\lambda+1)\ge(n+1)/2$ for $\lambda\ge1$; (iii) from [P1] `lem:spec`(b),(c) with
  $\gamma\le2/(n+1)$, $\|P\tilde y\|^2\le n-1$. Checked against [P1] l.90–111. Correct.
- *F2.* One finite SLLN event; $\hat\Sigma=\frac n{n-1}(\cdot)$; centred OLS $\mathrm{RSS}_S=(n-1)(s_y^2-\hat c^\top\hat\Sigma_S^{-1}\hat c)$. Correct.
- *Lemma L.* Coordinatewise Hartman–Wintner on $W_j=Z_ju$, mean zero by M0(b), variances finite by A8(a) (intercept) and A8(b)
  (slopes); slack $1/(k+1)$ per coordinate gives $2(V+1)n\log\log n$. Zero-variance coordinate handled. Correct.
- *§5.* $\pi\propto(2b_0+Q)^{-\nu}$, ratio $\ge\mathrm{RSS}^{\rm std}_S/(\mathrm{RSS}^{\rm std}_{\mathcal C}+2.02)\to\sigma^2_S/\sigma^2_{\mathcal C}>1$,
  $\nu\ge n/2$, $D_{\mathcal C}\le(n+1)^k$, $D_S\ge1$. Linear-in-$n$ decay beats $\tfrac k2\log(n+1)$. Correct; $2b_0$ correctly kept.
- *§6.* Affinity $A\cdot B(x)$; $1-A\le(\sqrt r-1)^2/(r+1)\le(r-1)^2$ (holds since $(t+1)^2(t^2+1)\ge1$); $1-AB\le(1-A)+(1-B)$.
  $\Delta=a_\Delta+(x-m)^\top\delta$ verified by expansion; $E_x\Delta^2=a_\Delta^2+\delta^\top\Sigma\delta$ (cross term vanishes);
  $a_\Delta^2\le2(\bar y-Ey)^2+2\|\bar x-m\|^2(2\|\beta^{\mathcal C}\|^2+2\|\delta\|^2)$ gives exactly $e_n+\kappa_n\|\delta\|^2$; the
  $\epsilon^2/2+\epsilon^2/2$ arithmetic in (6.2) is right. IG mean/variance $B_n/(\nu-1)$, $B_n^2/((\nu-1)^2(\nu-2))$ with
  $B_n/n\to\sigma^2_S/2=\sigma^2_{\mathcal C}/2$ for $S\supseteq T$. Raw-unit map: $X_S^\top Y_c=(n-1)\hat D_S^{-1}\hat c_{Sy}$,
  $\hat D_SH_S\hat D_S=(n+1)(n-1)\hat\Sigma_S+\hat D_S^2$, giving the displayed $\tfrac n{n+1}[\hat\Sigma_S+E_n]^{-1}\hat c_{Sy}$; spread bound
  $4|S|/((n-1)\lambda_{\min}(R)\min_j\Sigma_{jj})$ checked (two factors of 2 from F2(a), $n/(n+1)\le1$). Bias–variance identity (6.3)
  correct because $\bar\theta$ does not depend on $v$. $v$ is the response-scale variance and $b_j=\theta_j/\hat s_j$, consistent with
  [P1] `thm:T01i` ($\theta=s_y\beta_{\rm std}$, rate $b_0s_y^2$). Correct.
- *§7.* $y=\alpha_{\mathcal C}\mathbf 1+\mathbb X_T\beta^{\mathcal C}_T+u$ exactly, so both residuals are residuals of $u$; nested projections;
  $u^\top P_{\mathbb Z_S}u\le\|\mathbb Z_S^\top u\|^2/\lambda_{\min}(\mathbb Z_S^\top\mathbb Z_S)$; (7.1) constant $4(V+1)/\lambda_{\min}(\Gamma)$; $\log t\le t-1$
  with the sign remark; $\nu/(2b_0+Q_S)\le4/(1-\rho^2_{\mathcal C})$; Occam $-\tfrac d2\log(n+1)+\tfrac{|S|}2\log2$. (7.2) $\to-\infty$ for $d\ge1$. Correct.
- *One null set.* $\Omega_0$ (resp. $\Omega_0\cap\Omega_1$) is fixed before $\epsilon$; only eventual indices depend on $\epsilon$. Correct
  (no countable union needed). No Gaussian-likelihood identity of the true law appears anywhere in §2–§7 (T-15): only SLLN, LIL,
  deterministic algebra and moments of the coded (working-model) conditional posterior.
- *§7 Step 3.* L-POST item 2 (= SL0 (iii) at $q=\tfrac12$, (iv)) is stated for any probability on $2^{[p]}$ and any $S_0$, so it applies
  to $\pi$ on $2^{\mathcal C}$ with $S_0:=T$. Checked against both texts.

**Cor M1 reduction.** Under A9′ the candidate data are i.i.d. with $y=\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C}+\varepsilon_{\mathcal C}$,
$\varepsilon_{\mathcal C}\sim N(0,\sigma^2_{\mathcal C})$ independent of $x_{\mathcal C}$: this is A1 verbatim for $(x_{\mathcal C},y)$ (with an
$n$-dependent law, which [LS] §0 allows). A10 = A2 with $s=s_{\mathcal C}$; $2\le|\mathcal C|\le n^A$ = A3; A4–A6 (and A7′ for (ii)) are
assumed for the candidate problem; $f_0$ is the true joint law of the candidate data; the engine sees only $(y,X_{\mathcal C})$, so
$\Pi(\cdot\mid D_n^{\mathcal C})$ is the method's posterior on that problem with the same proof domain. Thm D / Thm S then apply
verbatim with $s_{\mathcal C}$, $b^{\mathcal C}_j$, $C_{\rm sel}(s_{\mathcal C},A)$, $j_0=\lceil(2A+1)|S_0^{\mathcal C}|\rceil+1$, candidate $n_c$, $n_\beta$.
Interfaces (I-1) (every law sequence), (I-2) (posterior on the design actually fed; nothing outside it used) and (I-3) (constants and
onsets with candidate parameters) are the right and sufficient ones. Lead-S has confirmed them; Lead-D is pending. Hence PROMISING:
yes, with status capped by Thm D and Thm S.

**Checklist (§9).** I checked every row marked "Yes" against the text (T-2, T-9, T-10, T-15, T-16, T-21, T-22, T-28, T-29, T-30, T-32,
T-34) and the N/A rows (T-1, T-19, T-20, T-27, T-31, T-33). All are correctly placed.

## Findings
| ID | Severity | Location (file:line or §) | Finding | Suggested fix |
|---|---|---|---|---|
| OPUS-1 | NON-BLOCKING | PROOF.md l.56 (§0a L-POST row), l.357, §11 item 3 | §7 Step 3 consumes L-POST@1.0 item 2, a DRAFT on another branch (`dept/theory-w2-S` @ `5da5aea7`). The step is sound: the same content is the checked SL0 (iii), (iv) (PROVED-CHECKED, and I verified it applies to any probability on $\Omega$). But the dependency is on a draft pin until §11 item 3 is closed. | Before delivery, pin the final L-POST commit (already planned), or cite SL0 (iii)/(iv) as the primary source and L-POST as the restatement. No proof change. |
| OPUS-2 | NON-BLOCKING | PROOF.md l.200–203 (F2(a)), §10 row "Lemma F2" | For Lean: the proof uses "λ_min is continuous" twice (for $G_{\mathcal C}/(n-1)\to R$ and $n^{-1}\mathbb Z_S^\top\mathbb Z_S\to\Gamma_S$). Mathlib's support for eigenvalue continuity of Hermitian matrices is thin. The elementary bound $\lambda_{\min}(A)\ge\lambda_{\min}(B)-\|A-B\|_{\rm op}$ (Rayleigh quotient, symmetric $A,B$) gives the same eventual floors and is tier 1. Continuity of the inverse at a nonsingular matrix (F2(b),(c)) is in Mathlib (`NormedRing.inverse_continuousAt`). | Optional: add one sentence in F2(a) or in §10 naming the Rayleigh-quotient perturbation bound as the Lean route. |
| OPUS-3 | NON-BLOCKING | PROOF.md §8.1 Lemma R-M1(d), l.379–381 | Implicit step: $P^*$ in Cor M1 is the law of the full data, while Thm D/S are applied to the candidate problem's law. The events involved are functions of $D_n^{\mathcal C}$ only, so their $P^*$-probability equals their probability under the law of $(x_{\mathcal C},y)$. True and obvious, but it is the one line that makes "apply Thm D verbatim" literally correct. | Optional: add half a sentence to R-M1(d): "every event in Thm D/S is $\sigma(D_n^{\mathcal C})$-measurable, so its $P^*$-probability is its probability under the candidate law." |

No other issue found. I specifically looked for, and did not find: a Gaussian-likelihood identity of the truth under A8; a dropped
$2b_0$ in the wrong direction; an LIL applied to empirically centred products; an $\epsilon$-dependent null set; a missing empty-model or
zero-variance case; a raw/standardised scale mix-up in the IG rate or the coefficient map; a mis-cited source.

## What would raise each score to the bar (if below it)
Both scores are above the bar. Thm M: 9.2 (complete and correct; a short, clean fixed-dimension argument with explicit constants;
minor points only). Cor M1: 8.9 as a reduction (R-M1 and the interfaces are correct and sufficient). Its delivered status still needs
Lead-D's confirmation of (I-1)–(I-3) and the final Thm D / Thm S proofs (§11 item 1), which this review does not assess.
