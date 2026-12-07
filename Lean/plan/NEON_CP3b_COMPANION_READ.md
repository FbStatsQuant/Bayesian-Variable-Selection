# CP3b Companion Statement Read (`ThmD/Companion.lean`)

**Verdict:** `MATCH` (0 BLOCKING, 0 MINOR, 1 NOTE)  
**Score:** **9.9 / 10**  
**Reviewer:** Neon partner (read-only)  
**Target commit:** `75dd7e8a` (branch `lean/thm1`)  
**Sources:** `03_theory.tex` (`954a81f1`) l.84–92 & l.241–244; `D/PROOF.md` §3.3 (l.164–172); `Assumptions/Basic.lean`; `ThmD/Statement.lean`.

---

## 1. Statement-Fidelity Table

| Lean name (`ThmD/Companion.lean`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `SubGaussianAt` (`:29–32`) | Body of `SubGaussian.mgf_le` at one `n` (`Assumptions/Basic.lean:43–46`) | **MATCH** | Byte-for-byte identical to the body of `SubGaussian.mgf_le` at a single `(c, n)`. |
| `NoNearCollinearityAt` (`:35–37`) | Body of `NoNearCollinearity.lmin_ge` at one `n` (`Assumptions/Basic.lean:56–57`) | **MATCH** | Byte-for-byte identical to the body of `NoNearCollinearity.lmin_ge` at a single `(c, n)`. |
| `thm_th_dist_window` (`:41–52`) | `03_theory.tex` l.84–92, l.241–244; `PROOF.md` §3.3 (`n₀(M) = max{n₀ᴬ, n_{C_qM+1}, n_M}`) | **MATCH** | Exact sequence-uniform threshold remark: `cH > 0`, `M0 ≥ 1`, and `N : ℝ → ℕ` precede `∀ tr P`, and `tr` enters the threshold only through `SubGaussianAt` / `NoNearCollinearityAt` at the single window `c = Cq s A * M + 1`. |

---

## 2. Four-Point Audit

- **(a) Exact match to remark & proof:** Neither weaker than the remark nor stronger than the proof gives. Quantifying `∃ cH > 0, ∃ M0 ≥ 1, ∃ N : ℝ → ℕ` before `∀ tr P` forces `N(M)` to depend solely on `(s, A, L, cψ, bbar, M)`, matching `PROOF.md` §3.3's `N M := max n_0^A n_M`. At each `n ≥ N M`, `SubGaussianAt` + `NoNearCollinearityAt` at `c = Cq s A * M + 1` (with `Cq s A = 2(s(A+2)+4)/log 2` from `Design/B2.lean`) feed directly into `SGq_of_mgf`, `Edes_prob_sample5`, `Edes_prob_data`, `B1`/`B2`, `dist1_good`, and `Scale/Basic` (invoking `LDes`'s exported pieces directly since `ldes_truth` hides `nc₁, nc₂` inside `∃ n₀`).
- **(b) Exact window predicates:** `SubGaussianAt` and `NoNearCollinearityAt` are definitionally identical to the bodies of `SubGaussian.mgf_le` and `NoNearCollinearity.lmin_ge` at fixed `(c, n)`; the first sentence of `a:th-subg` (positive finite variances) is preserved verbatim as `hL2` and `hvar`.
- **(c) Direct implication to frozen `thm_th_dist`:** `thm_th_dist` follows in ~8 lines without any glue lemma: `1 ≤ M0 ≤ M` and `Cq_pos` give `0 < Cq s A * M + 1`, instantiating `hSG.mgf_le` and `hNC.lmin_ge` to obtain `nc₁, nc₂`, and taking `n₀ := max (N M) (max nc₁ nc₂)` discharges `thm_th_dist_window` definitionally.
- **(d) Keeping `n ≥ 3` and `n_M` ($\sqrt n / \log n \ge M$) inside `N(M)`:** Completely right. Both `3` and `n_M` depend only on `M` (not on `tr`), so absorbing them into `N M := max n_0^A n_M` leaves the caller with no extra side hypotheses (`3 ≤ n`, `M ≤ √n/log n`) to discharge, making the implication cleaner and strictly stronger.

---

## 3. Findings

- **BLOCKING:** 0
- **MINOR:** 0
- **NOTE (1):** `N1` — The paper's remark (`03_theory.tex` l.243) notes that `n₀(M)` "also ensures `n ≥ 3` and `√n / log n ≥ M`" (explaining why `N(M)` depends on `M` even when `n_c = 0`). Keeping those inside `N(M)` is the right design; if anyone ever wants that property visible in the signature, adding `∀ M, M0 ≤ M → ∀ n, N M ≤ n → 3 ≤ n ∧ M ≤ Real.sqrt n / Real.log n` as an extra conjunct is optional and trivial, not needed.
