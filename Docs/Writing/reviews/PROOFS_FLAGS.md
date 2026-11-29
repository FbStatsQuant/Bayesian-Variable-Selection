# Appendix B (Proofs): flags

Each flag gives the source and line, the issue, and how the issue was typeset. The mathematics is transcribed as-is and nothing here was fixed. F1–F9 date from the transcription; F10–F18 and the lines marked "added in review round 1" come from the feedback round (see PROOFS_R1.md).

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
| Proposition B.7 (`prop:B-cutoff`), E2(ii): the location of $m^\sharp_n$ | shared/L-SIZE.md §1 (Lemma E2, l.68 ff.) | E2(ii) |
| Lemma B.3 (`lem:B-scale`), equivariance R′(a′) | shared/L-SCALE.md l.28 | R′(a′) |
| Lemma B.2(c), (d), (f) (`lem:B-score`) | shared/L-SCORE.md l.48–51 | the spectral lemma, smoother (d), Cauchy interlacing |
| Lemma B.4 (`lem:B-hell`), the pointwise bound H.4 and the identity (H-id) | shared/L-HELL.md l.61, l.65 | H.4(a)–(c), H.6 |

Before submission, these need proofs in the appendix or citations to published or archived work.

**Added in review round 1 (reviewer note, decision for the manager).** Four of these items have proofs of a few lines: Lemma B.2(c), (d) and (f), and the pointwise bound of Lemma B.4(a). The round-1 Fable review sketches each one. Printing them would leave only Propositions B.7 and B.9–B.13 and Lemma B.3 R′(a′) as cited. They were not added, because they are not in the sources and adding a proof is outside a transcription task.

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
- **As typeset:** Section B.6 has a paragraph and Proposition B.21 (`prop:B-S-exp`), labelled "the expectation form of Theorem 3.3(b)". Section 3 does not state it. The appendix adds no claim to Section 3.
- **Decision needed:** either state the result in Section 3 (a LOCK change) or keep it as an appendix-only proposition.

## F5. A notation clash between Sections 1 and 3 on $x_j$

- **Source:** 01_model.tex l.53 and l.141 use $x_j$ for the $j$-th **column** of $X$, with $\norm{x_j}^2=n-1$. Section 3 (LOCK) uses $x_j$ for the $j$-th **coordinate** of the generic row $x$, as in $\Var(x_j)$ and $\operatorname{sd}(x_j)$.
- **As typeset:** Appendix B follows Section 3. Columns are $X_j$ (and $\Xr_j$ for raw columns), and $x_j$ is a coordinate. The notation table says this.
- **Decision needed:** Section 1 needs a symbol change ($x_j\to X_j$). That is outside this task and Section 1 was left as it is.

## F6. A definition of $\hat\Sigma^\zeta$ was supplied

- **Source:** shared/L-FLOOR.md l.109 writes $G_T=n\Lambda_T\hat\Sigma^z_T\Lambda_T$. It does not define $\hat\Sigma^z$, and L-DES writes $\hat\Sigma^\zeta$ for the same matrix.
- **As typeset:** one symbol, $\hat\Sigma^\zeta$, is used throughout. It is defined in Section B.3 (05c l.86) as $\hat\Sigma^\zeta:=n^{-1}\sum_i(\zeta_i-\bar\zeta)(\zeta_i-\bar\zeta)^\top$, with $\zeta_i$ the standardised rows ($\zeta_j=(x_j-\E x_j)/\operatorname{sd}(x_j)$, Section 3). This definition is my reading of B2 and is the only definition I added. $\Lambda_T$ was renamed $\Theta_T$, because $\Lambda$ is the loading matrix in Section 3.
- **Check needed:** Theory should confirm that this definition matches the one meant in B2.

## F7. $\varepsilon$ means both noise and tolerance, and $K$ both the cap and a tail constant

- **Source:** The Section 3 remark `rem:th-thresholds` (LOCK) uses $\varepsilon$ as a tolerance and $K_\varepsilon$ as a tail constant. In Section 3, $\varepsilon$ is also the noise and $K$ is the model-size cap (eq:space).
- **As typeset:** Section 3 is unchanged, and the adviser's proposed edit $K_\varepsilon\to C_\eta$ was declined because it would change a LOCK statement. Appendix B keeps $\varepsilon$ and $K_\varepsilon$ only where it proves that remark (B.6, Step 4: $K_\varepsilon:=K^\circ_{\varepsilon/2}$). Everywhere else in B, tolerances are $\eta$ ($K_\eta$, $N_\eta$ in `lem:B-unif`).
- **Added in review round 1:** the tolerance is $\varepsilon$ in B.6 (it proves the remark, which uses $\varepsilon$) and $\epsilon$ in B.7 (it proves Theorem 3.6(i), which uses $\epsilon$). Each follows its Section 3 statement, so the two proofs use different letters for a tolerance.
- **Decision needed:** a symbol-only edit to the Section 3 remark, if wanted, is a LOCK edit. One letter for every tolerance would need that edit.

