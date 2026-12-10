# Pod 6 (Thm 5 `thm:bridge` + Cor 4 `cor:visit`): STATE

Branch `theory/p1b-thm5`, based on main 8701b940. Manager: Opus 5.5 CP. Scope: `appendix/A7_thm5.tex` (793 lines) and this folder.
Lock list: v0, `Lean/tasks/THM5/THEORY_LOCKS.md` on origin/lean/thm5 (v1 pending the CP1 map). The Lean is NOT frozen.

## Status (2026-12-09)
- [x] Branch created and pushed
- [ ] PLAN (Fable lead) → Theory manager for OK
- [ ] tools/lockcheck.sh + stepstable.py (Sonnet worker)
- [ ] Commit A (zero-Lean), clean build, lock check, non-author Fable review PASS → SHA to manager
- [ ] Commit B drafted plus Lean memo (HELD until the Thm 5 Lean freeze)
- [ ] Hand-off memo for B → manager
- [ ] Delivery

## Staff log
- 2026-12-09: Fable 5.2 CP lead (PLAN), task node:…e8d003ee; Sonnet 5.5 CP worker (lockcheck tooling), task node:…733f644e.
- 2026-12-09 (owner order via manager): Codex at 0%. Ex-Astra roles go to Opus 5.5 on CP (not CT). Workers and reviewers prefer CP. Gating stays with a non-author Fable CP.
- 2026-12-09: PLAN approved by the Theory manager.
  - Z1–Z6 and Z9 are in A.
  - Z7 and Z8 need a written yes from the Lean lead within ~1 h, else they move to B (asked).
  - O1 declined; O2 goes to HQ at the freeze; O3 and O4 are not done.
- HQ guard: no "→0" replacing a rate in a SIGNED conclusion. Checked: both Z7 spots are proof-internal (the signed C2(i) and (SP) print only →0). B5 touches intermediate lemmas only.
- Wave 2 staff:
  - Sonnet: A staging draft (…5d6b2a48);
  - Opus: B draft BD+BM (…4a08fdf6);
  - Opus: B draft BC (…ed4e8558).

## Z7 signed-conclusion check (HQ guard), 2026-12-09
- A7 l.651–652: inside the PROOF paragraph "C2(i)". The signed C2(i) conclusion is `sections/04_main_results.tex` l.705–707, which prints "→0" only. A7 has no appendix restatement of the C2(i) display. The edit is proof-internal → allowed.
- A7 l.704–705: a proof sentence in `A7:s-search`, on the probability of the non-retention event P*(𝓔_n^c). The signed texts are (SP) "P*(S₀∉Sc)→0" (sections/04 l.791) and the P2 clause (l.815–818), which print no rate. The edit is proof-internal → allowed.
- Lean lead written YES (~17:55 CT): Z7 (both), Z8, B1, B2 (conditions: degenerate pair; (i)–(iii) with (s+w)ε_n unchanged), B5.
