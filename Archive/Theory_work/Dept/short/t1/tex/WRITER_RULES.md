# Rules for every writer of the shortened Theorem 1 proof (Team T1, writing wave, 2026-12-08 night)

HQ signed the plan (`../CPA_PLAN.md`, v1.1, with the rulings below). You write ONE unit as a NEW tex file in this
folder. CP-B is due at 05:00 CST; deliver in about 75 minutes. Correctness first, then length.

## The owner rule
**The same mathematical proof, only shorter.** Same strategy, skeleton, key ideas, events, model classes, lemma roles,
union bounds. You shorten only by: cutting tangents (remarks, roadmaps, unused generality, cross-checks, motivation);
removing duplicated steps; inlining a lemma used once; compressing bookkeeping; tighter writing. You do NOT replace an
argument, change an event, change a constant, or reorder a union bound. If you think a step is wrong or a change of
argument is needed, keep the present text and report it.

## Rulings in force (HQ, signed)
1. **Baseline = the paper's tex** (`Manuscript/jrssb_draft/appendix/*.tex`). Its constants, onsets and steps are kept
   **exactly**: every numerical value, every named constant's value ($C_{X,1},\dots,C_{X,8}$, $C_X$, $M_X$, $n_X$, $C_T$,
   $c_1=1/576$, $c_2=10^{-5}$, $g_0=c_\psi/8$, $c_D$, $M_E$, $M_C$, 32/33, …). A name used once may be inlined by
   algebraic substitution only. Do not absorb or coarsen constants. The uniform-in-$n$ checks stay visible.
2. **Notation = that of the §A.1 tex files as they stand** (`A0c`, `A0d`, `A0e`, `A0i`): keep the macros of
   `Manuscript/jrssb_draft/macros.tex` exactly as the source uses them (`\sz`, `\Sz`, `\yr`, `\Xr`, `\DX`, `\sigs`,
   `\bstar`, `\SSq`, `\mathsf D`, `\mathsf Q`, `\mathsf M`, `\Om`, …). Do not transliterate. Text taken from
   `A1_thm1.tex` (which uses another notation) is rewritten into the §A.1 notation; list every symbol you mapped.
3. **Labels:** a surviving item keeps its present `\label` (e.g. `lem:B-aux-core`, `lem:B-aux-transfer`,
   `prop:B-contract`, `lem:B-des`, `lem:B-scale`, `lem:B-hell`, `lem:B-window`, `eq:B-aux-CX`, `eq:B-contract`). Keep the
   lettering of items ((a), (b), …; (i), (ii), …) that other sections cite. New labels start with `T1s:`.
4. **Statements other results cite are not weakened.** Later sections (Cor 2G, Cor 3, Thm 3) cite these labels by
   letter and are not edited.
5. **HOLD (ruling R3):** do NOT narrow the *statements* of the fixed-design lemma (`lem:B-aux-core`) and of the
   contraction bound (`prop:B-contract`): keep general $\kappa_0\in(0,1)$ and general $\sigma_*^2$ as now, until the
   Cor 2G team answers. Write so that narrowing later is a local edit.
6. **The transfer lemma stays.** In the proof of the contraction bound, the pointwise step (from the sample to the
   population, via `lem:B-aux-transfer` and `lem:B-hell`) is ONE isolated paragraph.
7. **Two support symbols** in the contraction bound and in the proof of Theorem 1 (reviewer's requirement):
   $r=\lvert R\cap\operatorname{supp}\beta^*\rvert$ (retained support; used by the fixed-design lemma and the retained
   $m_n(t)$), $k=\lvert\operatorname{supp}\beta^*\rvert$ (population; the theorem's centre, and $d_{\rm tr}=\min\{p,2k+j_t\}$),
   $r\le k\le s$; $s$ only for uniform constants. If the source already distinguishes them under other names, keep the
   source's names and say so.
8. **Rigour that must survive:** every inequality with its justification; measurability and Fubini where the source
   has them (Borel stratification by retained set, posterior kernel); null events; the exceptional-set convention;
   outer probability where used.

## Clean is a hard constraint
The new text must read at least as clearly as the old: each lemma stated once, in front of its proof; no "it can be
shown", no "clearly"; consistent notation; complete sentences; displays only where they carry content.

## How to work
1. Read the source lines of your unit in full, and the statements of everything it cites.
2. Write the new unit as `Theory_work/Dept/short/t1/tex/<name>.tex` (name given in your task). It must compile with
   the paper's preamble: run `python Theory_work/Dept/short/t1/tex/measure.py Theory_work/Dept/short/t1/tex/<name>.tex`
   from the repo root (undefined references to labels outside your unit are expected; **errors are not**). Report the
   page count it prints.
3. Write `Theory_work/Dept/short/t1/tex/<name>.notes.md` with: (a) old ↔ new correspondence table: one row per step
   or item: old location (file:lines) → new location (your file:lines) → kind of cut (TANGENT / DUPLICATE / INLINE /
   BOOKKEEPING / WRITING / EXACT-CITATION / UNCHANGED) → one line on why the mathematics is unchanged; (b) lines before
   and after, per item; (c) everything you removed, with the reason; (d) every label you kept, dropped or created;
   (e) doubts, and anything you found wrong or unclear in the source (do not fix silently).
4. You are in a shared checkout on branch `dept/theory-t1-short`. Do NOT run `git switch`, `git commit`, `git stash`.
   Write only your two files. Do not edit any existing file. Do not start subagents. No Lean builds, no cluster.
5. Finish with a 10-line summary: files, lines before → after, pages, the three largest cuts, doubts.
