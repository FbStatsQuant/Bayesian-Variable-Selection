# Theorem 2 + Corollary 1, phase 1, round 2: MERGED (Prover-F2, merge of round-2 DRAFT_F and DRAFT_A)

Prover-F2, 2026-12-05. Inputs: `round2/DRAFT_F.md` and `round2/DRAFT_A.md` (dept/theory-t2, e32cb41b), both revisions
of `round1/MERGED.md`. Package: `round1/PACKAGE.md` (dept/theory-t2, 6487dbc9); exact
wording of the fixes: `round1/JUDGE_RULINGS.md`, "Required fixes". Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Paths are
relative to `Theory_work/` unless they start with `Docs/` or `round1/`.
[LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1). [PF] = `Dept/wave2/S/PROOF.md` (PROOF@0.4, DEFINITIVE, with the
LOCK v1.1 edit). [FL] = `Dept/wave2/shared/L-FLOOR.md`. [T03R] = `Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md`.
[P3] = `Old_Projects/New_BVS_Headquarters/branch_snapshots/main@c4ef0dc/Docs/Theory/proofs/T03_A2_selection_consistency/PROOF_v2.tex`.
[ER] = `Wave3/W3-POST2/lemmas/C_expectation.md` (Prop. ER). P17 = `Dept/writing_answers/PRECEDENTS_2026-11-17.md`.
PN = `Dept/song_assumptions/PRECEDENTS_NEW.md`. SDA = `Dept/song_assumptions/SIMULATION_DATA_ANALYSIS.md`.
All 18 items: VERIFIED, `round1/CITE_VERIFY.md`. The ledger on main records L-01 … L-06 as passed and L-07 as pending
the judge's ruling on J1-1 and J1-2.

## Merge notes

**Choice.** A unified version. The two round-2 drafts resolve J1-1 … J1-5 in the same way: the statement text of
§1.1–§1.3 is the judge's in both, and the tags, routes, use map and scope numbers agree. The base text is DRAFT_F
(its §2.3 follows the wording of the ledger Test cells, and its §3.1 and §6 give finer pointers). Taken from A2:
1. **Two bounds that were rounded the wrong way.** The largest S1 value of $c_{\max}$ is $7.7038$, so the bound is
   written $c_{\max}\le7.71$ (the judge's text and DRAFT_F had "$\le7.70$"; the table entry 7.70 is the rounded value).
   The smallest gap at $p=10^6$ is $85.7$, so the bound is written $G\ge85$ (DRAFT_F and Note 2 on ledger row L-07 say
   86, which is the rounded table entry). No other figure changes.
2. **Note numbering in §1.4.** Notes 1–6 keep their round-1 numbers; the Markov note is note 7 and the note on
   Corollary 1 is note 8 (DRAFT_F had inserted them as 6 and 7).
3. **Two wording corrections in text that DRAFT_F had left unchanged.** §3 sketch: "subtract $\alpha^*$ and divide by
   $\sigma_*$" (the order was reversed). §4.4: the factor 4 is the square root of the product of the three losses.
4. Smaller additions: the two-sided inequality $\log p\le\log(p\sqrt n)\le(1+\tfrac1{2a})\log p$ and "including fixed
   $p$" in the regime statements (§2.3, §4.2); the sentence after the table of §4.5, which replaces the paragraph
   comparing the round-1 drafts; the null control in §4.5; the Step 6 pointer in the first A4 row of §3.1; one
   sentence in O-3.

**No conflict of substance.** Where the drafts differ only in wording, DRAFT_F's is kept: the "Ruling" column of §1.5,
the regime bullets of §2.3 L-07(b) with the sentence on unspecified constants (N1), the comparison of forms in
L-07(a) (N2), and the §6 table with separate columns for form and strength. A2's §6 gives a link for every version
read; the links are in `round1/CITE_VERIFY.md` and are not repeated here.

## Round-2 changes

| Item | What changed | Where |
|---|---|---|
| **J1-1** | The Literature record of L-07(b) is stated in two regimes ($p\ge n^a$; $p$ below every power of $n$). Narisetty–He Remark 5 is removed everywhere. Rossell's (9) is core and is printed with $\gg$. The necessity sentence carries its four qualifiers. Fletcher–Rangan–Goyal leaves §4.2 and its §6 row is corrected. Meinshausen–Yu: §2.2.3, and Corollary 2 moved out of the "same form" list with its extra conditions. Shin et al.: *Statistica Sinica*. Song–Liang Condition 1: "same type, not nested". Header and §6 say "All 18 items: VERIFIED", and §6 names the version read for each item | header; §2.3 L-04, L-05, L-07(b); §4.2; §6 |
| **J1-2** | The hypothesis of Corollary 1 has a Literature route: core Fan–Lv Condition 3 at $\kappa=0$; supporting the proofs of Song–Liang's Theorem 2.3 and Theorem S. The one-to-one sentence now says that it is a fact about their proofs and that their constant is on raw coefficients. "Fundamental (it defines the corollary)" is deleted. The tag is unchanged; the ledger note on L-07 is cited | §2.1, last row; §2.3, "Cor 1 hypothesis" |
| **J1-3** | Use map made exact. A7′(b): the signal bound holds only for rivals of size at most $m^\sharp_n$ with at most $j_0$ nulls; the other rivals are named with what bounds them. A7′(a): its uses are limited to at most $j_0$ nulls, and its use at $J=\emptyset$ in the size tail is added. A4 is split into two rows by clause. Every row lists [PF] Step 6 where Step 6 uses the assumption | §3 sketch (one clause); §3.1 |
| **J1-4** | "Defined posterior" is defined in §1.1. (a): the sentence on $J_n=\emptyset$ is the judge's. (b) is the judge's text, with Δ2 inside it. The Markov sentence left the statement and is note 7 of §1.4, with its onset. Note 3 claims the lower bound only at rows with $s_0<p$ and $s_0+1\le\min(p,\lfloor n/2\rfloor)$. Note 5 has the domain phrase. Corollary 1 is as printed; note 8 says what its conclusions include. §1.5 lists four proposals, with Δ3 for the wording edits | §0; §1.1; §1.2; §1.4; §1.5 |
| **J1-5** | "Just above the necessary side $\sqrt2$" is deleted and the reading sentence is the judge's. The S2 line uses the two real pairings $(50,5)$ and $(100,10)$: shortfall at least 39 and 49 before $\varphi$. The empty strong set is shown for S1, S2 and every cell of the $p\ge10^4$ plan. §0 names S2. Two bounds are corrected for rounding (merge note 1) | §0; §4.5 |
| Nitpicks taken | N1 (the cited conditions leave their constants unspecified), N2 (wording of the sample-form comparison), N4 (Song–Liang Condition 3 added for L-05; one sentence repaired), N5 ($n\ge3$ and the $n$-dimensional likelihood, in §1.1), N7 (check record of the $\sqrt2$ lemma), N8 (header "Why A5 alone is not enough"), N9 (a fixed $C'$ in O-4), N10 (routes of L-02 and L-06 are Literature only), N11 ($\lvert\rho\rvert$), N12 (monotonicity in place of "checked numerically") | §1.1; §1.4 note 4; §2.1; §2.3; §4.3; §5 |
| Owner note | Theorem 3's corollary cites "the conclusion of Theorem 2(b)", which now includes the expectation bound | §5, O-11 |

Nothing else of substance changed. Unchanged from `round1/MERGED.md`: §1.3, §2.2 (character for character), §3.2,
§4.1, §4.4 except the one wording correction of merge note 3, the table of §4.5 and every number in it. The merge
notes of round 1 are in `round1/MERGED.md` and are not repeated.

## 0. Summary

- **Statement.** Thm S and Cor S1 of [LS] v1.1, with four proposals, all ruled by the judge in round 1: **Δ0**
  (wording: the posterior written by formula; ACCEPT), **Δ1** (wording: $C_*$ written out; ACCEPT), **Δ2**
  (strengthening of (b), proved in [PF] Step 6: $E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$ and
  $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_Er_n$; ACCEPT WITH TEXT; two-sided up to $\sqrt{\log n}$ at rows with
  $s_0<p$ and $s_0+1\le\min(p,\lfloor n/2\rfloor)$) and **Δ3** (wording edits around the statement; ACCEPT WITH TEXT).
- **Assumptions.** Seven ledger rows, all "uses": L-01 … L-06, L-07(a), L-07(b). No NEW, no CHANGES, no REVISIT.
- **Credibility.** Fundamental: L-01, L-03. Literature: L-02, L-04, L-05, L-06, L-07(a), L-07(b) (form and rate), and
  the hypothesis of Corollary 1. No Empirical route; no experiment proposed. All 18 literature items are verified.
- **Sketch.** Every assumption is used; §3.1 gives file, step and lines.
- **Beta-min.** Form and rate standard. The constant is not sharp: $C_{\rm sel}(1,1)\approx45.3$,
  $C_{\rm sel}(10,1)\approx106.1$, $C_{\rm sel}(5,2)\approx111.4$; failure is proved only below $\sqrt2$, in a
  two-predictor example. No simulated signal reaches the threshold: the gap is a factor of about 43 to 280 in S1 and
  86 to 220 at $p=10^6$ (rounded, with $\varphi=0.5$), and at least 39 in S2 before $\varphi$. The strong set of part (a) is empty in
  every simulated cell (§4.5).

## 1. Statement

### 1.1 Setting

- **Data.** $(x_i,y_i)$, $i\le n$, are i.i.d. copies of $(x,y)$, $x\in\mathbb R^p$ in original units ($p$ is the raw
  dimension). $p$ and the law of $(x,y)$ may depend on $n$. A constant is **fixed** if it does not depend on $n$.
- **Truth** (under A1). $y=\alpha^*+x^\top\beta^*+\varepsilon$, $S_0=\operatorname{supp}\beta^*$, $s_0=|S_0|$,
  $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$. Standardised effect: $b_j:=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$;
  $b_{\min}:=\min_{j\in S_0}b_j$.
- **Posterior.** Take a data set ($n\ge3$) with a non-constant response and $p_{\rm ret}\ge2$ predictors that are not
  constant in the sample. Drop the constant predictors. Let $X$ be the centred design with every column scaled to squared norm
  $n-1$, and $\tilde y$ the centred response scaled the same way. Models are the sets $S$ of retained predictors with
  $|S|\le K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$. The working model is
  $$\tilde y\mid S,\beta_S,\sigma^2\sim N_n(X_S\beta_S,\sigma^2I_n),\qquad\beta_S\mid S,\sigma^2\sim N\big(0,\ n\sigma^2(X_S^\top X_S+I)^{-1}\big),\qquad\sigma^2\sim\mathrm{IG}(0.01,0.01),$$
  with prior probability of $S$ proportional to $1\big/\binom{2p_{\rm ret}-1}{|S|}$ on $|S|\le K$. This is the
  Beta$(1,p_{\rm ret})$ mixture of independent inclusion indicators, restricted to $|S|\le K$ and renormalised.
  The working likelihood treats the centred response $\tilde y$ as an $n$-dimensional vector.
  $\Pi(S\mid D_n)$ is the exact marginal posterior of $S$ in this model; a set containing a dropped predictor has
  probability 0. (Closed form: `Dept/wave2/shared/L-SCORE.md` (1)(a). This is the target of engine v3.1.1; the theorem
  is about this posterior, not about any sampler or any code.)
  $\mathrm{PIP}_j=\Pi(j\in S\mid D_n)$; $\mathrm{HPM}=\arg\max_S\Pi(S\mid D_n)$ (any tie rule);
  $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$.
- $r_n:=\sqrt{\log n/n}$; $t_{n,p}:=\sqrt{\log(p\sqrt n)/n}$. $P^*$, $E^*$: probability and expectation under the truth.
- **Other data sets** (constant response, or fewer than two non-constant predictors) count as failures in every
  probability, and the loss $1-\Pi(\cdot\mid D_n)$ is set to 1 on them in every expectation. A data set **has a
  defined posterior** if its response is non-constant and it has at least two non-constant predictors.
- **Constants.** $j_0(k):=\lceil(2A+1)k\rceil+1$,
  $$\textbf{[Δ1]}\quad C_*(k,A):=2k+3\big[A\,j_0(k)+k+\log(j_0(k)+1)+1\big],\qquad c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),\ 32[k(A+1)+2]\},$$
  $$C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)},\qquad C_q:=2(s(A+2)+4)/\log2 .$$
  $n_{C_q+1}$ is the index from which A4 and A5 hold on sets of at most $(C_q+1)\log n$ predictors.

