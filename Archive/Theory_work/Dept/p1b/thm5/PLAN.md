# Pod 6 reduction plan: Theorem 5 (`thm:bridge`) and Corollary 4 (`cor:visit`), `A7_thm5.tex`

Lead theorist, 2026-12-09. Base: main 8701b940 (A7 = 793 lines, unchanged on `theory/p1b-thm5`). Line numbers are
base lines of A7. Lock list: v0 (`origin/lean/thm5:Lean/tasks/THM5/THEORY_LOCKS.md`). Exact edits for commit A:
`plan/EDITS_A.md`.

**Measured, not guessed.** Scratch build of the manuscript at the base (182 pp, same as the sister pod). A7 runs from
p.148.13 to p.162.61 = **14.5 pages**, 54.7 source lines per page. Block positions were read with `pdftotext`.

## (d) Headline
| | TeX lines | A7 pages | Lean lines (vs formalising the paper as written) |
|---|---|---|---|
| Baseline | 793 | 14.5 | (statement stage) |
| **Commit A**, zero-Lean: Z1–Z9 | −77..−84 | −1.4 → **≈13.1** | 0 |
| **Commit B**, held until the freeze: B1–B5 | −47..−55 | −0.9 → **≈12.2** | −380..−760 (most is already the Lean lead's planned route) |
| Options O1, O2 (not counted) | −20..−24 more | → ≈11.8 | 0..−100; cross-pod |

**Main finding.** A7 is the port of an already compressed signed proof and cites no §A.1 item. About 85% of it is on
the lock list. The one large zero-Lean saving is `A7:s-const` (1.03 pp): Appendix B already prints the same
proposition with its proof (`prop:B-cert`, `B_assumptions.tex` l.680–721) and the same remarks (`app:rem-thm5`
items 1, 2, 5). The Lean-impacting gains come from moving the paper onto the shorter routes the Lean lead already
plans (REUSE_INVENTORY §D): they shorten the paper a little and the Lean a lot.

**The Lean lead's request (no dependence on `4/n + 2/log²n + 2/log n`, `C_D`, `1/128`).** The main text, App. B and
B2 contain none of them (grep: 0 hits); nothing to do there. In A7 they occur in the statements of `A7:design`
(l.381–388) and `A7:improve` (l.441), inside their proofs ((C.4)(c),(d),(g), (C.9), (C.10), the Remark at l.605), and
in two places outside the lemmas: C2(i) l.652 and `A7:s-search` l.705. Wording alone (A, cut Z7 + Z4) removes the two
outside uses and the Remark, so after A the values live only inside the two lemmas. Making the two lemma statements
say "→ 0" changes intermediate statements: that is B (item B5), with no step change.

## (a) Where the length is (measured)
| Block | Lines | n | Pages | Locked |
|---|---|---|---|---|
| Heading, roadmap, notation, fixed data, two readings | 1–50 | 50 | 0.87 | (R-B), (R-C) |
| `A7:lemM` and proof | 52–89 | 38 | 0.65 | yes |
| Joint measurability | 91–108 | 18 | 0.46 | yes |
| Where lemM is used; the target; (IN) | 110–142 | 33 | 0.66 | yes |
| (In-1)–(In-4), `A7:FK` | 144–168 | 25 | 0.45 | yes |
| `A7:stay`, `dom`, `round`, Step 0 | 170–219 | 50 | 0.78 | yes |
| T(1)–T(5) | 221–310 | 90 | 1.58 | yes |
| Large-sample readings | 312–331 | 20 | 0.47 | yes |
| C1, guarded delivery | 333–349 | 17 | 0.40 | yes |
| (E1)–(E7) | 351–377 | 27 | 0.59 | yes |
| `A7:design` | 379–436 | 58 | 0.96 | yes |
| `A7:improve`: statement, (C.1)–(C.3) | 438–497 | 60 | 1.15 | yes |
| `A7:improve`: (C.4)–(C.7) | 499–578 | 80 | 1.37 | yes |
| `A7:improve`: (C.8), (C.9), Remark | 580–608 | 29 | 0.63 | yes, not the Remark |
| `A7:improve`: (C.10), assumptions used | 610–646 | 37 | 0.66 | (C.10) yes |
| C2(i), (i′), (ii), Converse | 648–676 | 29 | 0.63 | yes |
| Three consequences | 678–682 | 5 | 0.10 | free |
| `A7:s-search` | 684–706 | 23 | 0.48 | yes |
| `A7:s-visit`, proof | 708–721 | 14 | 0.27 | yes |
| Sufficient conditions for (V0) | 723–734 | 12 | 0.29 | free |
| `A7:s-const` | 736–793 | 58 | 1.03 | free |

Part C2 is 6.0 pp (41%), conventions 3.1 pp, part T 2.8 pp.

## (b) Candidate cuts
| Id | Lines | Action | Tag | Paper | Lean | Risk |
|---|---|---|---|---|---|---|
| Z1 | 735–793 | Delete `A7:s-const` (comparison, `A7:propX` and proof, "What the design shows"). Keep 4 lines of "The class s₀=1" as a paragraph at the end of `A7:s-C2` | §1.5-free | −55, −0.95 pp | 0 | low. Duplicate of `prop:B-cert`. See decision 2 |
| Z2 | 678–682 | Delete "Three consequences" and its todo | §1.5-free | −6, −0.10 | 0 | low. Same text as `app:rem-thm5` item 2 |
| Z3 | 723–734 | Compress "Sufficient conditions for (V0)"; drop the todo | §1.5-free | −3..−4, −0.07 | 0 | low. Cannot be deleted: see "Locked items" |
| Z4 | 605–609 | Delete "Remark (the two constants)" | A | −5, −0.09 | 0 | low. Commentary on 1/128, not a step |
| Z5 | 642–646 | "Assumptions used" to one sentence | A | −2, −0.04 | 0 | low |
| Z6 | 17–19, 40 | Roadmap sentence on `A7:s-const`; the todo | A | −4, −0.07 | 0 | none |
| Z7 | 651–652, 704–705 | Write `P*(𝒢_n^c) → 0` and `P*(𝓔_n^c) → 0` for the explicit rates | A, wording | 0 | 0 | low. Lean lead's own request (§3) |
| Z8 | 343–346 | Guarded delivery: first two sentences by pointer to `A6:guard` | A | −2..−3, −0.05 | 0 | low. Label kept by Pod 4 |
| Z9 | 142, 167, 578, 654–655 | Four audit sentences ("nothing else enters", "needs no mixing", "no bound on b_max/b_min", "No A5, …") | A | −3, −0.05 | 0 | low. None is a step |
| B1 | 54–55, 62–63, 79–82, 85–86 | `A7:lemM` for nonnegative integrands only | B | −5..−6 | −80..−160 | low. The proof says every use is nonnegative |
| B2 | 380–388, 395–415 | `A7:design` Steps 1–3 by polarisation and `A4:lemB`(b),(c) instead of three Vershynin citations and an inline ψ₁ centring proof | B | −11..−13 | −150..−300 | medium. Hypothesis becomes A4 at c=1 on pairs (n ≥ max{8, n₁}); budget 6/n |
| B3 | 365–367, 465–474 | (C.1) fit identity by a rank-one update; (E4) dropped | B | −5..−7 | −100..−200 | low. Display `A7:C1` unchanged |
| B4 | 562–577 | (C.7a) and (C.7b) from one chain | B | −3 | −50..−100 | low. Middle terms of (C.7a) change |
| B5 | 387–388, 441, 616–640, 373–374 | Lemma statements with "→ 0"; (C.10) without the list of tests; (E6) dropped | B | −21..−25 | 0 | medium for readability: judge item J5-2 asked for the deterministic index, which stays |

**Locked items touched by A: none in content.** Three wording touches sit inside locked paragraphs and are flagged:
Z7 (C2(i) and `A7:s-search`), Z8 (guarded delivery) and Z9. Dropping all three costs about 6 lines and leaves the headline
at ≈13.2 pp.

**Why two free items stay.** (1) "Sufficient conditions for (V0)": the locked paragraph "Where Lemma `A7:lemM` is
used" (l.117) cites it, and `app:rem-cor4` (B2, signed) states the three conditions with no proof. (2) "The class
s₀=1": `B_assumptions.tex` l.721 asserts it and A7 holds the only proof.

**Rejected for A.** Any wording pass over part T, `A7:lemM`, "Joint measurability" or (C.1)–(C.10): these are the
Lean lead's heavy steps, the text is already tight, and the gain is under 0.2 pp.

## (c) Options (not done)
| Id | Change | Gain | Cost and risk |
|---|---|---|---|
| O1 | Pointers to §A.1 for (E2) (`A0t:det`(b)), the least-squares bound of (C.5) and `‖R_S‖` in (C.6) (`A0t:ridgefit`, `A2:smoother`(b),(c)) | −8..−12 lines; Lean 0..−100 (the Lean reuses these anyway) | A7 becomes a consumer of §A.1 (the usage map says "A7: none"); T1/T2 change §A.1 under D5. Theory manager to coordinate |
| O2 | State `A6:lem12` jointly in (data, grid, stream) once and cite it; "Joint measurability" shrinks to the continuity argument | −12 in A7, +4 in A6; this is the Lean inventory's recommended route | Edits A6 and an intermediate lemma of Thm 4 near its freeze. HQ and Pod 4 |
| O3 | `A7:design` as a corollary of Cor 2G's `A4:lemE3` at q = s+u | −40..−48 lines; Lean −300..−700 | high. E3 is stated for candidates under A9″ (every block nonsingular); Thm 5 has the floor only on windows S₀∪J. Needs a changed E3. Not recommended; B2 gets a third of the gain safely |
| O4 | C2 from Theorem 2's under-fit bound | none | rejected. That bound compares S with S∪S₀; add-stationarity needs one improving addition at S itself |

## (e) Work decomposition, commit A
One wave, three Sonnet 5.5 workers (effort high), then one Haiku check. Commit A has no hard rewrite, so no Opus.
Each worker writes `staging/U<k>.tex` holding its line range only; the manager splices. Common rules, to paste into
every brief: *edit only the edits listed for your unit in `plan/EDITS_A.md`; everything else in your range stays
byte-identical; keep every `\label`, item letter, display and constant; do not touch other files; report the line
count before and after.*

- **U1, l.1–349, Sonnet 5.5.** File `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, base lines 1–349. Apply Z6
  (delete the roadmap sentence that cites `A7:s-const`, l.17–19; delete the `\todo` at l.40), Z8 (guarded delivery,
  l.343–346: replace the first two sentences by one sentence citing Section `\ref{A6:guard}` and condition S6; keep
  the AM sentence, the inclusion and the last sentence) and the two Z9 sentences at l.142 and l.167. Lemma `A7:lemM`,
  its proof, "Joint measurability", (In-1)–(In-4) and l.170–331 stay byte-identical. Expected −8..−10 lines.
- **U2, l.350–647, Sonnet 5.5.** Same file, base lines 350–647. Apply Z4 (delete "Remark (the two constants)",
  l.605–608 and one blank line), Z5 (replace l.643–645 by one sentence: the proof uses A1–A4, A6, A7′(a) on the
  window u and A7′(b); it uses neither A5, nor Theorem `thm:select`, nor any condition of the sampler) and the Z9
  sentence at l.578. (E1)–(E7), Lemma `A7:design` with its proof, and (C.1)–(C.10) stay byte-identical apart from
  these three edits. Expected −7..−8 lines.
- **U3, l.648–793, Sonnet 5.5.** Same file, base lines 648–793. Apply Z7 (l.651–652 and l.704–705: replace the
  explicit rates by `\Ps(\mathcal G_n^c)\to0` and `\Ps(\mathcal E_n^c)\to0`, keeping the lemma references), Z9
  (delete l.654–655 "No A5, …"), Z2 (delete l.678–682), Z3 (l.723–734: one opening sentence that points to
  Appendix `\ref{app:rem-cor4}`, then proofs (a), (b), (c) with every inequality kept; delete the todo) and Z1
  (delete l.735–793; in place of l.678–682 put a paragraph "The class $\sz=1$" made of l.789–792 up to "…as soon as
  $C_\beta>\sqrt{2u}+\sqrt2$", without the heading's parenthesis and without the last two sentences). Expected
  −62..−66 lines.
- **U4, check, Haiku 5.5.** After the splice: build `main.tex` and report undefined references and citations
  (expect 0); confirm no `\ref` to `A7:s-const` or `A7:propX` remains anywhere under `Manuscript/jrssb_draft`;
  confirm 0 `\todo` in A7; list every label of the base A7 and whether it survives (all but those two must); give
  the new line count and the page range of A7 from `main.aux`.

Gates for A: `tools/lockcheck.sh`; `git diff --stat` shows A7 only; byte-identity of l.52–108, 144–168, 170–331,
351–436, 438–604 and 610–640 except the sentences listed; a non-author Fable step check; my integration review.

## (f) Draft of B (held; prepare now, commit after the Thm 5 Lean freeze)
Second wave, on top of commit A, disjoint ranges: **BD** = `A7:design` (Opus 5.5), **BC** = (E1)–(E7) and
`A7:improve` (Opus 5.5), **BM** = `A7:lemM` (Sonnet 5.5). Each writes `staging/B<k>.tex` and a Lean memo entry.

| Id | New route | Lean memo |
|---|---|---|
| B1 | State and prove `A7:lemM` for g ≥ 0 only: bounded case by `A6:lem1`(b), then monotone convergence | **Unused:** the data-bounded signed case and its localisation. All eight integrands (W_r ē_r, (1−W_r)⁺, \|W_r−1\|, V_i e_i, V_i, W_r ν_r, ν_r, (W_r−1)²) are nonnegative. Lean keeps `condMeanLE_of_indep` only |
| B2 | For w = e_j ± e_k, A4 at c=1 (log n ≥ 2) makes x_± = (ζ_j ± ζ_k)/sd unit-variance sub-Gaussian with proxy L. `A4:lemB`(b) bounds n⁻¹Σx_±² − 1; since m_jk − ρ_jk = ¼Σ_± ±Var(ζ_j ± ζ_k)(n⁻¹Σx_±² − 1) and the two variances sum to 4, \|m_jk − ρ_jk\| ≤ τ_n. Means by `A4:lemB`(c). Steps 4–5 unchanged | **Bypassed, never formalised:** Vershynin 2.5.2, 2.7.7, 2.8.3 and the ψ₁ centring. **Reused:** `Cor2G.subg_sq_mean_tail`, `subg_mean_tail`. `C_D` becomes explicit (no absolute constants C₀, c_B); (i)–(iii) keep their form. Ask the Lean lead to confirm the hypothesis "A4 at c=1" |
| B3 | Q_S = (yᵀy + n yᵀB_S y)/(n+1) and B_{S⁺} = B_S − B_S x_j x_jᵀB_S/(ε₀ + c_j) (Sherman–Morrison), so Q_S − Q_{S⁺} = Δ_j. Prior and determinant parts unchanged; f_S kept in one line for (C.5) | **Bypassed:** the augmented regression in R^{n+n+p}. **Unused after B3:** (E4). This is the inventory's own route (`Matrix.add_mul_mul_inv_eq_sub`) |
| B4 | With j* the maximiser of \|(G̃t_M)_j\|: r(S) ≤ ‖t_M‖₁\|(G̃t_M)_{j*}\|, r(S) ≥ (n−1)λ_n‖t_M‖₂², d_j ≤ √(n−1) give (C.7a) and (C.7b) together | **Bypassed:** λ_min(G̃) applied to ‖G̃t_M‖₂. Labels `A7:amp1`, `A7:amp2` and both final bounds kept |
| B5 | `A7:design`: "with probability tending to one" only. `A7:improve`: `P*(𝒢_n^c) → 0`. (C.10): n_C is the least index ≥ max{n_D, n_β, 2(s+u)} from which the marked inequalities hold; by (f) and (g) each is between deterministic sequences and holds eventually. (E6) deleted (its three facts are restated where used) | **Unused:** the numerical budget of (C.4)(c),(d) as a statement; Lean may use `LX.tail_N1` at t = log n and its own onset packaging (`TS.m_ev_NCond`). No statement outside the two lemmas changes |

## Decisions for the manager
1. Approve commit A (Z1–Z9, three units), including the three flagged wording touches.
2. Z1: keep the 4-line "class s₀=1" paragraph (recommended), or delete it and leave App. B's sentence unproved.
3. Start the B drafts now (held), and send B1, B2 and B5 to the Lean lead for a quick yes or no (lock list §4).
4. O1 to the Theory manager; O2 to HQ and Pod 4; O3 and O4 closed.
