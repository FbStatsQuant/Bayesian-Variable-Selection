Overall: Every assumption used by Theorem 1 (L-01–L-06) and Corollary 2(i) (L-09, L-10, and candidate L-03–L-06) passes credibility on valid Fundamental or verified Literature routes, the added model-size clause follows from the existing proof with no new assumption, and only minor wording and Lean-bookkeeping refinements remain.

## Summary of checks (protocol phase 1)

1. **Credibility routes and stand-or-fall record (Check 1).** All eight rows are copied verbatim from `Theory_work/LEDGER.md` and carry `passed` status; no row is added or changed, and no empirical test is proposed.
   - **L-01 (A1), L-03 (A3):** Valid on **Route F** (both are the protocol's own examples; A1 is the working likelihood's model, and $p\ge2$ fixes the proof domain). Neither depends on any literature item; items 1, 2, 5 are supporting only.
   - **L-02 (A2):** Valid on **Route L** (same form and strength). Stands on verified items **1** (Song & Liang 2015, (4), p. 950) and **3** (Narisetty & He 2014, Condition 4.3, p. 11) in `T2 phase 1 R1 CITE_VERIFY.md`; does not depend on item 4.
   - **L-04 (A4):** Valid on **Route L** (implied by a verified stronger condition). Stands on verified items **6** (Rudelson & Zhou 2013, Def. 1.5, Thm. 1.6) and **7** (Vershynin 2018, Prop. 2.5.2) in `T2 phase 1 R1 CITE_VERIFY.md`. Because the verified condition holds at every $n$ on every window, the passed test covers Theorem 1's window $c=C_qM+1$.
   - **L-05 (A5):** Valid on **Route L** (implied by a verified stronger condition; same type). Stands on verified items **8** (Zhang & Huang 2008, (4.5), arXiv:0808.0967v1 p. 14; gives $\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge\rho_*/\rho^*$ on every window, so $n\lambda_{\min}\ge c_\psi$ for all $n\ge1$ with $c_\psi=\rho_*/\rho^*$) and **9** (Bickel, Ritov & Tsybakov 2009, Assumption 2) in `T2 phase 1 R1 CITE_VERIFY.md`. **Does not stand or fall with item 15 (V-1, Song & Liang Theorems 1–2)**: item 15 affects only the scope of the Song & Liang Condition 3 comparison and the paper's prose contrasting Theorem 1 with Song & Liang's density theorems.
   - **L-06 (A6):** Valid on **Route L** (same form and strength after rescaling; implied by a verified stronger condition). Stands on verified items **10** (Fan & Lv 2008, Conditions 2–3) and **1** (Song & Liang 2015, (3) with $|x_j|\le1$) in `T2 phase 1 R1 CITE_VERIFY.md`; item 11 is same-type supporting.
   - **L-09 (A9′):** Valid on **Route F** (A1 for the candidate data, sampling design, and nonsingularity of $\operatorname{Var}(x_{\mathcal C})$ for uniqueness of $\beta^{\mathcal C}$ and $S_0^{\mathcal C}$), independent of literature; the larger-model **Route L** reading stands on verified item **12** (Wainwright 2009, §3, §3.1) in `Cor 3 R1 CITE_VERIFY.md`. Items 13–14 are for the equivalence remark and known limits only.
   - **L-10 (A10):** Valid on **Route L** (same form and strength; same object). Stands on verified items **1**, **3**, and **14** (Bühlmann & van de Geer 2015, (A5)(b)) in the T2, B1 R2, and Cor 3 R2 records; does not depend on item 4.
   - **Candidate L-03–L-06:** Same passed routes as L-03–L-06.
   - **Item 16** (Castillo et al. 2015): optional related work; no row depends on it.

