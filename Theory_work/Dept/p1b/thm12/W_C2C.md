# Commit 2c (R3, part 1): §A.1 cleanup after R1 and R2. Integration report

Lead theorist (Fable 5.2), 2026-12-09. Base: HEAD 1fd799f2 (manuscript at 2b-fix, 28311bf8). Files edited:
`appendix/A0e_design.tex`, `appendix/A1_thm1.tex`, `appendix/A0b_notation.tex`. `A2_thm2.tex` needed no edit (no
dangling mention: its (W) is its own window condition, and it no longer names $m_n$). Not committed.
Pod 1 is not on main: `lem:B-aux-ridge` and the crosswalks `lem:B-aux-prior`, `lem:B-aux-tail` are untouched.

## 1. The one protected statement that changes: `lem:B-des`(v)

Everything else in the statement of `lem:B-des` is byte-identical: the two opening sentences, (P), (P$^+$), "On
$\mathcal E_{\rm des}(q)$:", (i), (ii), (iii), (iv).

**Old (v)** (`A0e_design.tex` at 28311bf8, l.105–111):
```tex
  \item Under the hypothesis of~(iii): (DG) is the determinant bound \eqref{eq:B-des-dg} for all disjoint $S,J\subseteq\set p$ with
    $\abs{S\cup J}\le q'$; (ND) is the condition (ND; $c_D,m$) for $\Sz$ and every integer $m\ge0$ with
    $\min\{p,\sz+m\}\le q'$; and
    \begin{itemize}
      \item[(W)] if $q=q_n(M)$ with $M\ge1$, Assumption~A2 holds and $0\le t\le M\log n$, then
        $\min\{p,\sz+m_n(t)\}\le q_n(M)$, so (ND; $c_D,m_n(t)$) holds.
    \end{itemize}
```
**New (v)**:
```tex
  \item Under the hypothesis of~(iii): (DG) is the determinant bound \eqref{eq:B-des-dg} for all disjoint $S,J\subseteq\set p$ with
    $\abs{S\cup J}\le q'$.
```
The new text is the old first clause with its semicolon turned into a full stop. `lock_check.py` now reports
`FAIL 2b: statement text changed for protected labels: ['lem:B-des']` and nothing else (checks 1, 1b, 3, 5, 6, 2e
OK): this is the expected failure, to be covered by the narrow exception for (v).

## 2. What changed

