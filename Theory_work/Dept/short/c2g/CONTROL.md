# Team C2G — Swarm Controller Board (`CONTROL.md`)

Updated: 2026-12-08 23:45 CST (**FINAL PASS — CP-B gate** on commit `54df4e4e` / `HEAD` `d2370be4`; diff `54df4e4e..HEAD` in `tex/` is a 2-line wrap in `c2g_rem.tex:77–78` and +20L review log in `c2g_rem_corr.md`, zero math/text change).
Controller: Neon (checks A–G + `cpb_front.md` §3 completeness check; no math judgement, no rewrites, no commits).

## Status board

| Unit | `.tex`? | Lines (old → new) | `count.py` chars (ratio) | `*_corr.md` (5 parts, tiling, drift) | A (Labels) | B (Forb. + Bytes) | C (Const.) | D (Interf.) | E (Tang.) | F (Notes) |
|---|---|---|---|---|---|---|---|---|---|---|
| `c2g_s0` | YES | 141 → 103 (−27%) | 8,909 (0.76) | YES (5/5, 120/120, +2L tbl / +1L §5) | PASS | PASS (0 ctrl) | PASS | PASS | PASS | PASS |
| `c2g_s1` | YES | 218 → 175 (−20%) | 14,578 (0.81) | YES (5/5, 164/164, 0L drift) | PASS | PASS* (0 ctrl) | PASS | PASS | PASS | PASS |
| `c2g_s2` | YES | 260 → 250 (−4%) | 19,965 (0.91) | YES (5/5, 205/205, 0L drift) | PASS | PASS* (0 ctrl) | PASS | PASS | PASS | PASS |
| `c2g_s3` | YES | 328 → 268 (−18%) | 20,564 (0.78) | YES (5/5, 256/256, 0L drift) | PASS | PASS* (0 ctrl) | PASS | PASS | PASS | PASS |
| `c2g_p2a` | YES | 317 → 238 (−25%) | 16,428 (0.73) | YES (5/5, 222/222, +4L tbl / 0L §5) | PASS | PASS* (0 ctrl) | PASS | PASS (F1) | PASS | PASS (F3) |
| `c2g_p2b` | YES | 103 → 82 (−20%) | 8,314 (0.89) | YES (5/5, 83/83, −2L tbl / −2L §5) | PASS | PASS* (0 ctrl) | PASS | PASS | PASS | PASS |
| `c2g_rem` | YES | 303 → 185 (−39%) | 14,644 (0.55) | YES (5/5, 223/223, +3L tbl / 0L §5) | PASS (F2) | PASS (0 ctrl) | PASS | PASS | PASS | PASS |
| **Total** | **7/7** | **1,670 → 1,301 (−22.1%)** | **103,402 / 136,080 (0.76)** | **7/7 (1,273/1,273 = 100%, max ±4L)** | **PASS** | **PASS** | **PASS** | **PASS** | **PASS** | **PASS** |

\* Check B: 0 forbidden macros/phrases and 0 stray control/non-ASCII bytes in all 7 `.tex` files (pure 7-bit ASCII + LF `\n` only) and 0 bad control bytes in all 7 `*_corr.md` files. Cosmetic >120-char line counts (recorded in `cpb_front.md` §8): `c2g_s3` 57 (max 154), `c2g_s1` 47 (max 212), `c2g_p2a` 46 (max 156), `c2g_p2b` 43 (max 224), `c2g_s2` 36 (max 191), `c2g_rem` 3 (max 121), `c2g_s0` 1 (max 123).

## Build status (Check G)

- Command (2 passes via Git Bash with `pwd -W` for MiKTeX): `bash Theory_work/Dept/short/c2g/tex/build.sh new`
- Output: **23 pages** (630,296 bytes), **`tex errors: 0`** (down from **31 pages** for `build.sh old`, −26% pages).
- Undefined `A4:` / `app:cor2g` references in `tex/_out/c2g_new.log`: **0**.
- Multiply defined labels in `tex/_out/c2g_new.log`: **0**.
- Undefined outside references in `tex/_out/c2g_new.log`: **21** (all 21 verified to exist in `Manuscript/jrssb_draft/`, all on the must-survive list):
  `app:assumptions`, `app:prelim`, `app:rem-cor2g`, `cor:manyG`, `eq:thm1`, `lem:B-aux-chi`, `lem:B-aux-det`, `lem:B-aux-prior`, `lem:B-aux-ridge`, `lem:B-aux-tail`, `lem:B-des`, `lem:B-hell`, `lem:B-post`, `lem:B-scale`, `lem:B-score`, `prop:B-R2`, `sec:asm-gen`, `sec:set-dens`, `sec:set-post`, `thm:dist`, `thm:select`.
