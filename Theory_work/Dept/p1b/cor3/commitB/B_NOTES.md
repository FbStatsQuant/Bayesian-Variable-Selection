# Commit B staging: notes

**Base:** commit A `Manuscript/jrssb_draft/appendix/A5_cor3.tex` (7a667e7e9; worktree at a56944921, A5 unchanged since).
**Staged file:** `commitB/A5_B.tex`. **Patch:** `commitB/B_PATCH.diff` (6 hunks). Nothing outside `commitB/` was touched.

**r2 (2026-12-09).** After the Lean verifier's notes, A5 gained one sentence at the end of (II-b) Step 2 (d) (A5 enters
through $n_{C_q+1}$); `A5_B.tex` is now 752 lines and `B_PATCH.diff` is regenerated against `origin/main`. Details:
`R2_NOTES.md`. The line counts and builds in §2–3 below are those of r1.

**Invariant held.** `sections/`, `B_assumptions.tex` and `B2_result_remarks.tex` are untouched. No constant or index
printed there changes. No `\ref{A5:PZ}`, `\ref{A5:SB}` or `\ref{A5:ID}` exists outside A5 (grep of `Manuscript/`).

## 0. Items: done or skipped

| item | status | net source lines |
|---|---|---:|
| (1) (II-b) Step 2 → Lean route (`IIb_STEP2.tex` spliced verbatim) | **done** | −10 |
| (2a) (I-b) Step 3 → normal equations + uncentred Chebyshev | **done**, plus a same-length fix in N5(b) | −3 |
| (2b) `A5:C`(ii) as an upper bound | **skipped** (reason below) | 0 |
| B1 PZ folded into HL | **done** | −8 |
| B2 SB folded into ID | **done** (with B3, one hunk) | −11 (B2+B3) |
| B3 ID as "for every ε there is η(ε)" | **done** | (in the line above) |
| reading "Headline and fitted intercept" | "In the setting of Lemma ID" → "In the proof of Lemma ID" (`K_0`, `η`, `h` now live there) | 0 |

**Why (2b) is skipped.** Lemma C(ii) has two clauses: the second-moment identity and the covariance identity
$\mathrm{Cov}(\beta_S\mid S,\Dn)=\E[v]\,n\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}$. Remark 7 / Lemma N5(a) cites C(ii) for
the covariance and takes its limit, so it needs the equality. An upper bound gives no limit. The other uses are (I-b)
Step 2 (the definition of $W_{n,S}$) and the new (II-b) Step 2. Both would work with ≤. Remark 1 and N4 use (P2)
directly, not C(ii). The ruling's condition ("only if no other A5 text uses the equality") therefore fails. Changing
only the moment display to ≤ would save 0 lines. It would also not match Lean, whose `postProbCond_le_of_wsq` is a
Markov form with factor 2 and floor λ (D-PC1), not "≤ with the exact trace". This matches plan §2.3 R01/R02.

**(2a) and the other uses of Step 3.** Two passages relied on the old Step 3:
- **N5(b).** It cited "the decomposition of Step 3" and its $\OP(1/n)$ for $(\bar x_S-m_S)\bar u$. N5(b) now writes
  the identity $(n-1)\hat c_{Su}=\sum_i\tilde x_{iS}u_i-n(\bar x_S-m_S)\bar u$ inline and adds "(Chebyshev for
  $\bar x_S$, $\bar u$)". The number of source lines is unchanged, and the N5 statement is untouched.
