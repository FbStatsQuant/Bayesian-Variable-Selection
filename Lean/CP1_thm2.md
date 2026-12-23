# Checkpoint 1: Theorem 2 statement (Lean)

**Note (2026-12-22).** The mains now live in `SmcBvs/ThmS/Proof.lean`; build states below are the CP1 record. Every main is proved; the current check of all mains is `REVISION_2026-12.md`.

**SIGNED by HQ (owner delegation), 2026-12-07, at 6d60bb7c.** Q1 Corollary 1 in scope (MAINS); Q2 D-S1, D-S2 approved;
Q3 R1–R4 approved (no signed constant, index, quantifier order or hypothesis may change). Allowed: D-S3 = `3 ≤ n` in
items 2–3 of Thm 2 and (iii) of Cor 1, only if needed (not taken so far).

Task THM2 (owner order 2026-12-07). Task lead: Opus 5.5 (Claude Personal, high). Branch `lean/thm2`.
Signed text: `Theory_work/Dept/t2/THM2.md` §1–§2 (verbatim `phase1/PROPOSAL_FINAL.md` §1.1–§1.4, ledger rows
L-01 … L-07), signed by the owner 2026-12-06. Human proof: `THM2.md` §3–§4. Lean file:
`Lean/SmcBvs/ThmS/Statement.lean` (main declarations `SmcBvs.thm_th_select`, `SmcBvs.cor_fixed_effects`).

Build state: see §4 (single-file check `lake env lean SmcBvs/ThmS/Statement.lean`; two `sorry`, the two main
declarations).

## 0. The Lean statement

```lean
theorem thm_th_select (s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel s A < Cβ) :
    -- 1. (a) and (b) in probability, with every starting index shown
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        (∀ n : ℕ, max (nWindow tr s A L cψ) nε ≤ n →
          P n {D | Exceptional D ∨ Kε * rN n < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
              ≤ ENNReal.ofReal ε ∧
          P n {D | Exceptional D ∨ ∃ j ∈ Jsel tr φ Cβ n, Kε * rN n < 1 - pip D j}
              ≤ ENNReal.ofReal ε) ∧
        (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nε) ≤ n →
            P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε)) ∧
    -- 2. (a): `J_n = ∅` gives posterior probability 1 on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    -- 3. (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) ∧
    -- 4. (b): expectation bound and HPM = MPM = S₀
    (∃ CE : ℝ, ∃ nE : ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nE) ≤ n →
            OuterExpLE (P n) (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal (CE * rN n)) ∧
            ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
              (∀ D, ¬ Exceptional D → IsHPM D (hpm D)) →
              P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n}
                ≤ ENNReal.ofReal (2 * CE * rN n))
```

Reading: for the fixed constants `s, A, L, c_ψ, κ̄, φ, C_β` (with `C_β > C_sel(s,A)`), (1) for every `ε > 0` there
are `K_ε`, `n'_ε`, chosen **before the law** (so depending only on `ε` and the constants), such that for every
sequence of laws satisfying A1–A6, `1 ≤ s₀ ≤ s` and A7′(a): at every `n ≥ max{n_{C_q+1}, n'_ε}` the failure events
of (a) have probability at most `ε`, and if A7′(b) holds from `n_β` on, at every `n ≥ max{n_{C_q+1}, n_β, n'_ε}` the
failure event of (b) has probability at most `ε`; (2), (3) are the two deterministic clauses; (4) there are `C_E`,
`n_E`, chosen before the law, with the expectation and HPM/MPM bounds at every `n ≥ max{n_{C_q+1}, n_β, n_E}`.

Corollary 1 (`cor_fixed_effects`) is stated in the same file; **signed by HQ at CP1** (Q1: in scope, in MAINS).

## 1. Fidelity table

`THM2.md` line numbers (file at 328f5f98). Lean paths under `Lean/SmcBvs/`. `St` = `ThmS/Statement.lean`.

