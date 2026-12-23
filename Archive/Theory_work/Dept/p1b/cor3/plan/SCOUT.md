# Pod 5 (Cor 3) · independent reduction scout · `appendix/A5_cor3.tex`

Opus 5.5 scout, 2026-12-09. Read in full: A5 (884 l.), `THEORY_LOCKS.md` @ origin/lean/cor3 (281 l.), `tools/stepstable.py`,
`tools/lockspans.txt`, statement M 330–432, `B2_result_remarks.tex` §app:rem-thm1 and §app:rem-cor3, `A1_thm1.tex` l.329–374,
`lem:B-window`. Grepped `COR3.md`. FABLE_PLAN.md not read. Page scale: 884 source lines ≈ 14 pp (pp.114–128), so ≈ 63 lines/page.

Tags. **Z** = ZERO-LEAN and passes `lockcheck.sh` as written (commit A). **F** = LEAN-IMPACTING only formally: it touches an
environment body, an env sequence or a skeleton head that the checker locks, but no Lean consumer exists (labels `A5:conv-rem`,
`A5:N2`, `A5:N4`, `A5:N5`, `A5:fitted` are uncited by Lean; L47 `A5:rem` keep = "none"). It can go in commit A only if the
manager exempts §A5:rem from env/skeleton checks. Otherwise it waits for commit B. **L** = genuinely Lean-impacting (cited
step, lemma role, label or constant).

## 1. Length map

| Block | Lines | # | Notes |
|---|---|---|---|
| Header, inputs list | 1–24 | 24 | |
| §conv (Population 27–40, Sample 42–53, Posterior (P1)–(P4) 55–70, Convention 72–75, Classical tools 77–79) | 25–80 | 56 | L21 |
| §norms: `A5:N` 83–95, proof 97–113 | 81–114 | 34 | proof (b) 103–110 is 8 l., not formalised (I07) |
| §hell: A 117–140, V 142–154, PZ 156–163, M4 165–176, HL 178–201, SB 203–219, ID 221–243, comment 245–246 | 115–247 | 133 | all Lean-formalised (S05–S11) |
| §post: Q 250–264, C 266–306, SL 308–344 | 248–345 | 98 | S12–S17 |
| (I-a): proof 348–360, remark `A5:conv-rem` 362–369 | 346–370 | 25 | remark 8 l., no consumer |
| (I-b): St1 376–384, St2 386–396, St3 398–414, St4 416–425 | 371–426 | 56 | I15–I18 |
| (II-a): input 429–440, n₁ 443–445, St1 447–450, St2 452–462, St3 464–467, "In particular" 469–471, Std 473–480, Constants 482–484, size remark 486–489, where-hyp 491–494 | 427–495 | 69 | I19–I21, K12, K14 |
| (II-b): hyp 498–501, St1 503–514, St2 516–582 [setup 516–531; (a) 533–538; (b) 540–547; (c) 549–555; (d) 557–561; (e) 563–566; (f) 568–582], St3 584–591 | 496–592 | 97 | I22–I24, K18–K22 |
| **§A5:rem** | **593–884** | **292** | lead (1) confirmed: 33 % of A5, ≈ 4.6 pp |
| · intro 593–597; Reading in words 598–625 (headline 599–604, scope 606–607, Part I 609–610, (II-a) 612–614, (II-b) 616–618, target + `\todo` 620–625) | 593–626 | 34 | |
| · Remark 3: norm comparison 627–630; "scale of the radius" 632–640 | 627–641 | 15 | |
| · Remark 1: claim 643–645, proof 647–670, after 671–672 | 642–673 | 32 | |
| · Remark 2: intro 674–678, `A5:N2` 680–691, proof 693–707, after 708–713 | 674–714 | 41 | |
| · Remark 4: `A5:SH` 717–728, after 730–737, proof 739–793 | 715–794 | 80 | SH cited from A3 l.610 and B_assumptions l.345: must stay labelled |
| · Remark 5: `A5:N4` 797–807, proof 809–829, after 830–833 | 795–834 | 40 | |
| · Remark 7: `A5:N5` 837–852, proof 854–877, after 878–884 | 835–884 | 50 | |

