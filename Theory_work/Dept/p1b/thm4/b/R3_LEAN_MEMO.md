# R3 Lean memo: random calibration, kernel first (commit B, Pod 4)

Patch: `b/R3.patch` (1 hunk, base l.759–802 → 36 lines). It applies on its own to the A6 of `0710e3b5` and is disjoint from `b/R4.patch`.
Lean read at `origin/lean/thm4` = `01a6244c1`.

## 1. What changed in the paper (A6 line numbers at 0710e3b5)

**One kernel, defined once** (in `\paragraph{Parts 1--4.}`, l.759–769 → l.759–767):
$\mathcal K(\mathfrak c,E):=\P(\Psi(\mathfrak c,U)\in E)$, the law at a fixed calibration of a quantity $\Psi$ of Lemma `A6:lem12` or a vector of them.

Lemma `A6:lem1`(b), applied to the bounded composition $h(\mathfrak c,\Psi(\mathfrak c,U))$, gives two facts once:
- $\mathfrak c\mapsto\int h(\mathfrak c,y)\,\mathcal K(\mathfrak c,dy)$ is measurable;
- it equals $\E[h(\mathcal C,\Psi)\mid\mathcal C]$, so $\mathcal K(\mathcal C,\cdot)$ is the conditional law.

Each later use is then "Lemma 1(b) applied to $\mathcal K$":

| Use | Base | New |
|---|---|---|
| Moments and tails of Parts 1–3 | display of the three "statement forms" $\E g(\mathfrak c,U)\ \{=,\le,\pm\le\}\ \beta(\mathfrak c)$ plus the list of integrands (l.761–769) | "every statement … evaluates or bounds … such a mean for $\Psi$ the vector of the $W_r$, the $\widehat{\mathrm{PIP}}_{r,j}$ and their pooled versions", with the same boundedness reason and the variance route kept: $\E(W_\ast-1)^2\le V$ together with $\E W_\ast=1$, as in Lean D-T4-11. $h$ may depend on $\mathfrak c$, which covers thresholds such as $\varepsilon_\ast$. |
| Compulsory misses, `\emph{The event of Part 4.}` (l.771–775 → l.769–773) | "$\P(B_S^1\mid\mathcal C)=\dots$ by the above applied to the indicator" | "With $\Psi=\mathbf 1_{B_S^1}$, Section `A6:part4` gives $\mathcal K(\mathfrak c,\{1\})=\{1-\pi_0(S)\}^D$", and $\Psi=\mathbf 1_{\bigcap_rB_S^r}$ for independent islands. The head, the definition of $B_S^r$ with its measurability (Lemma 12), the inclusion $\{S\notin\Sc\}\subseteq B_S^r$ and the HPM-implication sentence (a lock span) are verbatim. |
| Part 5 set-up (l.777–781 → l.775–779) | "so the paragraph ``Parts 1--4'' applies to that run." | The same, plus "with kernel $\mathcal K_N$". The rest is verbatim. |
| Tails, (a)–(c) (l.783–795 → l.781–789) | "By Lemma 1(b) and \eqref{A6:e-tail} at each fixed calibration with $\tau$ stages," then a 3-line display | "$\P(F_N\mid\mathcal G)=\mathcal K_N((\mathcal G,N),(s,\infty))\le2R(p+1)e^{-2Ns^2/(M^2(T(\mathcal G)+1))}$ a.s." The two rate bounds hold conditionally in the same way. Then, inline: "integrating over $\{T(\mathcal G)=\tau\}$ gives $\P(F_N\cap\{T=\tau\})\le\P(T=\tau)\cdot2R(p+1)e^{-2Ns^2/(M^2(\tau+1))}$". **The Borel–Cantelli step on the slice $\{T(\mathcal G)=\tau\}$ and the sum over $\tau$ are verbatim.** (b) reuses the event of Part 4 ($B_N:=B^1_{\mathrm{HPM}}$) instead of redefining it. (c) and the "probability one iff conditional probability one" sentence are verbatim. |
| Conditional limit, (d) (l.797–802 → l.791–794) | $Q_N^g$ defined as a law, then "Lemmas 12 and 1(b), applied to $\mathbf 1_E(\tilde V_N)$, show that $g\mapsto Q_N^g(E)$ is measurable and $\P(\tilde V_N\in E\mid\mathcal G)=Q_N^{\mathcal G}(E)$" | "$Q_N^g:=\mathcal K_N((g,N),\cdot)$ with $\Psi=\tilde V_N$: the law of $\tilde V_N$ computed from the calibration $(g,N)$ and streams with the law of $U^{(N)}$." Measurability and the conditional-law property are inherited. The symbol $Q_N^g$ and its defining phrase are kept (lock list §1.3), and the convergence and pooled sentences are verbatim. |

