# LEAN 4 PLAN: Wave 3 (Lead-L) — Lead-A v0.5, 2026-11-28

**Status: DRAFT v0.5 (v0.1 + Plan Council R1 findings NEON-8, SOL-13, OPUS-15/16/17, NEON-11(3), and R2 NEON note 2, all
ADOPTED; see `council/RESPONSE_R1.md`, `council/RESPONSE_R2.md`) for Plan Council R3.** Owner rule (`REVIEW_S3_HQ_OWNER_2026-11-28.md` point 2): every
theorem we prove gets Lean. The deterministic and combinatorial core is fully checked. Standard probability facts not
in Mathlib enter as **named, cited axioms**, listed and reviewed. No hidden `sorry`.
Gate: the Lean department is GATED until HQ sends GO (`Lean/BRIEF.md`). Lean starts only after a paper proof is
DEFINITIVE (council ≥ 8.5). This plan is what Lead-L receives at GO.

## 0. Environment and reuse
- Project: `Lean/BVSCert/` (a stub at present: `BVSCert/Basic.lean`). Toolchain `leanprover/lean4:v4.35.0-rc2`; Mathlib
  rev `065356127b1dc0016f66b7283ce0ce2c4055aa55`, shared cache (`Lean/BRIEF.md`). `lake build -j 8` at most;
  `nice -n 10` for long builds.
- **Phase 0 checks (before module 1):** confirm at the pinned Mathlib rev the names and exact statements of
  `ProbabilityTheory.strong_law_ae` (SLLN), Hoeffding's inequality, and the Gaussian measure API (`gaussianReal`,
  multivariate Gaussian if present). Record each in `Lean/BVSCert/PHASE0.md`; a missing one becomes a local lemma or a
  §2 axiom only after council review.
- Reuse the archived L-LEAN snapshot:
  `Theory_work/Old_Projects/New_BVS_Headquarters/branch_snapshots/L-LEAN/SmcBvs/SmcBvs/`
  (`Axioms.lean`, `Basic.lean`, `T21HPM.lean` (majority mass ⇒ HPM), `T07Bayes.lean`, `T11Miss.lean`, `T12Core.lean`).
  Port it into `BVSCert` after an audit of its axioms against §2. Copy nothing that carries an unlisted axiom.

## 1. Modules, in build order (shared modules first; R1 NEON-8(2), SOL-13)

| # | Module | Content | Paper source | Tier | Effort (person-weeks; Astra's ranges) |
|---|---|---|---|---|---|
| 1 | `BVSCert.Posterior` | finite model space $\Omega=\{S:|S|\le K\}$, capped BB(1,p) prior; posterior summaries (L-POST): the PIP bound, HPM/MPM from $\pi(S_0)>\tfrac12$, the functional bound | L-POST; T21HPM | 1 | 1–2 |
| 2 | `BVSCert.SizeTail` | exact BB(1,p) tail E1, the bounds on $m^\sharp_n$ (E2) (L-SIZE-E) | L-SIZE-E ([T03R] §1) | 1 | 1–2 |
| 3a | `BVSCert.ScoreAlgebra` | coded score algebra (L-SCORE(1)): $D_S$ bounds, monotonicity of $Q_S$, interlacing, ridge/smoother eigenvalues; scale reduction (L-SCALE) | L-SCORE(1), L-SCALE | 1 | 2–4 |
| 3b | `BVSCert.NIG` | conditional NIG posterior (L-SCORE(2)) from G1; fixed-$b$ marginal identity proved by normalisation and integration of a proper prior | L-SCORE(2) | 2 | 1–2 |
| 3c | `BVSCert.Hellinger` | Lemma H and (H-id) (L-HELL) | L-HELL | 2 | 1 |
| 3d | `BVSCert.Design` | B1, B2-core, B2 (L-DES (i)–(v)), using P3 | L-DES | 3 | 2–3 |
| 4 | `BVSCert.Selection` | T03♯ in interface form: deterministic inequalities on the event $\mathcal G_n$; the event's probability from P1, P2, P4; L-SIZE-1a; the two-floor bridge L-FLOOR (deterministic part); the random-design transfer L-RAND (tier 2) | Thm S, L-T03♯, L-FLOOR, L-RAND, L-SIZE-1a | 3 | 6–12 (all of selection) |
| 5 | `BVSCert.Misspec` | Thm M: finite-model a.s. argument; SLLN from Mathlib; L-FIX; L-LIL via P6; the NIG conditional concentration (3b, P4); Lemma H (3c) applied to $f_0$ | Thm M, L-FIX, L-LIL | 2–3 | 4–8 |
| 6 | `BVSCert.Density` | Thm D: Lemma X structure (with (F4) from G1); Lemma T (class count proved; Prop R derived, §2 note); L-SIZE-S | Thm D | 3 | 10–20 |
| 7 | `BVSCert.Corollaries` | Cor S1, Cor M1 (reductions) | Cor S1, Cor M1 | 1 | < 1 |

Order: 1 → 2 → 3a → 3b → 3c → 3d → 4 (selection) → 5 (A8) → 6 (density) → 7. Every module is built after every
module it imports. Modules 1–3d can start as soon as the first paper proof is DEFINITIVE, since they are shared.

## 2. Named axioms (the complete list; adding to it needs a council review)

Each axiom sits in `BVSCert/Axioms.lean` with a docstring giving the exact citation (theorem number and page), the
statement in words, and the consumers. It must be stated in the weakest form the proofs use.

