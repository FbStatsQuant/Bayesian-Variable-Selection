# Council R1 Review — Thm D Proof (Lead-D, Wave 2)

- **Seat:** `neon` — Gemini 4 Neon (high)
- **Date:** 2026-11-28
- **Branch / Commit:** `dept/theory-w2-D` @ `8ea7943f` (files under review unchanged from `7bf0a57e`)
- **Files reviewed (LF-normalised SHA-256 prefixes, `tr -d '\r' | sha256sum | cut -c1-16`):**
  - `Theory_work/Dept/wave2/D/PROOF.md` (v0.2): `63ca702a37856b38`
  - `Theory_work/Dept/wave2/shared/L-SCALE.md` (v0.1): `bcb377dc117fc1ce`
  - `Theory_work/Dept/wave2/shared/L-HELL.md` (v0.1): `d95b488724553c31`
  - `Theory_work/Dept/wave2/shared/L-DES.md` (v0.1): `a659a5853caa5b4a`
- **Frozen reference checked against:** `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` (`e25401a7558f4fc6`), `MASTER_PROOF_PLAN.md`, `TRANSCRIPTION_CHECKLIST.md`, `LEAN_PLAN.md`, and the cited checked sources under `Theory_work/Wave3/W3-DIST/` and `Theory_work/Wave3/W3-MISR/`.

---

## Executive Assessment