### 1.2 Theorem 2 (selection consistency)

Assume A1–A6 with $1\le s_0\le s$, and A7′(a). Fix a constant $C_\beta>C_{\rm sel}(s,A)$.

- **(a) Inclusion of strong predictors, with no lower bound on the other effects.** Let
  $J_n:=\{j\in S_0:\ \varphi\,b_j\ge C_\beta\,t_{n,p}\}$, a deterministic set. Then
  $$\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n),\qquad\text{hence}\qquad\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n).$$
  If $J_n=\emptyset$, then $\Pi(S\supseteq J_n\mid D_n)=1$ on every data set with a defined posterior.
- **(b) Exact selection.** Suppose also that A7′(b) holds with this $C_\beta$ from its index $n_\beta$ on (so $J_n=S_0$
  for $n\ge n_\beta$). Then, along $n\ge n_\beta$,
  $$1-\Pi(S_0\mid D_n)=O_P(r_n),$$
  and on every data set with a defined posterior
  $\max_{1\le j\le p}\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}\rvert\le1-\Pi(S_0\mid D_n)$. Moreover, there are $C_E$ and
  $n_E$, depending only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such that for every
  $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$
  $$E^*\{1-\Pi(S_0\mid D_n)\}\le C_E\,r_n\qquad\text{and}\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_E\,r_n .$$

*Meaning of $O_P$, with every starting index shown ([LS] note (5)).* For every $\varepsilon>0$ there are
$K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such
that the probability of a failure (an excluded data set, or a loss above $K_\varepsilon r_n$) is at most $\varepsilon$:
in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$.

*Plain English.* (a) Every true predictor whose standardised effect is above the threshold is included with posterior
probability close to one, however small the other true effects are. (b) If every true effect is above the threshold,
the posterior probability of the exact true model is $1-O(\sqrt{\log n/n})$, in probability and on average; every
inclusion probability is within that distance of 0 or 1; and the highest-probability model and the median-probability
model both equal the true model except on data sets of total probability $O(\sqrt{\log n/n})$.

### 1.3 Corollary 1 (fixed effects)

Assume A1–A6 with $1\le s_0\le s$, and A7′(a). If $b_{\min}\ge\underline b$ for a fixed $\underline b>0$, the conclusions
of Theorem 2(b) hold with $C_\beta:=C_{\rm sel}(s,A)+1$ and $n_\beta\le n^*(\underline b,\varphi,A,s)$, the least $n\ge3$
with $(C_{\rm sel}+1)\sqrt{(A+\tfrac12)\log n/n}\le\varphi\,\underline b$.

*Plain English.* If every true standardised effect is at least a fixed size, however small, the true model is
recovered exactly. $C_{\rm sel}$ does not appear in the hypothesis; it only moves the index $n^*$ from which the
conclusion is claimed. $\underline b$ is a standardised bound: raw coefficients and the predictor and noise scales may
vary with $n$, and a fixed raw effect with $\operatorname{sd}(x_j)\to0$ can be undetectable.

### 1.4 Notes that travel with the statement

1. $C_{\rm sel}$ is a proof constant and is not sharp (§4). The inequality $C_\beta>C_{\rm sel}$ is strict.
2. $J_n$ is defined by population effects and may be empty. $s_0=0$ is not claimed.
3. At rows with $s_0<p$ and $s_0+1\le\min(p,\lfloor n/2\rfloor)$ the rate in (b) cannot be improved by more than
   $\sqrt{\log n}$: on every data set with a non-constant response and no predictor dropped,
   $1-\Pi(S_0\mid D_n)\ge1/(1+\sqrt{n+1})$ (Prop. LB, `INFRA/registry/claims.tsv:346`). At such rows
   $E^*\{1-\Pi(S_0\mid D_n)\}\ge P^*(\mathcal A_n)/(1+\sqrt{n+1})$ and $P^*(\mathcal A_n)\to1$ ([FL] (o)), so the
   expectation is between the orders $n^{-1/2}$ and $\sqrt{\log n/n}$. If $s_0=p$ or $s_0=K$ no model strictly contains
   $S_0$ and no lower bound is claimed.
4. Some lower bound on $C_\beta$ is necessary for this posterior: with two independent standard normal predictors and
   one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the posterior probability of the true model tends to
   0 in probability ([LS] Cor M1(ii)). This is a remark outside the theorem. Proof: the paper's Lemma
   `lem:B-aux-below`; check record: `Dept/proofs_fix/COUNCIL_R1/FABLE.md:46`, `Dept/proofs_fix/COUNCIL_R1/NEON.md:19`,
   `Dept/proofs_fix/COUNCIL_R2/FABLE.md:35`; later wording fixes in `Dept/proofs_fix2/PROOFS_FIXES_R2.md` G2, G5.
5. Free consequence, for the prover of Theorem 5 (not in the statement): for every data set with a defined posterior
   and every set $B$ of models, $|\Pi(B\mid D_n)-\mathbf 1\{S_0\in B\}|\le1-\Pi(S_0\mid D_n)$
   (`Dept/wave2/shared/L-POST.md` 1). So under (b) the rule "$\mathrm{PIP}_j>q$" returns $S_0$ with probability at least
   $1-C_Er_n/\min(q,1-q)$ for any fixed $q\in(0,1)$ and every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$.
6. Not claimed: a bound uniform over all laws at a single $n$; an expectation bound in (a); the null model.
7. In (b) one may take $K_\varepsilon=C_E/\varepsilon$ and $n'_\varepsilon$ the least $n\ge n_E$ with $C_Er_n<\varepsilon$.
   Then $K_\varepsilon r_n<1$, so every excluded data set (loss 1) lies in the upper tail, and Markov's inequality gives
   the bound. $C_E$ is an existence constant.
8. In Corollary 1, "the conclusions of Theorem 2(b)" include the two displayed inequalities, with $C_E$, $n_E$
   depending only on $(s,A,L,c_\psi,\bar\kappa,\varphi)$ (because $C_\beta=C_{\rm sel}(s,A)+1$).

### 1.5 Proposals against [LS] v1.1, with the judge's rulings of round 1

| # | Proposal | Kind | Ruling | Source | Phase 2 checks |
|---|---|---|---|---|---|
| Δ0 | The setting writes the posterior by formula ([LS] §0: "the method as coded"), with "$n\ge3$" and the clause on the $n$-dimensional working likelihood (N5) | wording; same object | ACCEPT | `Dept/wave2/shared/L-SCORE.md` Setting, (1)(a), (2)(a), (2)(c) | §1.1 against `L-SCORE.md` |
| Δ1 | "$C_*$ the T03 proof constant" becomes the formula for $C_*(k,A)$ | wording; no content | ACCEPT | `Wave3/W3-T03ACC/sources/P3/STATEMENT.md:21`; it reproduces $c_0(5,2)=775.55$, $C_{\rm sel}(5,2)=111.39$ and $49.82$ of [LS] note (1); the same formula is in `Dept/proofs_fix/tex/fragments/05c_F2_csel_eq.tex` | the formula against [T03R] (C10) |
| Δ2 | In (b): the sentence "Moreover, there are $C_E$ and $n_E$ … $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_E\,r_n$" replaces "and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$" | strengthening of the conclusion; no assumption changes. It gives exact recovery a rate; with note 3 it is two-sided up to $\sqrt{\log n}$ at rows with $s_0<p$ and $s_0+1\le\min(p,\lfloor n/2\rfloor)$ | ACCEPT WITH TEXT (J1-4, items 3–5) | [PF] Step 6, l.188–217: $E^*Z^{(b)}_n\le(C^\circ+1)r_n$ for $n\ge\max\{n_{C_q+1},n_\beta,n'',n_{A,L}\}$, with the loss 1 off the domain; so $C_E=C^\circ+1$, $n_E=\max\{n'',n_{A,L}\}$. Then Markov's inequality at $\tfrac12$ and `L-POST.md` 2 | **the proof of this part**: [PF] Step 6 and Prop. ER case (i) against the sentence; the Markov step (note 7); the lower-bound line of note 3; the "$\mathrm{PIP}_j>q$" line of note 5 |
| Δ3 | Wording edits around the locked text: (i) §1.1 defines "a data set has a defined posterior"; (ii) in (a), "(vacuous if $J_n=\emptyset$)" becomes "If $J_n=\emptyset$, then $\Pi(S\supseteq J_n\mid D_n)=1$ on every data set with a defined posterior"; (iii) the PIP inequality of (b) is stated "on every data set with a defined posterior"; (iv) the parenthetical of [LS] Cor S1 ($C_\beta:=C_{\rm sel}+1$, $n_\beta\le n^*$) is part of the statement of Corollary 1 | wording; no content | ACCEPT WITH TEXT (J1-4, items 1, 2, 6, 7) | [LS] Thm S, Cor S1; [PF] Steps 4–5 | each sentence against [PF] Steps 4–5 |