**Unchanged:** `\paragraph{Spaces.}`, Lemma `A6:lem12` (statement and proof, including the measurability induction A7 cites), all paragraph heads (`Spaces`, `Parts 1--4`, `\emph{The event of Part 4.}`, `Part 5`), every label, the 16 environments, the 13 labelled displays, the 55 `lean_cited.txt` strings and the 62 `lockspans.txt` strings. Lines outside l.759–802 are byte-identical.

**Notation.**
- The kernel is written $\mathcal K$, not $K$: plain $K$ is the model-size cap (lock list §1.3), and $\mathbf K_\varphi$, $\mathbf K_T$ are the MCMC kernels.
- The quantity is written $\Psi$, not $F$: $F$ is the test function of "Weak convergence and normal laws", and $F_N$ is the event of Part 5.
- $\mathcal K$, $\mathcal K_N$ and $\Psi$ are new, local to §`A6:random` and not used elsewhere in A6, A7 or the sections.

## 2. TeX lines saved
**−8** (863 → 855), within the planned −8..−12.

The scratch build was 0 errors, 0 undefined references, 0 undefined citations, 0 multiply-defined labels; pages are in §7.

## 3. Lean impact, by module and declaration
The paper now has the structure `RandomCalibCore` already had.

- **`RandomCalibCore`:** no change.
  - The kernel $\mathcal K(c,\cdot)$ is `(P.map U).map (fun u => V (c,u))`. `measurable_condLaw` gives measurability in $c$, and `disintegrate_condLaw` the conditional-law identity.
  - "Lemma 1(b) applied to $\mathcal K$" is the private `measure_section` / `map_pair_restrict`, consumed by `condProbLE_of_indep`, `condMeanLE_of_indep`, `condMeanEq_of_indep` and `condAbsMeanLE_of_indep`.
  - The slice step is `ae_tendsto_zero_of_random_exp_tail`, on fibres `T_fn ⁻¹' {τ}`. (b) is `ae_eventually_not_of_random_geom_tail`.
- **`RandomGuardBridge`:** no change.
  - Parts 1–4: `random_calib_fixedN_of_fixed`, `random_means`, `random_weight_bounds` (which keeps the $\E(W-1)^2$ & $\E W=1$ route), `random_pip_*`, and `scoreI` / `random_score_bounds` for $B_S^r$ with outer measure.
  - Part 5: `random_calib_asymp_of_fixed` ((a) rates by `condProbLE_of_indep`; (d) by `measurable_condLaw` + `disintegrate_condLaw`) and `limits_of_rate`.
- **`Part5Bridge`:** no change. `condLawIsland_clt`, `condLawPool_clt` and `random_calib_part5d_clt` already state "$Q_N^g\Rightarrow$" for every $g$.
- **`Statement` / `Proof`:** untouched. `condLawIsland` and `condLawPool` are $Q_N^g$, i.e. $\mathcal K_N((g,N),\cdot)$ pushed through $\tilde V_N$, which is the same object.
- **`GlueStreams`:** docstrings name `random_calib_asymp_of_fixed` and `random_calib_part5d_clt`. Unchanged.
- Restated, merged, or bypassed: **none**. Newly unused: **none**.
- **Comment refresh only.** `CP1_thm4.md` and `THEORY_HANDOFF` cite A6 lines for the variance route, $B_S^r$ and $Q_N^g$ (already stale after A). In the R3 file they are:
  - variance route: l.766;
  - $B_S^r$: l.769–773;
  - $Q_N^g$: l.791–792.

