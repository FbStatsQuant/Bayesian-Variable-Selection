# Commit 1 (zero-Lean), Theorem 1 writer: `A1_thm1.tex` (Z3 + Z4)

Writer F-W1 (Fable 5.2), 2026-12-09. Only `Manuscript/jrssb_draft/appendix/A1_thm1.tex` was edited. Not committed.

## 0. Result

- File: 628 → 561 lines (−67, about −1.1 pp at 61 lines/page). In the build §A.2 runs p. 63 → p. 71 (base: 63 → 73).
  This is below PLAN's estimate for Z3 + Z4 (−95 to −130 lines): the parts that the brief keeps in full (pointwise
  Hellinger bound, measurability + Fubini, `T1s:null` with its proof, failure convention, Step 1) are about 60 lines.
- Gates, on the working tree with the other writers' edits present: `build_check.sh` → 0 errors, 0 undefined
  refs/cites, 0 multiply defined, 0 bibtex warnings, 188 pp (base 190), no overfull/underfull box inside
  `A1_thm1.tex`; `lock_check.py` → PASS (26 protected labels identical, incl. `A1:eq:consts`, `A1:sec:const`,
  `T1s:null`, `app:thm1`, `lem:B-aux-ridge`; check 5 on $C_\star\ge1$, $M_{0\star}\ge16$, $c_H$, $C_1$ OK). LF endings.
- Untouched, byte-identical to HEAD: §A.2.2 "The fixed-design lemma" (old lines 39–336: `def:B-fd`, `eq:B-mnt`,
  `lem:B-aux-ridge`, the constants paragraph, `lem:B-aux-core` and its proof), the boxed display `A1:eq:consts`, the
  heading/label `A1:sec:const`, the threshold display $n_0^{\rm A}$, $n_0(M)$, the display `A1:eq:arith`, Step 1
  (scale), the display `T1s:null` and its proof, the items ($\alpha$), ($\beta$), and the proof of Cor 2(i).

## 1. What changed