## F8. $\pis{S}$ is used for the candidate posterior in B.7

- **Source:** M/PROOF.md §1 writes $\pi(S)$ for $\Pi(S\mid D^{\mathcal C}_n)$, the posterior run on the candidate predictors only.
- **As typeset:** Section B.7 defines $\pis{S}:=\Pi(S\mid\Dn^{\mathcal C})$ (05g l.77) and says it is local to B.7. In B.5 and B.6, $\pis{S}=\Pin{S}$ is the full-data posterior (notation table). These are one symbol with two scopes, and each is declared.
- **Decision needed:** a separate symbol, if wanted, such as $\Pi^{\mathcal C}(S)$.

## F9. Sampler symbols from Section 1 are avoided in Appendix B

Section 1 uses $\omega$, $\xi$, $\Xi$, $\psi$ and $\ell$ for the sampler (particles, moves and weights). Appendix B does not use these letters for proof objects. The source letters were renamed:

- L-SIZE $\omega\to\varrho$;
- the $\xi$ dummy in S Step 3 $\to\mathsf X$;
- M's sample point $\omega$ is written out.

This needs no decision. It is recorded so that later edits keep the separation.

## F10. The threshold sentence of Proposition B.11 against the argument of Lemma B.17

- **Source:** shared/L-T03sharp.md l.37 says the thresholds of the $O_P$ statements depend on the class constants. shared/L-RAND.md l.6, l.16 and l.37 then get uniformity over the class by a subsequence (diagonal) argument.
- **The issue:** if the thresholds depend on the constants alone, the bound is already uniform and the subsequence argument is not needed. If the cited result holds one sequence at a time, the sentence is too strong. The source has both.
- **As typeset:** Proposition B.11 keeps the sentence (05c l.168) and Lemma B.17 keeps the subsequence argument (05d, Steps 1–3). Nothing was changed.
- **Check needed (Theory):** say which reading the cited proof supports.

## F11. The remark that the coded truth is unaffected by the scale reduction

- **Source:** shared/L-SCALE.md l.106.
- **The issue:** under $\tilde y^{\mathrm r}=(\yr-a_\circ)/\sigma_\circ$ the coefficients of the transformed problem are $\bstar/\sigma_\circ$, so the coded truth $\DX\bstar$ and the signal $\mu$ of the transformed problem carry the factor $1/\sigma_\circ$. The remark says quantities that depend on the design alone, "such as $\vartheta^*$", are unaffected. The proof of Theorem 3.3 makes the replacement explicitly (05f, opening reduction), so no step depends on the remark.
- **As typeset:** the remark is kept as in the source (05b l.188–190).
- **Check needed (Theory):** reword the remark.

## F12. $R_m$ is written for every integer $m$, but its terms need $k\ge0$

- **Source:** shared/L-SIZE.md l.37–39.
- **The issue:** for $m<-1$ the sum $\sum_{k=m+1}^{K}$ has terms with negative $k$, where $\binom pk w(k)$ is not defined by (1.5). The cutoff $m^\sharp_n$ takes the minimum over $m\ge\sz$, so the proofs use $m\ge0$ only.
- **As typeset:** as in the source (05c l.30). The lower limit was not changed to $\max(0,m+1)$.

## F13. Clause (W) of Lemma B.14 allows every $t\le M\log n$

- **Source:** shared/L-DES.md l.84.
- **The issue:** $m_n(t)$ is negative for very negative $t$, while (ND; $c_D,m$) is stated for $m\ge0$. The proof of Theorem 3.1 uses $t\ge M_{0\star}\log n>0$ only.
- **As typeset:** as in the source (05d l.42). The range was not narrowed to $0\le t\le M\log n$.

## F14. (R-a): constants that depend on $\sigma_*^2$, with $\sigma_*$ allowed to change with $n$

- **Source:** D/PROOF.md §2.1–2.2.
- **The issue:** the contraction constants depend on $\sigma_*^2$, and (R-a) says the bound holds for laws whose $\sigma_*$ may change with $n$. A common threshold over an unbounded set of variances does not follow from constants at fixed values. The proof of Theorem 3.1 first reduces to unit noise by Lemma B.3 and uses the constants at $\sigma_*^2=1$ only, so the conclusion does not rest on the wider reading.
- **As typeset:** (R-a) is kept as in the source (05e l.13). A sentence of mine that repeated it after Proposition B.10 was removed in round 1.
- **Check needed (Theory):** qualify (R-a) by "at fixed values of the listed parameters".

## F15. Lemma B.14(ii): the centred-covariance consequence

- **Source:** shared/L-FLOOR.md l.109–113; shared/L-DES.md (B2).
- **The issue:** the event $\mathcal E_2(q)$ bounds $n^{-1}\sum_i(a+w^\top\zeta_i)^2$ from below for every $a$. The "in particular" step to the centred sample covariance needs the choice $a=-w^\top\bar\zeta$, and then drops the term $a^2\ge0$. The source does not say this. The source also multiplies a vector "padded to $\R^p$" by $\abs T\times\abs T$ matrices.
- **As typeset:** the "in particular" step is as in the source (05d l.28). The padded vector was made exact as a notation fix (the vector is in $\R^T$, and its zero extension is used in the event; 05d l.145–146). No step was added.