Everything else, including all assumptions, part (a) and the content of Cor S1, is unchanged from [LS] v1.1.

## 2. Assumptions

### 2.1 Tags

| Assumption | Tag | Used by | Route |
|---|---|---|---|
| A1 Gaussian linear model | uses L-01 | (a), (b), Cor 1 | Fundamental |
| A2 Sparsity (the statement adds $1\le s_0$) | uses L-02 | (a), (b), Cor 1 | Literature |
| A3 Dimension | uses L-03 | (a), (b), Cor 1 | Fundamental |
| A4 Sub-Gaussian predictors | uses L-04 | (a), (b), Cor 1 | Literature |
| A5 No near-exact collinearity | uses L-05 | (a), (b), Cor 1 | Literature |
| A6 Bounded signal-to-noise ratio | uses L-06 | (a), (b), Cor 1 | Literature |
| A7′(a) Small-set floor | uses L-07, part (a) | (a), (b), Cor 1 | Literature |
| A7′(b) Beta-min | uses L-07, part (b) | (b). In (a) it is not assumed: its threshold only defines $J_n$ | Literature (form and rate) |
| Cor 1: $b_{\min}\ge\underline b>0$, fixed | uses L-07, part (b) (sufficient special case; no new row) | Cor 1 | Literature (core: item 15(b); supporting: item 2); carried in the ledger as Note 1 on L-07 |

No NEW row and no CHANGES. Three things in the statement are not assumptions on the law of the data and get no row:
the restriction $1\le s_0$ (scope), the quantifier $C_\beta>C_{\rm sel}(s,A)$ (L-07 itself says it sits in the theorem),
and the definition of the posterior (§1.1; the judge ruled that it gets no row, O-5). The theorem uses A4 and A5 on one window only, $c=C_q+1$;
the ledger rows ask for every fixed $c$, which is more than needed and is kept so that the rows stay shared with
Theorem 1. L-08 … L-10 (misspecification) and L-11 onward (sampler) are not used.

### 2.2 Text (copied from `Theory_work/LEDGER.md`, rows L-01 … L-07)

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).

### 2.3 Credibility, assumption by assumption

Item numbers refer to the list of §6; every item is verified in `round1/CITE_VERIFY.md`, and the places and pages are
those of the version read (§6). "(derived)" = a one-line argument of the provers, re-derived by the verifier or the
council; it is not a claim of the cited paper.

**L-01 (A1). Route: Fundamental.** Normal noise is one of the protocol's two examples. The method's likelihood is the
Gaussian linear model, so A1 says that the model behind the posterior is correct (homoscedastic Gaussian regression),
with a random design; it also fixes the law under which recovery is asserted. It is Song and Liang's model (item 1).
The proof needs exact normality in three places (§3.1, row A1); no robustness to the noise law is claimed.

**L-02 (A2), with $s_0\ge1$. Route: Literature.** Same form and strength (a fixed bound on the size of the true
model): Song and Liang (2015), strict sparsity (4) (item 1); Narisetty and He (2014), Condition 4.3, "the size of the
true model $|t|$ is fixed" (item 3); Johnson and Rossell (2012), §2, "The dimension of the true model is regarded as
fixed" (item 16). Ours lets $s_0$ move inside $\{1,\dots,s\}$. In plain English, a bounded number of active predictors
is the sparse regime of the result, and the theorem quantifies over their locations and strengths. $s_0\ge1$ restricts
the claim; it is not a condition to be believed (O-6).

**L-03 (A3). Route: Fundamental.** $p\le n^A$ is the protocol's other example: the high-dimensional regime, chosen
deliberately; any fixed exponent is allowed. Supporting literature: Shin, Bhattacharya and Johnson (2018), remark
after Assumption 5 (item 12); Song and Liang's selection corollary has $P_n<n^{\kappa\log n}$ (item 2).

**L-04 (A4). Route: Literature.** *Implied by a verified stronger condition:* rows $x=m+Bu$ with $u$ centred, isotropic
and $\psi_2$ with a fixed constant $\alpha$ in every direction (Rudelson and Zhou 2013, Definition 1.5 and Theorem 1.6,
item 10; their definition does not state centring, which the implication needs). For such rows
$\operatorname{Var}(w^\top Bu)=\|B^\top w\|^2$, and the all-direction $\psi_2$ bound gives the variance-relative
moment-generating inequality of A4 with $L=\max\{1,\sqrt2C\alpha\}$, $C$ absolute (item 11), at every $n$ and on every
window (derived). A4 asks the bound only along directions with $O(\log n)$ nonzero entries. *Same type:* Narisetty and
He (2014), Lemma 6.1, isotropic sub-Gaussian rows (item 3). *Same type, not nested:* Song and Liang (2015),
Condition 1 (item 1).
Where it holds (derived): Gaussian predictors with any covariance ($L=1$); $x=m+Bz$ with $z$ having independent,
centred, unit-variance coordinates that are sub-Gaussian with a common constant, which covers factor models with such
factors and idiosyncratic parts. Known limit, to be stated in the paper: a binary predictor with $P(x_j=1)\to0$ is not
sub-Gaussian at its own scale with a fixed $L$ (P17 B7b).

**L-05 (A5). Route: Literature.** *Implied by a verified stronger condition:* the population Riesz condition (4.5) of
Zhang and Huang (2008) puts the variance of every unit direction between fixed $\rho_*>0$ and $\rho^*$ (item 9). After
standardisation, $\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge\rho_*/\rho^*$ for every $T$ (derived: the variances are
at most $\rho^*$). So A5 holds on every window with $c_\psi=\rho_*/\rho^*$; A5 lets the floor fall like $1/n$ and has
no upper bound. *Same type (a floor that may tend to zero, on sets of moderate size), with a floor above $c_\psi/n$:*
Bickel, Ritov and Tsybakov (2009), Assumption 2, equivalent to $\phi_{\min}(s\log n)>c/\log n$ when $\phi_{\max}$ is
bounded (item 13); Song and Liang (2015), Condition 3, a population floor $\succ\bar r_n\epsilon_n^2$ on sets of
$\bar r_n+1$ predictors (item 1). *Supporting, not nested:* Shin, Bhattacharya and Johnson (2018), Assumption 4,
"allowed to decrease" (item 12); Narisetty and He (2014), Condition 4.5 (item 3); Meinshausen and Yu (2009), §2.2.3
(item 14); Song and Liang (2015), supplement, (22)–(23), (26) (item 2). A5's floor $c_\psi/n$ is below the floors of
Bickel et al. and Shin et al., $c/\log n$ and a sequence $\succ\log p/n$. It is not weaker than every item in every
respect: Shin et al. and Narisetty–He use the smallest *nonzero* eigenvalue of the *sample* Gram matrix, so they allow
exact duplicates, which A5 excludes, and Narisetty–He's floor can be below $c_\psi/n$ for large $p$. In Theorem 2, A5
is used and is not shown necessary; [LS] says so.

**L-06 (A6). Route: Literature.** Fan and Lv (2008), Condition 3, $\operatorname{var}(Y)=O(1)$, with noise
$N(0,\sigma^2)$, $\sigma>0$ fixed, in Condition 2, and unit-variance predictors (item 15). In unit-noise coordinates
$\operatorname{Var}(y/\sigma_*)=1+\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$, so their variance clause is A6 after
rescaling: same form and strength. (Their Condition 3 also restricts marginal correlations, for screening; that part
is not used. A6 allows the noise scale to vary.) *Implied by a verified stronger condition:* Song and Liang (2015), (3),
$\lim\sum_j|\beta^*_j|<\infty$, with $|x_j|\le1$ and fixed $\sigma^*$ (item 1). *Same type:* Yang, Wainwright and Jordan
(2016), Assumption A (7a), with their sentence that "some form of upper bound on the norm … is required in order to
prove Bayesian model selection consistency" (item 4); their bound grows with the hyperparameter $g$. In plain English,
A6 says that the population $R^2$ is at most $\bar\kappa/(1+\bar\kappa)<1$; it is scale-free and puts no lower bound on
any effect.