| Old (line numbers at HEAD) | New |
|---|---|
| 1–13 header, opening sentence ("applies Proposition `prop:B-contract`") | header updated; opening sentence = the four moves of the proof |
| 15–37 Conventions, four items | 14–29, one paragraph: failure convention (kept, with a pointer to Section `sec:theory-setting`), $B_n$, $\mathfrak F_n$, outer probability, window, $\mathcal E^+$. Removed: the item "The two supports" ($s_0^{\rm ret}$) and the item "Events" ($G_t$, $\mathcal G$, four events of the proposition) |
| 39–336 fixed-design lemma | identical |
| 338–455 §"The contraction bound": setting paragraph (random design with lost columns, $s_0^{\rm ret}$, retained $p$, $K$), `prop:B-contract` (general $\mathsf B,\mathsf B',c_D$, any window $q$, $G_t$), its proof, remark `T1s:rem-sm` | **removed as a section**; its proof is Steps 2–4 of the proof of the theorem, on $\mathcal E^+$ only |
| 456–494 Constants: $c_\star,\dots,n_{0\star}$ := the proposition's $c_{\rm ct},\dots,n_{\rm ct}$, themselves := $C_X,M_X,n_X$; paragraph on maxima over $s_0\in\{0,\dots,s\}$ | 330–366, **one layer**: $c_\star:=\frac12$, $C_\star:=(C_X^2+C_X/2+1+C_T)^{1/2}$, $C'_\star:=33$, $M_{0\star}:=M_X$, $n_{0\star}:=n_X$, with $C_X,M_X,n_X$ of `lem:B-aux-core` at $\bar s=s$, $(\mathsf B,\mathsf B',c_D)=(M_E,M_C,c_D)$. Values of all constants unchanged. Boxed display, threshold display, Dependence, Arithmetic as before |
| 495–571 Proof, Steps 0–5 | 368–512, Steps 0–5 (map below) |
| 574–583 Proposition `T1s:density` (each clause alone) + proof | 516–519, a paragraph (4 lines), same content |
| 585–605 `A1:lem:uniq` + proof + closing sentence | 521–539, statement identical, proof 12 → 9 lines (same steps) |
| 607–613 almost-sure form | 541–546, same content (the sentence "no coupling is assumed in the theorem" is now a parenthesis) |
| 615–628 Cor 2(i) | identical |

## 2. Old → new step map (mathematics; nothing new is proved)

| New step | Content | Old source |
|---|---|---|
| Step 0 | what holds at $n$; the level: $M_{0\star}\log n\le t\le\sqrt n$, $t\ge16$, $n\ge n_{0\star}$, $\log n\ge8$ | old Step 0 + first half of old Step 2 |
| Step 1 | scale reduction (verbatim) | old Step 1 |
| Step 2 | hypotheses of `lem:B-des` at $q=q_n(M)$; $P(\mathcal E^{+c})\le5n^Ae^{-c_2n/L^4}$; **the one sentence on lost columns** (outside $\mathcal E_1\supseteq\mathcal E^+$, a design failure, nothing used about the posterior); on $\mathcal E^+$: (D1) retention, $(X,\theta^*)$ is a fixed design with true model of size $s_0$ [`lem:B-des`(i)], (D2) (E; $M_E$), (C; $M_C$) [(iv)], (D3) window $\min\{p,s_0+m_n(t)\}\le q_n(M)$ and (ND; $c_D,m_n(t)$) [(v)(W)], (D4) the $\mathcal E_2$ inequality on supports $\le q_n(M)$ [(ii)] | old Step 4; second half of old Step 2 (was `lem:B-des`(g), now (v)(W), which states the same window fact); old Step 3's and Step 5's two remarks on lost columns; the proposition's setting |
| Step 3 | $\mathcal N$, display `T1s:null` + proof (verbatim); given a design in $\mathcal E^+$ the data are those of the fixed design with $e=\varepsilon$; $\mathcal I_t$, $\mathcal H_t$; $P(\mathcal I_t^c)\le2e^{-t}$, $P(\mathcal E^+\setminus\mathcal H_t)\le2e^{-t/2}$ (new label `A1:eq:noise`); measurability (Borel $\mathcal E^+$, continuity on the open set of designs with no constant column, Tonelli); Fubini over the design, then the noise, with `lem:B-aux-core` for each design in $\mathcal E^+$ | proposition's proof: "Constants and events", "The fixed design given the design", "Measurability and Fubini"; old Step 5 (`T1s:null`) |
| Step 4 | draw outside $\mathcal U_t$: size ($j_t\le33t/\log n$), support ($\lvert\operatorname{supp}u\rvert\le\min\{p,2s+j_t,s_0+m_n(t)\}\le q_n(M)$), distance (`lem:B-hell`(a), centring $a'$, $w$, (D4), `lem:B-hell`(b)); $d_H^2\le(v-1)^2+\bar\varepsilon^2/2+\lVert X_S\theta_S-\mu\rVert^2/(2n)\le(C_X^2+1+C_X/2)t/n\le\epsilon_n^2$; $\Pi(B_n\mid D_n)\le e^{-t/2}$ on $\mathcal I_t\cap\mathcal H_t$ | proposition's proof: "The pointwise bound", "The bound on the good event"; old Step 3 (identification of $B_n$ through `A1:eq:arith`) |
| Step 5 | $\mathfrak F_n\subseteq\mathcal E^{+c}\cup\mathcal I_t^c\cup(\mathcal E^+\setminus\mathcal H_t)$; union bound; ($\alpha$), ($\beta$) | proposition's "The probability bound"; old Step 5 |

Simplifications that the restriction to $\mathcal E^+$ buys (all inside the proof): one support size ($s_0^{\rm ret}=s_0$),
one $p$ and one $K$, one cutoff $m_n(t)$; no strata of retained sets in the measurability argument (one open set);
$\mathcal E^+\subseteq G_t$ is no longer a statement, it is (D1)–(D3); $c_D<1$ so "replace $c_D$ by $\min\{c_D,1\}$" is
gone; $\mathcal N$ is inside $\mathcal H_t^c$ and is not listed separately in the union.

## 3. Labels

**Removed (5), referenced nowhere after the Sonnet writer's table edits (lock check 3 OK):**
`prop:B-contract`, `eq:B-contract`, `T1s:rem-sm`, `T1s:sec-contract`, `T1s:density`.
The first three are the ones expected in the A0b tables; the last two had no reference anywhere.

**Added (1):** `A1:eq:noise` (the two noise bounds of Step 3), cited inside the proof only.

**Kept:** `app:thm1`, `A1:sec:conv`, `T1s:sec-core`, `def:B-fd`, `eq:B-mnt`, `lem:B-aux-ridge`, `eq:B-aux-CX`,
`eq:B-aux-nX`, `eq:B-aux-sandwich`, `lem:B-aux-core`, `A1:sec:const`, `A1:eq:consts`, `A1:eq:arith`, `A1:sec:proof`,
`T1s:null` (same display, now in Step 3), `A1:sec:compl`, `A1:lem:uniq`, `A1:sec:cor`.

Printed numbering: §A.2.3 is now "Constants" (was A.2.4), §A.2.4 the proof, A.2.5 complements, A.2.6 Cor 2(i); one
proposition (old A.31) and one remark (old A.32), plus Proposition "each clause alone", no longer take numbers. No
file cites these numbers by hand as far as grep shows (`B_assumptions` cites `A1:sec:const` and `A1:eq:consts` by label).

## 4. Requests for the A0b writer (I did not touch A0b)

- Row `$m_n(t)$ & size bound of the contraction result & \eqref{eq:B-mnt}`: "the contraction result" no longer names
  anything. Suggested: "size cutoff of the fixed-design lemma (Lemma~\ref{lem:B-aux-core})".
- Symbols that are now proof-local to §A.2.4 and need no row: $\mathcal I_t$, $\mathcal H_t$, $\mathcal N$, (D1)–(D4).
  Symbols that no longer exist anywhere: $G_t$, $\mathcal G$, $s_0^{\rm ret}$, $c_{\rm ct}$, $C_{\rm ct}$, $C'_{\rm ct}$,
  $M_{\rm ct}$, $n_{\rm ct}$. $C_T$ is still defined (in `A1:sec:const`).

## 5. Lean-relevant notes (no Lean change is needed)

1. **Instance of `dist1_good` with $G=\mathcal E^+$.** Clause by clause: no constant column = (D1); energy and
   coefficient bounds at $(M_E,M_C)$ = (D2); `NDAvg` at `mcut` = (D3); the raw second-moment inequality on supports
   $\le2s+\lceil32t/\log n\rceil$ = (D4) with the centring of Step 4 (`E2_raw`) and the support line of Step 4. The
   conclusion $3e^{-t/2}+P(X\notin G)$ is Step 5. No statement of the paper is now more general than `dist1_good`: the
   paper-only general proposition (arbitrary $(\mathsf B,\mathsf B',c_D)$, arbitrary window $q$, designs that lose
   columns) is gone.
2. **The two support windows.** `Lean/verify/THM1_SHORT_FABLE.md` (N2) asked to keep remark `T1s:rem-sm` because it
   reconciled the paper's window $\min\{p,s_0+m_n(t)\}$ with Lean's $2s+\lceil32t/\log n\rceil$. The remark is removed as
   briefed; the reconciliation is now inside the proof, in one display of Step 4:
   $\lvert\operatorname{supp}u\rvert\le\min\{p,s_0+\lvert S\rvert\}\le\min\{p,\ 2s+j_t,\ s_0+m_n(t)\}\le q_n(M)$. Both bounds are visible;
   the paper closes through (D3) (`lem:B-des`(v)(W)), Lean through `supSize_le_qwin_O1`.
3. **Constants.** Values unchanged: $C_\star=(C_X^2+C_X/2+1+C_T)^{1/2}$ with $C_T=4[34(A+7)+8]$, $M_{0\star}=M_X$,
   $n_{0\star}=n_X$. $C_T$ is kept and called slack in the text, as in `Lean/PAPER_DELTA.md` row SH-O1a ("C_T kept in
   C_⋆ as slack"). Dropping $C_T$ is a one-line change (it changes the value of $c_H$, $M_0$, $C_1$, not their forms);
   I left it for the manager's pending ruling on the value of $C_\star$ (STATE log, R1).
4. **Docstrings/records that name removed labels** (comment-level, for the Lean pod when it next touches them):
   `Lean/PAPER_DELTA.md` row SH-O1a and `Lean/tasks/SHORT/HANDOFF_MAP.md` row T1.7a name `prop:B-contract`;
   `Lean/verify/THM1_SHORT_FABLE.md` names `prop:B-contract` and `T1s:rem-sm`. New paper location: §A.2.4, Steps 2–5.
5. `lem:B-des`(g) is no longer cited from `A1` (the lead kept the item, so either citation would be valid); the proof
   cites (P), (P$^+$), (i), (ii), (iv), (v)(W) only, all in the part of the lemma that stays verbatim.

## 6. Not done / open

- R1, R3 items (`lem:B-aux-core` route, `def:B-fd`, `lem:B-aux-ridge`, $m_n(t)$): untouched, as briefed.
- No independent review of the new Steps 2–5 has been run; the mathematics is the old proposition's proof restricted
  to $\mathcal E^+$, re-read line by line by the writer only.
