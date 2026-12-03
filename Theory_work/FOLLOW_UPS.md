# Internal follow-ups (future investigations)

Things to investigate later. Nothing here is active work. Each item needs the owner's go before anything starts.
Started 2026-11-28 by HQ, on the owner's order. Newest decisions are logged in `Wave3/HQ_DECISIONS.md`.

The paper keeps the current results: LOCK v1.0.3, fixed sparsity $s_0\le s$ (A2), as in Song & Liang (2015),
whose condition (4) also bounds the true model size.

---

## 1. Growing sparsity: backup proofs with $s_0=o(\sqrt{n/\log n})$

**Why.** Be ready if a referee asks for $s_0$ to grow with $n$. One growth condition covers both density and
exact-model consistency: $s_0=o(\sqrt{n/\log n})$. With our coded prior, exact selection cannot go beyond this
(Prop. LB: $1-\Pi(S_0\mid D_n)\gtrsim s_0/\sqrt n$ for every design and data set), and density already works there.

**Source.** Theory Lead-G route report, `Dept/explore_growing_s/` (ROUTE.md, FEASIBILITY.md, CROSSCHECK.md);
merged to main 77823748. Verdict PARTLY, 80% confidence; the method and prior stay as coded ($g=n$, $a_0=b_0=0.01$).

| Result under $s_0=o(\sqrt{n/\log n})$ | Works? | What changes |
|---|---|---|
| Thm D′ (density) | yes, 75–80% | **Option 1, A6 alone:** rate $\epsilon_n^2\asymp[(1+s_0)\log n+s_0^2]/n$; still consistent, but slow near the top of the range. **Option 2, new energy condition A6″:** total signal-to-noise $\operatorname{Var}(x^\top\beta^*)/\sigma_*^2=O(s_0\log n)$, which gives the clean rate $(1+s_0)\log n/n$. |
| Thm S′(a) (inclusion) | yes | beta-min constant grows like $\sqrt{s_0}$ |
| Thm S′(b), Cor S1′ (exact model) | yes, 80–85% | rate becomes $s_0\sqrt{\log n/n}$; beta-min constant grows like $\sqrt{s_0}$ |
| Cor M1′ | yes | inherits the above |

**Rates versus fixed $s$ (HQ note, 11-28).** Density under Option 2: $(1+s_0)\log n/n$ against $\log n/n$, the
same rate scaled by the number of true predictors (the minimax order $s_0\log p/n$ when $p$ is polynomial). Under
Option 1 an extra $s_0^2/n$ makes it worse. Exact selection: $s_0\sqrt{\log n/n}$ against $\sqrt{\log n/n}$. The
extra factor $s_0$ cannot be removed with this prior (Prop. LB gives $\gtrsim s_0/\sqrt n$), and the growth
condition is exactly what makes this rate tend to 0. The beta-min threshold also rises by $\sqrt{s_0}$.

**How to present it (owner, 11-28).** One theorem under $s_0=o(\sqrt{n/\log n})$ with exact-selection rate
$O_P(s_0\sqrt{\log n/n})$, followed by a remark on what this means:

| $s_0$ | Rate $s_0\sqrt{\log n/n}$ |
|---|---|
| bounded | $\sqrt{\log n/n}$ (the current result) |
| $\log n$ (any polylog) | $(\log n)^{3/2}/\sqrt n$: the same rate up to logs |
| $n^{1/4}$ | $\sqrt{\log n}/n^{1/4}$: clearly slower |
| $\sqrt{n/\log n}/\log\log n$ | $1/\log\log n$: consistent, but barely |
| $\asymp\sqrt{n/\log n}$ | a constant; excluded, and exact selection fails there (Prop. LB), so the condition is sharp up to $\sqrt{\log n}$ |

Note: the verbatim current S proof already breaks at about $s_0\approx\log n/\log\log n$, so even the $s_0\sim\log n$
case needs the S′ route, not a small patch.

