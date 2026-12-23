# Gate B (B2 + B3) — non-author Fable review

**Reviewer:** Fable 5.2 (Claude Third), non-author. **Date:** 2026-12-09.
**Object:** `git diff 153ad7c0d 87b3ca26 -- Manuscript/jrssb_draft/appendix/A3_thm3.tex` (611 → 575 lines).
Line numbers below are those of `A3_thm3.tex` at `87b3ca26`. Nothing was rebuilt; no file other than this one was written.

## Overall verdict: PASS-WITH-FIXES

No blocking finding. One should-fix (a citation, finding 1) and five nits. All are text-only; none changes a
step, a constant or an onset, so no re-gate is needed after they are applied.

## Gate items

**1. Correctness — PASS.** Every step of B2 and B3 was re-derived by hand from the cited inputs.

*B2, Theorem 3(ii),(iii).*
- `A3:logodds` (l.248–252). From `A3:post` the normaliser cancels and
  $\pi(S)/\pi(U)=\frac{w(|S|)}{w(|U|)}(D_S/D_U)^{-1/2}(q_S/q_U)^{-\nu}$; signs are right. Positivity:
  $w>0$, $D_S\ge1$, $q_S\ge2b_0>0$; $\log\pi(S)\le\log\{\pi(S)/\pi(U)\}$ because $0<\pi(U)\le1$. It is stated at
  $\omega\in\Omega_0$, $n\ge N_0(\omega)$, where F1 applies (F2(a)).
- Restated (I-3) (l.87–91) against `A2:smoother`(e) (`A0t_tools.tex` l.87–90, proof l.103–108): the nested bounds
  $1\le D_U/D_S\le(n+1)^{|U|-|S|}$ and, under $\lambda_{\min}(G_U)\ge g$, $D_U/D_S\ge f(g)^{|U|-|S|}$ are exactly
  what that lemma proves, including an empty smaller model ($k=0$, $D_\emptyset=1$) and $S=U$. The floor is on the
  larger model, as used: $U\subsetneq S$ forces $S\ne\emptyset$, F1(i) gives $\lambda_{\min}(G_S)\ge1$, and
  $f(1)=\frac{n+2}2\ge\frac{n+1}2$ (l.254–256).
- Underfits, comparator $\Cc$ (l.259–271). $S\subseteq\Cc$ gives $-\frac12\log(D_S/D_\Cc)\le\frac k2\log(n+1)$.
  F2(b) + M0(a),(d): $q_S/q_\Cc\to\sigma_S^2/\sigma_\Cc^2>1$ with a positive limiting denominator; $\nu/n\to\frac12$;
  so the bracket in `A3:ex` divided by $n$ has the stated limit $-\frac12\log(\sigma_S^2/\sigma_\Cc^2)<0$, and
  $\pi(S)\to0$. Finite sum on $\Omega_0$. $S=\emptyset$ is covered ($Q_\emptyset=n-1$, $D_\emptyset=1$).
- Strict supersets, comparator $T$ (l.383–397). $-\frac12\log(D_S/D_T)\le-\frac d2\log\frac{n+1}2$ with
  $d=|S|-|T|$; $\log t\le t-1$ gives $\nu\log(q_T/q_S)\le\frac\nu{q_S}(Q_T-Q_S)$; $Q_T-Q_S\le g_n$ from F1(ii),
  `A3:rss`, `A3:gain` (which is $\ge0$, so dividing by $s_y^2\ge\tau_y^2/2$ is legitimate; $\log\log n>0$ as
  $N_1\ge16$); multiplying by $\nu/q_S>0$ needs no sign of $Q_T-Q_S$. $q_S/(n-1)\to1-\rho_\Cc^2>0$ (F2(b), M0(c),(a))
  and $\nu/(n-1)\to\frac12$, so $\nu/q_S$ converges and is bounded. `A3:odds`: constant $\frac d2\log2$ is right
  ($-\frac d2\log\frac{n+1}2=\frac d2\log2-\frac d2\log(n+1)$) and the bound tends to $-\infty$.
