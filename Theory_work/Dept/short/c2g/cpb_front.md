# Corollary 2G, shortened proof: CP-B delivery (Team C2G)

Signed by the C2G orchestrator (Fable 5.2), 2026-12-09. Branch `dept/theory-c2g-short`. Charter:
`../C2G_BRIEF.md` (owner rule §0). Plan: `CP_A.md`, signed by HQ on 2026-12-08 with the rulings recorded in
`STATE.md`. This file is assembled by `mk_cpb.py` from `cpb_front.md`, the frozen statement and the writers'
notes.

## 1. What is delivered

- **The shortened proof**, in tex, as seven units under `Theory_work/Dept/short/c2g/tex/` (the frozen files
  `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex`, `A4_cor2g_part2.tex` are not edited):

  | Unit | Content | Replaces |
  |---|---|---|
  | `c2g_s0.tex` | opening; §0 reduction, contrast coordinates, window, (D1)-(D7), (D10), (D11) | part 1, lines 11-171 |
  | `c2g_s1.tex` | §1 Lemmas B, E3, SC, PR | part 1, 173-390 |
  | `c2g_s2.tex` | §2 Part I(i), with (D8), (D9) at their single uses | part 1, 392-631 and 137-156 |
  | `c2g_s3.tex` | §3 Part I(ii) | part 1, 633-960 |
  | `c2g_p2a.tex` | Part II: transfer lemma; family (FG); Steps 1-5 | part 2, 6-322 |
  | `c2g_p2b.tex` | Part II: (FG-0), (FG-H) ⊂ (FG); (FJ) ⇒ (K) | part 2, 325-427 |
  | `c2g_rem.tex` | proofs of the claims made by the paper's remarks on Cor 2G; proof of `prop:B-R2`(b),(c). Not part of the corollary proper | part 2, 429-731 |

  Build: from the repo root, `bash Theory_work/Dept/short/c2g/tex/build.sh new` (one pdflatex pass with the
  paper's preamble; `build.sh old` builds the frozen proof the same way). Helper macros: `tex/c2g_macros.tex`.
- **Same proof.** Same assumptions, statement, constants and rates; same events, model classes, union bounds and
  lemma roles. Every label and item name of the old files is kept (the correspondence is the identity on labels),
  except the removals listed in §4. The complete list of what differs from the frozen text is §3.
- The statement is reproduced verbatim in Appendix A. The step-by-step old ↔ new tables are in Appendix B.

## 2. Length ledger (before → after)

@@LEDGER@@

- The corollary proper is Parts I and II. The remark unit proves claims of the paper's remarks and of Appendix B;
  where it is placed is the Writing Dept's decision (HQ ruling D3).
- Open TODO markers: 27 before (11 in part 1, 16 in part 2); 0 after.
- Against the CP-A estimate (about 20.7 pp in total, 17.8 pp for the corollary proper): the total is close; the
  corollary proper is longer than estimated, for three reasons. (i) The two optional merges that HQ allowed
  (one shared algebra for §2.4 and §3.3 in the conservative form; one error sequence instead of two in §3) were
  not done tonight, for time and risk; they remain available (about 15-25 lines). (ii) §2 carries the
  explicitness that the 12-06 signature asked for (hypothesis checks at the point of use, "used at" tags on the
  threshold conditions, the tail closures, the line for $C_X$): its printed length went from 5.0 to 4.4 pages
  only. (iii) HQ rejected the citation of Theorem 2's Part C lemmas in §3.4 (about 45 lines), which stays in
  place.

## 3. Everything that differs from the frozen proof

**Permitted by the signed plan and done exactly** (checked by the controller's string comparison and by the two
independent Fable checks):
1. $\delta_n:=51L^2\sqrt{\{q\log(9n^A)+(\log n)^2+3\}/n}$ (was $\log(9p)$). Then $\delta_n(q,t)\le\delta_n$ for every
   $2\le p\le n^A$, $1\le t\le(\log n)^2$, and the thresholds $n_{\rm I}$, $n_{\rm II}$ no longer depend on the
   sequence $p_n$. Lemma E3 itself is unchanged (it keeps $\delta_n(q,t)$ with $\log(9p)$).
2. (D5) is one item with two halves for a general floor $g$ (upper half: floor on the smaller set; lower half:
   floor on the larger set); (D10) keeps its name as the stated consequence of the upper half.
3. (D8) and (D9) are stated at their single uses (§2.8, §2.6), under the same names.
4. Lemma 2.2: the first clause of (E3$'$) is stated for $1\le t\le(\log n)^2$. In §3, $\tilde\delta_n$ is defined as
   $\varepsilon_2$ at $t=\log n$ (the same formula), and (S1) first part, (S2) clauses 1-2 and (S3) clause 1 cite
   (E0), (E1$'$), (N2$'$), (E3$'$) at $t=\log n$.
5. $n_{\rm II}$ drops "$n\ge5$" and "$\log n\ge2$" (both follow from $n\ge n_{\rm I}\ge e^8$).
6. (F$_\lambda$) is proved by the form through $\mathcal E_2(q)$ (the "alternative form" of the frozen text, part 1
   lines 737-738), written out in place; the longer computation is dropped. No pointer to `lem:B-floor`.
7. Eq. (3.1) is stated in Lemma 3.1 (it was inside (U2), and Lemma 3.2 referred forward to it).
8. Closures of the open "to port" markers, each in place, ported from the existing proofs (sources in the notes):
   (D1) by the eigenvalue computation; $\sum_Sw(|S|)=1$ by the integral form of $w$; (D5) in two lines from (D1);
   the chi-square bound of (D9) by Markov at $\frac14$; the Gamma tails of (D9) (upper tail by the Chernoff
   arithmetic of the proof of Lemma SC(b), display (LM), at $d=2\nu$; lower tail in one line).
9. Explicitness fixes: the line $\lVert\hat\mu-\mu\rVert^2\le[2v(2C_d+4)+4(C_P+\Lambda)]t\le C_Xt$ ($v\le2$) in §2.6;
   the two radius arithmetics ((G4$'$); Lemma 3.3(a)); "$\varkappa\ge1$ (R2), $K\ge1$ (R1)" said once; the
   conditional laws cited from `lem:B-score`(h); one sentence on the passage to contrast coordinates.
10. Transfer proposition (ii): inequality (K) is applied to the union of the failure set and
    $\{\Psi_i>K_{\varepsilon'}r_n\}$ (the old text lost data sets with no defined posterior when
    $K_{\varepsilon'}r_n\ge1$).
11. Citations in place of two in-house proofs: Hoeffding (1963), eq. (4.16) for the lemma and Theorem 2,
    eq. (2.6), for the inequality (both read in the paper by the citation desk, `CITATIONS.md`); DLMF 5.6.1 for
    the Gamma-function bounds (A4.2), whose display keeps $e^{-1/2}$ and $8$.
12. Remark unit: (SZ; $C_{\rm sz}$) for the Gaussian reference is proved from Theorem 1's size clause at
    $M=\max\{M_0^{\rm ref},M'/c_H^{\rm ref}\}$, with the printed $C_{\rm sz}$ kept; only $n_{\rm sz}(M')$ grows
    (HQ ruling D2). The old proof rested on a fixed-design size-tail lemma that was never ported (part 2, l.515).
    The counterexample keeps only its proof, as "Proof of Proposition `prop:B-R2`(b),(c)" under the label
    `A4:propCounter`; its law, hypotheses and statement live once, in Appendix B.
13. Notation: the vector in (F$_\lambda$) is $a$ (was $c$); in Part II the exponents are $\chi,\chi'$ as in the
    statement (were $\gamma,\eta$) and the Gaussian law is $\mathsf N_{n\times m}$; the remark proofs follow the
    numbering of the paper's remarks.

**Beyond that list (each found or confirmed by the independent checks; all recorded):**
14. (D6) is stated with a general floor $g$ (was the floor $N\varphi_0^2$). Same proof; its single use, in (U3),
    takes $g=N\varphi_0^2$ and is the old inequality. It matches the new (D5) and removes a forward reference.
15. (D7) loses its third claim ($1-\mathrm{PIP}_j\le\pi(S\not\supseteq J)$), which no step of Part I uses.
16. (S1) and (S2) now cite whole items (E0), (E1$'$), so they also carry (C) and the bound on $\bar\varepsilon$,
    which the old (S1), (S2) did not list. True and unused.
17. Cuts of commentary outside the tangent list of CP-A §3 (none carries a step): part 1 lines 43-48 (letter
    clashes; now one sentence), 301, 448-450, 560, 638-639 (second sentence).
18. (FG-0), (FG-H): the proofs use the names of the paper's definitions (`sections/03_assumptions.tex`); every
    range, variance and eigenvalue estimate is the same.
19. Lemma `A4:lemSZK` keeps its first claim only; its in-probability second claim and the "in probability"
    paragraph after the bridge are cut (no text of the paper claims them). `b1/COR2G.md` names $C_{\rm sz}$ and
    (SZ-P); the paper names neither. The paper's fourth-moment conclusions keep their direct proof.

**Not changed:** every named constant and numeric factor (§2.1, §3.1 of Part I; $C_p$, $c_g$, $c_t$, $C_t$,
$C_{\mathcal W}$, $c_{\mathcal W}$, $C_K$, $c_K$, $n_K$, $M_3$, $I_{\rm FJ}$, $C_p^{\rm FJ}$, $c_t^{\rm FJ}$ in Part II);
$\lambda_2$ and $\mathfrak q_n$; the two good events and their probabilities $9e^{-t}$, $12/n$; the displayed bounds
$5e^{-t}=5n^{-4c_HM}$ and $10e^{-t}$ of the proof of Part I(i) (the bridge uses them).
$C_*(5,2,26)=10+3(52+5+\log27+1)=184+3\log27=193.887\ldots$ is printed as one line in §3.1.

## 4. Removed, merged, inlined, moved (with where each was used)

| Item | Fate | Used by |
|---|---|---|
| Lemma `A4:cor3.4` | removed | nothing (§3.5 cites Lemma 3.3(b),(c) at $j_1=0$ directly) |
| Remark `A4:remSC` | items (1), (2) stated with Lemma SC; (3)-(5) removed | (1), (2): Lemmas 2.1, 3.1; (3)-(5): nothing |
| (U1) | removed; (D11) cited | Lemma 3.5 |
| Lemma `A4:lemHyp` | removed (it is `prop:B-R2`(a) of Appendix B) | the counterexample proof, now citing `prop:B-R2`(a) |
| (D7), third claim | removed | nothing |
| (D8), (D9) | moved to §2.8, §2.6 | §2.8; §2.6 |
| (D10) | consequence of (D5)(upper) | §2.4 Step 1, Lemma 3.2 |
| "Variant (a cross-check)" after (U3); the alternative form in (F$_\lambda$) (now THE form); "where the rate comes from", "where $C_{\rm sel}$ enters", "where the enlarged floor is needed", "where the assumptions enter"; provenance sentences | removed | nothing |
| Proof of Hoeffding's lemma and inequality | replaced by the citation (statement kept as `A4:lemHoef`) | Lemma Tail, (FJ) Step 4 |
| Proof of the Gamma bounds (A4.2) | replaced by the citation (display kept) | Lemmas Dens, Low |
| Old proof of `A4:lemSZ` (fixed-design size tail), "registered form", "second derivation", the $p=\bar m_n=2$ example, "(c) What is known", "Reading" | removed | nothing in the paper |
| Law and statement of the counterexample | removed (they are `prop:B-R2`) | `B_assumptions.tex` 508 |

Per-unit detail: Appendix B, part (3) of each unit's notes. Label table (every old `A4:` label → its unit, or
"removed"): `LEDGER_AFTER.md` §3.

## 5. Redirect list (for the Writing Dept and the other teams)

| Where | Now | Should become |
|---|---|---|
| `appendix/B_assumptions.tex` 508 | "see Proposition `\ref{A4:propCounter}`" | "the proof is in Appendix `\ref{A4:propCounter}`" (the label is now on the proof's heading) |
| `refs.bib` | no `DLMF` entry | add the entry drafted in `CITATIONS.md` (the units cite `\citet[eq.~5.6.1]{DLMF}`) |
| `appendix/B2_result_remarks.tex` 159, `B_assumptions.tex` 557 | "independent sign-valued candidates" | "independent uniform signs" (the proof, old and new, is for uniform signs; found by Astra) |
| `appendix/A1_thm1.tex` 454, `A3_thm3.tex` 894 | "Appendix A.5" for Corollary 3 material | stale: A.5 is this proof |
| new `c2g_s0.tex`, §0.2, one sentence | names §A.1's $\mathsf M_S$, $P_{X_S}$, $\mathrm{SS}_S$ | reword to T1's final symbols after its notation pass |
| new `c2g_s1.tex`, Lemma E3(ii) | "the events ... of Lemma `lem:B-des`" | correct once T1 merges `prop:B-conc` into `lem:B-des`; until then the events are defined in `sec:B-cited` |
| Outside labels the units cite | `app:prelim`; `lem:B-post`(a),(b),(d); `lem:B-score`(a),(b),(d),(h); `lem:B-scale`(a)-(d),(f); `lem:B-hell`(a); `lem:B-des`(i)-(v); `lem:B-aux-det`(b),(c); `-prior`(a); `-tail`(b),(c); `-ridge`(a),(b); `-chi`(a); `thm:dist`, `thm:select`; `prop:B-R2`; `sec:set-post` | the list T1 keeps as aliases (sent to the manager and to the T1 orchestrator); full table with lines: `LEDGER_AFTER.md` §4 |
| No longer cited | `lem:B-floor`; `lem:B-des`(P$^+$) at $q_n(1)$; "Step 1" of Theorem 1's proof; `lem:B-aux-tail`(a) | — |

## 6. Checks and reviews

@@REVIEWS@@

## 7. Lean handoff

`LEAN_HANDOFF.md` (sent to the Lean Dept on 2026-12-08 at 23:10 CST; an early skeleton went at 22:55). It gives the
target statements with all quantifiers; each assumption as a Lean hypothesis and what exists already in
`Lean/SmcBvs/Assumptions`; the proof skeleton as a dependency graph in formalisation order (one row per node, with
kind and size); the reuse map against the Lean tree with declaration names (posterior representation and
deterministic layer; Theorem 2's Part C against §3.3-§3.4; Theorem 1 as a black box for Part II; Mathlib for
Part II), including the in-house proofs of (A4.2) and of Hoeffding, which are the ones to formalise; all constants
and both threshold lists as "condition → used at"; the constants script; a staging by cost; and the orchestrator's
answers to its eleven open points (§8). Labels are unchanged, so its line references to the frozen files and the
labels of the new units both apply. Points for the Lean Dept that came after the note: Theorem 1's constants enter
Cor 2G as symbols only (HQ's ruling on Theorem 1's numerical baseline does not touch it); Theorem 2's Part C
lemmas stay as signed in the paper (on Theorem 2's good event; two of them are inlined by T2), so reuse of the
`ThmS/FD` declarations for Cor 2G's (U2), (U3), (3.1), Lemma 3.5 is by copy or generalisation on the Lean side
(correction sent to the Lean Dept at 23:35 CST).
**Assessment passed to the manager for HQ at 23:10 CST:** statements, the deterministic layer and the assembly on
abstract events are realistic in one night; the non-Gaussian probability core (Lemmas B, E3, SC, the two
fractional-moment steps) and Part II's measure theory (kernel, densities, Fourier) look multi-day.

## 8. Open items and what was not done

- The two optional merges of CP-A (M1 in HQ's conservative form; the single error sequence in §3) were not done.
- The citation of Theorem 2's Part C lemmas in §3.4: rejected by HQ, confirmed by the manager at 23:35 CST. §3.4
  stays in place. The shared-core idea (P2-A of CP-A §9, about −45 lines here from §3.4 alone) is with the owner
  as an option.
- Priority 2 (new routes): nothing scouted; the options are listed in `CP_A.md` §9. For the owner: `A4:lemSZ` and
  `A4:lemSZK` might merge if Theorem 1's size clause transfers under (K) (HQ's note).
- LATER list (other results; not acted on): `A6_thm4.tex` 460-468 re-proves Hoeffding's lemma (cite (4.16));
  `prop:B-conc`(a),(c) are the fixed-deviation case of Lemma E3; `B_assumptions.tex` 464-470 and 511-514 say the
  same thing twice; the stale "Appendix A.5" pointers above.
- Line lengths in the tex sources exceed 120 characters in places (cosmetic; the Writing Dept re-wraps on
  integration).
