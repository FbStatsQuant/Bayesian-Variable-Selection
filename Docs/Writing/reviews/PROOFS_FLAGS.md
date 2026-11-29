# Appendix B (Proofs): flags

Each flag gives the source and line, the issue, and how the issue was typeset. The mathematics is transcribed as-is and nothing here was fixed.

- Theory sources are read from branch `dept/theory` at tip 97ad369c. Shared lemmas are in `Theory_work/Dept/wave2/shared/`, and the proofs are in `Theory_work/Dept/wave2/{D,S,M}/PROOF.md`.
- The Section 3 statements are checked against LOCK f47c99eb.
- **BLOCKING** marks a flag that blocks journal submission. It does not block this task. No flag blocks the build or the transcription.

## F1. Appendix B is not self-contained. BLOCKING (for submission)

The sources prove these results by citing earlier checked work, so Appendix B uses them without proof. Each one is typeset as a cited result in B.3 ("Results used without proof here") or as a cited item of a B.2 lemma, and is marked "not proved here".

| Paper object | Source and line | What is cited |
|---|---|---|
| Proposition B.10 (`prop:B-contract`), with its good event | D/PROOF.md l.43–50 (consumes table: Lemma T, DIST-1, locked T01) | the density-contraction result and its constants $(c_{\rm ct},C_{\rm ct},C'_{\rm ct},M_{\rm ct},n_{\rm ct})$ |
| Proposition B.11 (`prop:B-fd`), the fixed-design selection result | shared/L-T03sharp.md l.24 | its conclusions and the constant $C_{\rm fd}$ |
| Proposition B.12 (`prop:B-fd-exp`), the expectation form | S/PROOF.md l.55 | Prop. ER case (i) |
| Proposition B.13 (`prop:B-lb`), the lower bound $1-\Pi(S_0\mid D_n)\ge1/(1+\sqrt{n+1})$ | S/PROOF.md l.56 | Prop-LB |
| Proposition B.9 (`prop:B-conc`), (a)–(g): design concentration and (ND) | shared/L-DES.md l.19, l.101 | B1, B2-core, B2 |
| Proposition B.8 (`prop:B-cutoff`), E2(ii): the location of $m^\sharp_n$ | shared/L-SIZE.md §1 (Lemma E2, l.68 ff.) | E2(ii) |
| Lemma B.3 (`lem:B-scale`), equivariance R′(a′) | shared/L-SCALE.md l.28 | R′(a′) |
| Lemma B.2(c), (d), (f) (`lem:B-score`) | shared/L-SCORE.md l.48–51 | the spectral lemma, smoother (d), Cauchy interlacing |
| Lemma B.4 (`lem:B-hell`), the pointwise bound H.4 and the identity (H-id) | shared/L-HELL.md l.61, l.65 | H.4(a)–(c), H.6 |

Before submission, these need proofs in the appendix or citations to published or archived work.

## F2. $C_{\rm sel}$ is defined through a constant with no value. BLOCKING (for submission)

- **Source:** S/PROOF.md l.15 defines $c_0(s,A)=\max_{s_0\le s}\max\{4C_*,32[s_0(A+1)+2]\}$, "with $C_*$ the T03 proof constant". The same appears in shared/L-T03sharp.md l.24. No source in the proof chain gives a numerical value for $C_*$.
- **The gap:** LOCK l.219–223 and l.360–363 (Council item 3) say the supplement must give $4\sqrt{c_0}$, the definitions of $c_0$ and $C_*$, and the values 111.4 (uniform in $p$) and 49.8 ($p=n^2$). The value $c_0=775.55$ at $s=5$, $A=2$ implies $4C_*=775.55$, because $32\cdot17=544$ is smaller. That value of $C_*$ is not derived anywhere in the proofs.
- **As typeset:** eq. (B.3) (`eq:B-csel`, Section B.3) gives $C_{\rm sel}$ and $c_0$ exactly as in S/PROOF.md, and says "$C_{\rm fd}$ is a numerical constant of the proof of Proposition B.11". The values 111.4 and 49.8 are **not** printed, because no transcribed proof supports them.
- **Decision needed (Writing/HQ):** either take $C_*$ and the two values from the T03 record with a citation, or drop the promise in LOCK note (1).

## F3. The $\abs{\mathcal C}=2$ counterexample after Cor M1 has no proof. BLOCKING (for submission)

- **Source:** 03_theory.tex l.568 (LOCK text) says an explicit threshold in (ii) is needed, citing an example with $\abs{\mathcal C}=2$ and one signal. Neither M/PROOF.md nor any shared lemma proves it.
- **As typeset:** Section 3 is unchanged. Appendix B does not mention the example.
- **Decision needed:** prove it, cite it, or soften the sentence to a remark without a claim.

## F4. The expectation form of Thm S(b) is proved but not stated in Section 3

- **Source:** S/PROOF.md l.41–43 (note (7)) and Step 6, l.181–207. They prove $\E^*\{1-\Pi(S_0\mid D_n)\}=O(r_n)$.
- **As typeset:** Section B.6 has a paragraph and Proposition B.20 (`prop:B-S-exp`), labelled "the expectation form of Theorem 3.3(b)". Section 3 does not state it. The appendix adds no claim to Section 3.
- **Decision needed:** either state the result in Section 3 (a LOCK change) or keep it as an appendix-only proposition.

## F5. A notation clash between Sections 1 and 3 on $x_j$

- **Source:** 01_model.tex l.53 and l.141 use $x_j$ for the $j$-th **column** of $X$, with $\norm{x_j}^2=n-1$. Section 3 (LOCK) uses $x_j$ for the $j$-th **coordinate** of the generic row $x$, as in $\Var(x_j)$ and $\operatorname{sd}(x_j)$.
- **As typeset:** Appendix B follows Section 3. Columns are $X_j$ (and $\Xr_j$ for raw columns), and $x_j$ is a coordinate. The notation table says this.
- **Decision needed:** Section 1 needs a symbol change ($x_j\to X_j$). That is outside this task and Section 1 was left as it is.

## F6. A definition of $\hat\Sigma^\zeta$ was supplied

- **Source:** shared/L-FLOOR.md l.109 writes $G_T=n\Lambda_T\hat\Sigma^z_T\Lambda_T$. It does not define $\hat\Sigma^z$, and L-DES writes $\hat\Sigma^\zeta$ for the same matrix.
- **As typeset:** one symbol, $\hat\Sigma^\zeta$, is used throughout. It is defined in Section B.3 (05c l.77) as $\hat\Sigma^\zeta:=n^{-1}\sum_i(\zeta_i-\bar\zeta)(\zeta_i-\bar\zeta)^\top$, with $\zeta_i$ the standardised rows ($\zeta_j=(x_j-\E x_j)/\operatorname{sd}(x_j)$, Section 3). This definition is my reading of B2 and is the only definition I added. $\Lambda_T$ was renamed $\Theta_T$, because $\Lambda$ is the loading matrix in Section 3.
- **Check needed:** Theory should confirm that this definition matches the one meant in B2.

## F7. $\varepsilon$ means both noise and tolerance, and $K$ both the cap and a tail constant

- **Source:** The Section 3 remark `rem:th-thresholds` (LOCK) uses $\varepsilon$ as a tolerance and $K_\varepsilon$ as a tail constant. In Section 3, $\varepsilon$ is also the noise and $K$ is the model-size cap (eq:space).
- **As typeset:** Section 3 is unchanged, and the adviser's proposed edit $K_\varepsilon\to C_\eta$ was declined because it would change a LOCK statement. Appendix B keeps $\varepsilon$ and $K_\varepsilon$ only where it proves that remark (B.6, Step 4: $K_\varepsilon:=K^\circ_{\varepsilon/2}$). Everywhere else in B, tolerances are $\eta$ ($K_\eta$, $N_\eta$ in `lem:B-unif`).
- **Decision needed:** a symbol-only edit to the Section 3 remark, if wanted, is a LOCK edit.

## F8. $\pis{S}$ is used for the candidate posterior in B.7

- **Source:** M/PROOF.md §1 writes $\pi(S)$ for $\Pi(S\mid D^{\mathcal C}_n)$, the posterior run on the candidate predictors only.
- **As typeset:** Section B.7 defines $\pis{S}:=\Pi(S\mid\Dn^{\mathcal C})$ (05g l.66) and says it is local to B.7. In B.5 and B.6, $\pis{S}=\Pin{S}$ is the full-data posterior (notation table). These are one symbol with two scopes, and each is declared.
- **Decision needed:** a separate symbol, if wanted, such as $\Pi^{\mathcal C}(S)$.

## F9. Sampler symbols from Section 1 are avoided in Appendix B

Section 1 uses $\omega$, $\xi$, $\Xi$, $\psi$ and $\ell$ for the sampler (particles, moves and weights). Appendix B does not use these letters for proof objects. The source letters were renamed:

- L-SIZE $\omega\to\varrho$;
- the $\xi$ dummy in S Step 3 $\to\mathsf X$;
- M's sample point $\omega$ is written out.

This needs no decision. It is recorded so that later edits keep the separation.

## Omitted source material (not flags; recorded for completeness)

The following were left out as provenance or commentary. No step of a proof depends on them.

- Lean notes, checklists and consumes tables.
- D: §2.3–2.4, the §4 commentary, the §6.1–6.4 remarks, and the orientation bound for $M_{0\star}$.
- L-SIZE-1a and L-SIZE-S.
- L-RAND (T) and (Q).
- L-T03♯ (ii) and (iii).
- S: the §5 remarks and the route-deviation text.
- M: the KL remark.
