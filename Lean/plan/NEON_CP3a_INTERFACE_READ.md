# CP3a Interface Fidelity Read (`Transfer`, `LemmaX`, `Dist1`)

**Verdict:** `MATCH` (0 BLOCKING, 0 MINOR, 4 NOTE)  
**Score:** **9.8 / 10**  
**Reviewer:** Neon partner (read-only interface & downstream-fit audit)  
**Target commit:** `860b5360` (branch `lean/thm1`)  
**Sources:** `W3-DIST/STATEMENT.md` §3, `work/B_transfer/T.md` §T.0, `lemmas/X.md` §0 & §7, `lemmas/DIST12.md` §D.1–§D.4, `D/PROOF.md` §5–§6, `Lean/DECISIONS.md` L-9.

---

## 1. Statement-Fidelity Table

| Lean name (`file:line`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `gLoss` (`Dist/Transfer.lean:28`), `etaSq` (`:32`), `transferBad` (`:37`) | `STATEMENT.md` §3 Lemma T (l.331–332); `T.md` §T.0 (l.26–30) | **MATCH** | Exact truncated loss $\min\{1,(a+u^\top x)^2/c\}$ (bounded in $[0,1]$, hence integrable w.r.t. any probability $\nu$), exact $\eta^2_n(d,\delta)$, and exact negation of $\Omega_T$. |
| `lemmaT` (`Dist/Transfer.lean:42`) | `STATEMENT.md` §3 Lemma T (l.328–332); `T.md` §T.0 | **MATCH** | Exact range `1 ≤ d`, `d ≤ P`, `d + 1 ≤ n`, `0 < δ < 1`, outer-measure bound `≤ ENNReal.ofReal δ` (matches cited `δ`; `T.md` proves `δ/2`). |
| `noiseData` (`Dist/LemmaX.lean:42`), `suppF` (`:46`), `badX` (`:50`) | `STATEMENT.md` §3 Lemma X (l.358); `X.md` §0, §7; `DIST12.md` §D.4 | **MATCH** | Exact unit-noise zero-intercept data $(X_i, X_i^\top\beta + \varepsilon_i)$; `suppF (tr.β n) = tr.S0 n`; `badX` uses `fitCent` ($\hat\mu = s_y X_S\theta$), `muVec` ($\mu$), `sigma2Orig` ($s_y^2 v$), and `s0 + ⌈32 t / log n⌉₊` matching `X.md` §7 and `DIST12.md` (D.3) verbatim. |
| `lemmaX` (`Dist/LemmaX.lean:56`) | `STATEMENT.md` §3 Lemma X (l.355–358); `X.md` §0, §7 (L-9 instance) | **MATCH** | Faithful L-9 instance ($\sigma^*=1, \alpha^*=0, \kappa_0=\frac12, p_{\mathrm{ret}}=p, c=\frac12, C'=32$). Quantifier order `(s, A, M, M', cD) → ∃ C M0 n0 → ∀ n t p X β` gives full uniformity over `t` and designs; `0 ≤ M, M'` cleanly supports $s = 0$; omitting `s₀ ≤ K` is valid because `n0` may enforce `n ≥ 2s` (see N4). |
| `dist1_good` (`Dist/Dist1.lean:29`) | `DIST12.md` §D.1–§D.4; `PROOF.md` Lemma D-3.1(b),(c) & §6 Steps 3–5 (L-9 instance) | **MATCH** (and **STRONGER** on `G`) | Faithful L-9 good-event form: `∃ Cs ≥ 1, M0s ≥ 16, n0` before `∀ n t tr G`; drops size clause (unused by `PROOF.md` Step 3); includes `Exceptional D` in failure event; takes arbitrary design set `G` (no `MeasurableSet G` needed, see N1) whose complement outer measure is the exact single-counted remainder. |

---

## 2. Downstream Chain & Hypothesis Discharge Audit

### 2.1 `lemmaT` + `lemmaX` + L-HELL (`dH_sq_le`, `H_id`) → `dist1_good`
- **From `dist1_good` to `lemmaT`:** At $d_1 = \min\{p, 2s + \lceil 32 t / \log n \rceil\}$ and $\delta = e^{-t}$: $t \ge 16\log n$ and $n \ge n_T$ give $1 \le d_1 \le \min(p, n-1)$ (including $s = 0$, since $\lceil 32t/\log n\rceil \ge 1$) and $0 < e^{-t} < 1$. In `dH_sq_le`, at $\alpha^* = 0, \sigma^* = 1$, $\Delta(x) = (\bar y - \bar x^\top b) + (b - \beta^*)^\top x$ has $|\operatorname{supp}(b - \beta^*)| \le |S| + s_0 \le d_1$ outside `badX`, so `gLoss` at $c = 4$ matches `dH_sq_le`'s integrand identically, and `H_id` converts the empirical average into $(\bar\varepsilon^2 + \|\hat\mu - \mu\|^2/n)/2$.
- **From `dist1_good` to `lemmaX`:** `tr.α n = 0`, `tr.σ n = 1` identify `tr.iidLaw n` with the pushforward of `(Measure.pi tr.Px n).prod (stdGaussPi n)` under `noiseData`. All seven design/model hypotheses of `lemmaX` (`2 ≤ p ≤ n^A`, `supSize β ≤ s`, non-constant columns, `‖μ‖² ≤ nM`, `‖θ*‖² ≤ nM'`, `NDAvg` at `mcut n p (supSize β) (capK n p) t`) match `dist1_good`'s hypotheses identically (`suppF (tr.β n) = tr.S0 n`, `supSize (tr.β n) = (tr.S0 n).card`).
- **Coordinate / scale match (`badX` vs (D.3)):** Outside `badX`, `∑ i, (fitCent - muVec)^2 ≤ C * t` (matching `H_id`'s `fitCent - centMean` via `mul_comm`), `|sigma2Orig D v - 1| ≤ C √(t/n)` (squaring to `C² t/n` in `dH_sq_le`), and `S.card ≤ s₀ + ⌈32t/log n⌉₊`. Combined with $\mathcal I_t = \{\bar\varepsilon^2 \le 2t/n\}$ and $\eta_n^2(d_1, e^{-t}) \le C_T t/n$ (taking `M0s := max M0 (2 * s)`, see N2), this yields $d_H^2 \le (C^2 + C/2 + 1 + C_T) t/n = C_\star^2 t/n$ with $C_\star \ge 1$.
- **Exceptional sets:** On $G$, `∀ j, ¬ IsConstVec` and `2 ≤ p` give `pret D = p ≥ 2`; constant `y` is a `stdGaussPi n`-null affine line for each `X` (`PROOF.md` Lemma D-3.1(b)).

### 2.2 `dist1_good` + `ldes_truth` (`Design/LDes.lean`) + L-SCALE (`Scale/Basic.lean`) → `thm_th_dist`
- **Master constants (quantifier order):** Instantiate `dist1_good` at `s`, `A`, `M := 2 s² b̄² ≥ 0`, `M' := 2 s b̄² ≥ 0`, `cD := cD (cψ / 8) > 0` — all depending only on `(s, A, cψ, bbar)`, hence `cH := 1 / (4 Cs²)` (`> 0`) and `M0 := Cs² M0s` (`≥ 16 ≥ 1`) are chosen **before** `∀ tr P`, matching `thm_th_dist`'s quantifier order.
- **Scale reduction (`Scale/Basic.lean`):** Set `tr' := tr.affine tr.α tr.σ` (giving `tr'.α n = 0`, `tr'.σ n = 1`, and preserving `p, Px, S0, beff` and all six assumptions). `iidLaw_affine`, `exceptional_affineY`, and `postProb_dH_affine` pull the outer-measure bound for `tr'` back to `P n = tr.iidLaw n` via `Measure.le_map_apply` (no measurability needed).
- **Design event & remainder (`Design/LDes.lean`):** Apply `ldes_truth` to `tr'` for `M ≥ M0 ≥ 1`, and set `G := {X | EdesX (tr'.Px n) (qwin n (tr'.p n) s A M) X}`. By `Edes_truth_iff`, `{D | (fun i => (D i).1) ∉ G}` is definitionally equal to `{D | ¬ Edes ... D}` bounded by `5 p e^{-c₂ n / L⁴}`. For `t := M log n / Cs²`, `M0s log n ≤ t ≤ M log n ≤ √n` (for `n ≥ n_M`), `Cs √(t/n) = epsN M n`, `e^{-t/2} = n^{-2 cH M} ≤ n^{-cH M}`, and `DesConclusions` (i), (iv), (v)(W) discharge all four conjuncts of `dist1_good` for every `X ∈ G` (`retained = univ`, `‖μ‖² ≤ n·2s²b̄²`, `‖θ*‖² ≤ n·2sb̄²`, and `NDAvg` at `K := capK n (tr'.p n)`, `S₀ := tr'.S0 n`). Step 5 (`(α)`, `(β)`) finishes `thm_th_dist`.

---

## 3. Findings

### BLOCKING: 0
None.

### MINOR: 0
None.

### NOTE: 4

1. **N1 [NOTE] — Proving `dist1_good` without `MeasurableSet G`:** Since `G` is arbitrary, inside `dist1_good`'s proof replace `G` by the explicit superset `G_max := {X | (∀ j, ¬ IsConstVec ...) ∧ ‖μ‖² ≤ nM ∧ ‖θ*‖² ≤ nM' ∧ NDAvg ...}` for the Fubini step (`G_max` is closed inside the open non-constant-column set, hence Borel measurable; and on `G_max ∩ {¬ IsConstVec y}`, `postProb (noiseData X β ε) (badX ...)` is jointly measurable by continuity + Tonelli). This preserves the cleaner, stronger `dist1_good` interface and avoids proving `MeasurableSet Edes` in `ThmD/Proof.lean`.
2. **N2 [NOTE] — `M0s` enlargement in `dist1_good` (`DIST12.md` §D.1 l.34):** `lemmaX` ensures `16 ≤ M0`, while `DIST12.md`'s bound `η²_n(d₁, e^{-t}) ≤ C_T t / n` also uses `2 s log n ≤ t`. Since `M0s` is existential in `dist1_good`, simply take `M0s := max M0 (2 * (s : ℝ))` in `Dist1.lean` (no edit to `lemmaX` needed).
3. **N3 [NOTE] — Tiny definitional bridges:** `muVec D β i = centMean D β i` (`B1.lean:272` vs `Hellinger/Reduction.lean:291`, by `mul_comm`); `suppF (tr.β n) = tr.S0 n` and `supSize (tr.β n) = (tr.S0 n).card`; `{D | (fun i => (D i).1) ∉ G}` matches `ldes_truth`'s failure set by `Edes_truth_iff` (`Iff.rfl`).
4. **N4 [NOTE] — `s₀ ≤ capK n p` in `lemmaX`:** Omitting `STATEMENT.md`'s explicit `s₀ ≤ K` hypothesis is sound because `s` is fixed before `∃ n0` (so `n0 ≥ 2 * s` gives `supSize β ≤ min p (n / 2) = capK n p` automatically, and `∀ j, ¬ IsConstVec` ensures `suppF β ∈ Omega`).
