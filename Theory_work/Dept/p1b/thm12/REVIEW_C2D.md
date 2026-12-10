# REVIEW_C2D: non-author gating review of commit 2d (a1033fb0)

Reviewer: Fable, non-author (wrote none of commit 2d). Date 2026-12-09.
Scope: `git diff 64c37a5a a1033fb0 -- Manuscript/` in worktree `p1b-thm12-2d` (branch theory/p1b-thm12-2d).
Diff: 3 files, +8/−40 (A1_thm1.tex, A0i_cited_proofs.tex, A0t_tools.tex). Working-tree `Manuscript/` is identical to a1033fb0.

## Verdict: **PASS**

No fix is required in commit 2d. Two process notes for the manager (N1, N2) and three informational items (I1–I3).

## Checks

### (1) No live reference to the three deleted lemmas: OK
- `B-aux-(ridge|prior|tail)` over the whole `Manuscript/` tree (34 tracked files: appendix/, sections/, main.tex, macros.tex):
  two hits, both TeX comments — `appendix/A1_thm1.tex:10` and `appendix/A0t_tools.tex:228`. No `\ref`, `\eqref`, `\cref`,
  range (`--`) or list citation anywhere, including A4_cor2g_part1/2, A5_cor3, A3_thm3, B_assumptions, sections/.
- Prose: no hit for "Ridge quadratic", "ridge lemma", "Sums and tails of the prior", "four labels", "next lemma is not used",
  "kept because"; the notation `\mathsf M^{(c)}_T` of the deleted lemma occurs nowhere (`M^{(` has 0 hits), so no
  A0b_notation row or later display is orphaned.
- No hard-coded lemma number in the paper (the only `Lemma~<number>` hits are citations of Vershynin and Buja et al.), so
  the renumbering (lem:B-aux-core A.33 → A.30) breaks nothing.
- `appendix/A0_preliminaries.tex:35-36` ("Earlier labels of the shared tools are kept as crosswalk lemmas in
  Sections sec:B-tools and sec:B-cited-proofs") is still true.
- Clean build: 0 undefined references (see (5)); lock check 3 lists the three labels as "referenced nowhere".

### (2) lem:B-aux-det and lem:B-aux-chi verbatim; A0i reads correctly: OK
- The two lemma environments are byte-identical at a1033fb0 and at main 374c3c9b (same SHA-1 of the extracted blocks);
  in the 2d diff they are context lines only.
- Their citations are untouched and still match: `appendix/B_assumptions.tex:232` (lem:B-aux-det(b), $D_T/D_{S_\circ}\le(n+1)^j$)
  and `appendix/A4_cor2g_part2.tex:366` (lem:B-aux-chi(a) at $x=n/8$). Neither file differs from main.
- `appendix/A0i_cited_proofs.tex:8-9`: "Lemmas~\ref{lem:B-aux-det} and~\ref{lem:B-aux-chi} keep two labels of an earlier
  version of this appendix: each of their items, under its old letter, is a result of Section~\ref{sec:B-posttools}, which
  proves it." Count and targets are right (A0t:det, A2:smoother(e), A2:chisq are all in sec:B-posttools). Header comment
  (l.1–4) is consistent with the content.
- The forward lemmas that the deleted crosswalks pointed to (A2:weights(a),(c), A0t:weights(a),(b)) are unchanged by 2d;
  `A0t_tools.tex:228` is a comment-only change.

### (3) Nothing else in A1_thm1.tex depended on lem:B-aux-ridge: OK
- A1_thm1.tex has no `\preceq`, no `\mathsf M^{(c)}`, and no use of the lemma's items (variational form (a); order,
  range and monotonicity facts (b)). The R1 core (lem:B-aux-core, l.60 ff.) works with $P_T$, $W_T$, $d_T$ and the frame of
  A0r_frame.tex only; Steps 0–3 of Theorem 1 cite lem:B-des, lem:B-aux-core, A2:isometry, A2:closedform, A0t:condlaw.
