# Theorem 1 and Corollary 2(i), shortened proof: CP-B delivery (Team T1)

Signed by the T1 orchestrator (Fable 5.2), 2026-12-09. Team branch `dept/theory-t1-short`; paper text on the
integration branch `dept/theory-a1-short`. Charter `../BRIEF.md`; plan `CPA_PLAN.md` (v1.2, signed by HQ).
This delivery is late: the lead stalled on an account limit from about 00:05 to 08:10 CST.

## 0. Four things to know first

1. **Same proof, same statement, same constants.** The third Fable, who wrote none of the text, found no unit failing
   and checked the paper's fixed-design lemma on its own merits (HQ's condition for decision D0). Astra agrees with
   changes and reports no blocker. Every required fix is applied and re-checked (§6).
2. **The length misses the CP-A estimate.** Printed proof: 31.3 pp before, about 22.5 pp in this delivery, about 21 pp
   after the one-copy merge, about 20 pp with option O1a. CP-A estimated 16.5 pp. The reasons are in §2.3.
3. **The notation seam is open until the one-copy merge (D5) lands.** §A.2 and the lemmas that moved are in the working
   proofs' notation. The tools both theorems use (`lem:B-score`, `lem:B-aux-det`, `-chi`, `-prior`, `-tail`, `-mix`) and
   the notation tables of §A.1 are still in the older notation. A bridge paragraph with a table, at the head of §A.2,
   tells the reader how to read them. D5 is a required follow-up (§8).
4. **Option O1a (drop the transfer lemma) was approved by the owner this morning, after the units were checked.** This
   delivery ships the transfer-lemma version. O1a follows as a separate unit with its own gate, and it is withdrawn if
   the Lean build needs more than tactic-level fixes (§8).

## 1. What is delivered

- **The shortened proof**, as five tex units, in two notations with identical content:
  `tex_wp/` (the working proofs' notation; this is what the paper gets) and `tex/` (the notation of the old §A.1; the
  form in which four of the units were checked against their sources). `tex_wp/` is produced from `tex/` by
  `tex_wp/tr1_apply.py`, `tr2_apply.py` and `postfix_cpb.py`, under the binding dictionary `SYMBOLS_FINAL.md`.

  | Unit | Content | Replaces (frozen files) |
  |---|---|---|
  | `T1_thm1.tex` | conventions; constants; the one proof of Theorem 1 (Steps 0–5); notes 3, 5, 8; proof of Corollary 2(i) | `A1_thm1.tex` l.1–455; `A0f_proof_D.tex`; the older proposition at `A0a_setting.tex` l.75–90 |
  | `T1_core.tex` | fixed designs, (E), (C), (ND), $m_n(t)$; ridge lemma; the fixed-design lemma | `A0d` l.18–25, 48–56, 67–72; `A0i` l.141–160, 402–683 |
  | `T1_contraction.tex` | transfer lemma; contraction bound | `A0d` l.123–158; `A0i` l.684–813 |
  | `T1_design.tex` | design events; scalar sub-Gaussian facts; concentration proposition; window lemma; design lemma | `A0d` l.75–122; `A0i` l.18–48, 203–401; `A0c` l.292–315; `A0e` l.1–89 |
  | `T1_scale_hell.tex` | scale lemma; Hellinger lemma | `A0c` l.128–291 |
  | `T1_bridge.tex` | bridge paragraph and table for the notation seam (temporary; goes at D5) | – |
  | `T1_moved_to_appB.tex` | Proposition S and its lemma, moved to Appendix B (decision D3; the qualifier $s\ge1$ kept) | `A1_thm1.tex` l.456–547 |