- **Remark 5 afterword** ("Step 3 … is the only use of A8(b); under A8(a) alone the argument gives only
  $\hat c_{Su}\to0$"). This is still true: the new Step 3 keeps $X_S^\top u=(n-1)\hat D_S^{-1}\hat c_{Su}$, and A8(b)
  enters only through the Chebyshev variances. No edit.

Neither passage is broken, and the step is 3 lines shorter.

## 1. Old → new step map

| old (commit A) | new (B) | change | ruling |
|---|---|---|---|
| Lemma `A5:PZ` (statement + proof, A l.143–150) | 2 lines inside the proof of `A5:HL` (Cauchy–Schwarz in place) | folded; label removed | plan B1 |
| Lemma `A5:SB` (statement + proof, A l.190–206) | first paragraph of the proof of `A5:ID`, headed *Small ball.* ($\Gamma\succ0$, $\lambda_\Gamma$, $t_0$, $\rho_0$, $p_0$ defined there) | folded; label removed | plan B2 |
| Lemma `A5:ID` statement: $\eta_0$, $K_0$, display $\norm{b-\bC}^2+(a-\alpha)^2\le K_0^2\eta^2$, $\abs{v-\sigC^2}\le8\sigC^2\eta$, "In particular … take $\eta(\epsilon)$=…" | statement: "for every $\epsilon>0$ there is $\eta(\epsilon)>0$ such that $d_H\le\eta(\epsilon)$ gives $\norm{b-\bC}_2\le\epsilon$, $\abs{v-\sigC^2}\le\epsilon$, $\abs{a-\alpha_{\Cc}}\le\epsilon$"; $\eta_0$, $K_0$, the $K_0^2\eta^2$ bound and $\eta(\epsilon)=\min\{\eta_0,\epsilon/K_0,\epsilon/(8\sigC^2)\}$ move to the proof, under *Identifiability.* | reworded; all three bounds kept, intercept included | plan B3 |
| Reading, "In the setting of Lemma ID, $\E_x\Delta^2\le\lambda_{\max}(\Gamma)K_0^2\eta^2$" | "In the proof of Lemma ID, …" | wording | plan B3 |
| (I-b) Step 3: C(iv) **second** display; last two terms $O(1/n)$ via $A_n^{-1}\to\Sigma_S^{-1}$ (SL(a),(e)); centred decomposition of $(n-1)\hat c_{Su}$; Chebyshev on $(x_{iS}-m_S)u_i$; $n(\bar x_S-m_S)\bar u=\OP(1)$ | (I-b) Step 3: C(iv) **first** display (normal equations) $H_S(\bar\theta_S-\theta^\circ)=nX_S^\top u-(G_S+I)\theta^\circ$; $X_S^\top u=(n-1)\hat D_S^{-1}\hat c_{Su}=\hat D_S^{-1}(\sum x_{iS}u_i-\bar x_S\sum u_i)$; uncentred Chebyshev on $x_{ij}u_i$ and $u_i$ (A8(b)); SL(a),(c): $\bar x_S=O(1)$, $\hat s_j^2\in[\Sigma_{jj}/2,2\Sigma_{jj}]$, $\norm{(G_S+I)\theta^\circ}=O(n)$, $H_S\succeq\tfrac12n^2\lmin(R)I$; hence $\norm{\bar\theta_S-\theta^\circ}=\OP(n^{-1/2})$ | replaced (13 → 10 lines); step number and head unchanged; A8(b) still enters only here | HQ ruling (2a) |
| N5(b): "By C(iv) and the decomposition of Step 3 …; second term $\OP(1/n)$" | "By C(iv) and $(n-1)\hat c_{Su}=\sum\tilde x_{iS}u_i-n(\bar x_S-m_S)\bar u$ …; second term $\OP(1/n)$ (Chebyshev for $\bar x_S$, $\bar u$)" | consequential wording; statement frozen | HQ ruling (2a) |
| (II-b) Step 2: preamble with bullet list; (a) Floor, (b) Reduction, (c) Sampling error, (d) Prior shrinkage, (e) Spread, (f) Together (with $C_R$, Markov, $K_\varepsilon$) | preamble; (a) Design, (b) Noise event, (c) Bound on the event (*Centre*, *Spread*, *Together*), (d) Conclusion | replaced verbatim by `IIb_STEP2.tex` (the detailed map is in `IIb_STEP2_NOTES.md` §1) | HQ ruling (1) |

**Splice check (1).**
- *Step 1 → Step 2.* Step 1 defines $R_n$ (`A5:tv`; $R_n:=0$ off defined posteriors). Step 2 bounds that $R_n$ and
  cites (P1), C(i), C(ii), C(iv), `A5:exact`, B-des, B-gram, B-window (r2: where A5 enters), A2:scalar, A2:chisq,
  A3:R(a) and T1s:null. All of them resolve.
- *Step 2 → Step 3.* Step 3 reads "By `A5:tv`, $\delta_n=\OP(r_n)$ and Step 2 …" and "starting indices are those of the
  input and of Step 2". Step 2 now ends with "from the index $\max\{n_{C_q+1},n_R\}$ on", so the two agree.
- *Lemma N4(ii).* Its proof cites "the event $\mathcal E$ of Section `A5:IIb`" and $\sd(x_j)^2/\hat s_j^2\ge\tfrac12$.
  $\mathcal E=\mathcal E^+_{\rm des}(q_n(1))$ is still defined in the Step 2 preamble, and (a) Design gives
  $\tfrac12\le\hat s_j^2/\Var(x_j)\le2$ and $\norm{X_j}^2=n-1$, which N4(ii)'s bound $\lambda_{\max}(G_T)\le(n-1)\abs T$
  uses. All of these are defined.
- Lemma `A5:N` is no longer used by (II-b) Step 2 (old (d) used it). It is still used by (II-a), (II-b) Step 3 and the
  remarks.

## 2. Line counts (A vs B)

| | source lines (`wc -l`) | rendered text lines of §A.6 (pdftotext, `app:cor3` → `app:thm4`) | pages |
|---|---:|---:|---|
| A (commit A) | 783 | 566 | §A.6 on pp. 114–126; whole PDF 177 pp |
| B (staged) | 751 | 557 | §A.6 on pp. 114–126; whole PDF 177 pp |
| Δ | **−32** | **−9** (≈ 0.2 pp) | page count unchanged; §A.7's heading moves up on p. 126 (20 vs 5 lines of A.7 on that page) |

Per item (source lines): B1 −8, B2+B3 −11, (2a) −3, (1) −10, reading 0, N5(b) 0.

The rendered gain is smaller than the source gain because B1–B3 and (2a) mostly drop short lines and environment
overhead. (II-b) Step 2 is about the same length in words (see `IIb_STEP2_NOTES.md` §2).

## 3. Build (splice-build)

I copied `Manuscript/jrssb_draft` to the scratchpad, replaced A5 with `A5_B.tex`, and ran
pdflatex → bibtex → pdflatex ×2. The commit-A baseline was built the same way.

| | errors (`^!`) | undefined refs/cites | multiply-defined labels | overfull boxes | pages |
|---|---:|---:|---:|---:|---:|
| A | 0 | 0 | 0 | 4 | 177 |
| B | 0 | 0 | 0 | 4 | 177 |

§A.6 runs from `app:cor3` (A.6, p. 114) to `app:thm4` (A.7, p. 126) in both builds. The subsection is A.6 in
`main.aux`; the brief calls it §A.5. The 177-page figure is from this build; the "182 → 180 pp" in commit bf4ffe4c7
came from a different build.

## 4. Lock-list ids touched (THEORY_LOCKS at `origin/lean/cor3` f67c9f81b)

| id | what | change | ruling |
|---|---|---|---|
| L30 | label `A5:PZ` | **removed** | plan B1 |
| S07 | `Hl.lemma_A5_PZ` ↔ A5:PZ | paper side gone; it becomes a Lean helper with no paper label (Lean keeps it) | plan B1 |
| R17 | `Hl` A5:PZ non-Borel form | the paper anchor is now the HL proof | plan B1 |
| L32 | `A5:HL` | statement unchanged; the proof gains 2 lines (PZ in place); C_L, 1/(29L²) and 8 unchanged | plan B1 |
| K26 | HL internal numerals | 512, 1.582, 810, 1620 and 25920 unchanged | plan B1 (no change) |
| L33 | label `A5:SB` | **removed** | plan B2 |
| S10 | `Hl.lemma_A5_SB` ↔ A5:SB | paper side gone; it becomes a Lean helper with no paper label (Lean keeps it) | plan B2 |
| L34 | `A5:ID` | label kept. Content now: "for each ε > 0 an η(ε) > 0 such that d_H ≤ η(ε) gives ‖b−β^𝒞‖₂ ≤ ε, \|v−σ²\| ≤ ε, \|a−α\| ≤ ε". This is exactly the lock text, with the paper's intercept clause | plan B3 |
| S11 | `Hl.lemma_A5_ID` | the Lean statement now matches the paper statement minus the intercept clause | plan B3 |
| R18 | ID fidelity | **narrowed**: the explicit η₀, K₀ and η(ε) formula are now in the proof, not the statement. The only remaining statement difference is the intercept clause (kept for B2 remark 8) | plan B3 |
| I17 | (I-b) Step 3 | content replaced: normal equations + floor + uncentred Chebyshev. Step number kept; A8(b) still enters only here | **HQ ruling (2a)** |
| I12 | A5:C(iv) | statement unchanged. (I-b) Step 3 now uses the first display (θ-level), which is the one Lean formalises (`Hmat_mulVec_slabMean_sub`). The second display is still used by N5(b) | HQ ruling (2a) (use only) |
| I13 | A5:SL letters | (I-b) Step 3 now cites SL(a), (c) instead of SL(a), (e). The lock note "Step 3 cites the limits of A_n⁻¹ and D̂_S²" becomes "Step 3 cites x̄ → m, ŝ_j² bounds and λ_min(G_S) ≥ nλ_min(R)/2" | HQ ruling (2a) |
| I23 | (II-b) Step 2 | items (a)–(f) become (a) Design, (b) Noise event, (c) Bound on the event, (d) Conclusion; the lock's hypothesis list is kept, but it is not exhaustive: A5 enters through $n_{C_q+1}$ (Lean: `design_step`/`ldes_window`), and the r2 text says so; A7′(b) unused (now stated) | **HQ ruling (1)**; r2 (verifier note a) |
| K19 | starting index of (II-b) item 3 | form unchanged, $\max\{n_{C_q+1},n_R\}$; paper $n_R=\max\{4,2s,n_B,n_\varepsilon\}$ now explicit. It differs from Lean's `nR` (both law-free; `LEAN_MEMO.md`, "Constant correspondence") | HQ ruling (1) |
| K22 | $C_R$, $K_\varepsilon$ | $C_R$, $E[R_n1_{\mathcal E}]\le C_R$, Markov and $K_\varepsilon$ removed; replaced by $K_R=K(t_\varepsilon)$ (= `Kdet`) and the union bound; floor $(n-1)\varphi^2/4$ (details: `IIb_STEP2_NOTES.md` §7) | HQ ruling (1) |
| I10, S14, R01 | A5:C(ii) | **unchanged** ((2b) skipped) | — |
| K21, I22, I24 | $R_n$ form, (II-b) Steps 1 and 3 | unchanged | — |

The lockcheck tool locks the letters `\noindent(a)`–`(f)` of (II-b) Step 2. With (1) these become (a)–(d), so the
checker list must be updated when commit B is applied. This is expected under the HQ ruling. I did not run lockcheck;
A5 was not touched.

## 5. Label map

| label | A | B |
|---|---|---|
| `A5:PZ` (lock L30) | Lemma A.71 | **removed** (B1) |
| `A5:SB` (lock L33) | Lemma A.74 | **removed** (B2) |
| all other `A5:*` labels | — | kept (no new labels) |

## 6. Lemma A.k number shift (from `main.aux`, A vs B)

The theorem counter is shared across Appendix A (lemmas and propositions). Every number from A.71 on shifts:

| label | A | B |
|---|---|---|
| `A5:M4` | A.72 | A.71 |
| `A5:HL` | A.73 | A.72 |
| `A5:ID` | A.75 | A.73 |
| `A5:Q` | A.76 | A.74 |
| `A5:C` | A.77 | A.75 |
| `A5:SL` | A.78 | A.76 |
| `A5:N2` | A.79 | A.77 |
| `A5:SH` | A.80 | A.78 |
| `A5:N4` | A.81 | A.79 |
| `A5:N5` | A.82 | A.80 |
| all of §A.7 and later in Appendix A (`A6:lem0` A.83 … `A7:propX` A.105) | A.83–A.105 | A.81–A.103 (−2) |

Equation numbers (A.33–A.39) and section numbers are unchanged. No lock entry cites a printed A.k number. The
Lean-side "Lemma A.k" hits (`tasks/SHORT/REUSE_MAP.md`) are THM2's own local numbering and are unaffected.