| ID | Axiom (weakest form used) | Citation | Consumers |
|---|---|---|---|
| G1 | Gaussian integral identities: (a) the Hellinger affinity of two univariate normals; (b) **(F4)** for $z\sim N(0,I_N)$ and symmetric $A\prec I_N$, $E\exp(z^\top Az/2)=\det(I-A)^{-1/2}$; (c) the Gaussian density normalisation used to derive the NIG posterior (if not derivable from Mathlib's Gaussian API; Phase 0 decides) | (a) standard, e.g. Pardo (2006), *Statistical Inference Based on Divergence Measures*, §1.2; (b) e.g. Mathai & Provost (1992), *Quadratic Forms in Random Variables*, Thm 3.2a.1; (c) Gelman et al. (2013), §3.3 | L-HELL, L-SCORE(2), Lemma X (F4), Lemma V(b) |
| P1 | Cochran's theorem: for $z\sim N(0,I_N)$ and orthogonal projections $P_1,\dots,P_k$ with **pairwise orthogonal ranges**, the $z^\top P_iz$ are independent $\chi^2_{\operatorname{rank}P_i}$ | Cochran (1934); e.g. Seber & Lee (2003), Thm 2.7 | L-T03♯ (event $\mathcal G_n$), Lemma X |
| P2 | (a) Laurent–Massart $\chi^2$ tail bounds; (b) the truncated $\chi^2$ moment identity of [P3] `lem:chi`(b), **derived in Lean** by integrating the $\chi^2_d$ density for $d>0$, then applying the Gamma lower bound to obtain the inequality, if Mathlib's Gamma API allows (otherwise a separate axiom P2(b), with its own citation, after council review) | (a) Laurent & Massart (2000), Lemma 1; (b) [P3] `lem:chi`(b) | L-T03♯, Lemma X |
| P3 | Bernstein's inequality for sub-exponential sums (with the net argument proved in Lean) | Vershynin (2018), Thm 2.8.1 | L-DES (B1, B2-core) |
| P4 | Gamma / inverse-gamma tail and density bounds **for real shape** $\nu=a_0+n/2$ (not integer only) | e.g. Boucheron, Lugosi & Massart (2013), §2.4 (Gamma tails) | Lemma X (variance clause), L-T03♯, Thm M (NIG concentration, M-3) |
| P6 | Hartman–Wintner LIL, **one-sided form**: for i.i.d. centred $\xi_i$ with $E\xi^2<\infty$, $\sum_{i\le n}\xi_i=O(\sqrt{n\log\log n})$ a.s. | Hartman & Wintner (1941) | L-LIL (Thm M(iii)) |

**P5 is removed** (R1 OPUS-15, NEON-8(4), SOL-13). The checked Lemma T does not use the Anthony & Shawe-Taylor ratio
inequality: it uses the one-sided bound $P(\exists A: P(A)>2P_n(A)+\eta^2)\le2S(2n)e^{-n\eta^2/4}$ ($n\eta^2\ge25$), proved
in-house (`W3-DIST/work/B_transfer/T.md`, Prop. R) from Cantelli, Hoeffding (Mathlib) and Sauer–Shelah
(combinatorial). Lead-L derives Prop. R in Lean. If that proves impractical, the fallback axiom states exactly the T.md
inequality, with citation "W3-DIST T.md Prop. R, proved in-house", and needs council review.
SLLN is **not** an axiom: Mathlib has it (Phase 0 confirms the name).

## 3. Acceptance per theorem (Lean "done")
1. `#print axioms <Theorem>` lists only: Lean core (`propext`, `Classical.choice`, `Quot.sound`) plus §2 IDs.
2. CI greps `sorry`, `admit` and `native_decide` and fails on any hit.
3. The Lean statement is checked against [LS] by a fidelity review (statement ↔ Lean, line by line), with the same
   council rule (Opus + Sol + Neon; bar 8.5). Verdict per statement: **MATCH** / MISMATCH (the rule of `Lean/BRIEF.md`);
   only MATCH passes.
4. Probability-heavy statements may be certified in **interface form**: "if events with these probabilities exist, the
   conclusion follows", with the event probabilities discharged by §2 axioms. The paper says which theorems are
   certified in interface form.
5. **Axiom fidelity and non-vacuity** (R1 OPUS-17, NEON-11(3)). Every §2 axiom, including the initial list, passes an
   axiom ↔ citation fidelity review (same council rule) before any theorem consumes it, and gets a non-vacuity smoke
   test: an instance at a concrete distribution, or a derivation of a known special case.
6. **Top-level discharge** (R1 SOL-13). For every published claim there is one top-level Lean theorem whose hypotheses
   are exactly the [LS] hypotheses (A-numbers verbatim, as Lean structures). Its dependency closure must discharge every
   event, posterior-definition and probability interface. An axiom allowlist alone cannot detect extra theorem
   hypotheses, so the fidelity review of item 3 compares the hypothesis list of this top-level theorem with [LS].

## 4. Risks
- Mathlib matrix analysis (interlacing, Schur complements, determinant monotonicity) may need local lemmas: 1–3 weeks
  inside module 3a.
- Lemma X (density) is long. Formalise its skeleton with tier-3 leaves first.
- Statement fidelity: raw vs standardised units, the plug-in intercept, $p_{\rm ret}$. The fidelity review in §3
  items 3 and 6 is the guard.
- Week ranges are contingent on the shared Gaussian and matrix lemmas (modules 3a–3d) and on the verified axiom map.
