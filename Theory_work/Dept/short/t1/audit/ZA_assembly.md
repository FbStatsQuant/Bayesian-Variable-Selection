# Z-A audit: assembly of Theorem 1, §A.2, A0f, Corollary 2(i), commentary, Lean ThmD (CP-A)

Agent Z-A (Opus 5.5), 2026-12-08. Branch `dept/theory-t1-short` at `e60aa1d9`. Read: `A1_thm1.tex` (all), `A0f_proof_D.tex`
(all), `A0d_cited.tex` (all), `A0i_cited_proofs.tex` l.402–813 (proof of Prop. `prop:B-contract`), `A0h_proof_M.tex`
l.478–562, `A0a`/`A0b` where Theorem 1 uses them, `B_assumptions.tex` l.40–160, `B2_result_remarks.tex` l.1–30,
`THM1.md` (A, C, E–I), Lean `ThmD/*`, `Size/Tail`, `Dist/Dist1.lean` (header), `ThmS/Reduce.lean` l.80–125, `check.sh`.
Path labels follow TEAM_BRIEF §8 (ON-T1 / ON-T2 / SHARED / LATER / OFF). "pp" uses ≈57 tex lines per page (A1 is 680
lines on pp 103–114).

## 0. Headline findings (verified)

1. **The good-event detour is unnecessary.** Prop. `prop:B-contract` (A0d l.130–139, display `eq:B-contract`) *already*
   bounds $P^*[\Pi\{d_H>C_{\rm ct}\sqrt{t/n}\ \text{or}\ |S|>s_0+C'_{\rm ct}t/\log n\mid D_n\}>e^{-c_{\rm ct}t}]$ by
   $3e^{-c_{\rm ct}t}+P^*(\mathcal E^{\rm if}_t{}^c)$, **with the size clause**, and its proof (A0i l.798–801) covers the
   data sets without a defined posterior under the global convention of A0b l.165–171 ($\Pi$ of a bad set read as 1 off
   $\mathcal P_n=\{p_{\rm ret}\ge2,\ y\text{ non-constant}\}$, which is exactly the theorem's "no defined posterior").
   So $\mathfrak F_n\subseteq\{\Pi(\mathrm{Bad}_t\mid D_n)>e^{-c_\star t}\}$ (pointwise) and the display, plus
   $\mathcal E^M_{\rm des}\subseteq\mathcal E^{\rm if}_t$ (A0f Step 4), give Theorem 1 at once. The design failure is
   counted once automatically (the display has a single remainder). Everything built to get around this, i.e. A0f's
   Lemma `lem:B-D-exc`, the larger convention $F_n^+$ / "$p_{\rm ret}<p$ charged as failure", A1's Lemma
   `A1:lem:joint` (a third copy of A0i l.773–796), Lemma `A1:lem:support`, (I-4)(a)–(e), (I-5)(c2)/(c3) cross-checks, is
   OFF. **Lean already does this:** `dist1_good` returns the display form with remainder $P(G^c)$, and `ThmD/Proof.lean`
   has no good-event lemma, no $F_n^+$, no support lemma (THM1.md L-Δ8 says so for the support lemma).
2. **The paper proves Theorem 1's assembly three times:** A0i l.773–803 (inside the proof of `prop:B-contract`), A0f
   l.81–207 (density-only, via `lem:B-D-exc`), A1 l.222–354 (with size clause, again from the pieces).
3. **Proposition th-dist (A0a l.75–90, proof A0f) need not exist.** It is cited only inside §A.1: roadmaps (A0_prelim
   l.22–32, A0d l.3–13, A0e l.14, A0c l.289), the notation table (A0b), and Prop. `cor:th-many`(i) (A0h l.538–545), which
   is itself the density-only shadow of Cor 2(i) and is cited by nothing outside §A.1. No main-text section and no
   A2–A7 appendix cites it. Working proofs: COR2G.md l.1097/1707 uses "[D] Theorem D.1" (density-only) as an input,
   but the paper's Cor 2G (`A4_cor2g_part2.tex` l.81–97) already cites **Theorem 1** "in its explicit-constant form"
   ($M_0$, $c_H$, $n_0^{\rm ref}(M)$), plus "Step 1" of Theorem 1's proof (l.509) and its design events (l.514); the
   density part follows by note 3. So Cor 2G is a LATER user of Theorem 1's *named constants and Step 1*, which the
   route below keeps; it does not need Prop. th-dist. COR3 cites [PD] Lemma D-3.1(b) only (constant response null,
   l.640, 1024), a two-line fact. Its content is note 3 of Theorem 1 (one line). Lean keeps the density forms
   `thm_th_dist_density`, `thm_th_dist_window_density` (signed Lean mains, frozen) but they are already 1-line
   corollaries of the joint theorem. **Recommendation: delete Prop. th-dist and A0f; Theorem 1 is proved once.**
4. **Proposition C is proved twice:** A1 l.548–680 (`A1:prop:C`, 133 lines) and `B_assumptions.tex` l.88–160
   (`prop:B-A5`, same sequence, same (i)–(iv), same proof, ≈73 lines). The A1 copy is pure duplication.
5. **Proposition S** (A1 l.457–546, 91 lines with Lemma `A1:lem:super` and the "values of the constants" paragraph) is
   cited by nothing (`A1:prop:S` has no `\ref`); B2 remark 4 restates its conclusion $C_1\ge2c_H$ without a reference.
   It also makes §A.2 depend on Theorem 2 / Corollary 1 (expectation bound), a forward dependency.

## 1. Length ledger (path label per unit)

### 1a. Paper, §A.2 (`A1_thm1.tex`, 680 lines ≈ 12 pp)
| Unit | Lines | Label | ON after rewrite |
|---|---|---|---|
| Header, roadmap, `\todo` | 1–19 (19) | OFF (narration) | 2 |
| Conventions: defined posterior, $B_n$, $\mathfrak F_n$, outer $P^*$ | 21–45 (25) | ON-T1 (8) / OFF: response scale, two supports (17) | 8 |
| "Results used" (I-1)–(I-7), incl. `\todo` | 47–150 (104) | OFF (restatement of §A.1 inside §A.2) | 0 |
| Constants, Lemma `A1:lem:dep`, arithmetic `A1:eq:arith` | 152–196 (45) | ON-T1 (≈15) / OFF: 33-vs-32, $C^{(k)}$ formula, admissibility aside | 15 |
| Lemma `A1:lem:support` + (C.4) | 198–220 (23) | OFF ($s_0^{\rm ret}\le s_0$ is one clause; on $\mathcal E_1$ they agree) | 0 |
| Lemma `A1:lem:joint` | 222–256 (35) | OFF (= A0i l.773–796 = `lem:B-D-exc`(c2)) | 0 |
| Proof, Steps 0–5, $F_n^+$, (α), (β) | 258–354 (97) | ON-T1 core ≈40 / OFF: $F_n^+$, cross-checks, "unchanged" narration | 40 |
| Uniformity remark; "where each assumption is used" table | 356–376 (21) | OFF | 0 |
| Note 3 (two parts) | 380–383 (4) | ON-T1 (signed note) | 2 |
| Lemma `A1:lem:uniq` (note 5) + reading | 385–410 (26) | ON-T1 (signed note 5) ≈9 / OFF: reading paragraph | 9 |
| Almost-sure form (note 8) | 412–423 (12) | ON-T1 (signed note 8) | 6 |
| Proof of Cor 2(i), `\todo` on Cor 3 | 425–454 (30) | ON-T1 ≈8 / OFF: item 1 re-proof of uniqueness of $\beta^{\mathcal C}$ (stated in §2 l.195, A0a l.179), restatement of R-M1, `\todo` | 8 |
| Values of constants; Lemma `A1:lem:super`; Prop. S | 456–546 (91) | OFF (commentary; nothing signed needs it) | 0 |
| Prop. C | 548–680 (133) | OFF (duplicate of `prop:B-A5`) | 0 |
| **Total** | **680** | **ON ≈ 90 / OFF ≈ 590** | **≈90 (1.6 pp)** |

### 1b. Paper, §A.1 parts used by the assembly
| Unit | Lines | Label | Note |
|---|---|---|---|
| A0f: intro, (R-a)–(R-d) | 3–26 (24) | OFF (R-a/R-b/R-c become 3 clauses in the new proof) | — |
| A0f: constants, $n_0(M)$ | 28–45 (18) | ON-T1, **moved** to §A.2 (then A0f copy OFF) | not shared |
| A0f: "exceptional data sets", larger convention | 47–63 (17) | OFF | — |
| A0f: setting + Lemma `lem:B-D-exc` (a)–(c3) + proof | 65–129 (65) | OFF; only (b) "constant $y$ is null" is used — by nobody once the display is cited (it is inside A0i); COR3 l.640 cites [PD] D-3.1(b), redirect to A0i/one line | LATER pointer for COR3 |
| A0f: Prop. `prop:B-D-explicit` + proof Steps 0–5 | 131–207 (77) | ON-T1 core ≈35 **moved** into §A.2; rest OFF | — |
| A0f: Remark `rem:B-D-as` | 209–216 (8) | OFF (duplicate of note 8; no `\ref`) | — |
| A0a: Prop. `thm:th-dist` + paragraph | 75–90 (16) | OFF (= note 3) | §A.1 text, T1-only |
| A0h: Prop. `cor:th-many`(i) statement + proof (i) | ≈218–221, 539–545 (≈12) | OFF (= Cor 2(i) density part) | (ii): see Q2 |
| A0h: Lemma `lem:B-red` (R-M1) (a)–(d) | 486–536 (51) | ON-T1 (a)–(d) ≈30; (e) ≈15 not used by Cor 2(i) (A4–A6 are hypotheses) | LATER: COR3 (A5_cor3 l.21, 607 use (a)) |
| A0d: `prop:B-contract` display + dependence | 123–139 (17) | ON-T1 (not SHARED: cited only by A0b/A0d/A0f/A0i/A1) | — |
| A0d: four-event bullets, "Moreover" explicit $c=\tfrac12$, $33$, $C_{\rm ct}$ formula, $t\ge16$, l.156–158 | 140–158 (19) | OFF in the direct route (sharper than needed; only commentary 132/528 used them) | Z-B block owns A0i side |
| A0i: "general noise variance" paragraph | 805–812 (8) | OFF if `prop:B-contract` is stated at unit noise (the theorem rescales anyway; Lean `dist1_good` is unit-noise) | Z-B block |
| A0b: rows for $c_H,M_0,n_0(M)$ of Prop. th-dist, $\mathcal E^{\rm if/tr/int/post/good}$, $\mathrm{Bad}_t,\mathcal F_n,\mathcal E^{\rm const}$, $C_\star,\dots$ | ≈6 rows | OFF / redirect | — |
| Lemma `lem:B-scale`, `lem:B-window`, `lem:B-des`, `prop:B-conc`, `def:B-fd` (E),(C),(ND), $m_n(t)$ | — | ON-T1 (Z-C sizes them); `B-window` SHARED (A0g); `B-des` LATER too (A4, A5) | not cut here |

### 1c. Working proof `THM1.md` (995 lines)
Part A+B (1–170) frozen. Part C (171–527, 357 lines): ON ≈100 after the same rewrite (C.1 pinned-input restatements
80 lines, C.3/C.3a 45 lines, F_n^+ text OFF). Part D (528–735, 208): OFF (commentary). Parts E–I (736–995, 260): ledger and
Lean delta; ≈50 needed for CP-B, rest provenance (F.4 "match with [PD]", F.5 numerics, G, H) OFF.

### 1d. Lean (import closure of the four mains; `ThmD` only; Dist/Design/Scale are other blocks)
| File / declaration | Lines | Label | Compressible |
|---|---|---|---|
| `ThmD/Proof.lean` module doc 8–34 | 27 | OFF (doc) | — |
| `thm_th_dist_window` 42–260 | 219 | ON-T1 | ≈70: `hSNR'` 105–121 (17) duplicates `ThmS/Reduce.lean` `selAssumptions_red` l.91–106; the scale chain `hincl`+`h1` 176–243 (68) re-derives what `postProb_scaleY`/`exceptional_scaleY` (ThmS/Reduce l.113–125) and `iidLaw_affine` give; the `le_trans (le_max…)` ladder 73–85 (≈9 by `max_le_iff`) |
| `thm_th_dist` 262–293 | 32 | ON-T1 | — |
| `density_failure_subset`, `thm_th_dist_window_density`, `thm_th_dist_density` 295–341 | 47 | ON-T1 (signed mains, frozen; already 1-line corollaries) | ≈5 |
| `ThmD/Companion.lean` | 44 | defs `SubGaussianAt`, `NoNearCollinearityAt` (12) SHARED (ThmS/Statement, ThmS/Design); doc 32 OFF | doc |
| `ThmD/Statement.lean` | 25 | docstring only, imported by Companion: OFF as a file | merge doc |
| `ThmD/Numeric.lean` | 130 | ON-T1; `exists_onset_design` SHARED (ThmS/Integrate) | ≈30: inline single-use `log_le_four_rpow`; fold `exists_onset_six` into `exists_onset_design`; Mathlib `isLittleO_log_rpow_atTop` for `exists_window_onset` |
| `ThmD/NonVacuity.lean` | 308 | OFF: **not in the import closure of any main** (only `SmcBvs.lean` l.11 imports it); a G-d gate artifact | exclude from ledger |
| `Size/Tail.lean` | 9 | OFF: placeholder, no declarations, imported only by `SmcBvs.lean` l.25 | delete |
| `Assumptions/Basic`, `Model/Data`, `Model/Truth` | 69+72+78 | ON-T1 / SHARED (frozen statement vocabulary) | none proposed |
| **ThmD in cone** | **542** | | **≈120–140 (≈25%)** |

## 2. Audit table

| ID | cat | location | what | action | est. saving | used elsewhere / SHARED? | risk | conf |
|---|---|---|---|---|---|---|---|---|
| A1 | R4+R2 | A0f l.47–207; A1 l.222–354 | good-event route ($\mathcal E^{\rm good}$, `lem:B-D-exc`, $F_n^+$) to a bound the display `eq:B-contract` already states | prove Thm 1 from the display: $\mathfrak F_n\subseteq\{\Pi(\mathrm{Bad}_t)>e^{-c_\star t}\}$, $\mathcal E^M_{\rm des}\subseteq\mathcal E^{\rm if}_t$ | ≈170 (≈3 pp) | `lem:B-D-exc`: A0f, A1 only; COR3 cites [PD] D-3.1(b) (one line, redirect) | low: convention A0b l.165–171 matches; centre: $s_0^{\rm ret}\le s_0$ makes $B_n\subseteq$ display set under either reading | H |
| A2 | R1 | A1 l.222–256 vs A0i l.773–796 vs A0f l.113–118 | joint bound on the good event proved 3× | delete A1 Lemma joint (and A0f (c2)) | 35 (+15) | none outside | none (A0i proof stays) | H |
| A3 | R1/R3 | A0f all; A0a l.75–90; A0h `cor:th-many`(i) | Prop. th-dist = Thm 1's first part (note 3); proved separately | delete Prop. th-dist and A0f; note 3 = 1 line; delete `cor:th-many`(i) | ≈216+16+12 (≈4.3 pp) | only §A.1 roadmaps/notation; Cor 2G uses Thm 1's constants + Step 1, not th-dist (Q7); Lean density mains stay (frozen, 1-line) | low; §A.1 file edits → manager coordinates though items are T1-only | H |
| A4 | R1 | A1 l.47–150 | "Results used" restates §A.1 statements with ports | cite by label inside the proof | 104 (1.8 pp) | — | none | H |
| A5 | R3 | A1 l.198–220 | retained-vs-population support lemma | one clause: on $\mathcal E^M_{\rm des}$ $p_{\rm ret}=p$ (B-des(i)); in any case $s_0^{\rm ret}\le s_0$ | 23 | Lean has none (L-Δ8) | none | H |
| A6 | R3 | A1 l.132–143, 322–345; A0f l.47–63 | cross-checks (I-5)(c2)(c3); larger convention $F_n^+$; "counted once" narration | drop | ≈45 | — | none | H |
| A7 | R2 | A1 l.152–196; A0f l.28–45; A0d l.140–141; A0i | constant bookkeeping: $C^{(k)}$ formula, $C'_\star=33$ vs 32, $c_\star=\tfrac12$, $\max\{1,\cdot\}$ in $M_0$, $3$ and $2s$ in $n_0^{\rm A}$ | generic: $c_\star:=\min_kc_{\rm ct}$, $C_\star:=\max_k\max\{1,C_{\rm ct}\}$, $C'_\star:=\max_kC'_{\rm ct}$, $M_{0\star},n_{0\star}$ maxima ($k\le s$; R-c monotonicity); $c_H=c_\star/(2C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$, $C_1=C'_\star/C_\star^2$; Lemma dep = 1 sentence | ≈30 | explicit 33/½ used only by commentary (note 4, B2 r.4 has no numbers), COR3 `\todo` l.452–454 obsolete (COR3 now consumes Cor 2(i), COR3.md l.48) | low; note 2 structure of $n_0(M)$ unchanged; dropping "3, 2s" from the max is value-neutral only if kept implied — safer to keep them as written (0 lines) | M |
| A8 | R2 | A1 l.346–350; A0f l.198–203 | (α)/(β) two onsets | optional: one onset $n_R$ with both inequalities | ≈3 | Lean separate lemmas | none | M |
| A9 | R1 | A1 l.548–680 vs `B_assumptions.tex` l.88–160 | Prop. C proved twice | delete A1 copy | 133 (2.3 pp) | `A1:prop:C` cited only in A1's own table l.370 | none | H |
| A10 | R3 | A1 l.456–546 | Prop. S, Lemma super, "values of constants" | move to `B_assumptions` beside `prop:B-A5` or drop the clause of B2 remark 4 (Writing/owner option) | 91 (1.6 pp) | B2 remark 4 (no `\ref`); depends on Thm 2/Cor 1 | none for Thm 1 | H |
| A11 | R3 | A1 l.356–376 | uniformity remark; assumption-use table | drop (table is a reading aid; assumptions are visible in the 40-line proof) | 21 | — | none | H |
| A12 | R2 | A1 l.385–410 | uniqueness lemma, 26 lines incl. reading | 8-line proof: $E[y\mid x]$ equal a.s.; $T=\operatorname{supp}(\beta-\beta')$, $|T|\le2s\le(C_qM+1)\log n$; A5 at $n\ge n_{C_qM+1}$ gives $\lambda_{\min}\operatorname{Corr}(x_T)\ge c_\psi/n>0$; so $\beta=\beta'$, then $\alpha$, $\sigma$ | 17 | B_assumptions l.43–46 sketches the same: keep one (Writing) | none (signed note 5) | H |
| A13 | R2 | A1 l.412–423; A0f l.209–216 | a.s. form twice | one 5-line paragraph (Borel–Cantelli on a measurable cover) | 6+8 | — | none (signed note 8) | H |
| A14 | R2 | A1 l.425–454 | Cor 2(i) re-proves uniqueness of $\beta^{\mathcal C}$, restates R-M1(a)–(d) | 6–8 lines: "By `lem:B-red`(a)–(d) … Theorem 1 applied to the candidate problem" | 22 | `lem:B-red` LATER (COR3) | none | H |
| A15 | R3 | A0d l.142–158; A0b rows | four-event description of `prop:B-contract`, explicit constants | drop from the statement (keep in A0i proof) | ≈19+6 | only A0f/A1 consume them | low; coordinate with Z-B | M |
| A16 | R1 | A0i l.805–812 vs Thm 1 Step 1 | two scale reductions (general-σ part of the contraction proof; Step 1 of the theorem) | state `prop:B-contract` at unit noise; keep Step 1 (6 lines) | 8 | — (Lean: unit noise) | low (Z-B block) | M |
| A17 | R2 | A0h l.486–536 | R-M1(e) (A4–A6 for candidates from the full design): Cor 2(i) assumes them | leave (LATER?) — check Thm 3/COR3 use | ≈15 | see Q3 | — | L |
| L1 | R1 | Lean `ThmD/Proof.lean` 105–121 vs `ThmS/Reduce.lean` 91–106 | `BoundedSNR` of the affine truth proved twice | one lemma `boundedSNR_affine` in `Scale/Basic` | ≈17 | SHARED (T2) | none | H |
| L2 | R1 | Lean `Proof.lean` 176–243 vs `ThmS/Reduce.lean` 113–125 | scale pull-back of the failure set written out by hand | reuse `postProb_scaleY`/`exceptional_scaleY` (move to `Scale/Basic`) | ≈40 | SHARED | none | M |
| L3 | R3 | `Size/Tail.lean`; `ThmD/NonVacuity.lean`; `ThmD/Statement.lean` | placeholder; off-cone G-d file; doc-only module in the cone | delete Tail; exclude NonVacuity from the length count; fold Statement doc into Proof | 9 / (308 off) / 25 | NonVacuity: G-d gate (Lean Dept) | none | H |
| L4 | R2 | `ThmD/Numeric.lean` | three onset lemmas, a single-use helper | merge six+design; Mathlib asymptotics | ≈30 | `exists_onset_design` SHARED (ThmS/Integrate) | none | M |
| L5 | R2 | `Proof.lean` 73–85 | `le_trans (le_max …)` ladder | `max_le_iff` destructuring | ≈9 | — | none | H |

## 3. Top cuts (largest safe savings, in order)
1. **A3 + A1 + A2 + A4–A6: Theorem 1 proved once, from the display.** Retire A0f and Prop. th-dist; replace A1
   l.21–354 by ≈63 lines. Saving ≈ 216 (A0f) + 270 (A1) + 28 (A0a/A0h/A0b) ≈ **510 lines ≈ 9 pp**.
2. **A9: delete the duplicate Prop. C** (A1 l.548–680): **133 lines ≈ 2.3 pp**, zero risk.
3. **A10: Prop. S out of §A.2** (relocate to Appendix B or drop the B2 clause): **91 lines ≈ 1.6 pp**.
4. **A12–A14: notes 5, 8 and Cor 2(i) in shortest form:** ≈ **53 lines ≈ 0.9 pp**.
5. **A11 + A15 + A7: tables, remarks, four-event bullets, constant bookkeeping:** ≈ **75 lines ≈ 1.3 pp**.

**Totals.** Paper: §A.2 680 → ≈90 lines (−590), A0f 216 → 0, other §A.1 ≈ −50 (incl. A0i −8, Z-B block):
**≈ −855 tex lines ≈ 14–15 pp** (Thm 1's own path ≈ 1.6 pp in §A.2 plus the cited §A.1 lemmas). ON vs OFF in my block:
**ON ≈ 90 (§A.2) + ≈60 (§A.1 statements/R-M1 used) ≈ 150 lines; OFF ≈ 590 (§A.2) + ≈310 (§A.1) ≈ 900 lines.**
Lean (Lean Dept's job): ThmD in cone 542 → ≈ 410 (−130) plus Tail −9; NonVacuity (308) is off-cone and should not be
counted. Working proof THM1.md: ≈ −600 md lines (Part C 357 → ≈100, Part D −208, E–I 260 → ≈50).

## 4. Route: Theorem 1 proved once (rigour sketch, target ≈ 63 tex lines in §A.2)

*Conventions (8 lines).* $B_n$, $\mathfrak F_n$ as now; $\Pi(\cdot\mid D_n)$ of a bad set read as 1 off $\mathcal P_n$
(A0b); $P^*$ outer, so inclusions suffice.

*Constants (15 lines).* Apply `prop:B-contract` at $\sigma_*^2=1$, $\kappa_0=\tfrac12$, $\mathsf B=M_E=2\bar\kappa$,
$\mathsf B'=M_C=16\bar\kappa/c_\psi$, $c_D=g_0/(1+g_0)$, $g_0=c_\psi/8$, for each $s_0=k\le s$. Put
$c_\star:=\min_kc_{\rm ct}$, $C_\star:=\max_k\max\{1,C_{\rm ct}\}$, $C'_\star:=\max_kC'_{\rm ct}$,
$M_{0\star}:=\max_kM_{\rm ct}$, $n_{0\star}:=\max_kn_{\rm ct}$: functions of $(s,A,c_\psi,\bar\kappa)$. Then
$c_H:=c_\star/(2C_\star^2)$, $M_0:=\max\{1,C_\star^2M_{0\star}\}$, $C_1:=C'_\star/C_\star^2$ depend only on
$(s,A,c_\psi,\bar\kappa)$ (this is the $C_1$ sentence and Lemma dep), and $n_0^{\rm A}$, $n_0(M)$ as in note 2 ($L$
enters only $n_B$, $n_R$). By (R-c) the display holds with $(c_\star,C_\star,C'_\star,M_{0\star},n_{0\star})$: a larger
radius/slack shrinks the bad set, a smaller exponent enlarges the threshold.

*Proof (≈40 lines).* Fix $M\ge M_0$, $n\ge n_0(M)$, $t:=M\log n/C_\star^2$.
Step 0: Lemma `B-window`: A4–A5 on $q_n(M)$; $M\log n\le\sqrt n$.
Step 1 (scale, 6 lines, A0f Step 1 text): `lem:B-scale`(d)–(f) with $(\alpha^*,\sigma_*)$; $\mathfrak F_n$ unchanged,
A1–A6 with the same constants; so $\alpha^*=0$, $\sigma_*=1$.
Step 2: $M_{0\star}\log n\le t\le M\log n\le\sqrt n$, $n\ge n_{0\star}$, so the display applies at $(n,t)$ for the law
at hand (uniform over laws).
Step 3: $C_\star\sqrt{t/n}=\epsilon_n$, $C'_\star t/\log n=C_1M$, $e^{-c_\star t}=n^{-2c_HM}\le n^{-c_HM}$. Since the
display's size centre is $s_0$ (or $s_0^{\rm ret}\le s_0$, which only enlarges its set), $B_n\subseteq\mathrm{Bad}_t$
for every data set, hence $\mathfrak F_n\subseteq\{\Pi(\mathrm{Bad}_t\mid D_n)>e^{-c_\star t}\}$.
Step 4 (A0f Step 4, 10 lines): `lem:B-des` at $q_n(M)$: $\mathcal E^M_{\rm des}\subseteq\mathcal E^{\rm if}_t$ and
$P^*(\mathcal E^{M\,c}_{\rm des})\le5n^Ae^{-c_2n/L^4}$.
Step 5: display: $P^*(\mathfrak F_n)\le3n^{-2c_HM}+5n^Ae^{-c_2n/L^4}\le n^{-c_HM}$ by (α), (β). ∎
Uses of A1–A6 are visible inline (A1 Step 1/display; A2 maxima, $s_0\le q_n$; A3 $p\le n^A$; A4, A5 Step 0/4; A6 Step 4).

*Then:* note 3 (1 line); note 5 (8 lines, A12); note 8 (5 lines); Cor 2(i) (7 lines, A14). Prop. th-dist: gone.
**Risks:** (i) the display must be read with the A0b convention (it is; A0i l.798–801 proves it so); (ii) Z-B may restate
`prop:B-contract` (unit noise, no four-event bullets): coordinate, the route needs only display + dependence + (R-c);
(iii) §A.1 roadmap/notation edits in shared files (A0_prelim, A0a, A0b, A0c l.289, A0d l.3–16, A0e l.14, A0h) are text
pointers only, but the manager coordinates them with T2. No signed statement, constant or Lean statement changes.

## 5. Owner options (not adopted; none is needed for the cuts above)
- O-1 (Writing/owner, not a statement change): where Prop. S lives. (a) move Prop. S + Lemma super to Appendix B next to
  `prop:B-A5` (≈90 lines there); (b) drop the sentence "$C_1\ge2c_H$" from B2 remark 4 and Prop. S with it (−91 lines
  net). Either way §A.2 loses it.
- O-2 (statement-adjacent; listed only): notes 5 and 8 are signed. Unsigning them would save ≈15 more lines. Not
  recommended: they are already short.
- O-3 (Lean, Lean Dept): whether `NonVacuity.lean` stays in the tree (it is a G-d gate artifact outside the cone).

## 6. Open questions for the lead
1. **Z-B coordination:** OK to restate `prop:B-contract` at unit noise only and drop its four-event bullets and explicit
   constants from the statement (A15, A16)? The A0i proof keeps them internally.
2. **Prop. `cor:th-many`(ii)** (A0a l.218–230, A0h l.547–560): no `\ref` outside §A.1, and Thm 3's appendix (A3) does
   not cite it. Is it LATER (Cor 2(ii) via THM3.md?) or OFF? U's usage map should settle it; (i) is OFF either way.
3. **R-M1(e)** (A0h ≈l.505–516, 529–535): not needed by Cor 2(i); used by COR3/Thm 3? If not, OFF (≈15 lines).
4. **COR3 pointer:** COR3.md l.640/1024 cite [PD] Lemma D-3.1(b) (constant response is null). With A0f gone, redirect to
   one sentence in the new Thm 1 proof or to A0i (the fact is used inside `prop:B-contract`'s proof). LATER redirect list.
5. **Uniqueness (note 5):** keep the proof in §A.2 and turn B_assumptions l.43–46 into a pointer, or the reverse?
6. Explicit constants ($C_1=132c_H$, $528$) survive only in THM1.md note 4 (commentary) and Prop. S. If both go, the
   "Moreover" clause of `prop:B-contract` is OFF; if Writing keeps note 4, keep that clause (3 lines).
7. **LATER redirect list (Cor 2G):** `A4_cor2g_part2.tex` l.81–97 uses Theorem 1's $M_0$, $c_H^{\rm ref}$,
   $n_0^{\rm ref}(M)$ ("explicit-constant form"); l.509 cites "Step 1" of Theorem 1's proof; l.514 "the design events of
   the proof of Theorem 1"; l.543 a cross-check citing "[D] §6 Steps 0–2, 4" (OFF there). The route keeps named
   $c_H,M_0,n_0(M)$, Step 1 and Step 4 with the same numbering, so these pointers survive; if the steps are renumbered,
   the redirect list must say so. COR2G.md l.1097/1707 ("[D] Theorem D.1") → Theorem 1 + note 3.
