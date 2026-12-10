# THM5 → Theory Pod 6: lock list and heavy steps (v1, 2026-12-09 18:35 CT; confirmed against the frozen CP1)

From the THM5 Lean lead (`lean/thm5`). Scope: `thm:bridge`, `cor:visit`, `rem:search` and their proofs
(`appendix/A7_thm5.tex`). **v1: confirmed against the CP1 map `Lean/CP1_thm5.md`, frozen with changes by HQ at `lean/thm5 @ 4eb51d473`
(17 Lean mains). §1 of v0 stands unchanged; §5 lists what changed.** Until the Lean freeze, the items below must keep
their label, item letter, mathematical content and constants. Wording, typography and `\todo` notes are free.

## 1. LOCK LIST

### 1.1 Main text, `sections/04_main_results.tex` (`sec:res-t5`, l.547–821)
- Labels: `sec:res-t5`, `thm:bridge`, `cor:visit`, `rem:search`; cited: `thm:smc`, `thm:select`, `cor:fixed`,
  `eq:Mn`, `sec:set-smc`, `sec:asm-bridge`, `tab:smc-rows`, `tab:bridge-rows`, `tab:uses`, `app:thm5`.
- Paragraph "The run and the two methods": released / augmented method; `Sc`, `HPM̂` = `≻`-largest of `Sc`; which
  parts hold for which method.
- Paragraph "Probabilities": `E₀/P₀` (final streams at fixed data and frozen calibration), `P*` (joint law), launch
  event `𝓛_n` (valid data, sampler branch, calibration delivered), convention `P*(E) = P*(𝓛_n ∩ E)`.
- Paragraph "Notation": `δ_z = 1 − π(z)`, `ρ_z = δ_z/π(z)`, `o₀(z) = (1 − π₀(z))/π₀(z)`; `S^i_{k,j}`, `e_i` (mean over
  the 4 measured rounds of `max_j |o_j(S^i_{k,j},1) − 1{j∈z}|`), `ē_r`; `D_r ≤ ē_r`, `D ≤ R⁻¹ Σ_r D_r`; the non-visit
  share `ν_r` (end of the last bridge round through burn-in, checked after every elementary step), `ν`.
- Paragraph "The input from Theorem 2": the hypotheses of Theorem 2(b) (A1–A6, `1 ≤ s₀ ≤ s`, A7′(a), A7′(b) with a
  fixed `C_β > C_sel(s,A)`); the two consequences `δ_{S₀} = O_P(r_n)` and `P*(Π(S₀) ≤ ½) ≤ 2C_E r_n`; validity range
  `n ≥ max{n_{C_q+1}, n_β, n_E}`; raw vs retained `p`.
- `thm:bridge`, every item with its letter/number: standing conditions (D, I1–I5, S1–S5; independence clause of I2
  never used); **T(1)** (`E₀[W_r ē_r] ≤ (B+5)δ_z`, the three consequences); **T(2)**; **T(3)** (`D ≤ ν + U`,
  `E₀U ≤ (1 − E₀ν) min{1,(B+5)ρ_z}`, `E₀[W_r ν_r] ≤ δ_z`); **T(4)**; **T(5)** (condition P1); "Large samples"
  (`B_n ≤ 16`, P4; the four bullets, including the pooled form with `min_r W_r ≥ a` and the general-`B_n` sentence);
  checks **(AG-M)**, **(AG-P)_t**, **(EV)_t**, **(H)** (cap `u = 16`); **C1(a)**, **C1(b)** (three bounds
  `≤ 2C_E r_n`); **C2(i)**, **C2(i′)** (P5), **C2(ii)** (AM) with its Converse; "Guarded delivery" (S6,
  `P*(C_n ∩ E^g) ≤ P*(E)`).
- `cor:visit`: hypotheses (standing conditions + P3, `Π(z_n) → 1` in probability, `B_n ≤ 16`); `U = O_P(ρ_{z_n})`; the
  display; **(V½)** and **(V0)** implications; "C_n may be replaced by the whole experiment".
