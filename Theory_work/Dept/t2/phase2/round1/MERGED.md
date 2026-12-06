# Theorem 2 + Corollary 1, phase 2, round 1: MERGED (Prover-F2, merge of DRAFT_F and DRAFT_A). Complete proof

Prover-F2, 2026-12-06. Inputs: `phase2/round1/DRAFT_F.md` and `phase2/round1/DRAFT_A.md` (dept/theory-t2, 17d8ba0c).
Brief: `phase2/round1/BRIEF_PROVERS.md`. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". Signed statement and
assumptions: `phase1/PROPOSAL_FINAL.md` (dept/theory-t2, 6a09f958), ledger rows L-01 … L-07 (all passed). Paths are
relative to `Theory_work/` unless they start with `Docs/`, `phase1/` or `phase2/`. [PF] = `Dept/wave2/S/PROOF.md`.
[P1], [P3] = the T01/T02 and T03 proofs under
`Old_Projects/New_BVS_Headquarters/branch_snapshots/main@c4ef0dc/Docs/Theory/proofs/` (copies in
`Wave3/W3-T03ACC/sources/`). [T03R] = `Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md`.
[ER] = `Wave3/W3-POST2/lemmas/C_expectation.md`.

## Merge notes

**Choice.** A unified proof on the base of DRAFT_F. The two drafts prove the same signed statement and find that no
change to it or to any assumption is needed. They agree on the reduction, the design event, the floors, the
expectation bound of Δ2, the recovery bound, Corollary 1 and notes 3, 5, 7, 8. They differ in two things, settled
below.

**(a) The route at the transfer step: kept as in DRAFT_F; it is sound and does not touch the statement.**
- *What A2 does.* A2 follows [PF] Step 3. It takes the fixed-design result in its sequence form (W3-POST Theorem 1,
  items 1 and 5(b); "$O_{P_e}(r_n)$ along every sequence of designs in the class") as an input with its check record,
  and makes it uniform over the class by the diagonal argument of L-RAND (U), which it re-proves (a subsequence of
  offending rows, completed by an explicit orthogonal design). This gives the two $O_P$ claims with constants
  $K_\varepsilon=K^\circ_{\varepsilon/2}$ and $n'_\varepsilon$ that exist but have no formula. For Δ2 it uses the expectation bound at each
  row (Prop. ER case (i)), proving the size tail in its file and taking the superset and underfitting bounds from
  [T03R] (C2), (C5), (C8), (C10) as inputs.
- *What this file does.* Theorem FD proves the fixed-design bound in expectation at each $n$, uniformly over the
  class, for both losses; the transfer is then Fubini and Markov (Steps 4–6). The diagonal argument and the sequence
  form are not used.
- *Why it is sound.* For the exact-selection loss it is the same argument as A2's §3.4 and [PF] Step 6. For the
  inclusion loss of part (a) it is the same decomposition with the family $\{S:j\notin S\}$, $j\in J^{\rm samp}$, in place
  of all underfitting models; every lemma it uses (C.2, C.3, C.6, C.9 and (C.5)) holds without the beta-min condition,
  and (C.5) uses only the coordinate $j$. I rechecked each of these steps against A2's list of the hypotheses used in
  [T03R] (C5), (C8), (C10).
- *The statement is unchanged.* The signed text asserts only that $K_\varepsilon$, $n'_\varepsilon$ exist with a stated dependence;
  both routes give that. The by-product $E^*\{1-\Pi(S\supseteq J_n\mid D_n)\}\le C_Er_n$ is **not** added to the statement.

**(b) Lemma status: every lemma is proved in this file (§5).** A2 classes five groups as inputs with their check
records (B1, B2-core, the fixed-design core, the [P1] and [P3] lemmas behind it) and proves the rest. Here all of them
are written out. §5 names, for each lemma, the earlier department version and its check record, taken from both
drafts; these are for comparison and no step rests on them.

**(c) Constants and onsets: no disagreement (§6.6).** Both drafts have the same $q_n$, $\mathcal A_n$, $c_1$, $c_2$, $n_B$,
$(M_E,\varphi_0,g_0,c)$, the same cutoff $m^\sharp_n$ and window bounds, the same $b_\pm$, $c_{\rm den}$ and size-tail bound,
the same $C_E=C^\circ+1$ and $n_E=\max\{3,2s,n_B,n^\circ,n_{A,L}\}$, and the same $n^*$. The only difference is the pair
$(K_\varepsilon,n'_\varepsilon)$ of the $O_P$ claims, which the statement leaves free: A2's come from the diagonal argument, this
file's are $K_\varepsilon=C_E/\varepsilon$ and the least $n\ge n_E$ with $C_Er_n<\varepsilon$ (note 7), now for part (a) as well.

**Taken from A2.** (1) The check of note 4, the $\sqrt2$ example, from the exact score (§6.5; note 4 is a remark outside
the theorem). (2) The check-record pointers of §5 (`DEPS.tsv` rows, the LC-A/B/C line checks, `CHECKPOINT_4.md`,
`RECONCILIATION.md` T1–T3, the K-BC and K2 checks, the N7 councils). (3) "$n_{A,L}$ is the least integer at least 3".
(4) One sentence in Step 5 on ties and thresholds.

**What this file is.** §1 and §2 are the signed text, copied without change. §3 says how the proof is organised. §4 is
the proof; every lemma it uses is proved in it, so it cites no department result and no paper. §5 is the lemma status
table, §6 the checks, §7 the open points, §8 the citations.

Inside §1 and §2 the cross-references "§4", "§2.3", "§1.5" are those of the signed phase-1 file.

## 1. The signed statement (verbatim: `phase1/PROPOSAL_FINAL.md` §1.1–§1.4)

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

## 2. The assumptions (verbatim: `Theory_work/LEDGER.md`, rows L-01 … L-07, as in `phase1/PROPOSAL_FINAL.md` §2.2)

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).

## 3. Organisation of the proof

1. **Reduce to unit noise.** The model marginal does not change when the response is shifted and rescaled by
   deterministic constants (Lemma A.3, Step 1).
2. **A design event.** On an event $\mathcal A_n$ of the raw design alone, of probability at least
   $1-5n^Ae^{-c_2n/L^4}$, the standardised design satisfies four deterministic conditions: bounded energy (E), a fixed
   floor on $S_0$ plus at most $j_0$ nulls (F$_\lambda$), a floor $g_0$ on $S_0$ plus at most $m^\sharp_n=O(\log n)$ nulls
   (F$_w$), and, when A7′(b) holds, the sample beta-min BM($c$) (Lemmas B.1–B.5).
3. **A fixed-design theorem.** For every fixed design with these properties and independent unit Gaussian noise, the
   posterior mass of models that miss a strong predictor, and under BM($c$) of all wrong models, is at most
   $C_{\rm FD}r_n$ in expectation, at each $n\ge n_{\rm FD}$, with constants that depend only on the class (Theorem FD,
   Lemmas C.1–C.9).
4. **Integrate over the design.** The noise is independent of the design, so Fubini gives the expectation bound
   (D.1); Markov's inequality and the deterministic Lemma A.6 give every clause of the statement (Steps 2–8).

**The one difference from the existing proof [PF] (and from A2's draft, which follows [PF] here).** [PF] Step 3 takes the fixed-design result in its sequence form
("$O_P(r_n)$ along every sequence of designs in the class") and makes it uniform by a diagonal argument (L-RAND (U)).
Here the fixed-design result is proved directly at each $n$, in expectation and uniformly over the class, so that
argument is not needed. [PF] Step 6 already used this form for part (b) (Prop. ER case (i)); the same proof gives it for
the inclusion loss of part (a). Nothing in the signed statement depends on which route is taken.

Where each assumption enters: A1 in Steps 1, 3, 4 and in Part C (normal, independent noise); A2 in Lemma B.5 and Step 4;
A3 in Lemma B.5, Part C (union bounds) and Step 7; A4 in Lemmas B.2, B.3 (probability of $\mathcal A_n$) and, first clause,
in the definitions; A5 in Lemma B.5(iv); A6 in Lemmas B.4, B.5(ii); A7′(a) in Lemmas B.4, B.5(ii), (iii), (vi); A7′(b)
in Lemma B.5(vi) and Step 6, and through its threshold in $J_n$ for (a).

## 4. Proof

**Plan.** Part A: algebra of the posterior, valid for every data set with a defined posterior (closed form, invariance,
smoother and determinant, prior, posterior summaries, the rate lower bound). Part B: the design event (two
concentration lemmas, then the floors). Part C: the fixed-design core, for a fixed standardised design and independent
unit Gaussian noise, with bounds in expectation at each $n$. Part D: Theorem 2, Corollary 1 and notes 3, 5, 7, 8.
Every lemma is proved here. The only facts used without proof are elementary and are listed in §8.

**Standing notation.** $C:=I_n-\mathbf 1\mathbf 1^\top/n$. For a data set $(X^r,y^r)$ with a defined posterior: $p_{\rm ret}$
is the number of predictors that are not constant in the sample; $\hat s_j^2:=\|Cx^r_j\|^2/(n-1)$;
$D_x:=\operatorname{diag}(\hat s_j)$ over the retained predictors; $X:=CX^rD_x^{-1}$ (retained columns; centred,
$\|x_j\|^2=n-1$); $s_y^2:=\|Cy^r\|^2/(n-1)>0$; $\tilde y:=Cy^r/s_y$. $K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$,
$\Omega:=\{S\subseteq[p_{\rm ret}]:|S|\le K\}$. For $S\subseteq[p_{\rm ret}]$: $G_S:=X_S^\top X_S$, $H_S:=(n+1)G_S+I$,
$D_S:=\det H_S/\det(G_S+I)$ ($D_\emptyset:=1$), $Q_S:=\tilde y^\top\tilde y-n\,\tilde y^\top X_SH_S^{-1}X_S^\top\tilde y$
($Q_\emptyset:=\tilde y^\top\tilde y$). $a_0=b_0=0.01$, $\nu:=a_0+n/2$. $w(k):=\tfrac12\big/\binom{2p_{\rm ret}-1}{k}$ for
$0\le k\le p_{\rm ret}$. $N:=n-1$. In Parts A and C, $p$ stands for $p_{\rm ret}$; in Part D, on the design event,
$p_{\rm ret}=p$. Throughout $n\ge3$.

### Part A. Algebra of the posterior

**Lemma A.1 (slab integral).** Let $a\ge1$, $k\ge0$, $\mathsf A\in\mathbb R^{a\times k}$, $Y\in\mathbb R^a$, $v>0$, and put
$G=\mathsf A^\top\mathsf A$, $H=(n+1)G+I_k$, $D=\det H/\det(G+I_k)$, $Q=Y^\top Y-n\,Y^\top\mathsf AH^{-1}\mathsf A^\top Y$. Then
$$\int_{\mathbb R^k}N_a(Y;\mathsf A\theta,vI_a)\,N_k\big(\theta;0,nv(G+I)^{-1}\big)\,d\theta=(2\pi v)^{-a/2}D^{-1/2}e^{-Q/(2v)},\qquad
Q=\min_\theta\Big\{\|Y-\mathsf A\theta\|^2+\tfrac1n\theta^\top(G+I)\theta\Big\}\ge0 .$$
(For $k=0$: the integral is the first factor, $D=1$, $Q=Y^\top Y$.)

*Proof.* Let $k\ge1$. The exponent of the integrand is $-J(\theta)/(2v)$ with
$J(\theta)=\|Y-\mathsf A\theta\|^2+\tfrac1n\theta^\top(G+I)\theta=Y^\top Y-2\theta^\top\mathsf A^\top Y+\tfrac1n\theta^\top H\theta$, because
$G+\tfrac1n(G+I)=\tfrac1nH$. With $m:=nH^{-1}\mathsf A^\top Y$, completing the square gives
$J(\theta)=(\theta-m)^\top\tfrac Hn(\theta-m)+Y^\top Y-m^\top\tfrac Hnm=(\theta-m)^\top\tfrac Hn(\theta-m)+Q$. This is the minimum
formula. The constant in front of $e^{-J/(2v)}$ is $(2\pi v)^{-a/2}(2\pi)^{-k/2}\det(nv(G+I)^{-1})^{-1/2}$, and
$\int e^{-(\theta-m)^\top H(\theta-m)/(2nv)}d\theta=(2\pi)^{k/2}\det(nvH^{-1})^{1/2}$. The determinants multiply to
$\{(nv)^{-k}\det(G+I)\}^{1/2}\{(nv)^k/\det H\}^{1/2}=D^{-1/2}$. ∎

**Lemma A.2 (closed form of the posterior; this is Δ0).** For every data set with a defined posterior, the marginal
posterior of $S$ in the working model of §1.1 is
$$\Pi(S\mid D_n)=\frac{\ell_0(S)}{\sum_{T\in\Omega}\ell_0(T)},\qquad\ell_0(S):=w(|S|)\,D_S^{-1/2}\,(2b_0+Q_S)^{-\nu}\qquad(S\in\Omega).$$
*Proof.* The marginal likelihood of $S$ is
$m(S)=\iint N_n(\tilde y;X_S\beta,\sigma^2I_n)N(\beta;0,n\sigma^2(G_S+I)^{-1})\,\mathrm{IG}(\sigma^2;a_0,b_0)\,d\beta\,d\sigma^2$. By Tonelli and
Lemma A.1 ($a=n$, $\mathsf A=X_S$, $Y=\tilde y$, $v=\sigma^2$) the inner integral is
$(2\pi\sigma^2)^{-n/2}D_S^{-1/2}e^{-Q_S/(2\sigma^2)}$. Since $\int_0^\infty v^{-\mathfrak a-1}e^{-\mathfrak b/v}dv=\Gamma(\mathfrak a)\mathfrak b^{-\mathfrak a}$
(substitute $t=\mathfrak b/v$), with $\mathfrak a=a_0+n/2=\nu$ and $\mathfrak b=b_0+Q_S/2>0$,
$m(S)=(2\pi)^{-n/2}\frac{b_0^{a_0}}{\Gamma(a_0)}\Gamma(\nu)D_S^{-1/2}(b_0+Q_S/2)^{-\nu}$, which is a factor free of $S$ times
$D_S^{-1/2}(2b_0+Q_S)^{-\nu}$. The prior of §1.1 is proportional to $1/\binom{2p_{\rm ret}-1}{|S|}=2w(|S|)$ on $\Omega$. Bayes'
formula gives the claim. The shape $\nu=a_0+n/2$ is the one of an $n$-dimensional likelihood, as §1.1 states. ∎

The two descriptions of the prior in §1.1 agree:
$\int_0^1\theta^k(1-\theta)^{p-k}\,p(1-\theta)^{p-1}d\theta=p\,\frac{k!\,(2p-k-1)!}{(2p)!}=\tfrac12\big/\binom{2p-1}{k}$.

**Lemma A.3 (invariance).** $\Pi(\cdot\mid D_n)$ depends on the data only through $(X,\tilde y)$. It is unchanged (i) when
$y^r$ is replaced by $(y^r-a\mathbf 1)/\sigma$, $a\in\mathbb R$, $\sigma>0$; (ii) when $X^r$ is replaced by any raw design with the
same standardised retained matrix, for example by $X$ itself.

*Proof.* By Lemma A.2 only $X$, $\tilde y$, $n$ and $p_{\rm ret}$ enter. (i) $C(y^r-a\mathbf 1)/\sigma=Cy^r/\sigma$ and the sample
standard deviation becomes $s_y/\sigma$, so $\tilde y$ is unchanged. (ii) $X$ is centred with $\|x_j\|^2=n-1$, so $CX=X$ and
its sample standard deviations are 1: standardising $X$ returns $X$. ∎

**Lemma A.4 (smoother and determinant).** In the setting of Lemma A.1 let $h(\lambda):=\frac{n\lambda}{(n+1)\lambda+1}$,
$f(\lambda):=\frac{(n+1)\lambda+1}{\lambda+1}$, $\mathsf M:=n\mathsf AH^{-1}\mathsf A^\top$, and let $P_{\mathsf A}$ be the orthogonal
projection onto the column space of $\mathsf A$.
- (a) $\mathsf M=h(\mathsf A\mathsf A^\top)$ and $Q=Y^\top(I-\mathsf M)Y$.
- (b) $0\preceq\mathsf M\preceq\frac n{n+1}P_{\mathsf A}$.
- (c) If $k\ge1$ and $\lambda_{\min}(G)\ge g>0$, then $\mathsf M\succeq\frac n{n+1}\big(1-\frac1{(n+1)g}\big)P_{\mathsf A}$.
- (d) If $\mathsf A'$ is $\mathsf A$ with columns adjoined, then $\mathsf M_{\mathsf A}\preceq\mathsf M_{\mathsf A'}$, hence $Q_{\mathsf A'}\le Q_{\mathsf A}$.
- (e) $D=\prod_{i\le k}f(\lambda_i(G))$, so $1\le D\le(n+1)^k$. If $\mathsf A'$ is $\mathsf A$ with $j\ge1$ columns adjoined and
  $D'$ is its determinant ratio, then $D'/D\le(n+1)^j$; and if $\lambda_{\min}(\mathsf A'^\top\mathsf A')\ge g>0$, then
  $D'/D\ge f(g)^j\ge\big[(n+1)(1+1/g)^{-1}\big]^j$.

*Proof.* (a) $\mathsf A((n+1)\mathsf A^\top\mathsf A+I)=((n+1)\mathsf A\mathsf A^\top+I)\mathsf A$, so
$\mathsf AH^{-1}=((n+1)\mathsf A\mathsf A^\top+I)^{-1}\mathsf A$ and $\mathsf M=n((n+1)\mathsf A\mathsf A^\top+I)^{-1}\mathsf A\mathsf A^\top=h(\mathsf A\mathsf A^\top)$.
(b) $h$ is increasing, $h(0)=0$, $h<\frac n{n+1}$; the eigenvectors of $\mathsf A\mathsf A^\top$ with nonzero eigenvalue span the
column space, and $\mathsf M$ vanishes on its orthogonal complement. (c) The nonzero eigenvalues of $\mathsf A\mathsf A^\top$ are
those of $G$, all $\ge g$, and $h(\lambda)=\frac n{n+1}\big(1-\frac1{(n+1)\lambda+1}\big)\ge\frac n{n+1}\big(1-\frac1{(n+1)g}\big)$ for
$\lambda\ge g$. (d) $h(B)=\frac n{n+1}(I-((n+1)B+I)^{-1})$, and inversion reverses the Loewner order, so $0\preceq B_1\preceq B_2$
gives $h(B_1)\preceq h(B_2)$; apply it to $\mathsf A\mathsf A^\top\preceq\mathsf A'\mathsf A'^\top$ and use (a). (e) $H$ and $G+I$ are
polynomials in $G$, so $D=\prod_if(\lambda_i(G))$; $f$ is increasing with $f(0)=1$ and $f<n+1$. Order eigenvalues
increasingly and write $G'=\mathsf A'^\top\mathsf A'$. $G$ is a principal submatrix of $G'$, so by Cauchy interlacing
$\lambda_i(G')\le\lambda_i(G)\le\lambda_{i+j}(G')$ for $i\le k$. Hence
$\prod_{i\le k}f(\lambda_i(G'))\le D\le\prod_{i\le k}f(\lambda_{i+j}(G'))$. Dividing $D'=\prod_{i\le k+j}f(\lambda_i(G'))$ by the lower
bound gives $D'/D\le\prod_{i>k}f(\lambda_i(G'))\le(n+1)^j$; dividing by the upper bound gives
$D'/D\ge\prod_{i\le j}f(\lambda_i(G'))\ge f(g)^j$, and $f(g)\ge(n+1)g/(g+1)$. ∎