| File | Old | New |
|---|---|---|
| `A0e` | (v) = (DG), (ND), (W) | (v) = (DG) only (§1) |
| `A0e` | proof of (v): (DG), then the average over $J$ for (ND), then (W) through `eq:B-cutoff-window` | proof of (DG) only (first six lines, unchanged) |
| `A0e` | paragraph after the proof: the cutoff `eq:B-mnt` is nondecreasing and satisfies `eq:B-cutoff-window` (the old estimate (g), 10 lines) | deleted |
| `A0e` | — | **Definition `def:B-fd`** placed before `lem:B-des`, reduced to (E; $\mathsf B$) and (C; $\mathsf B'$), with one sentence tying $\theta^*=D_x\bstar$, $\mu=C\Xr\bstar$ and the frame's (E) |
| `A1` | `def:B-fd` with (E), (C), (ND) and the cutoff `eq:B-mnt` (kept in 2b for the design lemma), and its introductory sentence | deleted; the sentence now only says that `lem:B-aux-ridge` is kept for Section `app:cor2g` |
| `A0b` | row of $c_D$ ("positive parameter of (ND)") | "$g_0/(1+g_0)$, the constant of the determinant bound (DG)", pointing to `lem:B-des`(v) and `A0r:sec` |
| `A0b` | row of $m_n(t)$ | deleted |
| `A0b` | row "(E), (C), (ND)" | "(E), (C)"; still points to `def:B-fd` |
| `A0b` | row "(P), (DG), (W) … conclusions of the design lemma; in Part C … (W) denotes the window condition" | "(P), (DG); (W)": conclusions of the design lemma; the window condition of Part C |

**Why (C) stays.** (iv) is verbatim and says "This is (E; $M_E$) and (C; $M_C$) …"; Pod 1 (`A4` part 1, l.195–203) and
Cor 3 cite (iv). So (C; $\mathsf B'$) must be defined. It is now defined next to the lemma that names it, in §A.1,
instead of in §A.2; (E; $\mathsf B$) is stated there too so that (iv) reads without a forward reference (it is the
same condition as in `A0r:sec`).

## 3. Removed and moved labels, with every consumer checked

`grep -rn` over `Manuscript/jrssb_draft` (all `.tex`, incl. `A3`, `A4` parts 1–2 (main), `A5`, `A6`, `A7`, sections,
Appendix B) for `eq:B-mnt`, `eq:B-cutoff-window`, `def:B-fd`, `m_n(`, `(ND`, "degeneracy", `(W)`, `(DG)`, `(C; `:

| Item | Change | Consumers before | After |
|---|---|---|---|
| `eq:B-mnt`, $m_n(t)$ | removed | `A0e` (cutoff paragraph, proof of (W)), `A0b` row, `A1` definition. `A2`: none since 2a | no reference left anywhere |
| `eq:B-cutoff-window` | removed | `A0e` only | none |
| (ND; $c_D,m$) | removed | `A0e` (v) and its proof, `A1` definition, `A0b` rows | none |
| (W) of `lem:B-des` | removed | `A0e`; `A1` used it until 2b | none. The "(W)" of `A2_thm2.tex` 57, 110, 162, 246, 299 is Theorem 2's own window condition, defined there |
| `def:B-fd` | moved `A1` → `A0e`, reduced to (E), (C) | `A0b` (1 row) | resolves |
| (DG), `eq:B-des-dg` | unchanged | `A0e`; `A4` part 1 l.195–201 cites (v) for (DG) and restates it; `A2` uses the frame's `A0r:comp`(e) | valid |
| (C; $M_C$), $M_C$ | unchanged | (iv); `A4` part 1 l.202–203; `A0b` | valid |
| `lem:B-des` (P), (P$^+$), (i)–(iv), events, $n_B$ | unchanged | `A1`, `A2`, `A4` part 1 (171, 194–195), `A5` (21, 517–521) | valid |

Nothing outside the three files loses a reference: the build has 0 undefined references.

## 4. Gates

- `build_check.sh`: 0 errors, 0 undefined, 0 multiply defined, 0 bibtex warnings; **184 pp** (185 at 2b-fix).
- Overfull boxes: the same three as before (`A3_thm3.tex` 138–141, `A4_cor2g_part2.tex` 480–485, `A7_thm5.tex`
  767–774); none in the edited files.
- `lock_check.py`: FAIL 2b for `lem:B-des` only (§1); all other checks OK. LF endings.
- Lines: `A0e` 171 → 164; `A1` 433 → 415.

## 5. Lean

R3 needs **no new Lean**: it only removes paper statements. Paper statements that no longer exist, and their Lean
counterparts:

| Paper item removed | Lean declarations that lose their paper counterpart |
|---|---|
| (ND; $c_D,m$) | `Design/B2`: `NDAvg`, `ND`, `ND_of_Edes` |
| (W) | `Design/B2`: `W_of_Edes` |
| cutoff $m_n(t)$ and the old estimate (g) (`eq:B-cutoff-window`) | `Design/B2`: `mcut`, `mcut_mono`, `window_arith`, `window_min_le` |
| the (ND)/(W) components of the design conclusions | the (v) fields `NDAvg … (mcut …)` of `Design/BR:DesConclusions` and the part of `ldes_window` that builds them |

Cross-check with `LEAN_DELTA_INV.md` v2: these eight declarations are **not** in class B. The ledger marks all of
them "A · branch" (bypassed, with a surviving caller on a branch), and its "Decisions for the Lean hand-off
(Design)" says that `DesConclusions`/`ldes_window` still spell the averaged determinant at the cutoff and reach
`ND_of_Edes`, `W_of_Edes`, `window_min_le`, `window_arith`, `mcut_mono`; `dist1_good` and `lemmaX` (kept with their
types) also mention `NDAvg` and `mcut` in their statements. So R3 by itself authorises **no deletion**. What it
gives the Lean pod: once both mains use the window-only design result that the inventory recommends, the paper has
no statement that requires these eight; they move to class B when their branch callers are gone. `FW`,
`FW_of_Edes`, `DG`, `DG_of_Edes`, `gram_floor`, `gram_floor_one`, `cD` stay (class K; used by (iii), (v) and Cor 2G).
No Lean statement is touched; the six locked headers are unaffected.

## 6. Left for R3 part 2 (after Pod 1 is on main)

`lem:B-aux-ridge` (`A1`, 21 lines) and the crosswalks `lem:B-aux-prior`, `lem:B-aux-tail` (`A0i`).