**L-07(a) (A7′(a)). Route: Literature.** *Implied by a verified stronger condition:* (4.5) of Zhang and Huang (2008),
with $\varphi^2=\rho_*/\rho^*$ (item 9; every set, where A7′(a) asks only $S_0$ plus at most $j_0$ others, with no
upper bound). It is also implied by the all-subsets form on sets of at most $(2A+2)s+2$ predictors ([LS], "sufficient
form"). *Same form* (a fixed floor on every set of a fixed multiple of the true size), assumed there for the sample
Gram matrix of a fixed design and derived here, as (F$_\lambda$), from A7′(a) on the design event (§3.2, step 6):
Yang, Wainwright and Jordan (2016), Assumption B, RE($s$), used with $s=Ks^*$ in Theorem 1 (item 4); Castillo,
Schmidt-Hieber and van der Vaart (2015), Definition 2.3 and the sentence after it (item 5); Zhang and Huang (2008),
sparse Riesz condition (2.13) (item 9). *Population floor on the support, the case $J=\emptyset$:* Wainwright (2009,
Lasso), condition (17), $\Lambda_{\min}(\Sigma_{SS})\ge C_{\min}$ (item 8). Against Song and Liang's own selection
theorem (supplement, Theorem S, (22)–(23)) it is not nested either way: theirs is a sample floor on larger sets that
may vanish; ours is a fixed population floor on bounded sets.
Where it holds (derived): for $\operatorname{Corr}(x)_{jk}=\rho^{|j-k|}$, with
$\varphi^2=(1-\lvert\rho\rvert)/(1+\lvert\rho\rvert)$ (the spectral density of the AR(1) sequence is at least this, and
principal submatrices inherit the bound); for equicorrelation $\rho\in[0,1)$, with $\varphi^2=1-\rho$; for a factor
model $x=\Lambda f+u$ with $u$ uncorrelated across predictors and with $f$, with
$\varphi^2=\min_j\operatorname{Var}(u_j)/\operatorname{Var}(x_j)$. The study designs are of the first kind:
$\varphi^2=0.25$ in S1 and at $p=10^6$, at least $0.176$ in S2 (SDA E5).
Why A5 alone is not enough ([LS], after A7′): two standardised Gaussian predictors with correlation $1-d/n$ satisfy
A5, but the Kullback–Leibler divergence over $n$ observations between "the effect $b$ is on $x_1$" and "it is on
$x_2$" is $n\cdot b^2(2-2\rho)/2=d\,b^2$ in noise units, which tends to 0 at the threshold scale. The example does not
show that the fixed-floor form is necessary.

**L-07(b) (A7′(b)). Route: Literature, for the form and the rate; details in §4.**
(i) *Form and rate, by regime.*
- *$p\ge n^a$ for a fixed $a>0$.* Then $\log p\le\log(p\sqrt n)\le(1+\tfrac1{2a})\log p$, so $t_{n,p}$ has the order
  $\sqrt{\log p/n}$. A lower bound on each nonzero coefficient, in noise units, of this order with a fixed multiplier,
  under a sparse eigenvalue floor: Yang, Wainwright and Jordan (2016), Corollary 1, (9a) (item 4; they take $p\ge n$);
  Castillo, Schmidt-Hieber and van der Vaart (2015), Theorem 5 and Corollary 1 (item 5).
- *$p$ growing more slowly than every power of $n$ (including fixed $p$).* The order is $\sqrt{\log n/n}$, above $\sqrt{\log p/n}$. Support
  for the two-term rate $\log p+\tfrac12\log n$: Rossell (2022), (9) (item 6), per coefficient, printed with $\gg$ (a
  diverging multiple, so a fixed $C_\beta$ asks less in rate; their first term carries their prior dispersion $\tau$);
  Narisetty and He (2014), Condition 4.4 (item 3), the rate $\log(\sqrt n\vee p_n)$ for a projected signal of the whole
  vector, not for each coefficient.
- *Constants.* The cited conditions leave their constants unspecified ("sufficiently large $M$", an unnamed universal
  constant times prior parameters, a diverging multiple). Their form is "a large enough multiple of the rate", which is
  the form of "a fixed $C_\beta>C_{\rm sel}(s,A)$".
- *Necessity.* The order $\sqrt{\log p/n}$ (the $\log p$ part only) is necessary for exact support recovery for a
  standard Gaussian design, with the support drawn uniformly at random and an unspecified constant: Wainwright (2009,
  information-theoretic limits), Theorem 2 (item 7).
(ii) *The constant is not part of the credibility claim.* The range $C_\beta>C_{\rm sel}(s,A)$ sits in Theorem 2; it is
a proof constant for this posterior, it is not sharp, and the simulated signals are below the proved threshold
(§4.3–4.5).

**Cor 1 hypothesis ($b_{\min}\ge\underline b>0$ fixed). Route: Literature.** *Core, same form:* Fan and Lv (2008),
Condition 3 at $\kappa=0$ ($\min_i|\beta_i|\ge c_2$), with unit-variance predictors and fixed $\sigma$ (item 15(b)).
*Supporting:* the proofs of Song and Liang's Theorem 2.3 (supplement pp. 5–6) and Theorem S (supplement p. 15) treat
$\min_i|\beta^*_i|$ as a positive constant (item 2). Two precisions on the comparison with Song and Liang: their
statements give no lower bound, so this is a fact about their proofs; and their constant is on raw coefficients with a
fixed $\sigma^*$, while $\underline b$ bounds standardised effects. With these in mind, A7′(b), which lets the effects
shrink like $t_{n,p}$, asks less than their proofs use, and Corollary 1 is the statement that corresponds to theirs one
to one. In plain English, fixed effects is the classical fixed-parameter setting.
The hypothesis implies L-07(b) with $C_\beta=C_{\rm sel}(s,A)+1$ at every $n\ge n^*(\underline b,\varphi,A,s)$. The tag
stays "uses L-07, part (b) (sufficient special case; no new row)"; the ledger carries the hypothesis as Note 1 on L-07.

**Empirical route.** Not used; no property and no threshold is named, and no experiment is proposed.

## 3. Sketch, and where each assumption is used

**Sketch.** Subtract $\alpha^*$ from the response and divide by $\sigma_*$: the model marginal does not change, so take
unit noise ([PF] Step 0). Build an event $\mathcal A_n$ on the raw design alone, of probability at least
$1-5n^Ae^{-c_2n/L^4}$: sample variances within a factor 2 of the population ones, and a lower isometry on directions
with at most $q_n=\min\{p,\lceil C_q\log n\rceil\}$ nonzero entries ([FL] Step 1). On $\mathcal A_n$ the standardised
design satisfies the four hypotheses of the fixed-design theorem T03♯: bounded energy (E), a fixed floor (F$_\lambda$)
on $S_0$ plus at most $j_0$ nulls, a floor $g_0$ (F$_w$) on $S_0$ plus $O(\log n)$ nulls, and, for (b), the sample
beta-min BM($c$) with $c=C_\beta^2/16>c_0$ ([FL] Steps 2–5). The noise is independent of the design, so conditionally
on the design the posterior is a fixed-design posterior with exact Gaussian noise ([PF] Step 2). In the fixed-design
theorem, the truncated beta-binomial prior bounds the posterior mass above the size cutoff $m^\sharp_n=O(\log n)$;
below it, the weak floor gives full rank, the Gaussian projection laws and the determinant penalty for extra
predictors, and the strong floor bounds the loss from omitting a strong predictor in a rival with at most $j_0$ nulls
(rivals with more nulls are absorbed by the superset tail). T03♯ gives the two bounds for every
such design; a diagonal argument makes them uniform over the class (`L-RAND.md` (U)), and integrating over the design
adds $P(\mathcal A_n^c)$ ([PF] Steps 3–4). The PIP, HPM and MPM claims are deterministic (`L-POST.md`). For Δ2, the
fixed-design bound in expectation (Prop. ER, `Wave3/W3-POST2/lemmas/C_expectation.md` case (i)) is integrated the same
way ([PF] Step 6).

### 3.1 By assumption

"Step 6" is [PF] Step 6 (the proof of Δ2): (1) the cited fixed-design bound, l.197–205; (2) the design event,
l.206–208; (3) the integration, l.209–214. [ER] is the proposition it cites.

| Assumption | Where it is used (file, step, lines) | For what |
|---|---|---|
| **A1** | [PF] Step 0, l.85–94; [FL] Step 1, l.96–99 (through B1(a), B2-core); [PF] Step 2, l.124–131, and Step 3, l.141–143; inside the core: [T03R] Lemma B, l.138–143, and (C2), l.174; [T03R] T02(i♯), l.93. Step 6 (3), l.209–211; [ER] Lemma C2, l.35–36 | $\alpha^*,\sigma_*$ deterministic, so the reduction to unit noise is exact; i.i.d. rows, for the probability of $\mathcal A_n$; noise independent of the design, for conditioning and Fubini (also in Step 6); **exact normality**: $\chi^2$ laws of projected noise, and the identity $E[m_b/f_0]=1$ behind the bound on the posterior model size |
| **A2** ($1\le s_0\le s$) | [PF] Step 0, l.97; [FL] Step 2, l.102 and l.108; [FL] Step 3, l.115–117, and Step 4, l.131–135; [PF] Step 3, l.134–138. Step 6 (1), l.197–205 | $S_0\ne\emptyset$; $s_0\le K$ once $n\ge2s$; the energy bound sums at most $s$ terms; both windows fit inside $q_n$; constants are maxima over the finitely many $s_0'\le s$ (also in Step 6) |
| **A3** | [FL] Step 1, l.98–99; Step 2, l.101; Step 4, l.131; Step 5, l.143; [PF] Step 5, l.181; inside the core: [T03R] (C8), l.197. Step 6 (3), l.212–214 | $P(\mathcal A_n^c)\le5n^Ae^{-c_2n/L^4}$ (also in Step 6); $p_{\rm ret}=p\ge2$; $\log\binom p{s_0}\le s_0A\log n$, so the weak window is $O(\log n)$; $\log(p\sqrt n)\ge\tfrac12\log n$; $\log(p\sqrt n)\le(A+\tfrac12)\log n$ (Cor 1); the count $n^{As_0}$ of deletion patterns, which fixes $j_0$ and $C_*$ |
| **A4**, first clause (positive finite variances) | [LS] §0 and A5, A7′ (definitions); [FL] Step 0, l.93–94, and "Deterministic interface", l.55–58. Step 6 (2), l.206–208, uses that interface on $\mathcal A_n$ | it defines $\zeta_j$, $b_j$ and $\operatorname{Corr}(x_T)$, and it enters the deterministic interface on $\mathcal A_n$ |
| **A4**, sub-Gaussian clause | [FL] Step 0, l.88–94, and Step 1, l.96–99, only. Step 6 (3), l.212–214, through the same bound | the probability of $\mathcal A_n$ (constant $L$, window $c=C_q+1$) |
| **A5** | [FL] Step 0, l.92–93; Step 4, l.129–139; inside the core: [T03R] (B1), l.139, (C4)–(C5), l.178–185, (C8), l.194–197. Step 6 (1): hypothesis (F$_w$) of [ER] case (i), used at [ER] l.49–53 | (F$_w$) with $g_0=c_\psi/8$ on $S_0\cup J$, $\lvert J\rvert\le m^\sharp_n$: full rank, exact $\chi^2_{\lvert J\rvert}$ laws and the Occam factor $(n+1)^{-\lvert J\rvert/2}(1+1/g_0)^{\lvert J\rvert/2}$ for supersets; rivals with more than $j_0$ nulls are absorbed by the superset tail |
| **A6** | [FL] Step 2 (ii), l.103–109, with `Dept/a6_snr/BRIDGE.md` Lemma BS, l.140–150; inside the core: [T03R] l.76–97. Step 6 (1): hypothesis (E) of [ER], used in Lemmas C1–C2, l.17–39 | $\varphi^2\sum_{j\in S_0}b_j^2\le\bar\kappa$, so $b_j\le\sqrt{\bar\kappa}/\varphi$; then (E): $\|\mu\|^2\le nM_E$, $M_E=2s^2\bar\kappa/\varphi^2$; the response scale stays in a fixed range ($P(\mathcal B_n^c)\le(8+24M)/(n-1)$) and the true model's marginal likelihood is bounded below (Lemma den′) |
| **A7′(a)** | [FL] Step 2 (ii), l.103–106 (case $J=\emptyset$); Step 3, l.114–125; Step 5, l.141–142. Inside the core, for rivals with at most $j_0$ nulls only: [T03R] (B2), l.140, (C3), l.176, (C6)(b), l.190, (C7), l.192, and through them (C10), l.201. Inside the core, at $J=\emptyset$, in the size tail: [T03R] T02(i♯) and Lemma den′, l.76–97 ($\lambda_{\min}(R_{S_0})\ge\varphi_0^2$). Step 6 (1): hypotheses (F$_\lambda$) and (F$_0$) of [ER] (Lemma C1, l.17–29; l.51–53) | with A6, the bound on each $b_j$; (F$_\lambda$) with $\varphi_0=\varphi/2$ on $S_0\cup J$, $\lvert J\rvert\le j_0$; the factor $\varphi$ in the passage from $b_j$ to the sample beta-min; in the core, the signal left by a rival that misses a true predictor **and has at most $j_0$ nulls**, $\Delta_S\ge(n-1)\varphi_0^2\theta^{*2}_j$, and the ridge correction for such rivals; at $J=\emptyset$, the constant $C_\Lambda$ of the size-tail bound |
| **A7′(b)** | [FL] Step 5, l.146–147; [PF] Step 4 (b), l.167–171; inside the core: [T03R] (C7), l.192, and (C10), l.201. Step 6 (2), l.206–208, and hypothesis BM($c$) of [ER] case (i), l.51–53 | BM($c$): every rival of size at most $m^\sharp_n$ that misses a true predictor and has at most $j_0$ nulls loses signal $\ge c_0\log n$ ([T03R] (C7), (C10)), which beats the noise ($4C_*$) and the prior and multiplicity cost ($32[s_0(A+1)+2]$). Rivals with more than $j_0$ nulls get no signal bound: they are bounded by the crude ratio (C6)(a) and the superset tail (C8), which rests on A5. Models larger than $m^\sharp_n$ are bounded by the size tail (C9). In (a) only the threshold of A7′(b) is used, for the predictors of $J_n$ ([FL] Step 5, l.141–145; [P3] (iv), l.366–378). In Cor 1 it is derived ([PF] Step 5, l.180–186) |

So every assumption is used. A5 and A7′(a) are used on two different windows and are not merged ([LS], "Two floors").

### 3.2 By step

| # | Step | File, place | Assumptions |
|---|---|---|---|
| 1 | Reduction to $\alpha^*=0$, $\sigma_*=1$ | [PF] Step 0; `L-SCORE.md` (1)(e), l.25–27 | A1, A2 |
| 2 | Window: sets of at most $q_n$ predictors are sparse sets with $c=C_q+1$ | [FL] Step 0 | A4, A5 |
| 3 | $P(\mathcal A_n^c)\le5n^Ae^{-c_2n/L^4}$ | [FL] Step 1; B1(a), B2-core in `Wave3/W3-DIST/work/E_bridges/` | A1, A3, A4 |
| 4 | $p_{\rm ret}=p\ge2$, $\operatorname{supp}\theta^*=S_0$, $s_0\le K$ | [FL] Step 2 | A2, A3 |
| 5 | Energy (E) | [FL] Step 2 (ii); `BRIDGE.md` Lemma BS | A6, A7′(a), A2 |
| 6 | Strong window (F$_\lambda$) | [FL] Step 3 | A7′(a), A2, A3 |
| 7 | Weak window (F$_w$) | [FL] Step 4; [T03R] E2(ii), l.54 | A5, A3, A2 |
| 8 | $J_n\subseteq J^{\rm samp}_n(c)$, $c=C_\beta^2/16>c_0$; BM($c$) under A7′(b) | [FL] Step 5 | A7′(b) (threshold only for (a)), A7′(a), A3 |
| 9 | On $\mathcal A_n$: fixed-design posterior, independent $N_n(0,I_n)$ noise | [PF] Step 2; [FL] Step 6 | A1 |
| 10 | Fixed-design core T03♯ (cited; `INFRA/registry/claims.tsv:344`, `:477-481`) | `L-T03sharp.md` (iv), (i); `Wave3/W3-POST/STATEMENT.md` Theorem 1, items 1 and 5; [T03R] §2, §5, §6 | through (E), (F$_\lambda$), (F$_w$), BM($c$), G |
| 11 | Uniform transfer and integration | `L-RAND.md` (U); [PF] Step 3 | A1, A2 |
| 12 | Assembly of (a), (b); PIP, HPM, MPM | [PF] Step 4; `L-POST.md` 1, 2, 4 | none new |
| 13 | Cor 1 | [PF] Step 5 | A3 |
| 14 | Δ2 | [PF] Step 6; `C_expectation.md` case (i) (`claims.tsv:362`) | as (b) |

## 4. Beta-min, A7′(b)

### 4.1 Form
$\varphi\,b_{\min}\ge C_\beta\,t_{n,p}$; in raw units
$$\min_{j\in S_0}|\beta^*_j|\operatorname{sd}(x_j)\ \ge\ \frac{C_\beta}{\varphi}\ \sigma_*\sqrt{\frac{\log p+\tfrac12\log n}{n}} .$$
A lower bound on each nonzero coefficient, in units of the noise standard deviation, divided by the eigenvalue factor
of A7′(a). It pays the log prior cost of searching among $p$ predictors and the half-$\log n$ determinant cost of the
unit-information prior.

### 4.2 Rate: standard (items in §6, all verified)
- **Sufficient conditions of the same form, by regime.** Ours: $\varphi^2b_{\min}^2\ge C_\beta^2[\log p+\tfrac12\log n]/n$.
  - *$p\ge n^a$ for a fixed $a>0$.* Then $\log p\le\log(p\sqrt n)\le(1+\tfrac1{2a})\log p$, so $t_{n,p}$ has the order
    $\sqrt{\log p/n}$. Per-coefficient conditions with a fixed multiplier: Yang, Wainwright and Jordan (2016),
    Corollary 1, (9a): $\min_{j\in S}|\beta^*_j|^2\ge c_0(\alpha+\kappa+L)\sigma_0^2\log p/n$ (they take $p\ge n$; their
    Theorem 1, (8), has the same threshold and is named there "the $\beta_{\min}$-condition"). Castillo, Schmidt-Hieber
    and van der Vaart (2015), Theorem 5 and Corollary 1: threshold $M\sqrt{\log p}/\|X\|$ under compatibility
    conditions; with fixed sparsity, bounded compatibility factors and column norms of order $\sqrt n$ this is of order
    $\sqrt{\log p/n}$.
  - *$p$ growing more slowly than every power of $n$ (including fixed $p$).* The order is $\sqrt{\log n/n}$, above $\sqrt{\log p/n}$. Support
    for the two-term rate: Rossell (2022), (9), per coefficient:
    $\min_j|\theta^*_j|^2/\phi^*\gg[\log(\tau n)+(1+c)\log p]/n$ (a diverging multiple, so a fixed $C_\beta$ asks less
    in rate; their first term carries their prior dispersion $\tau$). Narisetty and He (2014), Condition 4.4:
    $\Delta_n(K)>5\sigma^2|t|(1+\delta)\log(\sqrt n\vee p_n)$, the rate $\log(\sqrt n\vee p_n)$ for a projected signal of
    the whole vector, not for each coefficient.
  - *Same order, stronger in rate (not of the same form):* Meinshausen and Yu (2009), Corollary 2:
    $\min|\beta_k|\gg\sigma t_n\sqrt{\log p_n/n}$; it needs $t_n\to\infty$, $s_n=o(t_n^2e_n^{-4})$ and their
    incoherent-design condition.
- **The $\log p$ part is necessary** for exact support recovery by any method, for a standard Gaussian design with the
  support drawn uniformly at random and an unspecified constant: Wainwright (2009, information-theoretic limits),
  Theorem 2. Its bound is in $\log(p/s)$, which has the order $\log p$ for a fixed $s_0$ and growing $p$. These
  qualifiers are kept whenever it is cited.
- **The $\tfrac12\log n$ part is the price of the unit-information prior**, and some multiple of it is necessary for
  this posterior (§1.4 note 4). The same term is $\log(\sqrt n\vee p_n)$ in Narisetty and He and $\log(\tau n)$ in
  Rossell. Under A3, $\tfrac12\log n\le\log(p\sqrt n)\le(A+\tfrac12)\log n$, so the threshold is always of order
  $\sqrt{\log n/n}$, and of order $\sqrt{\log p/n}$ when $p\ge n^a$ for a fixed $a>0$.

### 4.3 The constant
$C_\beta>C_{\rm sel}(s,A)=4\sqrt{c_0(s,A)}$ (formula in §1.1; the same formula is in
`Dept/proofs_fix/tex/fragments/05d_F2_csel_remark.tex` and `Docs/Writing/manuscript/sections/appendices.tex`,
"Explicit constants"). The maximum in $c_0$ is attained at $k=s$ for every $s\ge1$ and $A\ge1$, because $j_0(k)$,
$C_*(k,A)$ and $32[k(A+1)+2]$ increase in $k$; so $c_0(s,A)=\max\{4C_*(s,A),\,32[s(A+1)+2]\}$. Values:

| $C_{\rm sel}(s,A)$ | $A=1$ | $A=1.5$ | $A=2$ | $A=3$ |
|---|---|---|---|---|
| $s=1$ | 45.3 | 48.0 | 56.5 | 74.4 |
| $s=2$ | 55.4 | 62.2 | 74.4 | 100.0 |
| $s=5$ | 78.4 | 91.8 | 111.4 | 152.4 |
| $s=10$ | 106.1 | 126.2 | 154.1 | 212.4 |

**Scope of "at least 106".** The brief's figure is the row $s=10$: $C_{\rm sel}(s,A)\ge4\sqrt{32(10\cdot2+2)}=106.13$ for
all $s\ge10$, $A\ge1$ ($s_0=10$ is the S1 suite). It is not a bound over the whole theorem: the smallest value is
$C_{\rm sel}(1,1)=4\sqrt{128}\approx45.25$.

### 4.4 What the proof consumes
The only use of A7′(b) is [FL] Step 5: on $\mathcal A_n$, $\theta^{*2}_j\ge b_j^2/2$ and $\varphi_0^2=\varphi^2/4$, and
the core needs $\theta^{*2}_{\min}\ge c\log n/(n\varphi_0^2)$ with $c>c_0$. So the proof consumes exactly
$$\varphi\,b_{\min}\ \ge\ C'\,r_n\quad\text{for a fixed }C'>\sqrt{8c_0(s,A)}=C_{\rm sel}/\sqrt2 ,$$
and A7′(b) implies it because $\log(p\sqrt n)\ge\tfrac12\log n$. The factor $4=\sqrt{16}$ in $C_{\rm sel}$ is the
square root of the product of three losses: 2 (sample against population standard deviation), 4 ($\varphi_0=\varphi/2$) and 2 (the last
inequality). The third is a real loss only when $p$ is small: if $p\ge n^a$, then $\log(p\sqrt n)\ge(a+\tfrac12)\log n$
and A7′(b) with any $C_\beta>C_{\rm sel}/\sqrt{2a+1}$ is enough. This is [LS] note (1) in general form ($49.8$ at
$s=5$, $a=A=2$). The statement keeps the single constant $C_{\rm sel}(s,A)$, valid for all $2\le p\le n^A$ (O-4).

### 4.5 Scope, recorded plainly: the simulations against the threshold (one formula, one set of numbers)

**The quantity.** For a simulated cell $(n,p,s_0)$ with a given $\beta^*$, put
$$A_n:=\max\{1,\log p/\log n\},\qquad c_{\rm ach}:=\frac{\varphi\,b_{\min}}{t_{n,p}},\qquad G:=\frac{C_{\rm sel}(s_0,A_n)}{c_{\rm ach}}=\frac{C_{\rm sel}(s_0,A_n)\,t_{n,p}}{\varphi\,b_{\min}} ,$$
with $t_{n,p}=\sqrt{\log(p\sqrt n)/n}$. $c_{\rm ach}$ is the largest multiplier $C_\beta$ for which the cell satisfies
the inequality of A7′(b). Theorem 2(b) needs $c_{\rm ach}>C_{\rm sel}$; $G$ is the factor by which the cell falls
short. $A_n$ is the smallest exponent admissible at that row, which gives the smallest $C_{\rm sel}$, so $G$ is a lower
bound on the gap.

**Inputs.**
- *S1* (SDA E0, E4, E5; `Dept/song_assumptions/tables/e4_bounded_signal.tsv`, S1_01–S1_16): $s_0=10$, unit variances,
  $\sigma_*=1$, $\operatorname{Corr}=0.6^{|j-k|}$, $b_{\min}=2\,\mathrm{SNR}\sqrt{\log p/n}$ and $b_{\max}=1.5\,b_{\min}$,
  $\mathrm{SNR}\in\{0.5,1,2,3\}$.
- *$p=10^6$* (`Docs/Experiments/P1M/DECISIONS.md` D-10; `Docs/Experiments/P1M/EXPERIMENT_PLAN.md` §2.1–2.3):
  $s_0=5$, unit variances, $\sigma_*=1$, $\operatorname{Corr}=0.6^{|j-k|}$, $\beta^*=a\,(1,-0.8,0.9,-0.7,0.6)$ with $a=1$
  (strong: $b_{\min}=0.6$, $b_{\max}=1$) or $a=0.6$ (weak: $b_{\min}=0.36$, $b_{\max}=0.6$); $n=200$, and $n=400$ planned.
- *$\varphi$.* $\varphi^2=(1-0.6)/(1+0.6)=0.25$, so $\varphi=0.5$ (§2.3, L-07(a)). This is nearly the best admissible
  value: A7′(a) includes blocks of $j_0+1$ adjacent predictors, whose smallest eigenvalue is within $0.01$ of $0.25$
  (in S1 the exact value on $S_0$ alone is $0.256$, SDA E5).

**Numbers.** $c_{\max}:=b_{\max}/t_{n,p}$ is the achieved multiplier of the *largest* effect with $\varphi$ set to 1,
an upper bound for every coordinate and every admissible $\varphi$. Table entries are rounded.

| Cell | $(n,p)$ | $A_n$ | $C_{\rm sel}(s_0,A_n)$ | $t_{n,p}$ | $b_{\min}$ | $c_{\rm ach}$ ($\varphi=0.5$) | **$G$** | $c_{\max}$ ($\varphi=1$) |
|---|---|---|---|---|---|---|---|---|
| S1, SNR 3 | (500, 500) | 1.00 | 106.1 | 0.1365 | 0.669 | 2.45 | **43** | 7.35 |
| S1, SNR 3 | (500, 5000) | 1.37 | 119.8 | 0.1525 | 0.783 | 2.57 | **47** | 7.70 |
| S1, SNR 3 | (1000, 500) | 1.00 | 106.1 | 0.0983 | 0.473 | 2.41 | **44** | 7.22 |
| S1, SNR 3 | (1000, 5000) | 1.23 | 112.3 | 0.1094 | 0.554 | 2.53 | **44** | 7.59 |
| S1, SNR 2 | four cells | as above | as above | as above | $\tfrac23$ of SNR 3 | 1.60–1.71 | **65–70** | 4.81–5.14 |
| S1, SNR 1 | four cells | as above | as above | as above | $\tfrac13$ of SNR 3 | 0.80–0.86 | **130–140** | 2.41–2.57 |
| S1, SNR 0.5 | four cells | as above | as above | as above | $\tfrac16$ of SNR 3 | 0.40–0.43 | **260–280** | 1.20–1.28 |
| $10^6$, strong | (200, $10^6$) | 2.61 | 137.8 | 0.2869 | 0.6 | 1.05 | **132** | 3.49 |
| $10^6$, weak | (200, $10^6$) | 2.61 | 137.8 | 0.2869 | 0.36 | 0.63 | **220** | 2.09 |
| $10^6$, strong (planned) | (400, $10^6$) | 2.31 | 125.4 | 0.2050 | 0.6 | 1.46 | **86** | 4.88 |
| $10^6$, weak (planned) | (400, $10^6$) | 2.31 | 125.4 | 0.2050 | 0.36 | 0.88 | **143** | 2.93 |

The gap $G$ uses the smallest active effect and the stated $\varphi$; it is the single figure to quote. The
largest-effect comparison $c_{\max}$ sets $\varphi=1$, so it can certify that the strong set is empty for every
admissible $\varphi$.

**What follows.**
- *Part (b) is not reached in any simulated cell:* $G\ge43$ in S1 and $G\ge85$ at $p=10^6$ (the smallest values are
  $43.3$ and $85.7$; the table prints the latter as 86); in S2 the shortfall is at least 39 before $\varphi$ (S2 bullet
  below).
- *Part (a) is not reached either, in any cell.* The strong set $J_n$ is empty for every admissible $C_\beta$ and every
  $\varphi\le1$, because the largest effect is below the threshold everywhere:
  - S1: $c_{\max}\le7.71$ (the largest value is $7.7038$, printed as 7.70 in the table), against
    $C_{\rm sel}\ge106.1$;
  - S2: $c_{\max}\le2.61$ and $2.56$ (S2 bullet below), against $C_{\rm sel}\ge102.7$;
  - every cell of the $p\ge10^4$ plan (`Docs/Experiments/P1M/DECISIONS.md` D-10 and H-1;
    `Docs/Experiments/P1M/EXPERIMENT_PLAN.md` §2.3, rungs A to C: the AR, ADJ-OPP, ADJ, IND, BLK and FAC designs, strong
    and weak signals, $n$ from 100 to 800 at $p=10^4$, 200 and 400 at $10^5$ and $10^6$, and the conditional $n=1000$
    cell at $10^6$): with unit predictor variances, $\sigma_*=1$ and $\lvert\beta^*_j\rvert\le1$,
    $c_{\max}\le1/t_{n,p}\le7.99$ on the plan's rows (the largest value is at $n=800$, $p=10^4$), against
    $C_{\rm sel}\ge45.25$. The provers confirm the unit variances from the plan: the table of design families in
    `EXPERIMENT_PLAN.md` §2.2 is headed "law of x (unit variances)", and §2.1 sets $\sigma_*=1$. (The plan's null
    control has $S_0=\emptyset$; it is outside the theorem, and $J_n=\emptyset$ there by definition.)
- *Against the weaker inequality the proof consumes* (§4.4: $\sqrt{8c_0}\,r_n$ in place of $C_{\rm sel}\,t_{n,p}$), the
  shortfall is still a factor 24 to 26 at S1, SNR 3, and 53 at the strong $10^6$ cell.
- *Corollary 1* concerns a sequence with fixed effects, from $n^*$ on. For $\underline b=1$, $\varphi=1$:
  $n^*\approx3.3\times10^4$ at $(s,A)=(1,1)$, $1.1\times10^5$ at $(5,1)$, $2.1\times10^5$ at $(10,1)$, $4.1\times10^5$ at
  $(5,2)$. S1's effects shrink like $\sqrt{\log p/n}$ by construction, so S1 is not such a sequence. The $10^6$ design
  has fixed effects, but its rows are far below $n^*$.
- *S2* ($p=1000$; the table has the two pairings $(n,s_0)=(50,5)$ and $(100,10)$, 60 cells each):
  $C_{\rm sel}(s_0,A_n)\,t_{n,p}=43.2$ and $38.3$; the largest $b_{\min}$ is $1.095$ and $0.775$, so the shortfall is at
  least 39 and 49 before $\varphi$. The largest effect gives $c_{\max}\le2.61$ and $2.56$.
  (`Dept/song_assumptions/tables/e4_bounded_signal.tsv`.)
- *Reading.* In S1 exact recovery is 92–98 out of 100 at SNR 2 and 3 (SDA E0), at $c_{\rm ach}$ between 1.6 and 2.6,
  that is 40 to 70 times below the proved threshold. The value $\sqrt2$ of §1.4 note 4 is proved in a two-predictor
  example with independent predictors; it locates no boundary for S1. The simulations are evidence
  about the method at signals that the hypotheses of Theorem 2 do not reach; they are not instances of the theorem, and
  the paper must not present them as such. A numerical detection boundary cannot be read from the sufficient constant.
- *Not sharp.* Failure is proved only below $\sqrt2$, in the two-predictor example of §1.4 note 4. The proved sufficient constant is at least
  $45.25$, that is 32 times $\sqrt2$, and 75 times at $s=10$. Each step that produces it is conservative
  ([LS] note (1)).
- *Wording for the paper* ([LS] §5 item 3, kept): "for every fixed $C_\beta$ larger than a constant
  $C_{\rm sel}(s,A)$, given explicitly in the supplement and not sharp". Add one sentence: the signals of the
  simulation study are below this threshold.
- *Out of scope here:* sharpening the constant (a route to about $5.16(1+\eta)$ is an optional item,
  `FOLLOW_UPS.md` §4, l.104).

## 5. Open points

- **O-1 (Δ2; ruled).** The judge accepted Δ2 with the text now in §1.2 (b). The statement of (b) is therefore
  stronger than [LS], and phase 2 must check its proof ([PF] Step 6 and Prop. ER case (i) against the sentence; the
  Markov step; the lower-bound line of note 3; the "$\mathrm{PIP}_j>q$" line of note 5).
- **O-2 (possible strengthening, not proposed).** The rate in (a) is not sharp. The checked fixed-design argument
  already gives $O_P(n^{-1/2})$ there: in [P3] (iv), l.374–378, the two terms are $O_P(n^{-1/2})$ and
  $O_P(n^{-2}+(\log n)^{(j_0+1)/2}/n)$; the superset term, the only source of $\sqrt{\log n}$, does not enter. The
  registered statement (`L-T03sharp.md` (iv)) and `L-RAND.md` (U) are written with $r_n$. The gain is $\sqrt{\log n}$
  in a bound that is not sharp in either form, and (a) and (b) now share one rate.
- **O-3 (possible strengthening, not proposed).** An expectation bound for (a) is within reach: Lemma C2 of [ER]
  needs no beta-min, and the underfitting term is bounded on the good event by [T03R] (C8) with the constant of (C10)
  applied to $\{S:j\notin S\}$, $j\in J_n$. It is in no checked file; adopting it would need a new phase-1 ruling on the statement
  and a separately checked proof. [LS] note (7) also
  leaves it out.
- **O-4 (a weaker form of row L-07(b); not adopted).** The proof consumes "$\varphi\,b_{\min}\ge C'\,r_n$ for a fixed
  $C'>\sqrt{8c_0(s,A)}$" (§4.4), which A7′(b) implies. The provers did not propose it and the judge did not adopt it:
  it would be a CHANGES on L-07 and would hide $\log p$ inside the constant. If it returns, it needs the fixed $C'$.
- **O-5 (ledger; ruled).** The posterior of §1.1 is a definition, not an assumption on the law of the data. The judge
  ruled that it gets no ledger row.
- **O-6 (scope).** $s_0=0$ is not claimed, so "consistency around the true model" excludes the null model. The
  fixed-design core assumes $s_0\ge1$. An HQ adviser lists the null model as the first thing a referee may ask
  (`Docs/HQ/advisers/MILD_POINTS_FABLE_2026-12-01.md`, last section, item 1). Not proposed in this cycle.
- **O-7 (credibility comparisons).** The judge accepted the stronger population condition for L-05 and the unit-noise
  conversion for L-06; both rows are passed. L-07 is pending the judge's check of J1-1 (L-07(b) by regime, for the form
  and the rate only, never for the constant) and J1-2 (the Literature route of the Corollary 1 hypothesis) (§2.3).
