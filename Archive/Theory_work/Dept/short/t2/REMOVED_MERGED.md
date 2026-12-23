# Removed / merged lemma list for CP-B (BRIEF §6): the §A.1 cut and the short proof of Theorem 2

T2 seat W2-A, 2026-12-08. Two parts: (I) the §A.1 selection branch, deleted by `a1cut/selection_cut.patch`
(base tag `pre-cut-t2-selection-branch` = 94290d2c; record of the edit: `A1_EDIT_LIST.md`); (II) the short proof of
Theorem 2 (`THM2.md` → `THM2_SHORT.md`, `A2_thm2.tex`), from `CP_A.md` §4.3 with the later rulings listed in II.0.

Users were taken from O1 §2.1 and O4 §4 and **re-verified by grep** on this checkout (tex: my own `\ref`/`\eqref`
scan of every `.tex` under `Manuscript/jrssb_draft`; working proofs: `grep "[T2]" / "THM2"` in `t1/THM1.md`,
`t3/THM3.md`, `b1/COR2G.md`, `cor3/COR3.md`, `t4/THM4.md`, `t5/THM5.md`; Lean: `git grep` in `Lean/SmcBvs` without
`archive/`). Line numbers: tex at the tag for part I, current files for part II. "M" = mention / traceability only.

---

## I. §A.1 selection branch (deleted; nothing merged)

Every item below is "deleted with the §A.1 branch". Its content is covered by Theorem 2 / Corollary 1 or a §A.3 lemma
(O4 §3, Astra), except the unused extra claims recorded in `RETIRED_CLAIMS.md`. PDF numbers are those of the pre-cut build.