- **In the paper:** the port of these units into `Manuscript/jrssb_draft/appendix/` is two commits on
  `dept/theory-a1-short`, **`d1c09008`** (the port) and **`c1ee9f97`** (four small placement and wording points; the
  branch tip). They sit on the misspecification removal (`a3d846e9`, Team T1), the new Corollary 2G text (`beae3dc1`),
  Team T2's selection cut (`062cc396`) and Team T2's §A.3 port with the shared tools file (`ab7a4a37`, `a601de04`).
  Build of the tip, whole paper, three passes with bibtex: **195 pages, 0 undefined references, 0 undefined citations,
  0 multiply defined labels, 0 errors**; no overfull box above 1pt in the ported text. Report: `PORT_REPORT.md` in
  those commits (it was written on base `c5bb1840`; the lead replayed the two commits on `a601de04`, which differs from
  `c5bb1840` by typesetting fixes in Team T2's two files, and rebuilt).
- **Not edited:** the frozen working proof `Theory_work/Dept/t1/THM1.md`; the main text; `Lean/`.
- The statements are reproduced verbatim in Appendix A. The step-by-step old ↔ new tables are in Appendix B.

## 2. Length ledger

### 2.1 Paper

"Printed proof" = §A.2 without its commentary, plus the §A.1 items it cites (the brief's counting rule). Lines are
physical tex lines; pages of the units are measured with the paper's preamble (`tex/measure.py`).

| | Before (tag `proof-thm1-original`) | This delivery | After D5 (estimate) | With O1a (estimate) |
|---|---|---|---|---|
| Five units against their sources, lines | 1,733 | **1,136** (−34%) | | |
| the same, non-blank non-comment lines | 1,600 | **1,047** | | |
| Tools cited and not rewritten (six lemmas), lines | 207 | 207 | one copy, shared with Theorem 2 | |
| Printed proof, pages | **31.3** | **≈ 22.5** (19 measured + ≈ 3.5) | ≈ 21 | ≈ 20 |
| Bridge paragraph (temporary) | – | 34 lines, 0.5 pp | 0 | 0 |

Per unit (physical lines, source → new): fixed-design lemma 329 → 303; transfer and contraction 167 → 140; design
388 → 330; scale and Hellinger 164 → 139; proof of Theorem 1, notes and Corollary 2(i) 685 → 224.
The five units compile together to **19 pages, 0 errors, 0 overfull boxes**.

Whole paper (pages; clean three-pass builds):

| Tree | Pages | §A.1 | §A.2 |
|---|---|---|---|
| frozen original (2026-12-07 build) | 243 | 56 (pp. 47–102) | 12 (pp. 103–114) |
| after the misspecification removal `a3d846e9` (Team T1) | 231 | 45 | 13 |
| after the new Corollary 2G `beae3dc1` | 223 | | |
| after Team T2's selection cut `062cc396` | 209 (Team T2's build) | 29 (manager's figure) | 13 |
| after Team T2's §A.3 port with the shared tools file, and a Cor 2G remark (`c5bb1840`; the port's base) | 208 | 35 (pp. 47–81; the tools file is its last subsection) | 13 (pp. 81–93) |
| **after the port of Theorem 1 `c1ee9f97`** | **195** | **21** (pp. 47–67) | **12** (pp. 67–78) |

The port takes 13 pages off the paper. §A.2 stays at 12 pages although the fixed-design lemma, the transfer lemma and
the contraction bound moved into it from §A.1 (decision D2); it no longer holds Propositions S and C. Against the
frozen original, §A.1 and §A.2 together go from 68 pages to 33, of which Team T1's part is the misspecification
removal (12 pages off the paper) and this port (13 pages).

### 2.2 Lean

| | Lines |
|---|---|
| Baseline, Theorem 1 + Corollary 2(i): import closure of the mains | 14,298 code lines (17,694 raw), 65 modules |
| Needed for the shortened paper proof | **no change**: the Lean proof already has the shortened shape |
| Lean Dept's cleanup line (their work, from the list in `LEAN_HANDOFF.md` §4) | first commit −297 code lines; the rest in progress (NOTS job 3157713) |
| With O1a (Lean Dept's sizing from the code) | about −1,170 code lines, to about 13,130 |

Fresh green check for this delivery: NOTS job 3157557, `check.sh` final mode PASSED on `lean/thm2-short` @ `1f0895ef`
(Lean code byte-identical to `main`'s); statement guard passed; the six mains depend on
[propext, Classical.choice, Quot.sound] only. Team T1 pushed nothing to any Lean branch.

### 2.3 Why the paper length misses the CP-A estimate (16.5 pp)

1. **The proof of Theorem 1 carries all of the old exceptional-set lemma** (HQ's ruling R1: correctness first).
2. **Statements were kept at full generality for later results.** Corollary 2G and Corollary 3 cite the design lemma,
   the scale lemma and the Hellinger lemma by item letter. Part of that constraint was lifted after the units were
   written, when Corollary 2G's new text stopped citing several items.
3. **Every constant is kept, none absorbed** (HQ's ruling Q1).
4. **The transfer lemma was kept** in the checked version (O1a approved only this morning: about −1.1 pp).
5. **The six shared tools are not yet in one copy** (D5 pending: about −1.5 pp for Theorem 1).
6. **Ruling R6 is not fully carried out:** the design unit still has two statements (the concentration proposition and
   the design lemma) where the plan had one. Astra prices this at 16–26 lines (§6.3, finding 3).
7. **The CP-A targets were line-count estimates without a draft.** The writers stopped where a further cut would touch a
   statement, a constant or an item letter.

Astra lists 46–76 further lines (about 1 pp) that can go under the same-proof rule (`audit/ASTRA_CPB_review.md` §D).
None is taken in this delivery; they are a follow-up with D5.

## 3. Everything that differs from the frozen proof

Nothing below changes Theorem 1, Corollary 2(i), an assumption or a signed constant.

| # | Difference | Why | Authority |
|---|---|---|---|
| 1 | Theorem 1 is proved once. The second and third assemblies go (`A0f_proof_D.tex`; the restated inputs (I-1)–(I-7); `A1:lem:support`; `A1:lem:joint`; `prop:B-D-explicit`) | duplicate | R1 |
| 2 | The older density proposition (`thm:th-dist`) is a three-line consequence, `T1s:density` (signed note 3) | duplicate | R1, D4 |
| 3 | The fixed-design lemma and the contraction bound are stated at unit noise and $\kappa_0=\frac12$ only | unused generality; every value unchanged | R3 (hold lifted) |
| 4 | The contraction bound's display is read with the population size $s_0$, as its source states it; two support symbols, $s_0$ and the retained size $s_0^{\rm ret}$ | Astra's CP-A finding 2 | R2 |
| 5 | The proposition's constants are taken once at $\bar s=s$ instead of as maxima over $k\le s$ | equal: $C_X$ has no $\bar s$; $M_X$, $n_X$ are nondecreasing | R4; third Fable Part A §A.1 |
| 6 | Lemmas only Theorem 1 uses moved from §A.1 to §A.2 (fixed-design lemma, ridge lemma, transfer lemma, contraction bound) | structure | D2 |
| 7 | Proposition S moved to Appendix B; Proposition C deleted (it equals `prop:B-A5`) | commentary | D3 |
| 8 | Notation: the working proofs' (`SYMBOLS_FINAL.md`, 17 rules) | one notation with §A.3 | Q5 reversed by HQ |
| 9 | The paper's own constants are the baseline ($C_X=10{,}344$ at $A=c_\psi=\bar\kappa=1$; the working proof and Lean have $12{,}672$) | the statements are existential | D0 |
| 10 | Clarifications added by the checks: the vector identities for $\mathsf e$ in the core; "A1–A3 give the proposition's setting" in Step 2; the coded truth defined coordinatewise on the retained columns, with $p_{\rm ret}$ in the cutoff; the bound of the sub-Gaussian lemma used for "$\ge$"; the scale lemma's item (e) says "each assumption that holds"; "if $T\ne\emptyset$" in the uniqueness proof | exactness | §6 |

The complete step-by-step record is Appendix B. The removed and merged items are §4.

## 4. Removed, merged, inlined, moved

Full list with every surviving use of each label: `REMOVED_MERGED.md` (one row per lemma, proposition, remark or named
paragraph of `A0f_proof_D.tex`, `A1_thm1.tex` and the §A.1 items touched). Summary:

| Item | Fate | Used elsewhere |
|---|---|---|
| `A0f_proof_D.tex` (216 lines): `lem:B-D-exc`, `prop:B-D-explicit`, `rem:B-D-as`, `eq:B-D-constants` | removed as duplicates of §A.2; the content of `lem:B-D-exc` is inlined in Steps 4–5 (`T1s:null`) | roadmaps and notation rows, redirected in the port |
| `thm:th-dist` (older density proposition) | replaced by `T1s:density` | roadmaps, redirected |
| `A1:sec:inputs` (I-1)–(I-7), `A1:lem:dep`, `A1:lem:support`, `A1:lem:joint` | removed as restatements; `A1:lem:joint` is the proposition's bound on the good event | none outside the old file |
| `A1:prop:S`, `A1:lem:super` | moved to Appendix B | `B2_result_remarks.tex` (one sentence; pointer added) |
| `A1:prop:C`, `A1:sec:A5` | removed: equal to `prop:B-A5` | none |
| `lem:B-aux-core`, `lem:B-aux-ridge`, `lem:B-aux-transfer`, `prop:B-contract`, `def:B-fd` (E), (C), (ND), $m_n(t)$ | kept shortened, moved to §A.2; labels unchanged ($m_n(t)$: `eq:B-mnt`) | Corollary 2G cites the ridge lemma (a), (b): verbatim |
| `lem:B-aux-subg`, `prop:B-conc`, `lem:B-window`, `lem:B-des` | kept shortened, in one design block; labels and item letters unchanged | Corollary 2G: `lem:B-des` (i), (iii), (iv)$'$, (v); Corollary 3: (P$^+$), (i), (ii), (iv) |
| `lem:B-scale`, `lem:B-hell` | kept shortened; labels and letters unchanged | Corollary 2G; Corollary 3 (the affinity identity, by its heading) |
| older misspecification branch (`A0h_proof_M.tex`, `A0a` l.161–245) | removed by owner decision, `a3d846e9`; `lem:B-pop` → `A3:M0`, `lem:B-red` → `A3:R` | `A5_cor3.tex` l.21, 32, 607, redirected; checked by the third Fable (Part C) |

## 5. Redirect list

`REDIRECTS.md` (46 labels, every reference by file and line) was built before the two cuts landed; the port commit
made every redirect it lists for Theorem 1, and `PORT_REPORT.md` §2 is the authoritative record of what was edited.
For other owners, not edited by Team T1:

| Where | What | Owner |
|---|---|---|
| `A4_cor2g_part2.tex` l.533 | prose mention of the null constant-response fact — **moot after the Cor 2G rewrite** (kept only for historical record) | Corollary 2G |
| `A5_cor3.tex` l.529–530 | prose mention / `\todo` of the null constant-response fact: the anchor is now `T1s:null` in §A.2 (note: in `A5_cor3` under A9$'$, rather than A1) | Corollary 3 |
| `A4_cor2g_part2.tex` l.542–550 | quotes the archival $e^{-3t/2}$ size bound of the working proof — **moot after the Cor 2G rewrite** (kept only for historical record) | Corollary 2G |
| `Theory_work/Dept/t1/THM1.md` l.550 (frozen) | cites "the sentence after the proof" of Theorem 2's Lemma A.4, now folded into that lemma's statement | archival; not edited |
| `A3_thm3.tex` l.89, 98, 103, 894 | stale printed numbers | LATER list L12, L13 |

## 6. Checks and reviews

### 6.1 Who checked what

| Text | Written by | Gating check (a Fable who wrote none of it) | Verdict |
|---|---|---|---|
| The paper's fixed-design lemma on its merits (`A0i` l.402–683), HQ's D0 condition | – | third Fable, `CHECK_F3.md` Part A | **CORRECT.** Every inequality re-derived; arithmetic run on 158,837 random parameter points, 0 failures; $C_X=10{,}344$ and $12{,}672$ both confirmed |
| Misspecification removal `a3d846e9`: twins and redirects | Opus | third Fable, Part C | **PASS** |
| `T1_core.tex` | Opus | third Fable, Part B1 | PASS WITH FIXES (1 required) |
| `T1_thm1.tex` | second Fable | third Fable, Part B2 | PASS WITH FIXES (1 required); "the theorem follows" |
| `T1_contraction.tex` | Opus | third Fable, Part B3 | PASS |
| `T1_design.tex` | Opus | third Fable, Part B4 | PASS WITH FIXES (1 required: a false "<" that must be "=") |
| `T1_scale_hell.tex` | Opus | third Fable, Part B5 | PASS |
| Transliteration of four units to the working proofs' notation | two Opus, by script | second Fable, `CHECK_F2_translit.md` | PASS WITH FIXES (F1–F6) |
| All fixes below; the bridge paragraph; the working-notation post-fixes | lead (text prescribed by the checkers; three passages worded by the lead) | third Fable, `CHECK_F3.md` "Fix-check" | **PASS on every item; nothing to replace** |
| Whole delivery, correctness and clarity | – | Astra, `audit/ASTRA_CPB_review.md` | **AGREE WITH CHANGES; no blocker** |
| Mechanical: build, labels, lettering, numbers, notes | – | Neon controller, `tex/CONTROL_REPORT.md` | clean |

The `\todo` of `A1_thm1.tex` l.119 (HQ's condition) is closed: the restated forms no longer exist, and what they
restated agrees with §A.1 (third Fable, B2).

### 6.2 Fixes applied (all in `tex/fixes_cpb.py`, commit `c7688bf3`; working-notation ones in `tex_wp/postfix_cpb.py`)

| Fix | Unit | Source |
|---|---|---|
| vector identities $P_S\mathsf e=P_Se$, $\mathsf M^{(c)}_S\mathsf e=\mathsf M^{(c)}_Se$ restored | core | third Fable B1-F1 (required) |
| the union in (G3) names its count | core | B1-F2 |
| "A1–A3 give the setting of the proposition" | proof of Theorem 1, Step 2 | B2-F1 (required) |
| "$\tfrac12=\tfrac34-\tfrac14<\dots$" | design | B4-F1 (required); Astra major 1 |
| the sub-Gaussian bound holds for "$\ge$" | design | B4-F2; Astra major 1 |
| the ratio $\Var(x^\top\beta^*)/\sigma_*^2$ is unchanged | scale lemma, proof of (e) | B5-F1 |
| coded truth coordinatewise on the retained set; $\mu=X\theta^*$; (C), (ND), $m_n(t)$, $K$ formed with $p_{\rm ret}$; $A\ge1$ | contraction, setting | Astra major 2; B3-F1 |
| three overfull displays rebroken (55.67, 28.96, 3.91 pt) | proof of Theorem 1; core; design | Astra major 4 |
| the centring matrix $C$ defined at first use; bridge paragraph ties the letters to Section 2 | core; bridge | second Fable F1, F6; Astra major 5 |
| $q_n(M)$ written in full (the design unit uses $q_n$ for $q_n(1)$) | proof of Theorem 1 | second Fable F2 |
| transfer lemma's threshold is $r$ again ($\tau^2$ is the standardised variance) | contraction, working notation | second Fable F3 |
| original-units draw keeps $\sigma^2$; $\tilde y=Cy^{\rm r}/s_y$ written out | scale lemma, working notation | second Fable F4, F5 |
| "on a data set with a defined posterior" (Step 1); why $p_{\rm ret}<p$ is outside $\mathcal E_1$ (Step 5) | proof of Theorem 1 | Astra minor 6 |
| item (e) "each assumption that holds"; the Gaussian law is the fitted density's; "if $T\ne\emptyset$" | scale lemma; uniqueness lemma | Astra minor 8 |

### 6.3 Astra's review and the lead's responses

| # | Astra's finding | Response |
|---|---|---|
| 1 major | design l.98: false strict inequality; "$\ge$" against "$>$" | **Taken** (B4-F1, B4-F2) |
| 2 major | two dimensions as well as two support sizes in the contraction setting | **Taken.** Fix-checked: every clause true, "as in the prior" agrees with Section 2 (`eq:space`, `eq:score`) |
| 3 major | ruling R6 asks for one design statement and proof; the delivery has two | **Not done in this delivery.** Both statements are valid and every consumer's letter is in place. Merging them is a deferred cut of 16–26 lines, to be done with D5 unless HQ accepts two statements as the final form. The unit's notes say "R6 applied with its conditions": read that as the conditions (letters, hypotheses, both Gram floors) kept, not as one statement |
| 4 major | three overfull displays | **Taken.** 0 overfull boxes in the units; the port re-checks the assembled paper |
| 5 major | the working-notation units use $C$ and the exchanged scale letters without introducing them | **Taken.** $C$ defined at first use; bridge paragraph and table; one sentence ties the letters to Section 2 |
| 6 minor | three scope clauses in the proof of Theorem 1 | First and third **taken**. Second (take $\mathcal H_t$ to fail off $G_t$) **not taken**: the set identity of Step 5 uses only $G_t^c\subseteq\mathcal E^{+c}$ and holds for either extension; the third Fable agrees |
| 7 minor | the alternate unit's header omits conditions | **Taken in the O1a unit** (now approved; §8) |
| 8 minor | clarifications to the scale lemma and the uniqueness proof | **Taken** |
| 9 minor | line ranges in the correspondence tables and redirect list | **Taken.** Every source range Astra names agrees with the frozen files; 150 line references into the new units were re-derived after the fixes, and three more source ranges were corrected (Sonnet worker; not re-read by a Fable) |
| §D | 46–76 further lines can go | **Deferred** (follow-up with D5) |
| §E | later consumers | Recorded in §5; no consumer cites a missing label |

## 7. Lean handoff

`LEAN_HANDOFF.md` (v1.0) is the note. Its content in five lines:
1. **No Lean change is needed** for the Lean code to stand as the formal proof of the shortened paper proof. The Lean
   Dept confirmed this reading; the four signed mains of Theorem 1 are unchanged.
2. **Skeleton:** scale → window → design event → fixed-design lemma (Steps 1–7, four model classes) → transfer →
   Hellinger → contraction bound (four events, one union bound) → Theorem 1 (Steps 0–5, once, at $\bar s=s$) → notes.
   The table of `LEAN_HANDOFF.md` §2 maps each paper unit to its Lean modules.
3. **Recorded differences, none created by this campaign:** two numerical witnesses for $C_X$ (paper 10,344; working
   proof and Lean 12,672) and for $C_T$ (paper 1,120; Lean 1,368 at $A=1$); Lean's Step 3 uses another denominator
   sub-lemma (HQ: Lean keeps it, with a note).
4. **Cleanup list** C1–C12 (about 800–1,200 lines): the Lean Dept takes every item that verifies.
5. **O1a:** approved by the owner on condition that the Lean build needs only tactic-level fixes. The paper's
   interface and the Lean one differ in arithmetic and agree in idea (§8).

## 8. Open items, and what was not done

| Item | State | What closes it |
|---|---|---|
| **Notation seam** | open | D5 |
| **D5, the one-copy merge of the shared tools** | pending, required | Team T2's Tools file (`A0t_tools.tex`, labels `A2:*`) lands; Team T1's merge commit removes the §A.1 copies, adds the items Theorem 1 and Corollary 2G need and the crosswalk for the old labels (drafted: `tex_wp/J3_additions.tex`, `J3_crosswalk.tex`); a Fable who wrote neither checks it against both signed proofs; the bridge paragraph goes |
| **O1a** | approved this morning; written (`tex_wp/O1a/`: the contraction unit goes 140 → 114 lines, four passages change in the proof of Theorem 1, every constant unchanged). **Third Fable: PASS WITH FIXES** (three wording fixes, no mathematical defect; `CHECK_F3.md` section "O1a"). **Astra: AGREE WITH CHANGES**, no blocker or major finding (`audit/ASTRA_O1a_review.md`). Not in the paper yet | the wording fixes of the two reviews, then a short re-check; the Lean Dept's build (the third Fable re-reads the Lean statements at the SHA that passes); then a port commit. Interface chosen for the paper: `prop:B-contract` takes an integer window $q$ with $\min\{p,s_0+m_n(t)\}\le q$; $\mathcal E_1\cap\mathcal E_2(q)$ replaces the transfer event; its failure stays in the remainder; every constant kept. Lean's chain is $2s+\lceil32t/\log n\rceil\le q_n(M)$ |
| **R6, one design statement** | not done | HQ: do it with D5, or accept two statements |
| **Astra's further cuts (46–76 lines)** | not done | follow-up with D5 |
| **Data-set symbol** | the appendix prints $D_n$, Section 4 prints $\mathcal D_n$ | Writing Dept, one choice for the whole appendix |
| **Combined-tree build before D5 (HQ's condition)** | done twice: Team T2's build at `062cc396` (209 pages, 0 undefined references) and the port's build, `c1ee9f97` (195 pages, 0 undefined references, 0 multiply defined labels) | – |

Outside the independent check: (1) the Lean code was not rebuilt by Team T1 (the Lean Dept's job 3157557 is the
record); (2) the move of Proposition S to Appendix B was not read by the third Fable: the lead compared the moved text
with its source by `diff`, and it is identical except for one pointer (`A1:lem:dep` → `A1:sec:const`) and the first
sentence reworded in the port; (3) the deletion of Proposition C rests on the CP-A audits (it restates `prop:B-A5` of
Appendix B) and on the port's search, which finds no reference to it.

## 9. LATER list

`LATER.md`, 13 items outside Theorem 1's scope, each with location and estimated saving. L1 and L2 (the older
misspecification branch) were executed by owner decision. The largest remaining: L10 (a Lean import split, about
3,900 lines off Theorem 2's closure; the Lean Dept has taken it).

## Appendix A. The statements, verbatim (frozen)

`Manuscript/jrssb_draft/sections/04_main_results.tex`, unchanged since tag `proof-thm1-original`.

**Theorem 1** (l.23-34):

```latex
\begin{theorem}[Consistency of the fitted density, with the model size]\label{thm:dist}
Assume A1--A6. There are fixed constants $c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on
$(s,A,L,c_\psi,\bar\kappa)$ (with $a_0=b_0=0.01$ fixed), such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
with $\epsilon_n=\sqrt{M\log n/n}$,
\begin{equation}\label{eq:thm1}
  \Ps\Big[\,\Pi\big\{d_H(f,f^*)>\epsilon_n\ \text{ or }\ \abs S>\sz+C_1M\ \big|\ \Dn\big\}>n^{-c_HM}\,\Big]
  \le n^{-c_HM}.
\end{equation}
The constant $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only. Here $n_0(M)$ depends only on $M$, on
the constants, and on the index $n_{C_qM+1}$ from which A4 and A5 hold on sets of at most $(C_qM+1)\log n$
predictors, where $C_q:=2\{s(A+2)+4\}/\log2$.
\end{theorem}
```

**Corollary 2, opening and part (i)** (l.167-183):

```latex
\begin{corollary}[Many candidates: omitted predictors, high dimension]\label{cor:many}
Let $\Cc=\Cc_n$ be fixed before the data are seen, with $2\le\abs{\Cc}\le n^A$ for a fixed $A\ge1$. Assume A9$'$ and
A10, and A4--A6 for the candidate problem, that is, with $(x_{\Cc},\bC,\sigC^2)$ in place of
$(x,\bstar,\sigs^2)$.

\smallskip\noindent\textbf{(i) Density and model size.} Then the conclusion of Theorem~\ref{thm:dist} holds for
$\Pi(\cdot\mid\DnC)$ with $f_0$ in place of $f^*$, $\SzC$ in place of $\Sz$, and $s_{\Cc}$ in place of $s$ in the
constants. In full: there are fixed $c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on
$(s_{\Cc},A,L,c_\psi,\bar\kappa)$, such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
\begin{equation}\label{eq:cor2i}
  \Ps\Big[\,\Pi\big\{d_H(f,f_0)>\epsilon_n\ \text{ or }\ \abs S>\abs{\SzC}+C_1M\ \big|\ \DnC\big\}>n^{-c_HM}\,\Big]
  \le n^{-c_HM}.
\end{equation}
The constant $C_1$ can be taken to depend on $(s_{\Cc},A,c_\psi,\bar\kappa)$ only. The threshold $n_0(M)$ is that of
Theorem~\ref{thm:dist} with the candidate problem's index $n_{C_qM+1}$, $C_q$ computed at $s_{\Cc}$. The size
threshold is centred at the actual size of the target support (it may be $0$); the bound $s_{\Cc}$ enters only the
constants.
```

## Appendix B. Correspondence, old ↔ new

- **Index for the whole proof:** `CORRESPONDENCE_INDEX.md` (80 rows, one per main step of the old proof; an index of
  the five tables, with no new judgement).
- **Per unit, step by step, with constants, removed items and the writers' doubts:** `tex/T1_thm1.notes.md` (25 rows),
  `tex/T1_core.notes.md` (22), `tex/T1_contraction.notes.md` (20), `tex/T1_design.notes.md` (39),
  `tex/T1_scale_hell.notes.md` (24). The third Fable found each table true row by row (`CHECK_F3.md` Part B). After
  that check the line numbers were re-derived for the units as they stand (the fixes shifted them by up to four lines),
  and each notes file ends with the list of changes made after the checks.
- **Symbols:** `SYMBOLS_FINAL.md` (binding dictionary); completeness check for the bridge: `tex_wp/T1_bridge.notes.md`
  (24 citations of the six tools, 0 gaps).
