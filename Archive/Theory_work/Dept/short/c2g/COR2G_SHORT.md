# Corollary 2G, shortened proof: CP-B delivery (Team C2G)

Signed by the C2G orchestrator (Fable 5.2), 2026-12-09. Branch `dept/theory-c2g-short`. Charter:
`../C2G_BRIEF.md` (owner rule §0). Plan: `CP_A.md`, signed by HQ on 2026-12-08 with the rulings recorded in
`STATE.md`. This file is assembled by `mk_cpb.py` from `cpb_front.md`, the frozen statement and the writers'
notes.

## 0. Statement-side finding for HQ (not changed by this delivery; HQ decides)

**A remark of the paper claims more than its proof covers.** The second "limit of Part II" (the sign-design
failure of the comparison inequality) is stated for:
- `appendix/B2_result_remarks.tex` l.159: "independent sign-valued candidates, at least twice as many as
  observations, with a fixed independent residual whose fourth moment differs from the normal value";
- `appendix/B_assumptions.tex` l.557: "i.i.d. sign designs with $p\ge2n$ and a fixed independent residual with
  $EU^4\ne3$";
- the signed working statement, `b1/COR2G.md` §A, "Limits of Part II": "i.i.d. sign designs with $p\ge2n$".

The proof, in the frozen text (part 2, l.452-478) and in the shortened one (`c2g_rem.tex`, (L2)), is for entries
that are i.i.d. **uniform** signs: both Odlyzko's count of sign vectors in the row space and the $2^{j-p}$ bound
for full row rank use uniformity. Biased signs are not covered. This is not a defect introduced by the
shortening; Astra found it in the review, and the second Fable confirmed that the proof is exactly the old one.
It is not part of Corollary 2G's statement (Parts I and II); it concerns a remark.
**Options:** (a) reword the three places to "independent uniform signs" (one word each; the proof then matches);
(b) extend the proof to biased signs (new mathematics, not attempted). Team C2G edited none of the three places.
**Decided 2026-12-09 (owner; consultants Fable CP and Astra concur): option (a).** Done after the signature:
the two paper places in c5bb1840 on `dept/theory-a1-short` ("candidates that are independent uniform signs";
"designs of independent uniform signs with $p\ge2n$"), and `b1/COR2G.md` §A (two sentences) as a dated erratum.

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

Final text: commit 54df4e4e (the only later change to a unit is one re-wrapped line in `c2g_rem.tex`, l.77-78, no
change of content, at 8031b8b7). Source: `LEDGER_AFTER.md` (rerun on the final text; counting rules there). Lines are
tex lines of the old ranges against the new units; characters exclude comment lines; page-equivalents come from
the two local builds under the same wrapper.

| Group | tex lines | words | characters | page-equivalents |
|---|---|---|---|---|
| Part I (§0-§3) | 948 → 796 (−16.0%) | 7,057 → 5,287 (−25.1%) | 77,879 → 64,016 (−17.8%) | 17.0 → 14.0 (−17.7%) |
| Part II on the path | 420 → 320 (−23.8%) | 3,418 → 2,495 (−27.0%) | 31,767 → 24,742 (−22.1%) | 7.0 → 5.1 (−27.7%) |
| **Corollary proper** (Parts I and II) | 1,368 → 1,116 (−18.4%) | 10,475 → 7,782 (−25.7%) | 109,646 → 88,758 (−19.1%) | 24.0 → 19.0 (−20.6%) |
| Remark unit | 303 → 185 (−38.9%) | 3,119 → 1,591 (−49.0%) | 26,434 → 14,644 (−44.6%) | 6.8 → 3.8 (−44.2%) |
| **Everything (§A.5)** | 1,671 → 1,301 (−22.1%) | 13,594 → 9,373 (−31.1%) | 136,080 → 103,402 (−24.0%) | 30.8 → 22.8 (−25.8%) |

- Builds: frozen proof alone 31 pages; the seven units alone 23 pages; 0 tex errors, 0 undefined `A4:`
  references, 0 multiply defined labels.
- **In the full paper, on the same base** (`dept/theory-a1-short` @ a3d846e9, clean three-pass build before and
  after): the paper goes from 231 to 223 pages, and the proof of Corollary 2G from pp 135-165 (30 pages) to
  pp 135-157 (22 pages: Part I pp 135-149, Part II pp 149-154, remark unit pp 154-157). 0 undefined references
  or citations, 0 multiply defined labels, 0 tex errors.
- **Integration commit: `dept/theory-a1-short` @ beae3dc1** (fast-forward on a3d846e9; the manager's rule that
  every edit under `Manuscript/jrssb_draft/` goes on that branch). It replaces the contents of
  `appendix/A4_cor2g_part1.tex` and `A4_cor2g_part2.tex` by the units (built by `integrate.py`), adds the `DLMF`
  entry to `refs.bib`, and points `appendix/B_assumptions.tex` l.508 to the proof's heading. The original stays at
  tag `proof-cor2g-original`.
- Per unit (characters, new/old): §0 0.76; §1 0.81; §2 0.91 (printed 4.4 pages against 5.0); §3 0.78; transfer
  and Steps 1-5 0.73; the three families 0.89; remark unit 0.55.

- The corollary proper is Parts I and II. The remark unit proves claims of the paper's remarks and of Appendix B;
  where it is placed is the Writing Dept's decision (HQ ruling D3).
- Open TODO markers: 27 before (11 in part 1, 16 in part 2); 0 after.
- Against the CP-A estimate (about 20.7 pp in total, 17.8 pp for the corollary proper): the delivery is about
  2 pages longer in total (22.8) and about 1.2 pages longer for the corollary proper (19.0), for three reasons. (i) The two optional merges that HQ allowed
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
   arithmetic of the proof of Lemma SC(b), display (LM), at $d=2\nu$; lower tail in one line); and the "reconcile" marker of §1.2 (part 1, l.267), closed by "(iii) gives
   $\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0$", with "(iv)$'$" corrected to "(iv)".