| item (label, PDF no.) | users outside its own block (tag file:line) | what the user does | done by |
|---|---|---|---|
| `thm:th-select` (Prop. A.2) | `A0_preliminaries` 27, 29, 32 (roadmap); `A0b` 72, 99, 177 (notation); `A0c` 314; `A0d` 3, 5, 13; `A0e` 15 | sentence edited or row redirected (`A0b` 72 → `thm:select`(a); 177 → `thm:select`) | T2, in the patch |
| — | `A0a` 133 (inside `rem:th-thresholds`) | dangles until T1 rewords the remark | T1 |
| — | `A0a` 226, 228 (`cor:th-many`); `A0h` 17, 505, 547, 551, 556, 582 | dangle until T1 removes the misspecification branch tonight | T1 |
| — | Lean `ThmS/Proof.lean` 50, `ThmS/Statement.lean` 6, `scripts/check.sh` 21 (doc-comments naming Theorem 2 by this label) | comment renamed to `thm:select` (comments only) | T2, in the patch |
| — | `Lean/DECISIONS.md` 19, `Lean/LOG.md` 85, `Lean/tasks/THM2/BRIEF.md` 1, `WORKER_RULES.md` 3, `Lean/archive/**` (M, historical records) | nothing (records of their date) | — |
| `cor:th-fixed` (Prop. A.3) | `A0_preliminaries` 29; `A0b` 74 | sentence edited; row deleted. Lean `LOG.md` 85 historical | T2 |
| `rem:th-floor` (Rem. 2) | none | — | — |
| `sec:theory-selection` | `A0b` 67 | row now "Assumption A7′; Remark `rem:th-thresholds`" | T2 |
| `def:B-msharp` (Def. A.11) | `A1_thm1.tex` 306 (mis-reference: means $m_n(t)$); `A0b` 121; `A0d` 62 (cut clause) | **anchor left**: `\label{def:B-msharp}` after the new `eq:B-mnt` display; T1 repoints 306 to `eq:B-mnt` (`T1_REDIRECTS.md` §1); row deleted | T1 / T2 |
| `prop:B-cutoff` (Prop. A.12) + proof | `A0d` 11; `A0i` 5 | sentences edited | T2 |
| `eq:B-csel` | `A0b` 71 | row → `\eqref{eq:csel}` (same formulas) | T2 |
| `def:B-fd` clauses (F$_\lambda$), (F$_w$), (BM), $j_0$, $J^{\rm samp}_n$ | `A0b` 100, 101, 120 | rows trimmed/deleted; (E), (C), (ND), $K$, $m_n(t)$ stay (users: `A1_thm1.tex` 84, 85, 92; `prop:B-contract`; `lem:B-des`) | T2 |
| `prop:B-fd` (A.16), `prop:B-fd-exp` (A.17) + proofs | `A0b` 126, 130, 131; `A0d` 13, 14; `A0i` 5–6, 16 | rows deleted; sentences edited | T2 |
| `prop:B-lb` (A.18) + proof | `A0d` 15; `A0i` 6. `B2_result_remarks.tex` 48–51 quotes the §A.3 form, no `\ref` | sentences edited; B2 nothing | T2 |
| `lem:B-floor` (A.20) + setting | `A0b` 95, 100, 124; `A0e` 15; **`A4_cor2g_part1.tex` 726, 760** | rows/sentences edited; **anchor left** (`remarkA` with `\label{lem:B-floor}` pointing to `A2:design`); C2G repoints 726, 760 (`C2G_REDIRECTS.md`) | C2G / T2 |
| `rem:B-floor-scope` (A.21), `rem:B-csel` (A.22) | `A0d` 175 (inside the deleted block) | — | — |
| "Classes of fixed designs", `lem:B-unif` (A.23) | `A0b` 125, 126 | rows deleted | T2 |
| `sec:B-proof-S` (§A.1.10, `A0g_proof_S.tex`) and its `\input` | `A0_preliminaries` 28, 43; `A0a` 150 (deleted); `A0b` 69, 95, 129; `A0d` 6, 15 | file deleted, `\input` removed, sentences/rows edited | T2 |
| `prop:B-S-exp` (A.27) | `A0d` 14 | sentence edited | T2 |
| `lem:B-aux-fd` (A.47) + `eq:B-fd-ratio`, `eq:B-fd-nfd`, `eq:B-fd-split` | `A0b` 130, 131; `A0i` 15 | rows deleted; sentence edited | T2 |
| `rem:th-thresholds` (Rem. 3) | — | **kept, byte-identical** (T1's) | — |
| `A0e` l.86–88 remark "$M=1$ is always admissible" | `A4_cor2g_part2.tex` 510; `A5_cor3.tex` 517–518 | **kept** (HQ) | — |

Working proofs: no hit for any deleted label or for "Proposition A.2/A.3/…" in `t1`, `t3`, `b1`, `cor3`, `t4`, `t5`
(grep). `COR2G.md` 169, 733, 1101, 1707, 1793 cite "Thm S ([S] Step 4)" and "L-FLOOR", the older department files
(`wave2/S/PROOF.md`, `wave2/shared/L-FLOOR.md`), not the paper's §A.1; O4 R8: served by Theorem 2 and `A2:design`.
Nothing to do now (C2G's file).

---

## II. Short proof of Theorem 2 (`THM2.md` §4 → `THM2_SHORT.md`; `A2_thm2.tex`)

### II.0 Rulings applied (later than `CP_A.md` §4.3)

C.5 and C.8 are **not** inlined (separate lemmas, at Cor 2G's request); C.7 keeps (a), (b); C.9 stays a lemma; B.4 is
inlined into the proof of B.5(ii); B.5(v) is folded into (vi); B.1(iii) is dropped; A.7 moves into Part D Step 8; the
identity (B.1) becomes a displayed item for a general window $q$; A.5(d) gains the bound $m^\sharp_n+s_0\le C_m\log n$.

**Numbering rule this list assumes (request to the writers).** Keep every surviving item's number and letter: no
renumbering of Parts A–C lemmas, of B.5's items (o)–(vii), or of Steps 1–8. Removed items leave a gap ("B.4: see the
proof of B.5(ii)"; "B.5(v): see (vi)"). Reason: the users below cite numbers and letters (Lean doc-comments,
`THM1.md`, `THM3.md`, C2G's redirect to `A2:design`(iii), (vi)). In the tex, `\ref` numbers are automatic, so a removed
lemma *does* shift the printed numbers of later lemmas (B.5 would print as B.4); only the working-proof and Lean
pointers are by number. If the writers renumber, the "user must" column below becomes "change the number".

### II.1 Table

| item (THM2.md no., tex label) | what happens | users outside its own proof (file:line) | user must |
|---|---|---|---|
| A.1 slab integral, identity and minimum (`A2:slab`) | kept | `t3/THM3.md` 358–364 (I-1), used at 397; tables 1039, 1204; `t1/THM1.md` 601 (M); `A3_thm3.tex` 89 (`\todo` import, M) | nothing (number kept). THM3's "(l.173–185)" pointer into THM2.md goes stale if THM2.md is replaced: update the line pointer only |
| A.2 closed form (`A2:closedform`) | kept; shape remark cut | `THM3.md` 365 (I-2), 1040; `THM1.md` 548, 599, 612, 666, 757, 758, 891, 906; **`B_assumptions.tex` 14 `\ref{A2:closedform}`**; `A3_thm3.tex` 98 (`\todo`, M) | nothing (label and number kept) |
| prior identity (THM2 199–200) | one line after A.2 | none outside (supports the signed Δ0 clause) | — |
| A.3 invariance (`A2:invariance`) | kept | none outside | — |
| A.4 smoother/determinant (a)–(e) (`A2:smoother`) | kept, letters unchanged; the application paragraph ("Applied to $\mathsf A=X_S$ …", THM2 235–236) folded into the statement | `THM3.md` 368 (I-3: (a), (b), (c), (e)), 1041, 1149; `THM1.md` 550 ("Lemma A.4(d), (e), **and the sentence after its proof**"), 599, 612, 656, 757–758; `A3_thm3.tex` 103 (`\todo`, M); Lean `FD/Frame.lean` 248, `FD/Under.lean` 66 (M) | THM3, A3, Lean: nothing. **THM1 550: "the sentence after its proof" → "the application clause of its statement"** (T1; wording only) |
| A.5 weights (a)–(d) (`A2:weights`) | kept; (d) also states $m^\sharp_n+s_0\le C_m\log n$ | `THM1.md` 551, 600, 757 (the ratio, head of A.5); Lean `FD/Defs.lean` 19, `FD/Frame.lean` 186 (already this bound), `FD/SizeTail.lean` 10, 97, `FD/Under.lean` 8, 28 (M) | nothing |
| A.6 summaries 1–3, extension by zero (`A2:summaries`) | kept; extension remark folded in | `THM3.md` 373 (I-4: items 1, 2), uses at 670, 855, 877; 1042; `A3_thm3.tex` 109 (`\todo`, M); Lean `Summaries.lean` 4, 89, 128, 154, `Proof.lean` 13 (M) | nothing (items 1, 2 keep their numbers) |
| A.7 rate lower bound (`A2:ratelb`) | moved into Part D Step 8 (note 3) | none with a `\ref`; `B2_result_remarks.tex` 48–51 restates the result (no pointer); Lean: not encoded | nothing; keep the label `A2:ratelb` at the new place |
| B.1 scalar facts (`A2:scalar`) | (i), (ii), (iv) kept; (iii) dropped (A4 gives $L\ge1$) | none outside (O1; grep); Lean: not named | — (keep letter (iv) by the rule above) |
| B.2 sample variances (`A2:sampvar`); B.3 lower isometry (`A2:isometry`) | kept, signed constants; the Chernoff calculation written once | none outside | — |
| identity (B.1) (`A2:eq:B.1`) | kept, displayed for a general window $q$ (Cor 2G's request) | none with a pointer today (C2G asked for it) | — |
| B.4 SNR / floor on $S_0$ (`A2:snr`) | **inlined** into the proof of B.5(ii) | Lean `ThmS/Design.lean` 14 (doc-comment: "Lemma B.4 is not needed", M) | Lean Dept: doc-comment wording at its next touch (optional) |
| B.5 (o)–(vii) (`A2:design`) | kept; **(v) folded into (vi)** (still for every $j$) | **`A4_cor2g_part1.tex` 726, 760 via C2G redirect** to (iii), (vi); `A0e_design.tex` anchor (cut patch) names (iii), (iv), (vi); Lean `Design.lean` 5, 9, 10, 11 ("Lemma B.5 (v), (vi)"), 144 ("B.5 (iii)"), 190, 226 ("Lemma B.5 (v)"), 236 ("(vi)") (M) | keep letters; Lean 11, 226: "(v)" → "(vi)" at the Lean Dept's next touch (doc-comments only) |
| Part C setting, classes, losses; Theorem FD (`A2:FD`); good event (G1)–(G4) | kept; statements unchanged | Lean: every `FD/*.lean` header, `Integrate.lean` 12, 17, 22, 40, 239, 256, `Proof.lean` 10, `Design.lean` 5 (M) | nothing |
| (C.1) (`A2:eq:C.1`); C.1(a), (b) (`A2:chisq`); C.3 (`A2:goodprob`); C.4(a), (b) (`A2:ongood`) | kept (C.1(a) may cite Laurent–Massart, decision D6) | Lean `FD/Chi.lean`, `FD/Good*.lean`, `FD/OnGood.lean` (M) | nothing |
| C.2 size tail (`A2:sizetail`) | kept, six steps; stated at $m^\sharp_n$ | Lean `FD/Size*.lean`, `FD/Main.lean` 11 (M) | nothing |
| C.4(c), (d) | kept; $\delta''_n$, $\rho_n$ replaced by their bounds | Lean `FD/OnGood.lean` 229, 287, 312 (M; may name $\rho_n$: UNVERIFIED) | nothing (Lean keeps its own names) |
| C.5 one superset (`A2:superset`) | **kept as a lemma** (ruling) | Lean `FD/Super.lean` 4, 220, 244, 286 (M) | nothing |
| C.6 superset sums (`A2:supersums`) | kept; $\Upsilon_n$, $q_n$ with $2^j$ | Lean `FD/Super.lean`, `FD/SuperExp.lean`, `FD/Assembly.lean` 10, 162, `FD/Main.lean` 12, 168 (M) | nothing |
| C.7 (a), (b) (`A2:sagainst`) | kept (ruling) | Lean `FD/Under.lean` 4, 46, 72, 179–223 (M) | nothing |
| C.8 (a), (b) signal (`A2:signal`) | **kept as a lemma** (ruling) | Lean `FD/Under.lean` 4, 11–13, 308–353; `FD/Assembly.lean` 25 (M) | nothing |
| (C.5) (`A2:eq:C.5`) | kept as the display in the proof of FD (C.8 not inlined); UNVERIFIED against the drafted `THM2_SHORT.md` | Lean `FD/Assembly.lean` 8, 24, 86 (M) | nothing |
| C.9 assembly (`A2:assemble`) | stays a lemma, written once for a family of small models, applied as signed | Lean `FD/UnderMass.lean` 5, 7, 47, 49, 171; `FD/Assembly.lean` 11, 86; `FD/Main.lean` 12, 168 (M) | nothing |
| $n_0$; proof of Theorem FD | one list; the union over $j\in J^{\rm samp}$ as signed | none outside | — |
| Steps 1, 4, 7 | kept | Lean `Reduce.lean`, `Integrate.lean`, `Consts.lean`, `Proof.lean` (M) | nothing |
| Steps 2, 3 | one step | Lean `Design.lean` 5, 7, 186, 190 ("Step 2"); `FD/Defs.lean` 17 ("Step 3"); `Integrate.lean` "Steps 1–4" (M) | keep the step numbers ("Steps 2–3") so the doc-comments stay right |
| Steps 5, 6; note 7 | cite one Markov statement (M) | Lean `Consts.lean` 7, 8, 94; `Proof.lean` 11, 14, 155 (M) | nothing if step numbers are kept |
| (D.1) (`A2:eq:D.1`) | kept | Lean `Integrate.lean` 10, 21, 211, 238; `Proof.lean` 10 (M) | nothing |
| Step 8 notes 3, 5, 7, 8 | kept, compressed; A.7 placed here | `B2_result_remarks.tex` 48–51 (note 3 content, no `\ref`) | nothing |

Main text: `sections/04_main_results.tex` 101, 119 cite `\ref{app:thm2}` only; keep that label.
`t5/THM5.md` 47, 886, 974–975 and `cor3/COR3.md` 186 use only the statement of Theorem 2 / Corollary 1 and $C_{\rm sel}$.
`t4/THM4.md`: no Theorem 2 reference.

### II.2 Check requested by the lead: what THM3 and A3 cite from Part A

- `t3/THM3.md` 358–373 imports, by number: **(I-1) Lemma A.1, the identity in its proof** (l.358); **(I-2) Lemma A.2**
  (l.365); **(I-3) Lemma A.4 items (a), (b), (c), (e)** (l.368); **(I-4) Lemma A.6 items 1 and 2** (l.373). The same four
  appear in its table (1039–1042) and in "Internal inputs" (1204).
- `A3_thm3.tex` 89–109: `\todo{import: THM2 Part A, Lemma A.1, the identity in its proof}` (89),
  `… Lemma A.2` (98), `… Lemma A.4, items (a), (b), (c), (e)` (103), and `Lemma~\ref{lem:B-post}(a), (b), which is
  Lemma \todo{import: THM2 Part A, Lemma A.6, items 1, 2}` (109).
- **Confirmed unchanged in the plan:** A.1 kept (identity and minimum); A.2 kept; A.4 keeps the letters (a)–(e) with
  the same statements (only the application paragraph is folded in); A.6 keeps items 1–3. A.3, A.5 stay in place and A.7
  is the last Part A item, so moving A.7 renumbers nothing before it. **No number or letter cited by THM3 or A3 changes.**
  Only THM3's line pointers into `THM2.md` ("l.173–185", "l.187–200", "l.210–236", "l.257–265") would go stale if
  `THM2.md` itself is replaced by the short version.
