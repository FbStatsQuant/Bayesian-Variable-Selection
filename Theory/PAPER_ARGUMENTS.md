# Arguments to make in the paper (owner + HQ notes)

These are lines of argument the owner wants in the paper. Writing uses them in its next pass on the order of HQ.
They are notes, not final text. Started 2026-11-28.

---

## 1. Scope of the selection results: fixed $s$ is where this model family stops

- **Claim.** Our selection results have the same scope as Song & Liang (2015): a bounded number of true predictors
  (their condition (4); our A2). This scope comes from the model, and going further would mean changing the prior,
  not the analysis. So fixed $s$ is not a gap in our proofs; it is where this family of models stops.
- **Mechanism.** We use the same model as Song & Liang with different mechanics: the Gaussian linear model and a
  weak per-variable penalty. The prior charges about $\log(2p/k)$ per added variable, plus the $g=n$ Occam factor
  $(n+1)^{-1/2}$.
- **Evidence (already proved).** Prop. LB: for every design and data set, models with one or two extra nulls keep
  posterior mass $1-\Pi(S_0\mid D_n)\gtrsim s_0/\sqrt n$. So exact selection is tied to a small true model, whatever
  the proof technique. Song & Liang's hard cap $\bar r_n$ does not escape this either, which is why they too assume a
  bounded true size for selection.
- **What would escape it.** A prior with a much stronger size penalty, e.g. the exponentially decreasing size prior
  of Castillo, Schmidt-Hieber & van der Vaart (2015) or the $p^{-\kappa}$ penalty of Yang, Wainwright & Jordan (2016).
  That is a different method, not a better proof.
- **Optional supporting remark.** With the coded prior, exact selection could at most extend to
  $s_0=o(\sqrt{n/\log n})$, at rate $s_0\sqrt{\log n/n}$, and that is sharp up to $\sqrt{\log n}$ (Theory Lead-G,
  `Dept/explore_growing_s/`). We don't claim it in this paper; see `FOLLOW_UPS.md` item 1.

## 2. Song & Liang table (Section 3): Thm D is their Thm 2 setting

Add a footnote: Thm D corresponds to Song & Liang's Thm 2 setting (bounded true size). Their Thm 1 (bounded $\ell_1$
norm, many small coefficients) relies on bounded predictors and a hard prior cap that our prior doesn't have. A
version for us is planned after the Lean minimization (`FOLLOW_UPS.md` item 1b).

## 3. Assumption defensibility sentences (HQ review, 11-28)

- **A7′(a)** is a population condition. Near-zero sample sparse eigenvalues (e.g. S2 at $n=50$) do not contradict it.
  It holds analytically for AR(1) designs: $(1-\rho)/(1+\rho)$.
- **A5** is much weaker than usual: correlations may approach 1 at rate $1/n$. Present it as a strength.
- **A4:** a fixed sub-Gaussian constant relative to the variance excludes rare binary predictors (Bernoulli($q$),
  $q\to0$). Acknowledge it if we pitch genomics.
- **A7′(b) versus the simulations:** in S1 the effects are 1–6 times $\sqrt{\log p/n}$, far below $C_{\rm sel}$. Say
  plainly that the theorem gives a sufficient condition and the simulations show recovery beyond its constants.
- **A10 with A9′:** name the equicorrelated omitted-predictor case, where the projection becomes dense.
- **S2** is a stress test near the boundary of the asymptotics ($s_0\log p/n\approx0.69$), not a check of the
  theorems.