| # | Signed clause (abridged only by "…") | Lean form | Deviation |
|---|---|---|---|
| 1 | l.24–25 Data: "$(x_i,y_i)$, $i\le n$, are i.i.d. copies of $(x,y)$, $x\in\mathbb R^p$ in original units ($p$ is the raw dimension). $p$ and the law of $(x,y)$ may depend on $n$." | `TruthSeq` (`Model/Truth.lean:19`), `Data n (tr.p n)`, `TruthSeq.iidLaw` (`Truth.lean:75`) via `GaussianLinearModel.law` | none (as Thm 1, `CP1.md` #1–3) |
| 2 | l.26–28 Truth: $y=\alpha^*+x^\top\beta^*+\varepsilon$, $S_0=\operatorname{supp}\beta^*$, $s_0=\lvert S_0\rvert$, $\zeta_j$, $b_j:=\lvert\beta^*_j\rvert\operatorname{sd}(x_j)/\sigma_*$, $b_{\min}:=\min_{j\in S_0}b_j$ | `TruthSeq.rowLaw`, `S0`, `zeta`, `beff` (`Truth.lean:41,53,63,70`); `b_min` enters only through A7′(b), written `∀ j ∈ S0, …` (#17) | none |
| 3 | l.29–31 Posterior: data set ($n\ge3$), non-constant response, $p_{\rm ret}\ge2$; drop constant predictors; $X$ centred, columns scaled to squared norm $n-1$; $\tilde y$ the same | `retained`, `pret`, `Xstd`, `ystd` (`Model/Data.lean:45,48,67,70`; `ssd` divisor `n-1`) | none (as Thm 1 #5–6). The clauses of the theorem hold for every `n`; at `n ≤ 2` they are either trivial or about non-excluded data sets with the same formula (stronger) |
| 4 | l.31–32 $\lvert S\rvert\le K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$ | `Omega`, `capK` (`Prior/ModelPrior.lean:23,34`) | none |
| 5 | l.33 working model: $\tilde y\mid S,\beta_S,\sigma^2\sim N_n(X_S\beta_S,\sigma^2I_n)$, $\beta_S\mid S,\sigma^2\sim N(0,n\sigma^2(X_S^\top X_S+I)^{-1})$, $\sigma^2\sim\mathrm{IG}(0.01,0.01)$ | `lik`, `slabDens`, `igDens a0 b0` (`Posterior/Basic.lean:32`, `Prior/Slab.lean:29–39`) | none (as Thm 1 #9–11; the Thm 1 `v` is the signed $\sigma^2$ on the standardised scale) |
| 6 | l.34–35 prior $\propto1/\binom{2p_{\rm ret}-1}{\lvert S\rvert}$ on $\lvert S\rvert\le K$ | `wPrior`, `varpi`, `modelPrior` (`ModelPrior.lean:20,26,38`): $w(k)=1/(2\binom{2p-1}k)$, normalised on Ω | none |
| 7 | l.36–39 $\Pi(S\mid D_n)$ the exact marginal posterior; a set containing a dropped predictor has probability 0 | `postModel D S := postProb D (fun S' _ _ => S' = S)` (`St`); `postProb` = Bayes formula (`Basic.lean:49`), `postNum` sums over `Omega D` only, so every set outside Ω (dropped predictor or `|S| > K`) has mass 0 | none. Version choice D3 of Thm 1 (Bayes formula pointwise in the data; closed form `post_model_eq`, `Dist/LemmaX/P1.lean:48`, proved) |
| 8 | l.40 $\mathrm{PIP}_j=\Pi(j\in S\mid D_n)$ | `pip D j := postProb D (fun S _ _ => j ∈ S)` (`St`) | none |
| 9 | l.40 $\mathrm{HPM}=\arg\max_S\Pi(S\mid D_n)$ (any tie rule) | `IsHPM D S := ∀ T, postModel D T ≤ postModel D S` over all `T : Finset (Fin p)`; a tie rule is any `hpm : Data → Finset` with `IsHPM D (hpm D)` on non-excluded `D`; item 4 quantifies over **every** tie rule | none |
| 10 | l.41 $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$ | `mpm D := univ.filter (1/2 < pip D ·)` (`St`) | none |
| 11 | l.42 $r_n:=\sqrt{\log n/n}$; $t_{n,p}:=\sqrt{\log(p\sqrt n)/n}$; $P^*,E^*$ under the truth | `rN`, `tNp` (`St`); `P n` (= `tr.iidLaw n` by A1); `E*` is the outer expectation `OuterExpLE` (`St`) | **D-S1** (reading, §1.1 below) |
| 12 | l.43–45 other data sets count as failures in every probability; loss $1-\Pi$ set to 1 on them in every expectation; "defined posterior" | `Exceptional D` (`Data.lean:52`) in every failure event; `lossExact` = 1 on `Exceptional D` (`St`); "defined posterior" = `¬ Exceptional D` | none |
| 13 | l.46–48 [Δ1] $j_0(k):=\lceil(2A+1)k\rceil+1$, $C_*(k,A):=2k+3[Aj_0(k)+k+\log(j_0(k)+1)+1]$, $c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}$, $C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$, $C_q:=2(s(A+2)+4)/\log2$ | `j0sel`, `Cstar`, `c0sel` (fold of `max` from 0 over `Icc 1 s`), `Csel` (`St`); `Cq` (`Design/B2.lean:25`, the same formula as Thm 1) | none. `c0sel` = the max for `s ≥ 1`; with `s = 0` the theorem's hypotheses are unsatisfiable (`1 ≤ s₀ ≤ s`), so the value at `s = 0` is irrelevant |
| 14 | l.49 "$n_{C_q+1}$ is the index from which A4 and A5 hold on sets of at most $(C_q+1)\log n$ predictors" | `nWindow tr s A L cψ := sInf {m | ∀ n ≥ m, SubGaussianAt tr L (Cq s A + 1) n ∧ NoNearCollinearityAt tr cψ (Cq s A + 1) n}` (`St`; window predicates `ThmD/Companion.lean:32,38`) | none (least such index; nonempty under A4, A5) |
| 15 | l.53 "Assume A1–A6 with $1\le s_0\le s$, and A7′(a)" | `SelAssumptions tr P s A L cψ κbar φ` (`St`): fields `gl, sparse, s0_pos, dim, subg, nec, snr, floor` = A1, A2, `1 ≤ s₀` (every `n`), A3, A4, A5, A6, A7′(a); `0 < φ ≤ 1` as theorem hypotheses | A3 with D1 of Thm 1 (only `n ≥ 2`; stronger) |
| 16 | l.53 "Fix a constant $C_\beta>C_{\rm sel}(s,A)$." | `(hCβ : Csel s A < Cβ)` | none (strict) |
| 17 | l.124 A7′(b): $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$; $n_\beta$ the least integer such that (b) holds at every $n\ge n_\beta$ | `BetaMinAt tr φ Cβ n := ∀ j ∈ S0 n, Cβ * tNp n (p n) ≤ φ * beff n j` (`St`); the theorem takes **any** `nβ` with `∀ n ≥ nβ, BetaMinAt …` | none. Equivalent to `φ b_min ≥ …` since `S₀ ≠ ∅`. Any valid `nβ` (not only the least) is a stronger theorem; the least one is an instance |
| 18 | l.124 A7′(a): $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, fixed $\varphi\in(0,1]$; $j_0:=\lceil(2A+1)s_0\rceil+1$ | `SmallSetFloor tr A φ` (`St`): `∀ n J, Disjoint J (S0 n) → J.card ≤ j0sel A (S0 n).card → φ² ≤ lambdaMin (corrMat tr n (S0 n ∪ J))`; `0 < φ ≤ 1` hypotheses | none (`lambdaMin` = Rayleigh infimum, Thm 1 D2; equal to the least eigenvalue, `LinAlg/LambdaMinEig.lean`). Holds at every `n`, as the row says (no onset) |
| 19 | l.118–123 A1–A6 (L-01 … L-06) | `GaussianLinearModel`, `Sparsity`, `Dimension`, `SubGaussian`, `NoNearCollinearity`, `BoundedSNR` (`Assumptions/Basic.lean`), exactly Thm 1's (`CP1.md` #2, #17–20; `CP1_v1.1.md` for A6) | as Thm 1 (D1) |
| 20 | l.56–57 (a): $J_n:=\{j\in S_0:\varphi b_j\ge C_\beta t_{n,p}\}$, deterministic; $\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n)$ | `Jsel tr φ Cβ n` (`St`); item 1, first event `{Exceptional D ∨ Kε r_n < 1 − postProb D (J_n ⊆ S)}` | none |
| 21 | l.57 "hence $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$" | item 1, second event `{Exceptional D ∨ ∃ j ∈ J_n, Kε r_n < 1 − pip D j}` (= `max_{j∈J_n}(1−PIP_j) > Kε r_n`; empty max = 0) | none |
| 22 | l.58 "If $J_n=\emptyset$, then $\Pi(S\supseteq J_n\mid D_n)=1$ on every data set with a defined posterior." | item 2 (for every truth and every `n`, no assumption needed) | none (stronger: no assumption) |
| 23 | l.59–61 (b): A7′(b) with this $C_\beta$ from $n_\beta$ on; along $n\ge n_\beta$, $1-\Pi(S_0\mid D_n)=O_P(r_n)$ | item 1, third conjunct | none |
| 24 | l.62–63 "on every data set with a defined posterior $\max_{1\le j\le p}\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}\rvert\le1-\Pi(S_0\mid D_n)$" | item 3 (every truth, every `n`, every `j`; no assumption needed) | none (stronger: no assumption, every `n`) |
| 25 | l.63–66 "there are $C_E$ and $n_E$, depending only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such that for every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$: $E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$ and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_Er_n$" | item 4: `∃ CE nE` before `∀ tr P` (dependence by quantifier order); `OuterExpLE (P n) (ofReal ∘ lossExact) (ofReal (CE r_n))`; HPM/MPM as `P n {Exceptional ∨ hpm ≠ S₀ ∨ mpm ≠ S₀} ≤ 2 CE r_n` for every tie rule `hpm` | **D-S1**, **D-S2** (§1.1) |
| 26 | l.68–71 Meaning of $O_P$: for every $\varepsilon>0$ there are $K_\varepsilon,n'_\varepsilon$ depending only on $\varepsilon$ and the constants, such that the probability of a failure (an excluded data set, or a loss above $K_\varepsilon r_n$) is at most $\varepsilon$: in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$ | item 1: `∀ ε > 0, ∃ Kε nε, ∀ tr P, SelAssumptions → …`; one pair `(Kε, nε)` serves (a) and (b) (the text says "there are $K_\varepsilon$, $n'_\varepsilon$ … in (a) … in (b)") | none |
| 27 | l.79–83 Corollary 1; note 8 | `cor_fixed_effects` (`St`): (i) under A3 and `b_min ≥ b̲`, A7′(b) with `C_β = C_sel+1` at every `n ≥ n*` (so `n_β ≤ n*`); (ii) `O_P` form of (b) and (iv) expectation and HPM/MPM, each **from the actual `n_β`** (any index from which A7′(b) holds with `C_β = C_sel+1`); (iii) the PIP inequality deterministically on every defined posterior (no onset); `K_ε, n'_ε, C_E, n_E` before `b̲` and the law, so `C_E, n_E` depend on `(s,A,L,c_ψ,κ̄,φ)` (note 8); `nStar` = least `n ≥ 3` with `(C_sel+1)√((A+½)log n/n) ≤ φ b̲` | **signed** (Q1 yes). Revised after Astra's read (B1, B2, M1)
| 28 | l.90–114 Notes 1–8 | not encoded (they travel with the statement but are not clauses of Theorem 2; brief: target = parts (a), (b)). Note 7's choice of `K_ε` is how the proof will produce item 1 | scope (§1.2) |

### 1.1 Deviations, complete list

- **D1 (inherited from Thm 1)** A3 required only for `n ≥ 2` (the literal clause fails at `n = 1`). Weaker hypothesis,
  stronger theorem.
- **D2 (inherited)** `λ_min` is the Rayleigh infimum (equal to the least eigenvalue; proved).
- **D3 (inherited)** the posterior is the Bayes-formula version, pointwise in the data; its closed form (Lemma A.2) is a
  proved Lean theorem (`post_model_eq`), not an assumption.
- **D-S1 (reading of `P*`, `E*`; new for `E*`)** `P*` of an event is the outer measure (Thm 1 L-3): upper bounds on
  failure events carry no measurability side condition, and `P*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_Er_n` is stated as
  "the failure event has outer probability `≤ 2C_E r_n`", which implies the displayed lower bound for the inner (hence
  for the ordinary) probability. `E*` of the loss is the outer expectation: a measurable `g ≥ loss` with
  `∫ g dP* ≤ C_E r_n`. If the loss is measurable (it is, by the closed form; not needed for the statement) this is the
  plain expectation bound. Neither reading weakens the signed text.
- **D-S2 (tie rules)** "HPM (any tie rule)" is encoded as: the bound holds for **every** function `hpm` choosing a
  maximiser of `Π(· ∣ Dₙ)` over all subsets of `[p]` on each data set with a defined posterior (its value on excluded
  data sets is irrelevant: they are failures).

### 1.2 Scope items (not deviations)

- **S1 (notes).** Notes 1–8 of §1.4 are not encoded. Notes 3, 5 have proofs in `THM2.md` Step 8 and could be added as
  companion theorems later if HQ wants them (A.7 ingredients exist; see §3).
- **S2 (Corollary 1).** Signed by HQ (Q1 yes, in MAINS).

## 2. Astra's independent fidelity read

Astra 6.2 (`codex`, `gpt-6.2-astra`, reasoningEffort high), given `THM2.md` §1–§2 and the Lean sources only (not this
map), at commit b17ce78f. Full report: `plan/ASTRA_CP1_THM2_READ.md`.

**Verdict: MISMATCH, 7/10, for Corollary 1 only. Theorem 2: every clause MATCH or DEVIATION (equivalent forms and
strengthenings), no mismatch.** Non-vacuity: Astra gives a law satisfying every hypothesis of both declarations
(`p = 2`, independent Rademacher predictors, `β* = (1,0)`, unit noise, all constants 1; A7′(b) from some `n_β`) and finds
no definition that trivialises an event or a bound (`toReal`, `sInf ∅`, `x/0`, `log`, `fold max 0`, `lambdaMin` on an
empty index all checked).

| Astra point | Lead's resolution |
|---|---|
| **B1 (BLOCKING)** Cor. (i) omits A3; false at `n = 3, p = 64` | Fixed (605ead12, found by the lead in parallel): (i) takes `Dimension tr A` |
| **B2 (BLOCKING)** Cor. (ii)–(iii) start at `n*` instead of the actual `n_β ≤ n*` | Fixed (2a79fa95): the conclusions quantify over every index `n_β` from which A7′(b) holds with `C_β = C_sel+1`; (i) shows `n*` is such an index |
| **M1 (MINOR)** Cor. has the PIP inequality only in a comment | Fixed (2a79fa95): conjunct (iii) |
| **N1 (NOTE)** Theorem 2 accepts every valid beta-min start (includes the least) | No change: stronger; recorded in row 17 |
| **N2 (NOTE)** deterministic clauses drop the assumptions and extend to `n = 2` | No change: stronger; recorded in rows 3, 22, 24 |
| **N3 (NOTE)** `K_ε`, `C_E` carry no sign field | No change: they may be enlarged to `≥ 1` by the proof; no effect on meaning |

Re-check of the fixes by Astra: see §2.1.

### 2.1 Astra round 2 (re-check of the fixes, commit 2a79fa95)

**MATCH-WITH-LISTED-DEVIATIONS, 10/10.** B1, B2, M1 resolved; N1–N3 remain documented; no statement regression.
Report: `plan/ASTRA_CP1_THM2_RECHECK.md`.

## 3. Proof plan

### 3.1 Dependency graph (THM2.md §4 → Lean modules, new code under `SmcBvs/ThmS/`)

```
thm_th_select (ThmS/Proof)  = Part D Steps 1–6 (+ Step 7 for cor_fixed_effects)
├─ Step 1 L-SCALE reduction α=0, σ=1 (A1–A7′ preserved)       Scale/Basic (FULL) + A7′ transfer [ThmS/Reduce]
├─ Step 2 design event 𝒜_n, Lemma B.5 (o)–(vii)               Design/{B1,B2,BR,LDes} at window M = 1 (FULL for (o),(i),(ii),(iv));
│    (iii) F_λ single-set floor, (v), (vi) BM(c), C_β>C_sel ⇒ c > c₀ ≥ L_*      [ThmS/Design]  NEW ~250
├─ Step 3 posterior = fixed-design posterior on 𝒜_n          noiseData frame (Dist/LemmaX/Defs; definitional), const_y_null
├─ Step 4 Fubini over design × noise, (D.1)                    Dist/Dist1/{Prod,Meas} (iidLaw_apply, meas_postNum)  [ThmS/Integrate] ~200
├─ Steps 5–6 Markov, O_P unwinding, PIP, HPM/MPM               Lemma A.6 [ThmS/Summaries] NEW ~150
└─ Theorem FD (Part C)                                          [ThmS/FD/*]  NEW ~2000
     ├─ contrast coords, ℓ-ratios (C.1 display)               Dist/LemmaX/{Contrast,P1,Moment} (FULL)
     ├─ C.1 χ² facts: (a) 2d+3x form, monotone in d; (b) truncated mgf from the projection mgf   [FD/Chi] ~90
     ├─ C.2 size tail in expectation: envelope (thmTa FULL), numerator (lemNum FULL),
     │       scale event (tails instead of Chebyshev), denominator with sign-adapted window (NEW, Taylor)  [FD/SizeTail] ~300
     ├─ good event G1–G4, C.3 (projection P_{S₀∪J}−P_{S₀} of rank ≤ |J|; union bounds)   [FD/Good] ~350
     ├─ C.4 consequences on 𝒢_n                                  [FD/OnGood] ~150
     ├─ C.5–C.6 supersets (built on A.4(b),(c),(e): SpectralCore/SpectralDet FULL)  [FD/Super] ~300
     ├─ C.7–C.9 underfitting, signal, assembly                    [FD/Under] ~400
     └─ threshold n₀ and Theorem FD                               [FD/Main, FD/Threshold] ~350
Part A: A.1, A.2, A.3(i), A.4 (a)–(e): FULL in Posterior/, LinAlg/, Scale/; A.5 (a)–(d): PARTIAL in Prior/Lemmas,
         Design/B2 (`mcut` at t = 0), Dist/LemmaX/SizeAux; A.6 NEW; A.7 only for note 3 (not needed).
Part B: B.1–B.3 FULL (Probability/SubExp, Design/B1, B2, LDes); B.4 replaced by Thm 1's E₀ event (BR) or ~40 lines.
```

Survey with file:line for every reuse claim: `Lean/plan/THM2_REUSE.md` (Sonnet, read-only; to be spot-checked by
the workers who use each item).

### 3.2 Mathlib / repo coverage, gaps

| Item | Coverage | Gap |
|---|---|---|
| Closed form, smoother, determinant ratios (A.1–A.4) | proved in Thm 1 (`post_model_eq`, `Msmooth_*`, `Dfac_ratio_*`; rank-one updates replace interlacing) | none |
| Design event (B.1–B.3, B.5 (o),(i),(ii),(iv)) | proved in Thm 1 at the window `q_n(M)`; `M = 1` gives `q_n` of THM2 with the same `C_q`, `c₁`, `c₂`, `n_B` | single-set version of `gram_floor` for (F_λ) from A7′(a); arithmetic `|S₀∪J| ≤ q_n`; BM(c) |
| χ² laws | only mgf-characterised (`ChiSqMgf`, `chiSqMgf_proj`, `laurentMassart_*`) | C.1(a) in the signed constants `2d+3x`, monotone in `d`; C.1(b) from the projection mgf (no χ² density needed) |
| Size tail (C.2) | envelope, numerator, contrast marginals proved (`thmTa`, `lemNum`) | expectation assembly; **denominator with the sign-adapted window** (Thm 1's `den_analytic` loses `n^{o(1)}`, not enough for `r_n`) |
| Good event, supersets, underfitting (C.3–C.9) | linear algebra proved; Lemma X's Bayes-factor route too lossy (`υ_n → 1` is needed) | built new from A.4 lemmas, the main bulk |
| Fubini design × noise | `iidLaw_apply`, `noiseEquiv`, `meas_postNum` (Thm 1) | expectation form; measurability of `J^samp` slices |
| `O_P`, PIP/HPM/MPM | none | Lemma A.6 + Markov unwinding |

### 3.3 Proof-route deviations planned (statement unchanged; each goes to `DECISIONS.md` when taken)

- **R1.** Lemma B.4 and the energy bound (E) via Thm 1's event `E₀` (Lemma BR, `Design/BR.lean`) with `M_E = 2κ̄`
  instead of `2s²κ̄/φ²`; the design-event probability gains `e^{−n/(576L⁴)}` (already inside `5p e^{−c₂n/L⁴}` in
  Thm 1's `EdesPlus_prob_sample5`). Same conclusions, existence constants only.
- **R2.** Lemma C.2's scale event by exponential tails (`tail_N1` + Gaussian tail of `μᵀe`) in place of Chebyshev;
  the displayed constant `(8+24M)/(n−1)` becomes another `O(n^{-1/2})` term. `C_T` is an existence constant.
- **R3.** Cauchy interlacing replaced by rank-one updates and principal-submatrix Rayleigh bounds (already done in
  Thm 1).
None changes a constant or an index of the signed statement (`C_sel`, `C_q`, `j₀`, `C_*`, `n_{C_q+1}` are used as
signed; `C_E`, `n_E`, `K_ε`, `n'_ε` are existence constants).

### 3.4 Effort, staffing, questions

**Size.** ~3,300 new Lean lines (survey estimate; Part C ≈ 60%). Thm 1 took ~18k lines; this is a mid-size task.
**Effort:** about 25–40 agent-days serial; with 4–5 parallel workers on disjoint files, about 1.5–2.5 weeks
wall-clock, NOTS builds permitting.

**Split (≤ 8 agents besides the lead, each owning its files):**
- W1 (Opus, high): Part C core C.5–C.9 + Theorem FD (`ThmS/FD/{Super,Under,Main}`), the hardest bulk.
- W2 (Sonnet): C.1 + good event G1–G4 + C.3–C.4 (`ThmS/FD/{Chi,Good,OnGood}`).
- W3 (Opus or Sonnet): C.2 size tail in expectation incl. the sign-adapted denominator (`ThmS/FD/SizeTail`).
- W4 (Sonnet): Part A gaps A.5, A.6, Part B glue B.5 (iii),(v),(vi), constants Δ1 (`ThmS/{Summaries,Design,Consts}`).
- W5 (Sonnet): Part D Steps 1–7, Fubini/integration, O_P unwinding (`ThmS/{Reduce,Integrate,Proof}`), after the
  interfaces of W1–W4 are fixed by the lead (lead-fixed statements, as in Thm 1).
- Haiku: build runs on NOTS (Slurm), sorry/axiom audits.
- Astra: CP1 fidelity read now; later the hardest stuck obligation if any. Sol-2: stuck lemmas; CP3 auditor.
  Neon-2: Mathlib API search / alternatives; CP3 auditor.

**Questions for HQ.**
- **Q1.** Corollary 1: include (`cor_fixed_effects`, stated in §0's file)? Cost ≈ 60–100 lines after (b) (Step 7: the
  monotonicity of `log n/n` and `log(p√n) ≤ (A+½)log n`). Lead's recommendation: **yes**.
- **Q2.** Approve D-S1, D-S2 (readings of `P*`, `E*`, tie rules) and the inherited D1–D3.
- **Q3.** Approve proof-route deviations R1–R3 (statement unchanged).

## 4. Build record

- 2026-12-07, desktop single-file check under the department lock (`lake env lean SmcBvs/ThmS/Statement.lean`,
  Thm 1 oleans): compiles; exactly two warnings, `declaration uses 'sorry'` at `thm_th_select` and
  `cor_fixed_effects`. `SmcBvs.lean` imports `SmcBvs.ThmS.Statement`; `scripts/check.sh` MAINS gains
  `SmcBvs.thm_th_select` (and `SmcBvs.cor_fixed_effects` if Q1 is yes). NOTS `check.sh --allow-sorry` runs once
  `/scratch/fb31/smc_lean/READY` exists.

## 5. Delivery (owner order relayed by the manager, 2026-12-07)

Never merge to main. After CP3 and the freeze (tag `lean-thm2-original`; provenance in `Lean/ARCHIVE_TAGS.md`): push
`lean/thm2` and the tag to origin; report to the manager the branch + SHA, the `check.sh` output, `#print axioms` for
each main theorem and the NOTS scratch path. HQ reruns `check.sh` on NOTS and merges.

## 6. Staffing update (owner, relayed 2026-12-07; replaces §3.4's split where it differs)

Proof workers are Opus 5.5 on Claude Personal (effort high); no new Sonnet/Haiku workers (W4, already running on
Sonnet with elementary items, finishes its current task and is not relaunched). Cap ≤ 9 agents incl. the lead.
External seats: Astra + Sol-2 only (Neon-2 retired, never launched here). CP3 auditors: Sol-2 + Astra, independent.

## 7. End game (HQ order relayed 2026-12-07; replaces §5's sequence where it differs)

Full proof → NOTS `check.sh` final → CP3 (Sol-2 + Astra, independent) → if CP3 passes, freeze at once (tag
`lean-thm2-original`, pushed; provenance in `Lean/ARCHIVE_TAGS.md`) → report to the manager. No separate HQ pass before
the freeze; HQ reruns `check.sh` at the joint merge. `lean/thm1` (Thm 1 size clause) is merged into `lean/thm2` only if
THM2 uses the updated Thm 1, and only after telling the manager (THM2 does not use Thm 1's statement).

## 8. CP3 start (manager, 2026-12-07)
CP3 started at 70b61d4b (Sol-2 + Astra, independent) before the NOTS run, on conditions: (1) freeze only after BOTH
auditors pass AND NOTS `check.sh` final passes; any source change forced by the NOTS build is re-checked by both
auditors before the freeze. (2) NOTS: THM1 lead's `/scratch/fb31/smc_lean/env.sh` (sets `CURL_CA_BUNDLE`), shared
packages, own `thm2/` checkout, 1 Slurm job, ≤ 16 cores. (3) Joint merge: once `lean-thm1-original` exists, merge it
into `lean/thm2`, run `check.sh` final on the combined tree, tag `lean-thm2-original` on the combined commit if ready
in time (else on the Thm 2 commit and tell the manager); report any merge conflict in `Lean/SmcBvs/` before resolving.
(4) T2-8 accepted as recorded. New Claude agents on CT only.