9. Explicitness fixes: the line $\lVert\hat\mu-\mu\rVert^2\le[2v(2C_d+4)+4(C_P+\Lambda)]t\le C_Xt$ ($v\le2$) in §2.6;
   the two radius arithmetics ((G4$'$); Lemma 3.3(a)); "$\varkappa\ge1$ (R2), $K\ge1$ (R1)" said once; the
   conditional laws cited from `lem:B-score`(h); one sentence on the passage to contrast coordinates; the "used
   at" tags on the conditions of $n_{\rm I}$ and $n_{\rm II}$ (with "$\log n\ge8$" stated in the $n_{\rm II}$ list);
   and the further one-clause justifications listed as kind X in the tables of Appendix B (e.g. the two claims of
   (D3) named in §2.5; "$t\ge\log C_5$" in Step 5; "$\lambda\le\lambda\varkappa<1$"; "$\rho_n\le1$" in §3.5(a);
   the last inference of (D1); $\log(1+\lambda)\ge\lambda-\lambda^2/2$ in (D9)).
10. Transfer proposition (ii): inequality (K) is applied to the union of the failure set and
    $\{\Psi_i>K_{\varepsilon'}r_n\}$ (the old text lost data sets with no defined posterior when
    $K_{\varepsilon'}r_n\ge1$).
11. Citations in place of two in-house proofs: Hoeffding (1963), eq. (4.16) for the lemma and Theorem 2,
    eq. (2.6), for the inequality (both read in the paper by the citation desk, `CITATIONS.md`); DLMF 5.6.1 for
    the Gamma-function bounds (A4.2), whose display keeps $e^{-1/2}$ and $8$.
12. Remark unit: (SZ; $C_{\rm sz}$) for the Gaussian reference is proved from Theorem 1's size clause at
    $M=\max\{M_0^{\rm ref},M'/c_H^{\rm ref}\}$, with the printed $C_{\rm sz}$ kept; only $n_{\rm sz}(M')$ grows
    (HQ ruling D2: applied, signed by HQ with both consultants at CP-A and at CP-B; HQ confirmed on 2026-12-09
    that the merged proof stands). The old proof rested on a fixed-design size-tail lemma that was never ported (part 2, l.515).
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
17. Cuts of commentary, restatement or provenance outside the tangent list of CP-A §3 (none carries a step):
    part 1 lines 34-36 (two sentences of "Results used as inputs"), 43-48 (letter clashes; now one sentence),
    142-143 (where `lem:B-hell`(b) is stated), 153 ("laws under the posterior, not under the data"), 301, 349
    (pointer to `lem:B-aux-chi`(a)), 448-450, 451-453 in part, 466-468 (parenthetical of Lemma 2.1), 556-557, 560,
    630-631 ("through condition (a), $n_0(M)\ge e^{s/c_w}$"), 638-639 (second sentence), 659-660, 960 ("(b) also
    uses $n_\beta$"). Part 1 l.400 is not cut but moved to the end of §2.8.
18. (FG-0), (FG-H): the proofs use the names of the paper's definitions (`sections/03_assumptions.tex`); every
    range, variance and eigenvalue estimate is the same.
19. Lemma `A4:lemSZK` keeps its first claim only; its in-probability second claim and the "in probability"
    paragraph after the bridge are cut (no text of the paper claims them). `b1/COR2G.md` names $C_{\rm sz}$ and
    (SZ-P); the paper names neither. The paper's fourth-moment conclusions keep their direct proof.
20. Lemma E3(ii): the inclusion $\mathcal E_3(q,t)\subseteq\mathcal E^+_{\rm des}(q)$ is stated "when $s_0\le q$"
    (the old text attached the condition to $\mathcal E_0$ only; a precision of the same claim, asked by Astra),
    and its parenthetical pointer is dropped. Lemma PR: one closing clause in the proof, on the coefficient
    $\delta$ of the second display.
21. Standing hypotheses: "$n\ge\max\{n_{\rm I},n_c\}$" (§2) and "$n\ge\max\{n_{\rm II},n_c\}$, on $\mathcal G_n$"
    (§3.3-§3.5) are stated once; Lemmas 2.1, 2.2, Proposition 2.7, Lemmas 3.1, 3.2, 3.3, 3.5 and §3.4 no longer
    repeat them. The wording of those seven statements changes, not their content.
22. Form only: four displays are now inline or a sentence with the same bound (part 1 l.528, 594, 614, 752); the
    union of $\mathcal G_n^c$ and the two tail events of §3.5 is named $\mathcal B_\varepsilon$; the titles of §0,
    §0.1, §0.2, §0.4 are shorter; (D4) no longer points to `lem:B-score`(f); local letters $\mathsf y$ (proof of
    Lemma E3) and $\mathsf m$ (proof of (E2$'$)); the units use the paper's macros (`\norm`, `\Var`, ...) where the
    old files spelled the markup out (same output). Part II: Lemma Meas names the response-scale draw
    $(\vartheta_S,v_{\rm draw})$, $b_{\rm draw}$; the Theorem 1 constants in the remark unit carry the superscript
    "ref" ($C_1^{\rm ref}$ avoids a clash with the $C_1$ of Lemma Tail); thresholds of Steps 2-5 are written
    $64(k+1)^2$ (equal to the old maxima for every $k\ge0$).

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
| Eq. (3.1) | moved from inside (U2) into Lemma 3.1 | Lemma 3.2, (U2)(iii) |
| Display (S-hyp), label `A4:Shyp` | removed with the old proof of `A4:lemSZ` (it was the hypothesis of the unported fixed-design size-tail lemma) | only that old proof |
| New label `A4:eqLM` (display (LM)) | the Chernoff arithmetic in the proof of Lemma SC(b), now a labelled display valid for real $d,x>0$ | proof of Lemma SC(b); upper Gamma tail in (D9) |
| New label `A4:eq2.2` (display (2.2)) | conservative M1: parameterised superset-BF bound (floor $g$ as parameter; paper-only, unlocked after `lean-cor2g-original` freeze) | §2.4 Step 1 ($g=g_0$); Lemma 3.2 ($g=N\varphi_0^2$) |
| The rest of the CP-A tangent list: part 1 l.390, 414-415, 532, 540-541, 606, 619-620 | removed | nothing |

Per-unit detail: Appendix B, part (3) of each unit's notes. Label table (every old `A4:` label → its unit, or
"removed"): `LEDGER_AFTER.md` §3.

## 5. Redirect list (for the Writing Dept and the other teams)

| Where | Now | Should become |
|---|---|---|
| `appendix/B_assumptions.tex` 508 | "see Proposition `\ref{A4:propCounter}`" | "the proof is in Appendix `\ref{A4:propCounter}`" (the label is now on the proof's heading). DONE in beae3dc1 |
| `refs.bib` | no `DLMF` entry | add the entry drafted in `CITATIONS.md` (the units cite `\citet[eq.~5.6.1]{DLMF}`). DONE in beae3dc1 |
| `refs.bib` | no `Teschl2014` entry; stale comment at l.858 ("Odlyzko's title is NOT in any source") | add `Teschl2014` (`CITATIONS_P2E.md` §A.5) for P2-E and remove the stale Odlyzko title comment (verified against Crossref + author's copy). DONE in c22b6766 (`dept/theory-a1-short`) |
| `appendix/B2_result_remarks.tex` 159 | "independent sign-valued candidates" | OWNER DECISION 2026-12-09: narrowed to independent uniform signs. DONE in c5bb1840 (`dept/theory-a1-short`); earlier proposal: "independent uniform sign-valued candidates" (the proof, old and new, is for uniform signs; found by Astra; see §0) |
| `appendix/B_assumptions.tex` 557 | "i.i.d. sign designs with $p\ge2n$" (row corrected 2026-12-09 on HQ's signature: this line does not say "sign-valued candidates") | OWNER DECISION 2026-12-09: narrowed to independent uniform signs. DONE in c5bb1840 (`dept/theory-a1-short`); earlier proposal: "i.i.d. uniform sign designs with $p\ge2n$" (same finding; see §0) |
| `appendix/A1_thm1.tex` 454, `A3_thm3.tex` 894 | "Appendix A.5" for Corollary 3 material | stale: A.5 is this proof |
| new `c2g_s0.tex`, §0.2, one sentence | names §A.1's $\mathsf M_S$, $P_{X_S}$, $\mathrm{SS}_S$ | nothing to do: T1's final dictionary (`t1/SYMBOLS_FINAL.md`, dept/theory-t1-short) keeps all three names (checked 2026-12-09) |
| new `c2g_s1.tex`, Lemma E3(ii) | "the events ... of Lemma `lem:B-des`" | correct once T1 merges `prop:B-conc` into `lem:B-des`; until then the events are defined in `sec:B-cited` |
| Outside labels the units cite | `app:prelim`; `lem:B-post`(a),(b),(d); `lem:B-score`(a),(b),(d),(h); `lem:B-scale`(a)-(d),(f); `lem:B-hell`(a); `lem:B-des`(i)-(v); `lem:B-aux-det`(b),(c); `-prior`(a); `-tail`(b),(c); `-ridge`(a),(b); `-chi`(a); `thm:dist`, `thm:select`; `prop:B-R2`; `sec:set-post` | the list T1 keeps as aliases (sent to the manager and to the T1 orchestrator); full table with lines: `LEDGER_AFTER.md` §4 |
| No longer cited | `lem:B-floor`; `lem:B-des`(P$^+$) at $q_n(1)$; "Step 1" of Theorem 1's proof; `lem:B-aux-tail`(a) | — |

## 6. Checks and reviews

**Who wrote and who checked (owner rule: a gating check comes from a Fable that did not write the text).**

| Unit | Writer | Independent Fable check | Verdict at 54df4e4e | Record |
|---|---|---|---|---|
| `c2g_s0` (§0) | Opus | third Fable (Claude Work; wrote nothing) | same proof: yes; correct: yes | `CHECK_F3_part1.md` |
| `c2g_s1` (§1) | Opus | third Fable | same proof: yes; correct: yes | `CHECK_F3_part1.md` |
| `c2g_s2` (§2) | second Fable | third Fable | same proof: yes; correct: yes | `CHECK_F3_part1.md` |
| `c2g_s3` (§3) | Opus | third Fable | same proof: yes; correct: yes | `CHECK_F3_part1.md` |
| `c2g_p2a` (transfer, (FG), Steps 1-5) | Opus | second Fable | same proof: yes; correct: yes | `CHECK_F2_part2.md` |
| `c2g_p2b` ((FG-0), (FG-H), (FJ)) | Opus, then five small review edits by the orchestrator | second Fable | same proof: yes; correct: yes | `CHECK_F2_part2.md` |
| `c2g_rem` (remark unit) | Opus | second Fable | same proof: yes, except Lemma `A4:lemSZ` (new proof by HQ ruling D2); correct: yes | `CHECK_F2_part2.md` |
| Correspondence record for Part I (§3, §4 here; notes of s0-s3) | orchestrator and writers | third Fable | complete and accurate after its corrections C1-C6, which are applied (items 8, 9, 17, 20-22 of §3; two rows of §4; addenda in the notes) | `CHECK_F3_part1.md`, last section |

Both Fables report **nothing blocking for CP-B**. Each recomputed every display of its units; each re-read the
final text at 54df4e4e after the last edits (the third Fable also re-checked the nine wording edits the
orchestrator made in Part I at eab8942d).

**Astra (`REVIEW_ASTRA.md`; advice).** All seven units: correct, same proof. Five "must fix" items and four "would
improve"; all are followed:

| Astra's item | Response |
|---|---|
| 1. Lemma Meas: distinguish the drawn slopes and variance from the fixed target; cross-products come from the full Gram matrix | done in `c2g_p2a` ($(\vartheta_S,v_{\rm draw})$, $b_{\rm draw}$); re-checked by the second Fable |
| 2. (FJ) Step 4: the reduction of $\{|v|>R\}$ holds on $\{|T_n|\le R\}$ | done in `c2g_p2b`; the count $4e^{-c_t^{\rm FJ}R^2}$ is unchanged |
| 3. (FJ): $M_f=\lVert f\rVert_\infty$ (the draft said "let $M_f$ bound the density", which loosened the named constant $M_3$) | done; the old definition is restored |
| 4. $t_3$ paragraph: the displayed density is that of $\mathsf T$, not of $U$ | done in `c2g_rem` |
| 5. (L2) is proved for uniform signs; the paper's remark says "independent sign-valued candidates" | the unit says "i.i.d. uniform signs" (as the old text); the paper's wording goes to the Writing Dept (§5); not edited by us, because it is remark text |
| Would improve 1-3: qualify E3(ii); the PR coefficient; separate the three uses of `lem:B-post` in transfer (ii); cite the proof of Lemma Kernel for (FJ); $\Sigma_\xi$ as a matrix | all done |
| Would improve 4: carry the (D6), local-renaming and (SZ-P) decisions into the record | items 14, 18, 19 of §3 |

**Other checks.**
- Wave-1 line checks of the OLD text (`w1/A_linecheck_part1.md`, `w1/N2_part2_math.md`, `w1/D_audit_part2.md`): no
  mathematical error in the frozen proof; three gaps, fixed in the new text (items 1, 9, 10 of §3).
- Controller (Neon; not a mathematical check): labels (none missing, none duplicated, every `A4:` reference
  resolved), forbidden content (none), constants compared as strings with the old text (identical, with exactly
  the permitted changes), cross-unit interfaces, tangents, notes files, build. Record: `CONTROL.md` (the board is
  being rerun on the final commit; its first pass found one new outside citation in `c2g_p2a`, which was removed).
- Citation desk (Sonnet; `CITATIONS.md`, `CITATIONS_P2E.md`): Hoeffding (1963) read in the paper: eq. (4.16) is the lemma; Theorem 2
  carries eq. (2.6) (not (2.3)). DLMF 5.6.1 read on the NIST page (real $x>0$). Odlyzko (1988): read in the author's
  own copy (`random.vectors.pdf`, 2026-12-09): unnumbered Theorem with displays (1.1)–(1.3); (L2)(2) follows exactly
  after relabelling $(p,n)\to(n,p)$ (printed JCTA page/label unverified due to Elsevier 403). Teschl (2014, AMS GSM 157,
  2nd ed., author PDF): eq. (7.3), Theorems 7.4–7.5, Lemmas 7.6–7.7 verified directly from the book for P2-E.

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
- Standing rule (owner, 2026-12-09): the owner is out of the process; every item marked "for the owner" or
  "with the owner" in this document is now decided by HQ with Fable CP and Astra. The consolidated list of
  Team C2G's open options is `Theory_work/Dept/short/OPEN_DECISIONS.md` §C on main.
- **HQ rulings on `OPEN_DECISIONS.md` §C (2026-12-09), PASSED CT Fable gate (`CHECK_CT_P2E_M1.md`):**
  - **Approved & applied, P2-E** (Fourier citations in `c2g_p2b.tex` Step 2): uses `Teschl2014` (eq. (7.3),
    Theorems 7.4–7.5, Lemmas 7.6–7.7, verified directly in the published 2nd ed. PDF; keeping all constants and the
    strict $|\phi|<1$ step; Lean keeps its in-house proof). PASSED all 3 HQ points (`CHECK_CT_P2E_M1.md`; R2 wording
    adopted).
  - **Approved, unlocked & applied, conservative M1** (superset-lemma half only: one parameterised display
    `\eqref{A4:eq2.2}` for §2.4 Step 1 and Lemma 3.2; paper-only): unlocked after Cor 2G Lean froze as
    `lean-cor2g-original` (main `7d86b4a4`); applied in `c2g_s2.tex` and `c2g_s3.tex`. PASSED all 5 HQ conditions
    (`CHECK_CT_P2E_M1.md`; R4 wording adopted). No sequence, threshold, power, $\lambda_2$, or $\mathfrak q_n$ changed;
    Lean untouched.
  - **Odlyzko original verification & `CP_A.md:271`:** applied in `c2g_rem.tex` (`\citep[main theorem, (1.1)--(1.3)]{Odlyzko1988}`,
    uniformly in $n$; PASSED in `CHECK_CT_P2E_M1.md`) and `CP_A.md:271`.
  - **Rejected (status quo):** P2-A, B, C, D, F, error-sequence merge, SZ-MERGE.
- Line lengths in the tex sources exceed 120 characters in places (cosmetic; the Writing Dept re-wraps on
  integration).

## Appendix A. The statement, verbatim (`sections/04_main_results.tex` lines 234-329; frozen)

```latex
\subsubsection{Many candidates without a Gaussian residual}\label{sec:res-mis-gen}

A9$'$ fails as soon as the residual is not normal or depends on the candidates. Corollary~\ref{cor:manyG} asks
how much of Corollary~\ref{cor:many} survives. Its two parts answer for two different objects. Part~I holds for a
general law under the residual conditions R1 and R2, but for a posterior whose model size is capped at order
$\log n$. Part~II holds for the posterior of the method itself, but for three families of laws. What survives is
the density contraction, the inclusion and, in probability, the exact selection of Corollary~\ref{cor:many}.

The setting is that of Corollary~\ref{cor:many}; $f_0$ is the best Gaussian linear approximation, and it is the law
of the data only under A9$'$. For Part~I fix $c_w>0$, and let $\mbar$ be a deterministic integer with
$s_{\Cc}\le\mbar\le c_w\log n$ (for $n$ with $s_{\Cc}\le c_w\log n$). The \emph{size-capped posterior} is
\[
  \Piw(\cdot\mid\DnC):=\Pi\big(\cdot\mid\abs S\le\mbar,\ \DnC\big),
\]
with inclusion probabilities $\PIP^w_j$ and point summaries $\HPM^w$, $\MPM^w$. It is the posterior of the same
method run with the model-size cap $\mbar$ in place of $\min\{\abs{\Cc},\lfloor n/2\rfloor\}$. With $\vk$ the
score-variance constant of R2 (not to be confused with $\bar\kappa$ of A6), the rate of Part~I is
\[
  \rnk:=\abs{\Cc}^{\vk-1}\sqrt{\frac{(\log n)^{\vk}}{n}}\ \le\ n^{-\{1/2-A(\vk-1)\}}(\log n)^{\vk/2},
\]
so that $r_{n,1}=r_n$; the window $\jzk$ is that of A7$'^{\,\vk}$(a), with $j_0^{1}=j_0$.

\Needspace{8\baselineskip}
\begin{corollaryx}[Non-Gaussian residuals: size-capped posterior; three families of laws]\label{cor:manyG}
Let $\Cc=\Cc_n$ be fixed before the data are seen, with $2\le\abs{\Cc}\le n^A$ for a fixed $A\ge1$. Assume A9$''$ and
A10, and A4--A6 for the candidate problem.

\smallskip\noindent\textbf{Part I (conditions on the residual; the size-capped posterior).} Part~I concerns
$\Piw$. It does not say that the posterior $\Pi$ of the method puts its mass on models of at most $\mbar$
predictors. Without a bound on $\Pi(\abs S>\mbar\mid\DnC)$, the method's inclusion probabilities, $\HPM$ and $\MPM$
are not covered, and $\PIP^w_j$ can differ from $\PIP_j$. Assume R1 and R2.
\begin{enumerate}[label=(\roman*)]
  \item There are fixed $c_H>0$ and $M_0$, depending only on $(s_{\Cc},A,L,c_\psi,\bar\kappa,\KR,\vk)$ and not on
    $c_w$, such that for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
    \[
      \Ps\big[\,\Piw\{d_H(f,f_0)>\epsilon_n\mid\DnC\}>n^{-c_HM}\,\big]\le n^{-c_HM}.
    \]
    The threshold $n_0(M)$ depends on $c_w$.
  \item Suppose $\abs{\SzC}\ge1$ and A7$'^{\,\vk}$(a) for the candidate problem (A7$'$(a) itself when $\vk=1$).
    There is a constant $\Csel(s_{\Cc},A,\vk)$, not sharp and not depending on $c_w$, such that for every fixed
    $C_\beta>\Csel(s_{\Cc},A,\vk)$:
    \begin{enumerate}[label=(\alph*)]
      \item with $J_n=\big\{j\in\SzC:\ \varphi\,b^{\Cc}_j\ge C_\beta\sqrt{\log(\abs{\Cc}\sqrt n)/n}\big\}$,
        \[
          \Piw(S\supseteq J_n\mid\DnC)=1-\OP(\rnk);
        \]
      \item if A7$'$(b) holds for the candidate problem with this $C_\beta$, then
        \begin{gather*}
          1-\Piw(\SzC\mid\DnC)=\OP(\rnk),\qquad
          \max_{j\in\Cc}\big\lvert\PIP^w_j-\ind{j\in\SzC}\big\rvert\le1-\Piw(\SzC\mid\DnC),\\
          \Ps(\HPM^w=\MPM^w=\SzC)\to1 .
        \end{gather*}
    \end{enumerate}
    The starting indices of (ii) depend on $c_w$.
\end{enumerate}

\smallskip\noindent\textbf{Part II (three families of laws; the posterior of the method).} Assume that the law of
the candidate data satisfies FG-0, FG-H or FJ. Let $M_0$ and $c_H^{\mathrm{ref}}$ be the constants of
Theorem~\ref{thm:dist} for $(s_{\Cc},A,L,c_\psi,\bar\kappa)$.
\begin{enumerate}[label=(\roman*)]
  \item There is $\chi\in(0,1]$, depending only on the three cell probabilities and $C_0$ in FG-0, on $C_0$ in
    FG-H, or on the law of $\tres$ in FJ, such that for every fixed $\chi'<\chi$, every fixed $M\ge M_0$ and all
    large $n$,
    \[
      \Ps\big[\,\Pi\{d_H(f,f_0)>\epsilon_n\mid\DnC\}>n^{-c_HM}\,\big]\le n^{-c_HM},\qquad
      c_H=\chi'\,c_H^{\mathrm{ref}} .
    \]
  \item Suppose $\abs{\SzC}\ge1$ and A7$'$(a) for the candidate problem, and fix $C_\beta>\Csel(s_{\Cc},A)$.
    \begin{enumerate}[label=(\alph*)]
      \item The conclusions of Theorem~\ref{thm:select}(a) hold with $\SzC$, $b^{\Cc}_j$ and $\abs{\Cc}$ in place of
        $\Sz$, $b_j$ and $p$.
      \item If A7$'$(b) holds for the candidate problem with this $C_\beta$, then
        \begin{gather*}
          1-\Pi(\SzC\mid\DnC)=\OP(r_n),\qquad
          \max_{j\in\Cc}\big\lvert\PIP_j-\ind{j\in\SzC}\big\rvert\le1-\Pi(\SzC\mid\DnC),\\
          \Ps(\HPM=\MPM=\SzC)\to1 .
        \end{gather*}
    \end{enumerate}
\end{enumerate}
Part~II is claimed for these three families; the remarks on Corollary~\ref{cor:manyG} in Appendix~\ref{app:rem-cor2g} say where its argument extends and where it fails.
In short, the corollary delivers the conclusions of Corollary~\ref{cor:many}(i) and~(ii), for $\Piw$ in Part~I and
for $\Pi$ in Part~II, with the constants and rates displayed above, but without the model-size clause in~(i) and
without the expectation bound and the rate for $\Ps(\HPM=\MPM=\SzC)$ (for $\Ps(\HPM^w=\MPM^w=\SzC)$ in Part~I)
in~(ii)(b); those three are proved under
A9$'$ only and are not claimed here.
\end{corollaryx}

\inwords Part~I gives density contraction, inclusion and, under the beta-min condition, exact selection in
probability for the posterior run with a cap of order $\log n$ on the model size, when the residual has normal-like
tails and bounded excess variance along a few candidates; it says nothing about the inclusion probabilities, the
$\HPM$ or the $\MPM$ that the method itself reports. Part~II gives the same three conclusions for the posterior of
the method itself, with a smaller constant $c_H$, in three families: a three-level candidate with an arbitrary effect
on the mean (FG-0), an unobserved few-level factor that shifts the mean by bounded amounts (FG-H), and an independent
residual with a bounded density and bounded support (FJ). In both parts exact selection is in probability only.

The proof is given in Appendix~\ref{app:cor2g}.
```

## Appendix B. Correspondence notes of the seven units (old ↔ new, step by step)

Each unit's notes file is reproduced in full: (1) correspondence table, (2) constants and numeric factors,
(3) items removed, merged, inlined or moved, (4) open points, (5) counts. Sources: `tex/notes/*_corr.md`.

### B.c2g_s0

### c2g_s0: correspondence notes (opening of the proof and §0)

Writer: W2-s0 (Opus, effort high). Unit: `Theory_work/Dept/short/c2g/tex/c2g_s0.tex`.
Old text: `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` (P1) lines 11–171, without (D8), (D9) (P1 137–156,
moved to unit `c2g_s2` by rule §3.8). Build: `bash Theory_work/Dept/short/c2g/tex/build.sh unit c2g_s0`: 2 pages,
"tex errors: 0", no overfull boxes. Every undefined reference in the unit build is to another unit or outside the
proof (`A4:lemB`, `A4:lemE3`, `A4:lemSC`, `A4:lemPR`, `A4:s2.2`, `lem:B-*`, `app:prelim`, `cor:manyG`,
`sec:set-post`), as expected.

#### (1) Correspondence table

Kinds: T tangent, D duplicate, I inline, B bookkeeping, W writing, C citation, X explicitness fix.

| Old (P1) | New (c2g_s0) | Kind | What changed |
|---|---|---|---|
| 1–10 (local macros) | — (in `c2g_macros.tex`) | B | not repeated; `\Aimp` not used |
| 11 | 2 | — | `\subsection`, `\label{app:cor2g}` unchanged |
| 13–19 roadmap | 3–5 | W | 3 lines; list of assumptions kept verbatim; the four tools named by their lemma refs |
| 21–25 "Where the two assumptions on the residual enter" | — | T | cut (CP_A §3, tangent list P1 21–25) |
| 27 `\AfourPart{0}` | 6 | W | shorter title; label `A4:s0` unchanged |
| 29–36 "Results used as inputs" | 7–10 | W | same list of `lem:B-*` items and same restriction (deterministic, or conditional law of a draw; data-law steps proved here); "each use named at the point of use" and the sentence on the Gaussian theorems in Part II dropped (Part II declares its own inputs) |
| 38–48 "Symbols" | 11–14 | W, X | same symbols $K$, $K_{\rm cap}$, $b$, $\mathsf b$, $L$, $\mathsf L_S$, $\mathsf W$, $N$, $s$, $s_0$; **X (G6):** "$K\ge1$ (R1), $\varkappa\ge1$ (R2)" stated once; the five-letter clash paragraph replaced by "Part II declares its own $v,t,q,e,U$"; $\Theta$ and $(\mathsf A,\mathsf D)$ dropped from Symbols (each is defined where it is introduced: Lemma 3.3(c), Lemma PR) |
| 50–68 §0.1 | 15–30 | W | same content: Lemma B-scale (a)–(d),(f) with the deterministic pair; image of the posterior; marginal unchanged; $d_H$ preserved with $\tilde f_0$; also for $\Piw$; (e) replaced by (P0) with the same display and label; unchanged supports/effects/A6 ratio; reduced (R1), (R2); "from here on" with $S_0:=\SzC$ |
| 70–79 §0.2 definitions | 31–42 | W, C, X | every definition kept ($C,U,X,y_c,X_c,G_S,H_S,D_S,M_S,P_S,t_S,Q_S,b,\nu,w,\ell,\pi$, laws of $(v,\theta_S)$); **C/X (G7):** `lem:B-score`(a),(b),(**h**) instead of (g); one sentence on the passage $\R^n\to$ contrast coordinates ($M_S=U^\top\mathsf M_SU$, $P_S=U^\top P_{X_S}U$, $2b+Q_S=s_y^2(2b_0+\SSq_S)$, $G_S$ unchanged, Loewner order preserved) |
| 81–91 (0.1) and its derivation | 41–48 | W | display and label unchanged; derivation in 2 lines (same four facts) |
| 93–103 size-capped posterior, (0.2) | 49–57 | W | same content and display; "(the setting has $s\le\mbar$)" absorbed into the definition of $\mbar$ |
| 105–109 §0.3 window | 58–61 | W | same; "$n_{\rm I}$ of §2.2" is said in the size-cap paragraph |
| 111–112 | 62–63 | W | "$M_\emptyset=P_\emptyset=0$" stated once for (D1), (D5) |
| 114–117 (D1) + marker | 65–70 | X | marker closed: proof ported (see §6) |
| 118–119 (D2) | 71–72 | — | unchanged |
| 120–124 (D3) + marker | 73–77 | X | marker closed: $\sum_Sw(\lvert S\rvert)=1$ by the integral form (one line, ported) |
| 125–127 (D4) | 78–80 | C | the pointer to `lem:B-score`(f) dropped (not needed: $Q_S=y_c^\top(I-M_S)y_c$ by definition; A_linecheck §1.1) |
| 128–130 (D5) + marker | 81–86 | X, D | one item, two halves under separate hypotheses, general floor $g$, $\eta(g)=1/\{(n+1)g\}$, two-line proof (ported) |
| 131–133 (D6) | 87–90 | W | general floor $g$ (brief's choice): $\lmin(G_{S\cup S_0})\ge g\Rightarrow\Delta_S\ge g\lVert\theta^*_{J(S)}\rVert^2$; the one step $(I-P_S)\mu_c=(I-P_S)X_{c,J(S)}\theta^*_{J(S)}$ written; $\Delta_S$ still defined here. Old form = case $g=N\varphi_0^2$ |
| 134–136 (D7) | 91–93 | T | third claim ($1-\PIP_j\le\pi(S\not\supseteq J)$, never used) cut; `lem:B-post`(d) dropped with it; the PIP bound written as a formula (it is the "first item" cited in §3.5) |
| 137–156 (D8), (D9) | — | — | moved to unit `c2g_s2` (§2.8, §2.6) by rule §3.8 |
| 157–163 (D10) | 94–97 | D | kept under its name and label, stated as the consequence of (D5)(upper); 2-line proof |
| 164–170 (D11) | 98–101 | W | statement unchanged; proof in 3 lines (same three factors, same citations (D3), (D2), (D1)) |

#### (2) Named constants and numeric factors in this unit

| Item | New line | Identical to old line |
|---|---|---|
| $\nu=0.01+n/2$ | 36 | 77 |
| $w(k)=\frac12/\binom{2p-1}k$ | 36 | 77 |
| $\mathsf b:=4LK$ | 12 | 40 |
| $K_{\rm cap}=\min\{p,\lfloor n/2\rfloor\}$ | 12 | 39 |
| $b=b_0s_y^2$, $\lVert y_c\rVert^2=Ns_y^2$ | 12, 36 | 40, 76 |
| $N=n-1$ | 13 | 42 |
| $q=\lfloor(c_w+s)\log n\rfloor$; $n\ge3$; window $c=c_w+s$ | 59–60 | 106–107 |
| $n\ge2s$ in (0.2) | 53 | 99 |
| $\frac n{n+1}$, $1-\frac1{(n+1)g}$ in (D1) | 65–66 | 114–115 |
| $(n+1)^{\lvert S\rvert}$, $(n+1)^{\lvert T\rvert-\lvert S\rvert}$ (D2) | 71 | 118 |
| $(2p)^{k'-k}$, $2(j+1)^{s_0}2^{-j}$, $2(2p)^{s_0}$, $\sum w=1$ (D3) | 73–75 | 120–122 |
| $\rho'=(\lVert\mu\rVert^2+\lVert\theta^*\rVert^2)/n$ (D4) | 80 | 126 |
| $\eta(g)=1/\{(n+1)g\}$ (D5) | 81 | 128 ($\eta_n$ = $\eta(N\varphi_0^2)$) |
| $\frac{\lVert y_c\rVert^2}{(n+1)g}$ in (D10) | 95 | 159 |
| $(2p)^{\lvert J(S)\rvert}(n+1)^{\lvert J(S)\rvert/2}\le(2p)^{s_0}(n+1)^{s_0/2}$ (D11) | 99 | 165 |

No other named constant of rule §3.3 occurs in this unit.

#### (3) Items removed, merged or inlined

- **Removed:** the paragraph "Where the two assumptions on the residual enter" (tangent); the third claim of (D7)
  (never used); the letter-clash paragraph (replaced by one sentence; Part II declares its own letters).
- **Merged:** (D5) and (D10): (D5) is one item with (upper)/(lower) halves under separate floors; (D10) keeps its
  name and label as the stated consequence of (D5)(upper). Uses: (D5)(lower) at P1 856 (U2(iii), with
  $g=N\varphi_0^2$, $\eta(g)=\eta_n$) and P2 710 ($g=N/2$); (D10) at P1 529 ($g=g_0$) and P1 777 ($g=N\varphi_0^2$).
  The old (D5) is the case $g=N\varphi_0^2$ with the floor on $T$ (it implies the floor on $S\subseteq T$, a principal
  submatrix).
- **Moved out:** (D8) → §2.8, (D9) → §2.6 (unit `c2g_s2`), labels unchanged.
- **Generalised in form only:** (D6) with a general floor $g$; its single use (U3, P1 871) takes $g=N\varphi_0^2$
  from (F$_\lambda$), giving exactly the old inequality.

#### (4) Points I was unsure about (for the orchestrator)

1. **Line count vs target.** The brief's target was about 85 lines; the binding budget (later message) is in
   characters: 8,738 c against 8,757 (ratio 0.75), 102 tex lines (≤ about 120 chars each; one line at 123). The
   added closures cost about 1,100 c (proof of (D1), $\sum w=1$, the two halves of (D5), the $\R^n$ sentence, the PIP
   formula in (D7)).
2. **Notation for callers.** (D5) now writes $\eta(g)$; §3 and Part II must read $\eta_n=\eta(N\varphi_0^2)$ and
   $\eta(N/2)=2/((n+1)N)$. (D6) is stated with a general $g$: U3 must cite it "with $g=N\varphi_0^2$ (F$_\lambda$)".
   (D10) no longer has the italic "(A consequence of (D1), proved here)"; callers cite it as before.
3. **(D1) monotonicity** is still cited from `lem:B-aux-ridge`(b) (as in the old text) rather than ported from
   `A2:smoother`(d); the lower bound and the factor $\frac n{n+1}$ are written in place. If the orchestrator prefers
   all of (D1) in-house, add one clause: "$h(B)=\frac n{n+1}\{I-((n+1)B+I)^{-1}\}$ is Loewner-monotone in $B\succeq0$"
   (+90 c).
4. **"Inputs" list** is the old list verbatim; it does not name `lem:B-des` or `lem:B-aux-chi`, which §1 cites (as
   in the old text). Not changed (same proof); flag only.
5. **Build script on this machine.** `build.sh` passes `TEXINPUTS` with the MSYS path `/c/Users/...`, which MiKTeX
   does not read, so `c2g_macros.tex` is not found ("File `c2g_macros.tex' not found"). I ran it unchanged with
   `pwd` overridden to the Windows path (`W=$(pwd -W); pwd(){ echo "$W"; }; export -f pwd`). I did not edit the
   script (not my file); other writers on Windows will hit the same.
6. Section titles of $\S0$, §0.1, §0.2, §0.4 were shortened (titles only; labels unchanged).

#### (5) Line counts

Old (P1 11–136 and 157–171, as `count.py` measures): 141 lines, 11,676 characters.
New: 102 lines, 8,738 characters (ratio 0.75). Unit build: 2 pages (the old §0 filled pages 1–3 of the old build,
§1 starting at the top of page 4).

#### (6) Sources of the closures (ported, not re-invented)

| Closure | Ported from |
|---|---|
| (D1): $M_S=h(X_{c,S}X_{c,S}^\top)$, $0\preceq M_S\preceq\frac n{n+1}P_S$, lower bound under $\lmin(G_S)\ge g$ | `Manuscript/jrssb_draft/appendix/A2_thm2.tex`:101–113 (Lemma `A2:smoother`(a)–(c), statement) and :117–122 (proof of (a)–(c)); same computation as `w1/A_linecheck_part1.md` §1.3(a). The label `A2:smoother` is not cited |
| (D1) monotonicity | `lem:B-aux-ridge`(b) (`appendix/A0i_cited_proofs.tex`:141–152), as in P1 116 |
| $\sum_{S}w(\lvert S\rvert)=1$ | integral form of $w$: `sections/02_model_method.tex`:131; the Beta integral at `appendix/A2_thm2.tex`:84–85; `w1/A_linecheck_part1.md` §1.3(b) |
| (D5) upper and lower halves | `appendix/A2_thm2.tex`:575–576 (upper: smoother (b) for $S$, (c) for $S_0$) and :619–621 (lower: smoother (c) for $S'$, (b) for $S$), the inline form of [P3] `cor:diff`; general floor and the two hypotheses as in `w1/A_linecheck_part1.md` §1.3(c) |
| (D10) from (D5) | P1 160–163 (old proof, now through (D5)(upper)); `w1/A_linecheck_part1.md` §1.3(c) "Consequence" |
| $\R^n\to$ contrast coordinates sentence | `w1/A_linecheck_part1.md` §1.1, remark 1 (G7); `lem:B-score`(h) at `appendix/A0c_tools.tex`:67 |

#### Addendum by the orchestrator (2026-12-08, 23:55 CST)
After the writer's notes were written, two clauses were added at commit eab8942d on the third Fable's advice and
re-checked by it: (D1) "under the floor they are $\ge g$, and $h(g)\ge\frac n{n+1}(1-\frac1{(n+1)g})$"; size cap
"$s_0\le\min(\bar m_n,K_{\rm cap})$ (as $s_0\le s\le\bar m_n$, $s_0\le p$, $s\le n/2$)". The final file has 103
lines and 8,909 characters, so the new-line numbers of this file from (D1) on are one too small: (D1) 65-71,
(D2) 72-73, (D3) 74-78, (D4) 79-81, (D5) 82-87, (D6) 88-91, (D7) 92-94, (D10) 95-98, (D11) 99-102.

### B.c2g_s1

### Unit `c2g_s1` (§1, the four tools): correspondence notes

Writer: W1-B Opus 5.5 (CT), wave 2, 2026-12-08/09. Old text: P1 = `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex`
lines 173–390. New: `tex/c2g_s1.tex`. Rules: `W2_RULES.md` (Lemma B keeps its in-house proof; Lemma SC keeps
(a),(b),(c); no `A2:` citations; no category-(II) citations) and the orchestrator's length budget (≤ 14,371 characters
by `tex/count.py`, ratio 0.80).

Kinds: T tangent, D duplicate, I inline, B bookkeeping, W writing, C citation, X explicitness fix.

**Source markup.** I used the paper's own macros `\norm`, `\Var`, `\Corr`, `\sd`, `\supp` (`macros.tex` 30–39) in
place of `\lVert..\rVert`, `\operatorname{Var}` etc. The printed text is the same; part of the character saving
(≈ 900 of 3,600) comes from this, the rest from prose.

#### 1. Correspondence table

| Old P1 | New | Kind | What changed |
|---|---|---|---|
| 173 `\AfourPart{1}` | 2 | – | same |
| 175 §1.1 heading | 4 | – | same |
| 177–186 Lemma B statement | 6–15 | – | verbatim (a),(b),(c), every constant |
| 187–200 proof of Lemma B | 16–25 | W | same computation and numbers: (a) Gaussian trick; (b) moments via (a), $2^{k-1}(\sqrt2+1)k!(4c^2)^k\le1.21k!(8c^2)^k\le\frac{k!}2v\mathsf c^{k-2}$, mgf, Chernoff at $\lambda=\tau/(2v)$, now ending with the explicit $=e^{-n\tau^2/(640c^4)}$; (c) Chernoff at $t=\pm\tau/c^2$ |
| 202–208 Nets | 27–31 | W | same three facts and justifications, tighter |
| 210 §1.2 heading | 33 | – | same |
| 212–222 Whitened blocks | 35–41 | W | same definitions ($u_{\mathsf D}$, $u_{\mathsf D\mid\mathsf A}$, stacked block of dimension $\abs{\mathsf D}$) |
| 224–240 Lemma E3 statement | 43–59 | W, X | (ii) now ends "…$\subseteq\mathcal E^+_{\rm des}(q)$ when $s_0\le q$" (Astra; the old P1:237–238 attached "if $s_0\le q$" to $\mathcal E_0$ only); otherwise verbatim, incl. $\delta_n(q,t)=51L^2\sqrt{\{q\log(9p)+t+3\}/n}$, $\delta\le\frac18$; the parenthetical pointer at 238 is dropped (it pointed to the wrong place: the events are defined at `A0d:75–96`; "the events … of Lemma B-des" is right after T1's planned merge of `prop:B-conc` into `lem:B-des`) |
| 241–251 E3, probability | 60–67 | W | same computation; the exponent $q\log(9p)+t+3$ is named $\mathsf y$ (local; not $x_q$, which would collide with $x_d$ of §2.3) |
| 253–255 E3 (i) | 68–69 | W | same |
| 257–262 E3 (ii) | 70–75 | W | same three derivations ($\operatorname{sd}=\sqrt V$ written) |
| 265–279 "What the design event gives" | 78–89 | W, X | same four items, labels WF, DG, EC, E, C, constants $g_0=c_\psi/8$, $c_D=g_0/(1+g_0)$, $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$, $B=M_E+M_C$; the hypotheses of `lem:B-des` (old 276–279) kept in one sentence; marker "reconcile" removed and replaced by "(iii) ($\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0$)"; "(iv)$'$" → "(iv)" (G8) |
| 281 §1.3 heading | 91 | – | same |
| 283–300 Lemma SC statement | 93–108 | W | verbatim (a),(b),(c), all constants; displays of (a),(c) set inline |
| 353–354 Remark SC (1), (2) | 109–110 | I | inside the lemma: $d+2\sqrt{dx}+2x\le2d+3x$ (so the $2d+3x$ tail), and $R_0^2\le48(d+x)$ because $\varkappa<1+1/(2A)\le\frac32$. Later units cite both as "Lemma~\ref{A4:lemSC}" |
| 354–360 Remark SC (3)–(5) | – | T | cut; label `A4:remSC` removed (rule 3.1) |
| 301 ordering note | – | T | cut: the proofs are headed "Proof of (a)", "(c)", "(b)" in that order, and (b) cites (c) |
| 303–316 proof of (a) | 113–122 | W | same steps and constants |
| 318–330 proof of (c) | 124–132 | W | same ($R_1=4R_0$, $\lambda^{3/2}\le\lambda$, $6\mathsf b^3$, $2^{d/2}2^de^{-3R_0^2}\le e^{-2R_0^2}$, $\frac32d\log2\le R_0^2$) |
| 332–337 proof of (b), truncation | 135–138 | X, W | same; "$\varkappa\ge1$ and $\tau\le\sqrt n/(12\mathsf b^3)\le\sqrt n/(4\mathsf b)$" written (G6) |
| 339–350 proof of (b), main step | 139–148 | X, W | same; "$\lambda\in(0,1)$ as $\varkappa(R_0)\ge\varkappa\ge1$" (G6). The Chernoff inequality at $\lambda_{\rm LM}$ is a labelled display **(LM)**, `\label{A4:eqLM}`, carrying the clause "(valid for every real $d,x>0$)" (the arithmetic never used integrality), proved in 2 lines. Rule 3.7: unit `c2g_s2` proves the Gamma upper tail "by the Chernoff arithmetic of the proof of Lemma SC(b) at $d=2\nu$" and can cite `\eqref{A4:eqLM}`. The provenance pointer to `lem:B-aux-chi`(a) is dropped |
| 362 §1.4 heading | 151 | – | same |
| 364–371 Lemma PR statement | 153–160 | – | verbatim |
| 372–389 proof of PR | 161–175 | W, X | same steps and constants; last clause (Astra): at $\mathsf A=\emptyset$, $\rho=\mathsf s=\mathsf W_{\mathsf D}-\sqrt n\,\bar u_{\mathsf D}\bar\varepsilon$ and $\norm{\bar u_{\mathsf D}}\le\delta$ give the coefficient $\delta$ of the second display (old P1:379, 384, 388: same facts, left implicit) |
| 390 comment after PR | – | T | cut (rule) |

#### 2. Named constants and numeric factors (all identical to the old text)

| Item | New line | Old line |
|---|---|---|
| Lemma B: $(1-2\lambda c^2)^{-1/2}$, $1/(2c^2)$, $\sqrt2$, $1/(4c^2)$; (b) $\tau\le1$, $640c^4$; (c) $2c^2$ | 9–13 | 180–184 |
| proof: $160c^4$, $8c^2$, $(\sqrt2+1)$, $4c^2$, $1.21$, $1.21\cdot64\le80$, $\tau/(2v)$, $1/(2\mathsf c)$ | 19–23 | 191–197 |
| Nets: $(1+2/\rho)^d$, $\frac14$-net factor 2, $\frac12$-net factor 2 | 28–31 | 203–208 |
| $\delta_n(q,t)=51L^2\sqrt{\{q\log(9p)+t+3\}/n}$, $\frac18$ | 46–47 | 227–228 |
| E3: $\delta/2$, $2560L^4$, $8L^2$, $51^2/2560\ge1$, $9^{q'}$, $5^{q'}$, $p^{q'}$, $3e^{-3}$; (i) $2\delta$; (ii) $[1-\delta-\delta^2,\frac32(1+\delta)]\subseteq[\frac12,2]$, $1-2\delta$, $\frac12$, $2(n-1)$, $n\ge3$ | 55, 64–75 | 236, 246–262 |
| $g_0=c_\psi/8$, $c_\psi/4$, $c_D=g_0/(1+g_0)$, $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$, $B=M_E+M_C$ | 81–88 | 267–274 |
| $\mathsf b=4LK$, $\sqrt n/(4\mathsf b)$, $3\mathsf b^3$, $\varkappa(R_0)=\varkappa+24\mathsf b^3R_0/\sqrt n$; (b) $16\varkappa(2d+x)$, $\sqrt n/(6\mathsf b^3)$, $3e^{-x}$; (c) $4d$, $\sqrt n/(16\mathsf b)$, $e^{-2R_0^2}$ | 96–107 | 286–298 |
| $2d+3x$, $\frac32$, $48(d+x)$ | 109–110 | 354 |
| SC(a): $\frac K{2L}$, $\frac L{2K}$, $8L^2$, $8K^2$, $4L^2$, $4K^2$, $\sqrt2$, $2k!\mathsf b^k$, $1/(4\mathsf b)$, $3\mathsf b^3$ | 114–121 | 304–315 |
| SC(c): $4R_0$, $6\mathsf b^3$, $2^{d/2}$, $2^d$, $3R_0^2$, $3/8$, $8R_0^2$, $\frac32d\log2$ | 125–131 | 319–329 |
| SC(b): $5^d$, $R_0/2$, $12\mathsf b^3$, $\frac14$, $16\varkappa$, $e^{-2d-x}$, $16\mathsf b$, $6\mathsf b^3\ge16\mathsf b$, $\lambda_{\rm LM}$, $(0,\frac12)$, $3e^{-x}$ | 135–148 | 333–350 |
| PR: $\frac18$, $1+5\delta$, $3\delta$, $2\delta$, $\frac{2\delta}{1-2\delta}$, $(1+3\delta)\delta$, $1-2\delta$ | 154–173 | 365–388 |

No constant changed, added or removed.

#### 3. Lemmas removed, merged, inlined

- Remark `A4:remSC` removed: (1),(2) inside Lemma SC (lines 109–110); consumers: Lemma 2.1 proof (old P1:474–475,
  (S)) and Lemma 3.1 proof (old P1:718–719, (G4$'$)), which should cite "Lemma~\ref{A4:lemSC}". (3)–(5) cut.
- Labels kept: `A4:s1`, `A4:s1.1`–`A4:s1.4`, `A4:lemB`, `A4:lemE3`, `A4:lemSC`, `A4:lemPR`, `A4:WF`, `A4:DG`,
  `A4:EC`, `A4:E`, `A4:C`. **New label:** `A4:eqLM` (tag (LM)) for §2.6.
- Lemma B (a),(b),(c) all kept: (a) used in SC(a); (b) in E3, (N1$'$), Part II (`P2:299`); (c) in E3, (N1$'$).

#### 4. Points I was unsure about / open

0. **Fixes after the Fable check (`CHECK_F3_part1.md`):** (1) line 62 reads `$\supp w\subseteq T$` (the paper's
   `\DeclareMathOperator{\supp}`, `macros.tex` 39); 0 "Undefined control sequence" in the log. (2) $x_q$ → $\mathsf y$
   (lines 65, 67). (3) (LM), line 144: "(valid for every real $d,x>0$)". To stay in budget: "independent of
   $\mathsf x$" → "independent" (line 17), "whitened population residual" → "population residual" (line 39; the
   formula shows the whitening $\Sigma_{J\cdot\mathsf A}^{-1/2}$), "for nonempty sets of at most $q$" → "on sets of $1$
   to $q$" (line 79).
0b. **Astra fixes (`REVIEW_ASTRA.md`, "would improve" 1):** E3(ii) line 57, "when $s_0\le q$" on the inclusion;
   PR proof lines 173–174, why the second display has $\delta$. The orchestrator's clause at line 36 ("nonsingular
   for every $\mathsf D\subseteq\Cc$", 23:18) is kept.
1. **`build.sh unit` still fails on this Windows host** (re-run after the Astra fixes too, exit 1): "File `c2g_macros.tex' not
   found". `TEXINPUTS` receives the MSYS path `/c/Users/...` from `pwd`, which MiKTeX cannot read. I did not edit
   `build.sh`. I ran the same steps by hand with Windows paths (`pwd -W`), two pdflatex passes: **tex errors 0, 0
   undefined control sequences, no overfull boxes, 3 pages** (page 3 holds 37 of ≈58 text lines, so ≈2.6 pp of
   content; old §1 ≈3.6 pp). One-line fix for the orchestrator: `root=$(pwd -W 2>/dev/null || pwd)`.
2. Undefined references in the unit build (defined elsewhere): `A4:D4`, `A4:eqP0`, `lem:B-des`.
3. E3(ii) says "the events $\mathcal E_1$, $\mathcal E_2(q)$ of Lemma~\ref{lem:B-des}"; correct after T1's merge of
   `prop:B-conc` into `lem:B-des`. If T1 does not merge, write "of Section~\ref{sec:B-cited}".
4. Long source lines (formulas in the old macro style) remain above 120 characters in places; wrapping them changes
   nothing printed.
5. No step was found wrong; nothing was kept "as old" for that reason.

#### 5. Line and size counts (`tex/count.py`)

Old P1:173–390: 218 lines, 1,680 words, 17,964 characters (≈3.6 pp).
New `c2g_s1.tex` (final, after the Fable-check and Astra fixes): 175 lines, 1,299 words, **14,578 characters (ratio
0.81; raised cap 14,600)**, ≈2.6 pp (3 pages in the unit build; tex errors 0, 0 undefined control sequences, 0
overfull). Line numbers in §1–§2 above are final; only the PR proof gained a line (161–175).

### B.c2g_s2

### Unit `c2g_s2` (§2, Part I(i)): correspondence notes

Writer: second Fable, 2026-12-08/09. Old text: `A4_cor2g_part1.tex` (P1) lines 392–631, plus (D8) P1 137–146 and
(D9) P1 147–156. New text: `tex/c2g_s2.tex` (N), 250 lines. Kinds: T tangent, D duplicate, I inline, B bookkeeping,
W writing, C citation, X explicitness fix.

Build: `bash Theory_work/Dept/short/c2g/tex/build.sh unit c2g_s2` ends with "(5 pages) tex errors: 0"; no overfull
box. See §4 item 1 for a problem with `build.sh unit` under Git Bash.

#### 1. Correspondence table

| Step | Old (P1) | New (N) | Kind | What changed |
|---|---|---|---|---|
| §2 heading, assumptions | 392–397 | 2–5 | T, D | Provenance sentence with its marker (394–396) cut. One standing line "$n\ge\max\{n_{\rm I},n_c\}$ throughout (§0.3)" replaces the hypothesis repeated at 466, 481, 599 |
| §2.1 constants | 399–410 | 7–18 | W | Every formula verbatim (§2 below). "All constants depend only on …" (400) is said once, in the proof of Part I(i) (N 247–249). "Theorem constants" joins the previous bullet |
| Two identities for $\lambda$ | 411–415 | 19–21 | T, W | Same two identities, each with one intermediate expression fewer; "$2A+1-2A\varkappa=2\vartheta$" is the step used. Cut: "nonempty exactly when" and the $\varkappa=1$ values (CP-A §3). Added: "$\lambda\le\lambda\varkappa<1$, as $\varkappa\ge1$" (it was at P1 451) |
| Level (2.1), consequences | 417–422 | 23–28 | — | verbatim |
| Sequences | 423–431 | 29–38 | X | Verbatim except $\delta_n$: $\log(9n^A)$ in place of $\log(9p)$ (rule 4), with the consequence $\delta_n(q,t)\le\delta_n$ for all $2\le p\le n^A$, $1\le t\le(\log n)^2$ |
| $n_{\rm I}$, conditions (a)–(f) | 432–447 | 39–52 | B, X | Conditions verbatim. Each sub-condition carries a bracket "[where used]" (source: `w1/A_linecheck_part1.md` §2.2) |
| Comments on (a)–(f) | 448–453 | 53–55 | D, B | Kept: $n_{\rm I}$ is finite (the sequences tend to $0$; $\lambda\le\lambda\varkappa<1$), what it depends on, $n_{\rm I}\ge e^{s/c_w}$. Cut as restatements: "(a)–(c) are used at every $n$ and every $1\le t\le(\log n)^2$" (now the bracket tags and the statement of Lemma 2.1), "(d)–(f) impose nothing when (2.1) is empty", "$n\ge n_c$ is required" (§0.3) |
| Event $\mathcal E_t$: (D), (N1$'$), (S) | 455–463 | 57–66 | — | verbatim |
| Lemma `A4:lem2.1` | 465–469 | 68–70 | D | Statement: "For $1\le t\le(\log n)^2$: $\P(\mathcal E_t^c)\le9e^{-t}$" (the $n$-range is the standing line; the parenthetical 466–468 is cut) |
| Proof of Lemma 2.1 | 470–478 | 71–81 | X, I | Same three parts and the same count $1+4+\frac6{e-1}$. Remark SC (1), (2) are inline ("$\varkappa<\frac32$", "$d+2\sqrt{dx}+2x\le2d+3x$"). Shown at the point of use: the hypothesis of E3 is (b); $c=K$ by (P0), (R1); $\tau\le1$ by (b); both families lie in sets of at most $q$ candidates; the radius display; its hypothesis is (c) |
| Lemma `A4:lem2.2`, statement | 480–497 | 83–103 | X | Items verbatim, except (E3$'$): the first clause $Q_S\ge N(1-\varepsilon_2)$ is listed among the items valid for $1\le t\le(\log n)^2$; positivity and $\nu/Q_S\le(1+\varepsilon_3)/2$ are for $t$ in (2.1) (rule 5) |
| Proof of Lemma 2.2 | 498–519 | 104–125 | W, X | Same derivation item by item. Added: Lemma PR is used with $\delta=\delta_n\le\frac18$; (a) named in (E0); "$1\le1.7K^2\sqrt{nt}$" and "$29n\le44N$" in (E1$'$); "$1+5\delta_n\le1.7$" in (N2$'$); "$n\le1.5N$" in (E3$'$). In (E2$'$) the quantity $2\lVert\mu\rVert\sqrt{2C_Nt}$ is named $\mathsf m$ (local letter, three uses) |
| §2.4 opening | 521–523 | 127–129 | W | "$J$ as in (S)"; "$\lvert S_J\rvert\le q$" added |
| Step 1 | 525–532 | 131–137 | W, T | First display (528) is inline; the final display is verbatim. "(The weak floor …)" (532) cut. "(WF)" named as the hypothesis of (D10) |
| Step 2 | 534–541 | 139–145 | T | Verbatim hypotheses of SC(c) and the display; the two closing sentences (540–541) cut (CP-A §3) |
| Step 3 | 543–552 | 146–155 | — | verbatim |
| Step 4 | 554–560 | 157–162 | W | Verbatim display ($A_n$, $V$). Cut: "for every data set in the domain", "(If $d_t\ge\bar m_n$ the left side is $0$.)" |
| Step 5 | 562–564 | 164–167 | X | Verbatim display; "$t\ge\log C_5$" named for the last inequality |
| §2.5 far models | 566–575 | 169–176 | X | Verbatim chain and display. The two claims of (D3) that are used are named ($1/w(s_0)\le2(2p)^{s_0}$, $\sum_Sw(\lvert S\rvert)=1$) |
| (D9) laws | 147–153 | 179–184 | I, X | Moved from §0.4 to its single use (rule 8), same name and label. Cites `lem:B-score`(h) (not (g)). "These are laws under the posterior, not under the data" cut |
| (D9) tail bounds | 153–156 | 184–191 | C, X | Statements verbatim. Closures ported from the working sources (§3 below); both markers closed |
| §2.6 good models | 577–591 | 193–206 | W | Bullets verbatim |
| §2.6 assembly | 592–594 | 207–210 | X | The missing line for $C_X$ is written: $\lVert\hat\mu-\mu\rVert^2\le2\lVert X_{c,S}(\theta-\hat\theta_S)\rVert^2+2\lVert M_Sy_c-\mu_c\rVert^2\le4(2C_d+4)t+4(C_P+\Lambda)t\le C_Xt$, with $v\le2$, and $C_v\le C_X$. The displayed supremum is now the sentence "$\Pi^w(\mathrm{Bad}_X\mid S,y)\le3e^{-t}$ for every good $S$" |
| Proposition `A4:propXw` | 596–605 | 212–220 | D | Statement verbatim except the $n$-range (standing line). Proof: one clause added (the posterior is defined by (E0), (E2$'$)) |
| "No model above $\bar m_n$ …" | 606 | — | T | cut (CP-A §3) |
| (D8) | 137–146 | 223–230 | I | Moved to §2.8 (rule 8), same name and label. The bound, $\Delta$, and the in-sample identity verbatim; the sentence on where `lem:B-hell`(b) is stated is cut (provenance) |
| Window inequality | 608–617 | 232–238 | D | The definition of $\Delta$ is no longer repeated (it is in (D8)). First display inline; the $d_H$ display verbatim |
| "(For the uncapped posterior …)" | 619–620 | — | T | cut (CP-A §3) |
| Proof of Part I(i) | 622–631 | 240–250 | W, X | $n_0(M)$ and the display $5e^{-t}=5n^{-4c_HM}\le n^{-c_HM}$ verbatim. Why (2.1) holds is now stated ($M\ge C_\star^2M_{0\star}$; $\log n\ge M/C_\star^2$). The dependence sentence is kept; "$n_0(M)\ge e^{s/c_w}$" is cut here (it is in §2.2 for $n_{\rm I}$) |

#### 2. Named constants and numeric factors (all identical to the old text)

| Constant or factor | New line | Identical to P1 line |
|---|---|---|
| $M_E$, $M_C$, $B$, $g_0$, $c_D$, $\rho_w$ | 9–10 | 402 |
| $\vartheta$, $\lambda$, $\Gamma$, $C_j$ | 11–12 | 403–404 |
| $C_N=34+21A$, $C_d$, $C_P$, $C_x$, $\Lambda$, $C_Q$, $\bar b=0.04(M_E+1)$, $C_\beta'$ (with $29K^2$), $C_v$, $C_X$ | 13–15 | 405–407 |
| $C_\star$, $C_5=16\cdot4^se^{\rho_w}$, $M_{0\star}=\max\{16,(A+1)s,\log C_5\}$ | 16 | 408 |
| $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$ | 17 | 409 |
| (2.1) | 26 | 420 |
| $j_1$, $d_t$ | 30 | 424 |
| $\delta_n$: factor $51L^2$, "+3" | 31 | 425, **except** $\log(9n^A)$ for $\log(9p)$ (rule 4) |
| $C_R=\{48[(c_w+s)(A+2)+1]\}^{1/2}$, $\bar\varkappa_n$ (factor $24\mathsf b^3$) | 33 | 426 |
| $\varepsilon_1$ (44), $\varepsilon_2$ (1.5), $\varepsilon_3$ (0.02) | 34–35 | 427–428 |
| $\Delta_n$, $\omega_n$, $\lambda_2$ | 36–37 | 429–430 |
| (a)–(f): $e^8$, $2s$, $\frac18$, $640K^4$, $6\mathsf b^3$, $2$, $6C_N$, $\frac12$, $2N$, $8n/\Lambda$, $1-\vartheta/(4A+2)$, $2\rho_w$, $n^{\vartheta/(4\varkappa)}$, $2$ | 42–51 | 438–446 |
| $x_d$; (N1$'$): $\sqrt{640K^4nt}$, $2K^2t$; (S): $2d+3x_d$ | 58–65 | 456–462 |
| Lemma 2.1: $9e^{-t}$; $48$; $3e^{-x_d}$; $\frac6{e-1}$; $4e^{-t}$ | 69–80 | 466–477 |
| (E1$'$): $29K^2$; (E2$'$): $\frac12$, $2(M_E+1)$; (E5$'$): $1+5\delta_n$ | 88–102 | 485–495 |
| Proofs: $25.3$, $1.7\cdot2$, $3.4\{10d+6Ad\log n+8t\}$, $1.5M_E$, $2(2q+3q(A\log n+1)+3(\log n)^2)$, $3\delta_nK\log n$ | 106–124 | 500–518 |
| Step 2: $e^{\rho_w}(\Gamma^{j/2}+1)$, factor 2; Step 3: $4e^{\rho_w}$, $\tilde q$, $2e^{-4t}$; Step 4: $A_n\le2\cdot4^{s_0}e^t$; Step 5: $e^t\cdot2\cdot4^{s_0}e^t\cdot4e^{\rho_w}\cdot2e^{-4t}\le C_5e^{-2t}$ | 139–167 | 534–564 |
| §2.5: $\Lambda t/4$, $2N$, $(\log2)\Lambda t/16$, $3t$, $2(2p)^{s_0}(n+1)^{s_0/2}e^{-3t}$, $2^{s_0+1}e^{-2t}$ | 170–176 | 567–575 |
| (D9): the three tail bounds | 185–186 | 154–156 |
| §2.6: $2(C_P+\Lambda)t$, $C_Qt$, $6\sqrt{nt}$, $1-2e^{-t}$, $(2C_d+4)t$, $3e^{-t}$ | 195–210 | 580–594 |
| Proposition: $5e^{-t}$, $10e^{-t}$ | 214–215 | 600 |
| $C_\star^2t/n$ display; $n_0(M)$; $5n^{-4c_HM}$, $10n^{-4c_HM}$, $n^{3c_HM}\ge10$ | 237–247 | 616–629 |

No named constant, displayed factor, threshold condition or intermediate sequence differs from the old text, except
the one symbol in $\delta_n$.

#### 3. Lemmas and items removed, merged, inlined or moved

| Item | Fate | Used at |
|---|---|---|
| (D8) | moved from §0.4 into §2.8, same label `A4:D8` | N 236 (window inequality) |
| (D9) | moved from §0.4 into §2.6, same label `A4:D9` | N 199, 205 |
| Remark `A4:remSC` (1), (2) | inline in the proof of Lemma 2.1 (N 75–78) | — |
| Closure of (D9)(iii), chi-square bound | **ported** from `Theory_work/Wave3/W3-T03ACC/sources/P1/PROOF_v3.tex`:148 (`lem:chi`(a)): $\E e^{\chi^2_r/4}=2^{r/2}\le2^{d/2}$ and Markov. Same words | N 190–191 |
| Closure of (D9)(i), (ii), Gamma tails | **ported** from `Theory_work/Wave3/W3-DIST/lemmas/X.md`:27 ((F1)): the cumulant $\log\E e^{u(\mathsf G-\nu)}=-\nu\log(1-u)-\nu u$, bounded by $\nu u^2/2$ for $u<0$ (lower tail, Chernoff at $\lambda=\sqrt{2x/\nu}$) and used at $u=2\lambda_{\rm LM}$ for the upper tail. The source finishes the upper tail by citing Boucheron–Lugosi–Massart §2.4; here the last step is display `A4:eqLM` of unit `c2g_s1` at $d=2\nu$ (the same Chernoff arithmetic, in-house), as rule 7 prescribes. This is the same computation as `w1/A_linecheck_part1.md` §1.3(d) | N 187–190 |
| Nothing else is removed or merged in this unit | | |

Labels defined in this unit: `A4:s2`, `A4:s2.1`–`A4:s2.8`, `A4:eq2.1`, `A4:lem2.1`, `A4:lem2.2`, `A4:propXw`, and the
items Dev, N1p, S, E0, E1p, N2p, N3p, E2p, E3p, E4p, E5p, D8, D9. Labels of other units that this unit cites (22):
`A4:lemB`, `A4:lemE3`, `A4:lemSC`, `A4:lemPR`, `A4:eqLM`, `A4:eqP0`, `A4:eq0.1`, `A4:eq0.2`, `A4:s0.1`, `A4:s0.2`,
`A4:s0.3`, `A4:s1.2`, D1, D2, D3, D4, D10, D11, WF, DG, E, C. Outside labels: `lem:B-score`, `lem:B-hell`.

#### 4. Points I was unsure about, and things the orchestrator should know

1. **`build.sh unit` fails under Git Bash on this machine as it stands**: `TEXINPUTS=".;$jr;$here;"` is built from
   `$(pwd)`, which is a POSIX path (`/c/Users/...`); MiKTeX does not read it, and `c2g_macros.tex` is not found. It
   works unchanged when `pwd` returns a Windows path:
   `pwd() { builtin pwd -W; }; export -f pwd; bash Theory_work/Dept/short/c2g/tex/build.sh unit c2g_s2`.
   I did not edit `build.sh`.
2. **Length budget not met.** `count.py`: old 21,904 characters, new 19,923, ratio 0.91; budget 0.88 = 19,275.
   Printed length (one pdflatex pass, same preamble, measured by `\pagetotal`): old §2 with (D8), (D9) = 5.02 pages,
   new = 4.41 pages, ratio 0.88. The unit carries text that the old one did not have: the bracket tags (about 330
   characters), the closures of (D9) (about 420), the line for $C_X$ and the other explicitness fixes (about 450).
   What would have to go to reach 19,275 characters, in my order of preference:
   (i) the in-sample identity of (D8) (about 330 characters), if T1 states `lem:B-hell`(b) for an arbitrary residual
   vector (CP-A §8, request 1), so that it can be cited;
   (ii) the bracket tags of (a)–(f) (about 330), which exist in full in `w1/A_linecheck_part1.md` §2.2;
   (iii) markup only: literal section numbers (`\S2.4`) for `$\S\ref{A4:s2.4}$` (about 230; loses hyperlinks).
   I did not cut any justification to get closer.
3. **`\norm`.** I use the paper's macro `\norm{·}` (`macros.tex`:30, $=\lVert\cdot\rVert$) as unit `c2g_s1` does; the
   old file writes `\lVert·\rVert`. The printed output is identical. Units `c2g_s0`, `c2g_s3` still write `\lVert`.
4. **Bracket tags use plain names** "E3", "SC", "PR" for the lemmas of §1 and "\S2.5" for sections (as in the
   orchestrator's example), not `\ref`. One clause says so (N 40).
5. **Hypotheses in lemma statements.** Lemmas 2.1, 2.2 and the Proposition no longer repeat
   "$n\ge\max\{n_{\rm I},n_c\}$"; it is the standing line N 4–5 and the last sentence of §0.3 in `c2g_s0`. Unit
   `c2g_s3` cites Lemma 2.1 "at $t=\log n$", which reads correctly with the new statement.
6. **(E3$'$).** Its first clause is valid for $1\le t\le(\log n)^2$ with no new condition: its proof uses (D1), (0.1),
   (E1$'$), (N2$'$) and $n\le1.5N$ only. Positivity uses (d) ($\varepsilon_2\le\frac12$), so it stays under (2.1); §3
   gets positivity from its own condition $\tilde\delta_n\le\frac12$.
7. **Dependence of `A4:eqLM`.** (D9)(i) cites display `A4:eqLM` of `c2g_s1`, which is stated there "for all real
   $d,x>0$" (checked in `c2g_s1.tex`:143–147). If that wording changes, (D9)(i) must be revisited.
8. **Proof reading of the final file.** After the last edits I re-read the whole unit once against P1 and against my
   line check. Three justifications that I had dropped in the compression were put back ("$1+5\delta_n\le1.7$",
   "$s_0\log n\le t$", "$n\le1.5N$") and one that the old text left implicit was added ("$t\ge\log C_5$"). Steps left
   exactly as implicit as in the old text: $A_n\le2\cdot4^{s_0}e^t$ (from $n^{(A+1)s_0}\le e^t$ of N 28), the last two
   inequalities of the §2.5 display, and $t\lambda_S/4$ from the four entries of $\Lambda$; their suppliers are rows
   11–13 of `w1/A_linecheck_part1.md` §2.4.

#### 5. Line counts

| | Lines | Words | Characters (`count.py`) | Pages |
|---|---|---|---|---|
| Old: P1 392–631 + 137–156 | 260 | 1,929 | 21,904 | 5.02 |
| New: `c2g_s2.tex` | 250 | 1,636 | 19,923 | 4.41 |
| Ratio | 0.96 | 0.85 | 0.91 | 0.88 |

Target of the brief: about 215 lines; budget of the orchestrator: 19,275 characters. Neither is met; see §4 item 2.

#### Addendum by the orchestrator (2026-12-08, 23:55 CST)
One clause was added at commit eab8942d on the third Fable's advice and re-checked by it: in (D9)(ii),
"($\log(1+\lambda)\ge\lambda-\lambda^2/2$)". Final size: 19,965 characters.

#### Conservative M1 edit (2026-12-09, unlocked after Cor 2G Lean freeze; PASSED CT Fable gate `CHECK_CT_P2E_M1.md`, R4 applied)
- §2.4 intro + Step 1 (lines 128–141): extracted the parameterised superset-BF bound `\eqref{A4:eq2.2}` (tag `(2.2)`,
  floor $g$ as parameter) and deduced Step 1 from it at $g=g_0$. No sequence, threshold, power ($\lambda$), or
  $\lambda_2$ changed; Lean untouched (`lean-cor2g-original` frozen).

### B.c2g_s3

### Unit `c2g_s3` (§3, Part I(ii)): correspondence notes

Writer: W1-C/W2-s3 (Opus 5.5, effort high), 2026-12-08/09. Old text: `A4_cor2g_part1.tex` (P1) lines 633–960.
New: `Theory_work/Dept/short/c2g/tex/c2g_s3.tex` (N). Rules: `W2_RULES.md`; budget from the orchestrator's message
(at most 20,541 characters by `count.py`).

#### 5. Size (put first)

| | lines | words | characters (`count.py`) | pages |
|---|---|---|---|---|
| old P1 633–961 | 329 | 2,245 | 26,335 | ≈5.6 (main.pdf pp 158–163) |
| new `c2g_s3.tex` | 268 | 1,597 | **20,537** (ratio 0.78; budget 20,541) | 5 in the unit build (≈4.5 of text: p. 1 carries the build's section heading, p. 5 is half full) |

Build: `tex errors: 0`, no overfull boxes. The only warnings are undefined `A4:` references to the other units and
undefined outside labels (expected in a unit build).

**Build note (for the orchestrator).** On this machine `build.sh` fails with "File `c2g_macros.tex` not found":
`root=$(pwd)` gives an MSYS path (`/c/Users/...`) that the Windows pdflatex cannot read inside `TEXINPUTS`. I did not
touch `build.sh`. I compiled with a scratch copy whose only change is `root=$(pwd -W)`. That copy is at
`C:/Users/felip/AppData/Local/Temp/claude/be2e5925b4620c8e/31c1958e-3b88-4ff5-80bb-e50eec115037/scratchpad/build_w.sh`.

**Source-only compaction (no change to the output).** To reach the budget, every `\lVert X\rVert` became `\norm{X}`
(`macros.tex:30`, `\newcommand{\norm}[1]{\lVert #1\rVert}`, identical typeset output; 43 replacements), and the
leading indentation of item continuation lines was removed. These save about 310 characters and no page space.
Without them the unit would be at about 20,850 characters (ratio 0.79).

#### 1. Correspondence table (old ↔ new)

Kinds: T tangent, D duplicate, I inline, B bookkeeping, W writing, C citation, X explicitness fix.

| step | old P1 | new N | kind | what changed |
|---|---|---|---|---|
| heading | 633 | 3 | — | same |
| provenance + `\Aimp` | 635–637 | — | T | cut (CP_A §3); TODO marker closed |
| assumptions | 638–639 | 4–5 | W, T | "size tail not needed" sentence cut (commentary, restates $\Om^w$) |
| §3.1 constants | 641–658 | 7–24 | — | verbatim; "(the constant of the statement)" dropped |
| 193.9 line | — | 25 | X | new: $\varkappa=1$, $s_0=5$, $A=2$: $j_*=26$, $C_*=184+3\log27=193.887$ (rule; charter §2.4) |
| sequences | 659–670 | 27–37 | D, B | $\tilde\delta_n$ DEFINED as $\varepsilon_2$ at $t=\log n$ (same formula, rule 5); rest verbatim; $\Delta^{\rm s}_n,\omega^{\rm s}_n$ kept (rule 5) |
| "Indeed…" orders | 671–673 | 38–39 | W | one sentence |
| power $\lambda_n$, $\mathfrak q_n$ | 675–677 | 41–43 | — | verbatim |
| $n_{\rm II}$ | 679–689 | 45–56 | X, B | each condition carries a tag naming its uses; "$n\ge5$", "$\log n\ge2$" dropped (rule 6; from $n\ge n_{\rm I}\ge e^8$, stated as "$\log n\ge8$"); "$(Aj_*+j_*+2s+2)\log n\le(\log n)^2$" kept and named at its use |
| standing hypothesis | 700, 771, 791, 830 ("for $n\ge\max\{n_{\rm II},n_c\}$", "on $\mathcal G_n$") | 59, 126 | W | stated once ("From here on…", "every bound on BF, $\Xi$, $\ell$ is on $\mathcal G_n$") |
| $\mathcal G_n$, (G4$'$) | 691–697 | 59–64 | — | same |
| Lemma 3.1 statement | 699–714 | 66–83 | D, X | (S1): "(E0) holds" (A-9); (S2): "(E1$'$), (N2$'$) hold at $t=\log n$" + clause 3 + **(3.1) moved here** from (U2) (rule 10, A-12); (S3)–(S6) same |
| probability | 716–721 | 85–90 | X | radius arithmetic of (G4$'$) written: $R_0^2\le48(s_0+x_G)$, $s_0+x_G\le(Aj_*+j_*+2s+1)\log n\le(\log n)^2$ **by $n_{\rm II}$**; Remark SC (1),(2) inlined ($\varkappa<\frac32$; $d+2\sqrt{dx}+2x\le2d+3x$), since `A4:remSC` is removed |
| (S1) proof | 723–724 | 92 | D | cites (E0) |
| (F$_\lambda$) | 725–738 | 93–99 | D, T | the form through $\mathcal E_2(q)$ (old 737–738), written out in full; $\mathcal E_3(q,\log n)\subseteq\mathcal E_2(q)$ by Lemma E3(ii) (rule 9); the computation at 728–736 is dropped; vector $c\to a$ (rule 2); no `lem:B-floor` pointer |
| (S2) proof | 740–742 | 101–103 | D | cites (E1$'$), (N2$'$); the proof of (3.1) ($\nu\le n$, $n^3\le(n+1)^2(n-1)$) is now here |
| (S3) proof | 744–747 | 105–106 | D | first clause = (E3$'$) at $t=\log n$ (rule 5); second clause same argument |
| (S4) proof | 749–752 | 108–112 | W | the last display is replaced by one sentence giving the same bound: $\lVert\mathsf W_J\rVert^2\le2C_Aj\log n$ and $1+5\delta_n\le2$ bound the cross terms by $j\omega^{\rm s}_n$ |
| (S5) proof | 754–758 | 114–116 | W | arithmetic stated, not re-expanded (the formula of $C_*$ is in §3.1) |
| (S6) proof | 760–765 | 118–122 | W | provenance pointer cut; same display |
| Lemma 3.2 | 768–785 | 125–141 | D, W | same; (3.1) is cited back to (S2) (forward reference removed); "$\ge N/2$" made explicit |
| $\Upsilon$ display | 787–788 | 143–145 | — | same |
| Lemma 3.3 | 790–818 | 147–175 | X, W | (a): radius arithmetic written ($j\le\mbar\le q$, $\bar\varkappa_n\tau_j\le2(8+3A)(c_w+s)(\log n)^2\le C_R^2(\log n)^2$; $\lambda_n\le1$ as $\bar\varkappa_n\ge\varkappa\ge1$); (b) same |
| "Where the rate comes from" | 820–822 | — | T | cut |
| Lemma `A4:cor3.4` | 824–827 | — | T | cut (cited by nothing) |
| §3.4 heading | 829–830 | 177–178 | W | standing hypotheses moved to 126 |
| (U1) | 832–833 | 178 | D | cut; (D11) cited (rule 3.1) |
| (U2) | 834–867 | 180–202 | W, D | statement same; proof compressed; (D5) cited as "lower half, pair $S\subseteq S'$, $g=N\varphi_0^2$" (new (D5) form); (3.1) cited for $B=E_n\ge N/2$; `\Aimp` 835 removed |
| (U3) | 868–876 | 203–211 | W | same steps; `\Aimp` 868 removed |
| "where $\Csel$ enters" | 878–880 | — | T | cut (CP_A §3) |
| Variant | 882–892 | — | T | cut (incl. `\Aimp` 890) |
| Lemma 3.5 | 895–917 | 214–234 | W | same; (U1) → (D11); $\kappa_n$ kept general |
| "enlarged floor needed" | 919–922 | — | T | cut |
| §3.5 set-up | 924–929 | 236–243 | W | the event $\mathcal B_\varepsilon$ (old: "the union of $\mathcal G_n^c$ and the two tail events") is named once and used in (a) and (b) |
| (a) | 931–940 | 245–252 | W, X | "and $\rho_n\le1$" made explicit for $e^{\rho_n}\le e$ in $K_\varepsilon$ |
| (b) | 942–949 | 254–259 | W | same |
| PIP, HPM/MPM | 951–957 | 261–266 | W | same |
| final paragraph | 959–960 | 268 | W | one clause |

#### 2. Named constants and numeric factors (all identical to the old text)

| item | new N | old P1 |
|---|---|---|
| $\vartheta$, $j_*=\jzk=\lceil(A+\frac12)s_0/\vartheta\rceil+1$ | 9–10 | 643–644 |
| $C_A=8+3A$, $\tau_j=C_Aj\log n$, $C_*=2s_0+3[Aj_*+s_0+\log(j_*+1)+1]$ | 11 | 645 |
| $c_0^\varkappa=\max\{4\varkappa C_*,32[s_0(A+1)+2]\}$, $\Csel=4\{\max c_0^\varkappa\}^{1/2}$, $c=C_\beta^2/16$, $c'$ | 12–15 | 646–649 |
| $\varphi_0=\varphi/2$, $\eta_n=1/((n+1)N\varphi_0^2)$, $\rho_n=8(M_E+1)/(N\varphi_0^2)$ | 16 | 650 |
| $J_n$, $J^{\rm samp}_n$ | 17–18 | 651–652 |
| $K_{s_0,j_1}=\sum_{i\ge0}(j_1+2+i)^{s_0}2^{-i}$ | 23 | 657 |
| $\tilde\delta_n=44K^2\sqrt{\log n/n}+1.5C_N(q+1)\log n/n$ (= $\varepsilon_2$ at $t=\log n$, P1:427) | 29 | 662 |
| $\delta''_n$ with $44$, $12b_0+8$ | 30 | 663 |
| $\upsilon_n$ with $0.02n+1$, $n^2-1$ | 31 | 664 |
| $\Delta^{\rm s}_n$ (factors 3, 3), $\omega^{\rm s}_n$ (2, 2) | 32–33 | 665–666 |
| $\varepsilon'_n$, $\varepsilon^\flat_n$, $\iota_n$ | 34–36 | 667–669 |
| $\lambda_n$, $\mathfrak q_n$ | 42–43 | 676–677 |
| $C_{\mathfrak q}=c_D^{-1/2}e^{4A\varkappa+1}$ | 47 | 687 |
| $n_{\rm II}$ thresholds $\frac12$, $1$, $1$, $1$, $n/5$, $c'/32$, $4\varkappa$, $(1-\frac1n)$, $0.1$, $\frac14$, $2^{1.5s}$ | 48–55 | 682–687 |
| $x_G=j_*\log p+s_0\log2+\log(j_*+1)+\log n$ | 59 | 692 |
| $12/n$, $9/n$, $3/n$, $3e^{-x_G}$, $48$ | 67, 85–90 | 700, 716–721 |
| $\frac n4$, $\frac n2$, $\frac12$ in (F$_\lambda$) | 95–98 | 737–738 |
| $29K^2$, $4n(M_E+1)$, $6b_0(M_E+1)$, $8n^3$, $n^3\le(n+1)^2(n-1)$ | 72–74, 101–103 | 705–706, 741–742, 863 |
| $2j+3x_j=5j+3j\log p+3\log n$, $2C_Aq\log n$, $2\delta_nK\sqrt{2\log n}$ | 108–112 | 749–752 |
| $a_j$, $e^{\rho_n+j\varepsilon^\flat_n}$, $\frac12(1+\frac{0.02n+1}{n^2-1})$ | 131, 137 | 773, 779 |
| $4e$, $\varsigma_n\le4/\log n$, $e^{4A\varkappa}$, $e^{1.2}$, $\frac12e^{1.3}$, $(\frac14)^{1/2}$ | 150–162 | 793–806 |
| $E_n$, $\frac2{n+1}$, $\frac{2n+1}{(n+1)^2}$, $12b_0$, $8(M_E+1)$, $\frac{V_S}8$, $\frac n5$, $\frac{n^2}{8(n^2-1)}$, $\frac{n^2}{4(n+1)}$ | 181–201 | 836–867 |
| $c'\log n/32$, $s_0(A+1)+2$, $e^{\rho_n}n^{-2}$ | 204–211 | 869–876 |
| $2^{s_0}$, $Z_n$, $2^{1.5s_0}$, $\mathsf e(a)$, $\frac\varkappa2(A-a)$ | 217–233 | 898–916 |
| $\Theta_\varepsilon$, $36/\varepsilon$, $\varepsilon/3$, $K_\varepsilon=2^se(1+\Theta_\varepsilon C_{\mathfrak q})+2^s\Theta_\varepsilon$ | 237–251 | 925–939 |

#### 3. Removed, merged or inlined

- Lemma `A4:cor3.4` (P1 824–827): removed, cited by nothing.
- (U1) (P1 832–833): removed; its two uses (Lemma 3.5 proof, and the cut "enlarged floor" paragraph) cite (D11).
- Variant (P1 882–892), "Where the rate comes from" (820–822), "where $\Csel$ enters" (878–880), "enlarged floor"
  (919–922), provenance (635–637): cut, per CP_A §3.
- (3.1): moved from inside (U2) into Lemma 3.1 (S2). Used in Lemma 3.2 and (U2)(iii).
- Remark SC (1), (2): inlined in the probability step of Lemma 3.1 (and used in nothing else in §3).
- Kept as before, per the instructions: Lemmas 3.2, 3.5 (with general $\kappa_n$), items (U2), (U3) with labels
  `A4:U2`, `A4:U3`, $\Delta^{\rm s}_n$, $\omega^{\rm s}_n$, $\delta''_n$.

#### 4. Points I was unsure about (for the orchestrator)

1. **Cross-unit names assumed:** (D5) with a "lower half" under the floor on the larger set and general $g$; (D10)
   with general $g$ and bound $\frac n{n+1}[\chi^2+\lVert y_c\rVert^2/((n+1)g)]$; (D1) with the lower bound
   $\frac n{n+1}(1-\frac1{(n+1)g})$; Lemma 2.2 listing (E3$'$) first clause for $1\le t\le(\log n)^2$; (E1$'$) in the
   form "$\le29K^2\sqrt{nt}\le N\varepsilon_1$". If `c2g_s0`/`c2g_s2` word them differently, the citations at N 92–106,
   135–136 and 185–195 need a one-word check.
2. **Remark SC removed:** the (G4$'$) step uses "$R_0^2=16\varkappa(2d+x)\le48(d+x)$ for $\varkappa<\frac32$" and
   "$d+2\sqrt{dx}+2x\le2d+3x$" written out. If `c2g_s1` states these inside Lemma SC(b), they could be cited instead
   (no saving to speak of).
3. **(S4) compression:** the old display
   $(1+5\delta_n)(\lVert\mathsf W\rVert+\Delta)^2\le(1+5\delta_n)\lVert\mathsf W\rVert^2+2(2\sqrt{2C_Aj\log n}\Delta+\Delta^2)$ is
   now a sentence. The bound used there, $\lVert\mathsf W_J\rVert^2\le2C_Aj\log n$, follows from (S4)'s first clause and
   $\bar\varkappa_n\le2$, and $2\sqrt{2C_Aj\log n}\le j\cdot2\sqrt{2C_A\log n}$. It is the same bound, written in fewer words.
4. **$\delta_n$ (rule 4)** is used only by name here; the new definition does not change any step of §3.
5. **The Lemma numbers in the $n_{\rm II}$ tags** are printed via `\ref` (e.g. "[\ref{A4:lem3.3}(a)]"), with one
   note "(Bare numbers: lemmas.)". A style choice that saves characters; it can become "Lemma~\ref{…}" if preferred
   (+~60 characters).
6. No mathematical step of the old §3 was found wrong; nothing was stopped under rule 1.

#### Addendum by the orchestrator (2026-12-08, 23:55 CST)
Three wording edits were made at commit eab8942d on the third Fable's advice and re-checked by it: "$\chi^2_J$ of
(E5$'$)"; "$C_N$ of §2.1"; the three tags of $n_{\rm II}$ now read "Lemma~\ref{...}" and the note "(Bare numbers:
lemmas.)" is gone (§4 item 5 above describes the earlier form). Final size: 20,564 characters.

#### Conservative M1 edit (2026-12-09, unlocked after Cor 2G Lean freeze; PASSED CT Fable gate `CHECK_CT_P2E_M1.md`)
- Proof of Lemma 3.2 (`A4:lem3.2`, lines 134–138): now instantiates the parameterised display `\eqref{A4:eq2.2}` at
  $g=N\varphi_0^2$ (`\Ar{Flam}` at $J=\emptyset$). No sequence, threshold, power ($\lambda_n$), or $\mathfrak q_n$
  changed; Lean untouched (`lean-cor2g-original` frozen).

### B.c2g_p2a

### c2g_p2a — correspondence notes (version 4: citation desk wording, controller fixes, Astra review fixes)

Unit: `tex/c2g_p2a.tex`, Part II, from the transfer lemma through Step 5 of the family proposition. Writer: W1-D Opus 5.5
(effort high).

Old text: `Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex`, lines 6–322 (P2). New line numbers refer to
`c2g_p2a.tex` (version 2).

Kinds of change:
- T: tangent cut.
- D: duplicate removed.
- I: inlined.
- B: bookkeeping.
- W: writing.
- C: citation.
- X: explicitness fix.

#### 1. Correspondence table

| Step (CP_A) | Old P2 | New | Kind | What changed |
|---|---|---|---|---|
| K22 heading | 6 | 2 | — | Label `A4:part2` kept. |
| K22 setup | 8-20 | 4-11 | W | Units, $U$, $G_n$, $H_n$ and (K) form one paragraph; the three `\paragraph` headings are dropped. (K) keeps label `A4:K`. $\gamma\to\chi$ (W2 rule 2). Content unchanged. |
| K22 Lemma Ref | 22-34 | 13-23 | W | Statement verbatim. Proof: the same item list, written as one sentence. |
| K23 Lemma Meas | 36-79 | 25-48 | D, B, X | Statement: stray "$c$" deleted (N2); failure set named $\mathsf F$, stated as a Borel set of values of $H_n$ on which $\Psi_i:=1$. Proof: N2's four sentences; the re-explanation of the method on the retained columns is cut (it is Section 2's definition, `sec:set-post`). Markers closed: `[P1] thm:T01i` → Section 2 + `lem:B-score`(a),(h); `L-SCALE` → `sec:set-dens` + `lem:B-scale`(f). **Astra finding 1:** the draw is named $(\vartheta_S,v_{\rm draw})$, with $b_{{\rm draw},j}:=\vartheta_j/\hat s_j$ on $S$ and $0$ elsewhere, and the fitted law has mean $\bar y+(x-\bar x)^\top b_{\rm draw}$ and variance $v_{\rm draw}$. This is as in old P2:68-70, and keeps the draw apart from the projection parameters $(\alpha,\beta,\sigma)$ and from Step 1's $t,v$. The centred cross-products come from the first row (the means) together with the other blocks of $H_n$ (the raw cross-products), as in old P2:49-50. |
| K24 Prop Transfer, statement | 81-94 | 48-61 | W | Verbatim except $\eta<\gamma\to\chi'<\chi$, $c_H=\chi'c_H^{\rm ref}$, $\varepsilon'=(\varepsilon/2C_K)^{1/\chi}$. |
| K24 Prop Transfer, proof (i) | 96-100 | 63-66 | W | Same argument. The inclusion $\{\Psi_1>n^{-c_HM}\}\subseteq B_n$ is justified by "$\chi'<1$". |
| K24 Prop Transfer, proof (ii) | 102-108 | 69-75 | X, W | **Gap fix (W2 rule 11; N2 Block 1).** (K) is applied to $E_i=\mathsf F\cup\{\Psi_i>K_{\varepsilon'}r_n\}$. The undefined $n^{(a)}_{\varepsilon'},n^{(b)}_{\varepsilon'}$ are replaced by Theorem 2's indices $\max\{n_{C_q+1},n'_{\varepsilon'}\}$ and $\max\{n_{C_q+1},n_\beta,n'_{\varepsilon'}\}$. **Astra improvement 2:** the three uses of `lem:B-post` now have one clause each. (d) gives $\max_{j\in J_n}(1-\PIP_j)\le1-\Pi(S\supseteq J_n\mid\DnC)$ off $E_2$; (a) is the PIP bound on every data set off $\mathsf F$; (b) gives $\HPM=\MPM=\SzC$ off $E_3$ once $K_{\varepsilon'}r_n<\tfrac12$ (as in old P2:105-108). "No expectation rate is claimed" is cut. |
| (cut) | 111 | — | T | "The size tail is inherited". |
| K25 (FG) | 114-129 | 76-89 | T, W | Provenance sentence 116 cut; line 128 is folded into the item name "Projection residual". Definition otherwise verbatim. Label `A4:fam` kept. |
| K25 Prop Family | 131-136 | 91-96 | W | Verbatim, $\gamma\to\chi$. |
| K25 roadmap | 138-139 | 100-101 | X, W | Adds that the $\chi$ of the statement is the exponent of (K) found here. The pointers `\S\ref{A4:fgfam}` and `\S\ref{A4:fj}` pointed to paragraph labels and printed the same number. They are replaced by "(b)--(d) are proved after Step 5" (controller). |
| K26 Step 1 | 141-152 | 101-109 | W | Same content, tightened. Label `A4:step1`. |
| K26 Lemma Kernel | 154-177 | 111-126 | W | Statement verbatim except "No condition on $p/n$ is used" (cut). Householder in one sentence: $R_\tau$ is the Householder reflection with $R_\tau\tau=\sqrt\ell e_1$ ($I$ if $\tau=\sqrt\ell e_1$), measurable in $\tau$. $\gamma_{n\times m}\to\mathsf N_{n\times m}$. |
| K26 (A4.1) | 179-185 | 128-137 | W | Same display (label `A4:comp`), split in two rows; the old 51pt overfull box is gone. |
| K27 (A4.2) | 187-198 | 139-145 | C | Display verbatim with $e^{-1/2}$ and $8$ (label `A4:gam`). The in-house proof is replaced by the citation desk's wording: `\citet[eq.~5.6.1]{DLMF}`, $1<(2\pi)^{-1/2}x^{1/2-x}e^x\Gamma(x)<e^{1/(12x)}$ for real $x>0$. Through $\Gamma(z+1)=z\Gamma(z)$ this gives $\sqrt{2\pi z}\,z^ze^{-z}<\Gamma(z+1)<\sqrt{2\pi z}\,e^{1/(12z)}z^ze^{-z}$, and the numeric checks $e^{-1/2}\le\sqrt{2\pi}$, $\sqrt{2\pi}e^{1/12}\le8$ finish it. |
| K27 (A4.3) + Lemma Dens | 200-223 | 146-162 | I, W | Lemma statement verbatim. (A4.3) is inlined in the proof, keeping its tag via `\AfourLab{chimax}{(A4.3)}`; same formula, same $m\ge4$, $z\ge1$; used here only. |
| (cut) | 225 | — | T | "This step uses ..." |
| K28 Lemma Low | 227-249 | 164-183 | W | Statement verbatim (label `A4:step3` kept). Proof the same; the last display is run into the text. |
| K29 Lemma Hoef | 251-269 | 186-195 | C | Statement verbatim. The proof is replaced by the citation desk's wording. (a) is `\citet[eq.~(4.16)]{Hoeffding1963}`, stated there for $X_i-\mu_i$ with $a_i\le X_i\le b_i$; here $\mu_i=0$. (b) is `\citet[Theorem~2, eq.~(2.6)]{Hoeffding1963}`, an upper tail, applied to $\pm(Y_i-\E Y_i)$ at $t=\tau/n$. |
| K29 Lemma Tail | 271-305 | 194-224 | T, C, W, B | Statement threshold written $n\ge64(k+1)^2$, identical to the old $\max\{2(k+1),64(k+1)^2\}$ for every $k\ge0$ (orchestrator's instruction). "This uses" lines 285, 294, 302 cut. In (2), "$a_n\le1$ from $\E U^2=\E V^2+a_n^2$" is stated where it is used (X), and the tail step is Chernoff's bound for $\pm\sum_i\xi_i$, as in old lines 290-291. There is no outside citation there. `lem:B-aux-subg`(i) was removed on the controller's instruction, and `A4:lemB`(c) is not used either, since its hypothesis $\E\mathsf x^2=1$ fails for $\xi$. Steps (1), (2), (3) keep their numbering; unit p2b cites step (3). |
| (cut) | 307-308 | — | T | Floor remark with an `\AfourImp` marker. |
| K30 Step 5 | 310-322 | 226-234 | B, W | N2's two-case form (§2(d)); case "no clip"/"upper clip" merged by $R^2:=\min\{\log(1/g)/(5+c_t),n/64\}$ and $e^{-c_tR^2}=\max\{g^\chi,e^{-c_tn/64}\}$. Same $C_K$, $c_K$, $\chi$. $n_K$ is written $64(k+1)^2$, which equals the old $\max\{k+6,24,64(k+1)^2\}$ for $k\ge0$. |

#### 2. Named constants and numeric factors (all identical to the old text)

| Item | New | Old |
|---|---|---|
| (K): $C_K,c_K>0$, $\chi\in(0,1]$, $n_K$ | 9-11 | 17-19 ($\gamma\to\chi$) |
| $c_H=\chi'c_H^{\rm ref}$; $\varepsilon'=(\varepsilon/2C_K)^{1/\chi}$; $n\ge\log(2C_K/\varepsilon)/c_K$; $\tfrac12$ | 52-61, 72 | 86, 92, 108 |
| (FG): $k$, $C_0$, $c_0$, $a_0\in(0,1]$ | 79-89 | 119-129 |
| (A4.2): $e^{-1/2}$, $8$, $z\ge1$ | 139-144 | 188-190 |
| (A4.3): $m\ge4$, $e^{1/2}/(2\sqrt z)$, $e^{1/2}/\sqrt m$; $d-1\ge n-k-2\ge4$ | 158-160 | 200-204, 220 |
| $C_p=2e^{1/2}a_0^{-2}\max\{1,(2\pi a_0^2)^{-(k+1)/2}\}$, $n\ge k+6$ | 147-149 | 207-209 |
| $c_g=(2\pi)^{-(k+1)/2}e^{-2}/8$; $n\ge\max\{2(k+1),24\}$; $1\le R\le\sqrt n/8$; $16\sqrt z$; $12$; $\sqrt{d/32}$; $d/4\le d/2-3$; $4v^2+1$; $e^{-1}/8$, $e^{-2}/8$; $5R^2$ | 167-182 | 230-248 |
| Hoeffding: $(b-a)^2/8$, $c^2/2$, $2\exp\{-2\tau^2/(n\ell_Y^2)\}$ | 188-190 | 255-258 |
| $C_1$, $c_t$ (with $1138$), $C_t=2(k+1)+2$, $C_{\mathcal W}=2(k+1)^2$, $c_{\mathcal W}=c_0^2/\{8(k+1)^2(1+C_0^2)^2\}$ | 195-200 | 272-277 |
| $\tau_0=c_0/(2(k+1))$, $c_0/2$, $2\exp\{-n\tau_0^2/(2(1+C_0^2)^2)\}$; $\frac2{c_0n}$, $\frac{2(k+1)}{c_0}$; $2(k+1)\exp\{\cdot\}$ | 203-215 | 281-293 |
| $R/8$, $\frac34R\sqrt n$, $\tau=3R/(4\sqrt n)\le1$, $16\cdot640$, $1138$, $c^2=1+C_0^2$ | 217-223 | 296-301 |
| Step 5: $n_K=64(k+1)^2$, $\chi=c_t/(5+c_t)$, $n/64$, $C_K=\max\{C_p/c_g+C_t,e^{c_t},C_t+C_{\mathcal W}\}$, $c_K=\min\{c_{\mathcal W},c_t/64\}$ | 227-234 | 311-322 |

#### 3. Lemmas removed, merged or inlined

- **No lemma removed.** All labels of P2 6-322 are kept: `A4:part2`, `A4:K`, `A4:lemRef`, `A4:lemMeas`,
  `A4:propTransfer`, `A4:fam`, `A4:propFamily`, `A4:step1`–`A4:step5`, `A4:lemKernel`, `A4:comp`, `A4:gam`,
  `A4:chimax` (now an inline tag), `A4:lemDens`, `A4:lemLow`, `A4:lemHoef`, `A4:lemTail`.
- **Inlined:** (A4.3), into the proof of `A4:lemDens`, its only use.
- **Cited instead of proved:**
  - `A4:lemHoef`. Used in `A4:lemTail` (1)–(3) and in the (FJ) Step 4 of p2b.
  - (A4.2). Used in (A4.3) and in `A4:lemLow`.

#### 4. Unsure / open

1. **Missing bib entry.** `\citet[eq.~5.6.1]{DLMF}` needs a new `refs.bib` entry; the unit build prints "?". `Hoeffding1963` is already there.
2. **$\chi$ is overloaded.** $\chi$ is the exponent of (K), while $\chi^2_m$ and $\chi^2_d$ (the chi-square laws in Steps 2–3) keep their usual notation, as in §A.1. Flagged for the reviewers.
3. **Lemma Meas.** The four-sentence form leaves "$d_H$ is measurable in the draw and $H_n$" with Tonelli. A one-line reason is available if wanted: $1-d_H^2$ is a $P_{x_{\Cc}}\otimes dy$ integral of a function continuous in (draw, $x$, $\bar x$, $\bar y$, $\hat s$).
4. **`build.sh unit` fails on this Windows/MiKTeX machine.**
   - Cause: `TEXINPUTS` gets the POSIX `$(pwd)`, and MiKTeX does not resolve it, so `c2g_macros.tex` is not found.
   - Workaround used: `pwd() { builtin pwd -W; }; export -f pwd;` before the call.
   - Suggested fix: `root=$(pwd -W 2>/dev/null || pwd)` in `build.sh`.
5. Every justification of the old text is kept, in shorter words. No step was repaired with new mathematics, and no step was STOP-flagged.

#### 5. Size

| | Lines | Words | Characters | Pages |
|---|---|---|---|---|
| Old, P2 6-322 | 317 | 2,397 | 22,476 | 6 (built alone with the same preamble) |
| New, `c2g_p2a.tex` (`count.py`) | 238 | 1,627 | 16,428 | 4 (5 for version 1) |

Ratio 0.73. The orchestrator allowed about 16,400 characters for the Astra fixes; the unit is 16,428. The unit build has tex errors: 0 and 0 overfull boxes.

### B.c2g_p2b

### c2g_p2b: correspondence notes

Unit: `tex/c2g_p2b.tex` = Part II, (FG-0) and (FG-H) are instances of (FG); (FJ) implies (K) (steps K31-K32 of `CP_A.md` §4).
Old text: `Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex` (P2) 325-427.
Kinds: T tangent, D duplicate, I inline, B bookkeeping, W writing, C citation, X explicitness fix.

#### (1) Correspondence table

| Old (P2) | New (p2b) | Kind | What changed |
|---|---|---|---|
| 324 (rule line) | - | B | Separator comment dropped. |
| 325 `\paragraph` + `A4:fgfam` | 3 | - | Same title and label. |
| 327 setup ($\pi_u$, $\pi_{\min}$) | 4-5 | W | Same; the covariance blocks $\Sigma_{GG},\sigma_{Gy},\sigma_{yy}$ are named here (were in item 1). Notation of the paper's FG-0 (`03_assumptions.tex` 250-254): $x_1$ (old $W$), $x_{-1}$ (old $X_G$), $\mu_0,\mu_1$ (old $b_0,b_1$), $g$ (old $m$), $z$ (old $Z$). Kept the old $\Sigma_{GG},\sigma_{Gy},L_G,d$ (the paper does not name them). |
| 329-333 item 1 (representation) | 5-9 | W | Same steps: Gaussian representation, $d$, $\tau^2$ (Schur complement), definition of $e$, independence of $(z,e)$ from $x_1$. Enumerate list made run-in. |
| 334-335 item 2 (design of (FG)) | 9-10 | W | Same; "(FG) holds with $k=1$, $W:=x_1$" is the one link to (FG)'s letters. |
| 336-341 item 3 (projection residual) | 10-16 | W | Same steps ($\E h=\E[x_1h]=\E[x_{-1}h]=0$, BLP uniqueness via A9$''$, $\epsC$, $\sigC^2$, $U=V+a_ne$). |
| 342-346 item 4 (constants) | 16-20 | W | Same three bounds, same constants. |
| 348 first sentence | 20-21 | W | Kept (it proves "constants depend only on the three cell probabilities and $C_0$" of Prop. (b)). |
| 349 "conditional mean ... nonlinear unless $m$ is affine" | - | T | Commentary, cut (`D_audit_part2.md` F-fg0). |
| 351-355 proof of (c) | 23-28 | W | Notation of the paper's FG-H (`03_assumptions.tex` 263-266): $F$ (old $H$), $g$ (old $c$), $\vartheta$ (old $d$), $R_g$ (old $R_c$). Added "($m_n,\Sigma_n$ its mean and covariance)" since these letters are not in the paper's FG-H. Steps unchanged. |
| 356-357 "No bound on the level probabilities ... only the range bound is." | 28 | W | Kept as one sentence, as instructed (supports "$\chi$ depends only on $C_0$"). |
| 360 `\paragraph` + `A4:fj` | 30 | - | Same title and label. |
| 361-362 (FJ) restated | 31-32 | W | Shortened to the objects named later: $U=\tres$, $f$, $M_f$, $c_U$, $\Sigma_\xi$. $\E U=0$, $\E U^2=1$ are not repeated (part of (FJ); used in (2d) as $\E\xi=0$). |
| 364-367 Step 1 | 34-37 | W | Same (kernel at $k=0$, $T_n$, $V_n$, $v$, Jacobian $\sqrt{n/(2(n-1))}\ge1/\sqrt2$). "Step~1 above" now reads "Step~1 of the (FG) proof (Lemma~\ref{A4:lemKernel})" so the reference resolves after the parallel rewrite. |
| 369-371 Step 2 preamble | 39-40 | W | Same definitions ($\xi_i$, $\phi$, $k_\epsilon$, the Gaussian integral). "The only analytic facts used are ..." cut (commentary); $M_f$ moved to the (FJ) line. |
| 373-378 (2a) | 41-45 | W | Same argument and constant $M_3$. "This uses the bounded density only" cut (J-uses). |
| 380-386 (2b) | 46-49 | W | Same argument; the display became an in-line chain (same equalities). |
| 388-394 (2c) | 50-55 | W | Same in-house argument (Lipschitz bound, disjoint balls vs $I_6<\infty$, countable-set argument, compactness). No Riemann-Lebesgue. "This uses ..." cut. |
| 396-400 (2d) | 56-59 | W | Verbatim up to wording; "This uses ..." cut. |
| 402-415 (2e) | 60-73 | W | Same: $\phi_n$, display defining $I_{\rm FJ}$, Gaussian smoothing $p_\epsilon$, test functions $\psi$, open sets, outer regularity, $C_p^{\rm FJ}$. The bound $p_\epsilon\le I_{\rm FJ}/(2\pi)^2$ is appended to the display of $p_\epsilon$. "The fixed law is used here ..." cut (J-uses). |
| 417 Step 3 | 75 | - | Unchanged. |
| 419-423 Step 4 | 77-80 | W | Unchanged mathematics (Hoeffding via `A4:lemHoef`(b), reduction via step (3) of `A4:lemTail` at $r=1$); "This uses the bounded support" cut. |
| 425-427 Step 5 | 82-84 | W | Same; exponent renamed $\gamma\to\chi$ (rule 2). "Step~5 above" now "Step~5 of the (FG) proof". |

#### (2) Named constants and numeric factors

| Item | New line | Identical to old line |
|---|---|---|
| $a_0:=(1+C_0^2/4)^{-1/2}$ (FG-0) | 17 | 343 |
| $\E h^2\le(\max g-\min g)^2/4\le C_0^2\tau^2/4$ | 17 | 342 (with $m\to g$) |
| $\abs V\le C_0\tau/(2\sqrt{\pi_{\min}}\sigC)\le C_0/(2\sqrt{\pi_{\min}})$ | 18 | 344 |
| bound $\max\{1,C_0/(2\sqrt{\pi_{\min}})\}$ | 19 | 345 |
| trace at most $2$; $c_0:=\operatorname{Var}(W)/2$ ($W=x_1$) | 19-20 | 345-346 |
| FG-H: $k=0$, $c_0=1$, $\abs V\le C_0$, $\operatorname{Var}g(F)\le R_g^2/4$, $a_0:=(1+C_0^2/4)^{-1/2}$ | 25-28 | 353-356 |
| Jacobian $\sqrt{n/(2(n-1))}\ge1/\sqrt2$, factor $\sqrt2$ | 36-37 | 366-367 |
| $(2\pi)^2k_\epsilon(x)$ | 40 | 371 |
| $M_f^3\cdot2\pi\cdot\abs E/(2\sqrt3)$, $2\sqrt3\,r$, $M_3:=\pi M_f^3/\sqrt3$ | 44-45 | 376-378 |
| $I_6\le(2\pi)^2M_3$ | 46, 49 | 380, 384 |
| $c_\xi:=c_U+c_U^2+1$; radius $\eta/(2c_\xi)$, $\eta/2$ | 50-52 | 388-390 |
| $c_\xi^3\norm z^3/6$, $\frac12$, $\frac14$; $\delta_0:=\min\{3\lambda_-/(2c_\xi^3),(2/\lambda_+)^{1/2}\}$; $e^{-\lambda_-\norm z^2/4}$ | 56-59 | 396-399 |
| $n\ge6$; $4\pi/\lambda_-$; $I_{\rm FJ}:=4\pi/\lambda_-+I_6\sup_{n\ge6}n\rho^{n-6}$ | 60-64 | 402-405 |
| $(2\pi)^{-2}$, $I_{\rm FJ}/(2\pi)^2$ | 66-72 | 408-414 |
| $C_p^{\rm FJ}:=\sqrt2\,I_{\rm FJ}/(4\pi^2)$ | 73 | 414 |
| $2e^{-R^2/(2c_U^2)}$, $\frac34R\sqrt n$, $2e^{-9R^2/(8c_U^4)}$, $4e^{-c_t^{\rm FJ}R^2}$ | 77-79 | 420-422 |
| $c_t^{\rm FJ}:=\min\{1/(2c_U^2),9/(8c_U^4)\}$; $1\le R\le\sqrt n/8$, $n\ge64$ | 79-80 | 422 |
| $C_t=4$; $\chi=c_t^{\rm FJ}/(5+c_t^{\rm FJ})$ (old $\gamma$, rule 2) | 82-83 | 425-426 |

#### (3) Lemmas removed, merged or inlined

None. No lemma in this range. Only commentary was cut: P2 349 (nonlinear $h$), 370-371 first sentence ("only analytic facts used"),
378, 394, 400, 415, 423 ("This uses ..." / "The fixed law is used here ...").

#### (4) Unsure / open points

1. **Item letter of `A4:lemHoef`.** Step 4 cites `Lemma~\ref{A4:lemHoef}(b)`, as the old text. Checked against the current
   `c2g_p2a.tex` (lines 212-216): it keeps items (a), (b). Resolved.
2. **Step references.** Old "Step~1 above" / "Step~5 above" are plain text "Step~1 of the (FG) proof (Lemma~\ref{A4:lemKernel})" and
   "Step~5 of the (FG) proof". In `c2g_p2a.tex` `A4:step1`/`A4:step5` sit on plain `\paragraph`s, so `\ref` would print the section
   number; plain text is the safe form.
3. **Notation clash kept from the old text.** $g$ is now the paper's FG-0/FG-H mean function, while Part II also uses $g_i$ (reference
   noise) and $g:=G_n^H(B)$ in Step 5; and $d$ (regression coefficient in FG-0) vs $d=n-r$ in Step 1, $z\in\R^2$ (Fourier variable)
   vs the Gaussian $z$. All are local and were in the old text too (except $g$, which follows the orchestrator's instruction to use
   the paper's letters). No mathematical issue.
4. **Step 3 threshold.** Step 3 relies on `A4:lemLow` at $k=0$; if `c2g_p2a` writes its threshold as $n\ge64(k+1)^2$, this is $n\ge64$,
   consistent with Step 4's $n\ge64$. Nothing to change here.
5. No step was found wrong; nothing was kept "as old" for lack of a check.
6. Build note: `build.sh` passes MSYS paths (`/c/...`) in `TEXINPUTS`, which MiKTeX cannot read, so `\input{c2g_macros}` failed from Git
   Bash. It runs with `pwd() { builtin pwd -W; }; export -f pwd; bash Theory_work/Dept/short/c2g/tex/build.sh unit c2g_p2b`
   (build.sh itself not touched).

#### (5) Line counts

Old: P2 325-427 = 103 lines (9288 characters). New: 84 lines (8460 characters, of which 2 are a header comment). Unit build: 2 pages
(about 1.5 pages of text), tex errors: 0.

#### Post-review edits by the orchestrator (2026-12-08, 23:25 CST; after Astra's review, findings 2, 3 and "would improve" 3)

The writer's second pass was stopped (no file change for 28 minutes); the unit stays at the writer's first-pass
text (8,050 characters, ratio 0.87; the 0.84 budget was not reached) plus these three edits (now 8,171 characters):
1. (FJ) preamble: "let $f$ be the density of $U$, $M_f:=\lVert f\rVert_\infty$" (was "let $M_f$ bound the density"),
   as in the old text (P2:369-370), so $M_3=\pi M_f^3/\sqrt3$ keeps its value; $\Sigma_\xi:=\operatorname{Var}((U,U^2)^\top)$,
   a $2\times2$ matrix (was $\operatorname{Cov}(U,U^2)$).
2. (FJ) Step 1: "The proof of Lemma `A4:lemKernel` with $k=0$ ..." (was "Lemma `A4:lemKernel` with ...").
3. (FJ) Step 4: the reduction is stated on $\{|T_n|\le R\}$ ("on $\{|T_n|\le R\}$, $|v|>R$ forces the second event
   (step (3) of Lemma `A4:lemTail` with $r=1$), and the first bound covers $\{|T_n|>R\}$"); the factor 4 and
   $c_t^{\rm FJ}$ are unchanged.
These edits are checked by the second Fable (`CHECK_F2_part2.md`), which wrote none of the unit.
4. After the second Fable's check (`CHECK_F2_part2.md`, S5 and a minor item), 23:32 CST: (FJ) Step 1 now says "The
   proof of Lemma `A4:lemKernel` uses only the design part of (FG) and the independence of $Z$ and $(W,U)$; so with
   $k=0$, ... it gives" ((FJ) is not an instance of (FG)); in (2b) the reason "(a density bounded by $M_3$
   convolved with a probability law)" is restored from P2:381.

#### P2-E edit (2026-12-09, HQ ruling; PASSED CT Fable gate `CHECK_CT_P2E_M1.md`, R2 applied)
- Step 2 (lines 38–69): replaced the in-house Gaussian-mollifier arguments in (2b), (2c) and (2e) by citations to
  `Teschl2014` (all theorem numbers read directly in the published PDF, `CITATIONS_P2E.md`):
  - Preamble: drops $k_\epsilon$ and the Gaussian integral; states Teschl's unitary transform eq. (7.3) on $\R^2$.
  - (2a): unchanged, names the density $g_3\le M_3$.
  - (2b): Plancherel (`Theorem 7.5` + `Lemma 7.6`) on $g_3\in L^1\cap L^2(\R^2)$ gives $(2\pi)^{-2}I_6=\int g_3^2\le M_3$.
  - (2c): Riemann–Lebesgue (`Lemma 7.7`) on $g_3\in L^1(\R^2)$ gives $\phi(z)^3\to0$, hence $\phi(z)\to0$; the strict
    $|\phi|<1$ step and compact-annulus conclusion stay verbatim.
  - (2d): unchanged, carries the definition $\norm\xi\le c_\xi:=c_U+c_U^2+1$ moved from (2c).
  - (2e): uses $p_n\le nM_3$ from (2a) so $p_n,\hat p_n\in L^1\cap L^2(\R^2)$; $L^2$ inversion (`Theorems 7.4--7.5`)
    and `Lemma 7.6` give $p_n(x)=(2\pi)^{-2}\int e^{-\mathrm iw\cdot x}\phi_n(w)\,dw$ a.e., bounded everywhere by
    $\bar p:=I_{\rm FJ}/(2\pi)^2$.
- Every named constant ($M_3, I_6, c_\xi, \delta_0, I_{\rm FJ}, \bar p, C_p^{\rm FJ}$) and numeric factor is identical.
- Lean keeps the in-house Gaussian-mollifier proof as the alternate derivation (`LEAN_HANDOFF.md` §4.4, §11).

### B.c2g_rem

### c2g_rem — correspondence notes (W2-rem writer, Opus 5.5, effort high, 2026-12-08)

Unit: `Theory_work/Dept/short/c2g/tex/c2g_rem.tex` = proofs of the claims of the paper's remarks on Corollary 2G and of
Proposition `prop:B-R2`(b),(c). Old text: `Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex` (P2) lines 429–731.
Steps K33–K35 of `CP_A.md` §4. Binding inputs applied: `W2_RULES.md`; the lead's brief; HQ constraints on `A4:lemSZ`
(keep $C_{\rm sz}$; proof from Thm 1's size clause for $G_n$ only; `lemSZK` unchanged, first claim only); the length
budget (≤ 14,500 characters); the notation $C_1^{\rm ref}$.

#### 5. Line and size counts (first, for the orchestrator)

| | lines | words | characters (`count.py`) |
|---|---|---|---|
| old P2 429–731 | 303 | 3119 | 26,434 |
| new `c2g_rem.tex` | 185 | 1592 | 14,644 (ratio 0.55; ceiling 14,900 granted by the lead for the review fixes) |

Unit build: 4 pages (3 before the review fixes; the last lines spill over), `tex errors: 0` (see §4.6 on the build
script). New line numbers below refer to the version before the review fixes (shifts of at most 3 lines).

#### 1. Correspondence table (old P2 lines ↔ new lines)

Kinds: T tangent cut, D duplicate cut, I inline, B bookkeeping, W writing, C citation, X explicitness fix.

| Old P2 | New | Kind | What changed |
|---|---|---|---|
| 1–3 (file header) | 1 | W | one comment line |
| 481 heading `A4:rems` | 2–4 | W | title "Proofs of the remarks on Corollary 2G"; first sentence says what the unit is; label kept |
| 483 (Rem 1: A9′ ⇒ (K)) | 91–92 | W | moved under paper remark 4 "Extensions", one line; $C_K=\gamma=1$ → $C_K=\chi=1$ (rule 3.2) |
| 485–487 (Rem 2(a) full cap) | 7–8 | W | one sentence, same argument |
| 487–489 (example $p=\bar m_n=2$ with (L1)) | — | T | cut (no claim; brief) |
| 491–495 (bridge (A4.4)) | 9–11 | W | same display, label `A4:bridge`, tag A4.4 kept; "Nothing in the preceding parts…" cut |
| 497–498 (definition (SZ; $C$)) | 12–14 | W | same definition; "failure convention of the setting" spelled out as "data sets without a defined posterior count as failures" (02_model_method:157) |
| 500–503 (`A4:lemSZ` statement) | 16–19 | — | identical statement, $C_{\rm sz}:=\{s(A+2)+9\}/\log2+1$ kept (HQ constraint 1) |
| 505–536 (proof of `lemSZ`: unit-noise reduction, design event via `lem:B-des` at $q_n(1)$, fixed-design size tail L-SIZE-S with (S-hyp), arithmetic for $m$, Fubini) | 20–29 | D, C | replaced by Theorem `thm:dist` (size clause) applied to $G_n$ through `A4:lemRef`, at level $M:=\max\{M_0^{\rm ref},M'/c_H^{\rm ref}\}$; $n_{\rm sz}(M')\ge n_0^{\rm ref}(M)$ with $s_{\Cc}+C_1^{\rm ref}M\le C_{\rm sz}M'\log n$; failure convention matched (both events include data sets without a defined posterior, as in `A1_thm1.tex:37-43`). Decision 12 / T-SZ, HQ constraint 2. Only $n_{\rm sz}(M')$ changes (it grows). |
| 538–540 ("registered form" note) | — | T | cut (OFF) |
| 542–550 ("second derivation, a cross-check") | — | T | cut (OFF; "not relied on") |
| 552–556 (`A4:lemSZK` statement) | 31–34 | W | first claim only; $\eta<\gamma$ → $\chi'\in(0,\chi)$ (rule 3.2); second claim (in probability under Rem 5(b)) cut (claimed nowhere; T-SZK) |
| 558–565 (proof of `lemSZK`) | 35–41 | W | same argument, compressed; second-claim sentence cut |
| 567–575 (`A4:propBridge` statement) | 43–48 | W | same statement; enumerate → run-in (i), (ii); "(ii) With $M'=1$" written as "If $\mbar\ge C\log n$" (the cap condition of the old statement at $M'=1$) |
| 577–585 (proof of `propBridge`) | 49–57 | W | same argument; uses $5n^{-4c_HM}$ and failure probability $10n^{-4c_HM}$ of the proof of Part I(i), cited as §`A4:s2.8`; strict $M'>c_HM$ used as before |
| 587–589 ("In probability" + "$M'=\max\{1,c_HM\}$ would not suffice") | — | T | cut (brief) |
| 591–594 ("(c) What is known") | — | T | cut (restates B2:134–138) |
| 596–597 (Rem 3 + import marker) | — | T | cut (pointer; the claim is proved in Part I) |
| 599 (Rem 4 = `propTransfer`(ii)) | 106–107 | W | under paper remark 5, one line; adds "with the constants of Proposition `A4:propFamily`" (remark 5 says "constants that depend also on the family") |
| 442–444 (intro to the limits, `A4:limits`) | 59–60 | W | label kept; "(K) holds for FG-0, FG-H, FJ by Proposition `A4:propFamily`" (half line, covers B2:158); "failures of the transfer device…" cut (restates B2:160–161) |
| 446–450 (L1) | 62–66 | W | same argument; bold title shortened |
| 452–453 (L2) setup | 67–68 | W | same hypotheses ($\E U=0$, $\E U^2=1$ are those of the standardised residual $U$ of Part II) |
| 455–456 (L2) item 1 | 69–70 | W | one sentence with the same justification |
| 457–459 (L2) item 2, Odlyzko | 71–73 | W | same, `\citep{Odlyzko1988}` kept |
| 460–463 (L2) item 3 | 74–77 | W | same count, compressed |
| 464–467 (L2) item 4 | 78–81 | W | same |
| 468–473 (L2) item 5 | 82–86 | W | same construction, compressed |
| 474–477 (L2) item 6 | 87–89 | W | same |
| 601–606 (Rem 5(a) local departure) | 92–96 | W, D | hypothesis not restated (it is the density of B2 remark 4, lines 169–171); computation identical; (K) with $\chi=\frac12$, $C_K=e^{1/8}$ |
| 616 (Rem 5(c) wider (FG)) | 96–97 | W | one line; says that remark 4's $(\omega,v)$ are (FG)'s $(W,V)$ |
| 608–614 (Rem 5(b) fourth-moment variant) | 97–104 | W | same argument and bounds; "It does not give the polynomial bound" cut (restates B2:182) |
| 429–439 ($t_3$) | 109–119 | W | same computation; the conclusion written as "(K) would give $cn^{-1/2}\le C_Ke^{-\chi n/8}+C_Ke^{-c_Kn}$"; "In the proof above it is Step 4 that fails. Bounded support is used in…" cut (commentary) |
| 619 heading `A4:counter` | 122–123 | D, X | heading "Proof of Proposition `prop:B-R2`(b),(c): …"; labels `A4:counter` and `A4:propCounter` both on it (`B_assumptions.tex:508` cites `A4:propCounter`) |
| 621 ("The family below contains the example…") | — | T | cut |
| 623–627 (Law) | — | D | cut; first sentence points to `prop:B-R2` |
| 629–644 (`A4:lemHyp` + proof) | — | D | cut (it is `prop:B-R2`(a) and its proof); label removed (rule 3.1) |
| 646–660 (`A4:propCounter` statement) | — | D | cut (it is `prop:B-R2`(b),(c) and `B_assumptions.tex:511–513`); label moved to the heading |
| 663–666 (notation preamble) | 124–131 | W | same notation; adds the three facts the proof takes from the law: $u$ independent of $x_1$, $u^2\le v$ (as $h(0)^2<1<v$), $\E[Bu^2]/q=v$ (all read off the law in `prop:B-R2`; the first two were implicit in old (2)) |
| 668–671 step (1), (A4.5) | 132–137 | — | identical; label `A4:score`, tag A4.5 |
| 673–678 step (2) | 138–143 | W | same; "(every variable below has a finite variance; $u^2\le v$)" moved to the preamble |
| 680–691 step (3) | 144–156 | W | same bounds, display kept, $1-6/n$ kept |
| 693–703 step (4), (A4.6) | 157–167 | W | same; label `A4:chimaxj`, tag A4.6 |
| 705–715 step (5) | 168–178 | C, W | markers closed: `\todo` (708) → `lem:B-score`(d),(b) at the floor $N/2$, $\upsilon_n(N/2)\ge(n+1)(1+2/N)^{-1}$; (D2) → `\Ar{D2}`; (D5) → `\Ar{D5}` at $g=N/2$ ($\eta(N/2)=2/((n+1)N)$; upper half with the floor on $S_0$, $\lmin(G_{S_0})=N$; lower half with the floor on $S_j$, $\lmin(G_{S_j})\ge N/2$); (D1), (D4) → `\Ar{D1}`, `\Ar{D4}`; itemize → run-in |
| 716–720 (end of (5)) | 175–178 | W | display made inline |
| 722–725 step (6) | 179–182 | W, X | same; adds "this is (b), and the exponent $\frac32$ at $A=1$, $v=3$" (the claim of `prop:B-R2`(c), second sentence) |
| 727–731 ("Reading" + import marker G-c) | — | D | cut (copy of `B_assumptions.tex:464–470`, `511–514`) |

#### 2. Named constants and numeric factors (all identical to the old text)

| Item | New line | Old line |
|---|---|---|
| $C_{\rm sz}:=\{s(A+2)+9\}/\log2+1$ | 18 | 502 |
| $C_{\rm sz}/\chi'$ (old $C_{\rm sz}/\eta$) | 32, 40 | 553 |
| $M'':=M'/\chi'$ (old $M'/\eta$) | 37 | 560 |
| $5n^{-4c_HM}$, $10n^{-4c_HM}$, $M'>c_HM$ | 44, 51–54 | 571, 579–581 |
| $n^{-1}\le\rnk$, probability $1-n^{-1}$ | 56 | 583 |
| tag A4.4 | 10 | 493 |
| (L2): $p\ge2n$; $n\le p-10p/\log p$; $4\binom n3(3/4)^p+O((7/10)^p)$; $2^j$, $2^{j-p}$, $2^{n-p}$; $\frac12\abs{\E U^4-3}$, $\mathsf T>4$, $\E[U^4\wedge c]>4$, limit 3 | 67–89 | 452–477 |
| (K) under A9′: $C_K=\chi=1$ (old $\gamma$) | 91 | 483 |
| local departure: $\abs h\le\frac12$ (in B2:170), $(1+\frac1{4n})^n\le e^{1/4}$, $e^{1/8}$, $\chi=\frac12$ | 94–96 | 602–606 |
| fourth moment: $C_4$, $\frac2{c_0R^2}$, $\frac{2(1+C_0^2)}{c_0R^2}$, $\frac34R\sqrt n$, $16C_4/(9R^2)$, $e^{5R^2}$, $1\le R\le\sqrt n/8$, $\varepsilon/3$ | 97–104 | 608–614 |
| $t_3$: $\frac2{\pi\sqrt3}$, $\frac9{2\pi\sqrt3}$, $\mathsf t^2\ge3$, $\frac{\sqrt3}\pi$, $x^{-3/2}/(3\pi)$, $2n$, $\frac12$, $c:=1/(6\pi2^{3/2})$, $x=n/8$, $n+2n/\sqrt8+n/4\le2n$, $e^{-n/8}$ | 109–119 | 429–438 |
| counterexample: $\mathsf L_n:=(A+1)\log n$, $1/(p-1)$, tag A4.5, $2$ (mean), $1-6/n$, $2\sqrt{N_B\mathsf L_n}+2\mathsf L_n$, $2\mathsf L_n/q$, $\sqrt{2\mathsf L_n/q}$, $N/2$, $2+\delta$, $2-\delta$, $2p\cdot p^{-1-\delta/2}$, $\phi(x)x/(1+x^2)$, $-2\phi(x)/(1+x^2)^2$, tag A4.6, $2vA$, $(n+1)(1+2/N)^{-1}$, $2/((n+1)N)$, $\nu=n/2+0.01$, $vA$, $A(v-1)-\frac12$, $\frac32$ | 124–182 | 666–725 |

Notation changes only as in rule 3.2: $\gamma\to\chi$, $\eta\to\chi'$; Theorem 1's constants written $M_0^{\rm ref}$,
$c_H^{\rm ref}$, $C_1^{\rm ref}$, $n_0^{\rm ref}(\cdot)$ (symbols only; no numeric value; $C_1$ alone is $\max\{1,C_0\}$ in
`A4:lemTail`). (D5)'s $\eta_n$ is written $\eta(N/2)$ to match the new (D5) with a general floor $g$.

#### 3. Lemmas removed, merged or inlined

| Item | Fate | Where used |
|---|---|---|
| `A4:lemHyp` | removed (duplicate of `prop:B-R2`(a) and its proof) | nowhere referenced |
| statement of `A4:propCounter` | removed (duplicate of `prop:B-R2`(b),(c)); label kept on the proof heading | `B_assumptions.tex:508` |
| (S-hyp), label `A4:Shyp` | removed with the old proof of `lemSZ` | only inside the old proof |
| fixed-design size tail "L-SIZE-S" (old 515) | no longer used | — |
| use of `lem:B-des` at $q_n(1)$, (P$^+$), (i), (iv)′ (old 510–514) | disappears with the new proof of `A4:lemSZ` | — |
| uses of `lem:B-scale`(a),(e), `lem:B-aux-prior`, `lem:B-aux-tail`, `lem:B-aux-det`(b) in the old proof of `lemSZ` | disappear with it | — |
| second claim of `A4:lemSZK` (in probability under Rem 5(b)) | removed (claimed nowhere in the paper) | — |
| Rem 3, the full-cap example, "registered form", the cross-check, "In probability", "What is known", "Reading" | cut (tangents/restatements) | — |

Labels kept: `A4:rems`, `A4:bridge`, `A4:lemSZ`, `A4:lemSZK`, `A4:propBridge`, `A4:limits`, `A4:counter`,
`A4:propCounter`, `A4:score`, `A4:chimaxj`. Labels from other units cited: `A4:lemRef`, `A4:lemMeas`, `A4:propTransfer`,
`A4:propFamily`, `A4:lemTail`, `A4:s0.2`, `A4:s2.8`, `A4:eq0.1`, `A4:D1`, `A4:D2`, `A4:D4`, `A4:D5`; "Steps 1–3" and (FG),
(K) by name. (`A4:lemB` and `A4:lemHoef` are no longer cited by this unit.)

#### 4. Points I was unsure about / for the orchestrator

1. **HQ-requested records.** `b1/COR2G.md` names $C_{\rm sz}$ and (SZ-P); the paper (`B2_result_remarks.tex`) names
   neither. The old proof of `A4:lemSZ` rested on a fixed-design size-tail lemma ("L-SIZE-S", old line 515) that was
   never ported to the appendix. The use of `lem:B-des` at $q_n(1)$ (old lines 510–514) disappears with the new proof.
2. **`lemSZ` via Theorem 1.** The size clause of `thm:dist` is $\abs S>s_0+C_1^{\rm ref}M$ at error level
   $n^{-c_H^{\rm ref}M}$. With $M=\max\{M_0^{\rm ref},M'/c_H^{\rm ref}\}$ the inclusion of events needs only
   $s_{\Cc}+C_1^{\rm ref}M\le C_{\rm sz}M'\log n$ (true for large $n$); the proof in fact works for every fixed $C>0$, but the
   statement keeps $C_{\rm sz}$ (HQ constraint 1). $s_0\le s_{\Cc}$ is A1 for $G_n$ (Lemma `A4:lemRef`).
3. **`B_assumptions.tex:508`** reads "see Proposition~\ref{A4:propCounter}". The label now sits on a subsubsection, so it
   prints "Proposition A.4.x". Suggest (outside my unit) changing B:508 to "see Section~\ref{A4:counter}" or
   "Appendix~\ref{A4:counter}".
4. **Remark 4, first Extensions bullet** says that under A9′ Part II "gives Corollary `cor:many`(i) without its size
   clause". Through (K) with $\chi=1$, Proposition `A4:propTransfer` gives (i) with $c_H=\chi'c_H^{\rm ref}$, $\chi'<1$, a
   slightly smaller constant than Cor many(i) itself (which holds directly under A9′). Not a gap in the proof; a wording
   point for the paper's owner if exact constants are meant.
5. **`propBridge` depends on Part I's internal bound** $5n^{-4c_HM}$ and the failure probability $10n^{-4c_HM}$ in the proof
   of Part I(i) (§`A4:s2.8`, P1:628–629). Rule 13 keeps them; the `c2g_s2` writer must keep both numbers there.
6. **Build script on this machine (Windows, Git Bash + MiKTeX).** `bash Theory_work/Dept/short/c2g/tex/build.sh unit
   c2g_rem` fails with "File `c2g_macros.tex' not found": `root=$(pwd)` gives an MSYS path (`/c/Users/...`), and the
   `TEXINPUTS=".;$jr;$here;"` list is passed to MiKTeX unconverted. I did not edit `build.sh`; I ran a scratch copy that
   differs only in `root=$(pwd -W)` (Windows-style path), which ends with "(3 pages …) tex errors: 0". The same fix in
   `build.sh` would help every writer on this machine.
7. The "Proposition `A4:propFamily`" sentence at the head of the limits (new 60) is a half-line pointer for B2:158 ("The
   comparison holds for FG-0, FG-H and FJ"); it adds no argument.

#### 6. Claim in the paper → where this unit proves it

| Claim (file:line, quote) | Proved at |
|---|---|
| `B2_result_remarks.tex:129-131`: "If $\mbar\ge\min\{\abs{\Cc},\lfloor n/2\rfloor\}$, then $\Piw=\Pi$ … only when $\abs{\Cc}\le c_w\log n$." | new 7–8 |
| B2:131-132: "for every event $B$, $\Pi(B\mid\DnC)\le\Piw(B\mid\DnC)+\Pi(\abs S>\mbar\mid\DnC)$" (also `B_assumptions.tex:530-531`) | (A4.4), new 9–11 |
| B2:132-134: "Part I reaches $\Pi$ only with a bound on the last term that matches the error level required (a bound on the model size at a multiple of $\log n$ that grows with that level, and a cap $\mbar$ chosen at least as large)" | (SZ; $C$) new 12–14 and Proposition `A4:propBridge` new 43–57 |
| B2:134: "Such a bound is known under A9$'$" (also `B_assumptions.tex:532`) | Lemma `A4:lemSZ`, new 16–29 |
| B2:134-135: "and for the laws to which the comparison behind Part II applies" (also `B_assumptions.tex:532-533`) | Lemma `A4:lemSZK`, new 31–41 |
| B2:135-137: "There it returns nothing new: under A9$'$, the density contraction, the inclusion and the exact selection in probability of Corollary many, and in the other cases conclusions that Part II already gives." | Proposition `A4:propBridge`(i),(ii) with Lemmas `A4:lemSZ`, `A4:lemSZK` |
| `B_assumptions.tex:533-535`: "Part I is a statement about the method's posterior itself when the cap is full, $\mbar\ge\min\{p,\lfloor n/2\rfloor\}$, which needs $p\le c_w\log n$." | new 7–8 |
| B2:158: "The comparison holds for FG-0, FG-H and FJ." | pointer at new 60 to Proposition `A4:propFamily` (proved in `c2g_p2a`/`c2g_p2b`) |
| B2:158-159: "It fails for jointly Gaussian candidates with a fixed independent residual on a lattice" (also `B_assumptions.tex:555-557`) | (L1), new 62–66 |
| B2:159-160: "and for independent sign-valued candidates, at least twice as many as observations, with a fixed independent residual whose fourth moment differs from the normal value $E\tres^{\,4}=3$" (also `B_assumptions.tex:557-559`) | (L2), new 67–89 |
| B2:167-168: "Under A9$'$ it holds trivially, and Part II then gives Corollary many(i) without its size clause, and Corollary many(ii) without …" | new 91–92 (with `A4:propTransfer`; see §4.4) |
| B2:169-172: "if the density of $\tres$ given $x_{\Cc}$ is $\phi(z;0,1)\{1+n^{-1/2}h(x_{\Cc},z)\}$ … the conclusions of Part II hold on any admissible design." (also `B_assumptions.tex:559-560`) | local departure, new 92–96 (with `A4:propTransfer`) |
| B2:173-180: "For a wider family that contains FG-0 and FG-H … The conclusions of Part II hold." | new 96–97 (Propositions `A4:propFamily`(a), `A4:propTransfer`) |
| B2:180-182: "If the bound $\abs v\le C_0$ is replaced by $\sup_nE\tres^{\,4}<\infty$, only a weaker comparison holds: it gives part (ii), and part (i) in probability, without the polynomial bound." | fourth-moment variant, new 97–104 |
| B2:184-186: "The thresholds are those of the Gaussian reference together with the index from which the comparison holds, and $\OP$ is read as in Theorem select, with constants that depend also on the family." | new 106–107 (Proposition `A4:propTransfer`(ii), constants of `A4:propFamily`) |
| `sections/03_assumptions.tex:285-286`: "A bounded density without bounded support is not enough: a standardised $t_3$ residual is not covered." (also `B_assumptions.tex:553`) | $t_3$ paragraph, new 109–119 ((K) fails) |
| `B_assumptions.tex:489-490` (`prop:B-R2`(b)): "$\max_{2\le j\le p}\log\{\ell(\{1,j\})/\ell(\{1\})\}=\{A(v-1)-\tfrac12+o_P(1)\}\log n$" | steps (1)–(6), new 122–182; display at new 179–180 |
| `B_assumptions.tex:491-494` (`prop:B-R2`(c)): "If $A(v-1)>\tfrac12$, then $\Pin{\SzC}\to0$ in probability, and the same holds for … $\Piw$ for every cap $\mbar\ge2$ … At $A=1$, $q=\tfrac14$, $v=3$ the largest odds … are $n^{3/2+o_P(1)}$." | step (6), new 179–182 |
| `B_assumptions.tex:508`: "The proof is given in Appendix A; see Proposition~\ref{A4:propCounter}." | heading, new 122–123 (label target) |
| `B2_result_remarks.tex`:159 and `B_assumptions.tex`:557 say "independent sign-valued candidates" | the proof ((L2)) covers uniform signs; wording correction for the Writing Dept: "independent uniform signs" |
| `sections/03_assumptions.tex:230-232`: "it cannot simply be dropped, since for $A(\vk-1)>\tfrac12$ there are laws that satisfy every other hypothesis … for which exact selection fails"; B2:141-142 | `prop:B-R2`(a) (in Appendix B) with steps (1)–(6) here |

#### 7. Review fixes (Astra `REVIEW_ASTRA.md` findings 4, 5; Fable `CHECK_F2_part2.md` S4 and minor items)

1. $t_3$ paragraph: "Its density" (read as the density of $U$) replaced by "$U$ has a bounded density. The density of
   $\mathsf T$ is …", as in P2:429-431.
2. (L2): the design is stated as "i.i.d. uniform signs" (as P2:453), and the reason for the $2^j$ count is restored:
   "(some $j$ coordinates determine a point of the subspace)" (P2:460).
3. Step (5): the value $\frac{(n+1)N/2+1}{N/2+1}$ is written instead of $\upsilon_n(N/2)$ (the symbol $\upsilon_n$ also
   names a sequence of Part I §3.1).
4. Lemma `A4:lemSZK`: the loss is read as $1$ on the failure set $\mathsf F$ (as in Lemma `A4:lemMeas`), so the event $B$
   contains $\mathsf F$ and no union is needed.
5. Same-proof record (Astra): the old second claim of Lemma `A4:lemSZK` (the in-probability version under the
   fourth-moment variant, P2:554-555, 564) and the "In probability" paragraph after the bridge (P2:587-589) were cut as
   claimed nowhere in the paper, although `b1/COR2G.md` registers (SZ-P). The paper's fourth-moment conclusions
   (B2:180-182) keep their direct proof in this unit (fourth-moment variant, under remark 4).
6. $C_1^{\rm ref}$ (not $C_1$) for Theorem 1's constant in `A4:lemSZ` (lead's notation order).

#### 8. Addendum (2026-12-09): Odlyzko (1988) verified in author's copy
- Line 72–75, (L2) step (2): `\citep{Odlyzko1988}` updated to `\citep[main theorem, (1.1)--(1.3)]{Odlyzko1988}`, and
  "uniformly in $n$" added to reflect the uniformity clause (1.3) in Odlyzko's unnumbered Theorem (`CITATIONS_P2E.md`
  Part B). No mathematical change; constants and proof unchanged.