2. **Model-size clause (Check 2).** Verified against `[PD]`, `[D12]`, `[X]`, `[SCA]`, `[DES]`, and `[BR]`:
   - The clause $|S|>s_0+C_1M$ with $C_1=C'_\star/C_\star^2$ ($=132\,c_H$ at $C'_\star=33$) follows from the existing proof under the **exact same assumptions**, with no hidden hypothesis and no change to $c_H$, $M_0$, or $n_0(M)$. `[D12]` (1.1) and `[PD]` Lemma D-3.1(c2) already bound $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}=n^{-2c_HM}$ on $(\mathcal G\cap\mathcal E^+_{\rm des})\setminus\mathcal N$, where $\mathrm{Bad}_t$ matches the new event on $\mathcal E^+_{\rm des}$ (and `[PD]` §6 Step 3 is the only proof step that dropped it).
   - Display (2) of Corollary 2(i) is mathematically identical to Lemma D⁺ of `[C3]` §3.4 (see `CN-1` for a minor prose alignment on $L$-independence of $C_1$).
   - The old statements of Theorem 1 and Corollary 2(i) follow immediately from (1) and (2) by monotonicity of $\Pi(\cdot\mid D_n)$ (and the same exceptional-data convention), with identical $c_H$, $M_0$, $n_0(M)$.

3. **Use of assumptions (Check 3).** Every listed assumption in §3.3 and §3.4 is genuinely used where stated (and every one of A1–A6 is used for the size clause as well as the density clause); none is missing. See `CN-2` and `CN-3` for small precision tightening in §3.1, §3.2, and §3.4.

4. **Statements and Lean delta (Check 4).** Checked directly against `lean/thm1` (`721cbf6f`): `ThmD/Statement.lean`, `ThmD/Proof.lean`, `ThmD/Companion.lean`, `Dist/Dist1.lean`, `Dist/LemmaX/Defs.lean`, `Scale/Basic.lean`, `Model/Truth.lean`, `ThmD/NonVacuity.lean`, `DECISIONS.md`, and `scripts/check.sh`. Every statement change is reflected in §4, `TruthSeq.S0` is definitionally aligned with `supSize`, and `dist1_good` is indeed the only internal Lean lemma that dropped the size clause. See `CN-5` for minor Lean-bookkeeping items.

---

## Numbered remarks