- Boundary cases. $T=\emptyset$: (ii) is empty (l.259); in (iii) the comparator is the intercept-only model, and
  (I-3), F1(ii), Step 1 all cover it. $T=\Cc$: no strict superset (l.366–367), and (ii) compares every $S\ne\Cc$
  with $\Cc=T$. Probability-one events: $\Omega_0$ for (ii), $\Omega_0\cap\Omega_1$ for (iii), both fixed before
  $S$, $n$, $\epsilon$; exceptional data are excluded by regularity of every $n\ge N_0(\omega)$. Strict half threshold
  in Step 3 (l.401) unchanged.
- References. F1 now has items (o), (i), (ii). All five citations resolve to the intended content: whole lemma
  (l.213), (ii) = RSS sandwich (l.241, l.385), (o) (l.253), (i) (l.255). No file outside `A3_thm3.tex` cites
  `A3:F1`, `A3:ex`, `A3:odds` or the removed symbols ($\varrho_n(S)$, $\eta_S$, $N_S$, $N''_S$, $C_{1,P}$,
  $C_{2,P}$). No "it can be shown".

*B3, Corollary 2(ii)(b), Step 4 (l.532–544).*
- $\mathcal L_n$ equals 1 on data without a defined posterior, takes values in $[0,1]$ and is Borel (R(d),
  l.460–467); its mean transfers once, $\Es\mathcal L_n(\DnC)=\int\mathcal L_n\,dP'_n\le C_Er_n$, and the inequality
  is the expectation bound of Theorem 2(b) by statement, with the same convention (checked against
  `A2_thm2.tex` Step 6 and §`A3:sec-T2`).
- $\mathcal L_n<\frac12$ ⟹ posterior defined and $\Pi(\SzC\mid\DnC)>\frac12$ (strict) ⟹ unique mode and MPM
  $=\SzC$ by (I-4) item 2, for the posterior extended by zero. So for any tie rule, measurable or not, failure
  (including every exceptional outcome and equality at $\frac12$) lies in the measurable event
  $\{\mathcal L_n(\DnC)\ge\frac12\}$; Markov at $\frac12$ gives $2C_Er_n$. Factor two correct.
- Onsets match the statement (`04_main_results.tex` l.203–224): tail from
  $\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$; mean and HPM/MPM from $\max\{n_{C_q+1},n_\beta,n_E\}$.
- The route no longer uses the HPM/MPM clause of Theorem 2(b), only its mean bound; that is a valid weakening of
  the input.

**2. Clarity for a JRSS-B referee — PASS (with the fixes below).** One identity now serves both parts, the
comparator for each direction is announced where the identity is displayed, and both limits are explicit. Step 4
reads in one pass. Findings 1–6 are small pointers and one closing sentence.

**3. Statements and assumptions untouched — PASS.** `git diff --stat 153ad7c0d 87b3ca26 -- Manuscript Lean` lists
only `Manuscript/jrssb_draft/appendix/A3_thm3.tex` (48 insertions, 84 deletions; 611 → 575). `sections/03_assumptions.tex`
and `sections/04_main_results.tex` are unchanged; 0 Lean lines. The other 9 changed files are under
`Theory_work/Dept/p1b/thm3_cor2/`. (Inside A3, the internal Lemma F1 loses old item (ii) and (I-3) is restated;
both are appendix-internal and allowed.)

**4. EXTRA (1) — PASS at route level, not line by line.** `PartII.tendsto_postModel_zero_of_not_superset` and `PartIII.tendsto_postModel_zero_of_ssuperset` at `lean-thm3-short` (= `1cb1e52b`; `ThmM/` is byte-identical to `lean-thm3-original`) use the same log-odds split (`log_scoreW` of $S$ minus that of the comparator), the same comparators (`Finset.univ` $=\Cc$; `S0C` $=T$) and the same inputs (F2(b) ratio limit, M0(c),(d), $\log t\le t-1$, `rssRaw_gain_le`, `lemma_F1_iii`), and prove the same terminal limits; but Lean still bounds the determinants one model at a time through `ScoreF1.lemma_F1_ii` (the item B2 removed from the paper; it is (I-3) with $\emptyset$ as the smaller model) and closes with a midpoint/exponential envelope and a denominator floor, so the paper's sharper intermediate constants (the exact $\limsup$ in `A3:ex`, $\frac d2\log2$ in `A3:odds`) are not formalised — the theorem statement does not depend on them.