## 4. Estimated Lean-line delta
**0.** Optionally +5..+10 for a named wrapper (say `condLaw_integral_ae`: $\int h\,d\mathcal K(C)=\E[h(\Psi)\mid C]$ in integrated form) if the Lean Dept wants a one-to-one name for the paper's kernel sentence. It is not needed.

## 5. Lean-proof sketch of the new step
```lean
-- 𝒦 c := (P.map U).map (fun u => Ψ (c, u))                       -- the kernel, once
have hK  := measurable_condLaw (P.map U) hΨ                       -- c ↦ 𝒦 c E measurable
have hCL := disintegrate_condLaw P hP hC hU hCU hΨ                -- P({Ψ∈E} ∩ C⁻¹A) = ∫⁻_{C⁻¹A} 𝒦 (C ω) E
-- Parts 1–4: each fixed-calibration bound `hb : ∀ c, ∫ h d(𝒦 c) ≤ β c` ↦ condMeanLE/condProbLE_of_indep
-- Event of Part 4: Ψ = miss indicator, E := {S ∉ Sc} ⊆ miss (outer measure) ↦ condProbLE_of_indep
-- (a): hb from e-tail at (g,N); ae_tendsto_zero_of_random_exp_tail slices on glT ⁻¹' {τ}
-- (b): ae_eventually_not_of_random_geom_tail;  (d): Q_N^g = condLawIsland … = 𝒦_N((g,N),·); hclt g
```

## 6. Risks
- **Coverage of "every statement of Parts 1–4 is a mean under $\mathcal K(\mathfrak c,\cdot)$".** The base listed the integrands one by one. The new text names the vector ($W_r$, $\widehat{\mathrm{PIP}}_{r,j}$, pooled) and allows $h$ to depend on $\mathfrak c$. A reviewer should check each clause of Parts 1–3 against this, including calibration-dependent thresholds ($\varepsilon_\ast$, $\ell$) and the pointwise bound $0<W_\ast\le M_n$ (a probability-one statement).
- **Independence.** It holds for each run separately (each $U^{(N)}$ is independent of $\mathcal G$; the joint law across $N$ is arbitrary). Nothing in R3 conditions on the whole sequence $(U^{(N)})_N$. The slice-wise Borel–Cantelli step is kept verbatim. The slice display became an inline inequality with the same content (−2 lines). If a reviewer prefers the display, that costs +2.
- **Non-measurable events.** $\{S\notin\Sc\}$ and $\{\widehat{\mathrm{HPM}}\ne\mathrm{HPM}\}$ are handled as before: by inclusion into the measurable $B_S^r$ / $B_N$, with outer-measure reading D-T4-6/11. No change.
- **A7** cites "The event of Part 4" by name (kept), the measurability induction and Lemma 12 (untouched), and Lemma 1(b) freezing (untouched). No redirect is needed.
- **Cosmetic.** New source lines reach 195 characters (the base region's maximum was 182; the file already has lines of 197–268).
- **No FLAG.** No Lean lock-list item is removed or renamed.

## 7. Build (scratch copy, full paper)
Base (0710e3b5 A6): 179 pp, 0/0/0/0; app:thm4 p.128, A6:random p.142, A6:guard p.144, app:thm5 p.145. With R3: 179 pp, 0 errors / 0 undefined refs / 0 undefined cites / 0 multiply-defined; same page spans (the −8 source lines do not cross a page break).


**Note (LEAN_CORRESPONDENCE_B.md):** for the event of Part 4 the Lean proves $\P(	ext{no draw}=S)\le\{1-\pi_0(S)\}^D$ (`StreamMachine.island_draws_miss_le`), while the paper writes an equality, which is pre-existing (flag F3 there). The Lean delta of R3 is unchanged.
