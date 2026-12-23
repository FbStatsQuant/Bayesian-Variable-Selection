# Council D-R2 Review (FIX-ONLY) — Thm D Proof (Lead-D, Wave 2)

- **Seat:** `neon` — Gemini 4 Neon (high)
- **Date:** 2026-11-28
- **Scope:** diff `7bf0a57e` → `386c1992` on `dept/theory-w2-D` (checked out at tip `c9a423b1`; verified zero diff between `386c1992` and `c9a423b1` on all reviewed files).
- **Files reviewed at `386c1992` (LF-normalised SHA-256 prefixes, `tr -d '\r' | sha256sum | cut -c1-16`):**
  - `Theory_work/Dept/wave2/D/PROOF.md` (v1.0): `7d38229a78c76178`
  - `Theory_work/Dept/wave2/shared/L-SCALE.md` (v1.0): `93dd8db9a5de10de`
  - `Theory_work/Dept/wave2/shared/L-HELL.md` (v1.0): `d37295316eda3ac8`
  - `Theory_work/Dept/wave2/shared/L-DES.md` (v1.0): `30c2ababb7e4b1a6`
  - `Theory_work/Dept/wave2/shared/L-SIZE.md` (v1.0): `9a8d0fca8444e6b2`
  - `Theory_work/Dept/wave2/D/STATUS.md` (regression check): `5edc85ae304144e8`

---

## Verification of the Four Adopted R1 Findings

### Item 1 (SOL-4 + OPUS-2 + NEON-1(3)): **RESOLVED**
- **Evidence:**
  - `Theory_work/Dept/wave2/D/PROOF.md:41` (§1 consumes table) and `PROOF.md:107` (§2.4): now state explicitly that *"Thm D uses display (1.1) and the good event of its proof (`DIST12.md` §D.4, l.50–64; Lemma D-3.1(c)). It never uses consequence (e)."*
  - `PROOF.md:418` (§8, `§5 D-3.1` row): adds `(c) event algebra and a union bound on the DIST-1 good event` with tier `2 for (b); 1 for (a), (c) given L-DES and the DIST-1 good-event interface`.
  - `PROOF.md:419` (§8, `§6 Steps 1–5` assembly row): states the tier-3 DIST-1 good-event lemma (`DIST12.md` §D.4, Lemma D-3.1(c)) and attaches the exact failure probabilities to the exact events — $\mathcal T_{1,t}^c \le e^{-t}$, $\mathcal I_t^c \le 2e^{-t}$, and $G_t\cap\mathcal H_t^c \le 2e^{-t/2}$ — together with the ordinary-posterior bound $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-t/2}$ on $G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$. Matches `W3-DIST/lemmas/DIST12.md:28–29, 40, 55, 61` and `PROOF.md:268–281`.

### Item 2 (SOL-5 + NEON-1(1,2)): **RESOLVED**
- **Evidence:**
  - `Theory_work/Dept/wave2/D/PROOF.md:420` (§8, `DIST-1 (cited)` row): now reads *"H: G1(a) (Gaussian affinity). T: class count and Prop. R derived in Lean from Cantelli, Hoeffding (Mathlib) and Sauer–Shelah (P5 is removed, `LEAN_PLAN.md` §2; any fallback axiom needs council review). X: G1(b) (F4), P1 (Cochran), P2 (χ² tails), P4 (real-shape Gamma/inverse-gamma tails) and the locked [P1] T01 identities"*.
  - Matches `Theory_work/Dept/wave1_plan/LEAN_PLAN.md:48–59` on every axiom and derivation boundary.