- **O-8 (wording, for Writing; no ledger text involved).** The plain-English text under A7′ in [LS] says that below
  $\sqrt{\log p/n}$ "no method can recover the support uniformly over the unknown support locations". The cited result
  is for a standard Gaussian design and a random support, with an unspecified constant; the sentence should say so. In
  [LS] note (6), "for every data set in the proof domain" should add "with no predictor dropped" (note 3 of §1.4 has
  the exact form).
- **O-9 (available, not proposed).** With no beta-min at all, the fixed-design core also gives
  $\Pi(S\supsetneq S_0\mid D_n)=O_P(r_n)$ (`L-T03sharp.md`, l.29; random design by `L-RAND.md` (T)). It does not control
  swaps, so it is not a statement about false positives, and it is left out.
- **O-10 (consumers).** No ledger row changes, so no theorem is marked REVISIT.
- **O-11 (for the owner; recorded by the judge).** Theorem 3's corollary (Cor M1(ii)) cites "the conclusion of
  Theorem 2(b)". With Δ2 that phrase now includes the expectation bound and the rate for
  $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)$. So Theorem 3 either names the conclusions it takes, or checks the expectation
  form for the candidate problem.
- **O-12 (for the owner at phase-1 approval; recorded by the judge).** L-07(b) passes as a condition of standard form
  and rate only. The constant $C_{\rm sel}(s,A)\ge45.25$ sits in the theorem, is not sharp, and no simulated cell of
  S1, S2 or the $p\ge10^4$ plan reaches it; the strong set of part (a) is empty in all of them (§4.5).

