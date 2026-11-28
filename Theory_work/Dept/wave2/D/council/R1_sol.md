# Thm D proof council, round 1 — Sol

Seat model: GPT-6.2 Sol (high). Date: 2026-11-28. Reviewed snapshot: `7bf0a57e` on `dept/theory-w2-D`.

| Reviewed file | LF-normalised SHA-256 prefix |
|---|---|
| `Theory_work/Dept/wave2/D/PROOF.md` | `63ca702a37856b38` |
| `Theory_work/Dept/wave2/shared/L-SCALE.md` | `bcb377dc117fc1ce` |
| `Theory_work/Dept/wave2/shared/L-HELL.md` | `d95b488724553c31` |
| `Theory_work/Dept/wave2/shared/L-DES.md` | `a659a5853caa5b4a` |

Here `PROOF.md` is the Thm D proof. DIST source names refer to files under `Theory_work/Wave3/W3-DIST/`. LS is `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`.

## Verdict

The proof establishes the locked bound under A1–A6 for each fixed $M\ge M_0$ and all $n\ge n_0(M)$. I found no blocking issue. The findings affect the precision of the exposition and the Lean handoff.

- **D-1.** The deterministic response transformation preserves the posterior Hellinger event and standardised effects. At each $n$, apply the unit-noise master with the actual raw sparsity $r=|\operatorname{supp}\beta^*|$, including $r=0$, and take finite maxima over $0\le r\le s$. The resulting $c_H$ and $M_0$ depend only on $(s,A,\bar b,c_\psi)$, which suffices. The fixed-$M$ threshold uses $L$ for the design and exponential-tail cutoffs and the sequence-specific onset at $c=C_qM+1$. It also enforces $M\log n\le\sqrt n$. These match LS:31–43, 49–85 and 186–198. See `PROOF.md:123–171`, `L-SCALE.md:39–58` and `DIST12.md:65–72`.
- **D-2.** The determinant comparisons only use retained unions, with $\min\{p,s_0+m_n(t)\}\le q_n(M)$ on the design event where $p_{\rm ret}=p$. The plug-in intercept contributes $\bar\varepsilon^2$ to (D.3) and is controlled at cost $2e^{-t}$. The transfer level $d_1$ uses the raw support size and raw dimension. Lemma T supplies its own design event for arbitrary predictor laws, independent of any requirement comparing $d_1$ to $q_n$. See `L-DES.md:74–85`, `L-HELL.md:44–48`, `B2.md:71–88` and `DIST12.md:23–48`.
- **D-3 and assembly.** The enlarged failure event covers the locked event. Constant responses have conditional probability zero, and all column drops are covered by $\mathcal E_{\rm des}^c$. On the design event, all four master interfaces hold. The checked pointwise posterior conclusion on $\mathcal G$ therefore gives a single joint failure bound. In particular, $G_t^c\subseteq\mathcal E_{\rm des}^c$, and the remaining three costs total at most $3e^{-t/2}$. At the chosen $t$, this is $3n^{-2c_HM}$. The two final cutoffs allocate at most $\frac12n^{-c_HM}$ to each of the posterior and design terms. No independence between the failure events is required. See `DIST12.md:50–66`, `PROOF.md:243–289` and `PROOF.md:311–357`.
- **Citation fidelity and structure.** I recomputed the source hashes in the consumes table and obtained the stated prefixes. The scale, Hellinger and design interfaces match the cited conclusions in their uses here. The fixed-rate numerator in T-31 and the all-subset score in T-33 agree with `X.md:23,123–128,138–147,228–229`. The a.s. remark specifies the common probability space and follows by the first Borel–Cantelli lemma. The scale, design, master event and final arithmetic can each be formalised as separate steps.

## Findings

### SOL-1 — NON-BLOCKING, NITPICK

**Qualify the raw dimension in D-2.** `PROOF.md:175–179` uses $p$ in the exact index range read from DIST. In the paper $p$ is raw, while DIST uses $p_{\rm ret}$ in (ND), even when $2\le p_{\rm ret}<p$ (`STATEMENT.md:28–31,60–61`). Step 4 already uses the correct range because it works on $\mathcal E_{\rm des}$. The three statements about Lemma X at `PROOF.md:182–188` also use the retained ground set in the cited source.

Old → new at the start of §4(1): “That interface constrains only $1\le j\le\min(m_n(t),p-s_0)$, that is, unions $S_0\cup J\subseteq[p]$ of size $\le\min\{p,s_0+m_n(t)\}$” → “In DIST, the index range is $1\le j\le\min\{m_n(t),p_{\rm ret}-s_0\}$ over the retained predictors. On $\mathcal E_{\rm des}$ all $p$ predictors are retained, so the comparison unions have size at most $\min\{p,s_0+m_n(t)\}$.” Introduce the following list with “In the retained-coordinate notation of Lemma X”.

