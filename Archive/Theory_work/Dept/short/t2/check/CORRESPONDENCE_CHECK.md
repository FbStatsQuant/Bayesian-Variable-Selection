**Verdict: PASS WITH FIXES.** 0 RULE, 0 WRONG, 2 GAP (one sentence and four header lines outside every row), 10 MINOR. The table is a true account of the two proofs. All fixes are to the table; none is to `THM2_SHORT.md`.

# Check of `CORRESPONDENCE.md` against the signed and the short proof of Theorem 2

Checker: Fable, independent (wrote none of the three texts). Date: 2026-12-09.
Files: table `Theory_work/Dept/short/t2/CORRESPONDENCE.md`; signed `Theory_work/Dept/t2/THM2.md` (s.); short `Theory_work/Dept/short/t2/THM2_SHORT.md` (n.).
State checked: branch `dept/theory-t2-short` at 52de7bfd. `THM2_SHORT.md` and `THM2.md` have no diff against 98db3b49, the commit the table names.

## 1. Findings

| id | severity | row | signed lines | short lines | finding | change to make in the table |
|---|---|---|---|---|---|---|
| F1 | GAP | 83 | 606 | 565–566 | The sentence "For (b), let $n\ge n_0$, work on $\mathcal G_n$, and let $\lvert S\rvert\le m^\sharp_n$, $\lvert J'(S)\rvert\le j_0$" is in no row. n.566 is in no short range. Its source is the hypothesis line of the signed C.7(b), s.606, which row 83 covers on the signed side only. Not new mathematics. | Row 83, short lines: "565–566; 576". |
| F2 | GAP | 68, 72–75, 82, 110 | 551, 557, 604, 768 | 511, 559, 699 | Header lines in no row: s.551 "Define the deterministic sequences"; s.557 = n.511 (head of Lemma C.4, identical); s.604 = n.559 (head of Lemma C.7, identical); s.768 = n.699 (head of Step 8, identical). Also the part headings (s.153, 171, 281, 432, 689; n.125, 140, 159, 256, 392, 624). No content is lost. | Add s.551 to row 68; add s.557 / n.511 to row 72; s.604 / n.559 to row 82; s.768 / n.699 to row 110. One line under Table 1 for the part headings. |
| F3 | MINOR | 68 | 551–552 | 508 | Kind "kept verbatim" is not literal. The signed text is a display with `\frac`; the short is an inline formula after "Put". Same formula, different text. A word-for-word script cannot have passed this row, as "How this was checked" says. | Kind: "kept, compressed (display to inline; same formula)". Counts become 47 verbatim, 37 compressed. |
| F4 | MINOR | 37, 73, 106, count line | 394–396; 559, 565–566; 742–745 | 360–363; 513, 519–520; 675–679 | The count line lists the rows that are "verbatim but for one named phrase". It leaves out row 37 ("Lemma B.4" removed, "Now" added) and row 73 (one sentence added). Row 106 has two changes, not one: the opening sentence is replaced and one sentence is added. | Add 37 and 73 to the lists; say "two changes" for 106. |
| F5 | MINOR | 84, 87, 88 | 610–618; 633–645 | 567–576; 596–605 | Kind "inlined". Lemma C.9 is cited three times in the signed proof (s.669, 671, 678), all inside the proof of Theorem FD. It is not a lemma used once. What happened: it moved into the only proof that uses it, and its statement stays as the displays (C.6), (C.7). Row 84: the signed proof of C.7(b) is still part of the proof of C.7(b) (the *Fit* stage); "kept, compressed" fits better than "inlined". Content is complete in all three rows. | Rows 87, 88: "moved to the proof of Theorem FD (its only user); statement kept as (C.6), (C.7)". Row 84: "kept, compressed (now the *Fit* stage)". If relabelled: inlined 10, moved 8, compressed +1. |
| F6 | MINOR | 69, 70; result line; Table 4 | 552, 561–562, 572–573, 577, 584, 594, 607, 614, 617, 624, 636, 641, 643, 662, 669, 677 | 515–516, 525–528, 538, 548, 550, 571, 576, 586, 598, 602, 604, 610, 618 | Kind "inlined" does not describe rows 69 and 70. $\delta''_n$ and $\rho_n$ are not items used once. The short applies the two $n_0$ conditions "$\delta''_n\le1$" and "$\rho_n\le1$" inside Lemma C.4(c), (d), where the signed text applies them later (s.617, s.669). So eleven intermediate bounds read "$e$" or "$+1$" where the signed text has $e^{\rho_n}$ or $+\rho_n$, and C.4(c) states $N/2\le E_n\le2N$. The final displays are identical (s.670 = n.611, s.679 = n.620). The rows name every one of these changes, and Table 3 #16, #17 show the new place of use. But the result line "Constants: none changed" and Table 4 do not say it. My reading: bookkeeping, within the rule (same thresholds, same final bound). The lead should confirm. | Rows 69, 70: "name removed; its $n_0$ condition applied in C.4(c) / C.4(d)". Add a Table 4 row: "factor $e^{\rho_n}$, term $+\rho_n$ in intermediate bounds: signed lines as listed; short $e$, $+1$; final displays identical". Result line: "frozen constants: none changed; intermediate $e^{\rho_n}$ reads $e$ (same threshold $\rho_n\le1$, used earlier)". |
| F7 | MINOR | 39, 79 | — | — | Stale cross-references. Row 39 says "(§6, item 9)" and row 79 says "(§6 item 4)". This version has no such items. The size check is the fourth bullet of §6.4; the signed $q_n$ is D1 of §6.1. | Fix the two pointers. |
| F8 | MINOR | 1, 37, 51, 76 | 126–139; 456–457; 575–577 | 358–363; 416–418; 530, 550 | Line ranges and wording. Row 1: s.126 is the heading; the text is s.128–139. Row 37: n.358–360 is row 28; row 37's own text is n.360 ("Now") to 363. Row 76: the quantifiers of the signed C.5 statement are at n.541; add it. Row 51: "$n_0\ge16$ moved into the list" is not right, since $n\ge16$ is already in the signed list (s.652); it is a duplicate removed. The row does not name the replaced clause ("$n_0$ is enlarged finitely many times" becomes "the conditions that define $n_0$ are listed once, before the proof of Theorem FD", n.417–418). | Correct the four rows. |
| F9 | MINOR | 71 | 554–555 | 508–509 | The row says "$\delta''_n$, $\rho_n$ not named". It does not say that two signed claims are cut: that $\delta''_n$ and $\rho_n$ are bounded by sequences that tend to 0 and depend only on $(s_0,A,M,\varphi_0)$, and "thresholds such as … are put in $n_0$". In the short this is read off the explicit conditions n.590–591. Nothing later needs the cut text. | Name the two cut clauses in row 71. |
| F10 | MINOR | §6.4 | — | see §2.2 below | §6.4 is headed as the list of short text with no signed source. It is not complete. Missing, all named in rows: n.205–206 and 221–222 (rows 11, 12), n.451–452 and 455 (row 59), n.478–479 (row 64), n.519 and 525–528 (rows 73–75), n.547 (row 77), n.583 (row 86). Missing and named nowhere: n.417–418, n.445 ("with $R_m$ as in Lemma A.5(d)"), n.552–553 ("sum over the $J$ with $j_1<\lvert J\rvert\le m^\sharp_n$"), n.565–566 (F1), n.575 ("With (a),"), n.581 ("as $n\ge c/(c-L_*)$", source s.656). Each is a pointer or an explicit reason. None is a new argument. | Add these lines to §6.4, or head it "main additions". |
| F11 | MINOR | Table 3 #7, #28, #30 | 406–407, 413; 734, 773 | 372–374; 714 | #7 is listed as a reworded threshold. The threshold is $n\ge3$ in both texts. What changed is the arithmetic that uses it (rows 39, 41). So there are three reworded thresholds (#14, #16, #17), and #7 is "same threshold, new arithmetic". #28 and #30: n.714 (note 3) is a new place where the range $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$ of (D.1) is written out; row 110 names it, Table 3 does not list the line. | #7: "same ($n\ge3$); arithmetic re-derived, rows 39, 41". Result line: "three exact rewordings". Add n.714 to #28 and #30. |
| F12 | MINOR | 16/41, 28/37, 32/33, 39/41, 68/71, 83/84 | 411–412 | 358–360, 345, 372–375, 508, 576 | Overlaps. s.411–412 is in row 16 (moved) and in row 41 (kept, compressed). Five short ranges are shared by two rows. Harmless, but "one kind each" then holds per row, not per line. | Say so in one line under Table 1. |

