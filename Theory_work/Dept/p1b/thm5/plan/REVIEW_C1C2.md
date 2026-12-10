# REVIEW_C1C2 — non-author gating review (Fable 5.2), 2026-12-09

Commits: **C1 = 7c724821b**, **C2 = 3ebd43be8** on `theory/p1b-thm5` (HEAD 3ebd43be8).
Lean side read at `origin/lean/thm5` @ 53ac0fe99.

## Verdict: **PASS** (both commits). Required fixes: **none**. One recommended rewording of C2 (R1, not gating).

## Checks

1. **C1 scope and correctness — PASS.** `git diff --numstat` of `sections/` against both the merge-base (b8cf10e53)
   and the lock base (8701b9401) is `1 1 04_main_results.tex`; no other file in `sections/` differs. The qualifier is
   correct and sufficient: $\Sz\subseteq C_b$ gives $\sz\le\pret$; A2 and $n\ge2s$ give $\sz\le s\le\lfloor n/2\rfloor$;
   so $\abs{\Sz}\le K$, $\Sz\in\Om$, and P2 (`03` l.409, block submodels with $\abs U\le K$) applies. It matches the
   appendix proof (A7 l.686) and Lean `rem_search_P2` (`2 * S.card ≤ n`). Grammar is fine. The next sentences are
   unaffected: for $\sz=1$ the event is still the retention of one column, and (SP) is a limit, so $n\ge2s$ costs
   nothing. The row for `rem:search` in the table of `03` (l.492) needs no change.
2. **C2 accuracy — PASS, with R1 recommended.**
   - Lean claim: confirmed. `RunSetup.launch` requires `ValidData` (every column non-constant), and the docstring
     (`Thm5/Statement.lean` l.216–220) lists exactly Theorem 5, Corollary 4 and `rem:search`.
   - Constant column $\Rightarrow\mathcal E_n^c$: yes. A constant raw column has $\hat s_j=0$, so
     $\abs{\hat s_j^2/\Var(x_j)-1}=1>\epsilon_n$ once $\epsilon_n<1$; and (i) states retention of every column.
   - $4/n=o(r_n)$: yes, $(4/n)/r_n=4/\sqrt{n\log n}\to0$.
   - Qualifier: true but not sharp. Under the lemma's assumptions the sentence holds, and every statement about
     $\Sz$ in Theorem 5 and `rem:search` has those assumptions. But the bound needs only A1, A3, A4 (Steps 1–4;
     A2 and the floor enter in Step 5). Lean `thm_bridge_retained` and lock list v1 §5 both say "under A1, A3, A4",
     and so does the sentence three lines above (A7 l.690). R1 aligns the three.
   - Minor, pre-existing, not C2's: the step "excluded $\subseteq\mathcal E_n^c$" needs $\epsilon_n<1$ at $n\ge n_D$.
     The paper's proof fixes $n_D$ by $\epsilon'_n\le\tfrac12$ (retention holds on the intersection event of Step 3,
     which is inside $\mathcal E_n$); Lean has $\epsilon_n\le\tfrac12$ for $n\ge n_D$. The end bound "$\le4/n$ for
     $n\ge n_D$" is right either way. R1 removes the detour through $\mathcal E_n$. The lemma is locked; if wanted,
     settle it in the B round (B2/B5 rework `A7:design`).
3. **C2 form — PASS.** One sentence (4 lines of TeX), after the proof of `rem:search`, before `A7:s-visit`.
   Zero-Lean (`Lean/` identical to the merge-base). No label, display, lemma or locked span touched; STEPSTABLE PASS.
4. **Lock check — PASS.** `bash Theory_work/Dept/p1b/thm5/tools/lockcheck.sh HEAD` exits 0: `LOCKCHECK PASS`,
   `STEPSTABLE PASS`, and `04_main_results.tex (approved hunk applied)`. `approved_hunks.py` applies the one listed
   hunk exactly once to the merge-base bytes and then demands byte identity, so it is not a blanket waiver.
   Build not rerun (reported 178 pp, 0 errors).

## R1 (recommended, not required): sharper C2 wording, `appendix/A7_thm5.tex` l.693–695

Old:
```
The Lean formalisation of Theorem~\ref{thm:bridge}, Corollary~\ref{cor:visit} and Remark~\ref{rem:search} covers only
data sets with no constant raw column; under the assumptions of Lemma~\ref{A7:design}, its part~(i) bounds the probability
of the excluded data sets by $\Ps(\mathcal E_n^c)\le4/n=o(r_n)$ for $n\ge n_D$.
```
New:
```
The Lean formalisation of Theorem~\ref{thm:bridge}, Corollary~\ref{cor:visit} and Remark~\ref{rem:search} covers only
data sets with no constant raw column; under A1, A3 and A4 the excluded data sets have probability at most $4/n=o(r_n)$
for $n\ge n_D$ (Steps~1--4 of the proof of Lemma~\ref{A7:design}, which use neither A2 nor the floor).
```
Still one sentence, same line count, zero-Lean. It can ride with the B round.

## Notes for HQ (no action required by the pod)

- This sentence is the only mention of Lean in the manuscript's `.tex`. That follows the ruling (no general
  paragraph), but a reader meets "The Lean formalisation" with no earlier reference. Reconcile when the
  Lean-correspondence note is written.
- Several Thm 5 Lean mains are still `sorry` on `lean/thm5` (not frozen). `thm_bridge_retained` itself is proved
  (`T5.const_column_prob`).