1. **Correctness.** Every mathematical step of `PROOF.md` v0.2 and the three shared lemmas (`L-SCALE`, `L-HELL`, `L-DES`) is sound.
   - **D-1 (§3):** The crosswalk from A1–A6 to `[DIST]` (A1)–(A5) is exact. Lemmas D-1.1 and D-1.2 are proved cleanly (`\lceil C_q M \log n\rceil \le (C_q M + 1)\log n$ for $n\ge 3$, $M\ge 1$; monotonicity of $\sqrt u/\log u$ on $[8,\infty)$). The constants $c_H = 1/(4C_\star^2)$ and $M_0 = \max\{1, C_\star^2 M_{0\star}\}$ depend only on $(s, A, c_\psi, \bar b)$ (hence on $(s, A, L, c_\psi, \bar b)$, with $a_0=b_0=0.01$ fixed inside Lemma X), while $n_0(M) = \max\{n_0^{\rm A}, n_{C_qM+1}, n_M\}$ cleanly separates the law-sequence A4–A5 onset $n_{C_qM+1}$ from the constant-only thresholds.
   - **D-2 (§4):** Window clipping $\min\{p, s_0+m_n(t)\} \le q_n(M)$ is preserved everywhere (B2(d) arithmetic independently re-verified, including edge cases $s=0$, $p=2$, $s>p$); the intercept term $\bar\varepsilon^2$ is properly routed via L-HELL (H-id) and $\mathcal I_t$; the population window $q_n(M)$ and Lemma T's deterministic transfer dimension $d_1 = \min\{p_{\rm raw}, 2s_0^{\rm r} + \lceil 32t/\log n\rceil\}$ are cleanly separated; the exponent halving $n^{-2c_HM}\to n^{-c_HM}$ is explicit.
   - **D-3 (§5):** The v0.2 exceptional-set accounting closes the $\{2\le p_{\rm ret}<p\}$ gap cleanly. Enlarging the failure convention to $\{p_{\rm ret}<p\}\cup\mathcal N$ produces $\mathfrak E_n \supseteq \mathfrak E_n^{\rm LS}$ (since $p\ge 2$ and $n^{-c_HM}<1$), and Lemma D-3.1(c) opens `DIST12.md:50–64` to combine $\mathcal G^c$ and $\mathcal E_{\rm des}^c$ in a single union bound so the design failure is charged once.
   - **Assembly (§6) & Shared Lemmas:** Steps 0–5 deliver the exact locked Thm D for every fixed $M\ge M_0$ and every $n\ge n_0(M)$ with nothing assumed beyond A1–A6. `L-SCALE`, `L-HELL`, and `L-DES` match their frozen `MASTER_PROOF_PLAN.md` §1 interfaces and faithfully transcribe the checked Wave 3 sources.
2. **Completeness.** Complete: every step is written in full or cited at a verified checked sha (all 13 cited Wave 3 file hashes and all registry rows in `claims.tsv` / `W3-DIST/DEPS.tsv` were independently recomputed and verified). All 34 items of `TRANSCRIPTION_CHECKLIST.md` are accurately accounted for in §10.
3. **Citation fidelity & Lean modularity.** Citation fidelity is very high (only minor 1-line span slips). The two substantive non-blocking issues found are both in the **Lean-handoff annotations** (`PROOF.md` §8 and `L-DES.md` §6), where the cited axioms / proof summary of `B2core.md` and `DIST-1` diverge from `B2core.md` and `LEAN_PLAN.md` §2.

---

## Findings

### NEON-1 — NON-BLOCKING, SUBSTANTIVE
- **Location:** `Theory_work/Dept/wave2/D/PROOF.md:415–417` (§8 Lean annotation table)
- **Issue:** Three discrepancies against `Theory_work/Dept/wave1_plan/LEAN_PLAN.md` §1–§2 (lines 35, 48–59):
  1. Line 417 lists Lemma T as `T: VC/symmetrisation (axiom)`. In `LEAN_PLAN.md:55–59`, axiom **P5 was removed**; the checked `W3-DIST/work/B_transfer/T.md` proves Prop. R in-house from Cantelli, Hoeffding (Mathlib), and Sauer–Shelah, and Lead-L is to derive Prop. R in Lean (not assume an axiom).
  2. Line 417 lists Lemma X's axioms as `X: χ²/Gamma tails P1, P2 and [P1] T01`, omitting **G1(b)** (Gaussian quadratic-form MGF `(F4)`, `X.md:30, 109`; `LEAN_PLAN.md:48`) and **P4** (real-shape Gamma/inverse-gamma tails for $\nu = a_0 + n/2$, `X.md:27, 166`; `LEAN_PLAN.md:52`).
  3. Line 415 (`§5 D-3.1`) lists only parts `(a)` and `(b)` and omits part `(c)`, which relies on the internal events $(\mathcal T_{1,t}, \mathcal I_t, \mathcal H_t)$ of `DIST12.md` §D.4 (tier 1 set-algebra/union bound given DIST-1's events, plus tier 2 Gaussian tail for $\mathcal I_t$).
- **Suggested fix (`PROOF.md:415–417`):**
  - Old:
    ```markdown
    | §5 D-3.1 | (a) by L-DES; (b) null affine line, Fubini | 2 | Gaussian density on ℝⁿ; `MeasureTheory.Measure.addHaar` of a proper subspace is 0 |
    | §6 Steps 1–5 | assembly | 1 | given L-SCALE (tier 1), L-DES (tier 3, axiom P3) and DIST-1 |
    | DIST-1 (cited) | Lemmas H, T, X | 3 | H: G1 (Gaussian affinity); T: VC/symmetrisation (axiom); X: χ²/Gamma tails P1, P2 and [P1] T01 |
    ```
  - New:
    ```markdown
    | §5 D-3.1 | (a) by L-DES; (b) null affine line, Fubini; (c) joint union bound on DIST-1's good event | 2 (a–b) / 1 given DIST-1 events (c) | Gaussian density on ℝⁿ; `MeasureTheory.Measure.addHaar` of a proper subspace is 0; DIST-1 internal events (`DIST12.md` §D.4) |
    | §6 Steps 1–5 | assembly | 1 | given L-SCALE (tier 1), L-DES (tier 3, axiom P3) and DIST-1 |
    | DIST-1 (cited) | Lemmas H, T, X | 3 | H: G1(a) (Gaussian affinity); T: Prop. R derived in Lean (Sauer–Shelah, Cantelli, Mathlib Hoeffding; P5 removed in `LEAN_PLAN.md` §2); X: G1(b) (F4), P1 (Cochran), P2 (χ² tails), P4 (real-shape Gamma/IG tails) and [P1] T01 |
    ```

### NEON-2 — NON-BLOCKING, SUBSTANTIVE
- **Location:** `Theory_work/Dept/wave2/shared/L-DES.md:128–129` (§6 Lean note)
- **Issue:** `L-DES.md:128–129` states: *"B2-core needs a $\tfrac14$-net on the sphere of $\mathbb R^{1+q'}$ together with a one-sided Bernstein bound for nonnegative variables. Take these as axiom P3."* This has three inaccuracies relative to `W3-DIST/work/E_bridges/B2core.md` and `LEAN_PLAN.md:51`:
  1. `B2core.md:67–70` uses a **$\tfrac1{10}$-net** ($\varepsilon = 1/10$, cardinality $\le 21^{1+q'}$), not a $\tfrac14$-net (with $\varepsilon=1/4$, the deterministic bound of `B2core.md:75` gives $(\sqrt{4/5} - \tfrac{1/4}{3/4}\sqrt 2)^2 \approx 0.179 < \tfrac12$).
  2. `B2core.md:57–65` uses **two-sided** sub-exponential Chernoff/Bernstein tails (both lower and upper tails; the upper tail is required to bound $\|B_T|_R\|$ in the net step, `B2core.md:74, 95–96`), not only a one-sided bound.
  3. `LEAN_PLAN.md:51` defines axiom **P3** as Bernstein's inequality for sub-exponential sums *only*, with **the net argument proved in Lean** (not taken as part of P3).
- **Suggested fix (`L-DES.md:128–129`):**
  - Old:
    ```markdown
    Mathlib's `mgf` API. B2-core needs a $\tfrac14$-net on the sphere of $\mathbb R^{1+q'}$ together with a one-sided
    Bernstein bound for nonnegative variables. Take these as axiom P3. B2(a)–(d) are finite-dimensional linear algebra
    ```
  - New:
    ```markdown
    Mathlib's `mgf` API. B2-core needs a $\tfrac1{10}$-net on the unit sphere of $R\subseteq\mathbb R^{1+q'}$ (proved in
    Lean, `LEAN_PLAN.md` §2) together with two-sided sub-exponential Bernstein/Chernoff tails (taken as axiom P3; the
    upper tail controls $\|B_T|_R\|$ in the net step, `B2core.md:57–75`). B2(a)–(d) are finite-dimensional linear algebra
    ```

### NEON-3 — NON-BLOCKING, NITPICK
- **Location:** `Theory_work/Dept/wave2/D/PROOF.md:243–253` (statement of Lemma D-3.1)
- **Issue:** As a standalone lemma statement (and for Lean modularity), Lemma D-3.1 omits explicit ambient hypotheses that its proof uses:
  - Part (b) states *"Under A1, $P^*(\mathcal N)=0$"*, whereas its proof (`PROOF.md:262`) rightly requires **$n\ge 2$** (at $n=1$, every $y\in\mathbb R^1$ is constant and $P^*(\mathcal N)=1$).
  - Part (a) uses $p\ge 2$ (A3) and $\operatorname{Var}(x_j)\in(0,\infty)$ (A4); part (c) uses A1 (unit noise), A2, A3, and $\operatorname{Var}(x_j)\in(0,\infty)$.
  - In Theorem D.1 ($n\ge n_0(M)\ge 3$ and A1–A6), all of these hold, so there is no gap in the theorem proof.
- **Suggested fix (`PROOF.md:243–249`):**
  - Old:
    ```markdown
    **Lemma D-3.1.** Let $\mathcal E_{\rm des}:=\mathcal E_{\rm des}(q_n(M))=\mathcal E_1\cap\mathcal E_2(q_n(M))$ (L-DES §3) and
    $\mathcal N:=\{y\text{ constant}\}$. Then:
    (a) On $\mathcal E_{\rm des}$, $p_{\rm ret}=p\ge2$ and $S_0=\operatorname{supp}\beta^*$. So
    $\{p_{\rm ret}<2\}\cup\{p_{\rm ret}<p\}\subseteq\mathcal E_1^c\subseteq\mathcal E_{\rm des}^c$.
    (b) Under A1, $P^*(\mathcal N)=0$.
    (c) Work in the unit-noise problem (§6, Step 1). Let $n\ge n_0^{\rm A}$ and $M_{0\star}\log n\le t\le\sqrt n$, so that
    ```
  - New:
    ```markdown
    **Lemma D-3.1.** Assume $n\ge2$, $2\le p\le n^A$ (A3), and $\operatorname{Var}(x_j)\in(0,\infty)$ for all $j$ (A4). Let $\mathcal E_{\rm des}:=\mathcal E_{\rm des}(q_n(M))=\mathcal E_1\cap\mathcal E_2(q_n(M))$ (L-DES §3) and
    $\mathcal N:=\{y\text{ constant}\}$. Then:
    (a) On $\mathcal E_{\rm des}$, $p_{\rm ret}=p\ge2$ and $S_0=\operatorname{supp}\beta^*$. So
    $\{p_{\rm ret}<2\}\cup\{p_{\rm ret}<p\}\subseteq\mathcal E_1^c\subseteq\mathcal E_{\rm des}^c$.
    (b) Under A1 (and $n\ge2$), $P^*(\mathcal N)=0$.
    (c) Under A1–A3 in the unit-noise problem (§6, Step 1), let $n\ge n_0^{\rm A}$ and $M_{0\star}\log n\le t\le\sqrt n$, so that
    ```

### NEON-4 — NON-BLOCKING, NITPICK
- **Location:** `Theory_work/Dept/wave2/D/PROOF.md:40, 63–66, 148–154, 199, 252, 337, 363–364, 407`
- **Issue:** Minor citation-span and provenance polish:
  1. `DIST12.md:50–63` (at l.40, 63, 252, 337) and `DIST12.md:61–63` (at l.199) stop one line before the end of §D.4 at `DIST12.md:64` (where the remainder display, the no-independence remark, and `∎` sit); also $C_T=4[34(A+7)+8]$ quoted at l.64 is defined at `DIST12.md:35`.
  2. `ASSEMBLY.md:33–43` (l.66) → `ASSEMBLY.md:33–44` ((R-d) ends on l.44).
  3. At l.148–154 (§3.3), specifying *"Evaluate DIST-1 (1.1) with the proof constants of §2.1 (`DIST12.md` §D.4)"* makes explicit why $c_\star=\tfrac12$, $C'_\star=33$, and $M_{0\star}\ge 16$ (used in Lemma D-3.1(c), l.280, 287), since the black-box display `[DIST]:74–80` states only $c\in(0,1]$.
  4. At l.363–364 (Remark 6.1): `[DIST]:261–262` → `[DIST]:261–263`; `ASSEMBLY.md:88–92` → `ASSEMBLY.md:88–91`.
  5. At l.407 (§8 heading): `` `LEAN_PLAN.md` §2 tiers `` → `` `MASTER_PROOF_PLAN.md` §1 tiers and `LEAN_PLAN.md` §2 axioms `` (tier definitions are in MPP §1 / `LEAN_PLAN.md` §1; `LEAN_PLAN.md` §2 is the axiom list).
- **Suggested fix:** Apply the five pin updates above in `PROOF.md`.

---

## Scores & Verdict

- **Correctness:** **9.3 / 10** — The proof of Thm D and the three shared lemmas (`L-SCALE`, `L-HELL`, `L-DES`) are mathematically sound throughout, with zero errors or gaps in the argument; minor deductions only for the Lean-note factual errors in `L-DES.md:128–129` and `PROOF.md:417` and the omitted $n\ge2$ in Lemma D-3.1(b)'s statement.
- **Completeness / rigour:** **9.2 / 10** — Delivers the exact locked statement with verified shas, full transcription-checklist coverage, and clean exceptional-set accounting; minor deductions for Lean-annotation alignment and minor line-pin slips.
- **Blocking findings:** 0
- **PROMISING:** N/A — complete (every step is written in full or cited at a verified checked sha, with no open sub-step).

SCORES: correctness 9.3, rigour 9.2; blocking: 0; PROMISING: N/A
