# B1 (misspecification in high dimension without Gaussian residuals), phase 1, round 1: brief to both provers

You are one of two independent provers; you must not see the other's draft. The same two provers serve the whole B1
cycle. **Binding protocol:** `Docs/HQ/THEORY_PROTOCOL.md` (main). Definition: `Docs/HQ/THEORY_BACKLOG.md` §B1 (main).

## Goal (owner)
A genuinely general version of **Corollary 2** (Cor M1, many candidates, $p\le n^A$) that **drops A9′** (Gaussian
residual noise of the candidate problem). Scope: both parts, (i) the density and (ii) selection of $S_0^{\mathcal C}$.
Theorem 3 (Thm M, fixed candidates, any response law) already covers the low-dimensional case.
Statements and current proofs: `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` (Cor M1, Thm M, A1–A10, v1.1);
`Theory_work/Dept/wave2/M/` and `wave2/shared/` (Lead-M proofs); the paper's appendices
(`Docs/Writing/manuscript/sections/appendices*.tex`); `Theory_work/LEDGER.md` (L-01…L-10 = A1…A10).

## Phase 1 deliverable (the owner's plan)
1. **What the Gaussian residual does in the current proof.** Check each candidate property and say exactly where
   (file, step, line) it is used, or that it is not used: independence of the residual from the candidates; conditional
   mean linear in the candidates; homoskedasticity; exact $\chi^2$ and $F$ laws of projections; concentration of
   quadratic forms; anything else.
2. **Weakest general mechanism.** Replace each used property by the weakest mechanism that still works (e.g. sub-Gaussian
   or sub-exponential tails with Hanson–Wright-type concentration, or moment conditions). State it as the new
   assumption(s), tagged against the ledger (NEW / CHANGES L-09 etc.), with its credibility route under the three tests
   (Literature: exact reference + theorem/condition number + DOI for the Sonnet verifier — do not mark verified;
   Fundamental; Empirical: name the property and a pass threshold, but no experiment runs without HQ approval).
3. **Statement:** the general Corollary 2 (i) and (ii), readable on its own; asymptotic by design; design-agnostic;
   "high-dimensional", never "ultrahigh".
4. **Examples and meaning:** distributions that satisfy the mechanism; state honestly what the target
   $S_0^{\mathcal C}$ means when the residual is not independent of the candidates.
5. **Proof sketch** showing where each assumption is used (every assumption used); what changes from the current proof.
6. **Ramifications:** ledger rows changed (REVISIT flags), effect on Theorems 1–3 and Corollary 1; open points;
   unreachable sources (full reference + DOI).

Do not redo the proofs of Theorems 1–4; accepted ledger assumptions and other theorems' conclusions are inputs.

## Rules
Write ONLY your output file (named in your task); read nothing in `Theory_work/Dept/b1/phase1/` except this brief. Do
not commit or push. Markdown with LaTeX. Public repo: no PDFs, nothing from `Papers/Own_work`, no secrets. No NOTS;
local checks of minutes only. Reply with the path and a 5-line summary.
