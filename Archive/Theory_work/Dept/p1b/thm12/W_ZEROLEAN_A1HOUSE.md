# W_ZEROLEAN_A1HOUSE: Z6, §A.1 housekeeping (writer notes)

Files edited: `A0a_setting.tex`, `A0b_notation.tex`, `A0i_cited_proofs.tex`, `A0t_tools.tex` (A0_preliminaries, A0c untouched).
Checks: `lock_check.py` PASS (26 protected labels identical; `lem:B-aux-mix` referenced nowhere); `build_check.sh`
(private outdir): 0 errors, 0 undefined, 0 multiply defined, 190 pp (other writers' edits were in the tree at the time).
Net, my four files (git numstat): A0a +11/−8, A0b +2/−20, A0i +3/−7, A0t +1/−1 = −18 lines (≈ −0.3 pp; the table
rows are single `tabular` lines, so the page saving is larger than the line count suggests).

## 1. `lem:B-aux-mix` removed (A0i)
Grep over `Manuscript/jrssb_draft/**/*.tex` before: only A0i 7 (range sentence), A0i 30 (definition), and a comment in A0t 180
(`% D5 (from lem:B-aux-mix; ...)`, left as is: A0t is "touch nothing else"). Not referenced from sections/, B_*, A1–A7.
A0i: lemma deleted; range sentence now `Lemmas~\ref{lem:B-aux-det}--\ref{lem:B-aux-tail} keep four labels`; header comment "five" → "four".
`lem:B-aux-tail` is the last remaining crosswalk, so the range is unchanged in content.

## 2. Proof domain and threshold convention stated once (A0a)
Now in `A0a` (Sec. `sec:theory-setting`): paragraph "Sparse sets and thresholds" (absorbs from A0b: "if the two assumptions have
different onsets, n_c is the larger one" and the windows c = C_q M + 1 (Thm 1), c = C_q + 1 (Thm 2)) and "Exceptional data sets
(the proof domain)" (absorbs from A0b: the defined-posterior wording and the reading "posterior probability of a bad set is 1,
of a good set 0"; dropped the dup "An onset is never a constant of a bound", already said by the A0a sentences).
`A0b`: paragraphs "The proof domain" and "Thresholds" deleted. A1_thm1.tex 18–20 (untouched) can now say
"as in Section `sec:theory-setting`" (A1 conventions bullet "has a defined posterior" and its failure convention).
Grep: no label sat in the deleted A0b paragraphs; no `\ref` to them (they had none).

## 3. Notation rows (A0b), grep over `appendix/*.tex sections/*.tex` excluding A0b
Deleted rows (the symbols live in A1 only, or are redefined locally elsewhere):
- `C_⋆, C'_⋆, c_⋆, M_{0⋆}, n_{0⋆}` (Defined in A1:sec:const): A1 only. Hits in `A4_cor2g_part1` 307–317, 537 and `B_assumptions` 211
  are A4's own local definition `C_⋆:=(C_X^2+K^2+C_X/2)^{1/2}` etc. and a remark text in B_assumptions, none cites the A0b row.
- `\bar s; C_X, M_X, n_X; C_T`: A1 only. `C_X` in A4 (306–307, 502–531) is again A4-local; `C_T` in A2 159–161 and A3, A5 is local
  (different symbol, defined at use).
- `\mathsf M^{(c)}_T`: A1 only (lines 69–143; A4 cites `lem:B-aux-ridge`, not the symbol).
- `\mathsf f`: A1 only (202–213).
- `Π_{X,θ*,e}`: A1 only (grep `Pi_{X,\theta`).
- Row `ā_n; e, y, b̂, Q_S, q(S)` → reduced to `ā_n` (Defined in Lemma A0t:mix; ā_n occurs in A0t:mix and A1 only). The symbols
  `\mathsf e, \mathsf y, \hat b, \mathsf Q_S, \mathsf q(S)` are A1 only (`\mathsf e`, `\mathsf y` also appear in A4 with unrelated local
  meanings: A4 180–182 `\mathsf y:=q\log(9p)+t+3`, 773 `\mathsf e(a)`, A4p2 440).
- (after the Thm 1 items were planned for removal, PLAN §4/Z3, rows pointing at the labels that go away; `W_ZEROLEAN_T1.md` was not yet
  present, so done from PLAN §4): `G_t, E_des(q), I_t, H_t, G` (Defined in `prop:B-contract`; single proof, A1 only; `G_t` hits in A6,
  sections/02, 03 are other meanings), and `c_ct, C_ct, C'_ct, M_ct, n_ct` (Defined in `prop:B-contract`, A1 only).
  No remaining row cites `prop:B-contract`, `eq:B-contract` or `T1s:rem-sm` (grep in A0*.tex).
Kept (shared by more than one proof or a tool lemma): `e, P_e, E_e` (A1 and A2 Part B), `m_c, C_n, n_{S,v}, ig_c` (A0t:mix),
`(P),(DG),(W)` ((DG) in A4, (W) in A1/A4/A6), `c_D`, `(E;B),(C;B'),(ND;c_D,m)` and `m_n(t)`: these point at `def:B-fd` / `eq:B-mnt`
of A1 that PLAN §4 removes (R1/R3): **their rows must be deleted by whoever lands R1/R3** (not in my task list; A0e,A1 are others').
`e, P_e, E_e` row cites `T1s:sec-core` (A1 41); if the Thm 1 writer removes that label, this row needs a new pointer.
Redirect done: row `c_D` now cites `Lemma~\ref{lem:B-des}(v)` instead of `(f)`. (Its "Defined in" still cites `def:B-fd`: see above.)

## 4. A0t `A2:sampvar`
Statement verbatim. One parenthetical sentence added in the proof, right after the line `P(W ≥ 4/3) ≤ e^{-n/(576L^4)}`: the line holds for any i.i.d.
ξ_i with Eξ²=1 and Ee^{λξ}≤e^{L²λ²/2}: P(n⁻¹Σξ_i² ≥ 4/3) ≤ e^{−n/(576L⁴)}. Nothing else in A0t touched.

## Open for the Theory manager / other writers
- The comment at A0t 180 names the removed label (comment only).
- `def:B-fd`, `eq:B-mnt`: the three A0b rows above plus `m_n(t)` go with R1/R3.