## F16. $\bbmin$ is not defined when $\Sz=\emptyset$ (Section 3, LOCK text)

- **Source:** 03_theory.tex l.54 and l.123. Theorem 3.1 allows $\sz=0$, and $\bbmin$ is a minimum over $\Sz$.
- **As typeset:** Section 3 is unchanged. The appendix uses $\bbmin$ only with $\sz\ge1$.
- **Decision needed:** a convention for the empty set is a LOCK edit.

## F17. Assumption A8: "the cap equals $\abs{\mathcal C}$ for $n\ge2\abs{\mathcal C}$" (Section 3, LOCK text)

- **Source:** 03_theory.tex l.429.
- **The issue:** in a finite sample a candidate column can be constant even when $\Var(x_{\mathcal C})$ is nonsingular (for example with binary predictors). Then $p_{\mathrm{ret}}<\abs{\mathcal C}$ and the cap is smaller. Lemma B.24(a) shows the equality holds for all large $n$, almost surely, and the proof of Theorem 3.6 uses it in that form only (05g, "The posterior" paragraph and Lemma B.24(a)).
- **As typeset:** Section 3 is unchanged. The appendix states the equality on the event that all columns are retained.
- **Decision needed:** qualify the sentence in Section 3 (a LOCK edit).

## F18. Notation in Section 3 that the definition audit marks, and that needs a LOCK edit to change

The round-1 audit (Astra) checked every symbol of Section 3 and Appendix B. The items below are in Section 3. They were not changed, because Section 3 must match the LOCK text. None changes a statement.

- Used before its definition: $\P^*$, $r_n$, $A$ and Assumptions A3, A4, A5, A7′, A9′ (the summary table and the setting paragraph cite them ahead); $C_q$ (Theorem 3.1 points forward to the remark).
- One letter, two meanings inside Section 3: $y$ (scalar argument of a density; standardised response vector); $\yr$ (generic response; sample vector); $\varepsilon$ (noise; tolerance; see F7); $\mu$, $\sigma^2$ (arguments of $\phi$; later the signal and a posterior draw); $m$, $\Lambda$ (location and loadings of the factor example); $\gamma$ (extended-BIC parameter at l.302; omitted-signal slopes at l.508); $V$ (a set of candidates at l.533); $g$ (a second density at l.76); $c_1$ (a constant of a cited paper).
- Appendix B avoids each clash on its own side: after round 1 it does not use $\Lambda$, $\gamma$ or $V$ for a new object (see the renamed-symbol list in the handback). It still writes $g$ for the eigenvalue floor of Lemmas B.2(f) and B.23 and $g_0$ for the design constant, as the sources do, and it keeps $\mu$, $\sigma^2$, $y$, $\yr$ with the Section 3 meanings.
- Section 3 does not restate two links to Section 1: that its $p$ is the number of columns of $\Xr$ before removal, and what the data tuple $\Dn$ is. Table B1 gives both.
- $x_j$ is a coordinate and $x_i$ is a row (the index letter tells them apart; B.1 now says so). $\zeta_j$ and $\zeta_i$ follow the same rule.
- The appendix rebinds $x:=x_{\mathcal C}$ and $p\to p_{\mathcal C}$ in B.7, and $\bstar\to\bstar/\sigs$ inside the unit-noise reduction of B.6. Each rebinding is declared where it starts (B.1; 05g setting; 05f opening).

## Omitted source material (not flags; recorded for completeness)

The following were left out as provenance or commentary. No step of a proof depends on them.

- Lean notes, checklists and consumes tables.
- D: §2.3–2.4, the §4 commentary, the §6.1–6.4 remarks, and the orientation bound for $M_{0\star}$.
- L-SIZE-1a and L-SIZE-S.
- L-RAND (T) and (Q).
- L-T03♯ (ii) and (iii).
- S: the §5 remarks and the route-deviation text.
- M: the KL remark.
- M: the closing prose rule on the words "stand-in" and "cancelled effect" (M/PROOF.md l.410–413). It was typeset before round 1 as "Reading of the claims" and removed in round 1, because it repeats the last paragraph of Section 3.5.
- M: four audit-style asides were shortened in round 1 (the sign of $Q_S-Q_{\mathcal C}$ and the role of $2b_0$; "rational $\epsilon$ plus monotonicity"; "automatic" for $\E u^2<\infty$). The proof steps are unchanged.
- L-T03♯ l.27–30: the bound $\Pi(S\supsetneq\Sz)=O_P(r_n)$ without beta-min. Proposition B.11 states only the two conclusions that B.6 uses, and its title says so.
- S: the sentence that the last term of $n'_\varepsilon$ is not used separately (S/PROOF.md, Step 4). The term itself is kept.