### CN-1 `[minor]`
- **Location:** `MERGED.md` §0 (l. 19–20), §1.3 (l. 84–88), and §5 O-4 (l. 404–405), compared with `[C3]` §1.3 (l. 83–84) and §3.4 (l. 404–406).
- **Problem:** §0 says Corollary 2(i) is "Lemma D⁺ of [C3] §3.4, word for word", and O-4 says the only edit due in Corollary 3 is to cite Corollary 2(i) instead of Lemma D⁺. Display (2) is identical to Lemma D⁺, but Lemma D⁺ and `[C3]` §1.3 state explicitly that $C_1$ depends only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ (without $L$), whereas Corollary 2(i)'s statement lists the uniform five-tuple $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$ for $(c_H,M_0,C_1)$ and puts $L$-independence in §1.5 Note 4.
- **Why it matters:** When Corollary 3 swaps its citation from Lemma D⁺ to Corollary 2(i), citing the statement alone no longer states $L$-independence of $C_1$ (though Note 4 does, and Corollary 3's $n_1(M)$ already depends on $L$).
- **Concrete fix:** In §0 replace "word for word" with "with the exact display, hypotheses, and threshold of Lemma D⁺ of [C3] §3.4 (its $L$-independence of $C_1$ is in §1.5 note 4)", and in O-4 note that Corollary 3 either cites Corollary 2(i) together with note 4 or reads $C_1$ against the uniform five-tuple $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$.
- **Suggested level:** `[minor]`

### CN-2 `[minor]`
- **Location:** `MERGED.md` §3.1 Step 1 (l. 244–245).
- **Problem:** Step 1 says "`[SCA]` item 4 is stated for joint events $\{d_H\in B,\ S\in\mathcal S\}$, so the event of (1) is preserved." In `L-SCALE.md` l. 51–52, item 4 is stated for intersections $\{d_H\in B,\ S\in\mathcal S\}$, whereas the event of (1) is a union $\{d_H(f,f^*)>\epsilon_n\ \text{or}\ |S|>s_0+C_1M\}$.
- **Why it matters:** Minor logical shortcut in the sketch: applying item 4 directly requires passing through the complement (or using items 1 and 3 directly).
- **Concrete fix:** Write "`[SCA]` item 4 preserves $\{d_H\le\epsilon_n,\ |S|\le s_0+C_1M\}$, hence also its complement, the event of (1)."
- **Suggested level:** `[minor]`

### CN-3 `[minor]`
- **Location:** `MERGED.md` §3.2 (l. 281–286) and §3.4 (l. 305–310).
- **Problem:** Two small precision points in the sketch:
  1. §3.2 l. 281 says "With the new statement Step 3 is an identity of events", before l. 284–286 notes that `[D12]`'s $s_0$ is the retained support size $s_0^{\rm ret}$, which equals the population $s_0=|\operatorname{supp}\beta^*|$ on $\mathcal E^+_{\rm des}$ (off $\mathcal E^+_{\rm des}$, on $\{2\le p_{\rm ret}<p\}$, one has $s_0^{\rm ret}\le s_0$, so it is an inclusion $\{|S|>s_0+C_1M\}\subseteq\{|S|>s_0^{\rm ret}+C_1M\}$, not an identity, and the data set is already counted as a failure by the §5 convention).
  2. §3.4 does not explicitly state where the nonsingularity clause $\operatorname{Var}(x_{\mathcal C})\succ0$ of A9′ is used in Corollary 2(i); with $|S_0^{\mathcal C}|$ now appearing inside display (2), that clause is what makes $\beta^{\mathcal C}$ and $|S_0^{\mathcal C}|$ uniquely defined (already noted in §2.3 L-09, not repeated in §3.4).
- **Why it matters:** Keeps §3.2 internally consistent between l. 281 and l. 284–286, and makes §3.4's assumption accounting fully explicit for the new display (2).
- **Concrete fix:** In §3.2 l. 281 write "an identity of events on $\mathcal E^+_{\rm des}$ (where the retained support size equals $|\operatorname{supp}\beta^*|$)"; in §3.4 add one clause noting that nonsingular $\operatorname{Var}(x_{\mathcal C})$ in A9′ makes $\beta^{\mathcal C}$ and $|S_0^{\mathcal C}|$ in (2) unique.
- **Suggested level:** `[minor]`

### CN-4 `[minor]`
- **Location:** `MERGED.md` §2.3 V-2 (l. 225–231).
- **Problem:** V-2 checks A1, A4, A5, and A6 on the S1/S2 design specification read in `[C3]` §2.3 and concludes "So the hypotheses of Theorem 1 hold on every simulated design", immediately before adding "The specification of the $p=10^6$ runs was not read (`[C3]` O-8)." It also omits A2 and A3 from the per-assumption list.
- **Why it matters:** Saying "every simulated design" contradicts the very next sentence excluding the $p=10^6$ runs, and omits A2–A3.
- **Concrete fix:** Change to "So A1–A6 hold on every S1 and S2 simulated design (with $s$ and $A$ taken as the grid maxima for A2–A3); the $p=10^6$ runs were not read (`[C3]` O-8)."
- **Suggested level:** `[minor]`

### CN-5 `[minor]`
- **Location:** `MERGED.md` §4 L-Δ3 and L-Δ4 (l. 362–383).
- **Problem:** Three small Lean-bookkeeping details relative to `lean/thm1` (`721cbf6f`):
  1. L-Δ3 says "the current density-only `thm_th_dist` and `thm_th_dist_window` can be kept as corollaries", while L-Δ4 modifies `thm_th_dist` and `thm_th_dist_window` in place to carry `C1` and the size disjunct. Both cannot keep the same Lean names (and `Lean/scripts/check.sh` checks `MAINS=("SmcBvs.thm_th_dist" "SmcBvs.thm_th_dist_window")`).
  2. L-Δ4 says "new existential `C1`" without recording the guard `0 < C1` and placement before `N` in `thm_th_dist_window` (though L-Δ2 states $C_1>0$ and before `tr, P, M, n`).
  3. `Lean/DECISIONS.md` row `L-9` documents `dist1_good` as dropping the size clause and should be listed for update alongside `Dist/Dist1.lean` (and `[PD]` §6.3(4) and §7 in O-8 for phase-2 wording updates).
- **Why it matters:** Ensures the Lean handoff has unambiguous declaration names, exact existential signatures, and consistent decision-log tracking.
- **Concrete fix:** Clarify in L-Δ3/L-Δ4 that `thm_th_dist` and `thm_th_dist_window` take the new joint-event statements with `∃ C1 : ℝ, 0 < C1 ∧ ...` (before `∃ N : ℝ → ℕ` in the companion), any kept density-only corollaries get distinct names (e.g. `thm_th_dist_density`), and `Lean/DECISIONS.md` row `L-9` is updated when `dist1_good` restores the size clause.
- **Suggested level:** `[minor]`