Main proofs (§conv–(II-b)) = 592 l.; of these ≈ 480 are Lean-mirrored lemma statements/proofs with essentially no slack.

## 2. Candidate cuts

| # | A5 lines | Cut | Tag | Saved | Lock ids | Risk |
|---|---|---|---|---|---|---|
| Z1 | 9–23 | Trim the inputs list (merge the "Checked lemmas" bullet into one line; "Nothing inside…" kept once) | Z | 3 | X01–X04 (content kept) | low |
| Z2 | 36 | Drop "(Under A9′ this is also immediate …)" | Z | 1 | L22 untouched | low |
| Z3 | 77–79 | Classical tools → one line (head kept: skeleton) | Z | 2 | — | low |
| Z4 | 140, 245–246 | Drop the `g=f` bridge sentence (restated at 352, 455) and the ID commentary | Z | 3 | — | low |
| Z5 | 103–110 | Compress proof of `A5:N`(b) (invariance; not formalised, I07/S02) | Z | 4 | I07 | low |
| Z6 | 359–360, 396, 424–425 | Audit prose ("nothing inside…", "Only the posterior formulas…") once only | Z | 3 | I14, I16, I18 | low |
| Z7 | 433–440 | (II-a) input: replace the restated display by `\eqref{eq:cor2i}`; drop the restated n₀/convention/"nothing inside" sentences. Keep the locked constants span 431–432 | Z | 6 | X03, K11 (span kept) | low–med: Lean docs cite "A5 l.429–440" for X03, content unchanged |
| Z8 | 491–494 | "Where the hypotheses enter" body 4 → 2 (head kept) | Z | 2 | L42 | low |
| Z9 | 580–582, 590–591 | Audit sentences at end of (II-b) Step 2 / Step 3 (keep span "indices are those of the input and of Step 2") | Z | 2 | I23, I24, K20 | low |
| Z10 | 598–618 | Reading in words: each stale pointer paragraph → ≤ 1 line (heads kept) | Z | 8 | — | low |
| Z11 | 620–625 | "The target": replace derivation + red `\todo` by a one-line pointer to the A3 remark (A3 l.587–590) | Z | 5 | — | low; fixes a printed TODO |
| Z12 | 632–640 | "Scale of the radius" body → 2 lines (not a signed claim) | Z | 7 | — | low |
| Z13 | 671–672, 674–678, 708–713 | Post-claim prose of Remarks 1–2 that repeats B2 items 1–2 | Z | 7 | — | low |
| Z14 | 730–737 | Compress the after-SH paragraph; **keep** the "C ≥ 1" argument (signed claim) | Z | 2 | L46 | med |
| Z15 | 878–884 | Drop CLT parenthetical (commentary); keep the "S₀ᶜ = ∅ in (II-b)" sentence | Z | 4 | — | low |
| Z16 | 647–670, 693–707, 739–793, 809–829, 854–877 | Compress proofs of Remark 1, N2, SH, N4, N5 (same arguments, tighter wording; SH Step heads kept) | Z (no Lean consumer; L46 "label only") | ≈ 30 | L46 | med: needs non-author check of each compressed proof |
| Z17 | after 833 | **Add** the empty-target proof (§4, C3) | Z | −2 | — | — |
| **Σ Z** | | | | **≈ 85 l. ≈ 1.35 pp** (main ≈ 24, rem ≈ 61) | | |
| F1 | 362–369 | Delete remark `A5:conv-rem` (converse; no signed claim, label uncited) | F | 9 | none | env sequence |
| F2 | 486–489 | Delete unlabelled remark "What the size clause says" (= B2 thm1 item 4 + thm1 \inwords) | F | 5 | none | env sequence |
| F3 | 598–625 | Merge the six Reading heads into one short paragraph (after Z10–Z11) | F | 6 | L47 | skeleton only |
| F4 | 632, 77 | Drop heads "scale of the radius", "Classical tools" | F | 3 | — | skeleton only |
| F5 | 680–691, 797–807, 837–852 | Shorten statements of N2/N4/N5 (e.g. state N2 for "every procedure" in 5 l.) | F | 12 | none | env bodies |
| F6 | 593–884 | Reorder remarks to B2 order 1,2,3,4,5,7 and name them "remark k of Appendix app:rem-cor3" | F | 0 | — | readability |
| F7 | 720 | SH body: "the remark to Theorem thm:select" → "remark 5 in Appendix app:rem-thm2" | F | 0 | L46 | pointer |
| **Σ F** | | | | **≈ 35 l. ≈ 0.55 pp** | | |
| L1 | 447–467 | Merge (II-a) Steps 1–3 into one paragraph | L | 4 | I19–I21, St transfer docstring | step numbers cited |
| L2 | 386–414 | Merge (I-b) Steps 2–3 | L | 3 | I16, I17 | step numbers cited; "A8(b) enters only here" |
| L3 | 156–176 | Replace PZ and M4 lemmas by citations | L | 12 | L30, L31, S07, S08 | Lemma numbers shift; Lean names `lemma_A5_PZ/M4` |
| L4 | 223–230 | ID statement without explicit η₀, K₀ (Lean R18 already omits them) | L | 3 | L34, S11 | remark 8 reading uses K₀ (l.603): rephrase |
| **Σ L** | | | | **≈ 22 l. ≈ 0.35 pp**; not recommended before freeze | | |

