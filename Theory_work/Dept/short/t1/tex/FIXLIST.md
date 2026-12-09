# Fix list for the units (kept by the lead)

Fixes found after the writers delivered. Each is applied to `tex/<unit>.tex` and to `tex_wp/<unit>.tex` (the
transliterated copy), after the independent checker's verdict on the unit unless marked "pointer only". Status: OPEN /
DONE (commit).

| # | Unit | Line | Fix | Kind | Source of the fix | Status |
|---|---|---|---|---|---|---|
| 1 | `T1_design.tex` | 245 (`lem:B-window`(a)) | "Remark~\ref{rem:th-thresholds}" → "\eqref{eq:csel}" (the main text's definition of $C_q$, `sections/04_main_results.tex` l.49–53): the remark is deleted with the older selection branch | pointer only | T2 orchestrator; lead's grep | OPEN |
| 2 | `T1_thm1.tex` | conventions; Step 3 | the bad set of `prop:B-contract` is centred at the population size $s_0$ (as `T1_contraction.tex` and the source A0d l.123–139 state it), not at the retained size | consistency between units | lead (F2's own doubt 9) | with F2 |
| 3 | `T1_thm1.tex` | whole | tightening pass (278 lines against a plan of 110–130) | writing | lead | with F2 |
| 4 | `T1_core.tex` | preamble | the unit uses a `definition` environment that `main.tex`'s preamble does not define (it is defined in `A0_preliminaries.tex` l.7–17); the assembled build needs that block or the unit's own `\providecommand`/`\newtheorem` guard | build | W1's summary | OPEN |
| 5 | `T1_core.tex` / `T1_contraction.tex` | — | `T1_alt_E2.tex` cites step (2c) of the core's proof: that step label must exist in `T1_core.tex` | cross-unit | W2's doubt (d) | to check |
| 6 | port (`A1_thm1.tex` replaced) | old A1 l.49, 120, 454 | stale printed numbers in the old file ("Appendix A.0", "(A.5)") must not survive the port: the new units contain neither (grep clean, 2026-12-09); the port agent re-checks hand-typed section and equation numbers in every ported file | pointer only | manager's usage map | to verify in phase 2 |
| 7 | port | old A1 l.306; A0f l.65–80 | `def:B-msharp` citation and the `lem:B-D-exc` setting paragraph go with the port (the new §A.2 cites `T1s:mn` and carries the setting itself) | pointer only | manager's usage map | to verify in phase 2 |
| 8 | `T1_core.tex` (and every unit citing it) | label of the $m_n(t)$ display | rename `T1s:mn` → `eq:B-mnt`: Team T2's cut gives that display this label in `A0d_cited.tex` (with `def:B-msharp` kept on it as a temporary anchor for the old `A1_thm1.tex` l.306); using the same name avoids a second rename when the port moves the display into §A.2 | label only | T2 orchestrator (`short/t2/T1_REDIRECTS.md`) | apply at port phase 2 (not while the unit is under check) |
| 9 | frozen working proof `THM1.md` | l.550 | cites "the sentence after the proof" of Theorem 2's Lemma A.4, which T2 has folded into the lemma's statement | archival pointer (frozen file is not edited; record in `THM1_SHORT.md`) | T2 orchestrator | note only |
| 10 | port | surviving §A.1 text | `thm:th-dist` is cited in surviving §A.1 text (roadmaps, `A0b` table; W5 counted 19 before the misspecification cut) and no unit defines it: the note-3 proposition carries `T1s:density`. Port: redirect each citation to `T1s:density` or delete the announcing sentence; do not keep a second label | pointer only | W5 (B1) | port phase 2 |
| 11 | port | `A0_preliminaries.tex` l.42 | `\input{…A0f_proof_D}` goes with the file | build | W5 (B3) | port phase 2 |
| 12 | port | `A0b`, `A0d`, `A0a`, `A0_prel` | 11 references to `sec:B-proof-D`, `eq:B-D-constants` → `A1:sec:proof`, `A1:eq:consts` (or the sentence goes) | pointer only | W5 (B5) | port phase 2 |
| 13 | port | `A0c`, `A0i` and others | the labels `eq:th-dens`, `eq:th-truth`, `eq:th-pseudo` (defined in `A0a`) stay where `A0a` keeps them tonight; no action unless the port removes their host | pointer only | W5 (B6) | check at port |
| 14 | port | `A0i` l.12–15, 1004 (pre-cut numbering) | two prose pointers into the moved fixed-design lemma: reword to "Section A.2" or remove with their host (l.1004 is in text T2 deletes) | wording | W5 (B7) | port phase 2 |
| 15 | port / redirect list | `A0e` l.86, `A4_cor2g_part2.tex` l.533, `A5_cor3.tex` l.529–530 | prose mentions of the null constant-response fact: the new anchor is `T1s:null` (in §A.2). `A0e` l.86 is rewritten by the design unit; the two later-section mentions are listed for their owners (not edited by T1) | pointer only | W5 (B8) | list in CP-B |
| 16 | port | heading of the design section | `sec:B-design` has 11 surviving references and the unit does not define it: the port keeps it on the heading | label | W5 (B9), controller | port phase 2 |
| 17 | port | `B2_result_remarks.tex` l.21–23 | the sentence Proposition S supports needs the pointer "(Proposition~\ref{A1:prop:S} in Appendix~\ref{app:assumptions}.)" after the move; the qualifier $s\ge1$ is present in the proposition | pointer only | W5 | port phase 2 |