- The one `\mathsf M_S` in A1 (`A1_thm1.tex:283`, measurability: $X_S\theta_S=\mathsf M_SC\yr+\sqrt v\,\mathsf M_S^{1/2}e'$)
  rests on Lemma A0t:condlaw(b), cited there; $\mathsf M_S\succeq0$ is A2:smoother(b) (`A0t_tools.tex:84`), not the
  deleted lemma.
- The base text itself said "The next lemma is not used in this section"; that sentence went with the lemma, and
  `A1_thm1.tex:38` now ends the paragraph at "Lemma~\ref{lem:B-aux-core} uses these two conditions only.", which reads
  correctly before `\paragraph{Constants.}`.
- A0r_frame.tex and A2_thm2.tex: no dependence either (same greps).

### (4) lock_check.py 374c3c9b
- **Committed script (a1033fb0 version, run from a private copy): LOCK CHECK FAIL, exit 1, with exactly one failure:
  `FAIL 2b: statement text changed for protected labels: ['lem:B-gram']`.** Everything else passes: OK 1, OK 1b,
  NOTE 2d, NOTE 2f, OK 3 (16 removed labels referenced nowhere, incl. lem:B-aux-prior, lem:B-aux-ridge, lem:B-aux-tail),
  OK 5, OK 2e, OK 6. This is the expected result. The lem:B-gram change is in A0e_design.tex, which commit 2d does not
  touch (it comes from the earlier bundle).
- **Working-tree script: LOCK CHECK PASS, exit 0.** See N1.

### (5) build_check.sh (private outdir, working tree = a1033fb0): OK
- errors 0, undefined refs/cites 0, multiply defined 0, bibtex warnings 0; **168 pages**.
- Base 64c37a5a built the same way: 0/0/0/0, 169 pages. So 2d saves one page.
- pdfTeX "destination with the same identifier" notes: 55 at base and 55 at 2d (duplicate equation anchors, not caused by
  2d). Overfull boxes: 2 and 2. One "Label(s) may have changed. Rerun" warning at the end of the third pass, at base and
  at 2d alike.

### Other
- Line endings: 0 CR bytes in the three files (blob and working tree); `git diff --check` clean.
- `Lean/` untouched; no file outside A0i, A0t, A1 and W_C2D.md changed by the commit.

## Notes for the manager

- **N1 (process).** `Theory_work/Dept/p1b/thm12/lock_check.py` has an UNCOMMITTED edit in this worktree (11 lines, a
  "NOTE 2g" allowance: lem:B-gram may change only by the added quadratic-form inequality, floor clause verbatim, citing a
  Theory manager ruling of 2026-12-09). With it the script prints `LOCK CHECK PASS`; without it (the committed version)
  the only failure is 2b lem:B-gram. I did not write or alter this edit and did not audit the ruling; it is not part of
  commit 2d. The allowance is an exact-string replacement test, so it is tight. It should be committed (or dropped) by
  whoever owns the ruling, so that the recorded gate and the script agree.
- **N2 (process).** W_C2D.md reports the script result without this allowance (FAIL on 2b); that record matches the
  committed script, not the working tree.

## Informational (outside `Manuscript/`, no action needed for 2d)

- **I1.** `Lean/tasks/SHORT/REUSE_MAP.md:181, 207` and `Lean/tasks/SHORT/HANDOFF_MAP.md:25` still name the paper labels
  `lem:B-aux-prior`, `lem:B-aux-tail`, `lem:B-aux-ridge` as the paper side of `Prior.Lemmas` and `LinAlg.Ridge`. `Lean/` is
  frozen and no `.lean` file or `Lean/README.md` names them, so no lock is affected; the maps are stale pointers.
- **I2.** Pod records `LEAN_MAP.md:76-77`, `USAGE_MAP_NOW.md` (several rows) and `HANDOFF.md:15` ("2d (pending)") still
  list the three labels; they should be marked removed when the pod records are next updated.
- **I3.** `LinAlg.Ridge` (Lean) now has no paper lemma with the general ridge parameter $c$; the paper's $c=1$ facts are
  A2:smoother(a),(b),(d) and A0t:ridgefit. This matters only for the Lean correspondence table, not for any proof.