## 6. Literature: the 18 items as verified, and unreachable sources

All 18 items: VERIFIED, `round1/CITE_VERIFY.md` (verifier: Sonnet 5.5; every source opened and read by the verifier;
all DOIs confirmed against Crossref or arXiv metadata). The table records, for each item, the version read, the place,
and the verifier's finding on form and on strength. Strength is from the point of view of our condition: **match** =
same form and strength; **stronger** = the cited condition implies ours; **different** = not nested, or a different
object. **Core** = a route rests on it; **supp.** = supporting.

| # | Role | Supports | Reference; DOI | Version read; place | Form, as verified | Strength, as verified |
|---|---|---|---|---|---|---|
| 1 | core (L-02); supp. (L-01, L-04, L-05, L-06) | L-01, L-02, L-04, L-05, L-06 | Song, Q. and Liang, F. (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *JRSS-B* 77(5), 947–972. doi:10.1111/rssb.12095 | journal version, owner's copy; journal pages. Model (1), p. 947; density (2), (3), (4), p. 950; Theorem 1 ($\lvert x_j\rvert\le1$), p. 952; Condition 1, p. 953; Condition 3, p. 955 | Gaussian linear model with a random design; (4) is a bound on the number of nonzero coefficients that does not grow with $n$; Condition 1 is a sub-Gaussian-type bound at an absolute scale; Condition 3 has a population eigenvalue floor $\succ\bar r_n\epsilon_n^2$ on sets of $\bar r_n+1$ predictors | L-01: match. L-02: match. L-06: (3) with $\lvert x_j\rvert\le1$ and fixed $\sigma^*$ is stronger than A6. L-04: Condition 1 is the same type, not nested. L-05: Condition 3 is stronger than A5 in the floor, same type |
| 2 | supp. (Cor 1 hypothesis, L-03, L-05, L-07(a)) | Cor 1, L-03, L-05, L-07(a) | same paper, online supplement | supplement, owner's copy; supplement pages. Proof of Theorem 2.3, pp. 5–6; Theorem S with (22)–(23), p. 13; its proof, p. 15; (26), p. 15; Cor S1, p. 16 | sample eigenvalue conditions (22)–(23), (26) on sets of size $\lvert\mathbf t\rvert+\bar r_n$; $P_n<n^{\kappa\log n}$ in Cor S1 | the statements give **no lower bound on the effects**; both proofs treat $c=\min_i\lvert\beta^*_i\rvert$ as a positive constant (raw coefficients, fixed $\sigma^*$); $l_n$ may vanish; (22)–(23) against A7′(a): different (not nested) |
| 3 | core (L-02; L-07(b), two-term rate); supp. (L-04, L-05) | L-02, L-04, L-05, L-07(b) | Narisetty, N. N. and He, X. (2014). Bayesian variable selection with shrinking and diffusing priors. *Ann. Statist.* 42(2), 789–817. doi:10.1214/14-AOS1207 | arXiv:1405.6545v1 (journal-format reprint; article pages). Conditions 4.3, 4.4, 4.5, p. 11; Lemma 6.1, p. 16 | 4.3: "the size of the true model $\lvert t\rvert$ is fixed". 4.4: $\Delta_n(K)>5\sigma^2\lvert t\rvert(1+\delta)\log(\sqrt n\vee p_n)$, a bound on a projected signal of the whole vector. 4.5: sample eigenvalue condition. Lemma 6.1: isotropic sub-Gaussian rows | L-02: match. L-07(b): match for the two-term rate; different from a per-coefficient bound (it carries the factor $\lvert t\rvert$). Remark 5 (p. 16) is an $\ell_2$ statement and is **not cited**. 4.5: different (smallest nonzero eigenvalue, plus an upper bound). Lemma 6.1: stronger than A4 |
| 4 | core (L-07(a), L-07(b)); supp. (L-06) | L-06, L-07(a), L-07(b) | Yang, Y., Wainwright, M. J. and Jordan, M. I. (2016). On the computational complexity of high-dimensional Bayesian variable selection. *Ann. Statist.* 44(6), 2497–2532. doi:10.1214/15-AOS1417 | arXiv:1505.07925v1 (not the journal text; numbering may differ). Assumption A (7a), p. 7; Assumption B, RE($s$), p. 8; Theorem 1 with (8), Corollary 1 with (9a), p. 9 | RE($s$): a fixed lower sample eigenvalue on all sets of size up to $s=Ks^*$. (9a): $\min_{j\in S}\lvert\beta^*_j\rvert^2\ge c_0(\alpha+\kappa+L)\sigma_0^2\log p/n$, per coefficient; (8) is named "$\beta_{\min}$-condition". (7a): an upper bound on the signal energy | L-07(a): stronger than the anchored A7′(a) (all subsets, sample matrix of a fixed design). L-07(b): match for form and rate with $p\ge n$ (no $\tfrac12\log n$ term); constant unspecified. L-06: same type; their bound grows with $g$ |
| 5 | core (L-07(a), L-07(b)) | L-07(a), L-07(b) | Castillo, I., Schmidt-Hieber, J. and van der Vaart, A. (2015). Bayesian linear regression with sparse priors. *Ann. Statist.* 43(5), 1986–2018. doi:10.1214/15-AOS1334 | arXiv:1403.0735v3 (journal-format reprint). Definition 2.3 and next sentence, p. 7; Theorem 5 and Corollary 1, pp. 13–14 | sparse singular values "for $s$ equal to (a multiple of) the dimension of the true parameter vector are bounded away from zero"; detection threshold of order $\sqrt{\log p}/\|X\|$ on each coordinate, with no lower bound on the others | L-07(a): stronger than the anchored A7′(a) (sample, all sparse vectors). L-07(b): match in order with fixed sparsity and column norms $\sqrt n$; "sufficiently large $M$"; needs compatibility conditions; known unit noise variance |
| 6 | core (L-07(b), two-term rate) | L-07(b) | Rossell, D. (2022). Concentration of posterior model probabilities and normalized $L_0$ criteria. *Bayesian Anal.* 17(2), 565–591. doi:10.1214/21-BA1262 | arXiv:1806.04071v7. Condition (9), p. 11 | $\min_j\lvert\theta^*_j\rvert^2/\phi^*\gg[\log(\tau n)+(1+c)\log p]/n$: per coefficient, the same two terms as ours | different in the constant: "$\gg$" is a diverging multiple, so a fixed $C_\beta$ asks less in rate; $\tau$ is their prior dispersion. Its sentence on necessity (p. 12) is **not cited**; item 7 is |
| 7 | core (L-07(b), necessity of the order) | L-07(b) | Wainwright, M. J. (2009). Information-theoretic limits on sparsity recovery in the high-dimensional and noisy setting. *IEEE Trans. Inf. Theory* 55(12), 5728–5741. doi:10.1109/TIT.2009.2032816 | arXiv:math/0702301v2. Theorem 2, p. 4 | recovery is impossible when $n<[C'/(s\,\mathcal M^2)]\,s\log(p/s)$: the order $\sqrt{\log p/n}$ in noise units | supports the order only: standard Gaussian design, error averaged over a support drawn uniformly at random, unspecified constant |
| 8 | supp. | L-07(a), population form | Wainwright, M. J. (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inf. Theory* 55(5), 2183–2202. doi:10.1109/TIT.2009.2016018 | arXiv:math/0605740v1. Condition (17), p. 8 | $\Lambda_{\min}(\Sigma_{SS})\ge C_{\min}$ with unit diagonal: a population floor on the support (A7′(a) at $J=\emptyset$) | different: it also assumes $\Lambda_{\max}(\Sigma)\le C_{\max}$ and an incoherence condition; ours has neither but covers $S_0$ plus $j_0$ nulls |
| 9 | core (L-05, L-07(a)) | L-05, L-07(a) | Zhang, C.-H. and Huang, J. (2008). The sparsity and bias of the Lasso selection in high-dimensional linear regression. *Ann. Statist.* 36(4), 1567–1594. doi:10.1214/07-AOS520 | arXiv:0808.0967v1 (journal-format reprint). SRC (2.13), p. 6; Remark 5, p. 13; Proposition 2(i) with (4.5), p. 14 | (4.5): a two-sided population eigenvalue condition on all directions; SRC: the two-sided sample analogue on sets of size $q^*$ | stronger than A5 and A7′(a): (4.5) gives a correlation floor $\rho_*/\rho^*$ on every set (derived, re-derived by the verifier) |
| 10 | core (L-04) | L-04 | Rudelson, M. and Zhou, S. (2013). Reconstruction from anisotropic random measurements. *IEEE Trans. Inf. Theory* 59(6), 3434–3447. doi:10.1109/TIT.2013.2243201 | arXiv:1106.1151v1. Definition 1.5, Theorem 1.6, pp. 5–6 | rows $\Psi A$, $\Psi$ isotropic and $\psi_2$ with constant $\alpha$ in every direction | stronger than A4 (all directions). Centring is not stated in their definition; the implication needs it, and ours has it |
| 11 | core (L-04, the implication) | L-04 | Vershynin, R. (2018). *High-Dimensional Probability*. Cambridge Univ. Press. doi:10.1017/9781108231596 | author's posted first-edition draft of 20 May 2024 (numbering of the print edition not checked). Proposition 2.5.2, book pp. 24, 27 | for centred $X$, $Ee^{\lambda X}\le\exp(C^2\lambda^2\|X\|_{\psi_2}^2)$ | the constant is absolute; it gives A4 with $L=\max\{1,\sqrt2C\alpha\}$ (derived) |
| 12 | supp. | L-05, L-03 | Shin, M., Bhattacharya, A. and Johnson, V. E. (2018). Scalable Bayesian variable selection using nonlocal prior densities in ultrahigh-dimensional settings. *Statistica Sinica* 28(2), 1053–1078. doi:10.5705/ss.202016.0167 | arXiv:1507.07106v4. Assumption 4 and the text after it; comment after Assumption 5, p. 14 | $\nu_{k*}\succ\tau_{n,p}/n$ on sets of size at most $q_n$, "allowed to decrease"; results hold for polynomial $p$ | different (not nested): smallest *nonzero* sample eigenvalue; floor above $c_\psi/n$; no beta-min is assumed |
| 13 | core (L-05, same type) | L-05 | Bickel, P. J., Ritov, Y. and Tsybakov, A. B. (2009). Simultaneous analysis of Lasso and Dantzig selector. *Ann. Statist.* 37(4), 1705–1732. doi:10.1214/08-AOS620 | arXiv:0801.1095v3. Assumption 2 and next paragraph, pp. 8–9 | $\phi_{\min}(s\log n)>c/\log n$ on sets of size $s\log n$ (sample matrix) | match in type; needs bounded $\phi_{\max}$; its floor $c/\log n$ is above our $c_\psi/n$ |
| 14 | supp. | L-05, L-07(b) | Meinshausen, N. and Yu, B. (2009). Lasso-type recovery of sparse representations for high-dimensional data. *Ann. Statist.* 37(1), 246–270. doi:10.1214/07-AOS582 | arXiv:0806.0145v2 (journal-format reprint). §2.2.3, p. 9; Corollary 2, p. 12 | "Sparse eigenvalues can even converge slowly to zero"; $\min\lvert\beta_k\rvert\gg\sigma t_n\sqrt{\log p_n/n}$ | Corollary 2 is stronger in rate (it needs $t_n\to\infty$, $s_n=o(t_n^2e_n^{-4})$ and the incoherent-design condition); match in the order only |
| 15 | core (L-06; Cor 1 hypothesis) | L-06, Cor 1 | Fan, J. and Lv, J. (2008). Sure independence screening for ultrahigh dimensional feature space. *JRSS-B* 70(5), 849–911. doi:10.1111/j.1467-9868.2008.00674.x | arXiv:math/0612857v2. Predictor convention, p. 24; Conditions 2 and 3, p. 25; use of the energy bound, p. 30 | $\operatorname{var}(Y)=O(1)$; $\varepsilon\sim N(0,\sigma^2)$ for some $\sigma>0$; unit-variance predictors; $\min_i\lvert\beta_i\rvert\ge c_2/n^\kappa$ | (a) L-06: match after rescaling to unit noise ($\bar\kappa=C/\sigma^2$). (b) Cor 1: $\kappa=0$ gives a fixed standardised lower bound, same form. Condition 3 also restricts marginal covariances (not ours) |
| 16 | core (L-02; the route does not depend on it) | L-02 | Johnson, V. E. and Rossell, D. (2012). Bayesian model selection in high-dimensional settings. *JASA* 107(498), 649–660. doi:10.1080/01621459.2012.682536 | the publisher's journal file, read from a third-party posting on a university course page; journal pages. §2 and Theorem 1, p. 651 | "The dimension of the true model is regarded as fixed" | match in form; theirs fixes the size and has $p\le n$ |
| 17 | supp. | L-01 | Jiang, W. (2007). Bayesian variable selection for high dimensional generalized linear models: convergence rates of the fitted densities. *Ann. Statist.* 35(4), 1487–1511. doi:10.1214/009053607000000019 | arXiv:0710.3458v1 (journal-format reprint). Set-up, p. 6 | i.i.d. pairs with a random design | different model class (generalised linear models); supports the data structure only |
| 18 | supp. (not used in §2.3 or §4.2) | L-07(b), necessity | Fletcher, A. K., Rangan, S. and Goyal, V. K. (2009). Necessary and sufficient conditions for sparsity pattern recovery. *IEEE Trans. Inf. Theory* 55(12), 5758–5772. doi:10.1109/TIT.2009.2032726 | arXiv:0804.1839v1. Theorem 1, p. 4 | Theorem 1 states the constant $2-\delta$ in its own normalisation: maximum-likelihood recovery fails when $m<\frac{2-\delta}{\mathsf{MAR}\cdot\mathsf{SNR}}k\log(n-k)+k-1$ | different: Gaussian ensemble, maximum-likelihood decoder, and it needs $k\to\infty$, so it does not cover a fixed $s_0$ |

**Core items by row.** L-02: items 1, 3, 16. L-04: 10, 11. L-05: 9, 13. L-06: 15. L-07(a): 4, 5, 9.
L-07(b): 4, 5, 6, 7; item 3 for the two-term rate. Hypothesis of Corollary 1: item 15(b) core; item 2 supporting.

**Unreachable sources.** None: all 18 items were read by the verifier. Items 1 and 2 were read in the owner's copies
(not in the repo). Item 16 was read from a third-party posting of the publisher's file; an open author manuscript
exists (PubMed Central PMC3867525), and L-02 does not depend on this item. Journal texts not read, whose numbering
may differ from the versions cited: items 4, 6, 8, 10, 12, and the print edition of item 11. No route depends on a
journal-only text.
