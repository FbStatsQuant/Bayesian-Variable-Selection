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