Not worth cutting: (P1)–(P4), the §hell/§post lemmas and (II-b) Step 2 (a)–(f): all are Lean-mirrored (S01–S20, K22) and tight.
Dropping N2 entirely (−33 l.) would leave the B2 sentence "without a floor only the prediction norm can contract" with only the
arithmetic behind it. I advise against it.

## 3. §A5:rem: proof vs commentary

The B2 remark list for Cor 3 has 8 items. A5 covers 3, 1, 2, 4, 5, 7 in that order, and 8 inside "Reading in words".
Item 6 (constants not sharp) needs no proof.

| A5 part | Proves a signed claim? | Verdict |
|---|---|---|
| Reading: headline + intercept (599–604) | yes, B2 item 8 (E_xΔ² bound in (I-a), (II-a)) | keep, ok as is |
| Reading: Scope, Part I, (II-a), (II-b) (606–618) | **no longer**: quotes phrases absent from the current Cor 3 \inwords ("settles on" is Thm 3's; "the posterior one would have had knowing the target support" appears nowhere; "concentrates on models with at most \|S₀ᶜ\|+C₁M₀" is not in \inwords) | stale. Reduce to pointers (Z10/F3) |
| Reading: The target (620–625) | no; B2 cor2 item 2 and A3 l.587–590 already prove it. Uses γ where B2/B_assumptions use η. Contains a **live red `\todo`** | pointer (Z11) |
| R3 norm comparison (627–630) | yes, item 3 ("not nested") | keep |
| R3 scale of radius (632–640) | no signed claim | cut (Z12/F4) |
| R1 claim + proof (643–670) | yes, item 1 (checked: constants 0.45, 0.421, 4/(ν−2) fine) | keep claim, compress proof |
| R2 arithmetic + `A5:N2` (674–713) | yes, item 2 (cost 2b²c_ψ/n; "only the prediction norm can contract") | keep N2, compress proof and prose (checked: TV and concavity fine) |
| R4 `A5:SH` + "C ≥ 1" (715–793) | yes, item 4 (both bullets and "C cannot be below 1") | keep; compress proof. Externally cited |
| R5 `A5:N4` (795–833) | yes, item 5 "a_n must diverge" (checked (i), (ii)). **Missing**: item 5 "For the empty target in (I-b), any fixed positive multiplier suffices" | keep; add 2 lines (C3) |
| R7 `A5:N5` (835–884) | yes, item 7 ((a) spread, (b) sandwich, (c) iff, (d) Rademacher, (e) A8(b)); CLT parenthetical is commentary | keep; drop parenthetical |

## 4. Correctness / readability findings

- **C1 (printed TODO).** l.623–625 `\todo{port the three structured cases …}`. `main.tex` l.42 defines `\todo` as red bold text, so
  the compiled paper prints it in §A.5. Remove it (Z11).
- **C2 (U3, the pointer at l.447–449).** It is not wrong, but it cannot be resolved. "Theorem thm:dist, Remark 2" means remark 2
  ("The threshold") of Appendix app:rem-thm1 (B2 l.13–16), which says that n₀(M) includes n_{C_qM+1}. The defining source is the
  display `n_0(M):=max{n_0^A, n_{C_qM+1}, n_M}` in §A1:sec:const (`A1_thm1.tex` l.348–349, just after `\eqref{A1:eq:consts}`).
  That display is what gives the implication n ≥ n₀(M) ⇒ n ≥ n_{C_qM+1}; `lem:B-window`(a) gives what then holds. Thm 1 and
  Cor 2(i) only say that n₀(M) "depends on" n_{C_qM+1}, and that does not imply "≥". A5 l.436–437 repeats the weak wording.
  Fix (Z, 0 lines, outside the locked span): "(by the definition of $n_0(M)$ in Section~\ref{A1:sec:const}, applied to the
  candidate problem through Corollary~\ref{cor:many}(i); see also remark~2 in Appendix~\ref{app:rem-thm1})". At l.437,
  "depends on" → "is at least". K14 is kept.
