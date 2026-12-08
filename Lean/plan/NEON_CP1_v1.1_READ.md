# Independent Fidelity Read & Module Review — LOCK v1.1 (`1d8b96b8`)

- **Reviewer:** Gemini 4 Neon (independent read; written before inspecting `CP1_v1.1.md`, `DECISIONS.md`, `PAPER_DELTA.md`, `STATUS.md`, `LOG.md`)
- **Commit reviewed:** `1d8b96b8` (branch `lean/thm1`), diffed against parent `cad9db01` and frozen CP1 statement `e91b0c75`
- **Lock sources:** `dept/theory` @ `5fdaaad4` (`LOCKED_STATEMENTS.md`, `a6_snr/tex/lock_03.diff`, `a6_snr/BRIDGE.md`, `wave2/shared/L-DES.md` v1.1, `wave2/D/PROOF.md` v1.1)
- **Build:** not run (read-only audit per instructions)

**Verdict:** `MATCH-WITH-LISTED-DEVIATIONS` (**exact `MATCH` on the LOCK v1.1 statement delta** — 0 new statement deviations beyond CP1 v1.0's already-approved D1–D3; 1 minor interface-level omission in `DesConclusions` for the variational half of `(L₀)` inherited from v1.0).
**Score:** **9.4 / 10** (0 blocking, 4 minor, 5 notes).

---

## 1. Statement Fidelity (LOCK v1.1)

### 1.1 Lock v1.1 verbatim vs. Lean

| # | Lock v1.1 clause (verbatim LaTeX, `5fdaaad4`) | Lean form (`1d8b96b8`) | Verdict |
|---|---|---|---|
| 21′ | `LOCKED_STATEMENTS.md:110`: `**A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.`<br>`lock_03.diff` (`03_theory.tex:206–208`): `\begin{assumption}[Bounded signal-to-noise ratio]\label{a:th-bs}`<br>`There is a fixed $\bar\kappa>0$ with $\Var(x^\top\bstar)\le\bar\kappa\,\sigs^2$.`<br>`\end{assumption}` | `Assumptions/Basic.lean:60,65–66`:<br>`def TruthSeq.signal (tr : TruthSeq) (n : ℕ) (x : Fin (tr.p n) → ℝ) : ℝ := ∑ j, x j * tr.β n j`<br>`structure BoundedSNR (tr : TruthSeq) (κbar : ℝ) : Prop where`<br>`  var_le : ∀ n, evariance (tr.signal n) (tr.Px n) ≤ ENNReal.ofReal (κbar * tr.σ n ^ 2)`<br>with `(hκ : 0 < κbar)` in `thm_th_dist` and `thm_th_dist_window` (`ThmD/Proof.lean:38,244`). | **MATCH** |
| 23′ | `LOCKED_STATEMENTS.md:241–243`: `Assume A1–A6. There are fixed constants $c_H>0$ and $M_0$, depending only on $s,A,L,c_\psi,\bar\kappa$ (with $a_0=b_0=0.01$ fixed), such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,` `$$P^*\big[\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}\big]\le n^{-c_HM},\qquad \epsilon_n=\sqrt{M\log n/n}.$$`<br>`lock_03.diff` (`03_theory.tex:232–237`): `\begin{theorem}[Consistency of the fitted density]\label{thm:th-dist}`<br>`Assume \ref{a:th-gl}--\ref{a:th-bs}. There are fixed constants $c_H>0$ and $M_0$, depending only on $s,A,L,c_\psi,\bar\kappa$ (with $a_0=b_0=0.01$ fixed), such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,` `\[\P^*\big[\,\Pi\{d_H(f,f^*)>\epsilon_n\mid\Dn\}>n^{-c_HM}\,\big]\le n^{-c_HM},\qquad \epsilon_n=\sqrt{M\log n/n}.\]` | `ThmD/Proof.lean:243–252`:<br>`theorem thm_th_dist (s : ℕ) (A L cψ κbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκ : 0 < κbar) :`<br>`  ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧`<br>`    ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),`<br>`      GaussianLinearModel tr P → Sparsity tr s → Dimension tr A → SubGaussian tr L →`<br>`      NoNearCollinearity tr cψ → BoundedSNR tr κbar →`<br>`      ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →`<br>`        P n {D | Exceptional D ∨ (n : ℝ) ^ (-(cH * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}`<br>`          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M)))` | **MATCH** (CP1 v1.0 deviations D1–D3 unchanged; 0 new deviations) |

### 1.2 Faithfulness check of `BoundedSNR`

- **Variance notion:** `evariance (tr.signal n) (tr.Px n)` is Mathlib's `ℝ≥0∞`-valued variance `∫⁻ ω, ‖X ω - μ[X]‖ₑ ^ 2 ∂μ` (`Mathlib/Probability/Moments/Variance.lean:58`). Because `tr.signal n = fun x => ∑ j, x j * tr.β n j` is Borel measurable (finite sum of measurable coordinate projections scaled by constants), `evariance_lt_top_iff_memLp` ensures `evariance < ∞ ↔ MemLp (tr.signal n) 2 (tr.Px n)`. Thus `evariance ≤ ENNReal.ofReal (κbar * tr.σ n ^ 2)` enforces *both* finite variance ($x^\top \beta^* \in L^2(P_x)$) and $\operatorname{Var}(x^\top \beta^*) \le \bar\kappa \sigma_*^2$, avoiding Mathlib's real `variance` default of `0` on non-$L^2$ variables. Under A4's `memLp_two`, `sigVar_le` (`Design/BR.lean:331–340`) converts this to the real inequality `sigVar tr n ≤ κbar * tr.σ n ^ 2`.
- **$\sigma_*^2$ vs. $\sigma_*$:** `TruthSeq.σ n` is the noise standard deviation $\sigma_*$ (`GaussianLinearModel.σ_pos : ∀ n, 0 < tr.σ n`; `rowLaw` uses `gaussianReal 0 (T.σ n ^ 2).toNNReal`), so `tr.σ n ^ 2` is $\sigma_*^2$, matching $\bar\kappa\,\sigma_*^2$.
- **$\bar\kappa > 0$:** Enforced via `(hκ : 0 < κbar)` in both `thm_th_dist` and `thm_th_dist_window`, matching the placement of `1 ≤ A`, `1 ≤ L`, `0 < cψ` (and old `0 < bbar`).
- **"fixed":** Encoded by the quantifier order (`κbar` is fixed outside `∃ cH, ∃ M0` and outside `∀ tr P`, and `BoundedSNR.var_le` quantifies `∀ n` with that single `κbar`). Quantifying over all `n : ℕ` matches `Sparsity`, `SubGaussian.memLp_two/var_pos`, and old `BoundedEffects`, and is non-vacuously satisfiable for all `n` (verified by `nvTruth`).

### 1.3 Token-by-token diff of `thm_th_dist` and `thm_th_dist_window`

1. **`SmcBvs.thm_th_dist` (`1d8b96b8` `ThmD/Proof.lean:243–252` vs. `e91b0c75` `ThmD/Statement.lean:25–34` and `cad9db01` `ThmD/Proof.lean:229–238`):**
   - `e91b0c75` and `cad9db01` are token-for-token identical.
   - Diff from `e91b0c75` / `cad9db01` to `1d8b96b8` consists of **exactly three token substitutions**:
     1. `bbar` → `κbar` (parameter binder)
     2. `(hbbar : 0 < bbar)` → `(hκ : 0 < κbar)` (positivity hypothesis)
     3. `BoundedEffects tr bbar` → `BoundedSNR tr κbar` (assumption A6)
   - Every other token in the signature and type is identical.
2. **`SmcBvs.thm_th_dist_window` (`1d8b96b8` `ThmD/Proof.lean:37–48` vs. `cad9db01` `ThmD/Proof.lean:34–45`):**
   - Diff from `cad9db01` to `1d8b96b8` consists of the **exact same three token substitutions**:
     1. `bbar` → `κbar`
     2. `(hbbar : 0 < bbar)` → `(hκ : 0 < κbar)`
     3. `BoundedEffects tr bbar` → `BoundedSNR tr κbar`
   - Every other token is identical.
3. **Unchanged supporting definitions:** `git diff cad9db01 1d8b96b8 --stat -- Lean/SmcBvs Lean/SmcBvs.lean` touches only 8 files (`SmcBvs.lean`, `Assumptions/Basic.lean`, `Design/B1.lean`, `Design/BR.lean`, `Design/LDes.lean`, `ThmD/NonVacuity.lean`, `ThmD/Proof.lean`, `ThmD/Statement.lean`). None of `Model/*`, `Prior/*`, `Posterior/*`, `Hellinger/*`, `Design/B2.lean`, `ThmD/Companion.lean`, or `Dist/*` changed. **No silent statement drift.**

---

## 2. Lemma BR & `PROOF.md` v1.1 Fidelity

### 2.1 Item-by-item crosswalk

| Item | Lock v1.1 (`BRIDGE.md`, `L-DES.md` v1.1, `PROOF.md` v1.1) | Lean declaration (`Design/BR.lean`, `ThmD/Proof.lean`) | Match / Deviation |
|---|---|---|---|
| $\mathcal E_0$ | `BRIDGE.md:37–47`, `L-DES.md:68–70`: $u_i=x_i^\top\beta^*$, $\bar u=n^{-1}\sum u_i$, $v_*^2=\operatorname{Var}(x^\top\beta^*)$, $\mathcal E_0:=\{\sum_{i=1}^n(u_i-\bar u)^2\le 2(n-1)v_*^2\}$ ($\sigma(X^r)$-measurable) | `sigU` (`BR.lean:37`), `E0` (`BR.lean:41–42`), `E0x` (`BR.lean:125–126`), `sigVar` (`BR.lean:311`). Depends only on `(D i).1` (`rfl` in `EdesPlus_prob_data`). Under `hL2`, `variance` equals true finite $v_*^2$. | **MATCH** |
| $\mathcal E^+_{\rm des}(q)$ | `BRIDGE.md:49`, `L-DES.md:69`: $\mathcal E^+_{\rm des}(q):=\mathcal E_{\rm des}(q)\cap\mathcal E_0=\mathcal E_1\cap\mathcal E_2(q)\cap\mathcal E_0$ | `EdesPlus` (`BR.lean:314–315`): `Edes (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q D ∧ E0 (tr.β n) (sigVar tr n) D`; sample form `EdesX Px q X ∧ E0x Px β X` (`BR.lean:255,282`). | **MATCH** |
| Identity (1.1) | `BRIDGE.md:39–42`: $\mu=CX^r\beta^*=(u_i-\bar u)_{i\le n}$, $\|\mu\|^2=\sum_{i=1}^n(u_i-\bar u)^2$ on every data set | `muVec_eq_sigU` (`BR.lean:45–53`), `sum_muVec_sq` (`BR.lean:56–58`). Unconditional (no hypotheses on `n, p, D, β`). | **MATCH** |
| (P0) | `BRIDGE.md:55–58`, `L-DES.md:77–79`: $s_0\le q'$, A4 on supports $\le q'$ (constant $L\ge 1$), $n\ge 3$, $\operatorname{Var}(x_j)\in(0,\infty)$ $\Rightarrow P(\mathcal E_0^c)\le e^{-c_1 n/L^4}$, $c_1=1/576$ | `E0_prob_sample` (`BR.lean:176–246`): `hL2`, `hv`, `1 ≤ K`, `SGq Px K q`, `supSize β ≤ q`, `3 ≤ n` $\Rightarrow$ `(Measure.pi …) {X | ¬ E0x Px β X} ≤ ENNReal.ofReal (exp (-(1 / 576 * n / K ^ 4)))` (outer measure). Handles both $v_*^2 > 0$ (via `B1_upper_tail`) and $v_*^2 = 0$ (a.s. null). | **MATCH** (Lean hypotheses strictly weaker: drops `q ≥ 1` and `2 ≤ p ≤ n^A`; see N2 on `1 ≤ K` vs `0 < K`) |
| (P), `4p + 1` form | `BRIDGE.md:59–60`, `L-DES.md:78–79`: plus $q\ge 1$, $q'\log(ep/q')\le c_2 n/L^4$ ($c_2=10^{-5}$) $\Rightarrow P(\mathcal E^+_{\rm des}(q)^c)\le (4p+1)e^{-c_1 n/L^4}+e^{-c_2 n/L^4}$ | `EdesPlus_prob_sample` (`BR.lean:250–273`): `hq : 1 ≤ q`, `hp : 1 ≤ p`, `hn : 3 ≤ n`, `hK : 1 ≤ K`, `hSG : SGq Px K (min q p)`, `hent`, `hβ : supSize β ≤ min q p` $\Rightarrow$ exact `(4*p + 1) * exp(-(1/576 * n / K^4)) + exp(-(c2 * n / K^4))` bound (with `c2 := 1 / 100000`, `B2.lean:630`). | **MATCH** (Lean weakens $2 \le p \le n^A$ to $1 \le p$) |
| (P), `5p` form | `BRIDGE.md:60`, `L-DES.md:79`: $\le 5p\,e^{-c_2 n/L^4}$ (uses $c_2 < c_1$ and $4p+2\le 5p$ for $p\ge 2$) | `EdesPlus_prob_sample5` (`BR.lean:277–301`, requires `hp : 2 ≤ p`) + `EdesPlus_prob_data` (`BR.lean:318–328`, pushes to `tr.iidLaw n`). | **MATCH** |
| (E) | `BRIDGE.md:62–63`, `L-DES.md:91–93`: under new A6, on $\mathcal E_0$: $\|\mu\|^2\le 2(n-1)\bar\kappa\sigma_*^2\le n M_E\sigma_*^2$, $M_E:=2\bar\kappa$ | `BR_E` (`BR.lean:62–74`, requires only `1 ≤ n`, `0 ≤ κbar`, `E0`, `v2 ≤ κbar * σ ^ 2`), `sigVar_le` (`BR.lean:331–340`), and `DesConclusions` conjuncts `(iv)′.1–2` (`BR.lean:386–387`). Units of $\sigma_*^2$ match exactly. | **MATCH** (Lean hypotheses strictly weaker: `1 ≤ n`, `0 ≤ κbar`, no $\mathcal E_1$) |
| (C) | `BRIDGE.md:64–65`, `L-DES.md:93–95`: under new A6 and A5 through $q'$ ($s_0\le q'$), on $\mathcal E^+_{\rm des}(q)$: $\|\theta^*\|^2\le \|\mu\|^2/g_0\le n M_C\sigma_*^2$, $g_0=c_\psi/8$, $M_C:=M_E/g_0=16\bar\kappa/c_\psi$ | `BR_C_floor` (`BR.lean:89–114`: `g₀ * ‖θ*‖² ≤ ‖μ‖²` on `E1D` + `FW (Xmat D) q g₀` + `supSize β ≤ q`, handling `s₀ = 0` and `s₀ ≥ 1`) + inline division by `cψ / 8` and combination with `BR_E` in `ldes_window` (`BR.lean:477–486`) $\Rightarrow$ `DesConclusions` conjuncts `(iv)′.3–4` (`BR.lean:388–389`). | **MATCH** (see N3: no separate `BR_C` wrapper, proved in `ldes_window`) |
| $s_0\le q_n(M)$ | `BRIDGE.md:112–116`, `L-DES.md:80`, `PROOF.md:337–339`: for $M\ge 1$, $n\ge 3$, $s_0\le s$, $s_0\le p$, $s_0\le \min(p,\lceil C_q M\log n\rceil)=q_n(M)$ (never claims $s\le q_n$) | `card_le_qwin` (`BR.lean:352–372`, requires only `0 ≤ A`, `1 ≤ M`, `3 ≤ n`, `s₀ ≤ s`, `s₀ ≤ p`), invoked in `ldes_window` (`BR.lean:438–445`). | **MATCH** |
| `(L₀)` line | `BRIDGE.md:133–134` (§2.3 remark 5): $L_{S_0}\le (\|\mu\|^2+\|\theta^*\|^2)/n\le (M_E+M_C)\sigma_*^2$ on $\mathcal E^+_{\rm des}(q)$ | `DesConclusions` conjunct `(iv)′.5` (`BR.lean:390–391`): `(∑ i, muVec … ^ 2 + ∑ j, thetaVec … ^ 2) / n ≤ (2 * κbar + 16 * κbar / cψ) * tr.σ n ^ 2`. | **MINOR DEVIATION (M4)**: records the RHS `(‖μ‖² + ‖θ*‖²)/n ≤ (M_E + M_C) σ*²` (`ρ' ≤ B`) without stating the variational half `L_{S₀} ≤ (‖μ‖² + ‖θ*‖²)/n` (same convention as v1.0 `B1.lean`/`LDes.lean`; unused by `ThmD/Proof.lean` since `dist1_good` takes `(E)` and `(C)` directly). |
| $M_E$, $M_C$ constants | `PROOF.md:159–160,169`: $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$, $g_0=c_\psi/8$, $c_D=g_0/(1+g_0)$, $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2 M_{0\star}\}$ | `ThmD/Proof.lean:52–63`: `dist1_good s (A := A) (M := 2 * κbar) (M' := 16 * κbar / cψ) (cD := cD (cψ / 8))`, `cH := 1 / (4 * Cs ^ 2)`, `M0 := max 1 (Cs ^ 2 * M0s)`. | **MATCH** |
| `PROOF.md` Step 0 & Step 1 (scaling) | `PROOF.md:307–319`: A6 enters Step 4 only; L-SCALE $(\tilde\alpha,\tilde\beta,\tilde\sigma)=(0,\beta^*/\sigma_*,1)$ preserves A6 with same $\bar\kappa$ ($\operatorname{Var}(x^\top\tilde\beta)=\operatorname{Var}(x^\top\beta^*)/\sigma_*^2\le\bar\kappa$) and same $\mathcal E_0$ | `ThmD/Proof.lean:82–110`: constructs `hSNR' : BoundedSNR (tr.affine tr.α tr.σ) κbar` via `evariance_mul`, without even needing `hL2`; applies `ldes_window` directly to `tr.affine tr.α tr.σ`. | **MATCH** |
| `PROOF.md` Step 4 (design event, bound) | `PROOF.md:333–347`: L-DES at $q_n(M)$ gives $\mathcal E^+_{\rm des}(q_n)$ with $P^*(\mathcal E^+_{\rm des}(q_n)^c)\le 5n^A e^{-c_2 n/L^4}$, and on $\mathcal E^+_{\rm des}(q_n)$: $\mathcal D_n$, (E; $M_E$), (C; $M_C$), (ND; $c_D, m_n(t))$ (unit noise) | `ThmD/Proof.lean:111–142,216–229`: `hW := ldes_window (tr := tr.affine tr.α tr.σ) …`; `hG` extracts non-constant columns, `‖μ‖² ≤ n * (2 * κbar)`, `‖θ*‖² ≤ n * (16 * κbar / cψ)`, `NDAvg` (using `hσ' : σ̃ = 1`); `hdes` + `hpA'` give `5 * n ^ A * exp(-(c2 * n / L ^ 4))` counted once. | **MATCH** |

