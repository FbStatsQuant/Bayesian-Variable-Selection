# Three mild points: address or leave? (HQ Fable adviser, 2026-12-01)

Read-only. Read: `LOCKED_STATEMENTS.md` v1.0.1, `wave2/S/PROOF.md` and `shared/L-T03sharp.md` at `origin/dept/theory` 1f578c81; the paper's `03_theory.tex`, `02_simulations.tex`, `05g_proof_M.tex` at `origin/writing/main` 0fd2cb7c; the Song & Liang text copy; `cite_audit/CITE_AUDIT.md`. Numbering as in the advisor brief. **UNVERIFIED** = my own derivation, or recalled from memory and not checked against the paper.

## Verdicts

| Point | Verdict | Cost | Risk |
|---|---|---|---|
| 1. Candidates fixed in advance (Thm 3, Cor 2) | **ONE SENTENCE** | 0.25 day | none |
| 2. Extra $\tfrac12\log n$ in the beta-min | **LEAVE** (the text already answers it) | 0 | none |
| 3. Fixed floor $\varphi^2$ in A7′(a) | **ONE SENTENCE** (designs where it holds) | 0.25–0.5 day | none |

None is a real weakness for Ann. Statist., JASA, JRSS-B or Biometrika. No new result and no changed assumption is needed.

## 1. Candidates fixed in advance

- **In the paper.** The motivation is "a panel of predictors chosen in advance" (`03_theory.tex:400–401`); A9′ and Cor 2 say "fixed before the data are seen" (l.494, 545); a data-splitting remark follows (l.591–593). The paper's own pipeline never screens, and the $p=10^6$ fits use all columns.
- **Comparable papers.** Song & Liang's Thm 4 and Cor 2 are for a fixed subset. Their second stage runs on a set chosen with the same data and has no theorem: they only remark that it "is equivalent to the use of a data-dependent prior" (text copy l.1464–1471, verified). Narisetty & He, Yang–Wainwright–Jordan and Castillo et al. treat the full set of predictors only; the rigorous route in the screening literature is sample splitting (Fan & Lv 2008; Wasserman & Roeder 2009), which the remark covers (all UNVERIFIED, memory).
- **Referee.** No objection expected: the method needs no screening. A referee who screens may ask "what if?"; one sentence answers.
- **Why not a result.** For same-data screening the corollary is false as it stands. A screen keeping $d$ of $p$ keeps the nulls with the largest chance correlations with the response, and the prior then counts only $d$ candidates; the posterior odds of one-extra models against the true one are of order $p/(d\sqrt n)$, so exact selection fails when $p\gg d\sqrt n$ (UNVERIFIED: my heuristic, orthogonal design, known variance). A true version is free if the prior keeps the original $p$: then $\Pi_{\hat{\mathcal C}}(S_0)\ge\Pi(S_0\mid D_n)$ whenever $S_0\subseteq\hat{\mathcal C}$, so Thm 2(b) carries over (UNVERIFIED against the engine). I do not recommend it: it is a different prior from the corollary's, and the prior is not open to change.
- **Suggested sentence (after l.593).** "If the candidates are screened on the analysis sample itself, Corollary 2 does not apply: the surviving null predictors are those with the largest chance correlations with the response, and a prior that counts only the survivors does not pay for that search."

## 2. The extra $\tfrac12\log n$

- **Origin (checked).** The fixed-design core asks $\theta^{*2}_{\min}\ge c\,\sigma_*^2\log n/(n\varphi_0^2)$, $c>c_0(s_0,A)$ (`L-T03sharp.md:23–24`). $\log(p\sqrt n)=\log p+\tfrac12\log n$ is the prior odds $1/p$ of one more predictor times its Occam factor $(1+g)^{-1/2}=n^{-1/2}$. Every $g$-prior analysis has this term; Yang–Wainwright–Jordan hide it in $\log p$ because $g\asymp p^{2\alpha}$ (their $g$: cite audit F11; the rest UNVERIFIED).
- **Not a proof artefact, and the paper proves it.** Lemma `lem:B-aux-below` (`05g_proof_M.tex:555–567`): with $p=2$ and one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the posterior probability of the true model tends to zero.
- **Comparable papers.** Narisetty & He, condition 4.4: $5\sigma^2|t|(1+\delta)\log(\sqrt n\vee p)$ (cite audit C410), the same order with a further factor $|t|$. For $p\ge n^a$ the two forms differ by at most $\sqrt{1+1/(2a)}$, far inside the slack of $C_\beta$.
- **Referee.** None. The text already says: sufficient for this posterior, the price of $g=n$, better is possible at fixed $p$, with three citations (`03_theory.tex:298–304`). Optional, 5 minutes: end that paragraph with "this posterior does need it (Lemma B.x)".