- Citations against `Manuscript/jrssb_draft/refs.bib`: `Hoeffding1963` (OK), `Odlyzko1988` (OK), **`DLMF` (not yet in `refs.bib`; already on redirect list `cpb_front.md` §5 — F1)**.

---

## Checks A–F detailed verification

- **A. Labels — PASS.**
  - 0 duplicate labels; 0 missing required old labels; 0 wrong-unit labels; 0 unresolved `A4:` / `app:cor2g` refs.
  - All 4 allowed removals (`A4:cor3.4`, `A4:remSC`, `A4:U1`, `A4:lemHyp`) absent.
  - 1 unreferenced old equation label absent: `A4:Shyp` (old P2:518, inside the replaced proof of `A4:lemSZ`).
  - 1 new label added: `A4:eqLM` (`c2g_s1.tex:143`, `\tag{LM}`), cited at `c2g_s2.tex:189`.
  - Item letters preserved: `A4:lemB` (a)–(c), `A4:lemSC` (a)–(c), `A4:lem3.3` (a)–(c), `A4:lemHoef` (a)–(b).
  - `(D8)`, `(D9)` in `c2g_s2.tex:223,179` (absent from `c2g_s0.tex`); `A4:eq3.1` inside `A4:lem3.1` (`c2g_s3.tex:73`).

- **B. Forbidden content & raw byte scan — PASS.**
  - 0 occurrences of `\todo`, `\Aimp`, `\AfourImp`, `TBD:`, `lem:B-floor`, macro redefinitions (`\AfourLab`, `\Ar`, `\AfourPart`, `\AfourSub`), `"it can be shown"`, `"one can check"`, `"similarly"`, `"reconcile"`, `L-SIZE-S`, `[P1]`, `[P3]`, `[T03]`, `[DIST]`.
  - Raw byte scan of all 7 `.tex` files: **0** bytes `< 0x20` other than `0x0A` (LF), **0** lone `0x0D` (CR), **0** `0x7F`, **0** non-ASCII (`>= 0x80`). Raw byte scan of all 7 `*_corr.md` files: **0** bad control characters, **0** lone CRs.

- **C. Constants & numeric factors — PASS.**
  - Every named constant and numeric factor in `W2_RULES.md` §3.3 (Part I: `c_H`, `M_0`, `C_\star`, `M_{0\star}`, `C_5`, `C_N`, `C_d`, `C_P`, `C_x`, `\Lambda`, `C_Q`, `\bar b`, `C_\beta'`, `C_v`, `C_X`, `C_j`, `\Gamma`, `\rho_w`, `C_R`, `C_A`, `C_*`, `c_0^\varkappa`, `\Csel`, `j_*`, `C_{\mathfrak q}`, `K_{s_0,j_1}`, `K_\varepsilon`; Part II: `C_p`, `c_g`, `c_t`, `C_t`, `C_{\mathcal W}`, `c_{\mathcal W}`, `C_K`, `c_K`, `n_K`, `M_3`, `I_{\rm FJ}`, `C_p^{\rm FJ}`, `c_t^{\rm FJ}`, `1138`) string-matched identical to the frozen defining formula after whitespace normalisation.
  - Exact permitted changes verified:
    1. `\delta_n:=51L^2\sqrt{\{q\log(9n^A)+(\log n)^2+3\}/n}` (`c2g_s2.tex:31`); Lemma E3 keeps `\delta_n(q,t):=51L^2\sqrt{\{q\log(9p)+t+3\}/n}` (`c2g_s1.tex:46`).
    2. `n_{\rm II}` (`c2g_s3.tex:46–56`) drops only `$n\ge5$` and `$\log n\ge2$`; keeps `$(Aj_*+j_*+2s+2)\log n\le(\log n)^2$` and names it `[radius in (G4$'$)]`.
    3. `n_K:=64(k+1)^2` (`c2g_p2a.tex:231`, equal to `\max\{k+6,24,64(k+1)^2\}` for $k\ge0$); `C_K=\chi=1` (`c2g_rem.tex:92`, `\gamma\to\chi`); `C_*(5,2,26)=184+3\log27=193.887\ldots` printed (`c2g_s3.tex:25`).

