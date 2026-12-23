# FIX_R1_lead — Lead-D draft for the R1 ADOPT items (Manager ruling PASS, 2026-11-28)

Ruling: ADOPT SOL-4 + OPUS-2 + NEON-1(3); SOL-5 + NEON-1(1,2); NEON-2; SOL-3. DECLINE everything else. Annotation and
remark corrections only: no council re-check.

Targets: PROOF.md v0.2 (`63ca702a37856b38`) and `shared/L-DES.md` (`a659a5853caa5b4a`). Each OLD is an exact substring
that occurs once.

Remits:
- Astra drafts F1–F3 (interface and Lean axioms).
- Fable drafts F4 (math remark).
- Each cross-checks the other.

## F1 (SOL-4, OPUS-2, NEON-1(3)): the good-event form of DIST-1

- PROOF.md:106.
  - OLD: `Thm D uses display (1.1) only and never consequence (e).`
  - NEW: `Thm D uses display (1.1) and the good event of its proof (`DIST12.md` §D.4, l.50–64; Lemma D-3.1(c)). It never uses consequence (e).`
- §8, D-3.1 row.
  - OLD: `| §5 D-3.1 | (a) by L-DES; (b) null affine line, Fubini | 2 | Gaussian density on ℝⁿ; `MeasureTheory.Measure.addHaar` of a proper subspace is 0 |`
  - NEW: `| §5 D-3.1 | (a) by L-DES; (b) null affine line, Fubini; (c) event algebra and a union bound on the DIST-1 good event | 2 for (b); 1 for (a), (c) given L-DES and the DIST-1 good-event interface | Gaussian density on ℝⁿ; `MeasureTheory.Measure.addHaar` of a proper subspace is 0 |`
- §8, assembly row.
  - OLD: `| §6 Steps 1–5 | assembly | 1 | given L-SCALE (tier 1), L-DES (tier 3, axiom P3) and DIST-1 |`
  - NEW: `| §6 Steps 1–5 | assembly | 1 | given L-SCALE (tier 1), L-DES (tier 3, axiom P3) and DIST-1 in its good-event form (`DIST12.md` §D.4: events $G_t$, $\mathcal T_{1,t}$, $\mathcal I_t$, $\mathcal H_t$ with costs $e^{-t}$, $2e^{-t}$, $2e^{-t/2}$, and the posterior bound on their intersection), consumed as one tier-3 interface |`

## F2 (SOL-5, NEON-1(1,2)): DIST-1 axioms per the locked `LEAN_PLAN.md` §2

- §8, DIST-1 row.
  - OLD: `| DIST-1 (cited) | Lemmas H, T, X | 3 | H: G1 (Gaussian affinity); T: VC/symmetrisation (axiom); X: χ²/Gamma tails P1, P2 and [P1] T01 |`
  - NEW: `| DIST-1 (cited) | Lemmas H, T, X | 3 | H: G1(a) (Gaussian affinity). T: class count and Prop. R derived in Lean from Cantelli, Hoeffding (Mathlib) and Sauer–Shelah (P5 is removed, `LEAN_PLAN.md` §2; any fallback axiom needs council review). X: G1(b) (F4), P1 (Cochran), P2 (χ² tails), P4 (real-shape Gamma/inverse-gamma tails) and the locked [P1] T01 identities |`

## F3 (NEON-2; the L-DES part of SOL-5): L-DES Lean note

- L-DES.md:127–129.
  - OLD: `B2-core needs a $\tfrac14$-net on the sphere of $\mathbb R^{1+q'}$ together with a one-sided
Bernstein bound for nonnegative variables. Take these as axiom P3.`
  - NEW: `B2-core needs a $\tfrac1{10}$-net on the unit sphere of $R\subseteq\mathbb R^{1+q'}$ (at most $21^{1+q'}$
points; `B2core.md:67–70`) together with two-sided sub-exponential Chernoff tails for $n^{-1}\sum_iX_i^2$ (`B2core.md:57–66`;
the upper tail bounds $\|B_T|_R\|$ in the net step, l.72–75). Use P3 for the sub-exponential tail input and prove the
net argument in Lean, as `LEAN_PLAN.md` §2 requires.`

## F4 (SOL-3): §6.2 remark

- PROOF.md:369.
  - OLD: `This is DIST-1's range $t\le n^{1-\kappa_0}$ at $\kappa_0=\tfrac12$: $t=M\log n/C_\star^2\le M\log n\le\sqrt n$ (Step 2). It is
also what makes ($\beta$) of Step 5 work.`
  - NEW: `This restriction is stricter than DIST-1's range $t\le n^{1-\kappa_0}$ at $\kappa_0=\tfrac12$, and it implies it:
$t=M\log n/C_\star^2\le M\log n\le\sqrt n$, since $C_\star\ge1$ (Step 2). It also gives the entropy estimate of L-DES (P)
in Step 4 and the tail absorption ($\beta$) in Step 5.`