Applied to $\mathsf A=X_S$, $Y=\tilde y$: $Q_S=\tilde y^\top(I-\mathsf M_S)\tilde y\ge0$; $S\subseteq T$ implies $Q_T\le Q_S$ and
$1\le D_T/D_S\le(n+1)^{|T|-|S|}$.

**Lemma A.5 (prior weights and the size cutoff).** Let $p\ge2$. For $0\le k\le p-1$, $w(k+1)/w(k)=(k+1)/(2p-1-k)$. Hence:
- (a) $w(k)/w(k')\le(2p)^{k'-k}$ for $0\le k<k'\le p$.
- (b) With $q_k:=\binom pkw(k)$: $q_{k+1}/q_k=\frac{p-k}{2p-1-k}\le\frac12$ for $1\le k\le p-1$.
- (c) For $s_0\ge0$, $j\ge1$, $s_0+j\le p$: $\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}\le2\binom{s_0+j}j2^{-j}\le2(j+1)^{s_0}2^{-j}$.
- (d) Let $1\le s_0\le K=\min(p,\lfloor n/2\rfloor)$, $R_m:=\sum_{k=m+1}^Kq_k/w(s_0)$ (empty sum $=0$) and
  $m^\sharp_n:=\min\{m\ge s_0:\ R_m\le n^{-(s_0+2)/2}\}$. Then
  $$s_0\le m^\sharp_n\le\min\Big\{K,\ s_0+\Big\lceil\frac{\log\binom p{s_0}+\frac{s_0+2}2\log n}{\log2}\Big\rceil\Big\}.$$
  $m^\sharp_n$ is a function of $(n,p,s_0)$ only.

*Proof.* $w(k)=\frac12k!(2p-1-k)!/(2p-1)!$ gives the ratio. (a) $w(k)/w(k+1)=(2p-1-k)/(k+1)\le2p$. (b) multiply the ratio by
$\binom p{k+1}/\binom pk=(p-k)/(k+1)$; $2(p-k)\le2p-1-k$ iff $k\ge1$. (c) Both factors are products over $i=0,\dots,j-1$:
$\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}=\prod_i\frac{p-s_0-i}{i+1}\cdot\frac{s_0+i+1}{2p-s_0-i-1}=\binom{s_0+j}j\prod_i\frac{p-s_0-i}{2p-s_0-i-1}$.
Each factor of the last product is $\le\frac12$ when $s_0+i\ge1$; the only other case is $s_0=i=0$, where it is
$p/(2p-1)\le1$. And $\binom{s_0+j}j=\prod_{i=1}^{s_0}\frac{j+i}i\le(j+1)^{s_0}$. (d) $R_K=0$, so $m^\sharp_n\le K$. For
$m\ge s_0$, (b) and $q_{s_0}/w(s_0)=\binom p{s_0}$ give $q_k/w(s_0)\le\binom p{s_0}2^{-(k-s_0)}$ for $k>s_0$, so
$R_m\le\binom p{s_0}2^{-(m-s_0)}$. At the integer $\tilde m$ on the right of the display,
$2^{-(\tilde m-s_0)}\le\binom p{s_0}^{-1}n^{-(s_0+2)/2}$, so $R_{\tilde m}\le n^{-(s_0+2)/2}$. ∎

**Lemma A.6 (posterior summaries).** Let $\pi$ be a probability on $2^{[p]}$, $S_0\subseteq[p]$, $\delta:=1-\pi(S_0)$,
$\mathrm{PIP}_j:=\pi(\{S:j\in S\})$, $\mathrm{MPM}:=\{j:\mathrm{PIP}_j>\frac12\}$, and HPM any maximiser of $\pi$.
1. $|\pi(B)-\mathbf 1\{S_0\in B\}|\le\delta$ for every $B\subseteq2^{[p]}$; in particular $\max_{j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le\delta$.
2. If $\pi(S_0)>\frac12$, then $S_0$ is the unique maximiser of $\pi$ and $\mathrm{MPM}=S_0$.
3. For $J\subseteq S_0$ and $j\in J$: $1-\mathrm{PIP}_j\le\pi(\{S:S\not\supseteq J\})$.

*Proof.* 1. $\pi(B)-\mathbf 1\{S_0\in B\}=\sum_{S\ne S_0}\pi(S)(\mathbf 1\{S\in B\}-\mathbf 1\{S_0\in B\})$ and each bracket is in $[-1,1]$;
take $B=\{S:j\in S\}$. 2. For $S\ne S_0$, $\pi(S)\le\delta<\frac12<\pi(S_0)$; by 1, $\mathrm{PIP}_j\ge1-\delta>\frac12$ for
$j\in S_0$ and $\mathrm{PIP}_j\le\delta<\frac12$ for $j\notin S_0$. 3. $\{S:j\notin S\}\subseteq\{S:S\not\supseteq J\}$. ∎

For a data set with a defined posterior, $\Pi(\cdot\mid D_n)$ is a probability on $2^{[p]}$ (raw $p$) that gives mass 0 to
every set containing a dropped predictor and to every set larger than $K$; Lemma A.6 applies to it with this
extension by zero.

**Lemma A.7 (rate lower bound).** Take a data set with a defined posterior and no predictor dropped, and
$S_0\subseteq[p]$ with $1\le s_0<p$ and $s_0+1\le K$. Then $1-\Pi(S_0\mid D_n)\ge1/(1+\sqrt{n+1})$.

*Proof.* For $j\notin S_0$, $S:=S_0\cup\{j\}\in\Omega$, and by Lemma A.2
$\Pi(S\mid D_n)/\Pi(S_0\mid D_n)=\frac{w(s_0+1)}{w(s_0)}\big(\frac{D_{S_0}}{D_S}\big)^{1/2}\big(\frac{2b_0+Q_{S_0}}{2b_0+Q_S}\big)^\nu$.
The first factor is $(s_0+1)/(2p-1-s_0)$ (Lemma A.5); the second is $\ge(n+1)^{-1/2}$ (Lemma A.4(e)); the third is $\ge1$
(Lemma A.4(d)). The $p-s_0$ models $S_0\cup\{j\}$ are distinct and differ from $S_0$, so with $\delta:=1-\Pi(S_0\mid D_n)$,
$\delta\ge(1-\delta)\frac{(p-s_0)(s_0+1)}{(2p-1-s_0)\sqrt{n+1}}$. Now
$(p-s_0)(s_0+1)-(2p-1-s_0)=(s_0-1)(p-s_0-1)\ge0$. So $\delta\ge(1-\delta)/\sqrt{n+1}$, that is $\delta\ge1/(1+\sqrt{n+1})$. ∎

### Part B. The design event

In this part the rows $x_1,\dots,x_n$ are i.i.d. copies of $x\in\mathbb R^p$ with $\operatorname{Var}(x_j)\in(0,\infty)$ for every
$j$ (first clause of A4), $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$, $\zeta_i$ is the standardised $i$-th row,
$\Gamma:=\operatorname{Corr}(x)=E\zeta\zeta^\top$, and $\Gamma_T$ is its block on $T$. Constants: $c_1:=1/576$, $c_2:=10^{-5}$.

**Lemma B.1 (scalar facts).** Let $Y$ be real with $Ee^{\lambda Y}\le e^{\kappa^2\lambda^2/2}$ for all $\lambda\in\mathbb R$ ($\kappa>0$).
(i) $P(|Y|>t)\le2e^{-t^2/(2\kappa^2)}$ for $t\ge0$. (ii) $EY^{2k}\le2\,k!\,(2\kappa^2)^k$ for every integer $k\ge1$.
(iii) $EY^2\le\kappa^2$. (iv) If moreover $EZ^2=1$ and $Ee^{\lambda Z}\le e^{K^2\lambda^2/2}$ for all $\lambda$, then $K\ge1$,
$Ee^{\lambda(Z^2-1)}\le e^{16\lambda^2K^4}$ for $0\le\lambda\le1/(4K^2)$, and $Ee^{-\mu(Z^2-1)}\le e^{8\mu^2K^4}$ for $\mu\ge0$.

*Proof.* (i) $P(Y>t)\le e^{-\lambda t+\kappa^2\lambda^2/2}$ for $\lambda>0$; take $\lambda=t/\kappa^2$; the same for $-Y$.
(ii) By Tonelli and (i), $EY^{2k}=\int_0^\infty2kt^{2k-1}P(|Y|>t)dt\le4k\int_0^\infty t^{2k-1}e^{-t^2/(2\kappa^2)}dt=4k\cdot\tfrac12(2\kappa^2)^k\Gamma(k)=2\,k!\,(2\kappa^2)^k$.
(iii) $\cosh u\ge1+u^2/2$, so $1+\lambda^2EY^2/2\le E\cosh(\lambda Y)\le e^{\kappa^2\lambda^2/2}$; divide by $\lambda^2$ and let
$\lambda\to0$. (iv) $K\ge1$ by (iii). By monotone convergence and (ii), for $2\lambda K^2\le\frac12$:
$Ee^{\lambda Z^2}=1+\lambda+\sum_{k\ge2}\lambda^kEZ^{2k}/k!\le1+\lambda+2\sum_{k\ge2}(2\lambda K^2)^k\le1+\lambda+16\lambda^2K^4\le e^{\lambda+16\lambda^2K^4}$.
For the other side, $e^{-u}\le1-u+u^2/2$ for $u\ge0$ and $EZ^4\le16K^4$ by (ii), so
$Ee^{-\mu Z^2}\le1-\mu+8\mu^2K^4\le e^{-\mu+8\mu^2K^4}$. ∎

**Lemma B.2 (sample variances).** Suppose $Ee^{\lambda\zeta_j}\le e^{L^2\lambda^2/2}$ for every $j\le p$ and $\lambda\in\mathbb R$
(A4 on single predictors). Let $\mathcal E_1:=\{\tfrac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2\ \text{for every }j\le p\}$. Then
$L\ge1$ and, for $n\ge3$, $P(\mathcal E_1^c)\le4p\,e^{-c_1n/L^4}$. On $\mathcal E_1$ no predictor is constant in the sample, so
$p_{\rm ret}=p$, and $\hat s_j\beta^*_j\ne0$ iff $\beta^*_j\ne0$.

*Proof.* Fix $j$, write $Z_i:=\zeta_{ij}$ (i.i.d., $EZ^2=1$), $W:=n^{-1}\sum_iZ_i^2$, $\bar Z:=n^{-1}\sum_iZ_i$. Then
$\hat s_j^2/\operatorname{Var}(x_j)=\frac n{n-1}(W-\bar Z^2)$. By Lemma B.1(iv) and Chernoff's bound: with $\mu=1/(64L^4)$,
$P(W\le\tfrac34)\le\exp(-\mu n/4+8n\mu^2L^4)=e^{-n/(512L^4)}$; with $\lambda=1/(96L^4)\le1/(4L^2)$,
$P(W\ge\tfrac43)\le\exp(-\lambda n/3+16n\lambda^2L^4)=e^{-n/(576L^4)}$. Also $Ee^{\lambda\bar Z}\le e^{L^2\lambda^2/(2n)}$, so by
Lemma B.1(i), $P(|\bar Z|\ge\tfrac12)\le2e^{-n/(8L^2)}\le2e^{-n/(8L^4)}$. Off these three events,
$n(W-\bar Z^2)\ge n(\tfrac34-\tfrac14)\ge(n-1)/2$ and $n(W-\bar Z^2)\le\tfrac43n\le2(n-1)$ (as $n\ge3$). So the two-sided bound for
$j$ fails with probability at most $4e^{-n/(576L^4)}$; sum over $j$. On $\mathcal E_1$, $\hat s_j>0$ for all $j$. ∎

**Lemma B.3 (lower isometry on sparse directions).** Let $q\ge1$ be an integer, $q':=\min(q,p)$, and suppose
$Ee^{\lambda u^\top\zeta}\le\exp\{L^2\lambda^2\operatorname{Var}(u^\top\zeta)/2\}$ for every $\lambda$ and every $u\in\mathbb R^p$ with at most
$q$ nonzero entries (A4 on sets of at most $q$ predictors). Let
$$\mathcal E_2(q):=\Big\{n^{-1}\sum_i(a+u^\top\zeta_i)^2\ge\tfrac12\big(a^2+\operatorname{Var}(u^\top\zeta)\big)\ \ \forall a\in\mathbb R,\ \forall u\text{ with at most }q\text{ nonzero entries}\Big\}.$$
If $q'\log(ep/q')\le c_2n/L^4$, then $P(\mathcal E_2(q)^c)\le e^{-c_2n/L^4}$. $\mathcal E_2(q)$ is measurable.