### Item 3 (NEON-2): **RESOLVED**
- **Evidence:**
  - `Theory_work/Dept/wave2/shared/L-DES.md:4–5` (header): updated to `Lean tier 3 (Bernstein: axiom P3; the net argument is proved in Lean, §6).`
  - `Theory_work/Dept/wave2/shared/L-DES.md:128–131` (§6 Lean note): updated to *"B2-core needs a $\tfrac1{10}$-net on the unit sphere of $R\subseteq\mathbb R^{1+q'}$ (at most $21^{1+q'}$ points; `B2core.md:67–70`) together with two-sided sub-exponential Chernoff tails for $n^{-1}\sum_iX_i^2$ (`B2core.md:57–66`; the upper tail bounds $\|B_T|_R\|$ in the net step, l.72–75). Use P3 for the sub-exponential tail input and prove the net argument in Lean, as `LEAN_PLAN.md` §2 requires."*
  - Matches `W3-DIST/work/E_bridges/B2core.md:57–75` and `LEAN_PLAN.md:51` accurately.

### Item 4 (SOL-3): **RESOLVED**
- **Evidence:**
  - `Theory_work/Dept/wave2/D/PROOF.md:370–373` (§6.2 Remark (2)): now states *"In terms of $M$, DIST-1's range $t\le n^{1-\kappa_0}$ at $\kappa_0=\tfrac12$ is $M\le C_\star^2\sqrt n/\log n$, because $t=M\log n/C_\star^2$. The restriction $M\le\sqrt n/\log n$ is stricter, since $C_\star>1$ (§2.1), and it implies that range: $t\le M\log n\le\sqrt n$ (Step 2). It is also what gives $q_n\log(ep/q_n)\le c_2n/L^4$ through L-DES (P) in Step 4, and what makes ($\beta$) of Step 5 work."*
  - Verified: $C_\star \ge C = (C_X^2 + C_X/2 + 1 + C_T)^{1/2} > 1$ by §2.1 (`PROOF.md:64–65`), so the statement is exact.

---

## Regressions and Fatal Errors

None. Checked the full diff `7bf0a57e` → `386c1992` across `PROOF.md`, `STATUS.md`, `L-SCALE.md`, `L-HELL.md`, `L-DES.md`, and `L-SIZE.md`:
- No theorem statement, assumption, bound, constant, threshold, or proof step was altered.
- All `@1.0` status/citation bumps (`PROOF.md:3–5, 44–45, 47, 51, 452`; `STATUS.md:105–109, 118, 126`; `L-SCALE.md:3, 6`; `L-HELL.md:3, 5`; `L-DES.md:3–5`; `L-SIZE.md:1, 3, 5, 7, 87, 112, 327`) are consistent and preserve all frozen interfaces and checked Wave 3 shas.

---

## Non-Blocking Notes (Editorial Only; Do Not Lower Scores)

1. `Theory_work/Dept/wave2/D/PROOF.md:475–476` (§12 Open items): the final sentence *"Every step is written here or cited at a checked sha."* is duplicated back-to-back on l.475–476.
2. `Theory_work/Dept/wave2/D/PROOF.md:4`: the header says *"Manager ruling PASS, no R2"*, which predates the owner rule triggering this FIX-ONLY D-R2 re-score (can be updated to record D-R2 when closing the round).
3. `Theory_work/Dept/wave2/shared/L-SIZE.md:112`: the bold O-E2 prefix cleanly marks `CLOSED: E2(ii) VERIFIED (§9 of the line check); E1(c) unchecked and outside the interface.`, while the trailing historical worker text in the same paragraph still says *"E2(ii) … has no cross-family line check … Needed before Thm S cites E2(ii): one line-check …"*. Tables at l.87 and l.327 are already updated consistently.

---

## Scores

- **Correctness:** **9.7 / 10** — All four adopted R1 findings (the two Lean-annotation factual/axiom mismatches and the §6.2 range remark) are cleanly resolved with zero regressions; the proof of Thm D and the shared lemmas are mathematically sound throughout.
- **Completeness / rigour:** **9.6 / 10** — Complete, verified against every frozen statement and checked Wave 3 source, with Lean annotations now fully aligned with `LEAN_PLAN.md` §2 and `B2core.md`.
- **Blocking:** 0

SCORES: correctness 9.7, rigour 9.6; blocking: 0; items: R, R, R, R
