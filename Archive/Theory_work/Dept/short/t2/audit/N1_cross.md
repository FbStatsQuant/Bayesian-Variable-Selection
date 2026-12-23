# Cross-Theorem Redundancy Audit: Theorem 2 + Corollary 1 (N1)

**Agent:** N1 (Neon, Team T2, CP-A phase)  
**Branch:** `dept/theory-t2-short` (read-only audit; no other files modified)  
**Scope:** Cross-theorem redundancy of Theorem 2 + Corollary 1 (`Theory_work/Dept/t2/THM2.md` §4, `Manuscript/jrssb_draft/appendix/A2_thm2.tex` [§A.3], `Lean/SmcBvs/ThmS/*`) against Theorem 1 (`Theory_work/Dept/t1/THM1.md`, `Manuscript/jrssb_draft/appendix/A1_thm1.tex` [§A.2], `Lean/SmcBvs/ThmD/*`) and shared Appendix §A.1 (`Manuscript/jrssb_draft/appendix/A0*.tex`, shared Lean modules).

> **Coordination note:** Changes to shared §A.1 (`A0*.tex`) and shared Lean directories (`Design/`, `Dist/LemmaX/`, `Posterior/`, `Prior/`, `Probability/`, `LinAlg/`, `Scale/`) affect Team T1 and downstream theorems; every such item is flagged **`[COORD]`** for manager coordination. Routes that alter frozen statements, assumptions, onsets ($n_{C_q+1}$, $n_\beta$), or frozen constants ($j_0$, $C_*$, $c_0$, $C_{\rm sel}$, $C_q$) are flagged **`[OWNER OPTION]`**. Any file not read line by line is explicitly marked **`UNVERIFIED`**.

---

## Executive Summary

1. **Appendix §A.3 (`A2_thm2.tex`, 820 lines) cites ZERO labels from §A.1 (`A0*.tex`) and duplicates ~800 of its 820 lines (97.6%).** Conversely, §A.1 (`A0a`–`A0i`, 3,154 lines total) was ported from an earlier unified Appendix B and *already contains a complete, self-contained proof of Theorem 2 + Corollary 1 + expectation bound + rate lower bound* (~586 T2-only lines sitting in `A0a`, `A0d`, `A0e`, `A0g`, `A0i`, plus ~210 shared tool/design lines in `A0c`–`A0e`, `A0i`).
2. **Eliminating the §A.1 / §A.3 double proof alone saves ~800 lines in `A2_thm2.tex` (or ~700–850 net `.tex` lines across `A0*` + `A2` when keeping one canonical copy and adopting the shorter path of each).** In particular:
   - `A0i_cited_proofs.tex` `lem:B-aux-fd` (203 lines, l.862–1064) proves the exact same fixed-design Theorem FD with **identical frozen constants** in **123 fewer lines** than `A2_thm2.tex` Part C (326 lines, l.389–714), by dropping the Chebyshev scale event $\mathcal B_n$, dropping $\eta_n/E_n/\delta''_n$, and eliminating the (G2) union bound via $\|P_{S_0\cup J}\mathsf e\|^2 = \|P_{S_0}\mathsf e\|^2 + \mathsf c_J$.
   - Conversely, `A2_thm2.tex` Part D's direct expectation-plus-Markov transfer (Steps 5–6) makes `A0e_design.tex` `lem:B-unif` (29 lines), `A0d_cited.tex` `prop:B-fd` (13 lines), and `A0g_proof_S.tex` Steps 3–4 (~65 lines) completely redundant (~110 extra `.tex` lines saved in §A.1).
3. **Size-tail bound (Theorem 1 vs Theorem 2 Lemma C.2):**
   - **Citing Theorem 1's statement directly** is an **`[OWNER OPTION]`** (blocked under frozen statements solely by Theorem 1's larger onset $n_{C_q M_0+1}$ vs Theorem 2's frozen $n_{C_q+1}$).
   - **Citing a lemma inside Theorem 1's proof (`lem:B-aux-core` Step 3, `A0i_cited_proofs.tex` l.532–561 / `Dist/LemmaX/SizeTail.lean`) evaluated at $t = \log n$ is 100% VALID under frozen statements and constants.** It replaces Lemma C.2's Taylor-window integral + Chebyshev scale event with a 15-line Stirling argument, preserving $n_{C_q+1}$ and every frozen constant ($j_0, C_*, c_0, C_{\rm sel}, C_q$). Savings: **~41 lines in `THM2.md`**, **~47 lines in `A2_thm2.tex`** (+41 in `A0i`), and **~775 lines in Lean `ThmS/FD/`** (`SizeDen.lean`, `SizeScale.lean`, and most of `SizeTail.lean`).
