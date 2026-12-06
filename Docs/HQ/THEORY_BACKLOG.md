# Theory backlog: useful, not urgent (owner, 2026-12-05)

These items are not a priority now. Each starts only on the owner's order and runs through the theory protocol (Docs/HQ/THEORY_PROTOCOL.md).

## B1. Misspecification in high dimension without Gaussian residuals (owner's preferred item)
**Today.** Corollary 2 (many candidates, $p\le n^A$) needs A9′: what the candidates leave out must behave as independent Gaussian noise. Theorem 3 (fixed candidates) already covers any response law.

**Goal.** A genuinely general statement: drop the Gaussian assumption altogether.

**Plan (owner):**
1. Pin down exactly which properties of the Gaussian residual make the proof work. Candidates to check:
   - independence of the residual from the candidates;
   - the conditional mean being linear in the candidates;
   - constant variance (homoskedasticity);
   - exact $\chi^2$ and $F$ laws of projections;
   - concentration of quadratic forms.
2. Replace each with the weakest general mechanism that still works, e.g. sub-Gaussian or sub-exponential tails with Hanson–Wright-type concentration, or moment conditions.
3. State the general mechanism as the assumption, and give example distributions that satisfy it.

**Note.** This is posterior-side work. It touches Corollary 2 (and Corollary 3 if added), not Theorems 4–5.

## B2. Beta-min constant in Theorem 2(b)
**Today.** The proved constant is $C_{\rm sel}\ge106$; the true threshold is plausibly near $\sqrt2$. The S1/1M simulations sit below the proved constant.

**Why it is low priority.** The results are asymptotic: the constant affects which threshold-scaled designs are covered and how sharp the result is, not correctness.

**Options:**
- sharpen the constant (remove the $s_0$ dependence; tighten the tail bounds);
- restate the assumption in asymptotic form (owner's idea). Caveat: a divergent multiplier, $b_{\min}/\sqrt{\log(p\sqrt n)/n}\to\infty$, removes the constant but also excludes threshold-scaled designs with a fixed multiplier, such as S1.

**Timing.** If done, before the Lean code for Theorem 2.

## B3. Also pending (from earlier)
- Corollary 3: coefficient contraction around $\beta^{\mathcal C}$ under misspecification (added 12-03).
- BvM (owner's schedule, Tue 12-08).
- Theorems 1 and 3 through the protocol (low priority; few changes expected).
- Theorem 4 extended to the 1M engine (optional).