### SOL-2 — NON-BLOCKING, NITPICK

**Specify the chosen master thresholds.** `PROOF.md:152–157` permits enlargement of the master constants while asserting the upper bound from the particular choice of $M_0$ in `X.md:38–40`. The same paragraph can identify the onset for the good-event interface explicitly. `DIST12.md:26–29,51,65–66` uses $\max(n_{0,X},n_T)$, including the deterministic transfer dimension requirement. Evaluating DIST-1 as written already supplies that onset.

Old → new at `PROOF.md:152`: “the worst case over $s_0^{\rm r}\in\{0,\dots,s\}$ (R-b), enlarged (R-c)” → “the maxima over $r=s_0^{\rm r}\in\{0,\dots,s\}$ of the constants in DIST12 §D.4, enlarging $C_\star,C'_\star$ to at least 1. Take $M_{0\star}=\max_r M_{0,X}(r)$ and $n_{0\star}=\max_r\max\{n_{0,X}(r),n_T(r)\}$, with $n_T$ as in DIST12 §D.1.”

### SOL-3 — NON-BLOCKING, SUBSTANTIVE

**The sufficient level range is narrower than the master range.** `PROOF.md:369–370` identifies $M\le\sqrt n/\log n$ with DIST-1's upper range. Under the proof's substitution, the exact master condition is $M\le C_\star^2\sqrt n/\log n$. The stricter restriction in §6 serves the design entropy bound as well as tail absorption, and Step 2 uses the correct implication. This error is confined to the remark. See `PROOF.md:311–313,323–326,352–354` and `STATEMENT.md:74–77`.

Old → new: “This is DIST-1's range $t\le n^{1-\kappa_0}$ at $\kappa_0=\tfrac12$” → “This level restriction implies DIST-1's upper bound $t\le\sqrt n$, since $t=M\log n/C_\star^2$ and $C_\star\ge1$. The restriction also gives the entropy estimate of Step 4 and the tail absorption in Step 5.”

### SOL-4 — NON-BLOCKING, NITPICK

**Name the good-event interface in the proof and in §8.** `PROOF.md:105–106,394–396,415–417` describes a dependency on the displayed master bound or lists DIST-1 generically, while §5(c) consumes the pointwise good-event conclusion from `DIST12.md:51–64`. The latter can be exported as a local interface with a measurable event $\mathcal G\subseteq G_t$, the posterior bound on $\mathcal G$, and $P^*(G_t\setminus\mathcal G)\le3e^{-t/2}$. The existing proof supplies all three. That interface lets the Lean assembly use event algebra and the L-DES bound directly.

Old → new at `PROOF.md:106`: “Thm D uses display (1.1) only and never consequence (e)” → “Thm D uses display (1.1) and its pointwise good-event conclusion in DIST12 §D.4. Consequence (e) is outside the dependency chain.” In the assembly row of §8, replace “and DIST-1” with “and the DIST-1 good-event interface (D-3.1(c), DIST12 §D.4)” and include a row for D-3.1(c)'s event algebra.

### SOL-5 — NON-BLOCKING, NITPICK

**Align the Lean axioms with the locked plan.** `PROOF.md:417` labels the transfer step “VC/symmetrisation (axiom)” and lists P1 and P2 as the chi-square/Gamma leaves. `LEAN_PLAN.md:48–59` assigns the real-shape Gamma tails to P4 and the quadratic Gaussian identity to G1. It has the transfer proof derive Proposition R and requires a separate council review for any fallback axiom. `L-DES.md:127–129` also reads as assigning the net construction to P3, while `LEAN_PLAN.md:51` assigns P3 to Bernstein and requires a proof of the net argument.

Old → new at `PROOF.md:417`: “H: G1 (Gaussian affinity); T: VC/symmetrisation (axiom); X: χ²/Gamma tails P1, P2 and [P1] T01” → “H: G1 (Gaussian affinity). T: derive Proposition R and the class count per LEAN_PLAN §2. X: G1 (F4), P1 (Cochran), P2 (chi-square tails), P4 (real-shape Gamma tails) and the locked T01 identities.” At `L-DES.md:127–129`, replace “Take these as axiom P3” with “Use P3 for the Bernstein input and prove the net argument in Lean, as in LEAN_PLAN §2.”

**PROMISING: N/A — complete.**

SCORES: correctness 9.5, rigour 9.2; blocking: 0; PROMISING: N/A