- `rem:search`: **(SP)**, the display, the `K_ε r_n` forms, "C1(b) without `{S₀ ∈ Sc}`", the P2 clause.

### 1.2 Conditions, `sections/03_assumptions.tex`
- `tab:smc-rows`: **D, I1, I2, I3, I4, I5, S1, S2, S3, S4, S5, S6** (content of each row).
- `sec:asm-bridge`: definition of **add-stationary**, check (H) with **(H1)**, **(H2)**, subset closure, condition
  **AM**; `tab:bridge-rows`: **P1** (store size `min{|Sc|, 40p+1}`, list outputs as exact renormalisation of `γ`),
  **P2**, **P3**, **P4** (`B_n ≤ 16`), **P5**, **AM**, **A7′ᵘ(a)** (window `max{j₀,16}`).
- A1–A6, A7′(a), A7′(b) as used by Theorem 2 (already frozen in Lean: do not change).

### 1.3 Constants
`B+5` (T(1), T(3)); `21 = 16+5`; `u = 16`; `C_cert = √(2u) + √2 = 5√2`; `C_sel(s,A)`, `c₀(s,A)`,
`j₀ = ⌈(2A+1)s₀⌉ + 1`; `C_E`, `n_E`, `n_{C_q+1}`, `n_β`; `r_n = √(log n/n)`; `ℓ_n = log(p√n)`; thresholds `½`;
`40p+1`; the factors `2` in T(2) and in `2C_E r_n`.

### 1.4 Appendix `A7_thm5.tex` (intermediate statements the Lean proof follows)
- `A7:s-conv`: readings **(R-B)**, **(R-C)**; Lemma **`A7:lemM`** (a), (b) and the paragraph "Joint measurability";
  "Where Lemma `A7:lemM` is used"; "The target" (conventions for `z ∉ Ω`); display **`A7:IN`**; inputs
  **(In-1)…(In-4)** and identity **`A7:FK`**.
- `A7:s-T`: Lemmas **`A7:stay`** (a) `1 − (B+3)ρ_z`, (b); **`A7:dom`**; **`A7:round`** (`G_σ(z) ≤ (B+3)ρ_z + δ_z`);
  **Step 0**; paragraphs **T(1)** (incl. "Pooled form"), **T(2)** (recursion, one stage, telescoping, conclusion),
  **T(3)** (visit, claim, bound on `U`, second claim), **T(4)**, **T(5)**, "Large-sample readings".
- `A7:s-C1`: C1(a), C1(b), guarded delivery.
- `A7:s-C2`: facts **(E1)–(E7)**; Lemma **`A7:design`** (i)–(iii); Lemma **`A7:improve`** with steps
  **(C.1)–(C.10)** (`A7:C1`, `A7:C2`, `A7:C3`, `A7:C5`, `A7:C6`, `A7:amp1`, `A7:amp2`), good event `𝒢_n`
  (a), (c), (d) and consequences (b), (e), (f), (g); paragraphs C2(i), C2(i′), C2(ii), Converse.
- `A7:s-search`, `A7:s-visit` (first three paragraphs: display, (V½), (V0)).
- From Appendix A6 (Thm 4), cited by (In-1)…(In-4) and `A7:lemM`: `A6:def-island`, `A6:lem1`(b),(c), `A6:lem2`(P2),
  `A6:lem3`, `A6:lem4`(a), `A6:lem5`, `A6:lem6`(a),(c), `A6:lem12`, paragraph "The event of part 4".

### 1.5 NOT depended on (free for Theory)
`A7:s-const` (comparison of constants), Proposition `A7:propX`, "What the design shows", "The class `s₀ = 1`",
"Sufficient conditions for (V0)", "Three consequences for the reading of C2(ii)", the "In words" paragraphs, all
`\todo` notes.