## 3. The fixed floor $\varphi^2$

- **What it is.** A lower sparse-eigenvalue condition of fixed order $(2A+2)s+2$, anchored at $S_0$, on the population correlation matrix. The usual versions are stronger (sample Gram matrix, all subsets, growing size): Yang–Wainwright–Jordan and Castillo et al. (UNVERIFIED, memory), Johnson & Rossell, Shin–Bhattacharya–Johnson (cite audit C383). Narisetty & He's floor may vanish, but their condition 4.4 then carries the identifiability. A referee will read A7′(a) as mild.
- **Factor designs satisfy it.** For $x=\Lambda f+u$, with $u$ uncorrelated across predictors and with $f$, $\operatorname{Corr}(x)\succeq\operatorname{diag}\{\operatorname{Var}(u_j)/\operatorname{Var}(x_j)\}$. So the floor holds on every set, with $\varphi^2$ the smallest idiosyncratic share, however strong the factors (one line, mine). It fails only when a predictor near the true model is almost a combination of a few others; there the paper's two-predictor example shows some floor is needed. A small $\varphi$ is paid for openly, through $\varphi\,b_{\min}$. What factor designs can break is A10, as the paper says (l.538–539).
- **The gap.** The text names no design that satisfies A7′(a). The paper's simulation designs do: $\Sigma_{jk}=\rho^{|j-k|}$ gives $\varphi^2\ge(1-\rho)/(1+\rho)$, i.e. $0.25$ in S1 and $0.18$ at $\rho=0.7$ in S2 (spectral bound and interlacing, mine).
- **Suggested sentence (in Remark `rem:th-floor`).** "The floor holds with $\varphi^2=(1-\rho)/(1+\rho)$ for the autoregressive designs of Section 2, with $\varphi^2=1-\rho$ for equicorrelated predictors ($0\le\rho<1$), and, in a factor model with uncorrelated idiosyncratic parts, with $\varphi^2$ the smallest share of idiosyncratic variance, however strong the factors."
- **Not recommended.** A floor $\varphi_n\to0$: the constants $K_\varepsilon$, $n'_\varepsilon$ depend on $\varphi$, so it reopens DEFINITIVE proofs for a gain no referee will ask for.

## Other points a referee may raise (outside the excluded list)

1. **Empty true model.** Thm 2 does not cover $s_0=0$ (`03_theory.tex:364`). "No false positives when nothing is there" is the first thing expected of a selection theorem, and it is the easy case. This is the one I would address: a supplement proposition, 2–4 days, low risk (UNVERIFIED estimate; the no-superset bound without beta-min exists for $s_0\ge1$, `L-T03sharp.md:29`).
2. **Classical references for Thm 3.** In fixed dimension, BIC-type selection of the pseudo-true model under misspecification is classical (Nishii 1988; Sin & White 1996; Lv & Liu 2014; UNVERIFIED, memory, to be cite-audited); none is in `refs.bib`. One sentence with citations, 0.25 day; otherwise the novelty of Thm 3 may be questioned.
3. **Size of $C_{\rm sel}$.** About 111 is sufficient, failure is proved only below $\sqrt2$, and every simulated effect is below the theorem's threshold. "Large enough" constants are standard: LEAVE, number in the supplement only.
4. **$a_0=b_0=0.01$ inside Thm 1.** A referee may ask whether the value is special. One clause, if the proofs allow any fixed $a_0,b_0>0$ (UNVERIFIED).