No finding of severity RULE. No finding of severity WRONG: I found no row that states something false about the mathematics of either text.

## 2. Check 2: completeness in both directions

### 2.1 Lines in no row (blank lines left out)

Signed, s.126–783: s.153, 171, 281, 432, 689 (headings); s.551, 557, 604, 768 (F2). Nothing else.

Short, n.125–725: n.125, 140, 159, 256, 392, 624 (headings); n.511, 559, 699 (F2); n.566 (F1). Nothing else.

Line cover is not sentence cover, so I also read every difference inside the covered ranges. Signed sentences that are gone and that no row names: only those of F8 (row 51) and F9 (row 71). Short sentences with no source: listed next.

### 2.2 Short text with no sentence of the signed proof behind it, and my judgement

| short lines | text | source or reason | new argument? |
|---|---|---|---|
| 143–147 | Plan: exception for C.1(a); map of the old numbers | pointer | no |
| 205–206, 221–222 | "$1\le D'/D$"; "which is at least 1" | the signed s.236 states $1\le D_T/D_S$ without the step; $f\ge1$ | no; a step made explicit |
| 207–208 | "(d), (e) apply to $S\subseteq T$"; "with equality when $T=S$" | s.235–236 | no |
| 231–232, 242–243 | last clause of A.5(d) and its proof | s.411–412, 553; the proof is the signed derivation plus $1\le\log n$. I checked it: $m^\sharp_n+s_0\le2s_0+1+(C_m-2s_0-1)\log n\le C_m\log n$ | no |
| 372–375 | size check for (iii) and (iv) | s.405–407, 411–415. **Re-derived arithmetic.** Same inputs ($n\ge3$, A3, A.5(d), $s_0\le s$), same conclusion $\lvert T\rvert\le q_n$. I checked both chains: $2sA+2s+2\le(2sA+4s+8)h$; $(2s+1)\log n+(sA+s/2+1)h\le(sA+\frac52s+2)h\le(2sA+4s+8)h$ | no; this is the one place where text is rewritten and not only cut. The table says so (rows 39, 41) |
| 404–407 | null-event sentences | s.464–465, 657 | no |
| 417–418 | "the conditions that define $n_0$ are listed once" | pointer | no |
| 432, 434, 437–439 | "integer"; the citation | the one allowed citation | no |
| 445; 451–452; 455; 478–479 | "$R_m$ as in Lemma A.5(d)"; parameters of A.1 and of the gamma integral; $w$ for $\varpi$ | pointers; $\sum_{\mathcal E}w=w(s_0)R_{m^\sharp_n}$ is the signed "$\varpi(\mathcal E_m)/\varpi(S_0)=R_m$" | no |
| 509, 519 | name $\bar\delta_n$; "$\delta_n\le\bar\delta_n\le\frac12$" | the expression is s.652 | no |
| 525–528 | "$\ge N/2$ by (G1) and (b)"; "once $(12b_0+8)(M+1)+3\sqrt{N\log n}\le N$"; "by (a)"; "the second is $8(M+1)\le N\varphi_0^2$" | the $n_0$ conditions (4), (6), (7) used here (F6) | no |
| 530 | "For $n$ with $\bar\delta_n\le\frac12$" | makes $1-\delta_n>0$ explicit | no |
| 536–537 | $q_n$ of C.6 is not the window of B.5 | disambiguation | no |
| 547, 552–553 | "$\ge N/2$"; "sum over the $J$ with $j_1<\lvert J\rvert\le m^\sharp_n$" | explicit steps | no |
| 561–562, 565–566, 575, 581, 583, 585 | statement of C.7(b) as (C.5); stage hypotheses; "With (a),"; "as $n\ge c/(c-L_*)$"; "and $L_*\ge4C_*$"; "$V_S/8\ge\frac{L_*}{32}\log n$" | s.606, 656, 659–662, 623–624 | no |
| 597–599, 602 | "On $\mathcal G_n$, (C.6) holds; unconditionally, (C.7) holds"; tags; "$1+\sum_j\Xi_j$" | s.635–637, 641 | no |
| 633–635 | Step 1: what the rescaling preserves | s.698–699, said more exactly | no |
| 668–673 | block (M), for a generic loss $Z$ | s.737–742. The signed Step 6 already reuses this argument by reference (s.752) | no; a duplicate written once |
| 679 | "The maximum of an empty family of these losses is taken to be 0" | **a convention that is in neither the signed proof nor the signed statement** (s.58 has only $\Pi(S\supseteq J_n\mid D_n)=1$). It gives $\max_{j\in J_n}(1-\mathrm{PIP}_j)$ a meaning when $J_n=\emptyset$ | no argument; an added convention. Disclosed in row 106 and §6.4 |
| 714–716, 719 | "Under (b), for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$" in notes 3 and 5 | the range of (D.1), s.734 | no |