### 2.2 Lock soundness check (counterexample search)

Every mathematical claim in the lock v1.1 (`LOCKED_STATEMENTS.md` A6 & Thm D, `lock_03.diff`, `BRIDGE.md` §1–§2.3 & §3–§4, `L-DES.md` v1.1 §1 & §3–§5, `PROOF.md` v1.1 §3.3 & §5–§6) was checked across boundary cases:
- $s_0 = 0$ (and $s = 0$): `BRIDGE.md` (P0) gives $v_*^2 = 0 \implies P(\mathcal E_0^c) = 0$; (C) gives $\theta^* = 0$; `LOCKED_STATEMENTS.md:116` explicitly guards $s = 0$ ("with any $\bar\kappa > 0$ if $s = 0$"); `BRIDGE.md` Lemma BS assumes $s_0 \ge 1$.
- $s_0 \ge 1$ with $v_*^2 = 0$ (collinear true signal cancelling to a constant): handled cleanly by the $v_*^2 = 0$ branch of (P0).
- $n = 3$: $4n/3 \le 2(n-1) \iff 4n \le 6n - 6 \iff n \ge 3$ (sharp); $\log 3 > 1$ for $q_n(M) \le (C_q M + 1)\log n$ and $C_q M \log n \ge C_q > s$.
- $p = 2$: $4p + 2 \le 5p \iff p \ge 2$ (sharp; matches §1's $p \ge 2$).
- $q > p$ / $s > p$: $q' = \min(q, p)$ and $s_0 \le p$ guarantee $s_0 \le q'$ without claiming $s \le q_n$.
- Tightness example in `BRIDGE.md:125–130`: $\operatorname{Corr}(x_1, x_2) = 1 - c_\psi/n$ has $\lambda_{\min} = c_\psi/n$ (for $n > c_\psi/2$), $\operatorname{Var}(Kx_1 - Kx_2) = 2K^2 c_\psi/n$, and on $\mathcal E_1$, $\|\theta^*\|^2 \ge K^2 = n\bar\kappa\sigma_*^2/(2c_\psi)$.
- Scaling invariance of $\mathcal E_0$ and A6 under $\beta^* \mapsto \beta^*/\sigma_*$, $\sigma_* > 0$: exact.

**Result:** No statement in the lock v1.1 appears false as written; no counterexample found.

---

## 3. Module Review

### 3.1 `Design/BR.lean` (new, 525 lines)
- **Correctness:** All definitions (`sigU`, `E0`, `E0x`, `wSig`, `sigVar`, `EdesPlus`, `DesConclusions`) and all proofs (`muVec_eq_sigU`, `sum_muVec_sq`, `BR_E`, `Xmat_mulVec_theta`, `BR_C_floor`, `signal_eq_wzs`, `supSize_wSig_le`, `variance_signal`, `sum_sigU_centered_le`, `E0_prob_sample`, `EdesPlus_prob_sample`, `EdesPlus_prob_sample5`, `EdesPlus_prob_data`, `sigVar_le`, `card_le_qwin`, `ldes_window`, `ldes_truth`) are mathematically valid, clean, and directly mirror `BRIDGE.md` §1–§2 and `L-DES.md` v1.1 §3.
- **Unused local variable (M3):** `Design/BR.lean:472` defines `have hσn := hGL.σ_pos n` inside `ldes_window`, which is never used (leftover from v1.0 `LDes.lean` where `B1c` divided by `tr.σ n`; line 475 `positivity` does not need `hσn`).
- **Tactic nit (N4):** `Design/BR.lean:47` writes `unfold muVec sigU smean xbar smean xcol` (`smean` listed twice).
- **Comment clarity (M4):** `Design/BR.lean:385` cites `remark 5 for the last line`; clarifying that only the upper-bound half `(‖μ‖² + ‖θ*‖²)/n ≤ (M_E + M_C) σ*²` is recorded (not `L_{S₀} ≤ …`) would prevent confusion.

### 3.2 `Design/Basic.lean` (unchanged — **M1**)
- `Design/Basic.lean:1` still imports only `SmcBvs.Design.LDes` (not `SmcBvs.Design.BR`).
- Lines 4, 6, 10 still describe `shared/L-DES.md v1.0`, `Edes`, and `(iv)` with no mention of `E0`, `EdesPlus`, `(P⁺)`, `(iv)′`, or `Design/BR.lean`.
- Lines 13 and 19 claim `ldes_truth` and `DesConclusions` live in `Design/LDes.lean`, which is now **false**: both moved to `Design/BR.lean`, and importing `SmcBvs.Design.Basic` does not bring them into scope.

### 3.3 `Design/LDes.lean` (changed — **M2**)
- The removal of v1.0 `DesConclusions`, `ldes_window`, `ldes_truth` and the redirect comment at lines 706–707 are clean; `Edes_prob_sample`, `Edes_prob_sample5`, `Edes_truth_iff`, `Edes_prob_data` properly remain as the shared $\mathcal E_{\rm des}(q)$ interface.
- **Stale section header (M2):** Line 629 still reads `/-! ## (L4) The TruthSeq-level corollary used by the main proof -/`, though lines 631–705 now contain only window/bridge helpers (`qwin_one_le`, `qwin_le_log`, `SGq_of_mgf`, `mem_E1D_of_E1`, etc.).

### 3.4 `Design/B1.lean` (changed — **M3**)
- Removal of B1(c) and docstring updates (lines 6, 21–22, 288–289) are accurate.
- **Dead code (M3):** `lemma norm_sq_col` (lines 278–286) has zero callers anywhere in `Lean/SmcBvs/` after B1(c) was removed.

### 3.5 `Assumptions/Basic.lean` (changed — **M2**)
- `TruthSeq.signal` and `BoundedSNR` are correct and well-documented.
- **Stale docstring citation (M2):** Line 7 still says `branch writing/main at 954a81f1, 03_theory.tex l.98–224` without noting the LOCK v1.1 (`dept/theory` `5fdaaad4`, `lock_03.diff`) edit to `a:th-bs` (unlike `ThmD/Statement.lean:7–8`, which cites both).

### 3.6 `ThmD/Proof.lean` (changed)
- Step 1 (`hSNR'` via `evariance_mul`, lines 94–110), Step 4 (`ldes_window` on `tr.affine tr.α tr.σ`, `hG` extracting `2 * κbar` and `16 * κbar / cψ`, `hsub`/`hdes`), constants (`M := 2 * κbar`, `M' := 16 * κbar / cψ`), and both theorem statements are cleanly updated and sound.
- Module docstring (lines 14–22) accurately describes the v1.1 proof. (Historical wording at line 11 "moved here, text unchanged" is minor/fine given lines 241–242.)

### 3.7 `ThmD/NonVacuity.lean` (changed — **M3**, **N4**)
- `nv_signal`, `nv_boundedSNR`, `nonvacuous_general`, `nonvacuous` are correct and prove joint satisfiability of all six v1.1 assumption structures for every `(s, A, L, c_ψ, κ̄)` with `A, L ≥ 1`, `c_ψ, κ̄ > 0`.
- **Dead code (M3):** `lemma nv_beff` (lines 101–102) is unused after `nv_boundedEffects` was replaced by `nv_boundedSNR`. (Note: `TruthSeq.beff` itself in `Model/Truth.lean:63` is intentionally kept since $b_j$ remains defined in the paper for selection/A7′(b).)

### 3.8 Adjacent unchanged files checked for v1.1 drift
- `Scale/Basic.lean:22–24` (**M2**): docstring still states `"A2–A6 hold with the same constants" are about Pₓ, supp β* and b_j only` — stale under LOCK v1.1 where A6 is `Var(xᵀβ*) ≤ κ̄ σ*²`.
- `Dist/Dist1.lean:22` (**N4**): docstring still writes `G = E_des(q_n(M))` instead of `E⁺_des(q_n(M))` in the parenthetical reference to `PROOF.md` Step 5.
- `Dist/LemmaX/{Constants,Noise,Far,Good}.lean` (**N5**): `Par.bbar := 0.04 * (P.M + 1)` is Lemma X's internal prior constant $\bar b_X = 0.04(M_E + \sigma^2)$ (`X.md:35, 94`), unrelated to old A6, and properly untouched.

---

## 4. Findings Summary & Verdict

| ID | Severity | Location | Finding |
|---|---|---|---|
| **M1** | Minor | `Design/Basic.lean:1,4,6,10,13,19` | Stale v1.0 umbrella file: does not import `Design/BR.lean`, still cites L-DES v1.0, and points to `Design/LDes.lean` for `ldes_truth` and `DesConclusions` (both moved to `Design/BR.lean`). |
| **M2** | Minor | `Assumptions/Basic.lean:7`, `Design/LDes.lean:629`, `Scale/Basic.lean:22–24` | Stale v1.0 docstrings/headers: `Assumptions/Basic.lean:7` omits the LOCK v1.1 citation; `Design/LDes.lean:629` keeps the `(L4)` corollary header after the corollary moved to `BR.lean`; `Scale/Basic.lean:22–24` says A2–A6 depend only on `Pₓ`, `supp β*`, `b_j`. |
| **M3** | Minor | `Design/B1.lean:278–286`, `ThmD/NonVacuity.lean:101–102`, `Design/BR.lean:472` | Dead code from v1.0: unused `norm_sq_col` (B1), unused `nv_beff` (NonVacuity), and unused local `have hσn := hGL.σ_pos n` in `ldes_window` (BR). |
| **M4** | Minor | `Design/BR.lean:385,390–391` | `(L₀)` line in `DesConclusions` states `(‖μ‖² + ‖θ*‖²)/n ≤ (M_E + M_C) σ*²` (RHS of BRIDGE §2.3 remark 5) without the variational inequality `L_{S₀} ≤ (‖μ‖² + ‖θ*‖²)/n`; matches v1.0 convention and unused by `ThmD/Proof.lean`, but the comment at l.385 should note this explicitly. |
| **N1** | Note | `Assumptions/Basic.lean:65–66` | Using `evariance` in `BoundedSNR` cleanly enforces both $x^\top\beta^* \in L^2(P_x)$ and $\operatorname{Var}(x^\top\beta^*) \le \bar\kappa \sigma_*^2$, preventing Mathlib's `variance = 0` default on heavy-tailed signals. |
| **N2** | Note | `Design/BR.lean` | Several lemmas (`BR_E`, `BR_C_floor`, `E0_prob_sample`, `EdesPlus_prob_sample`, `ldes_window`, `ldes_truth`) carry strictly weaker hypotheses than the lock (stronger Lean results). `E0_prob_sample` takes `1 ≤ K` where `0 < K` would suffice (harmless since A4 fixes `L ≥ 1`). |
| **N3** | Note | `Design/BR.lean:89,478–486`, `ThmD/Proof.lean:94–110` | `(C)`'s final division by `g₀ = c_ψ/8` and `BoundedSNR` scaling invariance are proved inline in `ldes_window` / `thm_th_dist_window` rather than as standalone `BR_C` / `BoundedSNR.affine` lemmas; mathematically sound. |
| **N4** | Note | `Design/BR.lean:47`, `Dist/Dist1.lean:22`, `ThmD/NonVacuity.lean:24–30` | Duplicate `smean` in `unfold` (`BR.lean:47`); `Dist1.lean:22` still mentions `E_des` in prose; `nvTruth` (`β* = 0`) proves universal satisfiability (including `s = 0`), exercising only the `Var = 0` case of `BoundedSNR`. |
| **N5** | Note | `Dist/LemmaX/*.lean` | `Par.bbar := 0.04 * (P.M + 1)` is Lemma X's internal prior-rate bound, distinct from old A6, and properly unchanged. |

- **Verdict:** `MATCH-WITH-LISTED-DEVIATIONS` (0 blocking, 4 minor, 5 notes; **0 new statement deviations** in LOCK v1.1).
- **Score:** **9.4 / 10**.

---

## 5. Post-read comparison with lead's notes (`CP1_v1.1.md`, `DECISIONS.md`, `PAPER_DELTA.md`, `STATUS.md`, `LOG.md`)

Read *after* completing §§1–4 above.

- **Full alignment on fidelity & math:** Independent conclusions agree 100% with `CP1_v1.1.md`, `DECISIONS.md` (L-10), and `PAPER_DELTA.md` (V1, G2): exact 3-token statement diff against `e91b0c75` / `cad9db01`, `evariance` motivation (V1 / N1), Lemma BR fidelity, `(L₀)` variational half omitted as in v1.0 (G2 / M4), `1 ≤ K` in `E0_prob_sample` (N2), `nvTruth` (`β* = 0`) scope, and zero false lock steps.
- **Extra module/code catches not noted in lead's files:** **M1** (`Design/Basic.lean` still v1.0 and omits `import SmcBvs.Design.BR`, with wrong pointers to `Design/LDes.lean` for `ldes_truth`/`DesConclusions`), **M2** (stale docstrings in `Assumptions/Basic.lean:7`, `Design/LDes.lean:629`, `Scale/Basic.lean:22–24`), and **M3** (dead `norm_sq_col`, `nv_beff`, and unused local `hσn` in `BR.lean:472`).
- **Minor stale/typos spotted in lead's docs (non-blocking):**
  - `CP1_v1.1.md:80`: cites `PROOF.md v1.1 Step 0 (l.317)` — l.317 is **Step 1** (scaling), not Step 0 (l.307–311).
  - `CP1_v1.1.md:61`: cites `03_theory.tex l.228–229` (pre-`lock_03.diff` line numbers; after the A6 hunk expansion, the Theorem 1 constant list is at l.232–233).
  - `STATUS.md:23,32`: still lists `(L4) ldes_truth` under `Design/LDes.lean` and `ldes_window (Design/LDes.lean)` (both moved to `Design/BR.lean`, as row 31 correctly states); `STATUS.md:10` says `statement frozen at e91b0c75` without noting the v1.1 `bbar → κbar` edit; `PAPER_DELTA.md:7` still says `PROOF.md v1.0`.