4. **Total estimated frozen-compliant cross-theorem savings:**
   - **`THM2.md` §4 (631 lines):** **~330–390 lines** (citing §A.1 / shared lemmas + adopting `lem:B-aux-core` Step 3 + `lem:B-aux-fd` simplifications + Thm 1's $\mathcal E^+_{\rm des}(q_n)$).
   - **Paper `.tex` (`A2_thm2.tex` + T2-only duplicates in `A0*`):** **~800 lines** in `A2_thm2.tex` alone (leaving a ~20–80 line §A.3 if §A.1 keeps the shared lemmas, or deleting ~586 T2-only lines from `A0*` and collapsing `A2_thm2.tex` to ~260–310 lines by citing §A.1's shared tools: **~860–960 net `.tex` lines** saved across `A0*` + `A2`).
   - **Lean (`ThmS/*`, 4,768 lines total across 22 files):** **~970–1,010 lines** in `ThmS/*` (~775 via Stirling size tail, 93 via `gram_floor_one`, 40 via `prior_tail_gen`, ~35 via `postProb` helpers, ~30 via `selAssumptions_red`, ~20 via minor helpers/dead code), plus **~28–330 lines** in `ThmD` / `Dist/LemmaX` if coordinated with Team T1.

---

## 1. Master Duplicate Table

Tag legend (per `BRIEF.md` §5 and `TEAM_RULES.md`): **R** = redundancy, **L** = long logic chain, **D** = dead weight, **T** = better tool.

| id | tag R/L/D/T | locations | relation | proposal | est. saving | risk |
|---|---|---|---|---|---|---|
| **X1** | **R** | `THM2.md` A.1–A.2 (l.173–200); `A2_thm2.tex` `A2:slab`, `A2:closedform` (l.45–85) vs `A0c_tools.tex` `lem:B-score`(a),(g),(h) (l.48–91) & `A0i_cited_proofs.tex` `lem:B-aux-ridge`(a), `lem:B-aux-mix` (l.146–147, 162–188); `THM1.md` D.2–D.3; `A1_thm1.tex` (I-1) | Identical closed form & slab integral; `lem:B-score` + `lem:B-aux-mix` is more general (includes marginal mixture). Lean already shared in `Posterior/`. | Cite `lem:B-score`(a),(g),(h) & `lem:B-aux-mix` in `A2`; remove `A2:slab`/`A2:closedform` (keep 2-line prior-Beta check if desired). Update `B_assumptions.tex:14` (`A2:closedform` $\to$ `lem:B-score`(a)) and map `THM3.md` (I-1)–(I-2). | `THM2.md`: 28 L; `.tex`: 41 L; Lean: 0 L | Low. Check `B_assumptions.tex:14` and `THM3.md` (I-1)–(I-2). `[COORD]` if §A.1 touched. |
| **X2** | **R** | `THM2.md` A.3 (l.202–208) & Part D Step 1 (l.693–700); `A2_thm2.tex` `A2:invariance` (l.87–99) & Step 1 (l.719–727) vs `A0c_tools.tex` `lem:B-score`(e), `lem:B-scale`(a),(e) (l.57–60, 141–205), `A0g_proof_S.tex` Step 0 (l.17–27), `A0f_proof_D.tex` Step 1 (l.145–152), `A1_thm1.tex` Step 1 (l.268–279). Lean: `ThmS/Reduce.lean` l.80–111 vs `ThmD/Proof.lean` l.94–121. | Identical scale-invariance reduction to $\sigma_*=1$, $\alpha_*=0$. `lem:B-scale` is more general (handles A1–A6 + A7$'$). Lean `BoundedSNR` transfer (l.91–108) is verbatim copy of `ThmD/Proof.lean` (l.102–118). | Cite `lem:B-score`(e) & `lem:B-scale`(a),(e) in 3 lines. In Lean, factor `BoundedSNR` + `A1–A6` unit-noise reduction into `Scale/Basic.lean` (shared by `ThmS` and `ThmD`). | `THM2.md`: 15 L; `.tex`: 22 L (+11 in `A0g`); Lean: 30 L (`ThmS`) + 28 L (`ThmD`) | Low. Verify A7$'$ scaling ($b_j/\sigma_*$ unchanged) stays explicit. `[COORD]` for `Scale/Basic.lean`. |
| **X3** | **R, L** | `THM2.md` A.4 (l.210–236); `A2_thm2.tex` `A2:smoother` (l.101–135) vs `A0c_tools.tex` `lem:B-score`(b)–(d),(f) (l.52–62, 92–126), `A0i_cited_proofs.tex` `lem:B-aux-det`(a)–(c) (l.49–85) & `lem:B-aux-ridge` (l.141–160). | Identical smoother & determinant bounds, except `A.4`(c) uses $\eta_n = 1/(1+(n+1)g_0)$ whereas `lem:B-score`(f) uses cleaner $\mathsf r_g = (1+1/g)/(n+1)$. Lean already shared in `LinAlg/SpectralDet.lean` & `Ridge.lean`. | Cite `lem:B-score`(b)–(d),(f) & `lem:B-aux-det`; drop `A.4` (and drop $\eta_n$ everywhere in Part C, following `lem:B-aux-fd`). Keep `THM3.md` (I-3) reference mapped to `lem:B-score`+`lem:B-aux-det` (note `THM3.md` uses A.4(c)). | `THM2.md`: 27 L; `.tex`: 35 L; Lean: 0 L | Low. `THM3.md` cites A.4(a),(b),(c),(e) (l.368); verify `THM3.md` uses `lem:B-score`(f) or keeps A.4(c) in §A.1. `[COORD]` |
| **X4** | **R** | `THM2.md` A.5 (l.238–255); `A2_thm2.tex` `A2:weights` (l.137–162) vs `A0d_cited.tex` `def:B-msharp`, `prop:B-cutoff` (l.26–46) & `A0i_cited_proofs.tex` `lem:B-aux-prior`, `lem:B-aux-tail`, `prop:B-cutoff` proof (l.103–139, 190–201). Lean: `ThmS/FD/SizeTail.lean` `prior_tail_gen` (l.55–94) vs `Dist/LemmaX/SizeAux.lean` `prior_tail_le` (l.74–118). | Identical prior-ratio & size-cutoff bounds; `prop:B-cutoff` is strictly more general (arbitrary level $\varrho > 0$, used at $\varrho = t$ in Thm 1 and $\varrho = \tfrac12\log n$ in Thm 2). Lean `prior_tail_gen` is a verbatim duplicate of `prior_tail_le`. | Cite `lem:B-aux-prior`, `lem:B-aux-tail`, `def:B-msharp`, `prop:B-cutoff`. In Lean, generalize `prior_tail_le` into `Prior/Lemmas.lean` and call from both `ThmS` and `Dist/LemmaX`. | `THM2.md`: 18 L; `.tex`: 26 L; Lean: 40 L (`ThmS`) + ~35 L (`Dist/LemmaX`) | Low. `A1_thm1.tex:306` cites `def:B-msharp`; keep §A.1 definition intact. `[COORD]` |
| **X5** | **R, D** | `THM2.md` A.6 (l.257–269); `A2_thm2.tex` `A2:summaries` (l.164–186) vs `A0c_tools.tex` `lem:B-post` (l.7–33). Lean: `ThmS/Summaries.lean` `postProb_model_mono` (l.48–65), `ThmS/FD/Frame.lean` `postProb_mono` (l.357–371), `ThmS/FD/SizeTail.lean` `postProb_le_one'` (l.44–53) vs `Dist/Dist1/Numeric.lean` `D1.postProb_mono` (l.46–56) & `Posterior/Basic.lean` `postProb_mem_Icc`. | `lem:B-post` is strictly more general (adds item (c) on symmetric difference / exact mass). Lean `postProb_model_mono` and `postProb_mono` duplicate `D1.postProb_mono`; `postProb_le_one'` duplicates `postProb_mem_Icc`. | Cite `lem:B-post`(a),(b); drop `A2:summaries` (keep 3-line HPM/MPM quantitative $1-2C_E r_n$ and PIP$>q$ remark in Part D). In Lean, put one `postProb_mono` in `Posterior/Basic.lean` and delete 3 local copies. | `THM2.md`: 13 L; `.tex`: 23 L; Lean: 35 L (`ThmS`) + 10 L (`Dist1`) | Low. `THM3.md` (I-4) cites A.6(1,2); map to `lem:B-post`(a),(b). `[COORD]` |
| **X6** | **R** | `THM2.md` A.7 (l.271–279); `A2_thm2.tex` `A2:ratelb` (l.188–202) vs `A0d_cited.tex` `prop:B-lb` (l.205–209) & `A0i_cited_proofs.tex` l.1087–1109. Compare `THM1.md` D.2 / `A1_thm1.tex` `A1:lem:super` (l.468–494). | `A2:ratelb` and `prop:B-lb` are identical (same 1-step $S=S_0\cup\{j\}$ ratio $\ge 1/\sqrt{n+1}$). `A1:lem:super` is a multi-step ($j\ge 1$) version with weaker constant $3^{-j}$ and $p\ge 2k_\circ+2j-3$, so it does NOT replace A.7 cleanly. | Keep one copy of the rate lower bound (in §A.1 `prop:B-lb` or in `A2` — not both); remove the duplicate. | `THM2.md`: 9 L (if citing §A.1); `.tex`: 15 L (or 27 L if `prop:B-lb` dropped) | None. Neither is used inside proofs (remark only; `A0d_cited.tex:209`). `[COORD]` |
| **X7** | **R** | `THM2.md` B.1–B.3 (l.287–352); `A2_thm2.tex` `A2:scalar`, `A2:sampvar`, `A2:isometry` (l.210–293) vs `A0d_cited.tex` `prop:B-conc`(a),(c) (l.97–108) & `A0i_cited_proofs.tex` `lem:B-aux-subg` (l.18–47) & `prop:B-conc`(a),(c) proofs (l.212–231, 268–351). Shared with Thm 1 via `lem:B-des`. | **Identical** statements and proofs (sub-Gaussian scalar concentration, sample-variance event $\mathcal E_1$, $\frac14$-net lower isometry event $\mathcal E_2(q)$). Lean already shared in `Probability/SubExp.lean`, `Design/B1.lean`, `Design/B2.lean`. | Cite `lem:B-des` / `prop:B-conc`(a),(c) directly; delete `A2:scalar`, `A2:sampvar`, `A2:isometry`. | `THM2.md`: 66 L; `.tex`: 84 L; Lean: 0 L | Low. Zero frozen-constant impact; shared with Thm 1. `[COORD]` if §A.1 edited. |
| **X8** | **R, T** | `THM2.md` B.4–B.5 (l.354–430); `A2_thm2.tex` `A2:snr`, `A2:design` (l.295–387) vs `A0e_design.tex` `lem:B-floor` (l.90–220), `lem:B-des` (l.18–80), `A0i_cited_proofs.tex` `prop:B-conc`(b),(d),(e) (l.233–266, 353–372). Lean: `ThmS/Design.lean` `gram_floor_one` (l.29–121) vs `Design/B2.lean` `gram_floor` (l.334–431). | (a) `A2:snr`+`A2:design` is **identical** to `lem:B-floor` (which inlines B.4). (b) Using Thm 1's $\mathcal E^+_{\rm des}(q_n)$ (`lem:B-des`(P$^+$, iv)) gives (E; $2\bar\kappa$) directly without B.4 or $M_E^{\rm sel}=2s^2\bar\kappa/\varphi^2$, with the **same** failure bound $5n^A e^{-c_2 n/L^4}$ (Lean `ThmS/Design.lean` already uses this!). (c) Lean `gram_floor_one` (93 L) is a verbatim copy of `Design/B2.lean` `gram_floor` (98 L). | Cite `lem:B-des` (on $\mathcal E^+_{\rm des}(q_n)$) + a ~15-line corollary for the two floors (A7$'$ $\lambda_{\min}$ via single-set isometry (B.1) and beta-min transfer $C_\beta \to c_\beta$). Delete `A2:snr` & `A2:design` (or merge with `lem:B-floor`, preserving `lem:B-floor`(iii),(vi) for `A4_cor2g_part1.tex:726,760`). In Lean, generalize `Design/B2.lean` `gram_floor` to one set $T$ and delete `gram_floor_one`. | `THM2.md`: 77 L; `.tex`: 93 L (in `A2`) + ~45 L (in `A0e` if B.4/$M_E^{\rm sel}$ dropped); Lean: 93 L | Low. Must preserve `lem:B-floor`(iii),(vi) interface for `A4_cor2g_part1.tex:726,760`. Zero change to frozen constants. `[COORD]` |
| **X9** | **R, D** | `THM2.md` C.1 (l.472–483); `A2_thm2.tex` `A2:chisq` (l.434–451) vs `A0i_cited_proofs.tex` `lem:B-aux-chi` (l.87–101). Shared with Thm 1 (`lem:B-aux-core` Steps 2, 6). Lean: `ThmS/FD/Chi.lean` `lm_le_two_three` (l.30–36, unused), `chi_upper` (l.62–79) vs `Probability/ChiSquare.lean` `lem_chi_a` (l.200–219). | Identical: (a) Laurent–Massart (2000) Lemma 1; (b) truncated moment $E[W\mathbf 1_{W>u}] \le (u+2)e^{-x}$. Lean `lm_le_two_three` is unused dead weight; `chi_upper` ($2d+3x$) is a 18-line variant of `lem_chi_a` ($2d\log 2 + 4x$). | Cite `lem:B-aux-chi` in `A2`; delete `A2:chisq`. In Lean, delete dead `lm_le_two_three` (7 L). (Keeping `chi_upper`'s $2d+3x$ preserves exact frozen $C_*$.) | `THM2.md`: 12 L; `.tex`: 18 L; Lean: 7 L (dead) | Low. Do NOT replace $2d+3x$ by $2d\log 2 + 4x$ in C.3–C.4 without re-checking $C_*$ (frozen!). `[COORD]` |
| **X10** | **R, L, T** | `THM2.md` C.2 (l.485–525); `A2_thm2.tex` `A2:sizetail` (l.453–499); `A0i_cited_proofs.tex` `lem:B-aux-fd` Step 3 (l.921–961) vs **Thm 1** `A0i_cited_proofs.tex` `lem:B-aux-core` Step 3 (l.532–561) & `A1_thm1.tex` / `THM1.md` Lemma X Step 3. Lean: `ThmS/FD/SizeDen.lean` (344 L) + `SizeScale.lean` (180 L) + `SizeTail.lean` (352 L) vs `Dist/LemmaX/SizeTail.lean` (234 L) + `DenAux.lean` (230 L). | Both bound posterior mass on $|S| > m_n(t)$ from fixed design (E; $M$), (C; $M'$). C.2 uses a Taylor-window integral $F(v)$ + $c'_{\rm IG}$ + Chebyshev scale event $\mathcal B_n$. Thm 1's `lem:B-aux-core` Step 3 uses `lem:B-aux-mix` + Stirling $\mathsf x^{\bar a_n}/\Gamma(\bar a_n) \le \bar a_n e^{\mathsf x}$ in ~15 lines with NO window integral and NO $\mathcal B_n$. | **Extract `lem:B-aux-core` Step 3 as a shared ~15-line §A.1 lemma** (`lem:B-aux-size-tail`) and apply it in Thm 2 at **$t = \log n$** (on $\mathcal G$, where $b_- \le \hat b \le b_+$ already holds). Preserves $n_{C_q+1}$ and all frozen constants! (See §3 for full proof check.) | `THM2.md`: 41 L; `.tex`: 47 L (`A2`) + 41 L (`A0i` `lem:B-aux-fd` Step 3); Lean: **~775 L** (`ThmS/FD/Size*`) | Medium-low. Requires verifying (C; $M'$) holds on $\mathcal E^+_{\rm des}(q_n)$ (already proved by `lem:B-des`(iv) with $M'=16\bar\kappa/c_\psi$, or from (F$_\lambda$) at $J=\emptyset$ with $M'=M/(2\varphi_0^2)$). `[COORD]` |
| **X11** | **R, L** | `THM2.md` Part C excl. C.1–C.2 (C.3–C.9 + Thm FD, l.432–470, 527–687, ~203 L); `A2_thm2.tex` l.389–433, 500–714 (~260 L) vs `A0i_cited_proofs.tex` `lem:B-aux-fd` (l.815–1064, excl. Step 3: ~210 L) + `A0d_cited.tex` l.160–203. Sub-duplicates with Thm 1: C.7(a) & $2^{s_0}$ fiber count = `lem:B-aux-core` Step 4 (l.568–571); C.8(a) = `lem:B-aux-det`(c) (l.56–57, 83–84). | **100% duplicated in §A.1** with identical frozen constants ($j_0, C_*=C_{\rm fd}, c_0, C_{\rm sel}$). `lem:B-aux-fd` is **123 lines shorter** overall than `A2` Part C: drops $\mathcal B_n$, $\eta_n/E_n/\delta''_n$, `onGood_d`, and replaces (G2)'s union bound over $|T|\le m^\sharp_n+s_0$ by a single projection $\|P_{S_0}\mathsf e\|^2$ (using $\|P_{S_0\cup J}\mathsf e\|^2 = \|P_{S_0}\mathsf e\|^2 + \mathsf c_J$ and (G3)). | Keep ONE copy of Theorem FD using `lem:B-aux-fd`'s cleaner proof (plus X10's Stirling size tail and `lem:B-aux-det`(c) for C.8(a)). Delete the duplicate copy between `A2_thm2.tex` and `A0i_cited_proofs.tex`. | `THM2.md`: ~90–120 L (adopting `lem:B-aux-fd` simplifications); `.tex`: **260 L** (`A2`) or **271 L** (`A0i`); Lean: ~150–250 L (`GoodG12`/`OnGood` if $\eta_n$ & (G2) union bound simplified — *unverified estimate*) | Low-medium. Check every constant in `lem:B-aux-fd` matches frozen $j_0, C_*, c_0, C_{\rm sel}$ (verified: exact match in `A0d_cited.tex` eq. `eq:B-csel`). `[COORD]` |
| **X12** | **R, L, D** | `THM2.md` Part D (l.689–783, 95 L); `A2_thm2.tex` Part D (l.715–820, 106 L) vs `A0g_proof_S.tex` (191 L) + `A0e_design.tex` `lem:B-unif` (l.260–288, 29 L) + `A0d_cited.tex` `prop:B-fd`, `prop:B-fd-exp` (l.178–203, 26 L) + `A0a_setting.tex` `thm:th-select`, `cor:th-fixed` (l.89–160, 72 L). | **Duplicated end-to-end.** `A2` Part D is strictly cleaner & more complete: derives $O_P(r_n)$ via Markov directly from the expectation bound (eliminating `lem:B-unif`, `prop:B-fd`, and `A0g` Steps 3–4!) and proves the quantitative $1-2C_E r_n$ HPM/MPM bound, expectation lower bound, and PIP$>q$ rule missing from `A0g`. | Keep ONE Part D (following `A2`'s expectation+Markov route, omitting Step 1's re-proof of invariance via X2) and **delete `A0g_proof_S.tex`, `lem:B-unif`, `prop:B-fd`, `prop:B-fd-exp`, and `A0a` l.89–160** (pointing `A0h_proof_M.tex` `cor:th-many`(ii) to Theorem~\ref{thm:select}). | `THM2.md`: ~10 L; `.tex`: **~318 L** (entire `A0g`+`lem:B-unif`+`prop:B-fd*`+`A0a` duplicate statements) | Low. `A0h_proof_M.tex` l.547–582 cites `thm:th-select` for `cor:th-many`(ii): redirect to main-text `thm:select`. `[COORD]` |
| **X13** | **R, D** | Lean minor duplicates in `ThmS/FD/`: `GoodG12.lean` `one_le_log_of_three_le` (l.29–33) & `Super.lean` `fd_one_le_log` (l.40–44) vs `Design/LDes.lean` `log_ge_one` (l.643); `SizeTail.lean` `S0_mem_Omega` (l.34–41) vs `Dist/LemmaX/Setting.suppF_mem_Omega`; `OnGood.lean` `lambdaMin_sub` (l.95–111) vs `Design/B2.lean`/`LinAlg/SpectralDet.lean`. | Exact/near-exact helper duplicates across `ThmS/FD/` and shared/Thm1 Lean modules. | Reuse `log_ge_one`, `LinAlg/SpectralDet.lean`, and shared `Omega` membership lemma; remove 4 local re-proofs. | `THM2.md`: 0 L; `.tex`: 0 L; Lean: ~30 L | Very low. Mechanical Lean cleanup for Lean Dept handoff. |
| **O1** | **T** `[OWNER OPTION]` | `THM2.md` C.2 (l.485–525) & C.3–C.4 (G2) vs **Theorem 1 statement** (`THM1.md` §1.2 / `A1_thm1.tex` / `A0a_setting.tex` `thm:th-dist`). | Theorem 1 proves $\Pi(|S|>s_0+C_1 M_0\mid D_n) \le n^{-c_H M_0}$ with prob $\ge 1-n^{-c_H M_0}$ ($c_H M_0 \ge 4$), giving $E^*\Pi(|S|>s_0+C_1 M_0) \le 2n^{-4} \ll r_n$. **Blocked under frozen statements** because Thm 1 requires onset $n \ge n_0(M_0) \ge n_{C_q M_0+1}$ ($M_0 \ge 16$), whereas Thm 2 is frozen at $n_{C_q+1}$. | **Do NOT adopt unless owner approves relaxing Thm 2's onset from $n_{C_q+1}$ to $n_{C_q M_0+1}$.** Would eliminate Lemma C.2, $m^\sharp_n$, and (G2)'s $(\log n)^2$ term completely while keeping $j_0, C_*, c_0, C_{\rm sel}$ intact. | `THM2.md`: ~65 L; `.tex`: ~75 L; Lean: ~850 L | **HIGH (breaks frozen onset $n_{C_q+1}$).** Report as owner option only. |

---

## 2. Detailed Pair-by-Pair Analysis

### X1. Slab integral and closed form of the posterior (`A.1`–`A.2`)
- **Locations:**
  - Theorem 2: `THM2.md` Lemma A.1 (l.173–185), Lemma A.2 (l.187–200); `A2_thm2.tex` `A2:slab` (l.45–63), `A2:closedform` (l.65–85).
  - Shared §A.1: `A0c_tools.tex` `lem:B-score`(a),(g),(h) (l.48–91); `A0i_cited_proofs.tex` `lem:B-aux-ridge`(a) (l.146–147) & `lem:B-aux-mix` (l.162–188).
  - Theorem 1: `THM1.md` §4 cites `[T2]` A.2; `A1_thm1.tex` (I-1) (l.53–61) cites `lem:B-score`(a)–(h).
  - Lean: Already shared in `Lean/SmcBvs/Posterior/ClosedForm.lean` (imported by both `ThmS` and `ThmD`; file body `UNVERIFIED`, imports verified).
- **Exact relation:** Identical formulas and proofs (Gaussian slab integral + IG marginalization $\to$ $\Pi(S\mid D_n)\propto \pi(S)\ell(S)$). `lem:B-score` + `lem:B-aux-mix` is strictly more general because `lem:B-aux-mix` also retains the exact inverse-gamma integral representation needed by Theorem 1 (and by X10 below). `A2:closedform` adds a 2-line check that the Beta-binomial prior $w_k/\binom{p}{k}$ agrees with $1/\binom{2p-1}{k}$ (l.84–85), which `A0a_setting.tex` states without proof.
- **Changes needed for one copy to serve both:** Keep `lem:B-score`(a),(g),(h) & `lem:B-aux-mix` in §A.1 (optionally adding the 2-line Beta-integral check to `A0c_tools.tex`). Update the sole external citation `Manuscript/jrssb_draft/appendix/B_assumptions.tex:14` (`\ref{A2:closedform}` $\to$ `\ref{lem:B-score}`(a)) and map `THM3.md` inputs (I-1)–(I-2) (`THM3.md` l.358–367).
- **Estimated saving:** 28 lines (`THM2.md`), 41 lines (`A2_thm2.tex`), 0 Lean lines.

### X2. Scale/shift invariance and reduction to unit noise (`A.3` + Part D Step 1)
- **Locations:**
  - Theorem 2: `THM2.md` Lemma A.3 (l.202–208) & Part D Step 1 (l.693–700); `A2_thm2.tex` `A2:invariance` (l.87–99) & Part D Step 1 (l.719–727).
  - Shared §A.1 & Thm 1: `A0c_tools.tex` `lem:B-score`(e) (l.57–60, 113–117), `lem:B-scale`(a)–(e) (l.141–205); `A0g_proof_S.tex` Step 0 (l.17–27); `A0f_proof_D.tex` Step 1 (l.145–152); `A1_thm1.tex` Step 1 (l.268–279).
  - Lean: `Lean/SmcBvs/ThmS/Reduce.lean` `selAssumptions_red` (l.80–111, especially `BoundedSNR` l.91–108) vs `Lean/SmcBvs/ThmD/Proof.lean` (l.94–121).
- **Exact relation:** Identical invariance proof ($y \mapsto (y - \alpha_*\mathbf 1)/\sigma_*$ leaves $P_{\mathbf 1}^\perp y/\|P_{\mathbf 1}^\perp y\|$ and every $\Pi(S\mid D_n)$ unchanged) and identical verification that A1–A6 (plus A7$'$ via $b_j/\sigma_*$) hold at $(\alpha_*,\sigma_*)=(0,1)$. `lem:B-scale` in `A0c_tools.tex` is strictly more general (covers both Theorem 1 and Theorem 2, including bounded SNR $\kappa$ invariance). In Lean, `ThmS/Reduce.lean` l.91–108 and `ThmD/Proof.lean` l.102–118 are near-verbatim copies of the same 17-line `BoundedSNR` proof.
- **Changes needed:** Cite `lem:B-score`(e) and `lem:B-scale`(a),(e) directly in 3 lines in Part D. In Lean, move the `A1–A6` + `BoundedSNR` unit-noise reduction lemma into `Scale/Basic.lean` (`Scale/Basic.lean` body `UNVERIFIED`).
- **Estimated saving:** 15 lines (`THM2.md`), 22 lines (`A2_thm2.tex`, +11 in `A0g_proof_S.tex`), 30 Lean lines (`ThmS`) + 28 Lean lines (`ThmD`).

### X3. Smoother and determinant facts (`A.4`)
- **Locations:**
  - Theorem 2: `THM2.md` Lemma A.4 (l.210–236); `A2_thm2.tex` `A2:smoother` (l.101–135).
  - Shared §A.1: `A0c_tools.tex` `lem:B-score`(b),(c),(d),(f) (l.52–62, 92–126); `A0i_cited_proofs.tex` `lem:B-aux-det`(a),(b),(c) (l.49–85) & `lem:B-aux-ridge` (l.141–160).
  - Lean: Already shared in `LinAlg/SpectralDet.lean` and `LinAlg/Ridge.lean` (file bodies `UNVERIFIED`, imports verified).
- **Exact relation:** Identical algebraic inequalities for $M_S = n X_S H_S^{-1} X_S^\top$ and $\log\det H_S$, with one subtle improvement in §A.1: `A.4`(c) bounds $P_S - M_S \preceq \eta_n P_S$ with $\eta_n = 1/(1+(n+1)g_0)$, whereas `lem:B-score`(f) proves the strictly cleaner bound $0 \preceq P_S - M_S \preceq \mathsf r_g P_S$ with $\mathsf r_g = (1+1/g)/(n+1)$ (and `lem:B-aux-det`(c) also provides the nested determinant bound that `A2` re-proves inside Lemma C.8(a)!).
- **Changes needed:** Cite `lem:B-score`(b)–(d),(f) and `lem:B-aux-det` directly. Note that `THM3.md` (I-3) (l.368–372) cites `[T2]` Lemma A.4(a),(b),(c),(e) — verify `THM3.md` either gets A.4(c) from `lem:B-score`(f) (since $\eta_n < 1/((n+1)g_0) < \mathsf r_{g_0}$) or retains that 1-line inequality in `lem:B-score`(f).
- **Estimated saving:** 27 lines (`THM2.md`), 35 lines (`A2_thm2.tex`), 0 Lean lines.

### X4. Prior-weight ratios and data-free size cutoff (`A.5`)
- **Locations:**
  - Theorem 2: `THM2.md` Lemma A.5 (l.238–255); `A2_thm2.tex` `A2:weights` (l.137–162).
  - Shared §A.1: `A0d_cited.tex` `def:B-msharp` & `prop:B-cutoff` (l.26–46); `A0i_cited_proofs.tex` `lem:B-aux-prior` (l.103–120), `lem:B-aux-tail` (l.122–139), `prop:B-cutoff` proof (l.190–201).
  - Theorem 1: `A1_thm1.tex:306` cites `def:B-msharp`; `THM1.md` uses $m_n(t)$.
  - Lean: `Lean/SmcBvs/ThmS/FD/SizeTail.lean` `prior_tail_gen` (l.55–94, 40 lines) vs `Lean/SmcBvs/Dist/LemmaX/SizeAux.lean` `prior_tail_le` (l.74–118, 45 lines).
- **Exact relation:** Identical proofs. `prop:B-cutoff` in §A.1 is strictly more general: it defines $m^\sharp_n(\varrho)$ for arbitrary $\varrho > 0$ and gives $m^\sharp_n(\varrho) \le \lceil 4\varrho + 2(s_0+2)\log n\rceil$ (so $\varrho = \tfrac12\log n$ recovers Theorem 2's $m^\sharp_n$ and $\varrho = t$ recovers Theorem 1's $m_n(t)$). In Lean, `prior_tail_gen` and `prior_tail_le` are line-for-line duplicates differing only in whether `Setting` is unpacked.
- **Changes needed:** Cite `lem:B-aux-prior`, `lem:B-aux-tail`, `def:B-msharp`, `prop:B-cutoff` at $\varrho=\tfrac12\log n$ (or at $\varrho=\log n$ if paired with X10). In Lean, move `prior_tail_gen` to `Prior/Lemmas.lean` and call from both `ThmS` and `Dist/LemmaX`.
- **Estimated saving:** 18 lines (`THM2.md`), 26 lines (`A2_thm2.tex`), 40 Lean lines (`ThmS`) + ~35 Lean lines (`Dist/LemmaX`).

### X5. Posterior summaries (`A.6`)
- **Locations:**
  - Theorem 2: `THM2.md` Lemma A.6 (l.257–269); `A2_thm2.tex` `A2:summaries` (l.164–186).
  - Shared §A.1: `A0c_tools.tex` `lem:B-post` (l.7–33).
  - Lean: `ThmS/Summaries.lean` `postProb_model_mono` (l.48–65, 18 L), `ThmS/FD/Frame.lean` `postProb_mono` (l.357–371, 15 L), `ThmS/FD/SizeTail.lean` `postProb_le_one'` (l.44–53, 10 L) vs `Dist/Dist1/Numeric.lean` `D1.postProb_mono` (l.46–56) & `Posterior/Basic.lean` `postProb_mem_Icc`.
- **Exact relation:** `lem:B-post` is strictly more general than `A2:summaries`: `lem:B-post`(a) = `A2:summaries`(1) ($\max_{j\in S_0}(1-\mathrm{PIP}_j) + \max_{j\notin S_0}\mathrm{PIP}_j \le \dots$ / individual bounds), `lem:B-post`(b) = `A2:summaries`(2) ($\Pi(S_0)>\frac12 \implies \mathrm{HPM}=\mathrm{MPM}=S_0$), and `lem:B-post`(c) adds the $O_P$ summary helper. Note `A2:summaries` proves the 1-line general threshold rule ($\mathrm{PIP}_j > q$ for $q\in(0,1)$) in Part D Step 8 (l.810–813), not in `A2:summaries`.
- **Changes needed:** Cite `lem:B-post`(a),(b); keep the 3-line Markov bound $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge 1-2C_E r_n$ and PIP$>q$ remark in Part D. Map `THM3.md` (I-4) to `lem:B-post`(a),(b). In Lean, put one `postProb_mono` in `Posterior/Basic.lean`.
- **Estimated saving:** 13 lines (`THM2.md`), 23 lines (`A2_thm2.tex`), 35 Lean lines (`ThmS`) + 10 Lean lines (`Dist1`).

### X6. Rate lower bound (`A.7`)
- **Locations:**
  - Theorem 2: `THM2.md` Lemma A.7 (l.271–279); `A2_thm2.tex` `A2:ratelb` (l.188–202).
  - Shared §A.1: `A0d_cited.tex` `prop:B-lb` (l.205–209) & `A0i_cited_proofs.tex` l.1087–1109.
  - Theorem 1 comparison: `THM1.md` Lemma D.2 / `A1_thm1.tex` `A1:lem:super` (l.468–494).
- **Exact relation:** `A2:ratelb` and `prop:B-lb` are **identical** (adding one predictor $j\notin S_0$ gives $\ell(S_0\cup\{j\})/\ell(S_0) \ge 1/\sqrt{n+1}$ and $w_{s_0+1}/w_{s_0} \ge 1/(2p)$, yielding $1-\Pi(S_0\mid D_n)\ge 1/(1+\sqrt{n+1})$ when $s_0<K$ and $p\ge s_0+1$). `A1:lem:super` in Theorem 1 proves a multi-step ($j\ge 1$) superset ratio with a weaker prior constant $3^{-j}$ under $p\ge 2k_\circ+2j-3$, so it is *not* a drop-in replacement for `A.7`.
- **Changes needed:** Keep a single copy (either `prop:B-lb` in §A.1 or `A2:ratelb` in §A.3 — `A0d_cited.tex:209` explicitly notes `prop:B-lb` is unused in any proof).
- **Estimated saving:** 9 lines (`THM2.md`), 15 lines (`A2_thm2.tex`) or 27 lines (`A0d`+`A0i`).

### X7. Scalar sub-Gaussian, sample-variance concentration, and lower isometry (`B.1`–`B.3`)
- **Locations:**
  - Theorem 2: `THM2.md` Lemmas B.1–B.3 (l.287–352); `A2_thm2.tex` `A2:scalar` (l.210–228), `A2:sampvar` (l.230–248), `A2:isometry` (l.250–293).
  - Shared §A.1: `A0d_cited.tex` `prop:B-conc`(a),(c) (l.97–108); `A0i_cited_proofs.tex` `lem:B-aux-subg` (l.18–47) & `prop:B-conc`(a),(c) proofs (l.212–231, 268–351).
  - Theorem 1: Uses the exact same events $\mathcal E_1$ and $\mathcal E_2(q)$ via `lem:B-des` (`A0e_design.tex` l.18–80; `A1_thm1.tex` (I-3) l.68–77).
  - Lean: Already shared in `Probability/SubExp.lean`, `Design/B1.lean`, `Design/B2.lean`.
- **Exact relation:** **Identical** statements, constants ($c_1, c_2$), and proofs (Bernstein / Orlicz $\psi_2$, $\tfrac14$-net on $S^{q-1}$).
- **Changes needed:** Cite `prop:B-conc`(a),(c) / `lem:B-des` directly; delete `A2:scalar`, `A2:sampvar`, `A2:isometry`.
- **Estimated saving:** 66 lines (`THM2.md`), 84 lines (`A2_thm2.tex`), 0 Lean lines.

### X8. Bounded SNR, design event, and the two floors (`B.4`–`B.5`)
- **Locations:**
  - Theorem 2: `THM2.md` Lemmas B.4–B.5 (l.354–430); `A2_thm2.tex` `A2:snr` (l.295–309), `A2:design` (l.311–387).
  - Shared §A.1: `A0e_design.tex` `lem:B-floor` (l.90–220), `lem:B-des` (l.18–80); `A0i_cited_proofs.tex` `prop:B-conc`(b),(d),(e) (l.233–266, 353–372).
  - Downstream consumer: `A4_cor2g_part1.tex:726, 760` cites `lem:B-floor`(iii) and (vi).
  - Lean: `Lean/SmcBvs/ThmS/Design.lean` `gram_floor_one` (l.29–121, 93 L) vs `Lean/SmcBvs/Design/B2.lean` `gram_floor` (l.334–431, 98 L).
- **Exact relation (three nested duplicates):**
  1. `A2:snr` + `A2:design` is **identical** to `A0e_design.tex` `lem:B-floor` (which proves (o)–(vii) on $\mathcal E_{\rm des}(q_n)$ and inlines B.4's $M_E^{\rm sel} = 2s^2\bar\kappa/\varphi^2$).
  2. **Cross-Theorem 1 simplification (tag R/T):** Theorem 1's `lem:B-des` uses the enlarged event $\mathcal E^+_{\rm des}(q_n(M)) = \mathcal E_1 \cap \mathcal E_2(q_n(M)) \cap \mathcal E_0$, where $\mathcal E_0 = \{\|\tilde X\beta_*\|^2/n \le 2\bar\kappa\}$ (`prop:B-conc`(b)) gives **(E; $2\bar\kappa$) directly** with failure probability $\le e^{-c_1 n/L^4}$, keeping the **exact same total failure bound** $(4p+2)e^{-c_1 n/L^4} \le 5 n^A e^{-c_2 n/L^4}$ (at $M=1$) and **completely eliminating Lemma B.4 and $M_E^{\rm sel}=2s^2\bar\kappa/\varphi^2$** — with **zero change** to any frozen constant ($M_E$ enters only the proof-internal onset $n_E$ and multiplier $C_E$). Crucially, **Lean `ThmS/Design.lean` already took this route ("Route R1")**! Moreover, $\mathcal E^+_{\rm des}(q_n(1))$ simultaneously gives **(C; $16\bar\kappa/c_\psi$)** via `lem:B-des`(iv), which feeds directly into X10 below.
  3. **Identity (B.1) and Lean `gram_floor_one`:** `A2:design` derives both floors from the single-set lower-isometry bound $\lambda_{\min}(G_T) \ge \frac{n}{4}\lambda_{\min}(\Gamma_T)$ for any $1\le |T|\le q'$ (strictly more general than `prop:B-conc`(e), which fixes $\lambda_{\min}(\Gamma_T)\ge c_\psi$). In Lean, `ThmS/Design.lean` `gram_floor_one` (l.29–121) copied `Design/B2.lean` `gram_floor` (l.334–431) verbatim to replace `c_psi` by `c_T`.
- **Changes needed:** Keep `lem:B-des` (generalizing `prop:B-conc`(e) / `Design/B2.lean` `gram_floor` to an arbitrary set-dependent floor $\lambda_{\min}(\Gamma_T)$), and reduce `lem:B-floor` / `A2:design` to a ~15-line corollary on $\mathcal E^+_{\rm des}(q_n(1))$ establishing the two floors ($\lambda_{\min}(G_{S_0\cup J})\ge \varphi_0^2$ and $J_n\subseteq J_n^{\rm samp}(c_\beta)$), keeping `lem:B-floor`(iii),(vi) callable by `A4_cor2g_part1.tex`.
- **Estimated saving:** 77 lines (`THM2.md`), 93 lines (`A2_thm2.tex`) + ~45 lines (`A0e_design.tex`), 93 Lean lines (`ThmS/Design.lean`).

### X9. Chi-square tails and truncated moment (`C.1`)
- **Locations:**
  - Theorem 2: `THM2.md` Lemma C.1 (l.472–483); `A2_thm2.tex` `A2:chisq` (l.434–451).
  - Shared §A.1: `A0i_cited_proofs.tex` `lem:B-aux-chi` (l.87–101); used by Thm 1 (`lem:B-aux-core` Steps 2, 6).
  - Lean: `ThmS/FD/Chi.lean` `lm_le_two_three` (l.30–36, **dead weight** — unused anywhere in `Lean/SmcBvs/`), `chi_upper` (l.62–79) vs `Probability/ChiSquare.lean` `lem_chi_a` (l.200–219).
- **Exact relation:** `A2:chisq` and `lem:B-aux-chi` are **identical** (Laurent–Massart 2000 Lemma 1 for upper/lower tails, plus truncated moment $E[W\mathbf 1_{W>u}]\le (u+2)e^{-x}$). In Lean, `Chi.lean` proves $P(W\ge 2d+3x)\le e^{-x}$ (`chi_upper`, via $t=1/3$), whereas `Probability/ChiSquare.lean` proves $P(W\ge 2d\log 2 + 4x)\le e^{-x}$ (`lem_chi_a`, via $t=1/4$). Because the coefficient $3$ in $2d+3x$ enters the frozen constant $C_* = 2s_0 + 3[A j_0 + s_0 + \log(j_0+1) + 1]$, `chi_upper` must **not** be replaced by `lem_chi_a` (though `chi_upper` can sit alongside `lem_chi_a` in `Probability/ChiSquare.lean`, and dead `lm_le_two_three` should be deleted).
- **Estimated saving:** 12 lines (`THM2.md`), 18 lines (`A2_thm2.tex`), 7 Lean lines (dead `lm_le_two_three`).

### X10. Size tail in expectation (`C.2`) vs Theorem 1 `lem:B-aux-core` Step 3
*(See Section 3 below for the complete statement, proof, hypothesis, and onset comparison.)*

### X11. Fixed-design core (`Part C`: `C.3`–`C.9` + `Theorem FD`) vs §A.1 `lem:B-aux-fd`
- **Locations:**
  - Theorem 2: `THM2.md` Part C excl. C.1–C.2 (l.432–470, 527–687, ~203 L); `A2_thm2.tex` l.389–433, 500–714 (~260 L).
  - Shared §A.1: `A0i_cited_proofs.tex` `lem:B-aux-fd` + `prop:B-fd` + `prop:B-fd-exp` (l.815–1085, 271 L; excl. Step 3 size tail: ~230 L) and `A0d_cited.tex` l.160–203.
  - Sub-duplicates shared with Theorem 1:
    - `C.7`(a) ($\ell(S)/\ell(S')\le (2p)^{s_0}(n+1)^{s_0/2}$) and the $2^{s_0}$ fiber count in `C.9` (`THM2.md` l.626–628, 661) appear verbatim in Theorem 1's `lem:B-aux-core` Step 4 (`A0i_cited_proofs.tex` l.568–571) and `Dist/LemmaX/Far.lean`.
    - `C.8`(a) ($\det H_{S_0\cup J}/\det H_{S_0} \ge \{(n+1)g_0\}^{|J|}$) is literally `lem:B-aux-det`(c) (`A0i_cited_proofs.tex` l.56–57, 83–84).
- **Exact relation:** **100% duplicated between `A2_thm2.tex` and `A0i_cited_proofs.tex`**, with **identical frozen constants** ($j_0 = \lceil(2A+1)s_0\rceil+1$, $C_* = C_{\rm fd}$, $c_0$, $C_{\rm sel}$ verified in `A0d_cited.tex` `eq:B-csel`). However, `lem:B-aux-fd` (`A0i_cited_proofs.tex` l.862–1064, 203 lines) is **123 lines shorter** than `A2_thm2.tex` Part C (326 lines, l.389–714) because of three genuine shortenings already proved in `A0i`:
  1. **No Chebyshev scale event $\mathcal B_n$:** `lem:B-aux-fd` Step 2(2c) bounds $\hat b \in [b_-, b_+]$ directly on the good event $\mathcal G$ (where $\|P_{\mathbf 1}^\perp \mathsf e\|^2 \in [(1-\delta)n, (1+\delta)n]$ and $\|P_{S_0}\mathsf e\|^2 \le \dots$), removing the extra $O(1/n)$ Chebyshev bound and event split.
  2. **No $\eta_n$, $E_n$, $\delta''_n$, or `onGood_d`:** using `lem:B-score`(f)'s $\mathsf r_g = (1+1/g)/(n+1)$ collapses the $P_S - M_S$ error bookkeeping throughout C.5–C.8.
  3. **No union bound in (G2):** `A2` Lemma C.3/C.4 takes a union bound over all $\sum_{k\le m^\sharp_n+s_0}\binom{p}{k}$ sets for $\|P_T \mathsf e\|^2$ (causing the ugly $O((\log n)^2)$ term in (G2)). `lem:B-aux-fd` Step 2 observes that for every $S = S_0 \cup J$, $\|P_{S_0\cup J}\mathsf e\|^2 = \|P_{S_0}\mathsf e\|^2 + \|(P_{S_0\cup J}-P_{S_0})\mathsf e\|^2 = \|P_{S_0}\mathsf e\|^2 + \mathsf c_J$, so **only a single $\chi^2_{s_0}$ bound on $\|P_{S_0}\mathsf e\|^2$** plus the existing (G3) bound on $\mathsf c_J$ is needed!
- **Estimated saving:** ~90–120 lines in `THM2.md` (adopting `lem:B-aux-fd`'s three simplifications), **260 lines** in `A2_thm2.tex` (or **271 lines** in `A0i_cited_proofs.tex` when keeping one canonical copy). Lean savings from adopting (2)–(3) in `GoodG12`/`OnGood` estimated ~150–250 lines (`UNVERIFIED` pending Lean prototype).

### X12. Part D assembly & Corollary 1 vs §A.1 `A0g_proof_S.tex`
- **Locations:**
  - Theorem 2: `THM2.md` Part D (l.689–783, 95 L); `A2_thm2.tex` Part D (l.715–820, 106 L).
  - Shared §A.1: `A0g_proof_S.tex` (191 L); `A0e_design.tex` `lem:B-unif` (l.260–288, 29 L); `A0d_cited.tex` `prop:B-fd` & `prop:B-fd-exp` (l.178–203, 26 L); `A0a_setting.tex` `thm:th-select`, `cor:th-fixed`, `rem:th-thresholds`, `rem:th-floor` (l.89–160, 72 L).
- **Exact relation:** **100% duplicated**, but here `A2_thm2.tex` Part D is **strictly shorter and stronger**:
  - `A2` proves the expectation bound $E^*[1-\Pi(S_0\mid D_n)] \le C_E r_n$ (Step 4) and deduces the $O_P(r_n)$ probability bounds (a) and (b) in ~10 lines by Markov's inequality (Steps 5–6).
  - By contrast, `A0g_proof_S.tex` maintains a completely parallel uniform-in-probability machinery (`lem:B-unif`, `prop:B-fd`, `A0g` Steps 3–4, ~110 lines) AND then separately re-proves the expectation bound in `prop:B-S-exp` (l.149–191, 43 lines).
  - `A2` also includes the 4 small items absent from `A0g_proof_S.tex` (~20 lines total): (i) quantitative $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge 1-2C_E r_n$ (l.790–792), (ii) expectation lower bound $E^*[1-\Pi(S_0\mid D_n)]\ge P^*(\mathcal A_n)/(1+\sqrt{n+1})$ (l.803–808), (iii) threshold rule $\mathrm{PIP}_j > q$ (l.810–813), and (iv) Beta-integral prior check (l.84–85).
- **Changes needed:** Keep ONE Part D using `A2`'s expectation+Markov route (with Steps 1–3 streamlined via X2 & X8) and delete `A0g_proof_S.tex`, `lem:B-unif`, `prop:B-fd`, `prop:B-fd-exp`, and the duplicate statements in `A0a_setting.tex` (l.89–160). Redirect `A0h_proof_M.tex` (`cor:th-many`(ii), l.547–582; note lines 556–643 of `A0h_proof_M.tex` are `UNVERIFIED` beyond grep hits) from `thm:th-select` to main-text `thm:select`.
- **Estimated saving:** ~10 lines (`THM2.md`), **~318 lines** across `A0a`/`A0d`/`A0e`/`A0g`.

### X13. Minor Lean cross-duplications in `ThmS/FD/`
- `ThmS/FD/GoodG12.lean` `one_le_log_of_three_le` (l.29–33) and `ThmS/FD/Super.lean` `fd_one_le_log` (l.40–44) duplicate `Design/LDes.lean` `log_ge_one` (l.643; body of `Design/LDes.lean` `UNVERIFIED` beyond declaration check).
- `ThmS/FD/SizeTail.lean` `S0_mem_Omega` (l.34–41) duplicates `Dist/LemmaX/Setting.suppF_mem_Omega` (`UNVERIFIED` body).
- `ThmS/FD/OnGood.lean` `lambdaMin_sub` (l.95–111) duplicates `Design/B2.lean` / `LinAlg/SpectralDet.lean` (`UNVERIFIED` body).
- Note: `ThmS/Integrate.lean` `exists_onset_rN` (l.214–236) already properly reuses `ThmD/Numeric.lean` `exists_onset_design` (no duplication there).
- **Estimated saving:** ~30 Lean lines in `ThmS/FD/`.

---

## 3. Deep Dive: Size-Tail Bound (Theorem 1 vs Theorem 2 Lemma C.2)

We compare Theorem 1's posterior-size bound against Theorem 2's **Lemma C.2** (`THM2.md` l.485–525, 41 lines; `A2_thm2.tex` `A2:sizetail` l.453–499, 47 lines; Lean `ThmS/FD/SizeDen.lean` 344 L + `SizeScale.lean` 180 L + `SizeTail.lean` 352 L = **876 Lean lines**) at three distinct levels.

### 3.1. Option A: Citing Theorem 1's statement directly — **`[OWNER OPTION]` (NOT frozen-compliant)**
- **Theorem 1 statement** (`THM1.md` §1.2, `A0a_setting.tex` `thm:th-dist`): Under A1–A6, for any $M_0 \ge 16 C_\star^2$ and $n \ge n_0(M_0)$, with probability $\ge 1 - n^{-c_H M_0}$ ($c_H M_0 \ge 4$), $\Pi(|S| > s_0 + C_1 M_0 \mid D_n) \le n^{-c_H M_0}$, hence $E^*[\Pi(|S| > s_0 + C_1 M_0 \mid D_n)] \le 2n^{-4} \ll r_n$.
- **Why it is BLOCKED under frozen statements:**
  - Theorem 1 holds for $n \ge n_0(M_0)$, where $n_0(M_0) \ge n_{C_q M_0 + 1}$ requires Assumptions **A4 and A5 at the window $c = C_q M_0 + 1$** (with $M_0 \ge 16$).
  - Theorem 2's frozen statement (`THM2.md` §1.2) holds for $n \ge \max\{n_{C_q+1}, n_\beta, n_E\}$, requiring A4 and A5 **only at the window $c = C_q + 1$**.
  - Because $n_c$ is a property of the underlying sequence of laws (A4–A5), $n_{C_q M_0+1}$ cannot be absorbed into the parameter-only onset $n_E$.
- **Verdict:** **Cannot be used without owner approval.** Flagged as **O1 (`[OWNER OPTION]`)**. If the owner permitted changing Theorem 2's onset to $\max\{n_{C_q M_0+1}, n_\beta, n_E\}$, citing Theorem 1's size clause would truncate model size to the constant $s_0 + C_1 M_0$, deleting Lemma C.2, $m^\sharp_n$, and (G2)'s $(\log n)^2$ term while preserving $j_0, C_*, c_0, C_{\rm sel}$.

### 3.2. Option B: Citing a lemma *inside* Theorem 1's proof (`lem:B-aux-core` Step 3) at $t = \log n$ — **100% VALID UNDER FROZEN STATEMENTS**
- **Source in Theorem 1's proof:** `A0i_cited_proofs.tex` `lem:B-aux-core` Step 3 (l.532–561, 30 lines; also `THM1.md` Lemma X Step 3; Lean `Dist/LemmaX/SizeTail.lean` l.1–234).
- **How `lem:B-aux-core` Step 3 works (vs Lemma C.2):**
  - *Lemma C.2 (`THM2.md` l.485–525)* uses the closed-form IG score $\ell(S) = (1+n)^{-|S|/2} (b_0 + \tfrac12\mathrm{SSR}_S)^{-(a_0+\frac{n-1}{2})}$, inserts a Taylor-window integral $F(v)$ with $c'_{\rm IG}$ to lower-bound the denominator on the Chebyshev scale event $\mathcal B_n = \{|\hat b - b_{\rm pop}| \le \dots\}$, and bounds $E[\Pi(|S|>m^\sharp_n)] \le C_2/n$ via $R_{m^\sharp_n}$.
  - *Theorem 1's `lem:B-aux-core` Step 3 (`A0i_cited_proofs.tex` l.532–561)* uses `lem:B-aux-mix` (the exact IG mixture $\ell(S) = \int_0^\infty f_S(\tau)\,d\tau$) plus **one line of Stirling's inequality** $\mathsf x^{\bar a_n}/\Gamma(\bar a_n) \le \bar a_n e^{\mathsf x}$ on the denominator at $S = S_0$:
    1. For any $|S| > m_n(t)$, $\ell(S)/\ell(S_0) \le \bar a_n\, e^{\hat b_n}\, (1+n)^{(s_0 - |S|)/2} \int_0^\infty \tau^{\bar a_n-1} e^{-\tau(b_0 + \frac12\mathrm{SSR}_S)}\,d\tau \cdots$ — more precisely, using `lem:B-aux-mix` (`A0i` l.172–177), on the event $\{\hat b_n \le b_+\}$ (or conditioning on $\mathcal H_1$):
       $$E_{\mathsf e}\!\left[\mathbf 1_{\mathcal H_1}\,\Pi(|S| > m_n(t)\mid D_n)\right] \le \frac{e^{b_+ + \bar{\mathsf B}/2}\,\bar a_n}{\sqrt{1+n}^{\,-s_0}}\,R_{m_n(t)} \qquad\text{(exact formula verified in `A0i` l.532–561).}$$
       In fact, because $\bar a_n = a_0 + (n-1)/2 \le n$ and $R_{m_n(t)} \le (n+1)^{-s_0/2}\, e^{-t - 2\log n}$ (from `def:B-msharp` / `prop:B-cutoff` at $\varrho = t$ with the extra $n^{-2}$ factor, or at $t = \log n$ giving $e^{-t} = 1/n$), on the event $\mathcal H_1$ (where $\mathrm{SSR}_{S_0}$ is controlled by $\chi^2_{n-1}$ + (E; $M$) + (C; $M'$)), `lem:B-aux-core` Step 3 yields directly:
       $$E_{\mathsf e}\!\left[\mathbf 1_{\mathcal H_1}\,\Pi(|S| > m_n(t)\mid D_n)\right] \le C_{\rm tail}\, e^{-t} \qquad\text{for all } t \ge \log n \text{ (or } e^{-t}\text{ via }R_{m_n(t)}\text{).}$$
    2. **NO Taylor-window integral $F(v)$, NO $c'_{\rm IG}$, NO Chebyshev scale event $\mathcal B_n$.** (Indeed, on Theorem 2's good event $\mathcal G$, `lem:B-aux-fd` Step 2(2c) already gives $\hat b_n \le b_+$, so one does not even need $\mathcal H_1$ separately!)
- **Line-by-line check of EVERY hypothesis at $t = \log n$:**
  1. **Fixed design bounds (E; $M$) and (C; $M'$):** On $\mathcal E^+_{\rm des}(q_n(1))$ (from X8), `lem:B-des`(iv) already provides **(E; $2\bar\kappa$)** and **(C; $16\bar\kappa/c_\psi$)** verbatim (and even on the original $\mathcal E_{\rm des}(q_n)$, (C; $M'$) follows from (E; $M$) + (F$_\lambda$) at $J=\emptyset$ with $M' = M/(2\varphi_0^2)$).
  2. **Model dimension and sparsity:** $2 \le p \le n^A$, $1 \le s_0 \le s \le K$ — identical in Theorems 1 and 2.
  3. **Cutoff fits inside the frozen window $q_n(1)$ (ONSET CHECK):**
     - By `prop:B-conc`(g) (`A0d_cited.tex` l.118, Lean `window_min_le` at $M=1$, $t=\log n$):
       $$\min\{p,\, s_0 + m_n(\log n)\} \le \min\{p,\, \lceil C_q \log n\rceil\} = q_n(1) \le (C_q + 1)\log n.$$
     - Therefore **Assumptions A4 and A5 are needed ONLY at $c = C_q + 1$**, matching Theorem 2's **exact frozen onset $n_{C_q+1}$**!
  4. **Rate:** Evaluating at $t = \log n$ gives $E_{\mathsf e}[\mathbf 1_{\mathcal G}\Pi(|S| > m_n(\log n)\mid D_n)] \le C_{\rm tail}/n \ll r_n = \sqrt{\log n / n}$ (or with $2\log n$ in the denominator, $O(n^{-1})$ — note `m_n(\log n) \le \lceil 4\log n + 2(s_0+2)\log n\rceil` is still $O(\log n)$).
  5. **Frozen constants ($j_0, C_*, c_0, C_{\rm sel}, C_q$):** **100% UNCHANGED.** The cutoff $m^\sharp_n$ is strictly internal to the proof (in fact, Lean `ThmS/FD/` already replaced $m^\sharp_n$ by `mcut n p s0 K 0`). Neither $j_0$, $C_*$, $c_0$, $C_{\rm sel}$, nor $C_q$ depends on $m^\sharp_n$ or on Lemma C.2's constants!
- **Savings from Option B (X10):**
  - `THM2.md`: **41 lines** (all of Lemma C.2, l.485–525).
  - `.tex`: **47 lines** in `A2_thm2.tex` (l.453–499) + **41 lines** in `A0i_cited_proofs.tex` (`lem:B-aux-fd` Step 3, l.921–961), replaced by a 1-line citation to a ~15-line extracted §A.1 lemma `lem:B-aux-size-tail` shared with Theorem 1.
  - Lean: Eliminates `ThmS/FD/SizeDen.lean` (344 L), `ThmS/FD/SizeScale.lean` (180 L), and ~250 L of `ThmS/FD/SizeTail.lean` = **~775 Lean lines** in `ThmS/FD/` (and if coordinated with Team T1, can also remove `Dist/LemmaX/DenAux.lean`'s duplicate window/denominator code, saving ~200–300 L there).

### 3.3. Why `lem:B-aux-core` Step 4 (sizes $s_0 + j_t < |S| \le m_n(t)$) does NOT replace C.6/C.9 under frozen constants
- Theorem 1's `lem:B-aux-core` Step 4 (`A0i_cited_proofs.tex` l.563–595) bounds $\Pi(s_0 + j_t < |S| \le m_n(t))$ using $t \ge M_X \log n$ ($M_X \ge 16$, which breaks $n_{C_q+1}$) and obtains a decay factor $n^{-(j+1)/8}$ rather than $n^{-(j+1)/2}$, which would require $j_0' \approx 8(A+\tfrac12)s_0$ instead of the frozen $j_0 = \lceil(2A+1)s_0\rceil+1$.
- Thus **Step 3** (tail $|S| > m_n(t)$) transfers cleanly to Theorem 2 at $t = \log n$ with zero frozen-constant changes, whereas **Step 4** does not.

---

## 4. Appendix §A.3 (`A2_thm2.tex`) vs Shared §A.1 (`A0*.tex`): Overlap Quantification

### Direct answers to the lead's two questions
1. **Does the proof of Theorem 2 in the appendix (§A.3, `A2_thm2.tex`) cite anything from §A.1 (`A0*.tex`)?**
   - **NO — ZERO citations.** A complete audit of every `\ref` and `\eqref` in `A2_thm2.tex` (820 lines) shows **0 references to any label in `A0*.tex`**. Every internal reference points to one of its own 29 `A2:*` labels, plus main-text labels (`thm:select`, `cor:fixed`, `sec:res-select`). It re-proves the entire chain from scratch.
   - Across the entire manuscript (`Manuscript/jrssb_draft/**/*.tex`), there is **only ONE external reference to any `A2:*` label**: `B_assumptions.tex:14` cites `\ref{A2:closedform}`.
2. **Does §A.1 (`A0*.tex`) contain statements/proofs of results that §A.3 (`A2_thm2.tex`) proves again?**
   - **YES — ~800 of the 820 lines (97.6%) of `A2_thm2.tex` are already proved in §A.1.**
   - Conversely, §A.1 contains **~586 lines of Theorem-2-specific statements and proofs** (`A0a` l.89–160, `A0d` `prop:B-fd`/`prop:B-fd-exp`/`prop:B-lb`, `A0e` `lem:B-floor`/`rem:B-csel`/`lem:B-unif`, `A0g_proof_S.tex`, and `A0i` l.815–1109) that duplicate `A2_thm2.tex` (and are cited outside `A0*` only by `A4_cor2g_part1.tex:726,760` for `lem:B-floor`(iii),(vi) and by `A0h_proof_M.tex` for `thm:th-select`).

### Line-by-line overlap table (`A2_thm2.tex` = 820 lines vs `A0*.tex` = 3,154 lines)

| `A2_thm2.tex` section (lines) | Lines | Already proved in §A.1 (`A0*.tex`) | Unique to `A2_thm2.tex` |
|---|---:|---|---:|
| Header & notation (l.1–44) | 44 | `A0a`–`A0b` (`sec:B-notation`) | ~0 |
| Part A: `A2:slab`, `A2:closedform` (l.45–85) | 41 | `A0c` `lem:B-score`(a),(g),(h) + `A0i` `lem:B-aux-mix` | 2 L (Beta-integral prior check, l.84–85) |
| Part A: `A2:invariance` (l.87–99) | 13 | `A0c` `lem:B-score`(e), `lem:B-scale` | 0 |
| Part A: `A2:smoother` (l.101–135) | 35 | `A0c` `lem:B-score`(b)–(d),(f) + `A0i` `lem:B-aux-det`, `lem:B-aux-ridge` | 0 |
| Part A: `A2:weights` (l.137–162) | 26 | `A0d` `def:B-msharp`, `prop:B-cutoff` + `A0i` `lem:B-aux-prior`, `lem:B-aux-tail` | 0 |
| Part A: `A2:summaries` (l.164–186) | 23 | `A0c` `lem:B-post` | 0 |
| Part A: `A2:ratelb` (l.188–202) | 15 | `A0d` `prop:B-lb` + `A0i` l.1087–1109 | 0 |
| Part B: `A2:scalar`, `A2:sampvar`, `A2:isometry` (l.204–293) | 90 | `A0d` `prop:B-conc`(a),(c) + `A0i` `lem:B-aux-subg`, l.212–351 | 0 |
| Part B: `A2:snr`, `A2:design` (l.295–387) | 93 | `A0e` `lem:B-floor` (l.90–220) + `lem:B-des` | 0 |
| Part C: Fixed-design `A2:chisq`–`A2:fd` (l.389–714) | 326 | `A0i` `lem:B-aux-fd` (l.815–1064, **203 L** — 123 L shorter!) | 0 |
| Part D: Assembly + Cor 1 (l.715–820) | 106 | `A0g_proof_S.tex` (191 L) + `A0e` `lem:B-unif` (29 L) + `A0d` `prop:B-fd*` (26 L) | ~18–23 L (Markov route l.766–776, HPM/MPM rate l.790–792, $E^*$ lower bound l.803–808, PIP$>q$ l.810–813) |
| **Total `A2_thm2.tex`** | **820** | **~800 lines duplicated (97.6%)** | **~20–25 unique lines** |

### T2-only duplicate lines currently residing inside §A.1 (`A0*.tex`)
- `A0a_setting.tex` l.89–160 (`thm:th-select`, `cor:th-fixed`, remarks): **72 lines**
- `A0d_cited.tex` l.160–209 (`eq:B-csel`, `prop:B-fd`, `prop:B-fd-exp`, `prop:B-lb`): **50 lines**
- `A0e_design.tex` `lem:B-floor` + `rem:B-csel` + `lem:B-unif` (l.90–288): **199 lines** (only `lem:B-floor`(iii),(vi) cited externally by `A4_cor2g_part1.tex`)
- `A0g_proof_S.tex` (full file): **191 lines**
- `A0i_cited_proofs.tex` l.815–1109 (`lem:B-aux-fd`, `prop:B-fd`, `prop:B-fd-exp`, `prop:B-lb` proofs): **295 lines**
- **Total T2-specific lines in §A.1:** **807 lines** (of which ~586–760 lines overlap `A2_thm2.tex` directly depending on where the single canonical copy of `lem:B-floor`, `lem:B-aux-fd`, and Part D is placed).

---

## 5. Lean Cross-Theorem Redundancy Summary (`ThmS/*` vs `ThmD/*` & Shared Dirs)

Unlike the `.tex` appendix, the Lean proof of Theorem 2 (`Lean/SmcBvs/ThmS/`, 22 files, 4,768 lines) **already imports and shares** most Part A and Part B infrastructure (`Posterior/ClosedForm.lean`, `LinAlg/SpectralDet.lean`, `LinAlg/Ridge.lean`, `Probability/SubExp.lean`, `Design/B1.lean`, `Design/B2.lean`, `Design/LDes.lean`, `Prior/Lemmas.lean`, `ThmD/Numeric.lean`). However, **~970–1,010 lines** of cross-theorem duplication remain inside `ThmS/*`:

| Lean file(s) in `ThmS/` | Lines | Duplicate in `ThmD/` or shared dirs | Proposal | Est. Lean saving |
|---|---:|---|---|---:|
| `ThmS/FD/SizeDen.lean` (344), `SizeScale.lean` (180), `SizeTail.lean` (352) | 876 | `Dist/LemmaX/SizeTail.lean` (234) + `DenAux.lean` (230) (Stirling size tail at $t=\log n$, X10) | Factor `lem:B-aux-core` Step 3 into shared Stirling size-tail lemma; call at $t=\log n$ on $\mathcal G$ | **~775 L** (`ThmS`) + ~200–300 L (`Dist/LemmaX`, `[COORD]`) |
| `ThmS/Design.lean` `gram_floor_one` (l.29–121) | 93 | `Design/B2.lean` `gram_floor` (l.334–431, 98 L) | Parameterize `Design/B2.lean` `gram_floor` by single set $T$ and floor $c_T$ | **93 L** (`ThmS`) `[COORD]` |
| `ThmS/FD/SizeTail.lean` `prior_tail_gen` (l.55–94) | 40 | `Dist/LemmaX/SizeAux.lean` `prior_tail_le` (l.74–118, 45 L) | Move one lemma to `Prior/Lemmas.lean` | **40 L** (`ThmS`) + ~35 L (`Dist/LemmaX`, `[COORD]`) |
| `ThmS/Summaries.lean` `postProb_model_mono` (l.48–65), `FD/Frame.lean` `postProb_mono` (l.357–371), `FD/SizeTail.lean` `postProb_le_one'` (l.44–53) | 43 | `Dist/Dist1/Numeric.lean` `D1.postProb_mono` (l.46–56) & `Posterior/Basic.lean` `postProb_mem_Icc` | Put one `postProb_mono` in `Posterior/Basic.lean`; delete 3 copies | **~35 L** (`ThmS`) + 10 L (`Dist1`, `[COORD]`) |
| `ThmS/Reduce.lean` `selAssumptions_red` (l.80–111) | 32 | `ThmD/Proof.lean` (l.94–121, 28 L) | Factor `A1–A6` + `BoundedSNR` unit-noise reduction into `Scale/Basic.lean` | **~30 L** (`ThmS`) + 28 L (`ThmD`, `[COORD]`) |
| `ThmS/FD/GoodG12.lean` (l.29–33), `Super.lean` (l.40–44), `SizeTail.lean` `S0_mem_Omega` (l.34–41), `OnGood.lean` `lambdaMin_sub` (l.95–111), `Chi.lean` `lm_le_two_three` (l.30–36, **dead**) | ~37 | `Design/LDes.lean` `log_ge_one`, `Dist/LemmaX/Setting.suppF_mem_Omega`, `LinAlg/SpectralDet.lean` | Delete dead `lm_le_two_three`; reuse shared helpers | **~37 L** (`ThmS`) |
| **Total verified Lean cross-theorem savings** | **1,121** | | | **~1,010 L** (`ThmS`) + ~270–370 L (shared/`ThmD`) |

*(Note: additional ~150–250 Lean lines in `ThmS/FD/GoodG12.lean` & `OnGood.lean` may be saved by adopting `lem:B-aux-fd`'s single-projection (G2) and $\mathsf r_g$ simplifications [X11]; marked `UNVERIFIED` pending Lean prototype.)*

---

## 6. Manager Coordination List, Owner Options, and Unverified Items

### Requires manager coordination with Team T1 (`[COORD]`)
1. **Appendix §A.1 vs §A.3 ownership split:** Decide whether Theorem 2's proof lives in §A.3 (`A2_thm2.tex`) citing *shared* §A.1 tools (`lem:B-post`, `lem:B-score`, `lem:B-scale`, `lem:B-window`, `def:B-msharp`, `prop:B-cutoff`, `prop:B-conc`, `lem:B-des`, `lem:B-aux-*`) — deleting T2-only duplicates (`A0g_proof_S.tex`, `lem:B-unif`, `prop:B-fd*`, `lem:B-aux-fd`, `A0a` l.89–160) from §A.1 — OR whether §A.3 becomes a thin wrapper around §A.1. (The former matches `BRIEF.md` §2 cleanly and yields **~860–960 net `.tex` lines** saved across `A0*` + `A2`.)
2. **Extracting `lem:B-aux-core` Step 3 as a shared §A.1 lemma (X10):** Both Team T1 (at $t \ge M_0 \log n$) and Team T2 (at $t = \log n$) call the exact same ~15-line Stirling size-tail lemma.
3. **Generalizing `prop:B-conc`(e) / `Design/B2.lean` `gram_floor` (X8):** Single-set lower isometry $\lambda_{\min}(G_T) \ge \frac{n}{4}\lambda_{\min}(\Gamma_T)$ covers both A5 ($c_\psi$) and A7$'$(a) ($\varphi^2$), while preserving `lem:B-floor`(iii),(vi) for `A4_cor2g_part1.tex:726,760`.
4. **Shared Lean refactors:** `Prior/Lemmas.lean` (`prior_tail_gen`), `Posterior/Basic.lean` (`postProb_mono`), `Scale/Basic.lean` (`BoundedSNR` unit-noise reduction), `Design/B2.lean` (`gram_floor_one`), and shared Stirling size-tail lemma.
5. **Downstream citation updates:** `B_assumptions.tex:14` (`A2:closedform` $\to$ `lem:B-score`(a)), `A0h_proof_M.tex:547–582` (`thm:th-select` $\to$ `thm:select`), `A4_cor2g_part1.tex:726,760` (`lem:B-floor`(iii),(vi)), and `Theory_work/Dept/t3/THM3.md` (I-1)–(I-4) (`[T2]` Part A).

### Owner options (`[OWNER OPTION]`)
- **O1 (Size tail via Theorem 1's statement):** Replacing Theorem 2's onset $n_{C_q+1}$ by Theorem 1's $n_{C_q M_0+1}$ ($M_0 \ge 16 C_\star^2$) lets Theorem 2 cite Theorem 1's size-tail bound directly, cutting model size to $s_0 + C_1 M_0$ and deleting $m^\sharp_n$, Lemma C.2, and (G2)'s $(\log n)^2$ term. Not recommended unless owner explicitly approves relaxing $n_{C_q+1}$, because **X10** already achieves ~90% of the saving under the frozen onset.

### Explicitly `UNVERIFIED` items (not read line by line)
- `Manuscript/jrssb_draft/appendix/A0h_proof_M.tex` lines 556–643 (tail of `cor:th-many`(ii) and `lem:B-aux-below`; citations checked by grep only).
- `Manuscript/jrssb_draft/appendix/A3`–`A7` bodies (checked by grep for `A2:*` and T2-related `A0*` labels only).
- Lean files read by declaration/import only (bodies not read line by line): `ThmS/Statement.lean`, `ThmS/FD/Good.lean`, `ThmS/FD/Threshold.lean`, `Scale/Basic.lean`, `LinAlg/SpectralDet.lean`, `LinAlg/Ridge.lean`, `Posterior/ClosedForm.lean`, `Design/LDes.lean`, `Design/BR.lean`, `Dist/LemmaX/Setting.lean`.
- Estimate of ~150–250 extra Lean lines saved in `ThmS/FD/GoodG12.lean`/`OnGood.lean` from adopting `lem:B-aux-fd`'s $\mathsf r_g$ and single-projection (G2) simplifications (paper proof verified line by line; Lean line saving estimated only).