## 3. Check 1, by kind

- **Kept verbatim (48 rows).** 31 rows are identical word for word by my script: 5, 6, 8, 9, 10, 20–27, 29, 30, 31, 34, 47, 49, 50, 53, 54, 61, 65, 66, 81, 97, 99, 103, 109, 113. Five more are identical once the mid-line boundaries are set by hand: 33, 40, 42, 57, 82. Twelve are verbatim but for a change the row names: 12, 14, 15, 17, 37, 38, 44, 63, 68, 72, 73, 106 (F3, F4).
- **Kept, compressed (36 rows).** Every difference the diff shows is named in the row, except the small items of F8, F9, F10. Every change is of an allowed kind: wording, a cut remark, a merged step, a lemma stated only in the form that is used (C.2 at $m^\sharp_n$; C.4(c), (d)), notation ($w$ for $\varpi$), or an explicit pointer.
- **Inlined (13 rows).** Content is complete at each destination. Used once in the signed proof: B.4 (only s.395), B.5(v) (only s.420), C.5 (only s.598), signed C.7(b) (only s.631), C.8 (only s.660–661). Not used once: $\delta''_n$, $\rho_n$ (F6) and C.9 (F5). C.8(b) is kept at $L=L_*$ only, which is the only value the signed proof uses; the row says so.
- **Moved (6 rows).** Rows 13, 16, 18, 19, 92, 105: the full content is at the destination. Row 19: Lemma A.7 is identical apart from the prefix "*Note 3.*"; its only use is note 3 (s.770, 774).
- **Cut as tangent (9 rows).** Rows 2, 43, 46, 67, 89, 93, 96, 104, 107. I searched the short proof for what each introduces ("[PF]", "L-RAND", "Prop. ER", the remarks on $C_*$, $j_0$, $L_*$, the recap, the by-product sentence, the tie-rule remark). Nothing later uses them. Row 46: the dependence of $(M_E,\varphi_0,g_0,c)$ is read off the display n.331, which is what Step 4 (n.658) needs. Row 107: the excluded-data-set case is covered by (M); "for every tie rule" stays at n.690; the strict inequalities stay at n.689 and n.718–719.
- **Proved by citation (1 row).** Row 56: s.477–481 against n.437–439. The cut text is exactly the two Chernoff computations; the rest of the proof of C.1 is kept (row 57). The cut left no dangling reference: the short proof has no "Lemma C.5", "C.8", "C.9", "B.4", "$\rho_n$", "$\delta''_n$" or "$\varpi$" outside the Plan.