## 2. Heavy steps foreseen
1. **`A7:lemM` + "Joint measurability"**: joint measurability of the run in (data, calibration, stream). Thm 4's
   Lean has it in (calibration, stream) at fixed data (`A6:lem12`); the extension to the data is new.
2. **T(3) claim**: first-visit time, Markov property at a fixed time given the orders, domination (`A7:dom`);
   needs (In-3) in a form that exposes the path of the `L+5` terminal rounds.
3. **T(2)**: the stage recursion uses `A7:FK` at every intermediate stage `t < T` (not only at `t = T`).
4. **`A7:FK` for an arbitrary function of the terminal record** (`e`, `V e`, `1 − V`), if Thm 4's Lean has the
   concrete identity only for `h_j`.
5. **`A7:improve`**: (C.1) exact one-addition identity on the closed-form score, (C.4)(d) Gaussian union bound over
   design-measurable unit vectors, (C.7)–(C.9); and **`A7:design`** (ii) for all `p²` pairs.

## 3. Where Lean will be shorter than the paper (same skeleton, same lemmas, same roles)
- **`A7:design`, Steps 1–3**: Lean will derive the sub-exponential Bernstein step from the library lemmas already
  proved for Theorems 1–2 (`Design/B1`, `B2`, `LDes`, `Probability/SubExp`) instead of citing Vershynin 2.5.2, 2.7.7,
  2.8.3. Consequence: the explicit constant `C_D`, the index `n_D` and the bound `4/n` may come out with different
  numerical values. The theorem and corollary only need `P*(𝓔_n^c) → 0` and `P*(𝒢_n^c) → 0`. **Please do not make any
  statement in the main text depend on the specific values `4/n + 2/log²n + 2/log n`, `C_D` or `1/128`.**
- **T(3)**: Lean states the explicit `U = (RN)⁻¹ Σ V_i e_i` (the paper's "there is a random variable `U`").
- **T(4), T(5), C1(a), Converse of C2(ii)**: deterministic lemmas on finite sets of models.
- **Guarded delivery**: the generic inclusion `C_n ∩ E^g ⊆ E` (as in Thm 4).
- **Launch event**: Lean's launch event uses Thm 4's valid data (every column non-constant, `p` = retained
  dimension). Deviation D-T5-1, pending HQ ruling; on that event the `s₀ = 1` case of `rem:search` needs no
  probability bound.

## 4. If Theory must move a locked item
Tell HQ and the Lean manager first; the THM5 lead answers within the hour whether the Lean statement is affected.

## 5. v1 notes (after the CP1 freeze)
- **Cleared wording edits** (Pod 6 Q1, Q2, answered YES 17:55): explicit `4/n`-type values → "→ 0" in C2(i) and
  `A7:s-search`; guarded delivery cites `A6:guard`/S6. Commit-B routes B1, B5: YES; B2 (polarisation): fits Lean, the
  Lean proof of `A7:design` already exists on the current single-predictor route (either paper route is fine).
- **Now also locked:** `A7:design`(i) in the explicit form "for `n ≥ n_D`, probability of a constant column `≤ 4/n`
  under A1, A3, A4" is a Lean main (`thm_bridge_retained`, HQ change): keep an explicit bound of this form available
  in the appendix lemma (the main text need not show it). This supersedes the v0 request about `4/n` for THIS lemma
  only; `2/log²n + 2/log n`, `C_D`, `1/128` stay free.
- **Paper-side remark (not a lock):** `04` l.815–816, "On the event that `S₀` lies inside one block, `S₀ ∈ Sc`" needs
  `|S₀| ≤ K` (P2 scores block submodels of size at most `K`); the appendix has it ("`n ≥ 2s`"). Lean states
  `2|S| ≤ n` explicitly. A half-sentence in the remark would align the two.
- **Declared restriction to mention in the manuscript's Lean-correspondence note (HQ ruling):** the formal claim
  covers only data sets with no constant raw column; at `S₀` the excluded mass is at most `4/n = o(r_n)`.