**Assumptions that would change in the backup version:**
- A4/A5 apply on windows of size $O(s_0)$ instead of $O(\log n)$.
- The eigenvalue floor A7′(a) covers about $(2A+3)s_0$ predictors.
- Option 2 adds A6″. It holds, for example, if A6 holds and the true predictors aren't too strongly correlated with
  each other (bounded largest eigenvalue of their correlation).

**Cost.** About 20 adviser-days for D′, S′(a), S′(b) and M1′ (D′ 8–10, S′(b)/S1′ ~8.5, S′(a) +2–3, M1′ 1). Written
beside the current proofs, never replacing them, under the full protocol (lead + Fable/Astra advisers → council →
manager). First step if opened: an independent line check of D′ step 4, which D′ and S′(a) both rest on.

**HQ recommendation.** Option 2 (energy condition), since it keeps the density rate clean.

**When (owner, 11-28): revisit the whole item AFTER the Lean minimization.** The extension is then a change to the
minimized proofs, and Lean checks the changed steps. Scope of the change (ROUTE.md):
- D′: one new lemma (truncated numerator) plus an energy bound, otherwise reused.
- S′(b): three new inequalities (R1, R2, R7), the tail window $j_0'$ and $s_0$-tracked constants, otherwise reused.
- S′(a): one new bound (R8).
- M1′: a reduction.

HQ estimate: a "growing $s_0$" appendix section of 10–15 pp written as step-by-step changes, against roughly
doubling the appendix if the proofs are written out in parallel.

**Beyond $\sqrt n$** (density and inclusion up to $s_0\log p=o(n)$): possible per ROUTE.md, but exact selection is
then out of reach with this prior. Priors with a stronger size penalty (Castillo, Schmidt-Hieber & van der Vaart 2015;
Yang, Wainwright & Jordan 2016) avoid that barrier.

---

## 1b. Second density version: bounded total effect (Song & Liang Thm 1 analogue)

**Decided (owner, 11-28); do it AFTER the Lean minimization.** Mirror Song & Liang: density gets two versions.
1. The current Thm D, with $s_0\le s$ (their Thm 2 setting, condition (4)).
2. A new version under a bounded total standardised effect $\sum_j b_j<\infty$, where many small coefficients are
   allowed (their Thm 1 setting, condition (3)).

Model selection keeps the fixed bound $s_0\le s$, because we inherit their prior's mechanics.

Version 2 is a new theorem, not a copy of SL Thm 1: their proof uses bounded predictors and a hard prior cap
$\bar r_n$, and we have neither. Helpful ingredients from item 1: a bounded total effect makes the signal energy
bounded (A6″ holds automatically), and the D′ truncated-numerator lemma controls model size without a cap.
Theory has not scoped it yet. Until then, the Section 3 Song & Liang table should say that Thm D corresponds to the
SL Thm 2 setting.

## 2. A6, the upper bound on standardised effects $b_j\le\bar b$

A larger signal should make things easier, so A6 is likely a proof artefact. Find where the proofs use $\bar b$
(prior mass / $g=n$, $\sigma^2$ posterior, rescaling) and whether it can be dropped. It holds in every S1/S2
simulation setting (max about $1.17\sigma$). Owner reminder scheduled 2026-12-01.

## 3. Gaussian noise in high dimensions (A1, A9′) and A10

A9′ asks for an exactly Gaussian residual given the candidates (in practice, jointly Gaussian predictors). A10
(sparse projection) can fail for equicorrelated omitted predictors. Thm M avoids both only for a fixed candidate set.
Owner reminder scheduled 2026-12-01.

## 4. Sharper selection constant $C_{\rm sel}$

$C_{\rm sel}\approx111.4$ (49.82 at $p=n^2$) against the necessary $\sqrt2$. A sharper route, about $5.16(1+\eta)$,
exists as an optional supplement item. The owner ruled on 11-28 that this is not a priority for now.

## 5. Smaller items noted in HQ's assumption review (11-28)

- A4 with rare binary predictors: a fixed sub-Gaussian constant relative to the variance excludes Bernoulli($q$),
  $q\to0$ (rare variants).
- Model-size control without beta-min, $\Pi(|S|\gtrsim s_0)\to0$, likely from the existing lemmas.
