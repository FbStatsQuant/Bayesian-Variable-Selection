# Pod 5 commit A: review packet (non-author gate)

Diff under review: `git diff 8701b940 a9eab79af -- Manuscript/jrssb_draft/appendix/A5_cor3.tex` (884 → 783 lines).
Authors: cards A4 (Sonnet), A3 (Opus), A2 (Opus), A1 (Sonnet), SH sentence (Opus verifier, inserted by the manager).
Plan: `plan/FABLE_PLAN.md` (§2.1 cut ids Z1–Z15, §2.2 X1–X3, §7.1). Notes per card: `work/A1_NOTES.md` … `work/A4_NOTES.md`,
`work/SH_A7a_CHECK.md`.

## Rules commit A must satisfy
- Zero-Lean, step- and label-stable: no change to any proof step, intermediate statement, event, constant, hypothesis
  list, label, item letter or step number. The lock list is `git show origin/lean/cor3:Lean/tasks/COR3/THEORY_LOCKS.md`.
  - Approved exceptions: X1 (remark `A5:conv-rem` deleted), X2 (size-clause remark deleted), X3 (four heads deleted).
  - F1 is cleared by the Cor 3 Lean lead.
- The statement and assumptions are untouched; nothing outside A5 changes (machine-checked by `tools/lockcheck.sh`).
- Readability: every remaining step is checkable from the text; no "it can be shown", "clearly", "one checks".
- Cuts only, except the three named additions below.

## Items the reviewer must check EXPLICITLY
1. **O5 (addition, approved).** After the N4 afterword: the empty-target sentence of B2 remark 5. If $T=\emptyset$,
   Thm `thm:mis`(iii) under A8(a), (b) gives $\Pi(\emptyset\mid\Dn)\to1$ a.s.; $\beta=0=\bC$ there. Check that it is correct,
   that it says that the remark uses (iii), and that it matches signed ruling F-1 (`Theory_work/Dept/cor3/COR3.md` Part F).
2. **SH A7′(a) check (addition, approved; "pre-existing gap closed").** In the proof of `A5:SH`, after "Hypotheses: …":
   "A7′(a) holds with φ=1 at every n≥4 …". Check it against the definition of A7′(a) in `sections/03_assumptions.tex`
   (population correlation, the sets $\SzC\cup J$ for this design) and against `prop:B-Cbeta` (B_assumptions l.~334–350).
3. **F1 (wording, Lean-cleared).** (II-a): "is at least the candidate problem's index $n_{C_qM+1}$" and the Step 1
   parenthesis citing `A1:sec:const` and `app:rem-thm1`. Check that the cited definition of $n_0(M)$ really gives
   $n_0(M)\ge n_{C_qM+1}$, and that the implication and the Thresholds paragraph are unchanged.
4. **Deleted wrong sentence (Z8).** In (II-b) Step 3, "Only $\delta_n\to0$ … the rate $\OP(r_n)$ is used in the
   total-variation line" is deleted. Confirm that the TV line does not use the rate, so the deletion removes a false
   statement and nothing that is needed. Also deleted (Z8, end of Step 2): "Only the first two moments of the residual …
   its normality is used by the input" (audit prose).
5. **Remark 1 rewrite (Z11).** It is now proved via Lemma N4(ii) (a forward reference; check there is no circularity).
   Re-check step (3), and that $2\bar\Phi(\sqrt2/2)=\mathrm{erfc}(1/2)\approx0.4795>0.47$.
6. **SH proof compression (Z13).** Re-derive the final display, and check that every sentence of `prop:B-Cbeta` and
   B2 remark 4 is still proved (map in `work/A3_NOTES.md`).
7. **N5 (Z15).** The clause "on $S$" in (e) (proof only); the example replaced by `prop:B-A8b`(1),(2) with γ=3 (check
   that the law matches).
8. **Z4.** The proof of `A5:Q` is now a citation of `A0t:ridgefit`. Check that its setting covers the lemma.
9. **Reading in words (Z9).** The red `\todo` is gone. "The target" now uses $\eta$ (`app:B-mis`); the paragraph above
   uses $\eta$ for Lemma `A5:ID`'s scalar, with a gloss. Check that the two are not confused.
10. Every sentence of B2 remarks 1, 2, 3, 4, 5, 7, 8 (`app:rem-cor3`) is still proved somewhere in A5 (maps in the notes).

## Machine checks (manager)
- `tools/lockcheck.sh`: PASS @ a9eab79af.
- References: all 44 `\ref`/`\eqref` targets in A5 resolve. New: `A0t:ridgefit`, `A1:sec:const`, `A5:N4`, `A5:aff`,
  `app:B-mis`, `app:rem-thm1`, `prop:B-A8b`. Dropped: `A5:N5` (the parenthesis after N5).
- Full build: see STATE.md.
