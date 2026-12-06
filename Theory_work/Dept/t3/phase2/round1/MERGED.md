# Theorem 3 (misspecification) and Corollary 2 (many candidates): final proof, phase 2, round 1: MERGED

Prover-F, 2026-12-06. Unified text of `phase2/round1/DRAFT_F.md` (`dept/theory-t3` `55a78e99`) and
`phase2/round1/DRAFT_A.md` (`77963496`). Brief: `phase2/round1/BRIEF_PROVERS.md`. Protocol:
`Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". Paths are relative to `Theory_work/` unless they start with `Docs/`,
`Lean/`, `phase1/` or `phase2/` (these two are under `Dept/t3/`).

**Signed statement and assumptions.** [P1F] = `phase1/PROPOSAL_FINAL.md` (`dept/theory-t3` `8769ef89`; LF-normalised
sha256, first 16 hex digits, `adebb9eb8ee0307a`). Phase 1 was signed by HQ under owner delegation on 2026-12-06
(report at `ebb85a3c`). The signed text is §1.1–§1.4 and notes 1–9 of §1.5 of [P1F].

**Signed and pinned inputs (cited, never edited).** Hashes are LF-normalised sha256, first 16 hex digits, recomputed
today on main `c494e06d`; the commit is the last one on main that changed the file.
- [T1F] = `Dept/t1/THM1.md` (`07ada8adee26ae34`, `dcd1fdb3`): Theorem 1 and Corollary 2(i), signed, final proof.
  (DRAFT_A pins the same file one commit earlier, `330e884d`, `53242f532df05446`; the later commit changes its
  status header only, and Part A §1.3 is the same in both.)
- [T2] = `Dept/t2/THM2.md` (`48f6fb49633f1059`, `50f6f42c`): Theorem 2 and Corollary 1, signed, final proof.
- [LS] v1.2 = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (`10a7c7d50a8d9b63`, `d7c14db3`).
- [PM] = `Dept/wave2/M/PROOF.md` (`92a063a7dd52b1b4`, `97b9b890`): the earlier proof of Thm M and Cor M1. The route
  of Part C is its route; F.4 matches the two step by step. No step of Part C rests on [PM].
- [C3] = `Dept/cor3/COR3.md` (`28735f034c7b0bff`, `b25e6f15`): Corollary 3, signed. Cited once, in D.3 (commentary),
  for Proposition SH. It is not an input of Theorem 3 or of Corollary 2.
- Ledger = `LEDGER.md` (`99babcd17cea9810`, `7464b947`; at `bf5f9795`, the commit named in [P1F] and in DRAFT_A, the
  hash is `c6e9d2a409296738` and the ten rows are the same). Citation record = `phase1/round1/CITE_VERIFY.md`
  (`dept/theory-t3` `419c0b56`).
- Cross-check sources only (DRAFT_A's inputs for the posterior algebra; pinned, not edited, and not inputs of this
  file): [SC] = `Dept/wave2/shared/L-SCORE.md` (`a24fa9fec91f7b1d`), [HL] = `Dept/wave2/shared/L-HELL.md`
  (`d37295316eda3ac8`), [POST] = `Dept/wave2/shared/L-POST.md` (`84debdd57b010baa`).

**What this file is.** Part M is the record of the merge. Part A is the signed text, copied by script without
change. Part B is the assumption list with ledger IDs. Part C is the proof of Theorem 3, of Corollary 2 and of
every assertion in the setting, the plain English and the signed notes. Part D proves the commentary (notes 10–12;
§3.5 of [P1F]); it is not part of the signed statement. Then: lemma status (E), checks (F), open points (G),
citations (H), the delta for the Lean Department (I).

**No statement or assumption changes.** Nothing in this file asks for one, and neither draft asked for one.

**How the proof is organised.** Theorem 3 is proved in full in this file (C.2–C.9). Its only outside inputs are four
lemmas of posterior algebra from the signed [T2], Part A, and two classical limit theorems with verified citations
(the strong law and the law of the iterated logarithm). Corollary 2(i) is the signed Corollary 2(i) of [T1F] and is
cited, not re-proved. Corollary 2(ii) is the signed Theorem 2 applied to the candidate problem (C.11, C.13).

Inside Part A the cross-references are those of [P1F]. Here: "§1.6", "§2.2", "§2.3", "§2.4" of [P1F] are not copied
(§2.2 is Part B); "§3.5" is D.1; "§6" and "record V-1" refer to the citation record; "[T1]" is the phase-1 file of
Theorem 1, whose §1.1–§1.5 are Part A of [T1F].

## M. The merge: differences between the two drafts, and the choice made

**The drafts do not disagree on any mathematical point.** Both say: no statement and no assumption changes;
Theorem 3 is proved by the route of [PM], with A8(a) for (i) and (ii) and A8(b) added only at the score sums of
(iii); the strong law is cited from Etemadi and the law of the iterated logarithm from Einmahl and Li; Corollary
2(i) is by citation of [T1F] and [LS] v1.2; Corollary 2(ii) is the signed Theorem 2 for the candidate problem, with
the transfer of the expectation bound; the heavy-tailed example is kept and proved, and its numbers are dropped;
note 12 is by citation of Proposition SH; the Lean delta does not move. They differ in how much is written out and
in which files the posterior algebra is taken from.

| # | Point | DRAFT_F | DRAFT_A | Choice | Reason |
|---|---|---|---|---|---|
| M-1 | Posterior algebra used by Theorem 3 (closed form, laws given a model, determinant and ridge bounds, Hellinger bound, posterior summaries) | proved in the file (Lemmas P, F1, H) from four lemmas of the signed [T2], Part A | taken as exact inputs from the pinned files [SC] (1)(a), (2)(c), [HL] §4, [POST] item 2, with the bounds of [PM] Lemma F1 summarised | **F**; A's sources are listed in E as cross-check locators | the route kept is proved in the file and rests on a signed file only; the pinned files state the same formulas, which is a second source and adds a check |
| M-2 | Detail of the proof of Theorem 3 | Lemmas M0, F1, F2, L with explicit constants and indices | the same steps in prose, with $O(\cdot)$ | **F**, with three additions from A (next rows and C.4, C.6) | every step is written out |
| M-3 | Proof of (i), last step | two posterior events at level $\epsilon$ (display (C.6)), with an index $N'(\omega,\epsilon)$ | the posterior mean of $d_H^2$ given the model tends to 0; Markov's inequality once | **A's form is the main line** (C.7 Step 4, with F's explicit bounds); F's display (C.6) stays as an equivalent form | the limit $E[d_H^2\mid S,D_n]\to0$ does not involve $\epsilon$, so "one event for all $\epsilon$" is immediate |
| M-4 | The probability-one event | $\Omega_0$ for (i), (ii) and $\Omega_0\cap\Omega_1$ for (iii), named where they arise | "one event serves all conclusions", stated up front | **A's statement**, placed in C.0 (the event $\Omega_*$), with F's two events | one sentence that the whole proof refers to |
| M-5 | Copy of the signed text | §1.1–§1.5 whole, with the commentary notes 10–12 | §1.1 to note 9 | **F** | the brief asks for the signed statement verbatim; [T1F] copies its §1.5 whole too. Where both drafts have the text they agree (script, white space normalised) |
| M-6 | Pins of [T1F] and of the ledger | the current files on main | one commit earlier for each | **F**, with A's pins named in the header | the later commits change a status header and add ledger Note 7; the cited texts are the same (script) |
| M-7 | Exact ridge correction and exact rate of an underfitting model | bounds only | the eigenvalue form $(\lambda+1)/((n+1)\lambda+1)$ of the correction; the limit of $n^{-1}\log\{\pi(S)/\pi(\mathcal C)\}$ | **both**: A's two formulas are added as remarks (C.4, C.6) | they are exact and cost two lines |
| M-8 | Note 4 | the Bernoulli example proved; the first sentence read as a use of words | also proves that, when one working law has finite divergence from the truth, $f_0$ minimises the divergence | **both** (C.9) | A's argument justifies the name "KL projection" in that case |
| M-9 | Note 7 | inheritance of A4–A6 proved; an explicit example in which the candidate A7′(b) fails; the computation for A10 | the same inheritance, with the exact decomposition $\sigma^2_{\mathcal C}=\sigma_*^2+E(g-\operatorname{proj}g)^2$; the same computation for A10; A7′ explained without an example | **F's examples, with A's decomposition added** (C.10) | "does not follow" needs an example; the decomposition is the sharper form of F's inequality |
| M-10 | Corollary 2(ii)(b), the bound on $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$ | part of the signed conclusion of Theorem 2(b), transferred as an event of the candidate data | derived from the transferred expectation bound by Markov's inequality at $\tfrac12$ and the mode lemma | **both, reconciled** (C.13 Step 4): F's line is the proof; A's derivation is a marked cross-check | A's line shows that the two clauses of the signed display agree and where the factor 2 comes from; it needs no step of the proof of Theorem 2 |
| M-11 | The transfer line (O-11) | the loss is a function of the candidate data; its law belongs to the class of Theorem 2(b) | the same, with the integral against the law $P'_n$ of the candidate data written out | **one paragraph** with A's display and F's sentences | same statement |
| M-12 | The heavy-tailed example (note 10) | Proposition N in four items; "no atom at 0" by a short lemma that joins the two verified statements; the correlation bounded on explicit events | the same law and the same odds; the stable limit and its density quoted together from the record; the limit law of $(n-1)r^2/n^{4/\gamma-1}$ by Slutsky's lemma; the conclusion over all moment orders $q<2$ | **Proposition N with F's lemma (4a), A's limit law as the main step (4b), F's explicit events as a marked cross-check (4b′), and A's sentence on moment orders** | the record gives the density in Feller and the explicit norming in Durrett, and the lemma is what lets the two be used together; A's display gives the exact order of the gain |
| M-13 | Range of $n$ in the odds of the example | $n\ge3$ (then $K\ge1$) | $n\ge4$ (then $K=2$) | **$n\ge3$** | it contains A's range; the two models compared are present from $n=3$ |
| M-14 | Boundary cases | eight cases | six cases, three of them not in F (full support against an empty strong set; small $p$ against a proof window; dropped column or constant response) | **union** (F.2) | — |
| M-15 | Source of HQ's probability convention | stated | stated, with the file named | **both** (C.0) | — |
| M-16 | Lean delta | [P1F] §7 verbatim, with three phase-2 notes | [P1F] §7 verbatim | **F** | nothing moves; the notes say where the new lines are |

**Citations that are new compared with phase 1: none.** Every outside source used here is in
`phase1/round1/CITE_VERIFY.md` (V-1, V-2(c), V-3, V-4) or in the earlier record named in H. Both drafts say the
same. The lemma "same type" of D.1 is proved in the file and cites nothing.

## A. The signed statement (verbatim: [P1F] §1.1–§1.5)

### 1.1 Setting

- **Candidates and data.** $\mathcal C$ is a set of predictors, the candidates; $x_{\mathcal C}$ is the vector of
  candidates, in original units. The candidate data are $D_n^{\mathcal C}=((x_{\mathcal C,i},y_i))_{i\le n}$. $P^*$, $E^*$:
  probability and expectation under the law of the data. A constant is **fixed** if it does not depend on $n$. In
  Theorem 3 the candidate set and the law are fixed. In Corollary 2 the candidate set and the law may vary with $n$.
- **Target (pseudo-true objects; [LS] §1).** $(\alpha_{\mathcal C},\beta^{\mathcal C})$ minimises
  $E(y-\alpha-x_{\mathcal C}^\top\beta)^2$ over $(\alpha,\beta)$; it is unique when $\operatorname{Var}(x_{\mathcal C})$ is
  nonsingular. $\sigma^2_{\mathcal C}$ is the minimum,
  $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ the residual,
  $S_0^{\mathcal C}=\operatorname{supp}\beta^{\mathcal C}$ the target support. $f_0$ is the joint law with marginal
  $P_{x_{\mathcal C}}$ and conditional density
  $\phi(y;\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$, $\phi$ the normal density.
  The **scores** are the products $x_j\varepsilon_{\mathcal C}$, $j\in\mathcal C$; each has mean zero (normal equations).
- **Posterior** (the working model of Theorems 1 and 2, run on the candidate data alone, with $|\mathcal C|$ in place
  of $p$; [T1] §1.1, [T2] §1.1). Take a data set ($n\ge3$) with a non-constant response and at least two candidates
  that are not constant in the sample. Drop the constant candidates; $p_{\rm ret}$ is the number kept. Let $X$ be the
  centred design with every column scaled to squared norm $n-1$, and $\tilde y$ the centred response scaled the same
  way; $\hat s_j$ and $s_y$ are the sample standard deviations removed by the scaling. Models are the sets $S$ of
  retained candidates with $|S|\le K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$. The working model is
  $$\tilde y\mid S,\vartheta_S,\tau^2\sim N_n(X_S\vartheta_S,\tau^2I_n),\qquad\vartheta_S\mid S,\tau^2\sim N\big(0,\ n\tau^2(X_S^\top X_S+I)^{-1}\big),\qquad\tau^2\sim\mathrm{IG}(0.01,0.01),$$
  with prior probability of $S$ proportional to $1\big/\binom{2p_{\rm ret}-1}{|S|}$ on $|S|\le K$. A draw
  $(S,\vartheta_S,\tau^2)$ is reported in original units as $(S,\beta,\sigma^2)$: $\beta_j=s_y\vartheta_j/\hat s_j$ for
  $j\in S$, $\beta_j=0$ otherwise, and $\sigma^2=s_y^2\tau^2$. $\Pi(\cdot\mid D_n^{\mathcal C})$ is the exact posterior of
  $(S,\beta,\sigma^2)$. It is the target of engine v3.1.1; the statements are about this posterior, not about any
  sampler or any code. $\mathrm{PIP}_j=\Pi(j\in S\mid D_n^{\mathcal C})$;
  $\mathrm{HPM}=\arg\max_S\Pi(S\mid D_n^{\mathcal C})$ (any tie rule); $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$.
- **The law attached to a draw.** $f$ has marginal $P_{x_{\mathcal C}}$ and conditional density
  $\phi\big(y;\ \bar y+(x_{\mathcal C}-\bar x_{\mathcal C})^\top\beta,\ \sigma^2\big)$, with $\bar y$, $\bar x_{\mathcal C}$
  the sample means.
- **Distance.** $d_H^2(f,g)=1-\int\sqrt{(df/d\nu)(dg/d\nu)}\,d\nu$ for any common dominating measure $\nu$ (the
  distance of [LS] §0; Song and Liang's squared distance divided by 2). $f$ and $f_0$ share the marginal
  $P_{x_{\mathcal C}}$, so one may take $\nu=P_{x_{\mathcal C}}\otimes\mathrm{Leb}$, and $d_H(f,f_0)$ compares two Gaussian
  conditional laws of $y$ averaged over $P_{x_{\mathcal C}}$.
- **Rates.** $r_n:=\sqrt{\log n/n}$; $\epsilon_n:=\sqrt{M\log n/n}$ for a level $M\ge1$;
  $t_{n,\mathcal C}:=\sqrt{\log(|\mathcal C|\sqrt n)/n}$.
- **Other data sets.** A data set **has a defined posterior** if its response is non-constant and at least two
  candidates are non-constant in the sample. The others count as failures in every probability: in display (2) the posterior probability inside the bracket is read as 1 on them ([T1] §1.1), and in Corollary 2(ii) the loss $1-\Pi(\cdot\mid D_n^{\mathcal C})$ is set to 1 on them, in every probability and in every expectation ([T2] §1.1). In Theorem 3
  this convention plays no part in the limits: under A8(a), almost surely, for all large $n$ the data set has a defined
  posterior, no candidate is dropped and every subset of $\mathcal C$ is a model ([PM] Lemma F2(a)).
- **Constants of Theorem 2** ([T2] §1.1). $j_0(k):=\lceil(2A+1)k\rceil+1$,
  $C_*(k,A):=2k+3[A\,j_0(k)+k+\log(j_0(k)+1)+1]$, $c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}$,
  $C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$, $C_q:=2(s(A+2)+4)/\log2$. In Corollary 2 each of them is computed at $s=s_{\mathcal C}$. $C_q$ is used in (i) and (ii), the others in (ii).
- **Thresholds.** A4 and A5 are assumed in the form "for every fixed $c>0$ there is $n_c$"; $n_c$ is a property of the sequence of laws, not of the constants. In Corollary 2(i), $n_0(M)$ depends only on $M$, on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, and on the index $n_{C_qM+1}$ from which the candidate A4 and A5 hold on sets of at most $(C_qM+1)\log n$ candidates ([T1] §1.1, §1.2).
- **Candidate form of an assumption.** "A4–A7′ for the candidate problem" means the assumption with
  $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C},|\mathcal C|,S_0^{\mathcal C})$ in place of
  $(x,\beta^*,\sigma_*^2,p,S_0)$. Projected effect: $b^{\mathcal C}_j:=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$
  (units of $\sigma_{\mathcal C}$, not $\sigma_*$). In A4, $\zeta$ is the vector of the standardised candidates, $\zeta_j:=(x_j-Ex_j)/\operatorname{sd}(x_j)$ for $j\in\mathcal C$, and $w\in\mathbb R^{|\mathcal C|}$.

### 1.2 Theorem 3 (misspecification: fixed candidates, any response law with a finite second moment)

The assumption, in the text of ledger row L-08 (verbatim; table escapes removed):

- **L-08.** **A8 (Fixed candidate dimension).** The pairs $(x_{\mathcal C,i},y_i)$, $i=1,2,\dots$, form **one** i.i.d. sequence of copies of $(x_{\mathcal C},y)$, whose joint law is fixed (it does not depend on $n$); $\mathcal C$ is a fixed set with $2\le|\mathcal C|<\infty$; **(a)** $Ey^2<\infty$, $E\|x_{\mathcal C}\|^2<\infty$, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular and $\sigma^2_{\mathcal C}>0$; **(b)** $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for every $j\in\mathcal C$. Results concern $n\ge2|\mathcal C|$. In this range $K=|\mathcal C|$ whenever all candidate columns are retained (v1.0.2, F17).

**Theorem 3.** Assume A8(a). Then, $P^*$-almost surely (one null set for all $\epsilon$):
- **(i) Density.** $\Pi\{d_H(f,f_0)>\epsilon\mid D_n^{\mathcal C}\}\to0$ for every fixed $\epsilon>0$.
- **(ii) Inclusion.** $\Pi(S\supseteq S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$.
- **(iii) Exact support.** If in addition A8(b) holds, i.e. $E(x_j^2\varepsilon_{\mathcal C}^2)<\infty$ for every $j\in\mathcal C$, then
  $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$, and $\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C}$ for all large $n$.

Here $f_0(x_{\mathcal C},y)=P_{x_{\mathcal C}}(dx_{\mathcal C})\,\phi(y;\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$
is **defined** as the Gaussian linear law that maximises the expected Gaussian log score
$E\log\phi(y;\alpha+x_{\mathcal C}^\top\beta,\sigma^2)$, uniquely by A8(a), and $d_H(f,f_0)$ compares two Gaussian
conditional laws of $y$ averaged over the same $P_{x_{\mathcal C}}$, whatever the law of $y$,
and $\Pi(\cdot\mid D_n^{\mathcal C})$ is the posterior computed from $(y,X_{\mathcal C})$ with $p$ replaced by $|\mathcal C|$.
All statements hold along one i.i.d. sequence from the fixed law. $S_0^{\mathcal C}=\emptyset$ is covered.

("Assume A8(a)" means: the sampling clause of A8, i.e. one i.i.d. sequence from one fixed law and a fixed finite
candidate set with $2\le|\mathcal C|$, together with its clause (a). Under (a) and (b) one event of probability one
serves the three conclusions and all $\epsilon$.)

### 1.3 Corollary 2 (many candidates: omitted predictors, high dimension)

Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$ for a fixed $A\ge1$.
Assume A9′ and A10, and A4–A6 for the candidate problem, i.e. with
$(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$.

**(i) Density and model size** (the signed text of Corollary 2(i): [T1F], Part A §1.3, word for word from "Then" to "only the constants"; [LS] v1.2, Cor M1(i), is the same text with "The" for "Then the", "Thm D" for "Theorem 1" and no equation number). Then the conclusion of
Theorem 1 holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$,
$S_0^{\mathcal C}$ in place of $S_0$, and $s_{\mathcal C}$ in place of $s$ in the constants. In full: there are fixed
$c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, such that, for every fixed
$M\ge M_0$ and all $n\ge n_0(M)$,
$$P^*\Big[\,\Pi\big\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\ \big|\ D_n^{\mathcal C}\big\}>n^{-c_HM}\Big]\ \le\ n^{-c_HM}.\tag{2}$$
The constant $C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only.
$n_0(M)$ is that of Theorem 1 with the candidate-problem index $n_{C_qM+1}$, $C_q$ computed at $s_{\mathcal C}$. The size
threshold is centred at the actual size of the projected support (it may be 0); the bound $s_{\mathcal C}$ enters only the
constants.

**(ii) Selection.** Suppose also $1\le|S_0^{\mathcal C}|$ (so $s_{\mathcal C}\ge1$), and fix
$C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. **(a)** If A7′(a) holds for the candidate problem, the conclusion of
Theorem 2(a) holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$, $|\mathcal C|$ in place of
$S_0$, $b_j$, $p$. **(b)** If, in addition, A7′(b) holds for the candidate problem with this $C_\beta$, the conclusions
of Theorem 2(b) hold with $S_0^{\mathcal C}$ in place of $S_0$. In full, with $\varphi$ the floor of the candidate
A7′(a):

- **(a) Inclusion of strong candidates, with no lower bound on the other projected effects.** Let
  $J^{\mathcal C}_n:=\{j\in S_0^{\mathcal C}:\ \varphi\,b^{\mathcal C}_j\ge C_\beta\,t_{n,\mathcal C}\}$, a deterministic set. Then
  $$\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1-O_P(r_n),\qquad\text{hence}\qquad\max_{j\in J^{\mathcal C}_n}(1-\mathrm{PIP}_j)=O_P(r_n).$$
  If $J^{\mathcal C}_n=\emptyset$, then $\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1$ on every data set with a
  defined posterior, and the statement on the inclusion probabilities is vacuous.
- **(b) Exact selection of the target support.** Let $n_\beta$ be the index from which the candidate A7′(b) holds
  with this $C_\beta$. Then, along $n\ge n_\beta$,
  $$1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n),$$
  and on every data set with a defined posterior
  $\max_{j\in\mathcal C}\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0^{\mathcal C}\}\rvert\le1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})$.
  Moreover, there are $C_E$ and $n_E$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such
  that for every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$
  $$E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_E\,r_n\qquad\text{and}\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_E\,r_n .$$

*Meaning of $O_P$, with every starting index shown* (as in Theorem 2). For every $\varepsilon>0$ there are
$K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$,
such that the probability of a failure (a data set without a defined posterior, or a loss above $K_\varepsilon r_n$) is
at most $\varepsilon$: in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every
$n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$. Here $n_{C_q+1}$ is the index from which the candidate A4 and A5 hold on
sets of at most $(C_q+1)\log n$ candidates, with $C_q$ computed at $s_{\mathcal C}$.

### 1.4 Plain English

*Theorem 3.* Take a fixed set of candidates and independent observations from one fixed joint law of the candidates and the response. The law is arbitrary, provided it has finite second moments, the candidates are not exactly collinear, and the response is not an exact linear function of them. The
response may be discrete, heteroscedastic or nonlinear in the candidates. Then the posterior settles on the best
Gaussian linear approximation built from the candidates. Almost surely, the posterior probability of keeping every
candidate that this approximation uses tends to one. If, in addition, the scores (each candidate times the part of
the response that the approximation leaves unexplained) have finite variance, it selects exactly those candidates.
The limit is the best Gaussian linear approximation. It may differ from the true conditional law of the response:
the theorem claims neither recovery of that law nor calibrated uncertainty.

*Corollary 2.* If the measured candidates leave normal noise of constant variance behind (A9′), the candidate problem
is itself a Gaussian linear model, with coefficients $\beta^{\mathcal C}$ and noise variance $\sigma^2_{\mathcal C}$. So
Theorem 1 and Theorem 2 apply to it, each under its own hypotheses, and nothing more is claimed.
(i) Under A10 and the candidate A3–A6, the conclusion of Theorem 1 holds for the candidate problem: the fitted law of $(x_{\mathcal C},y)$ is within $\sqrt{M\log n/n}$ of $f_0$, the
law built from the best linear predictor from the candidates, and the fitted models have at most $C_1M$ candidates more
than that predictor uses. This bounds how many candidates are selected. It does not say which, and it says nothing
about individual coefficients.
(ii)(a) Under the candidate small-set floor A7′(a), every candidate whose projected effect $b^{\mathcal C}_j$ is above
the threshold is included with posterior probability close to one. Nothing is claimed about excluding the other
candidates.
(ii)(b) If, in addition, every nonzero projected effect is above the threshold (candidate A7′(b)), the posterior
probability of the exact target support $S_0^{\mathcal C}$ is $1-O(\sqrt{\log n/n})$, in probability and on average, and
the highest-probability model and the median-probability model both equal $S_0^{\mathcal C}$ except on data sets of
total probability $O(\sqrt{\log n/n})$.
*What the target is (a property of $S_0^{\mathcal C}$, not of the method; [LS], unchanged).* When the full model A1 also
holds, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ ([LS], remark after A9′). So $S_0^{\mathcal C}$ can contain a candidate
with no effect of its own that stands in for a left-out predictor ($\beta^*_j=0$, $\gamma_j\ne0$), and it can omit a
true predictor whose effect is cancelled ($\beta^*_j\ne0$, $\beta^*_j+\gamma_j=0$). The method is shown to keep a
stand-in only when its projected effect is strong, under (ii)(a), and to drop a cancelled predictor only when exact
selection holds, under (ii)(b). Without the selection hypotheses of (ii), no claim is made that the posterior recovers
these features of the target support.

### 1.5 Notes that travel with the statement

*What the signature covers (judge, round 1).* The signed statement is §1.1–§1.4 and notes 1–9. Notes 10–12 and §3.5 are commentary: phase 2 may correct, complete or delete them, and that is not a statement change. No signed sentence relies on them.

**Theorem 3.**
1. **Relation to Song and Liang** (2015, §2.3, p. 957; [LS] note (1); record V-1). Their Theorem 4 assumes a Gaussian linear full model; A8 does not. Their Corollary 2 is inclusion in probability: the posterior probability of the models that contain the projected support tends to one in probability. Part (ii) is almost sure. Part (iii) adds exclusion, which they do not prove: a sentence after their Corollary 2 says "if and only if", but no exclusion statement is displayed or proved there.
2. **The moment condition (b)** (replaces [LS] note (2)). In this theorem A8(b) is used in (iii) only, for the
   exclusion of the models that strictly contain $S_0^{\mathcal C}$, through the law of the iterated logarithm. Parts
   (i) and (ii) need second moments only. Elsewhere A8(b) has a second use: Corollary 3 (I-b) needs it for the
   $\sqrt n$ rate of the coefficients; this is why the row no longer says "used only for exact support".
3. **When (b) holds** (from the Test of L-08(b); the first and last items are derived here). Under A8(a) it holds:
   when the residual $\varepsilon_{\mathcal C}$ is independent of the candidates, whatever its law (then
   $E(x_j^2\varepsilon^2_{\mathcal C})=Ex_j^2\,\sigma^2_{\mathcal C}$); when the centred candidates are bounded; when
   $E\|x_{\mathcal C}\|^4<\infty$ and $Ey^4<\infty$ (so for Gaussian candidates with any response that has a fourth
   moment, and for a bounded or binary response with candidates that have fourth moments). A8(b) is used as a sufficient condition for (iii); its necessity is not claimed.
4. **$f_0$ and the Kullback–Leibler projection** ([LS] note (3), unchanged). $f_0$ is called the KL projection (Song and
   Liang (17); $\beta^{\mathcal C}$ is their (19)) only when some Gaussian working law has finite KL divergence from the
   truth. Example where none has: $x_{\mathcal C}$ two independent $N(0,1)$ variables and $y\sim$ Bernoulli$(1/2)$
   independent of them. Every Gaussian law has infinite KL divergence from the truth, yet the log-score maximiser
   $N(1/2,1/4)$ is unique.
5. **Not claimed in Theorem 3:** a rate (Corollary 3 (I-b) gives one for the coefficients); recovery of the true
   conditional law; calibrated uncertainty; a law that changes with $n$ or a growing candidate set (Corollary 2 under
   A9′; Corollary 2G for other residual laws); a candidate set chosen from the same data; laws without second moments;
   exactly collinear candidates (the predictor is then still unique, its coefficients and support are not).

**Corollary 2.**
6. **One-paragraph proof** ([LS] note (1)). Under A9′ the candidate data satisfy A1 with
   $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$, and $f_0$ is their true joint law. A10 is A2 with
   $s=s_{\mathcal C}$, and $2\le|\mathcal C|\le n^A$ is A3. So Corollary 2 is Theorem 1 and Theorem 2 applied to the
   candidate problem.
7. **Hypotheses that follow from the full model** (the parenthetical of [LS] Cor M1, moved here; [PM] Lemma R-M1(e)).
   The candidate A4 and A5 follow from the full-design A4 and A5 when those hold (same $L$, $c_\psi$, $n_c$). The
   candidate A6 follows from the full-model A1 and A6, with the same $\bar\kappa$, since then
   $\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\operatorname{Var}(x^\top\beta^*)$ and
   $\sigma^2_{\mathcal C}\ge\sigma_*^2$. The candidate A7′ does not follow: its floor is anchored at $S_0^{\mathcal C}$ and
   its effects are those of $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, in units of $\sigma_{\mathcal C}$. The candidate
   A10 does not follow from A2 either (ledger Note 4 on L-10).
8. **The constant.** $C_{\rm sel}(s_{\mathcal C},A)$ is the proof constant of Theorem 2; it is a sufficient constant,
   it is not sharp, and the inequality $C_\beta>C_{\rm sel}$ is strict. The scope note of the ledger on L-07 (Note 2)
   applies as it stands: no simulated or planned cell satisfies the beta-min with a constant above $C_{\rm sel}$.
   (That some lower bound on $C_\beta$ is needed is commentary: note 12.)
9. **Not claimed in Corollary 2:** in (i), which candidates are selected, or anything about individual coefficients
   (that is Corollary 3 (II-a)); in (ii)(a), exclusion of the other candidates, and an expectation bound; the null
   target $S_0^{\mathcal C}=\emptyset$ in (ii) (it is covered in (i)); a bound uniform over all laws at a single $n$; a
   candidate set chosen from the same data (the data-split remark of [LS] after A9′ stays a remark, not part of the
   corollary); a residual that is not normal or depends on the candidates (Theorem 3 for a fixed law; Corollary 2G).
   Grünwald and van Ommen (2017) is related work, an analogy only ([LS] note (3), unchanged).

**Commentary (not part of the signed statement).**
10. **(b) cannot be dropped from (iii)** (§3.5; sketch; line-checked in phase 2 or deleted). For every
    $\gamma\in(2,4)$ there is a law that satisfies A8(a), in which every score has all moments of order below $\gamma/2$ and one score has infinite variance, with $S_0^{\mathcal C}=\emptyset$ and $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to0$ in probability. So no
    moment condition of order below 2 on the scores can replace (b). Laws whose scores have infinite variance but lie
    in the domain of attraction of the normal law are not decided.
11. **How the two results fit together.** For a fixed law and a fixed candidate set, A9′ implies A8(a) and A8(b)
    (the residual is independent of the candidates). Theorem 3(iii) then gives the exact target support almost
    surely, with no beta-min, no A4–A6 and no A10: with a fixed law the nonzero projected effects are fixed numbers.
    What Corollary 2 adds is a number of candidates that grows with $n$, laws that change with $n$ (effects at the
    threshold scale), and rates.
12. **Some lower bound on $C_\beta$ is needed in (ii)(b)** (the $\sqrt2$ example; the parenthetical of [LS]
    Cor M1(ii), moved out of the statement). With $|\mathcal C|=2$ independent standard normal candidates, unit noise
    and one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $0<C_\beta<\sqrt2$, the posterior probability of the true model
    tends to 0 in probability. It is note 4 of Theorem 2, a remark outside that theorem. A line-checked proof is in the signed Corollary 3: Proposition SH ([C3] C.9) shows, for this example, $\Pi(1\in S\mid D_n)\to0$ in probability, by a direct computation from the closed form that uses neither Corollary 2 nor Lemma D⁺. The true model is $\{1\}$, so its posterior probability tends to 0. Phase 2 cites Proposition SH. The note stays commentary.

## B. Assumptions (ledger rows, verbatim)

Tags, as signed ([P1F] §2.1):

| Assumption | Tag | Used by | Ledger status (the judge's) |
|---|---|---|---|
| A8, sampling clause and (a) | uses L-08, part (a) (current row text) | Theorem 3 (i), (ii), (iii) | passed |
| A8(b) | uses L-08, part (b) (current row text) | Theorem 3 (iii) | passed (REVISIT discharged; judge, round 1) |
| A9′ | uses L-09 | Corollary 2 (i), (ii) (supplies the candidate A1; makes $\beta^{\mathcal C}$ and $S_0^{\mathcal C}$ unique) | passed |
| A10 | uses L-10 | Corollary 2 (i), (ii) (supplies the candidate A2) | passed |
| A1, for the candidate problem | uses L-01, through L-09 (not a separate hypothesis: A9′ is A1 for the candidate data) | Corollary 2 (i), (ii) | passed |
| A2, for the candidate problem | uses L-02, through L-10 (not a separate hypothesis: A10 is A2 with $s=s_{\mathcal C}$) | Corollary 2 (i), (ii) | passed |
| A3, candidate form ($2\le\lvert\mathcal C\rvert\le n^A$) | uses L-03 | Corollary 2 (i), (ii) | passed |
| A4, candidate form | uses L-04 | Corollary 2 (i), (ii) | passed |
| A5, candidate form | uses L-05 | Corollary 2 (i), (ii) | passed |
| A6, candidate form | uses L-06 | Corollary 2 (i), (ii) | passed |
| A7′(a), candidate form | uses L-07, part (a) | Corollary 2 (ii)(a), (ii)(b) | passed |
| A7′(b), candidate form, $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ | uses L-07, part (b) | Corollary 2 (ii)(b), as a hypothesis. (ii)(a) does not assume it: only the number $C_\beta\,t_{n,\mathcal C}$ enters there, to define $J^{\mathcal C}_n$. | passed |

NEW: none. CHANGES: none. L-01 and L-02 enter only through L-09 and L-10. Rows L-11 onward are not used.

Row texts, from `LEDGER.md` on main `7464b947` (the last commit that changed the ledger; the ten cells are the same
as at `bf5f9795`, the commit named in [P1F]). L-08 is quoted in Part A, §1.2. The other nine rows:

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).
- **L-09.** **A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.
- **L-10.** **A10 (Sparse pseudo-true model).** $|S_0^{\mathcal C}|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.

(The ledger is a table and writes the bars of $|\mathcal C|$, $\|x_{\mathcal C}\|$ and $|S_0^{\mathcal C}|$ with escapes;
these are removed here. Checked by script against the "Exact statement" cells on main; all ten rows have status
"passed".)

## C. Proof

### C.0 Conventions and notation

*Labels.* Sections are C.0–C.14, written without parentheses. Displays are (C.1)–(C.10) and (C.6a), written in
parentheses. So "(C.6)" is a display and "C.6" is the section that proves Theorem 3(ii).

**For Theorem 3 (C.2–C.9).** A8(a) holds throughout; A8(b) is assumed only where it is named (Lemma L and C.8).
Write $k:=|\mathcal C|$, $2\le k<\infty$, relabel $\mathcal C=\{1,\dots,k\}$, and write $x:=x_{\mathcal C}\in\mathbb R^k$,
$T:=S_0^{\mathcal C}$, $u:=\varepsilon_{\mathcal C}$. The pairs $(x_i,y_i)$, $i\ge1$, are one i.i.d. sequence from the fixed
law, defined on one probability space with probability $P^*$; $D_n:=D_n^{\mathcal C}$ is the first $n$ pairs.

- *Population objects.* $m:=Ex$, $\Sigma:=\operatorname{Var}(x)$, $c_{xy}:=\operatorname{Cov}(x,y)$,
  $\tau_y^2:=\operatorname{Var}(y)$, $R:=\operatorname{Corr}(x)$, $Z:=(1,x^\top)^\top\in\mathbb R^{k+1}$, $\Gamma:=EZZ^\top$. For
  $S\subseteq\mathcal C$: $\Sigma_S$, $c_{Sy}$, $m_S$ are the sub-blocks, $Z_S:=(1,x_S^\top)^\top$,
  $$\sigma^2_S:=\inf_{a\in\mathbb R,\ b\in\mathbb R^S}E(y-a-x_S^\top b)^2,\qquad\rho^2_S:=1-\sigma^2_S/\tau_y^2 .$$
  All these are finite by A8(a) and the Cauchy–Schwarz inequality. ($\tau_y^2$ is the variance of the response; the
  letter $\tau^2$ alone is the variance parameter of the working model of §1.1.)
- *Sample objects.* $\bar x$, $\bar y$: sample means. $Y_c:=(y_i-\bar y)_{i\le n}$. $s_y^2:=\|Y_c\|^2/(n-1)$.
  $\hat\Sigma:=\sum_i(x_i-\bar x)(x_i-\bar x)^\top/(n-1)$, $\hat c_{xy}:=\sum_i(x_i-\bar x)(y_i-\bar y)/(n-1)$,
  $\hat s_j^2:=\hat\Sigma_{jj}$, $\hat D:=\operatorname{diag}(\hat s_j)$. $\mathbb X$ is the raw $n\times k$ matrix of the $x_i$, and
  $\mathbb Z_S:=[\mathbf 1,\mathbb X_S]$. When all $\hat s_j>0$ and $s_y>0$, $X$ and $\tilde y$ are the standardised design
  and response of §1.1: $X_j=(\mathbb X_j-\bar x_j\mathbf 1)/\hat s_j$, $\tilde y=Y_c/s_y$, so $\|X_j\|^2=\|\tilde y\|^2=n-1$.
  For $S\subseteq\mathcal C$,
  $$G_S:=X_S^\top X_S=(n-1)\hat D_S^{-1}\hat\Sigma_S\hat D_S^{-1},\qquad H_S:=(n+1)G_S+I,\qquad D_S:=\frac{\det H_S}{\det(G_S+I)},$$
  $$Q_S:=\tilde y^\top\tilde y-n\,\tilde y^\top X_SH_S^{-1}X_S^\top\tilde y,\qquad\nu:=a_0+\tfrac n2,\qquad a_0=b_0=0.01 ,$$
  with $D_\emptyset=1$, $Q_\emptyset=n-1$. $P_{X_S}$ is the orthogonal projection onto the column space of $X_S$.
  $$\mathrm{RSS}_S:=\min_{a,b}\|y-a\mathbf 1-\mathbb X_Sb\|^2,\qquad\mathrm{RSS}^{\rm std}_S:=\|(I-P_{X_S})\tilde y\|^2 .$$
  The column space of $\mathbb Z_S$ is the orthogonal sum of the span of $\mathbf 1$ and the column space of $X_S$
  (the columns of $X_S$ are the centred raw columns, rescaled). So $\mathrm{RSS}_S=\|(I-P_{X_S})Y_c\|^2$ and
  $$\mathrm{RSS}_S=s_y^2\,\mathrm{RSS}^{\rm std}_S .\tag{C.1}$$
- *Response scale.* A draw of the working model is $(S,\vartheta_S,\tau^2)$. Put $\theta:=s_y\vartheta$ and
  $v:=s_y^2\tau^2$. Then the draw of §1.1 is $(S,\beta,\sigma^2)$ with $\beta_j=\theta_j/\hat s_j$ on $S$, $\beta_j=0$
  off $S$, and $\sigma^2=v$. Write $b:=\beta\in\mathbb R^k$ for the coefficient vector of a draw.
- *Regular index.* An index $n$ is **regular** (on a given path) if $n\ge\max\{4,2k\}$, $s_y>0$ and every
  $\hat s_j>0$. Then the data set has a defined posterior, no candidate is dropped, $p_{\rm ret}=k$,
  $K=\min(k,\lfloor n/2\rfloor)=k$, and the models are all subsets of $\mathcal C$.
  $\pi(S):=\Pi(S\mid D_n)$.

**For Corollary 2 (C.10–C.13).** The notation is that of §1.1 and §1.3; the law and the candidate set may depend on
$n$, and nothing of the list above is used.

**Probabilities (HQ's convention, stated once).** Every posterior probability in this file is a Borel function of
the data: the model probabilities are ratios of continuous functions on the open set of data sets with a defined
posterior ((I-2) below), and the posterior probability of a Borel set of draws given a model is an integral against
the Gaussian and inverse-gamma laws of Lemma P, whose parameters are continuous in the data. All events are taken
Borel. Where a set is not known to be measurable, $P^*$ of it is read as its outer probability. This is HQ's ruling
for all five theorems (`Wave3/HQ_DECISIONS.md` on main: the outer-probability convention is stated once, in the
setting, with one remark that the events are Borel; no per-theorem measurability proof). In Corollary 2 the events
are those of Theorems 1 and 2.

**The one event of Theorem 3.** Every conclusion of Theorem 3 is shown pointwise, for each $\omega$ of one
measurable event $\Omega_*$ with $P^*(\Omega_*)=1$: $\Omega_*:=\Omega_0$ (Lemma F2) under A8(a), for (i) and (ii); and
$\Omega_*:=\Omega_0\cap\Omega_1$ (Lemma L) under A8(a) and A8(b), for (i), (ii) and (iii). $\Omega_0$ and $\Omega_1$ are
defined by finitely many strong laws and laws of the iterated logarithm for fixed sequences of variables; they do
not depend on $\epsilon$, on a model or on $n$. So one null set serves all conclusions and all $\epsilon$, and no
further measurability is used.

**Elementary facts used without a reference:** the Cauchy–Schwarz, Markov and Chebyshev inequalities; Cauchy's
interlacing inequalities; continuity of the matrix inverse and of the smallest eigenvalue; the Gaussian integral
$\int e^{-a(y-c)^2}dy=\sqrt{\pi/a}$; the mean and variance of an inverse-gamma law; Tonelli's theorem; the weak law of
large numbers; and, in Part D only, Slutsky's lemma, the portmanteau theorem, tightness of a weakly convergent
sequence, and the continuity theorem for characteristic functions.

### C.1 The inputs, as consumed

Exact statements used. (I-1)–(I-4) are lemmas of the signed [T2], Part A; they are deterministic statements about
the working model of §1.1 and are proved there. (I-5), (I-6) are classical theorems with verified citations.
(I-7), (I-8) are signed theorems, used for Corollary 2 only.

- **(I-1) [T2] Lemma A.1 (l.173–185), the identity in its proof.** For $\mathsf A\in\mathbb R^{n\times q}$,
  $Y\in\mathbb R^n$, $G=\mathsf A^\top\mathsf A$, $H=(n+1)G+I_q$, $m:=nH^{-1}\mathsf A^\top Y$ and
  $Q=Y^\top Y-nY^\top\mathsf AH^{-1}\mathsf A^\top Y$:
  $$\|Y-\mathsf A\vartheta\|^2+\tfrac1n\vartheta^\top(G+I)\vartheta=(\vartheta-m)^\top\tfrac Hn(\vartheta-m)+Q\qquad(\vartheta\in\mathbb R^q),\qquad Q\ge0 .$$
  (Check: $G+\tfrac1n(G+I)=\tfrac1nH$, so the left side is $Y^\top Y-2\vartheta^\top\mathsf A^\top Y+\vartheta^\top\tfrac Hn\vartheta$;
  and $m^\top\tfrac Hnm=nY^\top\mathsf AH^{-1}\mathsf A^\top Y$, $\tfrac Hnm=\mathsf A^\top Y$. $Q\ge0$ because the left side
  is nonnegative at $\vartheta=m$.)
- **(I-2) [T2] Lemma A.2 (l.187–200): closed form of the model posterior.** For every data set with a defined
  posterior, with $\Omega$ the set of models (sets of retained candidates of size at most $K$),
  $$\Pi(S\mid D_n)=\frac{\ell_0(S)}{\sum_{S'\in\Omega}\ell_0(S')},\qquad\ell_0(S):=w(|S|)\,D_S^{-1/2}\,(2b_0+Q_S)^{-\nu},\qquad w(j):=\tfrac12\tbinom{2p_{\rm ret}-1}{j}^{-1}.$$
- **(I-3) [T2] Lemma A.4 (l.210–236), items (a), (b), (c), (e).** With $\mathsf M:=n\mathsf AH^{-1}\mathsf A^\top$ and
  $P_{\mathsf A}$ the projection onto the column space of $\mathsf A$: (a) $Q=Y^\top(I-\mathsf M)Y$; (b)
  $0\preceq\mathsf M\preceq\frac n{n+1}P_{\mathsf A}$; (c) if $q\ge1$ and $\lambda_{\min}(G)\ge g>0$, then
  $\mathsf M\succeq\frac n{n+1}\big(1-\frac1{(n+1)g}\big)P_{\mathsf A}$; (e) $D=\prod_{i\le q}f(\lambda_i(G))$ with
  $f(\lambda)=\frac{(n+1)\lambda+1}{\lambda+1}$, which is increasing, with $f(0)=1$ and $f<n+1$.
- **(I-4) [T2] Lemma A.6 (l.257–265), items 1 and 2.** For a probability $\pi$ on the subsets of a finite set and a
  subset $S_0$, with $\delta:=1-\pi(S_0)$: (1) $\max_j|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le\delta$; (2) if
  $\pi(S_0)>\frac12$, then $S_0$ is the unique maximiser of $\pi$ and $\mathrm{MPM}=S_0$.
- **(I-5) Strong law of large numbers** (Etemadi 1981, Theorem 1, p. 119; record V-3, VERIFIED). If $W_1,W_2,\dots$
  are i.i.d. with $E|W_1|<\infty$, then $n^{-1}\sum_{i\le n}W_i\to EW_1$ almost surely. (The source asks only pairwise
  independence.)
- **(I-6) Hartman–Wintner law of the iterated logarithm** (statement of record: Einmahl and Li 2005, §1,
  (1.1)–(1.2), p. 1601; record V-2(c), VERIFIED). If $W_1,W_2,\dots$ are i.i.d. real with $EW_1=0$ and
  $\varsigma^2=EW_1^2<\infty$, then
  $\limsup_{n\to\infty}\pm\sum_{i\le n}W_i\big/(2n\log\log n)^{1/2}=\varsigma$ almost surely, for both signs.
- **(I-7) Theorem 1 and Corollary 2(i)**, signed: [T1F], Part A §1.1–§1.3 (statement), Part C, C.7 (proof of
  Corollary 2(i)).
- **(I-8) Theorem 2**, signed: [T2] §1.1–§1.2 (setting, statement, meaning of $O_P$).

### C.2 Lemma P (the posterior given a model)

**Lemma P.** Take a data set with a defined posterior and a model $S\in\Omega$. Under the posterior, given $S$:
- $\tau^2\sim\mathrm{IG}(\nu,\ b_0+Q_S/2)$ (shape, rate), and, if $S\ne\emptyset$,
  $\vartheta_S\mid\tau^2\sim N\big(nH_S^{-1}X_S^\top\tilde y,\ n\tau^2H_S^{-1}\big)$;
- in response-scale coordinates: $v\mid S\sim\mathrm{IG}(\nu,B_S)$ with $B_S:=s_y^2(b_0+Q_S/2)$, and
  $\theta_S\mid v,S\sim N(\bar\theta_S,\ nvH_S^{-1})$ with $\bar\theta_S:=nH_S^{-1}X_S^\top Y_c$, which does not depend on $v$;
- for $\nu>2$ (so for $n\ge4$): $E[v\mid S]=B_S/(\nu-1)$ and $\operatorname{Var}[v\mid S]=B_S^2/\{(\nu-1)^2(\nu-2)\}$.

*Proof.* Given $S$, the joint posterior density of $(\vartheta_S,\tau^2)$ is proportional to
$N_n(\tilde y;X_S\vartheta,\tau^2I_n)\,N(\vartheta;0,n\tau^2(G_S+I)^{-1})\,\mathrm{IG}(\tau^2;a_0,b_0)$, that is, by (I-1) with
$\mathsf A=X_S$, $Y=\tilde y$, to
$$(\tau^2)^{-(n+|S|)/2-a_0-1}\exp\Big\{-\frac{(\vartheta-m_S)^\top H_S(\vartheta-m_S)}{2n\tau^2}\Big\}\exp\Big\{-\frac{b_0+Q_S/2}{\tau^2}\Big\},\qquad m_S=nH_S^{-1}X_S^\top\tilde y .$$
For fixed $\tau^2$ this is a normal density in $\vartheta$ with mean $m_S$ and covariance $n\tau^2H_S^{-1}$. Integrating
$\vartheta$ out leaves a factor $(\tau^2)^{|S|/2}$, so the marginal density of $\tau^2$ is proportional to
$(\tau^2)^{-\nu-1}\exp\{-(b_0+Q_S/2)/\tau^2\}$, the $\mathrm{IG}(\nu,b_0+Q_S/2)$ density; its rate is positive because
$b_0>0$ and $Q_S\ge0$. For $S=\emptyset$ only the second factor is present. The second item is the first after the
change of scale $\theta=s_y\vartheta$, $v=s_y^2\tau^2$, since $s_y\tilde y=Y_c$. The third: for an
$\mathrm{IG}(\nu,B)$ law, $E v^r=B^r\Gamma(\nu-r)/\Gamma(\nu)$ for $r<\nu$. $\square$

### C.3 Lemma M0 (population)

**Lemma M0.** Under A8(a):
- (a) For every $S\subseteq\mathcal C$ the infimum $\sigma^2_S$ is attained at a unique $(\alpha_S,\beta^S)$, with
  $\beta^S=\Sigma_S^{-1}c_{Sy}$ ($\beta^\emptyset$ empty), $\alpha_S=Ey-m_S^\top\beta^S$ and
  $\sigma^2_S=\tau_y^2-c_{Sy}^\top\Sigma_S^{-1}c_{Sy}$. In particular $(\alpha_{\mathcal C},\beta^{\mathcal C})$ is unique,
  $\sigma^2_{\mathcal C}\le\sigma^2_S\le\sigma^2_\emptyset=\tau_y^2$, so $\tau_y^2\ge\sigma^2_{\mathcal C}>0$ and
  $1-\rho^2_S\ge1-\rho^2_{\mathcal C}>0$. Also $\Gamma\succ0$.
- (b) *Normal equations.* $Eu=0$ and $E(x_ju)=0$ for every $j\in\mathcal C$, that is $E(Zu)=0$; and $Eu^2=\sigma^2_{\mathcal C}$.
- (c) If $S\supseteq T$, then $(\alpha_S,\beta^S)=(\alpha_{\mathcal C},\beta^{\mathcal C}_S)$ and $\sigma^2_S=\sigma^2_{\mathcal C}$.
- (d) *Risk gap.* If $S\not\supseteq T$, then $\sigma^2_S>\sigma^2_{\mathcal C}$.
- (e) *Log score.* For $(a,b,s^2)\in\mathbb R\times\mathbb R^k\times(0,\infty)$,
  $L(a,b,s^2):=E\log\phi(y;a+x^\top b,s^2)=-\tfrac12\log(2\pi s^2)-E(y-a-x^\top b)^2/(2s^2)$ is finite and is uniquely
  maximised at $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$. Distinct parameters give distinct laws
  $P_x(dx)\phi(y;a+x^\top b,s^2)$. So the maximising law, which is $f_0$, is unique.

*Proof.* (a) For $(a,b)\ne0$, $(a,b^\top)\Gamma_S(a,b^\top)^\top=E(a+x_S^\top b)^2=(a+m_S^\top b)^2+b^\top\Sigma_Sb>0$: if
$b\ne0$ the second term is positive, because $\Sigma_S$ is a principal block of $\Sigma\succ0$; if $b=0$ the first
is $a^2>0$. So $\Gamma_S\succ0$ (and $\Gamma=\Gamma_{\mathcal C}\succ0$). The function
$r_S(a,b):=E(y-a-x_S^\top b)^2$ is a finite quadratic with Hessian $2\Gamma_S$, so it is strictly convex and coercive;
its minimiser is unique and is the solution of the normal equations $E[Z_S(y-a-x_S^\top b)]=0$. The first equation
gives $a=Ey-m_S^\top b$; substituting in the others gives $\Sigma_Sb=c_{Sy}$. The value at the minimiser is
$\tau_y^2-c_{Sy}^\top\Sigma_S^{-1}c_{Sy}$. The feasible set grows with $S$, so $\sigma^2_S$ decreases;
$\sigma^2_\emptyset=\tau_y^2$; and $\sigma^2_{\mathcal C}>0$ is in A8(a).
(b) The normal equations for $S=\mathcal C$, and $Eu^2=r_{\mathcal C}(\alpha_{\mathcal C},\beta^{\mathcal C})$.
(c) Since $\operatorname{supp}\beta^{\mathcal C}=T\subseteq S$, the pair $(\alpha_{\mathcal C},\beta^{\mathcal C}_S)$ is feasible for
$S$ and attains $\sigma^2_{\mathcal C}\le\sigma^2_S$; so it is a minimiser for $S$, and by uniqueness it is the
minimiser.
(d) If $\sigma^2_S=\sigma^2_{\mathcal C}$, then $(\alpha_S,\beta^S)$, padded with zeros on $\mathcal C\setminus S$, attains
$\sigma^2_{\mathcal C}$ over $\mathcal C$; by uniqueness it is $(\alpha_{\mathcal C},\beta^{\mathcal C})$, so
$T=\operatorname{supp}\beta^{\mathcal C}\subseteq S$. With (a) this is the claim.
(e) $E(y-a-x^\top b)^2<\infty$ by A8(a). For fixed $s^2$, $L$ is largest exactly where $r_{\mathcal C}$ is smallest,
that is at $(\alpha_{\mathcal C},\beta^{\mathcal C})$ only. The profile $-\tfrac12\log(2\pi s^2)-\sigma^2_{\mathcal C}/(2s^2)$ has
derivative $(\sigma^2_{\mathcal C}-s^2)/(2s^4)$ in $s^2$, so it is uniquely maximised at $s^2=\sigma^2_{\mathcal C}>0$. Hence
$L(a,b,s^2)\le L(\alpha_{\mathcal C},\beta^{\mathcal C},s^2)\le L(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$, with
equality in both only at the stated point. If two parameters give the same law, the conditional variances agree,
and $a+x^\top b=a'+x^\top b'$ $P_x$-almost surely, so $\operatorname{Var}((b-b')^\top x)=0$, hence $b=b'$ by $\Sigma\succ0$, and
then $a=a'$. $\square$

*Where A8(a) is used:* finite second moments (all expectations finite); nonsingular $\operatorname{Var}(x_{\mathcal C})$
($\Gamma_S\succ0$: uniqueness in (a), the gap in (d), identifiability in (e)); $\sigma^2_{\mathcal C}>0$ (the positive
lower bounds in (a) and the interior maximiser in (e)).

### C.4 Lemma F1 (score algebra; every regular data set)

**Lemma F1.** Let $n$ be regular and suppose $\lambda_{\min}(G_{\mathcal C})\ge1$. Then:
- (o) the model posterior is
  $$\pi(S)=\frac{w(|S|)\,D_S^{-1/2}(2b_0+Q_S)^{-\nu}}{\sum_{S'\subseteq\mathcal C}w(|S'|)\,D_{S'}^{-1/2}(2b_0+Q_{S'})^{-\nu}}\quad(S\subseteq\mathcal C),\qquad\frac{w(|S|)}{w(|S'|)}\le c_k:=\binom{2k-1}{k}\quad(S,S'\subseteq\mathcal C);\tag{C.2}$$
- (i) $\lambda_{\min}(G_S)\ge1$ for every nonempty $S\subseteq\mathcal C$;
- (ii) $|S|\log\frac{n+1}2\le\log D_S\le|S|\log(n+1)$ for every $S\subseteq\mathcal C$;
- (iii) $\mathrm{RSS}^{\rm std}_S\le Q_S\le\mathrm{RSS}^{\rm std}_S+2$ for every $S\subseteq\mathcal C$.

*Proof.* (o) (I-2) with $p_{\rm ret}=k$ and $\Omega=2^{\mathcal C}$ (regular index). For $0\le j\le k$,
$1\le\binom{2k-1}j\le\binom{2k-1}k$: the binomial coefficients $\binom{2k-1}j$ increase for $j\le k-1$, and
$\binom{2k-1}{k-1}=\binom{2k-1}k$. So $w(j)/w(j')=\binom{2k-1}{j'}/\binom{2k-1}j\le c_k$.
(i) $G_S$ is a principal submatrix of $G_{\mathcal C}$ (interlacing).
(ii) By (I-3)(e), $D_S=\prod_{i\le|S|}f(\lambda_i(G_S))$; $f<n+1$, and by (i) $f(\lambda_i)\ge f(1)=\frac{n+2}2\ge\frac{n+1}2$.
For $S=\emptyset$, $D_\emptyset=1$.
(iii) Let $S\ne\emptyset$ and apply (I-3) with $\mathsf A=X_S$, $Y=\tilde y$, $P:=P_{X_S}$. By (a),
$Q_S-\mathrm{RSS}^{\rm std}_S=\tilde y^\top(P-\mathsf M)\tilde y$. By (b), $P-\mathsf M\succeq\frac1{n+1}P\succeq0$. By (c)
with $g=1$, $\mathsf M\succeq\frac{n^2}{(n+1)^2}P$, so $P-\mathsf M\preceq\frac{2n+1}{(n+1)^2}P$ and
$$0\le Q_S-\mathrm{RSS}^{\rm std}_S\le\frac{2n+1}{(n+1)^2}\|P\tilde y\|^2\le\frac{(2n+1)(n-1)}{(n+1)^2}<2 .$$
For $S=\emptyset$, $Q_\emptyset=n-1=\mathrm{RSS}^{\rm std}_\emptyset$. $\square$

*Remark (the exact correction; from DRAFT_A; a cross-check, not used).* By (I-3)(a), $\mathsf M=h(X_SX_S^\top)$ with
$h(\lambda)=n\lambda/((n+1)\lambda+1)$. So, with $\lambda_i$ the eigenvalues of $G_S$ and $e_i$ the corresponding
orthonormal eigenvectors of $X_SX_S^\top$,
$Q_S-\mathrm{RSS}^{\rm std}_S=\sum_{i\le|S|}\frac{\lambda_i+1}{(n+1)\lambda_i+1}(e_i^\top\tilde y)^2$: each fitted direction
keeps the weight $(\lambda_i+1)/((n+1)\lambda_i+1)$, which is at most $2/(n+2)$ when $\lambda_i\ge1$. This gives (iii)
again, with $2(n-1)/(n+2)$ in place of $(2n+1)(n-1)/(n+1)^2$.

### C.5 Lemma F2 (almost-sure limits; one null set)

**Lemma F2.** Under A8(a) there is an event $\Omega_0$ with $P^*(\Omega_0)=1$ such that, for every $\omega\in\Omega_0$,
as $n\to\infty$,
$$\bar x\to m,\quad\bar y\to Ey,\quad\hat\Sigma\to\Sigma,\quad\hat c_{xy}\to c_{xy},\quad s_y^2\to\tau_y^2,\quad n^{-1}\mathbb Z_{\mathcal C}^\top\mathbb Z_{\mathcal C}\to\Gamma .\tag{C.3}$$
Consequently, for every $\omega\in\Omega_0$:
- (a) there is $N_0(\omega)<\infty$ such that every $n\ge N_0(\omega)$ is regular and satisfies:
  $\hat s_j^2\in[\Sigma_{jj}/2,2\Sigma_{jj}]$ for all $j$; $s_y^2\in[\tau_y^2/2,2\tau_y^2]$;
  $\lambda_{\min}(G_{\mathcal C})\ge(n-1)\lambda_{\min}(R)/2\ge1$; and
  $\lambda_{\min}(n^{-1}\mathbb Z_S^\top\mathbb Z_S)\ge\lambda_{\min}(\Gamma)/2>0$ for every $S\subseteq\mathcal C$. So Lemma F1
  applies at every $n\ge N_0(\omega)$;
- (b) for every $S\subseteq\mathcal C$: $\mathrm{RSS}_S/(n-1)\to\sigma^2_S$, $\mathrm{RSS}^{\rm std}_S/(n-1)\to1-\rho^2_S$ and
  $Q_S/(n-1)\to1-\rho^2_S$;
- (c) for every nonempty $S\subseteq\mathcal C$ and every sequence of symmetric matrices $E_n\to0$:
  $(\hat\Sigma_S+E_n)^{-1}\hat c_{Sy}\to\beta^S$.

*Proof.* The finitely many variables $x_j$, $y$, $x_jx_l$, $x_jy$, $y^2$ ($j,l\le k$) are integrable (A8(a),
Cauchy–Schwarz). Let $\Omega_0$ be the intersection of the finitely many events of probability one on which their
sample means converge to their expectations ((I-5)). On $\Omega_0$: $\bar x\to m$, $\bar y\to Ey$,
$\hat\Sigma=\frac n{n-1}\big(n^{-1}\sum_ix_ix_i^\top-\bar x\bar x^\top\big)\to Exx^\top-mm^\top=\Sigma$, and in the same way
$\hat c_{xy}\to c_{xy}$, $s_y^2\to\tau_y^2$; the entries of $n^{-1}\mathbb Z_{\mathcal C}^\top\mathbb Z_{\mathcal C}$ are the
sample means of $1$, $x_j$, $x_jx_l$. This is (C.3).
(a) $\hat s_j^2=\hat\Sigma_{jj}\to\Sigma_{jj}>0$ and $s_y^2\to\tau_y^2>0$ (Lemma M0(a)). The sample correlation matrix
$G_{\mathcal C}/(n-1)=\hat D^{-1}\hat\Sigma\hat D^{-1}$ tends to $R$, and $\lambda_{\min}(R)>0$ because $\Sigma\succ0$; so
eventually $\lambda_{\min}(G_{\mathcal C})\ge(n-1)\lambda_{\min}(R)/2$, which is at least 1 once
$n\ge1+2/\lambda_{\min}(R)$. By (C.3) and $\Gamma\succ0$ (Lemma M0(a)), eventually
$\lambda_{\min}(n^{-1}\mathbb Z_{\mathcal C}^\top\mathbb Z_{\mathcal C})\ge\lambda_{\min}(\Gamma)/2$, and $n^{-1}\mathbb Z_S^\top\mathbb Z_S$ is
a principal submatrix of that matrix (interlacing). Each of these finitely many conditions holds from some index
on; $N_0(\omega)$ is the largest of these indices and of $\max\{4,2k\}$.
(b) Let $n\ge N_0(\omega)$. For $S\ne\emptyset$, $\hat\Sigma_S\succ0$ and least squares with an intercept gives
$\mathrm{RSS}_S=(n-1)\big(s_y^2-\hat c_{Sy}^\top\hat\Sigma_S^{-1}\hat c_{Sy}\big)$; for $S=\emptyset$,
$\mathrm{RSS}_\emptyset=(n-1)s_y^2$. By (C.3) and continuity of the inverse at $\Sigma_S\succ0$,
$\mathrm{RSS}_S/(n-1)\to\tau_y^2-c_{Sy}^\top\Sigma_S^{-1}c_{Sy}=\sigma^2_S$ (Lemma M0(a)). Divide by $s_y^2\to\tau_y^2$ and use
(C.1) for the second limit. The third follows from Lemma F1(iii), since $2/(n-1)\to0$.
(c) Continuity of $(A,c)\mapsto A^{-1}c$ at $(\Sigma_S,c_{Sy})$, and Lemma M0(a). $\square$

$\Omega_0$ is defined by finitely many strong laws; it does not depend on $\epsilon$, on $S$ or on anything else.
*Where A8 is used:* one i.i.d. sequence from one fixed law (the strong law along one path); a fixed finite
$\mathcal C$ (finitely many moments and finitely many conditions); second moments (integrability); nonsingular
$\operatorname{Var}(x_{\mathcal C})$ ($\lambda_{\min}(R)>0$, $\Gamma\succ0$, the inverses); $\sigma^2_{\mathcal C}>0$ ($\tau_y^2>0$,
so the response is eventually non-constant); $2\le|\mathcal C|$ (two retained columns: a defined posterior);
"$n\ge2|\mathcal C|$" ($K=k$).

### C.6 Proof of Theorem 3(ii) (inclusion)

If $T=\emptyset$ every model contains $T$ and there is nothing to prove. Let $T\ne\emptyset$, fix $\omega\in\Omega_0$
and $n\ge N_0(\omega)$, and let $S\not\supseteq T$. By (C.2),
$$\log\frac{\pi(S)}{\pi(\mathcal C)}=\log\frac{w(|S|)}{w(k)}-\tfrac12\log D_S+\tfrac12\log D_{\mathcal C}-\nu\log\frac{2b_0+Q_S}{2b_0+Q_{\mathcal C}} .$$
The first term is at most $\log c_k$. By Lemma F1(ii), $-\tfrac12\log D_S\le0$ and
$\tfrac12\log D_{\mathcal C}\le\tfrac k2\log(n+1)$. By Lemma F1(iii), $2b_0+Q_S\ge\mathrm{RSS}^{\rm std}_S$ and
$2b_0+Q_{\mathcal C}\le\mathrm{RSS}^{\rm std}_{\mathcal C}+2+2b_0$, so
$$\frac{2b_0+Q_S}{2b_0+Q_{\mathcal C}}\ \ge\ \varrho_n(S):=\frac{\mathrm{RSS}^{\rm std}_S/(n-1)}{\mathrm{RSS}^{\rm std}_{\mathcal C}/(n-1)+2.02/(n-1)}\ \longrightarrow\ \frac{1-\rho^2_S}{1-\rho^2_{\mathcal C}}=\frac{\sigma^2_S}{\sigma^2_{\mathcal C}}=:1+\eta_S$$
by Lemma F2(b); the limit of the denominator is positive (Lemma M0(a)) and $\eta_S>0$ (Lemma M0(d)). So there is
$N_S(\omega)\ge N_0(\omega)$ with $\varrho_n(S)\ge1+\eta_S/2$ for $n\ge N_S(\omega)$, and then, since $\nu\ge n/2$,
$$\log\pi(S)\le\log\frac{\pi(S)}{\pi(\mathcal C)}\le\log c_k+\frac k2\log(n+1)-\frac n2\log\Big(1+\frac{\eta_S}2\Big)\longrightarrow-\infty .\tag{C.4}$$
There are finitely many $S\not\supseteq T$, so on $\Omega_0$
$$\Pi(S\not\supseteq S_0^{\mathcal C}\mid D_n^{\mathcal C})=\sum_{S\not\supseteq T}\pi(S)\longrightarrow0 .$$
This is (ii), almost surely. $\square$

(The bound (C.4) is exponentially small, but from an index $N_S(\omega)$ that depends on the path; no rate is
claimed. The exact exponent, from DRAFT_A: in the display for $\log\{\pi(S)/\pi(\mathcal C)\}$ the first three terms
are $O(\log n)$ and $(2b_0+Q_S)/(n-1)\to\sigma^2_S/\tau_y^2$ for every $S$, so on $\Omega_0$
$n^{-1}\log\{\pi(S)/\pi(\mathcal C)\}\to-\tfrac12\log(\sigma^2_S/\sigma^2_{\mathcal C})$, which is negative exactly when
$S\not\supseteq T$.)

### C.7 Proof of Theorem 3(i) (density)

**Lemma H (Hellinger bound for two Gaussian conditional laws).** Let $f_1=P_x(dx)\phi(y;\mu_1(x),v_1)$ and
$f_2=P_x(dx)\phi(y;\mu_2(x),v_2)$ with measurable $\mu_1,\mu_2$ and $v_1,v_2>0$. Then, with $\Delta:=\mu_1-\mu_2$,
$$d_H^2(f_1,f_2)\le\Big(\frac{v_1}{v_2}-1\Big)^2+\frac{E_x\Delta(x)^2}{4v_2}\qquad(\text{the right side may be }+\infty).$$
*Proof.* Take $\nu=P_x\otimes\mathrm{Leb}$. For real $\mu_1,\mu_2$,
$\sqrt{\phi(y;\mu_1,v_1)\phi(y;\mu_2,v_2)}=(2\pi)^{-1/2}(v_1v_2)^{-1/4}\exp\{-(y-\mu_1)^2/(4v_1)-(y-\mu_2)^2/(4v_2)\}$. With
$a:=(v_1+v_2)/(4v_1v_2)$ the exponent is $-a(y-c)^2-(\mu_1-\mu_2)^2/\{4(v_1+v_2)\}$ for a suitable $c$, and
$\int e^{-a(y-c)^2}dy=\sqrt{\pi/a}$. So
$$\int\sqrt{\phi(y;\mu_1,v_1)\phi(y;\mu_2,v_2)}\,dy=A\cdot\exp\Big\{-\frac{(\mu_1-\mu_2)^2}{4(v_1+v_2)}\Big\},\qquad A:=\Big(\frac{2\sqrt{v_1v_2}}{v_1+v_2}\Big)^{1/2}\in(0,1] .$$
By Tonelli, $1-d_H^2(f_1,f_2)=E_x[A\,B(x)]$ with $B(x):=\exp\{-\Delta(x)^2/(4(v_1+v_2))\}\in(0,1]$. Now
$1-AB\le(1-A)+(1-B)$; $1-A\le1-A^2=(\sqrt{v_1}-\sqrt{v_2})^2/(v_1+v_2)$, and
$(\sqrt{v_1}-\sqrt{v_2})^2=(v_1-v_2)^2/(\sqrt{v_1}+\sqrt{v_2})^2\le(v_1-v_2)^2/v_2$, so, with $v_1+v_2\ge v_2$,
$1-A\le(v_1-v_2)^2/v_2^2=(v_1/v_2-1)^2$; and
$1-B(x)\le\Delta(x)^2/(4(v_1+v_2))\le\Delta(x)^2/(4v_2)$. $\square$

No step of Lemma H uses the law of $y$ or of the data: it compares two working laws.

**Proof of (i).** Fix $\omega\in\Omega_0$ and $\epsilon>0$. For $n\ge N_0(\omega)$,
$$\Pi\{d_H(f,f_0)>\epsilon\mid D_n\}=\sum_{S\subseteq\mathcal C}\pi(S)\,\Pi\{d_H>\epsilon\mid S,D_n\}\le\Pi(S\not\supseteq T\mid D_n)+\sum_{S\supseteq T}\Pi\{d_H>\epsilon\mid S,D_n\} .\tag{C.5}$$
The first term tends to 0 by C.6. It remains to show $\Pi\{d_H(f,f_0)>\epsilon\mid S,D_n\}\to0$ for each of the
finitely many $S\supseteq T$. (The models that contain $T$ have the same limiting fit, so C.6 cannot rank them;
each is treated on its own.) Fix such an $S$. For a draw $(S,b,v)$ put $\delta:=b-\beta^{\mathcal C}$; $b$ vanishes off $S$
and $\operatorname{supp}\beta^{\mathcal C}=T\subseteq S$, so $\delta$ is supported on $S$ and $\|\delta\|=\|b_S-\beta^{\mathcal C}_S\|$.
For fixed data, $d_H(f,f_0)$ is a continuous function of $(b,v)$ (dominated convergence in the formula of Lemma H's
proof), so the events below are Borel.

*Step 1 (Hellinger reduction; the plug-in intercept).* The law $f$ of the draw has conditional mean
$\hat a+x^\top b$ with $\hat a:=\bar y-\bar x^\top b$, and $f_0$ has conditional mean $\alpha_{\mathcal C}+x^\top\beta^{\mathcal C}$ with
$\alpha_{\mathcal C}=Ey-m^\top\beta^{\mathcal C}$ (Lemma M0(a)). So
$$\Delta(x)=(\hat a+x^\top b)-(\alpha_{\mathcal C}+x^\top\beta^{\mathcal C})=a_\Delta+(x-m)^\top\delta,\qquad a_\Delta:=(\bar y-Ey)-(\bar x-m)^\top b .$$
(Check: $\hat a-\alpha_{\mathcal C}+x^\top\delta=(\bar y-Ey)-\bar x^\top b+m^\top\beta^{\mathcal C}+x^\top\delta$, and
$-\bar x^\top b+m^\top\beta^{\mathcal C}+x^\top\delta=-(\bar x-m)^\top b+(x-m)^\top\delta$.) Since $E_x(x-m)=0$ and
$E\|x\|^2<\infty$ (A8(a)), $E_x\Delta^2=a_\Delta^2+\delta^\top\Sigma\delta$. With $\|b\|^2\le2\|\beta^{\mathcal C}\|^2+2\|\delta\|^2$,
$$E_x\Delta(x)^2\le e_n+\kappa_n\|\delta\|^2,\qquad e_n:=2(\bar y-Ey)^2+4\|\bar x-m\|^2\|\beta^{\mathcal C}\|^2,\qquad\kappa_n:=4\|\bar x-m\|^2+\lambda_{\max}(\Sigma) .$$
$e_n$ and $\kappa_n$ depend on the data only; on $\Omega_0$, $e_n\to0$ and $\kappa_n\to\lambda_{\max}(\Sigma)$ by (C.3). Let
$K_\Sigma:=2\lambda_{\max}(\Sigma)$ and let $N'(\omega,\epsilon)\ge N_0(\omega)$ be such that $e_n\le\sigma^2_{\mathcal C}\epsilon^2$
and $\kappa_n\le K_\Sigma$ for $n\ge N'$. By Lemma H with $(v_1,v_2)=(v,\sigma^2_{\mathcal C})$: if
$(v/\sigma^2_{\mathcal C}-1)^2\le\epsilon^2/2$ and $\|\delta\|^2\le\sigma^2_{\mathcal C}\epsilon^2/K_\Sigma$, then
$d_H^2\le\epsilon^2/2+(\sigma^2_{\mathcal C}\epsilon^2+\sigma^2_{\mathcal C}\epsilon^2)/(4\sigma^2_{\mathcal C})=\epsilon^2$. Hence, for $n\ge N'$,
$$\Pi\{d_H>\epsilon\mid S,D_n\}\le\Pi\big\{|v-\sigma^2_{\mathcal C}|>\sigma^2_{\mathcal C}\epsilon/\sqrt2\ \big|\ S\big\}+\Pi\big\{\|b_S-\beta^{\mathcal C}_S\|^2>\sigma^2_{\mathcal C}\epsilon^2/K_\Sigma\ \big|\ S\big\} .\tag{C.6}$$

*Step 2 (the variance).* By Lemma P, $v\mid S\sim\mathrm{IG}(\nu,B_S)$ with $B_S=s_y^2(b_0+Q_S/2)$. On $\Omega_0$,
$B_S/n\to\tau_y^2(1-\rho^2_S)/2=\sigma^2_S/2=\sigma^2_{\mathcal C}/2$ (Lemma F2(b), (C.3), Lemma M0(c)) and $\nu/n\to\tfrac12$. So
$E[v\mid S]=B_S/(\nu-1)\to\sigma^2_{\mathcal C}$ and $\operatorname{Var}[v\mid S]=B_S^2/\{(\nu-1)^2(\nu-2)\}\to0$, and by
Chebyshev's inequality, for every $t>0$,
$$\Pi\{|v-\sigma^2_{\mathcal C}|>t\mid S\}\le\frac{\operatorname{Var}[v\mid S]+(E[v\mid S]-\sigma^2_{\mathcal C})^2}{t^2}\longrightarrow0 .$$

*Step 3 (the coefficients).* If $S=\emptyset$, then $T=\emptyset$, $b=\beta^{\mathcal C}=0$, and the second term of (C.6)
is zero. Let $S\ne\emptyset$. By Lemma P, $\theta_S\mid v,S\sim N(\bar\theta_S,nvH_S^{-1})$ and $b_S=\hat D_S^{-1}\theta_S$, so
$$E\big[\|b_S-\beta^{\mathcal C}_S\|^2\ \big|\ S\big]=\|\hat D_S^{-1}\bar\theta_S-\beta^{\mathcal C}_S\|^2+E[v\mid S]\cdot n\operatorname{tr}\big(\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}\big) .\tag{C.7}$$
*Mean.* $X_S^\top Y_c=(n-1)\hat D_S^{-1}\hat c_{Sy}$ and $G_S=(n-1)\hat D_S^{-1}\hat\Sigma_S\hat D_S^{-1}$, so
$\hat D_SH_S\hat D_S=(n+1)(n-1)\hat\Sigma_S+\hat D_S^2$ and
$$\hat D_S^{-1}\bar\theta_S=n(n-1)\big[(n+1)(n-1)\hat\Sigma_S+\hat D_S^2\big]^{-1}\hat c_{Sy}=\frac n{n+1}\Big[\hat\Sigma_S+\frac{\hat D_S^2}{(n+1)(n-1)}\Big]^{-1}\hat c_{Sy}\longrightarrow\beta^S=\beta^{\mathcal C}_S$$
on $\Omega_0$, by Lemma F2(c) with $E_n=\hat D_S^2/\{(n+1)(n-1)\}\to0$, and Lemma M0(c).
*Spread.* $H_S\succeq(n+1)\lambda_{\min}(G_S)I$, so by Lemma F2(a) and interlacing, for $n\ge N_0(\omega)$,
$$n\operatorname{tr}\big(\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}\big)\le\frac{n\,|S|}{(n+1)\lambda_{\min}(G_S)\min_j\hat s_j^2}\le\frac{4|S|}{(n-1)\lambda_{\min}(R)\min_j\Sigma_{jj}}\longrightarrow0 ,$$
and $E[v\mid S]\to\sigma^2_{\mathcal C}$ (Step 2). So (C.7) tends to 0, and by Markov's inequality
$\Pi\{\|b_S-\beta^{\mathcal C}_S\|^2>t\mid S\}\to0$ for every $t>0$.

*Step 4 (assembly; one null set; the form of DRAFT_A).* By Lemma H and Step 1, for every draw,
$d_H^2(f,f_0)\le(v/\sigma^2_{\mathcal C}-1)^2+(e_n+\kappa_n\|\delta\|^2)/(4\sigma^2_{\mathcal C})$. Take the posterior mean given
$S$ ($\nu>2$ for $n\ge4$):
$$E\big[d_H^2(f,f_0)\ \big|\ S,D_n\big]\le\frac{\operatorname{Var}[v\mid S]+(E[v\mid S]-\sigma^2_{\mathcal C})^2}{\sigma^4_{\mathcal C}}+\frac{e_n+\kappa_n\,E[\|b_S-\beta^{\mathcal C}_S\|^2\mid S]}{4\sigma^2_{\mathcal C}}\longrightarrow0\qquad\text{on }\Omega_0 ,\tag{C.6a}$$
by Step 2 (the first term), Step 3 (the last expectation tends to 0) and (C.3) ($e_n\to0$, $\kappa_n$ bounded). The
limit (C.6a) does not involve $\epsilon$. By Markov's inequality,
$\Pi\{d_H>\epsilon\mid S,D_n\}\le\epsilon^{-2}E[d_H^2\mid S,D_n]\to0$ for every $\epsilon>0$ and every $S\supseteq T$; with (C.5)
and C.6, $\Pi\{d_H(f,f_0)>\epsilon\mid D_n\}\to0$. This holds for every $\omega\in\Omega_0$ and every $\epsilon>0$, and
$\Omega_0$ was fixed before $S$ and $\epsilon$ were chosen. So one null set serves all $\epsilon$. This is (i). $\square$

(The same conclusion in the form of DRAFT_F: by (C.6) and Steps 2–3, $\Pi\{d_H>\epsilon\mid S,D_n\}\to0$ for
$n\ge N'(\omega,\epsilon)$; the index depends on $\epsilon$, the event $\Omega_0$ does not.)

### C.8 Proof of Theorem 3(iii) (exact support)

**Lemma L (score sums).** Assume A8(a) and A8(b). Put $W:=Zu\in\mathbb R^{k+1}$ and
$V:=E\|W\|^2=Eu^2+\sum_{j\in\mathcal C}E(x_j^2u^2)<\infty$. There is an event $\Omega_1$ with $P^*(\Omega_1)=1$ such that
for every $\omega\in\Omega_1$ there is $N_1(\omega)\ge16$ with
$$\Big\|\sum_{i\le n}Z_iu_i\Big\|^2\le2(V+1)\,n\log\log n\qquad\text{for all }n\ge N_1(\omega) .\tag{C.8}$$
In particular $\|\mathbb Z_S^\top\mathsf u\|^2\le2(V+1)n\log\log n$ for every $S\subseteq\mathcal C$ and $n\ge N_1(\omega)$,
where $\mathsf u:=(u_1,\dots,u_n)^\top$.

*Proof.* For each coordinate $j\in\{0,1,\dots,k\}$ of $Z$ ($Z_0\equiv1$), the variables $W_{ij}=Z_{ij}u_i$, $i\ge1$,
are i.i.d., with $EW_{1j}=0$ (Lemma M0(b)) and $EW_{1j}^2<\infty$: for $j=0$ it is $Eu^2=\sigma^2_{\mathcal C}$, for
$j\ge1$ it is $E(x_j^2u^2)$, finite by A8(b). Different coordinates of one observation may be dependent; nothing
below uses their joint law. By (I-6), applied to coordinate $j$ with both signs, there is an event of probability
one on which $\limsup_n\big|\sum_{i\le n}W_{ij}\big|/(2n\log\log n)^{1/2}=(EW_{1j}^2)^{1/2}$. (If $EW_{1j}^2=0$ then
$W_{ij}=0$ almost surely for all $i$, and the left side is 0.) Let $\Omega_1$ be the intersection of these $k+1$
events. On $\Omega_1$, for all large $n$ and each $j$,
$\big(\sum_{i\le n}W_{ij}\big)^2\le\big(EW_{1j}^2+\tfrac1{k+1}\big)\,2n\log\log n$; sum over $j$. $\mathbb Z_S^\top\mathsf u$ is a
subvector of $\sum_{i\le n}Z_iu_i$. $\square$

The sum is taken with the raw, uncentred $Z$: then it is a sum of i.i.d. centred vectors and (I-6) applies as it
stands. This is the only place where A8(b) is used in the proof of Theorem 3.

**Proof of (iii).** Assume A8(a) and A8(b). Fix $\omega\in\Omega_0\cap\Omega_1$ (probability one) and
$n\ge\max\{N_0(\omega),N_1(\omega)\}$. Let $S\supsetneq T$ and $d:=|S\setminus T|\ge1$. (If $T=\mathcal C$ there is no
such $S$ and Step 3 applies directly.)

*Step 1 (the exact gain in fit).* In the sample, $y=\alpha_{\mathcal C}\mathbf 1+\mathbb X_T\beta^{\mathcal C}_T+\mathsf u$ exactly
(definition of $u$; $\operatorname{supp}\beta^{\mathcal C}=T$). The vector $\alpha_{\mathcal C}\mathbf 1+\mathbb X_T\beta^{\mathcal C}_T$ lies in
the column space of $\mathbb Z_T$, which is contained in that of $\mathbb Z_S$. So
$(I-P_{\mathbb Z_T})y=(I-P_{\mathbb Z_T})\mathsf u$ and $(I-P_{\mathbb Z_S})y=(I-P_{\mathbb Z_S})\mathsf u$. The spaces are nested, so
$P_{\mathbb Z_S}-P_{\mathbb Z_T}$ is an orthogonal projection, and $\mathbb Z_S^\top\mathbb Z_S\succ0$ (Lemma F2(a)). Hence
$$0\le\mathrm{RSS}_T-\mathrm{RSS}_S=\mathsf u^\top(P_{\mathbb Z_S}-P_{\mathbb Z_T})\mathsf u\le\mathsf u^\top P_{\mathbb Z_S}\mathsf u=(\mathbb Z_S^\top\mathsf u)^\top(\mathbb Z_S^\top\mathbb Z_S)^{-1}(\mathbb Z_S^\top\mathsf u)\le\frac{\|\mathbb Z_S^\top\mathsf u\|^2}{\lambda_{\min}(\mathbb Z_S^\top\mathbb Z_S)} ,$$
and by Lemma L and Lemma F2(a)
$$\mathrm{RSS}_T-\mathrm{RSS}_S\le\frac{2(V+1)\,n\log\log n}{n\lambda_{\min}(\Gamma)/2}=\frac{4(V+1)}{\lambda_{\min}(\Gamma)}\log\log n .\tag{C.9}$$

*Step 2 (the posterior odds).* By (C.2),
$$\log\frac{\pi(S)}{\pi(T)}=\log\frac{w(|S|)}{w(|T|)}-\tfrac12(\log D_S-\log D_T)+\nu\log\frac{2b_0+Q_T}{2b_0+Q_S} .$$
The first term is at most $\log c_k$. By Lemma F1(ii),
$\log D_S-\log D_T\ge|S|\log\frac{n+1}2-|T|\log(n+1)=d\log(n+1)-|S|\log2$. For the last term, $\log t\le t-1$ gives
$\nu\log\frac{2b_0+Q_T}{2b_0+Q_S}\le\nu\frac{Q_T-Q_S}{2b_0+Q_S}$. By Lemma F1(iii), (C.1), (C.9) and
$s_y^2\ge\tau_y^2/2$ (Lemma F2(a)),
$$Q_T-Q_S\le\mathrm{RSS}^{\rm std}_T+2-\mathrm{RSS}^{\rm std}_S=\frac{\mathrm{RSS}_T-\mathrm{RSS}_S}{s_y^2}+2\le\frac{8(V+1)}{\tau_y^2\lambda_{\min}(\Gamma)}\log\log n+2=:g_n .$$
For the denominator, $2b_0+Q_S\ge\mathrm{RSS}^{\rm std}_S$ and
$\mathrm{RSS}^{\rm std}_S/(n-1)\to1-\rho^2_S=1-\rho^2_{\mathcal C}>0$ (Lemma F2(b), Lemma M0(c), (a)); so there is a finite
$N''_S(\omega)\ge\max\{N_0(\omega),N_1(\omega)\}$ with $2b_0+Q_S\ge(n-1)(1-\rho^2_{\mathcal C})/2$ for $n\ge N''_S(\omega)$. The
number $g_n$ is positive, so dividing it by a lower bound of the positive denominator is valid whatever the sign
of $Q_T-Q_S$. With $\nu\le n$ and $n/(n-1)\le2$, for $n\ge N''_S(\omega)$,
$$\nu\,\frac{Q_T-Q_S}{2b_0+Q_S}\le\frac{4\,g_n}{1-\rho^2_{\mathcal C}}=:C_{1,P}\log\log n+C_{2,P},$$
with $C_{1,P}$, $C_{2,P}$ constants of the fixed law. Hence, for $n\ge N''_S(\omega)$,
$$\log\pi(S)\le\log\frac{\pi(S)}{\pi(T)}\le\log c_k+\frac{|S|}2\log2+C_{2,P}+C_{1,P}\log\log n-\frac d2\log(n+1)\longrightarrow-\infty ,\tag{C.10}$$
because $d\ge1$. So $\pi(S)\to0$ for each of the finitely many $S\supsetneq T$.

*Step 3 (assembly).* $1-\pi(T)=\sum_{S\not\supseteq T}\pi(S)+\sum_{S\supsetneq T}\pi(S)\to0$ on $\Omega_0\cap\Omega_1$, by C.6
and (C.10). This is $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$ almost surely. So for every $\omega\in\Omega_0\cap\Omega_1$
there is $N_2(\omega)$ with $\pi(T)>\tfrac12$ for all $n\ge N_2(\omega)$, and (I-4), item 2, applied to the probability
$\pi$ on the subsets of $\mathcal C$, gives $\mathrm{MPM}=T$ and that $T$ is the unique maximiser of $\pi$, so
$\mathrm{HPM}=T$ for every tie rule, for all $n\ge N_2(\omega)$. Under (a) and (b) the one event $\Omega_0\cap\Omega_1$
serves the three conclusions and all $\epsilon$. This is (iii). $\square$

(Without A8(b) the strong law gives only $\|\mathbb Z_S^\top\mathsf u\|=o(n)$, so a gain of order $o(n)$ in (C.9), which
does not beat $\frac d2\log n$. The bound (C.10) is $\pi(S)/\pi(T)\le C(\omega)\,n^{-d/2}(\log n)^{C_{1,P}}$; no rate is
claimed.)

### C.9 The setting, the plain English and the signed notes 1–5 (Theorem 3)

Each assertion of the signed text that is not a display of the theorem, and where it is proved.

- **§1.1, "each [score] has mean zero (normal equations)".** Lemma M0(b). (Under A9′ the same equations hold; they
  need only second moments and a nonsingular $\operatorname{Var}(x_{\mathcal C})$.)
- **§1.1, "under A8(a), almost surely, for all large $n$ the data set has a defined posterior, no candidate is
  dropped and every subset of $\mathcal C$ is a model".** Lemma F2(a): every $n\ge N_0(\omega)$ is regular. So the
  convention for other data sets concerns finitely many $n$ on each path of $\Omega_0$ and does not affect a limit.
- **§1.2, the paragraph on $f_0$.** $f_0$ is the unique maximiser of the expected Gaussian log score: Lemma M0(e).
  $d_H(f,f_0)$ compares two Gaussian conditional laws averaged over $P_{x_{\mathcal C}}$: the definitions of $f$ and
  $f_0$ and Lemma H. "One null set for all $\epsilon$": C.7 Step 4. "$S_0^{\mathcal C}=\emptyset$ is covered": C.6
  (first sentence), C.7 Step 3 (empty model) and C.8 (with $T=\emptyset$, $\mathbb Z_\emptyset=\mathbf 1$, $D_\emptyset=1$);
  see also F.2.
- **§1.4, Theorem 3.** The paragraph restates (i)–(iii) under the conditions of A8(a), and (iii) under A8(b) (the
  variance of the score $x_ju$ is $E(x_j^2u^2)$, because its mean is zero). "The response may be discrete,
  heteroscedastic or nonlinear in the candidates": A8(a) restricts the law of the response only through $Ey^2<\infty$
  and $\sigma^2_{\mathcal C}>0$. "It may differ from the true conditional law": in the example of note 4 the response
  is Bernoulli and $f_0$ has the conditional law $N(1/2,1/4)$. The last sentence is a statement of what is not
  claimed.
- **Note 1 (Song and Liang).** A comparison with the literature; record V-1, VERIFIED. No step of the proof uses it.
- **Note 2 (the moment condition).** In C.6 and C.7 only Lemmas M0, F1, F2, P and H are used, and they assume A8(a)
  only. A8(b) enters in Lemma L alone, which is used in C.8 Step 1 for the models that strictly contain $T$. The
  second use is the signed Corollary 3 (I-b) ([C3], Part A, §1.2), whose hypothesis is A8(b).
- **Note 3 (when (b) holds).** Assume A8(a). (1) If $u$ is independent of $x$, then
  $E(x_j^2u^2)=Ex_j^2\,Eu^2=Ex_j^2\,\sigma^2_{\mathcal C}<\infty$. (2) If $|x_j-Ex_j|\le C_2$ almost surely, then
  $x_j^2\le(C_2+|Ex_j|)^2$ and $E(x_j^2u^2)\le(C_2+|Ex_j|)^2\sigma^2_{\mathcal C}$. (3) If $E\|x\|^4<\infty$ and $Ey^4<\infty$,
  then $u=y-\alpha_{\mathcal C}-x^\top\beta^{\mathcal C}$ has a fourth moment (Minkowski) and
  $E(x_j^2u^2)\le(Ex_j^4)^{1/2}(Eu^4)^{1/2}<\infty$ (Cauchy–Schwarz). Gaussian candidates have fourth moments, and a
  bounded response has one. The last sentence of the note states what is assumed and what is not claimed.
- **Note 4 ($f_0$ and the Kullback–Leibler projection).** The first sentence fixes a use of words, and the name
  is right when it applies (from DRAFT_A): write $g_{a,b,s^2}$ for the working law $P_x(dx)\phi(y;a+x^\top b,s^2)$.
  The logarithm of the ratio of two working densities is a quadratic polynomial in $(x,y)$, so it is integrable
  under the truth by A8(a). Hence, if the divergence of the truth from one working law is finite, it is finite
  from every working law, and it equals a constant minus the expected log score $L(a,b,s^2)$; by Lemma M0(e) its
  unique minimiser is $f_0$. The example:
  $x=(x_1,x_2)$ independent $N(0,1)$, $y\sim$ Bernoulli$(1/2)$ independent of $x$. A8(a) holds
  ($\operatorname{Var}(x)=I_2$, $\sigma^2_{\mathcal C}=\operatorname{Var}(y)=\tfrac14$). The law of $(x,y)$ gives probability one to
  $\{y\in\{0,1\}\}$ and every law $P_x(dx)\phi(y;a+x^\top b,s^2)$ gives it probability zero; so the truth is not
  absolutely continuous with respect to any Gaussian working law, and its Kullback–Leibler divergence from each
  of them is $+\infty$. By Lemma M0(a), (e) the log-score maximiser is unique, with
  $\beta^{\mathcal C}=\Sigma^{-1}c_{xy}=0$, $\alpha_{\mathcal C}=Ey=\tfrac12$, $\sigma^2_{\mathcal C}=\tfrac14$: the conditional law
  $N(1/2,1/4)$.
- **Note 5 (not claimed).** A list of what is not claimed. Its one assertion: with a singular
  $\operatorname{Var}(x_{\mathcal C})$ the best linear predictor is still unique (it is the $L^2$ projection of $y$ on the span
  of $1$ and the candidates), but its coefficients are not: if $c\ne0$ and $\operatorname{Var}(c^\top x)=0$, then $b$ and
  $b+tc$ (with the intercept adjusted) give the same predictor for every $t$. For example, with $x_1=x_2$ almost
  surely and a predictor $\alpha+\gamma x_1$, $\gamma\ne0$, the supports $\{1\}$, $\{2\}$ and $\{1,2\}$ are all possible.

### C.10 Lemma R (the candidate problem) and the proof of note 7

Setting of Corollary 2: $\mathcal C=\mathcal C_n$ is fixed before the data are seen, $2\le|\mathcal C|\le n^A$, and A9′ holds.
Put $p':=|\mathcal C|$, $x':=x_{\mathcal C}$, $(\alpha',\beta',\sigma'^2):=(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$.

**Lemma R.**
- (o) *The target is well defined.* The minimiser $(\alpha_{\mathcal C},\beta^{\mathcal C})$ is unique, so
  $S_0^{\mathcal C}$, $b^{\mathcal C}_j$ and $f_0$ are well defined.
- (a) The pairs $(x'_i,y_i)$, $i\le n$, are i.i.d. copies of $(x',y)$, and $y=\alpha'+x'^\top\beta'+\varepsilon'$ with
  $\varepsilon':=\varepsilon_{\mathcal C}\sim N(0,\sigma'^2)$ independent of $x'$ and $\sigma'^2>0$. This is A1 (row L-01) for
  the problem $(x',y)$, whose law may depend on $n$.
- (b) For this problem the true joint law is $f_0$, the support is $S_0^{\mathcal C}$, and the standardised effects
  are $|\beta'_j|\operatorname{sd}(x_j)/\sigma'=b^{\mathcal C}_j$.
- (c) A10 is A2 (row L-02) for this problem with $s:=s_{\mathcal C}$, and $2\le p'\le n^A$ is A3 (row L-03).
- (d) $\Pi(\cdot\mid D_n^{\mathcal C})$ is, data set by data set, the posterior of the working model of §1.1 computed
  from the data $(x'_i,y_i)_{i\le n}$ with $p'$ in place of $p$; this is the posterior of [T1F] §1.1 and of [T2] §1.1
  for the problem $(x',y)$, with the same rule for dropping columns and the same convention for data sets without
  a defined posterior. Every posterior quantity in the conclusions of Corollary 2 is a function of
  $D_n^{\mathcal C}$ alone. So every event in those conclusions has the form $\{D_n^{\mathcal C}\in\mathcal B\}$, and its
  $P^*$-probability is the probability of $\mathcal B$ under the law of the candidate data, which is the law of $n$
  i.i.d. copies of $(x',y)$; likewise the $P^*$-expectation of a function of $D_n^{\mathcal C}$ is its expectation under
  that law. (If $\mathcal B$ is not known to be measurable, read outer probabilities: a measurable set that contains
  $\mathcal B$ has a measurable preimage that contains the event.)
- (e) *Note 7.* If the full-design A4 and A5 hold, the candidate A4 and A5 hold with the same $L$, $c_\psi$ and
  $n_c$. If the full-model A1 and A6 hold, the candidate A6 holds with the same $\bar\kappa$. The candidate A7′ and
  A10 do not follow from the full-model A1–A7′.

*Proof.* (o) A9′ asks that $\operatorname{Var}(x_{\mathcal C})$ be nonsingular; the argument of Lemma M0(a) for
$S=\mathcal C$ uses only that and finite second moments, which A9′ presupposes (the residual of the projection has
variance $\sigma^2_{\mathcal C}$, and $y$ is that residual plus a linear function of the candidates). (a) A9′, word for
word. (b) By (a) the joint law of $(x',y)$ has marginal $P_{x'}$ and conditional density
$\phi(y;\alpha'+x'^\top\beta',\sigma'^2)$, which is $f_0$; the rest is definition. (c) Definitions. (d) §1.1 defines
$\Pi(\cdot\mid D_n^{\mathcal C})$ from the candidate data alone, by the working model that [T1F] §1.1 and [T2] §1.1
define for any design; the three settings were compared line by line (F.1).
(e) *A4.* $\zeta_j$ is the same variable in both problems for $j\in\mathcal C$, and a vector $w\in\mathbb R^{|\mathcal C|}$
supported on at most $c\log n$ candidates is, extended by zero, a vector of $\mathbb R^p$ supported on at most
$c\log n$ predictors. *A5.* A set $T\subseteq\mathcal C$ has the same $\operatorname{Corr}(x_T)$ in both problems.
*A6.* Assume the full-model A1 and A6: $y=\alpha^*+x^\top\beta^*+\varepsilon$, $\varepsilon\sim N(0,\sigma_*^2)$ independent
of $x$, and $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2<\infty$. Then
$\operatorname{Var}(y)=\operatorname{Var}(x^\top\beta^*)+\sigma_*^2$. By the normal equations the residual
$\varepsilon_{\mathcal C}$ is uncorrelated with $x_{\mathcal C}$, so
$\operatorname{Var}(y)=\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})+\sigma^2_{\mathcal C}$. The conditional mean
$E[y\mid x]=\alpha^*+x^\top\beta^*$ minimises the mean squared error among all square-integrable functions of $x$,
and $\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C}$ is one of them, so $\sigma^2_{\mathcal C}\ge\sigma_*^2$. Subtracting,
$$\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})=\operatorname{Var}(x^\top\beta^*)-(\sigma^2_{\mathcal C}-\sigma_*^2)\le\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2\le\bar\kappa\,\sigma^2_{\mathcal C} .$$
(The exact form, from DRAFT_A: with $g:=x^\top\beta^*$ and $\operatorname{proj}g$ its linear projection, with
intercept, on the candidates, $\sigma^2_{\mathcal C}=\sigma_*^2+E(g-\operatorname{proj}g)^2$ and
$\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})=\operatorname{Var}(\operatorname{proj}g)\le\operatorname{Var}(g)$, because the
noise is centred and independent of $x$, so its projection is 0.)
*A7′ does not follow.* Let $(x_1,x_2,x_3)$ be jointly Gaussian with unit variances,
$\operatorname{Corr}(x_1,x_2)=\rho\in(0,1)$ and $x_3$ independent of $(x_1,x_2)$; $y=x_1+\beta^*_2x_2+\varepsilon$ with
$\beta^*_2=-\rho+1/n$ and $\varepsilon\sim N(0,1)$; $\mathcal C=\{2,3\}$. The full model satisfies A1–A6 and A7′(a)
($S_0=\{1,2\}$ for $n>1/\rho$; the correlation matrix of $(x_1,x_2,x_3)$ has eigenvalues $1\pm\rho$ and $1$, so
$\varphi^2=1-\rho$), and A7′(b) with any fixed $C_\beta$ from some index on, because $b_1=1$ and $b_2\ge\rho/2$ for
$n\ge2/\rho$. Since $E[x_1\mid x_2,x_3]=\rho x_2$, the residual of the projection on the candidates is
$(x_1-\rho x_2)+\varepsilon\sim N(0,2-\rho^2)$, independent of $(x_2,x_3)$: A9′ holds, with
$\beta^{\mathcal C}=(\beta^*_2+\rho,0)=(1/n,0)$ and $\sigma^2_{\mathcal C}=2-\rho^2$. So $S_0^{\mathcal C}=\{2\}$ and
$b^{\mathcal C}_2=n^{-1}(2-\rho^2)^{-1/2}$, which is below $C_\beta\sqrt{\log(2\sqrt n)/n}$ for every fixed $C_\beta>0$ and
all large $n$, whatever $\varphi\in(0,1]$: the candidate A7′(b) fails. (For part (a) of A7′ the two floors are asked
on different families of sets, $S_0^{\mathcal C}\cup J$ with $J\subseteq\mathcal C\setminus S_0^{\mathcal C}$,
$|J|\le j_0(|S_0^{\mathcal C}|)$, against $S_0\cup J'$ with $|J'|\le j_0(s_0)$; the candidate floor is a hypothesis of its
own.)
*A10 does not follow from A2* (ledger Note 4 on L-10; the computation). Let $x_1,\dots,x_p$ be jointly Gaussian with
unit variances and common correlation $\rho\in(0,1)$, $y=\beta^*_1x_1+\varepsilon$ with $\beta^*_1\ne0$, and
$\mathcal C=\{2,\dots,p\}$. Then $s_0=1$. $\operatorname{Var}(x_{\mathcal C})=(1-\rho)I+\rho\mathbf 1\mathbf 1^\top$ and
$\operatorname{Cov}(x_{\mathcal C},x_1)=\rho\mathbf 1$, and $\operatorname{Var}(x_{\mathcal C})\mathbf 1=\{1+(|\mathcal C|-1)\rho\}\mathbf 1$, so
$\beta^{\mathcal C}=\operatorname{Var}(x_{\mathcal C})^{-1}\operatorname{Cov}(x_{\mathcal C},y)=\beta^*_1\rho\{1+(|\mathcal C|-1)\rho\}^{-1}\mathbf 1$:
every candidate is in $S_0^{\mathcal C}$, and $|S_0^{\mathcal C}|=p-1$ exceeds any fixed $s_{\mathcal C}$ once $p>s_{\mathcal C}+1$.
$\square$

### C.11 Proof of Corollary 2(i): by citation

Corollary 2(i) is a signed statement with a signed proof. Its text in §1.3(i), from "Then" to "only the
constants.", is [T1F], Part A §1.3, word for word (script, F.1), under the same hypotheses: $\mathcal C_n$ fixed in
advance, $2\le|\mathcal C|\le n^A$, A9′, A10 and A4–A6 for the candidate problem. [LS] v1.2, Cor M1(i), is the same text
with "The" for "Then the", "Thm D" for "Theorem 1" and no equation number. Its proof is [T1F], Part C, C.7, which
applies Theorem 1 to the candidate problem; steps 1 and 2 of that proof are the statements (o) and (a)–(d) of
Lemma R above. The convention for
data sets without a defined posterior in display (2) is that of [T1F] §1.1: the posterior probability inside the
bracket is read as 1 on them, which is what §1.1 says. $n_0(M)$, $C_q$ and the dependence of the constants are as
stated in [T1F] §1.2–§1.3 and in the bullet "Thresholds" of §1.1.

Nothing is re-proved here, and no other file is cited for (i). $\square$

### C.12 The statement of Theorem 2, as applied

Theorem 2 ((I-8), [T2] §1.2), for a sequence of laws of $(x,y)$, $x\in\mathbb R^p$: *Assume A1–A6 with
$1\le s_0\le s$, and A7′(a). Fix a constant $C_\beta>C_{\rm sel}(s,A)$.* Then (a) with
$J_n:=\{j\in S_0:\varphi b_j\ge C_\beta t_{n,p}\}$, $t_{n,p}=\sqrt{\log(p\sqrt n)/n}$:
$\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n)$, hence $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$, and if $J_n=\emptyset$ the
posterior probability is 1 on every data set with a defined posterior; (b) if A7′(b) holds with this $C_\beta$ from
its index $n_\beta$ on, then along $n\ge n_\beta$: $1-\Pi(S_0\mid D_n)=O_P(r_n)$; on every data set with a defined
posterior $\max_{1\le j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n)$; and there are $C_E$, $n_E$,
depending only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such that for every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$,
$E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$ and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_Er_n$. *Meaning of $O_P$:* for every
$\varepsilon>0$ there are $K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and
$(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such that the probability of a failure (an excluded data set, or a loss
above $K_\varepsilon r_n$) is at most $\varepsilon$: in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every
$n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$. In [T2] §1.1: $p$ and the law of $(x,y)$ may depend on $n$; the data sets
without a defined posterior count as failures in every probability, and the loss $1-\Pi(\cdot\mid D_n)$ is set to 1
on them in every expectation; the constants $j_0$, $C_*$, $c_0$, $C_{\rm sel}$, $C_q$ are those copied in §1.1 of Part A
(script, F.1); $n_{C_q+1}$ is the index from which A4 and A5 hold on sets of at most $(C_q+1)\log n$ predictors.

### C.13 Proof of Corollary 2(ii)

Assume the hypotheses of Corollary 2 and $1\le|S_0^{\mathcal C}|$; fix $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$; assume A7′(a)
for the candidate problem, with floor $\varphi^2$.

*Step 1 (the candidate problem satisfies the hypotheses of Theorem 2).* By Lemma R(a)–(c), the sequence of laws of
$(x',y)$ satisfies A1, A2 with $s=s_{\mathcal C}$ (and $1\le s_0=|S_0^{\mathcal C}|\le s_{\mathcal C}$ at every $n$, by A10 and the
hypothesis of (ii)) and A3 with $p=p'$. A4, A5, A6 and A7′(a) for it are the candidate forms, which are assumed. Its
support is $S_0^{\mathcal C}$, its standardised effects are $b^{\mathcal C}_j$ (Lemma R(b)), and $t_{n,p'}=t_{n,\mathcal C}$. So the
strong set of Theorem 2(a) for it is
$J^{\mathcal C}_n=\{j\in S_0^{\mathcal C}:\varphi\,b^{\mathcal C}_j\ge C_\beta\,t_{n,\mathcal C}\}$, and its beta-min A7′(b) is the
candidate A7′(b).

*Step 2 (the posterior and the events are those of the candidate data).* By Lemma R(d), the posterior of Theorem 2
for this problem is $\Pi(\cdot\mid D_n^{\mathcal C})$, with the same data sets "without a defined posterior", and every
event and every loss in the conclusions is a function of $D_n^{\mathcal C}$ alone.

*Step 3 (part (a)).* Theorem 2(a), applied to the candidate problem with the constants
$(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, is (ii)(a): $\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1-O_P(r_n)$,
hence $\max_{j\in J^{\mathcal C}_n}(1-\mathrm{PIP}_j)=O_P(r_n)$, with $O_P$ read as in C.12 and the starting index
$\max\{n_{C_q+1},n'_\varepsilon\}$, where $n_{C_q+1}$ is the candidate onset and $C_q$ is computed at $s_{\mathcal C}$. If
$J^{\mathcal C}_n=\emptyset$, every model contains it, so the posterior probability is 1 on every data set with a
defined posterior, and the maximum over the empty set claims nothing. Part (a) does not assume the candidate
A7′(b); the number $C_\beta t_{n,\mathcal C}$ enters only through the definition of $J^{\mathcal C}_n$.

*Step 4 (part (b)).* Assume also the candidate A7′(b) with this $C_\beta$ from its index $n_\beta$ on. Theorem 2(b)
for the candidate problem gives, along $n\ge n_\beta$: $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$ with the
starting index $\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$; the inequality
$\max_{j\in\mathcal C}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0^{\mathcal C}\}|\le1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})$ on every data set
with a defined posterior (it is (I-4), item 1, for the posterior extended by zero to the sets that contain a
dropped candidate; so it also holds for a candidate dropped on that data set, whose inclusion probability is 0);
and $C_E$, $n_E$ depending only on
$(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ such that, for every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$,
$$E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_E\,r_n\qquad\text{and}\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_E\,r_n .$$

*The transfer line for the expectation (O-11; the two drafts' lines, as one).* Let $P'_n$ be the joint law, under
$P^*$, of the $n$ candidate pairs. For a candidate data set $d$ define the loss
$\mathcal L_n(d):=1-\Pi(S_0^{\mathcal C}\mid d)$ if $d$ has a defined posterior and $\mathcal L_n(d):=1$ otherwise. The
target $S_0^{\mathcal C}$ is fixed by the law at row $n$. Whether $d$ has a defined posterior is decided by $d$ alone
(a non-constant response and at least two non-constant candidates), and so is $\Pi(S_0^{\mathcal C}\mid d)$. So
$\mathcal L_n(D_n^{\mathcal C})$ is a function of the candidate data alone, with values in $[0,1]$, and (Lemma R(d))
$$E^*\mathcal L_n(D_n^{\mathcal C})=\int\mathcal L_n(d)\,P'_n(dd)\ \le\ C_E\,r_n\qquad\text{for }n\ge\max\{n_{C_q+1},n_\beta,n_E\} .$$
The equality includes the mass of every data set without a defined posterior. The inequality is the signed bound
of Theorem 2(b): $P'_n$ is the law of $n$ i.i.d. copies of $(x',y)$, a member at each $n$ of a sequence of laws that
satisfies the hypotheses of Theorem 2(b) (Step 1), and $\mathcal L_n$ is exactly the loss of Theorem 2(b) for that
sequence, with the same convention. In the same way the event $\{\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C}\}$ (on the
data sets with a defined posterior, for every tie rule) is an event of the candidate data, and by the signed
conclusion of Theorem 2(b) its probability is at least $1-2C_Er_n$ on the same range of $n$. No step of the proof of
Theorem 2 is repeated or changed: only its conclusion is used, for one more sequence of laws.

*Cross-check of the second bound (from DRAFT_A; not needed for the proof).* If $\mathcal L_n(d)<\tfrac12$, then $d$
has a defined posterior and $\Pi(S_0^{\mathcal C}\mid d)>\tfrac12$, so by (I-4), item 2, $S_0^{\mathcal C}$ is the unique mode
and the median-probability model. By Markov's inequality and the transferred expectation bound,
$$P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-P^*(\mathcal L_n\ge\tfrac12)\ge1-2E^*\mathcal L_n\ge1-2C_E\,r_n .$$
So the second bound of the signed display also follows from the first, with the same $C_E$ and the same range of
$n$; the factor 2 is the threshold $\tfrac12$. The two derivations agree.

*The paragraph "Meaning of $O_P$"* of §1.3 is that of C.12 with $s_{\mathcal C}$ for $s$ and the candidate indices.
$\square$

### C.14 The plain English of Corollary 2 and the signed notes 6–9

- **§1.4, Corollary 2, first two sentences.** Lemma R(a), (b), and C.11, C.13.
- **§1.4, item (i).** Display (2): the two clauses of the event. "It does not say which" is a statement of what is
  not claimed.
- **§1.4, items (ii)(a), (ii)(b).** C.13 Steps 3 and 4. "In probability and on average": the $O_P$ bound and the
  bound on $E^*$. "Except on data sets of total probability $O(\sqrt{\log n/n})$": $1-2C_Er_n$.
- **§1.4, "What the target is".** Assume also the full-model A1 with second moments. Then
  $y=\alpha^*+x_{\mathcal C}^\top\beta^*_{\mathcal C}+h+\varepsilon$, where $h$ is the left-out signal. The linear projection on
  the span of $1$ and the candidates is linear in $y$; the projection of $\varepsilon$ is 0 (it is centred and
  independent of $x$), and the projection of $h$ is $\alpha_O+x_{\mathcal C}^\top\gamma$ for some $\gamma$. So
  $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ (uniqueness, Lemma R(o)). A stand-in ($\beta^*_j=0$, $\gamma_j\ne0$) is in
  $S_0^{\mathcal C}$, and a cancelled predictor ($\beta^*_j\ne0$, $\beta^*_j+\gamma_j=0$) is not. Under (ii)(a) a stand-in
  with $\varphi b^{\mathcal C}_j\ge C_\beta t_{n,\mathcal C}$ is in $J^{\mathcal C}_n$, so $1-\mathrm{PIP}_j=O_P(r_n)$. Under (ii)(b)
  a cancelled predictor has $\mathrm{PIP}_j\le1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$. The last sentence is a
  statement of what is not claimed.
- **Note 6 (one-paragraph proof).** Lemma R(a)–(c), C.11 and C.13.
- **Note 7 (hypotheses that follow from the full model).** Lemma R(e).
- **Note 8 (the constant).** $C_{\rm sel}(s_{\mathcal C},A)$ is the constant of Theorem 2, computed at $s_{\mathcal C}$ (C.12).
  That it is a sufficient proof constant, not sharp, and that the inequality is strict: [T2] §1.4, note 1 (signed).
  The scope sentence quotes ledger Note 2 on L-07.
- **Note 9 (not claimed).** A list of what is not claimed. Grünwald and van Ommen (2017) is cited as related work
  only; the citation is in the record (H).

## D. The commentary of phase 1 (not part of the signed statement)

Notes 10–12 of §1.5 and §3.5 of [P1F] are commentary: no signed sentence relies on them. D.1 proves the remark of
§3.5 in full. The numbers of the "local arithmetic check" of [P1F] §3.5 are dropped, as in both drafts: no script is
committed with this file, and the proof below does not use them.

### D.1 Proposition N (note 10; [P1F] §3.5): the moment condition (b) cannot be dropped from (iii)

**Proposition N.** Fix $\gamma\in(2,4)$. Let $\mathcal C=\{1,2\}$; $x_1$ Student's $t$ with $\gamma$ degrees of
freedom; $x_2\sim N(0,1)$; $\xi$ a fair random sign; the three independent; $y:=\xi\,|x_1|$. Then:
1. A8(a) holds, $S_0^{\mathcal C}=\emptyset$ and $\varepsilon_{\mathcal C}=y$;
2. each of the two scores has finite moments of every order below $\gamma/2$; the score of $x_2$ has finite
   variance; the score of $x_1$ has infinite variance, so A8(b) fails;
3. for every data set with $n\ge3$ and a defined posterior (so both candidates are retained and $p_{\rm ret}=2$),
   $$\frac{\pi(\{1\})}{\pi(\emptyset)}\ \ge\ \frac13\,n^{-1/2}\exp\Big\{\frac{(n-1)r^2}3\Big\},$$
   where $r$ is the sample correlation of $x_1$ and $y$; so $\Pi(\emptyset\mid D_n)\le3/\sqrt n$ whenever
   $(n-1)r^2\ge3\log n$;
4. $P^*\{(n-1)r^2\ge3\log n\}\to1$. Hence $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to0$ in probability: (iii) fails for this
   law, also in probability, while (i) and (ii) hold for it (Theorem 3, by item 1).

Since $\gamma/2$ can be any number in $(1,2)$, no moment condition of order below 2 on the scores can replace
A8(b): for a proposed order $q<2$ choose $\gamma$ with $\max\{2,2q\}<\gamma<4$; then every score has a finite moment
of order $q$, A8(a) holds, and the conclusion of (iii) fails (DRAFT_A's form of the remark). Laws whose scores have infinite variance but lie in the domain of attraction of the normal law are not
decided. The proposition shows that (b) cannot be dropped; it does not show that (b) is necessary, and the signed
note 3 claims neither.

*Proof.* **1.** The $t_\gamma$ law is symmetric and continuous, with density proportional to
$(1+t^2/\gamma)^{-(\gamma+1)/2}$, so $P(|x_1|>t)\sim c\,t^{-\gamma}$ for a constant $c>0$; $Ex_1^2=\gamma/(\gamma-2)<\infty$
because $\gamma>2$, and $Ex_1^4=\infty$ because $\gamma<4$. $Ey=E\xi\,E|x_1|=0$ and $Ey^2=Ex_1^2$.
$\operatorname{Cov}(x_1,y)=E\xi\,E(x_1|x_1|)=0$ (the second factor is finite) and $\operatorname{Cov}(x_2,y)=Ex_2\,Ey=0$. So
$c_{xy}=0$, $\beta^{\mathcal C}=0$, $\alpha_{\mathcal C}=0$, $\varepsilon_{\mathcal C}=y$, $\sigma^2_{\mathcal C}=Ex_1^2>0$, and
$\operatorname{Var}(x_{\mathcal C})=\operatorname{diag}(Ex_1^2,1)$ is nonsingular. A8(a) holds and $S_0^{\mathcal C}=\emptyset$.

**2.** $|x_1\varepsilon_{\mathcal C}|=x_1^2$, and $E|x_1|^{2q}<\infty$ exactly for $2q<\gamma$; so the score of $x_1$ has
moments of every order $q<\gamma/2$, and $E(x_1^2\varepsilon^2_{\mathcal C})=Ex_1^4=\infty$.
$|x_2\varepsilon_{\mathcal C}|=|x_2|\,|x_1|$ with independent factors, so its moment of order $q$ is finite for every
$q<\gamma$, and $E(x_2^2\varepsilon^2_{\mathcal C})=Ex_1^2<\infty$.

**3.** Since $n\ge3$, $K\ge1$, so $\emptyset$ and $\{1\}$ are models, and (I-2) gives
$\pi(\{1\})/\pi(\emptyset)=\frac{w(1)}{w(0)}D_{\{1\}}^{-1/2}\big(\frac{2b_0+Q_\emptyset}{2b_0+Q_{\{1\}}}\big)^\nu$. Here $p_{\rm ret}=2$,
so $w(1)/w(0)=\binom30/\binom31=\tfrac13$. $G_{\{1\}}=\|X_1\|^2=n-1$, $H_{\{1\}}=(n+1)(n-1)+1=n^2$, $D_{\{1\}}=n^2/n=n$.
$X_1^\top\tilde y=(n-1)r$, so $Q_{\{1\}}=(n-1)-n(n-1)^2r^2/n^2=(n-1)\{1-(1-1/n)r^2\}$, and $Q_\emptyset=n-1$. With
$2b_0=0.02$,
$$\frac{2b_0+Q_\emptyset}{2b_0+Q_{\{1\}}}=\frac1{1-q},\qquad q:=\frac{(n-1)^2r^2}{n(n-0.98)}\in[0,1)$$
($r^2\le1$ and $(n-1)^2<n(n-0.98)$). Since $(1-q)^{-\nu}\ge e^{\nu q}$, $\nu\ge n/2$ and $(n-1)/\{2(n-0.98)\}\ge\tfrac13$,
$$\Big(\frac{2b_0+Q_\emptyset}{2b_0+Q_{\{1\}}}\Big)^\nu\ge\exp\Big\{\frac n2\cdot\frac{(n-1)^2r^2}{n(n-0.98)}\Big\}\ge\exp\Big\{\frac{(n-1)r^2}3\Big\} .$$
This is the displayed bound. If $(n-1)r^2\ge3\log n$ the right side is at least $\tfrac13n^{-1/2}\cdot n=\sqrt n/3$, and
$\pi(\emptyset)\le\pi(\emptyset)/\pi(\{1\})\le3/\sqrt n$.

**4.** Almost surely both columns and the response are non-constant for $n\ge3$ (continuous laws), so item 3
applies almost surely. Put $W_i:=x_{i1}y_i=\xi_i\,x_{i1}|x_{i1}|$ and $S_n:=\sum_{i\le n}W_i$. The $W_i$ are i.i.d. and
symmetric, with $P(|W_1|>t)=P(|x_1|>\sqrt t)\sim c\,t^{-a}$, $a:=\gamma/2\in(1,2)$, and $EW_1=0$ ($E|W_1|=Ex_1^2<\infty$).

*(4a) A limit law without an atom at zero.* Two verified statements (record V-4) and one elementary lemma.
- (Durrett 2019, Theorem 3.8.2, p. 186.) The tail of $|W_1|$ is $t^{-a}L(t)$ with $L(t)\to c$, so $L$ is slowly
  varying, $a<2$, and $P(W_1>t)/P(|W_1|>t)=\tfrac12$. With $\tilde a_n:=\inf\{t:P(|W_1|>t)\le1/n\}$ and
  $b_n:=nE(W_1\mathbf 1\{|W_1|\le\tilde a_n\})$, the theorem gives $(S_n-b_n)/\tilde a_n\Rightarrow Y$ for a nondegenerate $Y$.
  Here $b_n=0$ by symmetry, and $\tilde a_n\sim(cn)^{1/a}$ because the tail is asymptotic to $c\,t^{-a}$.
- (Feller 1971, §XVII.5, Corollary 2, p. 578, and Theorem 3(ii), p. 580; §XVII.6, p. 582.) The tails of $W_1$ are
  balanced and its tail sum varies regularly with exponent $-a$, so the law of $W_1$ is in the domain of
  attraction of a stable law $U$ with exponent $a$; because $1<a<2$ and $EW_1=0$, no centring is needed: there
  are norming constants $a_n>0$ for which the characteristic function of $S_n/a_n$ converges to that of $U$, so
  $S_n/a_n\Rightarrow U$. The law $U$ has a density, so it has no atom.
- *Lemma (same type).* If $X_n\Rightarrow U$ and $c_nX_n\Rightarrow Y$ with $c_n>0$, where $U$ has no atom at 0 and
  $Y$ is not the point mass at 0, then $Y$ has the law of $cU$ for some $c\in(0,\infty)$. *Proof.* $(X_n)$ and
  $(c_nX_n)$ are tight. If $c_{n'}\to0$ along a subsequence, then $c_{n'}X_{n'}\to0$ in probability, so $Y=0$:
  excluded. If $c_{n'}\to\infty$, then $X_{n'}=(c_{n'}X_{n'})/c_{n'}\to0$ in probability, so $U=0$: excluded. So $(c_n)$
  is bounded and bounded away from 0; along a subsequence $c_{n'}\to c\in(0,\infty)$, and by Slutsky's lemma
  $c_{n'}X_{n'}\Rightarrow cU$. $\square$

With $X_n=S_n/a_n$ and $c_n=a_n/\tilde a_n$: $Y$ has the law of $cU$, $c>0$, so $P(Y=0)=0$. Put
$\Lambda:=c^{1/a}Y$ (with the constant $c$ of the tail); then $n^{-1/a}S_n\Rightarrow\Lambda$, because
$\tilde a_n/n^{1/a}\to c^{1/a}$, and $P(\Lambda=0)=0$. (DRAFT_A quoted the limit and its density together from the
record; the lemma is the step that joins the two statements, since the record gives the density for Feller's limit
and the explicit norming for Durrett's.)

*(4b) The sample correlation: its limit law (the form of DRAFT_A).*
$\sum_i(x_{i1}-\bar x_1)(y_i-\bar y)=S_n-n\bar x_1\bar y$, so
$$(n-1)\,r^2=\frac{(S_n-n\bar x_1\bar y)^2}{(n-1)\,\hat s_1^2\,s_y^2},\qquad
\frac{(n-1)\,r^2}{n^{4/\gamma-1}}=\frac n{n-1}\cdot\frac{\{n^{-1/a}(S_n-n\bar x_1\bar y)\}^2}{\hat s_1^2\,s_y^2}\ \Rightarrow\ \frac{\Lambda^2}{(Ex_1^2)^2}$$
($2/a-1=4/\gamma-1$). Indeed $\sqrt n\,\bar x_1$ and $\sqrt n\,\bar y$ are bounded in probability (Chebyshev: both
variances are $Ex_1^2/n$), so $n\bar x_1\bar y$ is bounded in probability and $n^{-1/a}n\bar x_1\bar y\to0$ in
probability; $\hat s_1^2s_y^2\to(Ex_1^2)^2$ almost surely ((I-5)); and Slutsky's lemma applies. The limit is positive
almost surely, and $3\log n/n^{4/\gamma-1}\to0$ because $4/\gamma-1>0$. So, for every $\eta>0$ and all large $n$,
$\{(n-1)r^2<3\log n\}\subseteq\{(n-1)r^2/n^{4/\gamma-1}\le\eta\}$, and by the portmanteau theorem
$$\limsup_nP^*\{(n-1)r^2<3\log n\}\le P\{\Lambda^2/(Ex_1^2)^2\le\eta\}\ \xrightarrow[\eta\downarrow0]{}\ P(\Lambda=0)=0 .$$
With item 3, $P^*\{\Pi(\emptyset\mid D_n)\le3/\sqrt n\}\to1$. $\square$

*(4b′) Cross-check of (4b) on explicit events (the form of DRAFT_F; not needed).* Fix $\eta>0$ and $M<\infty$. By Chebyshev's inequality ($\operatorname{Var}(\bar x_1)=\operatorname{Var}(\bar y)=Ex_1^2/n$),
$P(|n\bar x_1\bar y|>M)\le P(\sqrt n|\bar x_1|>\sqrt M)+P(\sqrt n|\bar y|>\sqrt M)\le2Ex_1^2/M$. By the weak law,
$P(\hat s_1^2\le2Ex_1^2,\ s_y^2\le2Ex_1^2)\to1$. On the event where $|S_n|\ge\eta\tilde a_n$, $|n\bar x_1\bar y|\le M$,
$\hat s_1^2\le2Ex_1^2$ and $s_y^2\le2Ex_1^2$, and for $n$ so large that $\eta\tilde a_n\ge2M$,
$$(n-1)\,r^2\ge\frac{\eta^2\tilde a_n^2}{16\,(n-1)\,(Ex_1^2)^2}\ \ge\ 3\log n\qquad\text{for all large }n,$$
because $\tilde a_n^2/n\sim c^{2/a}n^{2/a-1}$ and $2/a-1=4/\gamma-1>0$. By the portmanteau theorem
$\limsup_nP(|S_n|<\eta\tilde a_n)\le P(|Y|\le\eta)$. Therefore
$$\limsup_nP^*\{(n-1)r^2<3\log n\}\le P(|Y|\le\eta)+\frac{2Ex_1^2}M .$$
Let $M\to\infty$ and $\eta\downarrow0$: the right side tends to $P(Y=0)=0$. This is the conclusion of (4b) again,
without Slutsky's lemma.

*Reading.* With A8(a) alone the empty target loses its posterior mass: the model $\{1\}$, whose candidate has a
heavy-tailed score, has odds of order at least $\sqrt n$ against it. The gain in fit is of order $n^{4/\gamma-1}$, a
power of $n$, against an Occam penalty of $\tfrac12\log n$. The residual is heteroscedastic (its size is $|x_1|$);
with a residual independent of the candidates (b) holds (note 3).

### D.2 Note 11 (how the two results fit together)

Let the law of $(x_{\mathcal C},y)$ and the candidate set be fixed, $2\le|\mathcal C|<\infty$, and assume A9′. Then
$\operatorname{Var}(x_{\mathcal C})$ is nonsingular and $\sigma^2_{\mathcal C}>0$ (in A9′); $E\|x_{\mathcal C}\|^2<\infty$; and
$y=\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C}+\varepsilon_{\mathcal C}$ has a second moment. So A8(a) holds. The residual is
independent of the candidates, so $E(x_j^2\varepsilon^2_{\mathcal C})=Ex_j^2\,\sigma^2_{\mathcal C}<\infty$: A8(b) holds (C.9, note 3,
case (1)). Theorem 3(iii) then gives $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$ almost surely, with no beta-min, no A4–A6
and no A10. The last sentence of the note compares the hypotheses of the two results and asserts nothing more.
$\square$

### D.3 Note 12 (some lower bound on $C_\beta$ is needed in (ii)(b)): by citation

Proposition SH of the signed Corollary 3 ([C3], C.9, "Note 3", l.817–826 of the pin): for $C_\beta\in(0,\sqrt2)$,
$n\ge4$, $\mathcal C=\{1,2\}$, $x\sim N_2(0,I_2)$, $y=\beta_nx_1+\varepsilon$ with $\varepsilon\sim N(0,1)$ independent of $x$
and $\beta_n=C_\beta\sqrt{\log(2\sqrt n)/n}$: $\Pi(1\in S\mid D_n)=\pi(\{1\})+\pi(\{1,2\})\to0$ in probability. It is
proved there by a direct computation from the closed form of the posterior, and uses neither Corollary 2 nor
Lemma D⁺ (judge, phase 1, round 1). In this example the true model is $\{1\}$, so its posterior probability tends to 0 in
probability, which is note 12. The hypotheses of Corollary 2(ii)(b) other than the size of $C_\beta$ hold for it
($s_{\mathcal C}=1$, $A=1$, $L=1$, $c_\psi=1$, $\bar\kappa=1$, $\varphi=1$; A9′ with $\sigma_{\mathcal C}=1$), and
$\varphi\,b^{\mathcal C}_1=C_\beta\,t_{n,\mathcal C}$ exactly. Nothing is re-proved here, and the note stays commentary.

## E. Lemma status

| Item | Status | Source or location |
|---|---|---|
| (I-1) completing the square | input from a signed file; the identity is also checked in C.1 | [T2] Lemma A.1 (proof) |
| (I-2) closed form of the model posterior | input from a signed file | [T2] Lemma A.2 |
| (I-3) smoother and determinant | input from a signed file | [T2] Lemma A.4(a), (b), (c), (e) |
| (I-4) posterior summaries | input from a signed file | [T2] Lemma A.6, items 1, 2 |
| (I-5) strong law of large numbers | verified citation | Etemadi (1981), Theorem 1; record V-3 |
| (I-6) law of the iterated logarithm | verified citation | Einmahl and Li (2005), §1, (1.1)–(1.2); record V-2(c) |
| Lemma P (posterior given a model) | **proved in the file** | C.2, from (I-1) |
| Lemma M0 (population) | **proved in the file** | C.3 |
| Lemma F1 (score algebra) | **proved in the file** | C.4, from (I-2), (I-3) |
| Lemma F2 (almost-sure limits) | **proved in the file** | C.5, from (I-5), Lemma M0, Lemma F1 |
| Lemma H (Hellinger bound) | **proved in the file** | C.7 |
| Lemma L (score sums) | **proved in the file** | C.8, from (I-6), Lemma M0(b); the only use of A8(b) |
| Theorem 3(ii) | **proved in the file** | C.6 |
| Theorem 3(i) | **proved in the file** | C.7 |
| Theorem 3(iii) | **proved in the file** | C.8, with (I-4) |
| Setting, plain English, notes 1–5 | **proved in the file**; note 1 is a verified citation | C.9 |
| Lemma R (candidate problem; note 7) | **proved in the file** | C.10 |
| (I-7) Theorem 1 and Corollary 2(i) | **input from another theorem (signed)** | [T1F], Part A §1.3, Part C, C.7 |
| Corollary 2(i) | by citation of (I-7), nothing re-proved | C.11 |
| (I-8) Theorem 2 | **input from another theorem (signed)** | [T2] §1.1–§1.2; conclusion only |
| Corollary 2(ii)(a), (ii)(b), with the transfer line | **proved in the file** from (I-8) and Lemma R | C.13 |
| Plain English of Corollary 2, notes 6–9 | **proved in the file**; note 8 cites [T2] note 1 and ledger Note 2 | C.14 |
| Proposition N (commentary: note 10, [P1F] §3.5) | **proved in the file**; two verified citations | D.1; Feller (1971) and Durrett (2019), record V-4 |
| Note 11 (commentary) | **proved in the file** | D.2 |
| Note 12 (commentary) | input from a signed file | D.3; [C3] Proposition SH |

*Cross-check locators (DRAFT_A's sources; pinned files, not inputs of this file).* The closed form (I-2) is also
[SC] (1)(a) and [PM] (1.2). The laws of Lemma P are also [SC] (2)(c). The bounds of Lemma F1 are also [PM] §3.1,
Lemma F1. Lemma H is also [HL] §4 in the working-law form of [PM] §6 Step 1. (I-4), item 2, is also [POST] item 2.
Lemma R is also [PM] §8.1, Lemma R-M1(a)–(e). The formulas agree in every case.

Inputs from another theorem: Theorem 1 with Corollary 2(i), and Theorem 2 (both signed; conclusions only). No lemma
is unproved. No citation is used that is not in the verifier's record. [PM] is not an input: F.4 is a cross-check.

## F. Checks

### F.1 The signed statement, clause by clause (scripts and reading)

| Clause | Proved in | Check |
|---|---|---|
| Part A = [P1F] §1.1–§1.5 | — | copied by script; compared by script, character for character |
| §1.2, row L-08 and Part B rows | — | script: the ten texts equal the "Exact statement" cells of the ledger on main `7464b947`; all "passed" |
| §1.2, "Assume A8(a)" … "is covered." | C.6–C.8 | script: equal to [LS] v1.2, Thm M |
| Theorem 3(i): every fixed $\epsilon$; almost surely; one null set | C.7 | $\Omega_0$ does not depend on $\epsilon$ (Step 4) |
| Theorem 3(ii) | C.6 | uses A8(a) only |
| Theorem 3(iii): $\Pi(S_0^{\mathcal C}\mid\cdot)\to1$; $\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C}$ for all large $n$ | C.8 | "large" depends on the path ($N_2(\omega)$); every tie rule |
| §1.3(i), "Then" … "only the constants." | C.11 | script: equal to [T1F] on main, Part A §1.3; and to [LS] v1.2 under the three substitutions |
| §1.3(ii)(a) | C.13 Step 3 | clause by clause against [T2] §1.2(a) with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$, $\lvert\mathcal C\rvert$, $s_{\mathcal C}$ |
| §1.3(ii)(b): $O_P$; PIP inequality; $E^*$ bound; $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$ | C.13 Step 4 | against [T2] §1.2(b); the transfer line |
| §1.3, "Meaning of $O_P$" | C.12, C.13 | against [T2] §1.2 |
| §1.1, constants of Theorem 2 | C.12 | script: the formula for $C_*$ is in [T2] §1.1; $c_0$, $C_{\rm sel}$, $C_q$ read against it |
| §1.1 other assertions; §1.4; notes 1–9 | C.9, C.14 | each assertion listed there |
| The three settings of the posterior (§1.1 here, [T1F] §1.1, [T2] §1.1) | Lemma R(d) | read line by line: same standardisation, same working model, same prior $1/\binom{2p_{\rm ret}-1}{\lvert S\rvert}$ on $\lvert S\rvert\le K$, same $K$, same defined-posterior rule. [T2] names the working parameters $(\beta_S,\sigma^2)$ and [T1F] $(\vartheta_S,\tau^2)$; the laws are the same |

### F.2 Boundary cases

- **$|\mathcal C|=2$ (Theorem 3).** $k=2$, $c_k=\binom32=3$. A defined posterior needs both candidates non-constant;
  regular indices start at $n\ge4$. Nothing in C.2–C.8 uses $k>2$. Proposition N is an instance.
- **$S_0^{\mathcal C}=\emptyset$ (Theorem 3).** (ii) is empty (C.6). In (i) every model contains $T$; for the empty model
  the coefficient term vanishes (C.7 Step 3) and the variance step gives $v\to\sigma^2_\emptyset=\tau_y^2=\sigma^2_{\mathcal C}$.
  In (iii), $\mathbb Z_\emptyset=\mathbf 1$, $y=\alpha_{\mathcal C}\mathbf 1+\mathsf u$, $D_\emptyset=1$, and (C.10) reads
  $\log\{\pi(S)/\pi(\emptyset)\}\le\log c_k+\frac{|S|}2\log2+C_{2,P}+C_{1,P}\log\log n-\frac{|S|}2\log(n+1)$.
- **$S_0^{\mathcal C}=\mathcal C$ (Theorem 3).** No model strictly contains $T$, so (iii) follows from (ii) and holds under
  A8(a) alone; the statement asks A8(b) for (iii) in general.
- **Small $n$ (Theorem 3).** Indices $n<N_0(\omega)$ (not regular, or before the limits take hold) are finitely many
  on each path and do not affect a limit. For $n<2k$ the cap is $K<k$ and (C.2) is not used.
- **The left-out set is empty (Corollary 2).** If $\mathcal C$ is the whole predictor set and A1 holds with a
  nonsingular $\operatorname{Var}(x)$, then A9′ is A1, $\gamma=0$, $\beta^{\mathcal C}=\beta^*$, $S_0^{\mathcal C}=S_0$,
  $\sigma_{\mathcal C}=\sigma_*$, A10 is A2 and the candidate forms are the rows themselves: Corollary 2(i) is Theorem 1
  and (ii) is Theorem 2.
- **$|\mathcal C|=2$ at every $n$ (Corollary 2; $p$ small).** $2\le p'\le n^A$ holds. In (ii), $t_{n,\mathcal C}=\sqrt{\log(2\sqrt n)/n}$,
  $j_0(|S_0^{\mathcal C}|)\ge4$ exceeds the number of candidates outside $S_0^{\mathcal C}$, so the candidate A7′(a) is the
  floor on the correlation matrices of the sets $S_0^{\mathcal C}\cup J$, with $J$ any set of candidates outside
  $S_0^{\mathcal C}$ (there is at most one such candidate).
  In (i) the size clause cannot occur once $C_1M\ge2$, since $|S|\le K\le2$; display (2) is then the density
  statement. The examples of C.10 (A7′) and D.3 have $|\mathcal C|=2$.
- **$S_0^{\mathcal C}=\emptyset$ (Corollary 2).** (i) covers it (the centre of the size clause is 0). (ii) assumes
  $1\le|S_0^{\mathcal C}|$ and claims nothing otherwise.
- **$J^{\mathcal C}_n=\emptyset$ (Corollary 2(ii)(a)).** C.13 Step 3.
- **Indices $n<n_\beta$ (Corollary 2(ii)(b)).** Nothing is claimed; (a) still applies to $J^{\mathcal C}_n$.
- **Full projected support against an empty strong set (from DRAFT_A).** These are different cases. If
  $S_0^{\mathcal C}=\mathcal C$ no model strictly contains the target (Theorem 3: see above; Corollary 2(ii)(b): the
  loss is the mass of the models that miss a candidate). If $S_0^{\mathcal C}\ne\emptyset$ but $J^{\mathcal C}_n=\emptyset$,
  (ii)(a) holds trivially on every data set with a defined posterior.
- **A number of candidates below a proof window (from DRAFT_A).** In the candidate A4, A5 and A7′(a) every index
  set is a set of actual candidates, so a window larger than $|\mathcal C|$ contains exactly the available sets.
  Counting and the cap $K$ use the actual number of candidates. Nothing asks $|\mathcal C|\to\infty$, and
  $\log(|\mathcal C|\sqrt n)$ keeps its term $\tfrac12\log n$ for fixed $|\mathcal C|$.
- **A dropped candidate or a constant response (from DRAFT_A).** In Theorem 3 these happen at finitely many $n$ on
  each path of $\Omega_0$. In Corollary 2 a data set without a defined posterior counts as a failure (loss 1). On a
  data set with a defined posterior a dropped candidate has inclusion probability 0; if it belongs to
  $S_0^{\mathcal C}$, then $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=0$ and the loss of (ii)(b) is 1.

### F.3 Constants

- Theorem 3 has no constant in its statement. In the proof: $c_k=\binom{2k-1}k$; the "+2" of Lemma F1(iii) is
  $(2n+1)(n-1)/(n+1)^2<2$; $2.02=2+2b_0$; in (C.9), $4(V+1)/\lambda_{\min}(\Gamma)$; in (C.10),
  $C_{1,P}=32(V+1)/\{(1-\rho^2_{\mathcal C})\tau_y^2\lambda_{\min}(\Gamma)\}$ and $C_{2,P}=8/(1-\rho^2_{\mathcal C})$. They depend on the
  fixed law and are not claimed.
- Corollary 2: $c_H$, $M_0$, $C_1$, $n_0(M)$ are those of [T1F]; $C_{\rm sel}$, $C_q$, $K_\varepsilon$, $n'_\varepsilon$, $C_E$,
  $n_E$ are those of [T2], all computed at $s_{\mathcal C}$ with the candidate indices. This file fixes no new constant.
- Proposition N, item 3: checked at $n=3$: $q=4r^2/(3\cdot2.02)\le0.661$; $(n-1)/\{2(n-0.98)\}=2/4.04\ge\tfrac13$.

### F.4 Match with the earlier proof [PM], step by step

| This file | [PM] (pin `92a063a7dd52b1b4`) | Difference |
|---|---|---|
| C.0 | §1 | $\operatorname{Var}(y)$ is written $\tau_y^2$ ([PM]: $\tau^2$); "regular index" names the eventual regime |
| Lemma P | L-SCORE(2), cited in [PM] §0a | proved here from the identity (I-1) |
| Lemma M0 | §2, Lemma M0 | none ($\Gamma\succ0$ moved into (a)) |
| Lemma F1 | §3.1, Lemma F1 | inputs from the signed [T2] Lemma A.4 instead of [P1] `lem:spec`; the bound "+2" by $(2n+1)(n-1)/(n+1)^2$ instead of $2(n-1)/(n+1)$; the closed form and $c_k$ are item (o) |
| Lemma F2 | §3.2, Lemma F2 | the floor on $n^{-1}\mathbb Z_S^\top\mathbb Z_S$ by interlacing on the sample matrix |
| C.6 | §5 | none |
| Lemma H; C.7 | §6 (L-HELL cited) | the Hellinger bound is proved here; $K_\Sigma$ for [PM]'s $\bar\kappa$ (which is not the $\bar\kappa$ of A6) |
| Lemma L; C.8 | §4, §7 | the law of the iterated logarithm is cited from Einmahl and Li (2005); $N_1(\omega)\ge16$ is in the lemma |
| Lemma R | §8.1, Lemma R-M1 | (o) added; the example for A7′ and the computation for A10 written out |
| C.11 | §8.2(i) | replaced by a citation of the signed [T1F] (display (2) with the size clause) |
| C.12, C.13 | §8.2(ii), §8.3 | the signed Theorem 2 in place of Thm S of [LS]; the expectation bound and the rate for $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$, with the transfer line, are new against [PM], which did not consume them (its §0a) |

No step of [PM] §2–§7 was found wrong.

### F.5 What was checked by hand

The two provers wrote their proofs independently and reached the same statements at every step (Part M). In
DRAFT_F every display of C.2–C.8 and of D.1 was re-derived, not copied: the identity (I-1); the density of Lemma P; the
two bounds of Lemma F1(iii) from (I-3); the formula $\Delta(x)=a_\Delta+(x-m)^\top\delta$ and the bound on $E_x\Delta^2$; the
identity for $\hat D_S^{-1}\bar\theta_S$; the trace bound; the affinity integral of Lemma H and the two inequalities for
$1-A$ and $1-B$; the gain (C.9) and the constants of (C.10); the odds of Proposition N, item 3; the example for
A7′ in C.10 (conditional mean, residual variance, the eigenvalues); the computation for A10.

## G. Open points

- **G-1. No change to the statement or to an assumption is needed.** Every clause of the signed text is proved or
  cited as F.1 lists.
- **G-2. The numbers of [P1F] §3.5** ("local arithmetic check") are dropped (D, first paragraph); both drafts
  dropped them. If they are wanted back, the script has to be committed with the final file, as the round-2 ruling
  of phase 1 says.
- **G-3. Proposition N uses two verified statements and a short lemma** (D.1, (4a)). The record V-4 gives the loci
  and the quotes; Feller's norming constants are not quoted there, and the proof does not need their form: the
  lemma "same type" passes the absence of an atom from Feller's limit to Durrett's, whose norming is explicit.
- **G-4. Pointers due at the final signature (not mathematics).** [LS]: A8(b), Thm M, Cor M1(ii), the notes and the
  remaining plain English are copied from Part A with the lock's labels and compared by script (phase-1 ruling,
  F-2). Corollary 3: "Corollary 2, meaning of $O_P$" for "[LS] Thm S note 5", and note 12 for "the example of [LS]
  Cor M1(ii)". The seed labels in the ledger's users cells: for the judge of the final signature.
- **G-5. Available, not proposed** ([P1F] O-5): a rate $O_P(n^{-1/2})$ in Theorem 3(iii). Not examined further.
- **G-6. Outside this run:** whether the size clause carries over to Corollary 2G ([P1F] O-12); the $p=10^6$ design
  specification ([P1F] O-8).
- **G-7. [PM] and the other pinned files were not edited.** This file is the proof of record once signed; [PM]
  stays at its pin as an input of the signed Corollary 3.

## H. Citations used

Every item is in a verifier record; none was verified by a prover. **No citation is new compared with phase 1**
(both drafts; Part M).

| Reference | DOI | Locus | Used in | Record |
|---|---|---|---|---|
| N. Etemadi (1981). An elementary proof of the strong law of large numbers. *Z. Wahrsch. Verw. Gebiete* 55, 119–122 | 10.1007/BF01013465 | Theorem 1, p. 119 | (I-5); Lemma F2 | `phase1/round1/CITE_VERIFY.md`, V-3, VERIFIED |
| U. Einmahl and D. Li (2005). Some results on two-sided LIL behavior. *Ann. Probab.* 33(4), 1601–1624 | 10.1214/009117905000000198 | §1, (1.1)–(1.2), p. 1601 | (I-6); Lemma L | V-2(c), VERIFIED. Second statement in the record: Durrett (2019), Theorem 8.5.2, p. 418 |
| P. Hartman and A. Wintner (1941). On the law of the iterated logarithm. *Amer. J. Math.* 63(1), 169–176 | 10.2307/2371287 | — | original attribution of (I-6) only; not read | V-2(a), UNREACHABLE; nothing waits on it |
| Q. Song and F. Liang (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *JRSS B* 77(5), 947–972 | 10.1111/rssb.12095 | §2.3, p. 957: Theorem 4, Corollary 2 | note 1 (comparison only) | V-1, VERIFIED |
| W. Feller (1971). *An Introduction to Probability Theory and Its Applications*, Vol. II, 2nd ed., Wiley | — (a book) | §XVII.5, Corollary 2 (p. 578), Theorem 3(ii) (p. 580); §XVII.6 (p. 582) | Proposition N (commentary) | V-4, VERIFIED |
| R. Durrett (2019). *Probability: Theory and Examples*, 5th ed., Cambridge University Press | 10.1017/9781108591034 | Theorem 3.8.2, p. 186 | Proposition N (commentary) | V-4, VERIFIED |
| P. Grünwald and T. van Ommen (2017). Inconsistency of Bayesian inference for misspecified linear models, and a proposal for repairing it. *Bayesian Anal.* 12(4), 1069–1103 | 10.1214/17-BA1085 | — | note 9 (related work; an analogy only) | Cor 3 phase 1 R1 `CITE_VERIFY.md`, item 10 |

The citations behind the ledger rows (the Tests of L-01 … L-10) are those of [P1F] §6, Part A; the proof does not
use them.

**Internal inputs.** [T2] Lemmas A.1, A.2, A.4, A.6 and §1.1–§1.2, §1.4 note 1; [T1F] Part A §1.1–§1.3 and Part C,
C.7; [C3] Proposition SH (commentary only); [LS] v1.2 (Thm M; Cor M1(i)); the ledger (rows L-01 … L-10; Notes 2
and 4).

**Unreachable sources.** Hartman and Wintner (1941), above; A. de Acosta (1983), *Ann. Probab.* 11(2), 270–276, DOI
10.1214/aop/1176993596. Neither is used. The three papers of H. White listed in [P1F] §5 are not used.

## I. Delta for the Lean Department

Nothing in the statement moved in phase 2, so the delta of the signed file stands. It is reproduced here, verbatim
from [P1F] §7 (with its confirmation paragraph), followed by the phase-2 notes.

For planning only. No Lean work was done and nothing below was compiled. Lean is held by the owner's gate; this delta goes to the Lean Department with that of Theorem 1 (`Dept/t1/THM1.md`, Part I) when Lean is reopened.

**L3-Δ0. Baseline.** `lean/thm1` at `721cbf6f`: `Lean/SmcBvs/Assumptions/Basic.lean` has predicates for A1–A6 only. There is no predicate for A8, A9′ or A10 and no declaration for Theorem 3 or Corollary 2; `Lean/*.md` names neither. So nothing compiled depends on either statement. The Lean rows of [PM] §10 are a plan of Wave 2, not code: Lemma L at tier 3 on the named axiom P6 (Hartman–Wintner, one-sided, registered in O-form), and "§8 Cor M1: as Thm D / Thm S (Thm S Step 6, the note (7) form, is not consumed)".

**L3-Δ1. Theorem 3: no formal change.** (i)–(iii) are unchanged. The hypotheses keep their shape: the sampling clause and (a) for (i)–(iii), and (b) as a separate added premise of (iii). The conclusions hold almost surely, with one null set for all $\epsilon$. The parenthesis deleted from A8(b) has no formal content. The title, the plain-English text and the notes are wording. P6 in O-form is enough for (iii).

**L3-Δ2. Corollary 2(i).** As [T1] L-Δ5: one more witness $C_1>0$; the draw event becomes $d_H(f,f_0)>\epsilon_n\ \lor\ |S|>|S_0^{\mathcal C}|+C_1M$ inside the one posterior probability, centred at the actual projected size of the candidate instance; hypotheses, $c_H$, $M_0$ and $n_0(M)$ unchanged. The sentence that $C_1$ is free of $L$ carries the caveat of [T1] L-Δ2.

**L3-Δ3. Corollary 2(ii)(a).** The conclusion of Theorem 2(a) for the candidate instance; no change in content. The case $J^{\mathcal C}_n=\emptyset$ is now explicit: the posterior probability is 1 on every data set with a defined posterior (set inclusion).

**L3-Δ4. Corollary 2(ii)(b) (judge, J-1).** Kept: the $O_P(r_n)$ bound and the PIP inequality. New against [LS] v1.1: two more witnesses $C_E$ and $n_E$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ and chosen before the sequence of laws. For every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$ (candidate indices): $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_Er_n$, with the loss equal to 1 on data sets without a defined posterior, and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_Er_n$ in place of the limit. So the plan row of [PM] §10 for Cor M1 changes: the candidate instance also consumes the expectation form of Theorem 2 (Thm S Step 6).

**L3-Δ5. The old statements are consequences of the new ones.** (i): the old draw event is contained in the new one, and the posterior probability is monotone in the event. (ii)(b): $2C_Er_n\to0$ gives $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$. A caller of the v1.1 forms is not affected.

**L3-Δ6. Wording only (no formal content).** The setting of §1.1 written out; the convention for data sets without a defined posterior, which is that of Theorems 1 and 2; the notes of §1.5; the plain-English text.

*Confirmation of L3-Δ0 (both provers, round 2, 2026-12-06; asked by the ruling).* Prover-F checked the Lean
worktree (`BVS-wt/LEAN`): branch `lean/thm1`, head `721cbf6f`, clean working tree; the tree has not moved.
`Lean/SmcBvs/Assumptions/Basic.lean` defines `GaussianLinearModel`, `Sparsity`, `Dimension`, `SubGaussian`,
`NoNearCollinearity` and `BoundedSNR` (A1–A6) and no other assumption. A search of `Lean/SmcBvs` and of `Lean/*.md`
for A8, A9, A10, Thm M, Cor M1, Theorem 3, Corollary 2, "misspec" and "candidate" finds nothing. [PM] §10, l.487
and l.491, read as L3-Δ0 quotes them. The Lean delta of Theorem 1 is Part I of [T1F]. Prover-A's draft records the
same result ("The current Lean checkout confirms the baseline at `721cbf6f`"). Nothing in L3-Δ0 needs a
correction.

**Phase-2 notes (for planning only; nothing was compiled).**
- *Baseline re-checked today:* `lean/thm1` is still at `721cbf6f`, with a clean tree.
- *Theorem 3.* The proof of record is now Part C. Against the plan of [PM] §10 it changes only the sources of the
  deterministic inputs: the closed form, the conditional laws, the determinant and smoother bounds come from the
  lemmas of [T2], Part A ((I-1)–(I-4)) and Lemma P; the Hellinger bound is Lemma H. The tiers are unchanged: Lemmas
  M0, F1 and H are finite algebra and Gaussian integrals; Lemma F2 needs the strong law; Lemma L needs the law of
  the iterated logarithm, and its O-form (a pathwise constant in (C.8)) is enough for (C.9)–(C.10).
- *Corollary 2(ii)(b).* The transfer line of L3-Δ4 is C.13, Step 4: the loss is a function of the candidate data
  alone, so the candidate instance consumes the expectation form of Theorem 2 as it stands.
- *Commentary.* Proposition N needs a stable limit theorem and is not proposed for formalisation.