- **D. Cross-unit interfaces — PASS.**
  - `c2g_s2.tex:189` cites `\eqref{A4:eqLM}` defined at `c2g_s1.tex:143`.
  - `c2g_rem.tex:173–175` uses `\Ar{D5}` at $g=N/2$ ($\lmin(G_{S_0})=N$, $\lmin(G_{S_j})\ge N/2$, $\eta(N/2)=2/((n+1)N)$), matching `c2g_s0.tex:82–87` (two halves, general floor $g$).
  - `c2g_rem.tex:52–54` uses $5n^{-4c_HM}$ and $10n^{-4c_HM}$ from `\S\ref{A4:s2.8}`, matching `c2g_s2.tex:246–247` (`5e^{-t}=5n^{-4c_HM}` and `10e^{-t}=10n^{-4c_HM}`).
  - `c2g_p2b.tex:81` and `c2g_rem.tex:32–41,92,97,119` use `\chi,\chi'` consistently with `c2g_p2a.tex:8–10,53–71,92,231–235` (0 stray `\gamma`/`\eta` exponents; only local Lipschitz `\eta` in `c2g_p2b:50–51` and `(D5)`'s `\eta(N/2)` in `c2g_rem:174–175`); `\mathsf N_{n\times m}` used at `c2g_p2a.tex:126–127`.
  - `c2g_rem.tex:36–37` (`A4:lemSZK`) now explicitly states $\Pi\{\abs S>c\mid\DnC\}$ is read as $1$ on $\mathsf F$ so $B$ contains $\mathsf F$ (Pass 5 F3 resolved).
  - `(E3')` first clause (`c2g_s2:85,96`) ↔ `\tilde\delta_n:=\varepsilon_2` at $t=\log n$ (`c2g_s3:29,105`); `(3.1)` inside `A4:lem3.1` (`c2g_s3:73`) ↔ `A4:lem3.2` (`c2g_s3:137`) & `(U2)` (`c2g_s3:199`); `lem:B-score`(h) consistent across `c2g_s0:37`, `c2g_s2:180`, `c2g_p2a:40`; `(F_\lambda)` uses $a\in\R^T$ via `\mathcal E_2(q)` (`c2g_s3:93–96`).

- **E. Tangents & substance — PASS.**
  - Every cut block of `CP_A.md` §3 is absent; every kept lemma, proposition, labeled display, and `\AfourLab` item is mapped to its new unit.

- **F. Correspondence notes & line-number drift — PASS (no drift > 4 lines).**
  - All 7 `*_corr.md` files contain all 5 required parts and tile 100% of substantive old lines (1,273 / 1,273; 0 uncovered lines).
  - Line-number drift vs final `.tex` units:
    - `c2g_s1_corr.md`, `c2g_s2_corr.md`, `c2g_s3_corr.md`: **0 lines drift** (table max = actual unit length; §5 matches).
    - `c2g_s0_corr.md`: table max 101 vs actual 103 (**+2L**); §5 reports 102L / 8,738c vs actual 103L / 8,909c (+1L).
    - `c2g_p2b_corr.md`: table max 84 vs actual 82 (**−2L**; `A4:fj` listed at 30 vs actual 29); §5 reports 84L / 8,460c vs actual 82L / 8,314c (orchestrator post-review edit note appended).
    - `c2g_rem_corr.md`: table max 182 vs actual 185 (**+3L**; `A4:counter`/`A4:propCounter` listed at 122–123 vs actual 124–125); §5 updated to 185L / 14,644c (exact).
    - `c2g_p2a_corr.md`: table max 234 vs actual 238 (**+4L** after v4 review fixes); §5 updated to 238L / 16,428c (exact).

---

## Differences NOT explicitly listed in the 19 items of `cpb_front.md` §3 (statements, hypotheses, constants, labels)

All items below are mathematically equivalent or minor housekeeping, but **not explicitly named in `cpb_front.md` §3 items 1–19** (flagging so the orchestrator can decide whether to add a line to §3 / §4):

1. **D1 — Standing hypotheses hoisted out of 7 lemma/proposition statements** (`c2g_s0.tex:60–61`, `c2g_s3.tex:59,126`):
   - `A4:lem2.1`, `A4:lem2.2`, `A4:propXw` drop inline "$n\ge\max\{n_{\rm I},n_c\}$" (now standing at `c2g_s0.tex:60–61`).
   - `A4:lem3.1`, `A4:lem3.2`, `A4:lem3.3` drop inline "$n\ge\max\{n_{\rm II},n_c\}$" (now standing at `c2g_s3.tex:59`); `A4:lem3.2` and `A4:lem3.5` drop inline "On $\mathcal G_n$" (now standing at `c2g_s3.tex:126`).
   - *Note:* Planned as `CP_A.md` §5 item A9, not listed in `cpb_front.md` §3.
2. **D2 — Simplified threshold expressions in `A4:lemTail` and Step 5** (`c2g_p2a.tex:199,231`):
   - `A4:lemTail` writes $n\ge 64(k+1)^2$ (old P2:272: $n\ge\max\{2(k+1),64(k+1)^2\}$); Step 5 writes $n_K:=64(k+1)^2$ (old P2:311: $n_K:=\max\{k+6,24,64(k+1)^2\}$). Identical value for all $k\ge0$ and allowed by `W2_RULES.md` §3.11, not listed in `cpb_front.md` §3.
3. **D3 — `A4:lemMeas` statement changes** (`c2g_p2a.tex:25–33`):
   - Drops stray unused symbol "$c$" from the parameter list `(n, M, c, J_n, ...)` (old P2:37) and explicitly names the Borel failure set $\mathsf F$ in the statement (old P2:37–46 wrote "with the failure convention of the setting" / "read as 1 on data sets with $\pret<2$ or a constant response"). Related to §3 #10, not explicitly named for `A4:lemMeas`.
4. **D4 — Label additions/removals not in `cpb_front.md` §4**:
   - New label `A4:eqLM` (`\tag{LM}`, `c2g_s1.tex:143`, cited at `c2g_s2.tex:189`): §3 #8 mentions "display (LM)" in passing, but §1 says "the correspondence is the identity on labels, except the removals listed in §4" without listing `A4:eqLM` as added.
   - Removed unreferenced equation label `A4:Shyp` (old P2:518, inside the replaced proof of `A4:lemSZ`): absent from `cpb_front.md` §4's removal table.
5. **D5 — `A4:lemSC` statement absorbs Remark SC (1)–(2)** (`c2g_s1.tex:109–110`):
   - Covered in `cpb_front.md` §4 (row `A4:remSC`), not listed in §3 items 1–19.
6. **D6 — Minor statement-level trims in `A4:lemE3` and `A4:lemKernel`**:
   - `A4:lemE3` (`c2g_s1.tex:55`) drops the parenthetical pointer "(definitions … in Lemma `lem:B-des`)" (old P1:238; `cpb_front.md` §5 already notes the `lem:B-des` redirect).
   - `A4:lemKernel` (`c2g_p2a.tex:111–114`) drops the commentary sentence "No condition on $p/n$ is used" (old P2:157).
7. **D7 — `A4:propTransfer`(ii) proof starting indices** (`c2g_p2a.tex:69–70`):
   - Replaces undefined $n^{(a)}_{\varepsilon'}, n^{(b)}_{\varepsilon'}$ of old P2:102–104 with Theorem 2's explicit starting indices $\max\{n_{C_q+1}, n'_{\varepsilon'}\}$ and $\max\{n_{C_q+1}, n_\beta, n'_{\varepsilon'}\}$; and Step 5 (`c2g_p2a.tex:231–235`) writes the 3 clip cases in compact 2-branch form with identical $(C_K,c_K,\chi)$.

---

## Open items (tracked on `cpb_front.md` §5; no blocking defects)

- **F1** (`c2g_p2a.tex:145`): `DLMF` bib entry to be added to `refs.bib` on integration (already in `cpb_front.md` §5).
- **F2** (`c2g_rem.tex:124–125`): `B_assumptions.tex:508` ("see Proposition `\ref{A4:propCounter}`") to be redirected to Appendix phrasing on integration (already in `cpb_front.md` §5).
- **F3** (`c2g_p2a_corr.md`): correspondence table new-line numbers lag by up to +4 lines at the tail (234 vs 238; §5 is exact at 238). No other unit exceeds ±3 lines.