*Proof.* *Reduction.* $L\ge1$ (Lemma B.1(iii) with $Y=\zeta_1$). Every admissible $u$ has support inside some $T$ with
$|T|=q'$. Fix $T$; put $w:=(1,\zeta_T^\top)^\top$, $w_i:=(1,\zeta_{i,T}^\top)^\top$, $v:=(a,u_T^\top)^\top$. Then
$a+u^\top\zeta=v^\top w$, $E(v^\top w)^2=a^2+\operatorname{Var}(u^\top\zeta)=v^\top\Gamma^wv$ with
$\Gamma^w:=Eww^\top=\operatorname{diag}(1,\Gamma_T)$, and $n^{-1}\sum_i(a+u^\top\zeta_i)^2=v^\top\hat Wv$ with
$\hat W:=n^{-1}\sum_iw_iw_i^\top$. So $\mathcal E_2(q)=\bigcap_{|T|=q'}\{\hat W_T-\tfrac12\Gamma^w_T\succeq0\}$, a finite intersection
of closed conditions on the sample; this is the measurability. Let $R$ be the range of $\Gamma^w$, of dimension
$r\in[1,1+q']$, and $\mathcal N$ its kernel. For $v\in\mathcal N$, $E(v^\top w)^2=0$, so almost surely $v^\top w_i=0$ for all $i$
and all $v$ in a basis of $\mathcal N$, hence $\hat Wv=0$ on $\mathcal N$. On that almost sure event, writing
$v=v_R+v_{\mathcal N}$ and $\xi:=(\Gamma^w)^{1/2}v_R\in R$: $v^\top\hat Wv=\xi^\top B\xi$ and $v^\top\Gamma^wv=\|\xi\|^2$, where
$B:=(\Gamma^w)^{+1/2}\hat W(\Gamma^w)^{+1/2}$ (Moore–Penrose root). So it suffices that $\xi^\top B\xi\ge\frac12$ for all unit
$\xi\in R$.

*One direction.* Let $\xi_0\in R$ be a unit vector and $v_0:=(\Gamma^w)^{+1/2}\xi_0=(a,u_T^\top)^\top$. Then
$a^2+\sigma^2=1$ with $\sigma^2:=\operatorname{Var}(u_T^\top\zeta_T)$, and $\xi_0^\top B\xi_0=n^{-1}\sum_iX_i^2$ with
$X_i:=a+Y_i$, $Y_i:=u_T^\top\zeta_{i,T}$ i.i.d., $EY=0$, $EX^2=1$. By the hypothesis and Lemma B.1(ii) (with
$\kappa^2=L^2\sigma^2$; $Y=0$ a.s. if $\sigma=0$), $EY^{2k}\le2\,k!\,(2L^2\sigma^2)^k$. With
$(a+y)^{2k}\le2^{2k-1}(a^{2k}+y^{2k})$, $a^2,\sigma^2\le1$ and $L\ge1$: $EX^4\le128L^4$, and
$EX^{2k}/k!\le\frac32(8L^2)^k$ for $k\ge2$. Lower tail: $Ee^{-\mu X^2}\le1-\mu+64\mu^2L^4\le e^{-\mu+64\mu^2L^4}$; Chernoff with
$\mu=1/(640L^4)$ gives $P(n^{-1}\sum X_i^2\le\tfrac45)\le e^{-n/(6400L^4)}$. Upper tail: for $0\le\lambda\le1/(16L^2)$,
$Ee^{\lambda X^2}\le1+\lambda+\frac32\frac{(8\lambda L^2)^2}{1-8\lambda L^2}\le e^{\lambda+192\lambda^2L^4}$; Chernoff with
$\lambda=1/(384L^4)$ gives $P(n^{-1}\sum X_i^2\ge2)\le e^{-n/(768L^4)}$. So
$P(\xi_0^\top B\xi_0\notin[\tfrac45,2])\le2e^{-n/(6400L^4)}$.

*Net.* Let $\mathcal N_T$ be a maximal set of unit vectors of $R$ at pairwise distance $>\frac1{10}$. The balls of radius
$\frac1{20}$ around its points are disjoint and lie in the ball of radius $\frac{21}{20}$ of $R$, so
$|\mathcal N_T|\le21^r\le21^{1+q'}$, and every unit $\xi\in R$ is within $\frac1{10}$ of $\mathcal N_T$. Suppose
$\xi_0^\top B\xi_0\in[\frac45,2]$ for all $\xi_0\in\mathcal N_T$. With the seminorm $\|\xi\|_B:=(\xi^\top B\xi)^{1/2}$ and
$\beta:=\sup\{\|\xi\|_B:\xi\in R,\|\xi\|=1\}$: $\beta\le\sqrt2+\beta/10$, so $\beta\le\sqrt2/0.9$; and
$\|\xi\|_B\ge\sqrt{4/5}-\beta/10\ge0.8944-0.1572>0.737$, so $\xi^\top B\xi\ge0.543\ge\frac12$.

*Union bound.* The number of pairs $(T,\xi_0)$ is at most $\binom p{q'}21^{1+q'}\le(ep/q')^{q'}21^{1+q'}$. Put
$\Lambda:=q'\log(ep/q')\ge q'\ge1$. The logarithm of the count is at most $(1+2\log21)\Lambda$. Hence
$P(\mathcal E_2(q)^c)\le\exp\{\log2+(1+2\log21)\Lambda-n/(6400L^4)\}\le\exp\{(\log2+1+2\log21)c_2n/L^4-n/(6400L^4)\}\le e^{-c_2n/L^4}$,
because $(\log2+2+2\log21)\,c_2<8.79\times10^{-5}\le1/6400$. ∎

**Lemma B.4 (bounded signal-to-noise ratio and the floor on $S_0$).** Assume $s_0\ge1$,
$\lambda_{\min}\{\operatorname{Corr}(x_{S_0})\}\ge\varphi^2$ (A7′(a) at $J=\emptyset$) and A6. Then
$\sum_{j\in S_0}b_j^2\le\bar\kappa/\varphi^2$, hence $b_j\le\sqrt{\bar\kappa}/\varphi$ for every $j$.

*Proof.* With $w:=(\beta^*_j\operatorname{sd}(x_j))_{j\in S_0}$:
$\operatorname{Var}(x^\top\beta^*)=w^\top\operatorname{Corr}(x_{S_0})w\ge\varphi^2\|w\|^2=\varphi^2\sigma_*^2\sum_{j\in S_0}b_j^2$, and the left side
is at most $\bar\kappa\sigma_*^2$ by A6. ∎

**Lemma B.5 (the design event and the floors).** Consider the unit-noise problem ($\alpha^*=0$, $\sigma_*=1$, so
$b_j=|\beta^*_j|\operatorname{sd}(x_j)$) under A2 with $1\le s_0\le s$, A3, A6 and A7′(a). Put
$$q_n:=\min\{p,\lceil C_q\log n\rceil\},\qquad\mathcal A_n:=\mathcal E_1\cap\mathcal E_2(q_n),\qquad M_E:=\frac{2s^2\bar\kappa}{\varphi^2},\quad\varphi_0:=\frac\varphi2,\quad g_0:=\frac{c_\psi}8,\quad c:=\frac{C_\beta^2}{16},$$
and let $n_B(s,A,L)$ be the least integer $\ge3$ with $(C_q\sqrt n+1)(1+A\log n)\le c_2n/L^4$ for all $n\ge n_B$. Fix
$n\ge\max\{3,2s,n_B\}$ at which A4 and A5 hold on every set of at most $q_n$ predictors; this is the case for every
$n\ge\max\{3,2s,n_B,n_{C_q+1}\}$, because $\lceil C_q\log n\rceil\le(C_q+1)\log n$ for $n\ge3$. On $\{p_{\rm ret}=p\}$ write
$\theta^*:=D_x\beta^*$, $\mu:=CX^r\beta^*=X\theta^*$. Then:
- (o) $P(\mathcal A_n^c)\le4p\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$.

On $\mathcal A_n$:
- (i) $p_{\rm ret}=p\ge2$, $\operatorname{supp}\theta^*=S_0$, and $s_0\le K$.
- (ii) (E) $\|\mu\|^2\le nM_E$.
- (iii) (F$_\lambda$) $\lambda_{\min}(G_{S_0\cup J})\ge(n-1)\varphi_0^2$ for every $J\subseteq[p]\setminus S_0$ with $|J|\le j_0$
  ($J=\emptyset$ included), where $j_0=\lceil(2A+1)s_0\rceil+1$; and $0<\varphi_0\le\frac12$.
- (iv) (F$_w$) $\lambda_{\min}(G_{S_0\cup J})\ge g_0$ for every $J\subseteq[p]\setminus S_0$ with $|J|\le m^\sharp_n$, where
  $m^\sharp_n$ is the cutoff of Lemma A.5(d) for $(n,p,s_0)$.
- (v) $\theta^{*2}_j\ge b_j^2/2$ for every $j$.
- (vi) If $C_\beta>C_{\rm sel}(s,A)$, then $c>c_0(s,A)\ge\max\{4C_*(s_0,A),32[s_0(A+1)+2]\}$, and
  $J_n\subseteq J^{\rm samp}_n(c):=\{j\in S_0:\theta^{*2}_j\ge c\log n/(n\varphi_0^2)\}$. If A7′(b) holds at this $n$ with this
  $C_\beta$, then $J_n=S_0=J^{\rm samp}_n(c)$, that is, **BM($c$)**: $\min_{j\in S_0}\theta^{*2}_j\ge c\log n/(n\varphi_0^2)$.
- (vii) $\mathcal A_n\in\sigma(X^r)$; on $\{p_{\rm ret}=p\}$, $(X,\theta^*)$ and $J^{\rm samp}_n(c)$ are Borel functions of $X^r$;
  $J_n$ is deterministic.

*Proof.* (o) $q_n\le C_q\log n+1\le C_q\sqrt n+1$ and $\log(ep/q_n)\le1+A\log n$ (A3), so
$q_n\log(ep/q_n)\le c_2n/L^4$ for $n\ge n_B$. Lemmas B.2 and B.3 (with $q=q_n=q'$), $c_2\le c_1$ and $p\le n^A$ give the
bound.

(i) Lemma B.2 gives $p_{\rm ret}=p$ ($\ge2$ by A3) and $\operatorname{supp}\theta^*=S_0$. $s_0\le p$, and
$s_0\le s\le\lfloor n/2\rfloor$ since $n\ge2s$.

(v) On $\mathcal E_1$, $\theta^{*2}_j=\hat s_j^2\beta^{*2}_j\ge\tfrac12\operatorname{Var}(x_j)\beta^{*2}_j=b_j^2/2$.

(ii) $\mu=\sum_{j\in S_0}\theta^*_jx_j$ with $\|x_j\|=\sqrt{n-1}$ and $|\theta^*_j|=\hat s_j|\beta^*_j|\le\sqrt2\,b_j$ on
$\mathcal E_1$. By the triangle inequality, Lemma B.4 and $|S_0|\le s$:
$\|\mu\|\le\sqrt{2(n-1)}\sum_{j\in S_0}b_j\le\sqrt{2(n-1)}\,s\sqrt{\bar\kappa}/\varphi$, so $\|\mu\|^2\le nM_E$.

*An identity.* $Cx^r_j=\operatorname{sd}(x_j)\,C\zeta_{\cdot j}$, so $x_j=(\operatorname{sd}(x_j)/\hat s_j)\,C\zeta_{\cdot j}$. For
$T\subseteq[p]$ and $u\in\mathbb R^T$ put $\tilde u_j:=u_j\operatorname{sd}(x_j)/\hat s_j$ (padded by zeros). Then
$u^\top G_Tu=\|X_Tu\|^2=\sum_i(\tilde u^\top\zeta_i-\overline{\tilde u^\top\zeta})^2=\min_a\sum_i(a+\tilde u^\top\zeta_i)^2$. If
$|T|\le q_n$, then on $\mathcal E_2(q_n)$ this is at least $\frac n2\tilde u^\top\Gamma_T\tilde u$, and on $\mathcal E_1$,
$\|\tilde u\|^2\ge\frac12\|u\|^2$. So, on $\mathcal A_n$, for every $T$ with $1\le|T|\le q_n$:
$$u^\top G_Tu\ \ge\ \tfrac n4\,\lambda_{\min}(\Gamma_T)\,\|u\|^2 .\tag{B.1}$$

(iii) Let $|J|\le j_0$, $T=S_0\cup J$. $|T|\le p$ and
$|T|\le s_0+j_0\le(2A+2)s_0+2\le(2A+2)s+2$. For $n\ge3$,
$C_q\log n\ge2(sA+2s+4)\frac{\log3}{\log2}\ge3.16(sA+2s+4)\ge2sA+2s+2$. So $|T|\le q_n$. By A7′(a),
$\lambda_{\min}(\Gamma_T)\ge\varphi^2$, and (B.1) gives $\lambda_{\min}(G_T)\ge\frac n4\varphi^2\ge(n-1)\varphi_0^2$. $\varphi\in(0,1]$ gives
$0<\varphi_0\le\frac12$.

(iv) Let $|J|\le m^\sharp_n$, $T=S_0\cup J$. By Lemma A.5(d), $\log\binom p{s_0}\le s_0A\log n$ (A3) and $s_0\le s$:
$s_0+m^\sharp_n\le2s_0+1+\frac{s_0A+(s_0+2)/2}{\log2}\log n\le2s+1+\frac{sA+s/2+1}{\log2}\log n$. Since
$C_q\log n=\frac{2sA+4s+8}{\log2}\log n$ and $\log n/\log2\ge1$, the difference
$C_q\log n-\big(2s+1+\frac{sA+s/2+1}{\log2}\log n\big)=\frac{sA+\frac72s+7}{\log2}\log n-(2s+1)$ is positive. So
$|T|\le\min\{p,s_0+m^\sharp_n\}\le q_n$. By A5 at this $n$, $\lambda_{\min}(\Gamma_T)\ge c_\psi/n$, and (B.1) gives
$\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0$. (Only the size clipped at $p$ is used: $s_0+m^\sharp_n\le q_n$ can fail when
$q_n=p$.)

(vi) $C_\beta>4\sqrt{c_0(s,A)}$ is $c>c_0(s,A)$, and $c_0(s,A)$ is a maximum over $1\le k\le s$ that includes $k=s_0$.
Let $j\in J_n$, so $\varphi^2b_j^2\ge C_\beta^2\log(p\sqrt n)/n$. By (v), $\varphi_0^2=\varphi^2/4$ and
$\log(p\sqrt n)\ge\frac12\log n$:
$\theta^{*2}_j\,\frac{n\varphi_0^2}{\log n}\ge\frac{b_j^2}2\cdot\frac{\varphi^2}4\cdot\frac n{\log n}\ge\frac{C_\beta^2}8\cdot\frac{\log(p\sqrt n)}{\log n}\ge\frac{C_\beta^2}{16}=c$.
Under A7′(b) at $n$, every $j\in S_0$ is in $J_n$.

(vii) $\mathcal E_1$ is given by finitely many continuous functions of $X^r$; $\mathcal E_2(q_n)$ is measurable (Lemma B.3).
On $\{p_{\rm ret}=p\}$, $X=CX^rD_x^{-1}$ and $\theta^*=D_x\beta^*$ are continuous in $X^r$, and membership of $j$ in
$J^{\rm samp}_n(c)$ is a Borel condition on $\theta^*$. $J_n$ depends on the law and on $(n,p)$ only. ∎

The constants $(M_E,\varphi_0,g_0,c)$ depend only on $(s,\bar\kappa,\varphi,c_\psi,C_\beta)$. A4's sub-Gaussian clause enters (o)
only; items (i)–(vii) are deterministic on $\mathcal A_n$.

### Part C. The fixed-design core

**Setting of Part C.** Fix an integer $s_0\ge1$, $A\ge1$, $M\ge0$, $\varphi_0\in(0,1]$, $g_0>0$ and
$$c>L_*:=\max\{4C_*,\ 32[s_0(A+1)+2]\},\qquad C_*:=C_*(s_0,A)=2s_0+3\big[Aj_0+s_0+\log(j_0+1)+1\big],\quad j_0:=\lceil(2A+1)s_0\rceil+1 .$$
For $n\ge3$ and $2\le p\le n^A$, the **class** $\mathcal X_n(p)$ is the set of pairs $(X,\theta^*)$ with $X\in\mathbb R^{n\times p}$
centred, $\|x_j\|^2=N=n-1$ for all $j$, $\theta^*\in\mathbb R^p$, $S_0:=\operatorname{supp}\theta^*$ of size $s_0\le K=\min(p,\lfloor n/2\rfloor)$,
and, with $\mu:=X\theta^*$, $G_T:=X_T^\top X_T$ and $m^\sharp_n$ the cutoff of Lemma A.5(d):
- (E) $\|\mu\|^2\le nM$;
- (F$_\lambda$) $\lambda_{\min}(G_{S_0\cup J})\ge N\varphi_0^2$ for every $J\subseteq[p]\setminus S_0$ with $|J|\le j_0$ ($J=\emptyset$ included);
- (F$_w$) $\lambda_{\min}(G_{S_0\cup J})\ge g_0$ for every $J\subseteq[p]\setminus S_0$ with $|J|\le m^\sharp_n$.

$\mathcal X^{\rm BM}_n(p)$ adds **BM($c$)**: $\min_{j\in S_0}\theta^{*2}_j\ge c\log n/(n\varphi_0^2)$. For $(X,\theta^*)$ in the class and
$e\in\mathbb R^n$, the data are $(X,\ y^r:=X\theta^*+e)$, and $\pi=\pi_{X,\theta^*,e}$ is the posterior of Lemma A.2 for these
data (the standardised design of $X$ is $X$; all $p$ columns are retained). It is defined when $Cy^r\ne0$. The noise is
$e\sim N_n(0,I_n)$; $P_e$, $E_e$ refer to it. $\{Cy^r=0\}$ is $P_e$-null, because $Ce$ has a non-degenerate Gaussian
law on $\mathbf 1^\perp$. Put
$$J^{\rm samp}:=\{j\in S_0:\theta^{*2}_j\ge c\log n/(n\varphi_0^2)\},\qquad Z^{\rm(iv)}:=\pi(S\not\supseteq J^{\rm samp}),\qquad Z^{\rm(i)}:=1-\pi(S_0),$$
both set to 1 on $\{Cy^r=0\}$. They are Borel functions of $(X,\theta^*,e)$: finite sums and ratios of continuous
functions on $\{Cy^r\ne0\}$, with $S_0$ and $J^{\rm samp}$ given by finitely many Borel conditions on $\theta^*$.

**Theorem FD.** There are $C_{\rm FD}$ and $n_{\rm FD}$, depending only on $(s_0,A,M,\varphi_0,g_0,c)$, such that for every
$n\ge n_{\rm FD}$ and every $p$ with $2\le p\le n^A$:
$$\sup_{(X,\theta^*)\in\mathcal X_n(p)}E_e\,Z^{\rm(iv)}\le C_{\rm FD}\,r_n,\qquad\sup_{(X,\theta^*)\in\mathcal X^{\rm BM}_n(p)}E_e\,Z^{\rm(i)}\le C_{\rm FD}\,r_n .$$

The rest of Part C proves it. Fix $n$, $p$ and $(X,\theta^*)\in\mathcal X_n(p)$. "For $n\ge n_0$" means: for all $n$ beyond a
threshold that depends only on $(s_0,A,M,\varphi_0,g_0,c)$; $n_0$ is enlarged finitely many times and $n_0\ge16$.

**Contrast coordinates.** Let $U\in\mathbb R^{n\times N}$ be a fixed matrix with $U^\top U=I_N$, $UU^\top=C$; then $U^\top\mathbf 1=0$
and $U^\top C=U^\top$. Put $X_c:=U^\top X$, $y_c:=U^\top y^r$, $e_c:=U^\top e\sim N_N(0,I_N)$, $\mu_c:=X_c\theta^*$. Since $CX=X$:
$X_{c,S}^\top X_{c,S}=G_S$, $y_c=\mu_c+e_c$, $\|\mu_c\|=\|\mu\|$, $\|y_c\|^2=Ns_y^2$, and $\mu_c\in\operatorname{col}(X_{c,S_0})$. For
$S\subseteq[p]$ let $P_S$ be the orthogonal projection of $\mathbb R^N$ onto $\operatorname{col}(X_{c,S})$ ($P_\emptyset=0$),
$\mathsf M_S:=nX_{c,S}H_S^{-1}X_{c,S}^\top$, $t_S:=y_c^\top\mathsf M_Sy_c$, $Q^c_S:=\|y_c\|^2-t_S$, and $b:=b_0s_y^2$. Then
$X_{c,S}^\top y_c=s_yX_S^\top\tilde y$, so $Q^c_S=s_y^2Q_S$, and Lemma A.4 applies with $\mathsf A=X_{c,S}$, $Y=y_c$. Since
$2b_0+Q_S=s_y^{-2}(2b+Q^c_S)$, Lemma A.2 gives, for all $S,T\subseteq[p]$ (inside $\Omega$ or not),
$$\ell(S):=w(|S|)D_S^{-1/2}(2b+Q^c_S)^{-\nu},\qquad\frac{\ell(S)}{\ell(T)}=\frac{w(|S|)}{w(|T|)}\Big(\frac{D_T}{D_S}\Big)^{1/2}\Big(\frac{2b+Q^c_T}{2b+Q^c_S}\Big)^\nu,\qquad\pi(S)=\frac{\ell(S)}{\sum_\Omega\ell}\le\frac{\ell(S)}{\ell(S_0)}\ \ (S\in\Omega).\tag{C.1}$$
For a model $S$: $J(S):=S_0\setminus S$, $J'(S):=S\setminus S_0$, $S':=S\cup S_0$. $S$ is a **superset** if
$J(S)=\emptyset\ne J'(S)$ and **underfitting** if $J(S)\ne\emptyset$. Put $\eta_n:=\frac1{(n+1)N\varphi_0^2}$,
$C_A:=8+3A$, $\tau_j:=C_Aj\log n$.

**Lemma C.1 (chi-square facts).** Let $\chi^2_d$ be chi-square with $d\ge1$ degrees of freedom.
(a) For $x>0$: $P(\chi^2_d\ge d+2\sqrt{dx}+2x)\le e^{-x}$, $P(\chi^2_d\le d-2\sqrt{dx})\le e^{-x}$, and
$d+2\sqrt{dx}+2x\le2d+3x$; if $d\le d'$ then $P(\chi^2_d\ge t)\le P(\chi^2_{d'}\ge t)$.
(b) For $\tau>0$: $E[e^{\chi^2_d/2}\mathbf 1\{\chi^2_d\le\tau\}]=\frac{(\tau/2)^{d/2}}{\Gamma(d/2+1)}\le(e\tau/d)^{d/2}$.

*Proof.* (a) For $0<\lambda<\frac12$, $\log Ee^{\lambda(\chi^2_d-d)}=d(-\lambda-\frac12\log(1-2\lambda))\le d\lambda^2/(1-2\lambda)$, since
$-\log(1-u)-u\le\frac{u^2}{2(1-u)}$. With $a=\sqrt d$, $s=\sqrt x$, $t=2as+2s^2$, $\lambda=s/(a+2s)$: $d\lambda^2/(1-2\lambda)=as^2/(a+2s)$
and $\lambda t=2s^2(a+s)/(a+2s)$, so Chernoff's bound gives $P(\chi^2_d-d\ge t)\le e^{-s^2}$. Lower tail:
$\log Ee^{-\lambda(\chi^2_d-d)}=d(\lambda-\frac12\log(1+2\lambda))\le d\lambda^2$, so $P(d-\chi^2_d\ge t)\le e^{-t^2/(4d)}$; take
$t=2\sqrt{dx}$. $2\sqrt{dx}\le d+x$. $\chi^2_{d'}$ is $\chi^2_d$ plus an independent nonnegative variable. (b) The density is
$x^{d/2-1}e^{-x/2}/(2^{d/2}\Gamma(d/2))$, so the truncated moment is $\tau^{d/2}/(2^{d/2}\frac d2\Gamma(\frac d2))$; and
$\Gamma(z+1)\ge\int_z^\infty t^ze^{-t}dt\ge z^ze^{-z}$. ∎

**Lemma C.2 (size tail in expectation).** Assume (E), $\lambda_{\min}(G_{S_0})\ge N\varphi_0^2$, $s_0\le K$ and $n\ge16$. Put
$b_-:=b_0/2$, $b_+:=b_0(2(1+M)+1)$, $\kappa:=(b_+/b_-)^{0.51}$, $\bar\rho:=M+M/(2\varphi_0^2)$,
$c'_{\rm IG}:=\min_{v\in[1/2,2]}\mathrm{IG}(v;0.51,b_+)>0$, $c_{\rm den}:=c'_{\rm IG}e^{-3-\bar\rho}$. Then for every integer $m$,
$$E_e\,\pi(|S|>m)\le\frac{\kappa^2}{c_{\rm den}}R_m\sqrt{D_{S_0}}\sqrt n+\frac{8+24M}{n-1}+e^{-N/8},\qquad\text{so}\qquad
E_e\,\pi(|S|>m^\sharp_n)\le C_Tn^{-1/2},$$
with $C_T:=2^{s_0/2}\kappa^2/c_{\rm den}+12+36M+8$, which depends only on $(s_0,M,\varphi_0)$.

*Proof.* *Contrast marginals.* For $b'>0$ and $S\in\Omega$ put, for $x\in\mathbb R^N$,
$m^c_{b'}(S)(x):=\iint N_N(x;X_{c,S}\theta,vI)\,N(\theta;0,nv(G_S+I)^{-1})\,\mathrm{IG}(v;0.51,b')\,d\theta\,dv$. It is a probability density
in $x$ (Tonelli: a joint density under a proper prior). By Lemma A.1,
$$m^c_{b'}(S)(x)=\int_0^\infty(2\pi v)^{-N/2}D_S^{-1/2}e^{-Q^c_S(x)/(2v)}\,\mathrm{IG}(v;0.51,b')\,dv=(2\pi)^{-N/2}\frac{b'^{0.51}\Gamma(\nu)}{\Gamma(0.51)}D_S^{-1/2}\big(b'+Q^c_S(x)/2\big)^{-\nu},\tag{C.2}$$
because $0.51+N/2=\nu$. So $\ell(S)$ is a factor free of $S$ times $w(|S|)\,m^c_b(S)(y_c)$ at $b=b_0s_y^2$, and
$\pi(S)=\varpi(S)m^c_b(S)/\sum_\Omega\varpi m^c_b$ with $\varpi(S):=w(|S|)/\sum_\Omega w(|T|)$.
*Envelope.* For $0<b_1\le b'\le b_2$, $\mathrm{IG}(v;0.51,b')/\mathrm{IG}(v;0.51,b_1)=(b'/b_1)^{0.51}e^{-(b'-b_1)/v}\le(b_2/b_1)^{0.51}$, and
likewise $\mathrm{IG}(v;0.51,b')/\mathrm{IG}(v;0.51,b_2)\ge(b_1/b_2)^{0.51}$. So $\kappa^{-1}m^c_{b_+}\le m^c_{b'}\le\kappa\,m^c_{b_-}$
pointwise for $b'\in[b_-,b_+]$. Hence, on $\mathcal B_n:=\{b_-\le b_0s_y^2\le b_+\}$, for every $\mathcal E\subseteq\Omega$,
$$\pi(\mathcal E)\le\kappa^2\frac{\sum_{S\in\mathcal E}\varpi(S)m^c_{b_-}(S)(y_c)}{\varpi(S_0)\,m^c_{b_+}(S_0)(y_c)}.\tag{C.3}$$
*Scale event.* $(n-1)s_y^2=\|\mu\|^2+2\mu^\top e+\|e_c\|^2$ (as $C\mu=\mu$), and $E':=\|e_c\|^2\sim\chi^2_N$. With
$\Delta:=s_y^2-(1+\|\mu\|^2/N)=(E'/N-1)+2\mu^\top e/N$: $E\Delta=0$, the cross moment vanishes ($e\mapsto-e$), and
$E\Delta^2=\frac2N+\frac{4\|\mu\|^2}{N^2}\le\frac{2+6M}{N}$ (by (E), $n/N\le\frac32$). $\mathcal B_n^c\subseteq\{|\Delta|>\frac12\}$:
if $s_y^2<\frac12$ then $\Delta<-\frac12$; if $s_y^2>2(1+M)+1$ then $\Delta>\frac12$, as $\|\mu\|^2/N\le\frac32M$. By Chebyshev,
$P_e(\mathcal B_n^c)\le(8+24M)/(n-1)$.
*Numerator.* $y_c\sim N_N(\mu_c,I)$ has density $f_0>0$. Since $b_-$ does not depend on the data and $m^c_{b_-}(S)$ is a
density, $E_e[m^c_{b_-}(S)(y_c)/f_0(y_c)]=1$. So $\mathsf N_{\mathcal E}:=\sum_{S\in\mathcal E}\varpi(S)m^c_{b_-}(S)(y_c)/f_0(y_c)\ge0$ has
$E_e\mathsf N_{\mathcal E}=\varpi(\mathcal E)$.
*Denominator.* By Lemma A.1 with $\theta=\theta^*_{S_0}$: $Q^c_{S_0}\le\|y_c-\mu_c\|^2+\theta^{*\top}(G_{S_0}+I)\theta^*/n=E'+\rho$,
$\rho:=(\|\mu\|^2+\|\theta^*\|^2)/n$. And $\|\theta^*\|^2\le\|\mu\|^2/\lambda_{\min}(G_{S_0})\le nM/(N\varphi_0^2)\le\frac32M/\varphi_0^2$, so
$0\le\rho\le M+\frac{3M}{2n\varphi_0^2}\le\bar\rho$. By (C.2) and $f_0(y_c)=(2\pi)^{-N/2}e^{-E'/2}$,
$$\frac{m^c_{b_+}(S_0)(y_c)}{f_0(y_c)}=D_{S_0}^{-1/2}\int_0^\infty\exp\Big\{-\frac N2\log v+\frac{E'}2-\frac{Q^c_{S_0}}{2v}\Big\}\mathrm{IG}(v;0.51,b_+)\,dv .$$
The exponent is at least $F(v)-\rho/(2v)$, $F(v):=-\frac N2\log v+\frac{E'}2(1-\frac1v)$. $F(1)=0$, $F'(1)=(E'-N)/2$,
$F''(v)=\frac N{2v^2}-\frac{E'}{v^3}$. Let $I:=[1,1+n^{-1/2}]$ if $E'\ge N$ and $I:=[1-n^{-1/2},1]$ otherwise; $I\subseteq[\frac34,\frac54]$ as
$n\ge16$. On $\{E'\le2N\}$ and $v\in I$: $|F''(v)|\le\frac N{2(3/4)^2}+\frac{2N}{(3/4)^3}\le6N$ and $F'(1)(v-1)\ge0$, so by Taylor's
formula $F(v)\ge-3N(v-1)^2\ge-3$; also $\rho/(2v)\le\bar\rho$. Restricting the integral to $I$ (length $n^{-1/2}$, inside
$[\frac12,2]$): on $\{E'\le2N\}$,
$$m^c_{b_+}(S_0)(y_c)/f_0(y_c)\ \ge\ c_{\rm den}\,D_{S_0}^{-1/2}\,n^{-1/2}.\tag{C.4}$$
*Assembly.* Let $\mathcal E_m:=\{S\in\Omega:|S|>m\}$; if $R_m=0$ it is empty. On $\mathcal B_n\cap\{E'\le2N\}$, by (C.3) and (C.4),
$\pi(\mathcal E_m)\le\frac{\kappa^2}{c_{\rm den}}\sqrt{D_{S_0}}\sqrt n\,\mathsf N_{\mathcal E_m}/\varpi(S_0)$, whose expectation is
$\frac{\kappa^2}{c_{\rm den}}\sqrt{D_{S_0}}\sqrt n\,R_m$ (the weights' normalisation cancels in $\varpi(\mathcal E_m)/\varpi(S_0)=R_m$).
Off this event use $\pi\le1$: $P_e(\mathcal B_n^c)\le(8+24M)/(n-1)$ and $P_e(E'>2N)\le e^{-N/8}$ (Lemma C.1(a) with $x=N/8$:
$N+2N/\sqrt8+N/4\le2N$). At $m=m^\sharp_n$: $R_m\le n^{-(s_0+2)/2}$ and $D_{S_0}\le(n+1)^{s_0}$ (Lemma A.4(e)), so the first
term is at most $\frac{\kappa^2}{c_{\rm den}}(1+\frac1n)^{s_0/2}n^{-1/2}$; and $\frac1{n-1}\le\frac{3}{2\sqrt n}$, $e^{-N/8}\le\frac8{N}\le\frac8{\sqrt n}$. ∎

**The good event.** For $J\subseteq[p]\setminus S_0$ with $1\le|J|\le m^\sharp_n$ put
$\chi^2_J:=\|(P_{S_0\cup J}-P_{S_0})e_c\|^2$. By (F$_w$), $X_{c,S_0\cup J}$ has full column rank, so $P_{S_0\cup J}-P_{S_0}$ is an
orthogonal projection of rank $|J|$ and $\chi^2_J\sim\chi^2_{|J|}$ exactly. For an underfitting $S$ put
$N_S:=\|(P_{S'}-P_S)e_c\|^2$ and $V_S:=\|(P_{S'}-P_S)y_c\|^2$; $P_{S'}-P_S$ is an orthogonal projection of rank at most
$|J(S)|\le s_0$. Let $\mathcal G_n$ be the intersection of:
- (G1) $\big|\|e_c\|^2-N\big|\le3\sqrt{N\log n}$;
- (G2) $\|P_Te_c\|^2\le C_A(m^\sharp_n+s_0)\log n$ for every $T\subseteq[p]$ with $1\le|T|\le m^\sharp_n+s_0$;
- (G3) $\chi^2_J\le\tau_{|J|}$ for every $J\subseteq[p]\setminus S_0$ with $1\le|J|\le m^\sharp_n$;
- (G4) $N_S\le C_*\log n$ for every underfitting $S$ with $|S|\le m^\sharp_n$ and $|J'(S)|\le j_0$.

**Lemma C.3.** $P_e(\mathcal G_n^c)\le5/n$ for $n\ge n_0$.

*Proof.* (G1) Lemma C.1(a) with $d=N$, $x=\log n$: outside probability $2/n$,
$N-2\sqrt{N\log n}\le\|e_c\|^2\le N+2\sqrt{N\log n}+2\log n$, and $2\log n\le\sqrt{N\log n}$ once $N\ge4\log n$. (G2) For
$|T|=k$, $\|P_Te_c\|^2$ is chi-square with at most $k$ degrees of freedom, and there are at most $p^k$ such $T$. With
$x_k:=k(\log p+1)+\log n$, the union bound gives exceptional probability $\le\sum_kp^ke^{-x_k}=\sum_ke^{-k}/n\le1/n$; off it,
$\|P_Te_c\|^2\le2k+3x_k\le(5+3A+3)k\log n=C_Ak\log n$ (using $\log p\le A\log n$, $\log n\ge1$). (G3) The same computation
for the at most $p^j$ variables $\chi^2_J$, $|J|=j$: probability $\le1/n$, threshold $C_Aj\log n=\tau_j$. (G4) An underfitting
$S$ with $|J'(S)|\le j_0$ is determined by $J'(S)$ (at most $(j_0+1)p^{j_0}$ choices) and $J(S)$ (fewer than $2^{s_0}$
choices). With $x:=j_0\log p+s_0\log2+\log(j_0+1)+\log n$, the union bound gives probability $\le1/n$, and off it
$N_S\le2s_0+3x\le\big(2s_0+3[Aj_0+s_0+\log(j_0+1)+1]\big)\log n=C_*\log n$. ∎

(G4) is where $C_*$ comes from: it is the chi-square bound for the at most $(j_0+1)p^{j_0}2^{s_0}$ rivals of that kind.

Define the deterministic sequences
$$\delta_n:=3\sqrt{\frac{\log n}N}+\frac{C_A(m^\sharp_n+s_0)\log n}N,\qquad\delta''_n:=3\sqrt{\frac{\log n}N}+\frac{(12b_0+8)(M+1)}N,\qquad\rho_n:=\frac{8(M+1)}{N\varphi_0^2}.$$
By Lemma A.5(d) and $p\le n^A$, $m^\sharp_n+s_0\le C_m\log n$ with $C_m:=2s_0+1+\frac{s_0A+(s_0+2)/2}{\log2}$. So
$\delta_n\log n$, $\delta''_n$ and $\rho_n$ are bounded by sequences that tend to 0 and depend only on $(s_0,A,M,\varphi_0)$
and $n$; thresholds such as "$\delta_n\le\frac12$", "$\rho_n\le1$" are put in $n_0$.

**Lemma C.4 (on $\mathcal G_n$).** For $n\ge n_0$, on $\mathcal G_n$:
- (a) $\|y_c\|^2\le4n(M+1)$ and $0<b\le6b_0(M+1)$ (when $Cy^r\ne0$).
- (b) $\delta_n\le\frac12$, and $Q^c_S\ge N(1-\delta_n)$ for every $S\supseteq S_0$ with $|S|\le m^\sharp_n+s_0$.
- (c) For every underfitting $S$ with $|S|\le m^\sharp_n$ and $|J'(S)|\le j_0$: $2b+Q^c_S\le E_n+V_S$, where
  $E_n:=2b+\|e_c\|^2+\frac2{n+1}\|y_c\|^2$ satisfies $N(1-\delta_n)\le E_n\le N(1+\delta''_n)$.
- (d) If $B\ge N(1-\delta_n)$, then $\nu\frac n{n+1}\frac{\eta_n\|y_c\|^2}B\le\rho_n$.

*Proof.* (a) $\|y_c\|^2\le2\|\mu_c\|^2+2\|e_c\|^2\le2nM+2N(1+3\sqrt{\log n/N})\le4n(M+1)$ once $3\sqrt{\log n/N}\le1$, by (E) and
(G1); $b=b_0\|y_c\|^2/N\le6b_0(M+1)$. (b) By Lemma A.4(b), $Q^c_S\ge y_c^\top(I-P_S)y_c=\|e_c\|^2-\|P_Se_c\|^2$, as
$(I-P_S)\mu_c=0$ for $S\supseteq S_0$; use (G1), (G2). (c) $S'=S_0\cup J'(S)$, so (F$_\lambda$) gives
$\lambda_{\min}(G_{S'})\ge N\varphi_0^2$, and by interlacing $\lambda_{\min}(G_S)\ge N\varphi_0^2$ if $S\ne\emptyset$. By Lemma A.4(c),
$I-\mathsf M_S\preceq(I-P_S)+\frac{1+n\eta_n}{n+1}P_S\preceq(I-P_S)+\frac2{n+1}P_S$ once $N\varphi_0^2\ge1$ (trivially for
$S=\emptyset$). So $Q^c_S\le\|(I-P_S)y_c\|^2+\frac2{n+1}\|y_c\|^2$, and
$\|(I-P_S)y_c\|^2=\|(I-P_{S'})y_c\|^2+V_S=\|(I-P_{S'})e_c\|^2+V_S\le\|e_c\|^2+V_S$. Bounds on $E_n$:
$E_n\ge\|e_c\|^2\ge N(1-\delta_n)$ by (G1); by (a) and (G1),
$E_n\le12b_0(M+1)+N(1+3\sqrt{\log n/N})+8(M+1)=N(1+\delta''_n)$. (d) $\nu\le n$,
$\eta_n\|y_c\|^2\le4n(M+1)/((n+1)N\varphi_0^2)$, $B\ge N/2$, and $n^3\le(n+1)^2(n-1)$. ∎

**Lemma C.5 (one superset).** For $n\ge n_0$, on $\mathcal G_n$, for every $J\subseteq[p]\setminus S_0$ with
$1\le|J|=j\le m^\sharp_n$ and $S=S_0\cup J$ (inside $\Omega$ or not):
$$\frac{\ell(S)}{\ell(S_0)}\le\frac{w(s_0+j)}{w(s_0)}(n+1)^{-j/2}\Big(1+\frac1{g_0}\Big)^{j/2}\exp\Big\{\frac{\upsilon_n}2\chi^2_J+\rho_n\Big\},\qquad\upsilon_n:=\frac{1+(0.02n+1)/(n^2-1)}{1-\delta_n}\ge1 .$$
*Proof.* By (C.1), $\frac{\ell(S)}{\ell(S_0)}=\frac{w(s_0+j)}{w(s_0)}\big(\frac{D_{S_0}}{D_S}\big)^{1/2}\big(1+\frac{t_S-t_{S_0}}{2b+Q^c_S}\big)^\nu$.
*Determinant:* (F$_w$) and Lemma A.4(e) give $(D_{S_0}/D_S)^{1/2}\le(n+1)^{-j/2}(1+1/g_0)^{j/2}$. *Numerator:* by
Lemma A.4(b) for $S$ and Lemma A.4(c) for $S_0$ (with $g=N\varphi_0^2$, from (F$_\lambda$) at $J=\emptyset$),
$\mathsf M_S-\mathsf M_{S_0}\preceq\frac n{n+1}\big[(P_S-P_{S_0})+\eta_nP_{S_0}\big]$; and $(P_S-P_{S_0})y_c=(P_S-P_{S_0})e_c$ because both
projections fix $\mu_c$. So $0\le t_S-t_{S_0}\le\frac n{n+1}[\chi^2_J+\eta_n\|y_c\|^2]$ (the left inequality is Lemma A.4(d)).
*Denominator:* $2b+Q^c_S\ge N(1-\delta_n)$ (Lemma C.4(b)). With $\log(1+x)\le x$ and Lemma C.4(d),
$\nu\log\big(1+\frac{t_S-t_{S_0}}{2b+Q^c_S}\big)\le\frac{\nu n}{(n+1)N(1-\delta_n)}\chi^2_J+\rho_n$, and
$\frac{\nu n}{(n+1)N}=\frac12\big(1+\frac{0.02n+1}{n^2-1}\big)$. ∎

Put $\epsilon_n:=(\upsilon_n-1)C_A\log n/2$. Since $\upsilon_n-1\le2(\delta_n+\frac{0.02n+1}{n^2-1})$ and $\delta_n\log n\to0$
uniformly, $\epsilon_n$ is bounded by a sequence tending to 0 that depends only on $(s_0,A)$ and $n$.

**Lemma C.6 (superset sums).** For $j\ge1$ let $\Xi_j:=\sum_{J\subseteq[p]\setminus S_0,|J|=j}\ell(S_0\cup J)/\ell(S_0)$, and define
$$\Upsilon_n:=\sum_{j=1}^{m^\sharp_n}\sum_{|J|=j}\frac{w(s_0+j)}{w(s_0)}(n+1)^{-j/2}\Big(1+\frac1{g_0}\Big)^{j/2}e^{j\epsilon_n}e^{\chi^2_J/2}\mathbf 1\{\chi^2_J\le\tau_j\},\qquad q_n:=\Big[\frac{eC_A\log n}{4(n+1)}\Big(1+\frac1{g_0}\Big)e^{2\epsilon_n}\Big]^{1/2},$$
with $\Upsilon_n^{>j_1}$ the part with $j>j_1$, and $K_{s_0,j_1}:=\sum_{i\ge0}(j_1+2+i)^{s_0}2^{-i}$,
$c_q:=\sqrt{eC_A(1+1/g_0)}$. For $n\ge n_0$ and every integer $j_1\ge0$:
(a) on $\mathcal G_n$, $\sum_{j=j_1+1}^{m^\sharp_n}\Xi_j\le e^{\rho_n}\Upsilon_n^{>j_1}$;
(b) $q_n\le\min\{\frac12,c_qr_n\}$ and $E_e\Upsilon_n^{>j_1}\le2K_{s_0,j_1}q_n^{j_1+1}$.

*Proof.* (a) On $\mathcal G_n$, (G3) makes every indicator equal to 1, and for $\chi^2_J\le\tau_j$,
$e^{\upsilon_n\chi^2_J/2}\le e^{\chi^2_J/2}e^{(\upsilon_n-1)\tau_j/2}=e^{\chi^2_J/2}e^{j\epsilon_n}$. Insert into Lemma C.5 and sum.
(b) $q_n^2=c_q^2r_n^2\cdot\frac n{n+1}\cdot\frac{e^{2\epsilon_n}}4\le c_q^2r_n^2$ once $e^{2\epsilon_n}\le4$, and $q_n\le\frac12$ for
$n\ge n_0$. The weights are deterministic and each $\chi^2_J$ is exactly $\chi^2_j$, so by Lemma C.1(b) each term has
expectation at most its weight times $(e\tau_j/j)^{j/2}=(eC_A\log n)^{j/2}$. By Lemma A.5(c),
$E_e\Upsilon_n^{>j_1}\le\sum_{j>j_1}2(j+1)^{s_0}q_n^j=2q_n^{j_1+1}\sum_{i\ge0}(j_1+2+i)^{s_0}q_n^i\le2K_{s_0,j_1}q_n^{j_1+1}$. ∎

**Lemma C.7 ($S$ against $S'$).** Let $S$ be underfitting, $J=J(S)$.
(a) For every data set with $Cy^r\ne0$: $\ell(S)/\ell(S')\le(2p)^{|J|}(n+1)^{|J|/2}\le(2p)^{s_0}(n+1)^{s_0/2}$.
(b) For $n\ge n_0$, on $\mathcal G_n$, if $|S|\le m^\sharp_n$ and $|J'(S)|\le j_0$:
$$\frac{\ell(S)}{\ell(S')}\le(2p)^{|J|}(n+1)^{|J|/2}\exp\Big\{-\min\Big(\frac{V_S}8,\frac n5\Big)+\rho_n\Big\}.$$
*Proof.* By (C.1), $\frac{\ell(S)}{\ell(S')}=\frac{w(|S|)}{w(|S'|)}\big(\frac{D_{S'}}{D_S}\big)^{1/2}\big(\frac{2b+Q^c_{S'}}{2b+Q^c_S}\big)^\nu$. The
prior factor is $\le(2p)^{|J|}$ (Lemma A.5(a)); the determinant factor is $\le(n+1)^{|J|/2}$ (Lemma A.4(e)); the last
factor is $\le1$ (Lemma A.4(d)). This is (a). For (b), the last factor is $(1-x)^\nu\le e^{-\nu x}$ with
$x:=\frac{t_{S'}-t_S}{2b+Q^c_S}\in[0,1)$. By (F$_\lambda$), $\lambda_{\min}(G_{S'})\ge N\varphi_0^2$, so Lemma A.4(c) for $S'$ and
Lemma A.4(b) for $S$ give $\mathsf M_{S'}-\mathsf M_S\succeq\frac n{n+1}[(P_{S'}-P_S)-\eta_nP_{S'}]$, hence
$t_{S'}-t_S\ge\frac n{n+1}[V_S-\eta_n\|y_c\|^2]$. By Lemma C.4(c), $0<2b+Q^c_S\le E_n+V_S$. Therefore
$$\nu x\ \ge\ \nu\frac n{n+1}\frac{V_S-\eta_n\|y_c\|^2}{E_n+V_S}\ \ge\ \nu\frac n{n+1}\frac{V_S}{E_n+V_S}-\nu\frac n{n+1}\frac{\eta_n\|y_c\|^2}{E_n}\ \ge\ \nu\frac n{n+1}\frac{V_S}{E_n+V_S}-\rho_n .$$
(First step: if $V_S-\eta_n\|y_c\|^2\ge0$, enlarging the denominator decreases the quotient; otherwise the right side is
negative and $\nu x\ge0$. Third: Lemma C.4(c), (d) with $B=E_n$.) Finally $\frac V{E_n+V}\ge\min(\frac V{2E_n},\frac12)$; with
$\nu\ge n/2$ and $E_n\le2N$ (as $\delta''_n\le1$): $\nu\frac n{n+1}\frac{V_S}{2E_n}\ge\frac{n^2}{n^2-1}\frac{V_S}8\ge\frac{V_S}8$, and
$\nu\frac n{n+1}\cdot\frac12\ge\frac{n^2}{4(n+1)}\ge\frac n5$. ∎

**Lemma C.8 (signal).** Let $S$ be underfitting with $|S|\le m^\sharp_n$ and $|J'(S)|\le j_0$, and
$\Delta_S:=\|(I-P_S)\mu_c\|^2$.
(a) $\Delta_S\ge N\varphi_0^2\|\theta^*_{J(S)}\|^2$.
(b) For $n\ge n_0$, on $\mathcal G_n$: if $\Delta_S\ge L\log n$ for some $L\ge4C_*$, then
$\ell(S)/\ell(S')\le\exp\{s_0(A+1)\log n+\rho_n-\min(\frac{L\log n}{32},\frac n5)\}$.

*Proof.* (a) With $J=J(S)$: $\mu_c=X_{c,S_0\cap S}\theta^*_{S_0\cap S}+X_{c,J}\theta^*_J$ and $(I-P_S)X_{c,S_0\cap S}=0$, so
$\Delta_S=\min_\gamma\|X_{c,J}\theta^*_J-X_{c,S}\gamma\|^2$. Each such vector is $X_{c,S'}\vartheta$ with $\vartheta=(\theta^*_J,-\gamma)$, and
$\|X_{c,S'}\vartheta\|^2\ge\lambda_{\min}(G_{S'})\|\vartheta\|^2\ge N\varphi_0^2\|\theta^*_J\|^2$ by (F$_\lambda$). (b) $P_{S'}\mu_c=\mu_c$, so
$(P_{S'}-P_S)y_c=(I-P_S)\mu_c+(P_{S'}-P_S)e_c$ and $\sqrt{V_S}\ge\sqrt{\Delta_S}-\sqrt{N_S}$. By (G4),
$N_S\le C_*\log n\le\frac{C_*}L\Delta_S\le\frac14\Delta_S$, so $V_S\ge\frac14\Delta_S\ge\frac L4\log n$. Also $|J|\le s_0$,
$p\le n^A$ and $\log2+\frac12\log(n+1)\le\log n$ give $(2p)^{|J|}(n+1)^{|J|/2}\le e^{s_0(A+1)\log n}$. Apply Lemma C.7(b). ∎

**Lemma C.9 (assembling the underfitting mass).** Let $\mathcal U$ be a collection of underfitting models in $\Omega$ with
$|S|\le m^\sharp_n$, and $\kappa_n(\mathcal U):=\max\{\ell(S)/\ell(S'):S\in\mathcal U,\ |J'(S)|\le j_0\}$ ($\max\emptyset:=0$). For
$n\ge n_0$, on $\mathcal G_n$,
$$\pi(\mathcal U)\le\sum_{S\in\mathcal U}\frac{\ell(S)}{\ell(S_0)}\le2^{s_0}\kappa_n(\mathcal U)\big(1+e^{\rho_n}\Upsilon_n\big)+2^{s_0}(2p)^{s_0}(n+1)^{s_0/2}e^{\rho_n}\Upsilon_n^{>j_0},$$
and $E_e\big[(2p)^{s_0}(n+1)^{s_0/2}\Upsilon_n^{>j_0}\big]\le2K_{s_0,j_0}2^{3s_0/2}c_q^{j_0+1}(\log n)^{(j_0+1)/2}/n$.

*Proof.* Write $\frac{\ell(S)}{\ell(S_0)}=\frac{\ell(S)}{\ell(S')}\cdot\frac{\ell(S')}{\ell(S_0)}$. A given $S'=S_0\cup J'$ arises from at most
$2^{s_0}-1$ underfitting $S$, and $|J'|\le|S|\le m^\sharp_n$. For $|J'|\le j_0$ bound the first factor by $\kappa_n(\mathcal U)$;
the second, summed over the distinct $S'$, is 1 (for $J'=\emptyset$) plus terms of $\sum_{j\le m^\sharp_n}\Xi_j\le e^{\rho_n}\Upsilon_n$
(Lemma C.6(a)). For $|J'|>j_0$ bound the first factor by Lemma C.7(a), which needs no eigenvalue condition, and the sum
of the second by $e^{\rho_n}\Upsilon_n^{>j_0}$. For the expectation, Lemma C.6(b) gives
$E_e\Upsilon_n^{>j_0}\le2K_{s_0,j_0}(c_q^2\log n/n)^{(j_0+1)/2}$; $(2p)^{s_0}\le2^{s_0}n^{As_0}$; and
$\frac{j_0+1}2\ge s_0(A+\frac12)+1$ gives $n^{As_0}(n+1)^{s_0/2}n^{-(j_0+1)/2}\le2^{s_0/2}n^{-1}$. ∎

This is where $j_0$ comes from: the $n^{As_0}(n+1)^{s_0/2}$ rivals of a given $S'$ are paid by $n^{-(j_0+1)/2}$.

**Proof of Theorem FD.** Let $n\ge n_0$, where $n_0$ also satisfies $n_0\ge c/(c-L_*)$ and
$n/5\ge(s_0(A+1)+2)\log n$ for $n\ge n_0$. All bounds are for $Cy^r\ne0$; the null event does not affect expectations.

*The signal.* Let $j\in J^{\rm samp}$ and let $S$ be underfitting with $j\notin S$, $|S|\le m^\sharp_n$, $|J'(S)|\le j_0$. By
Lemma C.8(a), $\Delta_S\ge N\varphi_0^2\theta^{*2}_j\ge(1-\frac1n)c\log n\ge L_*\log n$. Since $L_*\ge4C_*$ and
$L_*/32\ge s_0(A+1)+2$, Lemma C.8(b) gives, on $\mathcal G_n$,
$$\ell(S)/\ell(S')\le\exp\{s_0(A+1)\log n+\rho_n-(s_0(A+1)+2)\log n\}=e^{\rho_n}n^{-2}.\tag{C.5}$$
The two parts of $L_*$ are used here: $4C_*$ makes the lost signal beat the noise (G4), and $32[s_0(A+1)+2]$ makes it
beat the prior and determinant cost $(2p)^{s_0}(n+1)^{s_0/2}$ with $n^{-2}$ to spare.

*Bound for $Z^{\rm(iv)}$.* If $J^{\rm samp}=\emptyset$ then $Z^{\rm(iv)}=0$. Otherwise, for $j\in J^{\rm samp}$ let
$\mathcal U_j:=\{S\in\Omega:|S|\le m^\sharp_n,\ j\notin S\}$; its members are underfitting, and
$\{S\in\Omega:S\not\supseteq J^{\rm samp}\}\subseteq\{|S|>m^\sharp_n\}\cup\bigcup_{j\in J^{\rm samp}}\mathcal U_j$. By (C.5),
$\kappa_n(\mathcal U_j)\le e^{\rho_n}n^{-2}$ on $\mathcal G_n$. So, by Lemma C.9, $\rho_n\le1$, $|J^{\rm samp}|\le s_0$ and $Z^{\rm(iv)}\le1$,
$$Z^{\rm(iv)}\le\pi(|S|>m^\sharp_n)+\mathbf 1_{\mathcal G_n^c}+s_0\Big[2^{s_0}e\,n^{-2}(1+e\Upsilon_n)+2^{s_0}e\,(2p)^{s_0}(n+1)^{s_0/2}\Upsilon_n^{>j_0}\Big].$$
Take expectations: Lemma C.2, Lemma C.3, Lemma C.6(b) with $j_1=0$ ($E_e\Upsilon_n\le2K_{s_0,0}c_qr_n$) and Lemma C.9. With
$(\log n)^{j_0/2}n^{-1/2}\le(j_0/e)^{j_0/2}$, every term is at most a constant times $r_n$, the constant depending only on
$(s_0,A,M,\varphi_0,g_0)$.

*Bound for $Z^{\rm(i)}$ under BM($c$).* Now $J^{\rm samp}=S_0$. Every $S\in\Omega\setminus\{S_0\}$ has $|S|>m^\sharp_n$, or is a
superset with $|S|\le m^\sharp_n$, or lies in $\mathcal U:=\{S\in\Omega:|S|\le m^\sharp_n,\ S\text{ underfitting}\}$. Each $S\in\mathcal U$
misses some $j\in S_0=J^{\rm samp}$, so $\kappa_n(\mathcal U)\le e^{\rho_n}n^{-2}$ on $\mathcal G_n$ by (C.5). By (C.1), Lemma C.6(a)
and Lemma C.9,
$$Z^{\rm(i)}\le\pi(|S|>m^\sharp_n)+\mathbf 1_{\mathcal G_n^c}+e\Upsilon_n+2^{s_0}e\,n^{-2}(1+e\Upsilon_n)+2^{s_0}e\,(2p)^{s_0}(n+1)^{s_0/2}\Upsilon_n^{>j_0},$$
and the expectations are bounded as before. The superset term $e\,E_e\Upsilon_n\le2eK_{s_0,0}c_qr_n$ is the only one of
order $r_n$; the others are $O(n^{-1/2})$. Let $C_{\rm FD}$ be the larger of the two constants and $n_{\rm FD}:=n_0$. ∎

*Use of the class hypotheses in Part C.* (E): Lemma C.2 (scale event, $\bar\rho$) and Lemma C.4(a). (F$_\lambda$) at
$J=\emptyset$: Lemma C.2 ($\|\theta^*\|^2$) and Lemma C.5 (ridge correction for $S_0$); at $|J|\le j_0$: Lemma C.4(c),
Lemma C.7(b), Lemma C.8(a). (F$_w$): exact $\chi^2_{|J|}$ laws and the determinant factor of Lemma C.5. BM($c$) or the
threshold of $J^{\rm samp}$: (C.5) only. $p\le n^A$: Lemma C.3, $C_m$, Lemma C.8(b), Lemma C.9. Normal noise: the laws of
$e_c$, $\chi^2_J$, $N_S$, $E'$ and the density $f_0$.

### Part D. Proof of Theorem 2, Corollary 1 and the notes

Assume A1–A6 with $1\le s_0\le s$, A7′(a), and fix $C_\beta>C_{\rm sel}(s,A)$.

**Step 1 (reduction to unit noise).** $D_n=(X^r,y^r)$ with $y^r=\alpha^*\mathbf 1+X^r\beta^*+\varepsilon$,
$\varepsilon\sim N_n(0,\sigma_*^2I_n)$ independent of $X^r$ (A1). Put $e:=\varepsilon/\sigma_*\sim N_n(0,I_n)$, independent of $X^r$, and
$\tilde y^r:=(y^r-\alpha^*\mathbf 1)/\sigma_*=X^r(\beta^*/\sigma_*)+e$. $\alpha^*$ and $\sigma_*$ are deterministic, so by Lemma A.3(i),
$\Pi(S\mid X^r,y^r)=\Pi(S\mid X^r,\tilde y^r)$ for every $S$ on every data set with a defined posterior, and the two data sets
have a defined posterior together. The new problem has $\alpha^*=0$, $\sigma_*=1$, coefficient $\beta^*/\sigma_*$, the same $S_0$
and the same $b_j$. A1–A7′ are statements about the law of $x$, the $b_j$, $S_0$, the noise law and the ratio
$\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$, so they hold for it with the same constants, and $J_n$, $n_\beta$ are the same. **From now on
$\alpha^*=0$, $\sigma_*=1$**, and $\beta^*$ is the rescaled coefficient.

*Losses.* Put $Z^{(a)}_n:=1-\Pi(S\supseteq J_n\mid D_n)$ and $Z^{(b)}_n:=1-\Pi(S_0\mid D_n)$ on data sets with a defined
posterior, and $Z^{(a)}_n=Z^{(b)}_n:=1$ on the others (the convention of §1.1). Both are in $[0,1]$.

**Step 2 (the design event).** Let $\mathcal A_n$, $q_n$, $n_B$ and $(M_E,\varphi_0,g_0,c)$ be as in Lemma B.5, and let
$n\ge\max\{3,2s,n_B,n_{C_q+1}\}$. Then A4 and A5 hold at $n$ on every set of at most $q_n$ predictors, and Lemma B.5 gives
(o)–(vii). In particular, on $\mathcal A_n$, with $s_0=s_0(n)$ the support size at this $n$ and the class of Part C built with
the constants $(s_0,A,M_E,\varphi_0,g_0,c)$:
$$(X,\theta^*)\in\mathcal X_n(p),\qquad\text{and}\qquad(X,\theta^*)\in\mathcal X^{\rm BM}_n(p)\ \text{ if A7′(b) holds at }n .$$
Indeed $X$ is centred with $\|x_j\|^2=n-1$, $2\le p\le n^A$ (A3), $|\operatorname{supp}\theta^*|=s_0\le K$ by (i), (E), (F$_\lambda$),
(F$_w$) are (ii), (iii), (iv), BM($c$) is (vi), and $c>c_0(s,A)\ge L_*(s_0,A)$ by (vi).

**Step 3 (on $\mathcal A_n$ the posterior is a fixed-design posterior).** On $\mathcal A_n$, $p_{\rm ret}=p$ and
$Cy^r=CX^r\beta^*+Ce=X\theta^*+Ce$. The fixed-design data $(X,\ X\theta^*+e)$ of Part C have the same standardised design
($X$, Lemma A.3(ii)) and the same centred response, $C(X\theta^*+e)=X\theta^*+Ce$. So by Lemma A.3, on
$\mathcal A_n\cap\{Cy^r\ne0\}$, $\Pi(S\mid D_n)=\pi_{X,\theta^*,e}(S)$ for every $S$. The event $\{Cy^r=0\}$ is null. Hence, almost
surely on $\mathcal A_n$, the data set has a defined posterior and
$$Z^{(b)}_n=Z^{\rm(i)}(X,\theta^*,e),\qquad Z^{(a)}_n=\pi_{X,\theta^*,e}(S\not\supseteq J_n)\le Z^{\rm(iv)}(X,\theta^*,e),$$
the inequality because $J_n\subseteq J^{\rm samp}_n(c)$ (Lemma B.5(vi)). By A1, $e$ is independent of $X^r$, hence of
$\mathcal A_n$, $(X,\theta^*)$ and $J^{\rm samp}_n(c)$, which are functions of $X^r$ (Lemma B.5(vii)); no quantity that depends on
the response enters them.

**Step 4 (integration over the design).** For $s_0'\in\{1,\dots,s\}$ let $C_{\rm FD}(s_0')$, $n_{\rm FD}(s_0')$ be the constants
of Theorem FD for $(s_0',A,M_E,\varphi_0,g_0,c)$ (admissible since $c>c_0(s,A)\ge L_*(s_0',A)$), and put
$$C^\circ:=\max_{s_0'\le s}C_{\rm FD}(s_0'),\qquad n^\circ:=\max_{s_0'\le s}n_{\rm FD}(s_0').$$
They depend only on $(s,A,\bar\kappa,\varphi,c_\psi,C_\beta)$. Let $n\ge\max\{3,2s,n_B,n_{C_q+1},n^\circ\}$. For a raw design
$\xi\in\mathcal A_n$ set $g_n(\xi,e):=Z^{\rm(iv)}(X(\xi),\theta^*(\xi),e)$, and $g_n(\xi,e):=0$ for $\xi\notin\mathcal A_n$ (so $(X,\theta^*)$ is
never evaluated off $\mathcal A_n$). It is jointly Borel and $[0,1]$-valued. By Step 3, independence and Fubini,
$$E^*Z^{(a)}_n\le P(\mathcal A_n^c)+E[g_n(X^r,e)]=P(\mathcal A_n^c)+E[\Psi_n(X^r)],\qquad\Psi_n(\xi):=\int g_n(\xi,e)\,dP_e(e)\le C^\circ r_n\mathbf 1_{\mathcal A_n}(\xi),$$
by Theorem FD at the support size $s_0(n)$ (Step 2). The same holds for $Z^{(b)}_n$ with $Z^{\rm(i)}$ at every such $n$ at
which A7′(b) holds. Let $n_{A,L}$ be the least integer at least 3 such that $5n^Ae^{-c_2n/L^4}\le r_n$ for all $n\ge n_{A,L}$, and put
$$C_E:=C^\circ+1,\qquad n_E:=\max\{3,\ 2s,\ n_B(s,A,L),\ n^\circ,\ n_{A,L}\}.$$
$C_E$ and $n_E$ depend only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$. With Lemma B.5(o):
$$E^*Z^{(a)}_n\le C_E\,r_n\quad\text{for }n\ge\max\{n_{C_q+1},n_E\};\qquad E^*Z^{(b)}_n\le C_E\,r_n\quad\text{for }n\ge\max\{n_{C_q+1},n_\beta,n_E\}\text{ under A7′(b)}.\tag{D.1}$$
The first bound is a by-product: the statement does not claim an expectation bound in (a), and none is added.

**Step 5 (part (a)).** Let $\varepsilon>0$. Put $K_\varepsilon:=C_E/\varepsilon$ and let $n'_\varepsilon$ be the least integer $n\ge n_E$ with
$C_Er_n<\varepsilon$; since $r_n$ decreases for $n\ge3$, $K_\varepsilon r_n<1$ for every $n\ge n'_\varepsilon$. Both depend only on $\varepsilon$ and
$(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$. Let $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$. A failure is an excluded data set or a loss above
$K_\varepsilon r_n$. On an excluded data set $Z^{(a)}_n=1>K_\varepsilon r_n$, so the failure event is $\{Z^{(a)}_n>K_\varepsilon r_n\}$, and by
Markov's inequality and (D.1) its probability is at most $C_Er_n/(K_\varepsilon r_n)=\varepsilon$. This is
$\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n)$ in the sense defined in the statement; $n_\beta$ is not used. For $j\in J_n$,
$1-\mathrm{PIP}_j\le\Pi(S\not\supseteq J_n\mid D_n)$ on every data set with a defined posterior (Lemma A.6(3)), so
$\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$. If $J_n=\emptyset$, every model contains $J_n$, so $\Pi(S\supseteq J_n\mid D_n)=1$ on
every data set with a defined posterior. (The probability of an excluded data set is still bounded by the argument
above.) The strict inequalities in the events used here and in Step 6 cover every tie rule for the HPM and every
equality $\mathrm{PIP}_j=q$ at a threshold. ∎ (a)

**Step 6 (part (b)).** Assume A7′(b) with this $C_\beta$ from $n_\beta$ on; then $J_n=S_0$ for $n\ge n_\beta$.
*Expectation.* (D.1) is the first displayed inequality of (b): $E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$ for every
$n\ge\max\{n_{C_q+1},n_\beta,n_E\}$, with the loss 1 on excluded data sets.
*In probability.* With $K_\varepsilon$, $n'_\varepsilon$ as in Step 5 and $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$, the failure event is
$\{Z^{(b)}_n>K_\varepsilon r_n\}$ and has probability at most $\varepsilon$. This is $1-\Pi(S_0\mid D_n)=O_P(r_n)$ along $n\ge n_\beta$,
and it is note 7.
*Inclusion probabilities.* On every data set with a defined posterior, Lemma A.6(1), applied to $\Pi(\cdot\mid D_n)$
extended by zero, gives $\max_{1\le j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n)$. (A dropped predictor has
$\mathrm{PIP}_j=0$; if $S_0$ contains a dropped predictor or $s_0>K$, then $\Pi(S_0\mid D_n)=0$ and the bound is trivial.)
*HPM and MPM.* On $\{Z^{(b)}_n<\tfrac12\}$ the data set has a defined posterior and $\Pi(S_0\mid D_n)>\tfrac12$, so by
Lemma A.6(2), $\mathrm{HPM}=S_0$ for every tie rule and $\mathrm{MPM}=S_0$. Hence, for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$,
$P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-P^*(Z^{(b)}_n\ge\tfrac12)\ge1-2E^*Z^{(b)}_n\ge1-2C_Er_n$. ∎ (b)

**Step 7 (Corollary 1).** Take $C_\beta:=C_{\rm sel}(s,A)+1$. For $n\ge3$ and $p\le n^A$,
$\log(p\sqrt n)\le(A+\tfrac12)\log n$. If $b_{\min}\ge\underline b$ and $(C_{\rm sel}+1)\sqrt{(A+\tfrac12)\log n/n}\le\varphi\,\underline b$,
then $\varphi\,b_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for every $j\in S_0$: A7′(b) holds at $n$. Since $\log n/n$ decreases on
$n\ge3$ and tends to 0, the condition holds at every $n\ge n^*$, the least $n\ge3$ at which it holds. So $n_\beta\le n^*$,
and Step 6 applies. ∎ (Corollary 1)

**Step 8 (notes 3, 5, 7, 8).**
*Note 3.* Take a row with $s_0<p$ and $s_0+1\le\min(p,\lfloor n/2\rfloor)$. On a data set with a non-constant response and no
predictor dropped, $K=\min(p,\lfloor n/2\rfloor)$, and Lemma A.7 gives $1-\Pi(S_0\mid D_n)\ge1/(1+\sqrt{n+1})$. On $\mathcal A_n$ no
predictor is dropped, and the response is non-constant almost surely (Step 3), so
$E^*\{1-\Pi(S_0\mid D_n)\}\ge P^*(\mathcal A_n)/(1+\sqrt{n+1})$; and $P^*(\mathcal A_n)\ge1-5n^Ae^{-c_2n/L^4}\to1$ along
$n\ge\max\{3,2s,n_B,n_{C_q+1}\}$ (Lemma B.5(o)). With (D.1) the expectation is between the orders $n^{-1/2}$ and
$\sqrt{\log n/n}$. If $s_0=p$ or $s_0=K$, no model of $\Omega$ strictly contains $S_0$ and Lemma A.7 does not apply.
*Note 5.* The first claim is Lemma A.6(1). Let $q\in(0,1)$ and $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$. On
$\{Z^{(b)}_n<\min(q,1-q)\}$ the posterior is defined, $\mathrm{PIP}_j\ge1-Z^{(b)}_n>q$ for $j\in S_0$ and
$\mathrm{PIP}_j\le Z^{(b)}_n<q$ for $j\notin S_0$, so $\{j:\mathrm{PIP}_j>q\}=S_0$. By Markov's inequality and (D.1) the
complement has probability at most $C_Er_n/\min(q,1-q)$.
*Note 7.* Proved in Step 6 ("In probability"). $C_E=C^\circ+1$, and $C^\circ$ is an existence constant: Theorem FD gives no
formula for it.
*Note 8.* In Corollary 1, $C_\beta=C_{\rm sel}(s,A)+1$ is a function of $(s,A)$, so $C_E$ and $n_E$ depend only on
$(s,A,L,c_\psi,\bar\kappa,\varphi)$, and both displayed inequalities of (b) hold for $n\ge\max\{n_{C_q+1},n^*,n_E\}$. ∎

## 5. Lemma status

**Every lemma used is proved in this file.** No lemma is an input from another theorem, and none is a literature
citation. For each lemma the last column names the earlier department version of the same result and its check record
(from both drafts). They are given so that the council can compare; no step of §4 rests on them. Registry rows are
lines of `INFRA/registry/claims.tsv`. `DEPS` = `Wave3/W3-T03ACC/DEPS.tsv`; LC-A, LC-B, LC-C =
`Wave3/W3-T03ACC/reviews/LC_A_line_check_sol.md`, `LC_B_…`, `LC_C_…`.

| Lemma (this file) | Status | Earlier department version and check record (comparison only) |
|---|---|---|
| A.1 slab integral; A.2 closed form (Δ0); A.3 invariance | **proved in the file** | `Dept/wave2/shared/L-SCORE.md` (1)(a), (1)(e), (2)(a), (2)(c); [P1] `lem:slab`, `lem:IGint`, `prop:closed`. `Dept/wave2/S/LINECHECK_SOL.md`, `LINECHECK_SOL_DELTA.md`; `DEPS` rows P1.prelim; LC-A |
| A.4 smoother and determinant | **proved in the file** | [P1] `lem:spec`; [P3] `lem:smoother`, `lem:det`; `L-SCORE.md` (1)(b)–(d). `DEPS` rows P1.prelim, P3.det; LC-A, LC-B |
| A.5 prior weights and size cutoff | **proved in the file** | [P1] `lem:prior`; [P3] `lem:prior`; [T03R] Lemma E1(b), E2(i), (ii) (rows 477–481; E2(ii) also `Dept/wave2/D/council/LINECHECK_sol.md` §9) |
| A.6 posterior summaries | **proved in the file** | `Dept/wave2/shared/L-POST.md` 1, 2, 4 (row 71, C-PACK:SL0); [PF] Step 4 |
| A.7 rate lower bound | **proved in the file** | Prop. LB, `Wave3/W3-POST/lemmas/LB_rate_lower_bound.md` (row 346; `Wave3/W3-POST/reviews/C2_council_astra.md`, `C2_council_opus.md`) |
| B.1 scalar facts; B.2 sample variances | **proved in the file** | `Wave3/W3-DIST/work/E_bridges/B1.md` Lemmas B1.0, B1.1, (a), (b) (row 500; `L4_sol_E.md`; W3-DIST council R2) |
| B.3 lower isometry | **proved in the file** | `Wave3/W3-DIST/work/E_bridges/B2core.md` (row 501; `L4_sol_E.md`; council R2) |
| B.4 SNR and the floor on $S_0$ | **proved in the file** | `Dept/a6_snr/BRIDGE.md` Lemma BS (`LINECHECK_ASTRA.md`; council PASS R2, 2026-12-01) |
| B.5 design event and floors | **proved in the file** | `Dept/wave2/shared/L-FLOOR.md` (o)–(vii) (S-3′ line check and delta check); `B2.md` (a), (e) (row 502); [PF] Step 1 |
| C.1 chi-square facts | **proved in the file** | [P1] `lem:chi`; [P3] `lem:chi` |
| C.2 size tail in expectation (contrast form, envelope, scale event, numerator, denominator) | **proved in the file** | [ER] Lemmas C1, C2 (row 362; `Wave3/W3-POST2/reviews/K_BC_check_sol.md`, `K2_v2_check_sol.md`; councils C1, C2); [P1] `thm:T01i`, `thm:T01ii`, `thm:T01iii`, `thm:Ta`, `lem:num`, `lem:den`; [T03R] Lemma den′, T02(i♯) (`DEPS` rows P1.set … P1.Ta, P1.T02i, DENp, T02is; LC-A) |
| C.3 good event; C.4 consequences | **proved in the file** | [P3] `lem:Gprob`, `lem:ongood`, with [T03R] (C2), (C3) (`DEPS` rows P3.good, C2, C3; LC-B) |
| C.5 one superset; C.6 superset sums | **proved in the file** | [P3] `lem:onesup`, `prop:sup`, with [T03R] Lemma B, (C4), (C5) (`DEPS` rows P3.sup, LemB, C4, C5; LC-B) |
| C.7 $S$ against $S'$; C.8 signal; C.9 assembly | **proved in the file** | [P3] `cor:diff`, `lem:SvsSp`, `lem:signal`, `lem:signalgain`, `lem:assemble`, with [T03R] (C6)–(C8) (`DEPS` rows P3.under, C6–C8; LC-C) |
| Theorem FD (fixed design, in expectation, at each $n$) | **proved in the file** | For $Z^{\rm(i)}$: Prop. ER case (i), [ER] (row 362). For $Z^{\rm(iv)}$: the in-probability, sequence form is [T03R] §6 (iv) = `Dept/wave2/shared/L-T03sharp.md` (iv) = W3-POST Theorem 1, item 5(b) (rows 477–481, 344; `Wave3/W3-T03ACC/CHECKPOINT_4.md`); the expectation form at each $n$ is new in this file, by the same steps |
| Part D, Steps 1–8 (Theorem 2, Corollary 1, notes 3, 5, 7, 8) | **proved in the file** | [PF] Steps 0–6 (`LINECHECK_SOL.md`, `LINECHECK_SOL_DELTA.md`, `LINECHECK_SOL_NOTE7.md`; councils R1, N7-R1, N7-R2, [PF] §8); see §6.1 |
| L-RAND (U), the diagonal transfer | **not used** | `Dept/wave2/shared/L-RAND.md`; `Wave2/W2-APP/lemmas/L1_POST.md` step (5) (row 153). A2 re-proves it in `phase2/round1/DRAFT_A.md` §3.3 |

On the older records: `Dept/wave1_plan/RECONCILIATION.md` T1–T3 separates the dependency spans checked in W3-T03ACC
from the original T01–T03 package, which the registry holds as "PROVED-LOCKED, SAME-FAMILY-ONLY" (row 483). Because
Part C writes those spans out, the proof here does not depend on that status.

Inputs from another theorem: **none**. Literature citations used in the proof: **none**.

## 6. Checks

### 6.1 Match with the existing proof [PF], step by step

| [PF] | This file | Same or different |
|---|---|---|
| Step 0 (reduction, losses, proof domain) | Step 1 | same |
| Step 1 (design event, L-FLOOR) | Step 2, Lemma B.5 | same events, constants and items; B1, B2-core, B2(a) are written out as Lemmas B.1–B.3 and (B.1) |
| Step 2 (fixed-design posterior on $\mathcal A_n$) | Step 3 | same |
| Step 3 (uniform transfer by L-RAND (U), a diagonal argument on the sequence form of T03♯) | Step 4 with Theorem FD | **different route, same conclusion.** Theorem FD is proved at each $n$, uniformly over the class, in expectation. The transfer is then Fubini plus Markov. L-RAND (U) and the sequence form of T03♯ are not used |
| Step 4 (assembly of (a), (b); note (5)) | Steps 5–6 | same events; $K_\varepsilon=C_E/\varepsilon$ and $n'_\varepsilon$ as in note 7, for (a) too |
| Step 5 (Cor S1) | Step 7 | same |
| Step 6 (expectation form, via Prop. ER case (i)) | Step 4, (D.1), and Theorem FD | same route; Prop. ER case (i) is written out (Lemma C.2 and the proof of Theorem FD) |

### 6.2 The signed statement, clause by clause

| Clause | Where proved |
|---|---|
| Δ0: the posterior of §1.1 | Lemma A.2 (closed form of the working model; both descriptions of the prior; $n$-dimensional likelihood, shape $\nu=a_0+n/2$) |
| Δ1: $C_*(k,A)$, $c_0$, $C_{\rm sel}$ | $C_*$: Lemma C.3 (G4). $c_0$ at $k=s_0$: (C.5). Maximum over $k\le s$ and the factor $4=\sqrt{16}$: Lemma B.5(vi) |
| (a), in the sense of the paragraph "Meaning of $O_P$" | Step 5 |
| (a), last sentence ($J_n=\emptyset$) | Step 5 |
| (b), $O_P$ claim | Step 6 |
| (b), inclusion-probability inequality on every data set with a defined posterior | Step 6, Lemma A.6(1) |
| (b), Δ2: the two displayed inequalities, with the dependence of $C_E$, $n_E$ | Steps 4 and 6 |
| Corollary 1, with $n_\beta\le n^*$ | Step 7 |
| Notes 3, 5, 7, 8 | Step 8 |
| Δ3: "defined posterior"; excluded data sets as failures, loss 1 | Step 1 (losses), Steps 5–6 (excluded data sets lie in the upper tail because $K_\varepsilon r_n<1$) |

### 6.3 Boundary cases

- **$p=s_0$ (no null predictor).** All sums over $J\subseteq[p]\setminus S_0$ are empty; Part C holds as written. Lemma A.7
  does not apply (note 3 says so).
- **$s_0=K$.** $S_0\in\Omega$; supersets of $S_0$ lie outside $\Omega$. Lemmas C.5–C.9 bound score ratios $\ell(S)/\ell(S_0)$ for
  sets inside $\Omega$ or not, and posterior masses only for sets in $\Omega$.
- **$m^\sharp_n+s_0>p$.** Sets are subsets of $[p]$; (F$_w$) is needed only for $|S_0\cup J|\le\min\{p,s_0+m^\sharp_n\}\le q_n$
  (Lemma B.5(iv)).
- **A predictor constant in the sample; constant response.** Outside $\mathcal A_n$, respectively a null event on
  $\mathcal A_n$. They are charged through $P(\mathcal A_n^c)$ and the loss 1.
- **$s_0$ changing with $n$.** Constants are maxima over $s_0'\le s$ (Step 4).
- **$J_n=\emptyset$; $J^{\rm samp}=\emptyset$.** $Z^{(a)}_n=0$ on defined posteriors; $Z^{\rm(iv)}=0$.
- **Rows $n<n_\beta$.** (b) claims nothing; (a) applies to $J_n\subsetneq S_0$.
- **$\sigma_*$, $\alpha^*$ depending on $n$.** Removed exactly in Step 1.

### 6.4 Constants

- $C_q=2(s(A+2)+4)/\log2$: the two windows fit, Lemma B.5(iii), (iv). $c_1=1/576$ (Lemma B.2), $c_2=10^{-5}$ (Lemma B.3).
- $M_E=2s^2\bar\kappa/\varphi^2$, $\varphi_0=\varphi/2$, $g_0=c_\psi/8$, $c=C_\beta^2/16$ (Lemma B.5). The 16 is $2\times4\times2$: sample
  against population variance, $\varphi_0^2=\varphi^2/4$, and $\log(p\sqrt n)\ge\tfrac12\log n$.
- $C_*(k,A)$, $j_0(k)$, $c_0(s,A)$, $C_{\rm sel}(s,A)$ are those of §1.1. Recomputed from the formula:
  $c_0(5,2)=775.55$, $C_{\rm sel}(5,2)=111.39$, $C_{\rm sel}(1,1)=45.25$, $C_{\rm sel}(10,1)=106.13$.
- $C_E=C^\circ+1$ and $n_E$ are existence constants. Their dependence is as the statement says:
  $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$; $L$ enters only through $n_B$ and $n_{A,L}$.
- Onsets: $n_{C_q+1}$ (A4, A5 at the one window $c=C_q+1$) and $n_\beta$ are properties of the sequence of laws.

### 6.5 Note 4 (the $\sqrt2$ example), checked from the exact score

Note 4 is a remark outside the theorem; its proof is the paper's Lemma `lem:B-aux-below`, with the check record named
in the note. The following check is A2's, from the closed form of Lemma A.2. Take unit noise, $p=2$ independent
standard normal predictors, $S_0=\{1\}$ and the effect $b=C_\beta\sqrt{\log(2\sqrt n)/n}$ with $C_\beta<\sqrt2$. For
$S=\{1\}$: $G_1=N$, $H_1=n^2$, $D_1=n$, and $Q_\emptyset-Q_1=z_1^2/n$ with $z_1=X_1^\top\tilde y$. Here
$z_1/\sqrt n=(Nb\,\hat s_1+X_1^\top e)/(\sqrt n\,s_y)$; $\hat s_1$ and $s_y$ tend to 1 in probability and
$X_1^\top e/\sqrt n=O_P(1)$, so $z_1^2/(n\log n)\to C_\beta^2/2$ in probability. In
$\log\{\ell_0(S_0)/\ell_0(\emptyset)\}/\log n$ the prior term $\log(w(1)/w(0))=-\log3$ vanishes in the limit, the determinant
gives $-\tfrac12$, and the fit term $\nu\log\frac{2b_0+N}{2b_0+N-z_1^2/n}$ gives $C_\beta^2/4$. The limit
$C_\beta^2/4-\tfrac12$ is negative, so $\Pi(S_0\mid D_n)\le\ell_0(S_0)/\ell_0(\emptyset)\to0$ in probability. This agrees with
note 4. It is a check by a limit computation, not a line-by-line proof, and it locates no sharp threshold.

### 6.6 Constants and onsets: the two drafts compared

| Quantity | DRAFT_F | DRAFT_A | Result |
|---|---|---|---|
| $q_n$, $\mathcal A_n$, $c_1=1/576$, $c_2=10^{-5}$, $n_B$, bound (o) | Lemma B.5 | §3.2, (1) | identical |
| $M_E=2s^2\bar\kappa/\varphi^2$, $\varphi_0=\varphi/2$, $g_0=c_\psi/8$, $c=C_\beta^2/16$ | Lemma B.5 | §3.2 | identical |
| Sample floors: $\lambda_{\min}(G_T)\ge\frac n4\lambda_{\min}(\Gamma_T)$; (F$_\lambda$) $\ge N\varphi_0^2$; (F$_w$) $\ge c_\psi/4\ge g_0$ | (B.1), B.5(iii), (iv) | (2) | identical |
| Cutoff $m^\sharp_n$ (threshold $n^{-(s_0+2)/2}$) and $s_0+m^\sharp_n\le2s_0+1+\frac{As_0+s_0/2+1}{\log2}\log n\le\lceil C_q\log n\rceil$ | A.5(d), B.5(iv) | §3.2 | identical |
| $C_*(k,A)$, $L_*(k)=\max\{4C_*,32[k(A+1)+2]\}$, onset $n\ge c/(c-L_*)$ | Part C, (C.5) | §3.3 | identical; A2 states the onset with $c_0(s,A)$, which covers every $k\le s$; here it is inside $n_{\rm FD}(s_0')$ and the maximum over $s_0'\le s$ is taken in Step 4 |
| $b_-=b_0/2$, $b_+=b_0[2(1+M)+1]$, $\kappa=(b_+/b_-)^{0.51}$, $P_e(\mathcal B_n^c)\le(8+24M)/N$, $\bar\rho$, $c_{\rm den}$, $P_e(E'>2N)\le e^{-N/8}$ | Lemma C.2 | §3.4 | identical |
| $P_e(\mathcal G_n^c)\le5/n$; bounds for supersets and underfitting models | C.3, C.6, C.9 (proved) | (4) (input) | same inequalities |
| $C_E=C^\circ+1$; $n_E=\max\{3,2s,n_B,n^\circ,n_{A,L}\}$; dependence on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ | Step 4 | (6) | identical |
| $n^*$ of Corollary 1 | Step 7 | §3.6 | identical |
| $(K_\varepsilon,n'_\varepsilon)$ for the $O_P$ claims | $K_\varepsilon=C_E/\varepsilon$; $n'_\varepsilon$ the least $n\ge n_E$ with $C_Er_n<\varepsilon$, for (a) and (b) | $K_\varepsilon=K^\circ_{\varepsilon/2}$, $n'_\varepsilon=\max\{3,2s,n_B,n_P,N^\circ_{\varepsilon/2},\lceil c/(c-c_0)\rceil\}$ from the diagonal argument; note 7's pair for (b) as an alternative | **different, both valid.** The statement asks only that such a pair exist with the stated dependence. This file uses the first pair |
| Normalisation of the prior weights | $w(k)=\tfrac12/\binom{2p-1}k$ | $w(i)=1/\binom{2p-1}i$ | a common factor; no ratio changes |

No constant and no onset of the signed statement differs between the two proofs.

## 7. Open points

- **P2-1 (route, for the judge).** Step 4 does not use the diagonal argument of L-RAND (U). It uses the fixed-design
  bound in expectation at each $n$ (Theorem FD), proved in Part C. A2's draft keeps the diagonal argument and reaches
  the same $O_P$ claims; the two routes are compared in the merge notes, (a). The statement is unchanged. A by-product
  is $E^*\{1-\Pi(S\supseteq J_n\mid D_n)\}\le C_Er_n$ for part (a) (first bound of (D.1)). It is **not** in the signed
  statement and is not added; adopting it would be a statement change and would go back through phase 1.
- **P2-2 (the core is written out, not cited).** The judge's scope asked for a class for each department lemma. All of
  them are "proved in the file" here, so no ruling on an earlier check record is needed. The cost is length: Part C is
  the argument of [P3] §§2–6 with the changes of [T03R] §§1–2, 4–6, in unit noise and with expectations in place of
  tightness. It has not yet had an independent line check in this form; that is the council's task in this round.
  If the judge prefers A2's shorter form (inputs with their check records), `phase2/round1/DRAFT_A.md` §5 gives the
  records, and §5 here repeats them.
- **P2-3 (no change to the frozen text is needed).** Neither prover found one.
- **P2-4 (elementary facts used without proof).** They are listed in §8. If the judge wants any of them written out or
  cited, say which.
- **P2-5 (note 4).** The $\sqrt2$ example is a remark outside the theorem. §6.5 checks it by a limit computation; the
  full proof stays in the paper's lemma with its earlier record. If the judge wants it inside this file, it is about
  half a page.
- Out of scope, untouched: sharpening $C_{\rm sel}$, the null model, O-2, O-3, O-9.

## 8. Citations used

**Verified citations used in the proof: none.** The proof is self-contained. The 18 literature items of phase 1
(`phase1/round1/CITE_VERIFY.md`, all verified) support the credibility of the assumptions; no step of §4 uses them.

**Citations to verify: none.**

**Elementary facts used without proof.** Tonelli's and Fubini's theorems; Markov's, Chebyshev's and Chernoff's
inequalities; the moment generating function and the density of a chi-square variable; Gaussian integrals and the
change-of-variables formula; the spectral theorem and functional calculus for symmetric matrices; the Moore–Penrose
inverse; Courant–Fischer and Cauchy interlacing for principal submatrices; that inversion reverses the Loewner order;
Taylor's formula with second-order remainder; that an orthogonal projection of rank $d$ applied to a standard normal
vector has squared norm $\chi^2_d$; that a linear image of a normal vector is normal; a volume bound for a
$\tfrac1{10}$-separated subset of a unit sphere.