- **C3 (lead 2, empty target).** Confirmed. B2 cor3 item 5 claims "For the empty target in (I-b), any fixed positive multiplier
  suffices". This is not in `COR3.md` and not in A5. The claim is true but needs Thm 3(iii), which A5 says it does not use
  (l.14, 424): under A8(a)+(b) with T=∅, Π(∅∣D)→1 almost surely, and β=0=β^𝒞 on S=∅. So Π{‖β−β^𝒞‖₂>t∣D} ≤ 1−Π(∅∣D) → 0
  almost surely, for every t ≥ 0. Add these two lines after N4 and say that they use (iii) (Z17).
- **C4 (stale Reading).** See §3. The section proves readings that the paper no longer makes.
- **C5 (lock-tool gaps, for the manager).**
  - (a) The skeleton regex does not see the (II-b) Step 2 items (a)–(f). They are `\smallskip\noindent(a) \emph{…}`, not
    `\item[…]`, although I23 locks them. Add a lock span or regex.
  - (b) The skeleton is sensitive to where lines start. Reflowing a line so that a mid-line `\emph` lands at the start
    (`\emph{by A8(b)}` l.410, `\emph{every}` l.685, `\emph{both}` l.722, `\emph{Facts.}` l.749) gives a false FAIL. Wrapping can
    also hide a head.
  - (c) The skeleton and env-sequence checks lock §A5:rem heads and envs that no Lean item needs. That is why F1–F5 are not Z.
- **C6.** N5(e) proves finiteness of Ξ_𝒞. B2 item 7 is about Ξ_S for j ∈ S; it is the same argument restricted to S. Say so in
  one clause of the proof (Z).
- **C7.** (II-b) Step 3: "the rate O_P(r_n) is used in the total-variation line". The TV line does not use the rate; the rate is
  only quoted in conclusion B. Reword (Z).
- **C8.** §A5:rem paragraphs are numbered by B2 item but appear out of order (3,1,2,4,5,7), without saying which list they
  number (F6). The SH pointer (l.720) is vague (F7).
- All other A5 steps were re-derived and are fine: the N(a)/(I-b) constants, (II-a) Steps 1–3 given C2, C_R arithmetic in
  (II-b)(f), the SH log-odds, the N4 variance bounds, and the N5(b) remainder.

## 5. Headline

- **Commit A (Z, checker as written):** ≈ 85 lines ≈ 1.3–1.4 pp of 14. About 60 of these are in §A5:rem; about half are proof
  compressions that need review. Commit A also includes C1–C3 and C6–C7. Net zero-Lean substance: 0 steps, 0 constants and 0
  labels changed.
- **If the manager exempts §A5:rem envs and heads (F):** ≈ 35 more lines ≈ 0.55 pp. No Lean consumer is involved.
- **Commit B (L):** ≈ 22 lines ≈ 0.35 pp. I advise against it before the Lean freeze; L3 shifts Lemma numbers.
- **Total realistic: ≈ 2 pp (A5 14 → ≈ 12 pp).** §A5:rem falls from ≈ 4.6 to ≈ 3.1 pp. The main proofs lose under 0.5 pp; they are
  Lean-locked and already tight.