**5. EXTRA (2) — PASS.** `CandGaussianResidual.hpm_mpm_of_outerExpLE` (`Cor2/LemmaR.lean:427–455` at `1cb1e52b`) is the paper's Step 4 step for step: transfer the loss bound once (`outerExpLE_comp`), `TS.PD.markov_real` at $\frac12$ on the failure set `{Exceptional ∨ hpm ω ≠ S0 ∨ mpm ≠ S0}` for a tie rule `hpm : Ω n → Finset _` that may depend on $\omega$, pointwise lower bound from "exceptional ⟹ loss 1" and `TS.hpm_mpm_of_half` under strict majority, and $b/(1/2)=2b$.

## Findings

No blocking finding.

**Should-fix**

1. **l.534, with l.92–95 — the PIP inequality lost its citation.** "On every defined data set it bounds
   $\max_{j\in\Cc}\lvert\PIP_j-\ind{j\in\SzC}\rvert$, including dropped candidates" has no reference, and after B3
   item 1 of (I-4) is announced in the inputs (l.92–94) but cited nowhere in A3. The claim is true (it is also a
   clause of Theorem 2(b)). Fix, one clause:
   "On every data set with a defined posterior it bounds $\max_{j\in\Cc}\lvert\PIP_j-\ind{j\in\SzC}\rvert$ ((I-4),
   item~1, for the posterior extended by zero; a dropped candidate has inclusion probability 0)."

**Nits**

2. **l.557–558 — ambiguous step pointers.** "by Step~3" and "by Step~4" sit in §`A3:sec-notes`, while the proofs
   of Theorem 3(i) and (iii) also have Steps 1–4 and 1–3. Write "by Step~3 of Section~\ref{A3:sec-cor2ii}" and
   "by Step~4 of Section~\ref{A3:sec-cor2ii}".
3. **l.543–544 — the proof ends without stating its conclusion.** Append: "So $\HPM=\MPM=\SzC$ on a measurable
   event of probability at least $1-2C_Er_n$, for every tie rule." (This is the event that the Measurability
   paragraph, l.66, promises.)
4. **l.261 and l.391 — one silent step.** F2(b) gives the limit of $Q_S/(n-1)$, the text uses $q_S/(n-1)$. Add
   "(as $2b_0/(n-1)\to0$)" at l.261; l.391 can then say "as in Section~\ref{A3:sec-ii}".
5. **l.383–384 — no pointer for the determinant bound.** Step 2 uses the case $U\subsetneq S$ stated 130 lines
   earlier. Write: "and $-\tfrac12\log(D_S/D_T)\le-\tfrac d2\log\frac{n+1}2$ (the case $U\subsetneq S$ below
   \eqref{A3:logodds}, with $\abs S-\abs T=d$)".
6. **l.538 — notation.** $\int\mathcal L_n(d)\,P'_n(dd)$ → $\int\mathcal L_n\,dP'_n$, the form of Lemma R(d)
   (l.467). Pre-existing, but the display is rewritten in this diff.

**Note for the Lean pod (no paper edit; already in `HANDOFF.md` l.93, l.159)**

7. Label drift after B2: paper F1(ii) is Lean `lemma_F1_iii`; Lean `lemma_F1_ii` (`ScoreF1.lean:479–484`, callers
   `PartII.lean:113–114`, `PartIII.lean:289–290`) has no paper item. The docstrings of `PartII.lean` and
   `PartIII.lean` still cite "Lemma `A3:F1`(ii)/(iii)" in the old numbering and stale manuscript line ranges
   (l.297–320, l.459–506). Nothing must change for correctness; if the files are opened, either re-point the
   docstrings to (I-3) or replace the one-model bounds by the nested ratio as the hand-off suggests.