## 4. Check 3, entry by entry

### Table 2 (events). All 20 entries verified in both texts.

B.2 per-coordinate events: same, lines right. $\mathcal E_1^c$: same. B.3 almost-sure event: same. B.3 one-direction events: same. $\mathcal E_2(q)^c$: same. $\mathcal A_n^c$: same, all eight line groups right. Null event: same (in the short it is stated once, n.405–407). Scale event $\mathcal B_n^c$: same. $\{E'>2N\}$: same. (G1), (G2), (G3), (G4), $\mathcal G_n^c$: same; Lemma C.3 is identical, so the order of the union bounds is the same. Failure events of (a) and (b): same event and same bound; in the short they are written once in (M) for a generic loss and used at n.675, n.684. HPM/MPM event: same. Note 5 event: same. Note 3: same.
The union over $j\in J^{\rm samp}$ with the factor $s_0$ is the same (s.668–670, n.609–611). **No event and no probability bound changed: confirmed.**

### Table 3 (thresholds). All 32 entries verified.

#1–#6: same, lines right (s.49 and n.48 hold $n_{C_q+1}$). #7: same threshold $n\ge3$; arithmetic re-derived (F11). #8: same; the place moved to A.5(d). #9–#13, #15: same. #18, #19: word for word (the diff of row 90 shows no change in conditions (8), (9)). #20–#27, #29–#32: same. #28: same; add n.714 (F11).
The three reworded conditions are exact equivalences, each checked:
- #14. $\bar\delta_n:=3\sqrt{\log n/N}+C_AC_m(\log n)^2/N$ (n.509) is the left side of the signed condition (s.652), symbol for symbol. Equivalent.
- #16. $\delta''_n\le1$ is $3\sqrt{\log n/N}+(12b_0+8)(M+1)/N\le1$. Multiply by $N>0$ and use $N\sqrt{\log n/N}=\sqrt{N\log n}$: $(12b_0+8)(M+1)+3\sqrt{N\log n}\le N$. Both directions hold.
- #17. $\rho_n\le1$ is $8(M+1)/(N\varphi_0^2)\le1$. Multiply by $N\varphi_0^2>0$: $8(M+1)\le N\varphi_0^2$. Both directions hold.
$n_0$ has the same eleven conditions in both texts. **No threshold changed: confirmed.**

### Table 4 (constants). All 22 entries verified.

$j_0$, $C_*$, $c_0$, $C_{\rm sel}$, $C_q$ (s.46–48, n.45–47, identical lines), $c_1$, $c_2$, the windows, the Chernoff parameters of B.2 and B.3, the coefficients of B.1(iv), $C_A$, $C_m$ (same formula at s.553 and n.232), $C_T$, $b_\pm$, $\kappa$, $\bar\rho$, $c'_{\rm IG}$, $c_{\rm den}$, $L_*$, $\frac14$, $\frac18$, $\frac n5$, $\frac1{32}$, $q_n$, the weights of $\Upsilon_n$, $c_q$, $K_{s_0,j_1}$: same. Also same, though not in the table: $M_E$, $\varphi_0$, $g_0$, $c$ (s.364 = n.331), $\eta_n$, $\tau_j$, $C_E=C^\circ+1$, $K_\varepsilon=C_E/\varepsilon$.
**No frozen constant changed: confirmed.** One thing the table should add: the intermediate factor $e^{\rho_n}$ reads $e$ in the short (F6).

## 5. Check 4: the counts

Counted from the rows: kept verbatim 48, kept compressed 36, inlined 13, moved 6, cut as tangent 9, proved by citation 1; total 113. **They match the first lines of the table.** The row lists for inlined, moved and cut match too. With F3 the counts are 47 / 37; with F5 as well, inlined 10, moved 8, compressed 38.

## 6. What I opened, and what I did not check

Opened in full, both line ranges, word by word: all 113 rows. I read the signed §3–§4 (s.126–783) and the short §3–§5 (n.125–742) from start to end, and ran a word-level diff of the two ranges of every row. Spot-checked only: nothing in Table 1. In Tables 2–4 I verified every entry against text I had read, not by a second script.

Not checked:
- The Lean column, `LEAN_DECLS.md`, and every Lean name and file line.
- The line ledger of §5 of the table, beyond the two totals (631 and 586 raw lines, 542 and 510 non-blank, 58366 and 56419 characters: these match).
- §6.3 (greps for outside citations) and the byte-identity claims for `write/PART_AB.md`, `write/PART_CD.md`. I did confirm that §1–§2 of the short equal s.20–125.
- The mathematics of the two proofs, except the short computations named above (the size check, the last claim of A.5(d), the three threshold equivalences, the bound of C.4(d)).
- The Laurent–Massart reference itself. I did not open the paper.
- §1, §2 and §5 of the short file, except as stated.
