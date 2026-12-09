# CP-A: plan for shortening Theorem 1 + Corollary 2(i) (Team T1), v1.2

Signed by the T1 orchestrator (Fable 5.2), 2026-12-08. Branch `dept/theory-t1-short`. Charter: `../BRIEF.md`; orders in
force: `TEAM_BRIEF.md` §8–§10 (critical path first; §A.1 main target; clean; **same proof, only shorter**; new routes
only as owner options). Evidence: the eleven reports in `audit/` (cited below by file name). All lengths are tex lines
and pages of `main.pdf` (2026-12-07 build); targets are estimates from line counts, not measured and not calibrated
(no draft exists yet). Nothing has been rewritten. **v1.1 (same night): amended after the reviewer Astra's report
(`audit/ASTRA_CPA_review.md`, verdict AGREE WITH CHANGES); the changes and the lead's responses are in §14.**

## 0. Summary

| | Now | Same-proof target | Change |
|---|---|---|---|
| Theorem 1 + Cor 2(i), **printed proof**: §A.2 without its commentary + the §A.1 units it cites | ≈ 32 pp (1,840 lines = 31.3 pp by explicit `\ref` closure; 34.3 pp with setting and notation background) | **≈ 16.5 pp** (≈ 990 lines) | **about −48%** |
| Theorem 1 + Cor 2(i), **logical path** only (what the conclusion needs, signed notes included) | 1,336 lines, 22.0 pp | **≈ 16.5 pp** | **about −25%** |
| §A.2 (`A1_thm1.tex`) | 680 lines, 12.3 pp | ≈ 2 pp if the Theorem-1-only lemmas stay in §A.1; ≈ 7.5–8 pp if they move to §A.2 (recommended, Q4) | |
| §A.1, all of it | 3,438 lines, 55.9 pp | **≈ 13.5 pp** if T2's selection branch and the old misspecification branch also go; ≈ 23.7 pp if the misspecification branch stays | −32 to −42 pp |
| Lean, import closure of the Theorem 1 mains | 65 files, 17,694 lines | ≈ −800 to −1,200 lines (cleanup only) | −5% to −7% |

1. **Only 32% of the 68.3 pp of §A.1 + §A.2 is on Theorem 1's path** (21.1 pp + 0.9 pp of signed notes). The rest:
   duplicates of Theorem 2 inside §A.1 (14.2 pp, T2's), the older propositions and their proofs, restatements, commentary.
2. **§A.1 is the previous version's appendix, kept whole.** It states and proves five older propositions; each is proved
   again, in its signed form, in §A.2, §A.3, §A.4. No file outside §A.1 cites any of the five. §A.3 (Theorem 2) cites
   no §A.1 label at all.
3. **Theorem 1's assembly is written three times** (inside the contraction bound, in A0f, in §A.2). Proving Theorem 1
   once is the largest cut: the assemblies, together with the notation, constants, notes and corollary that hang on
   them, account for ≈ 620 of the ≈ 930 lines saved. Lean already has this shape.
4. **The mathematics of the core is already tight.** The fixed-design lemma is 93% on the path; its four model classes
   are all needed. It shrinks by a quarter (constants, unused generality, writing), not more.
5. **Exact citations save almost nothing** (about 3 lines verified, about 24 more if three textbook sources are
   confirmed). A0i does not re-prove published propositions: its propositions are ours.
6. **Where the rule bites:** the largest further savings are route changes. One of them is small, low-risk and found
   independently by three agents (drop the transfer lemma: −1.1 pp, −1,300 Lean lines). Its dossier is in §10.

## 1. Baseline

| Item | Lines | Pages | Source |
|---|---|---|---|
| §A.2 `A1_thm1.tex` | 680 | 12.0 measured (pp 103–114); 12.3 in F3's page allocation | `U_usage_ledger.md` §1 |
| of which statement-relevant core / commentary (Props S, C) | 456 / 224 | 8.0 / 4.0 | U §1 |
| §A.1 (`A0*.tex`) | 3,438 (3,393 in A0a–A0i + 45 in `A0_preliminaries`) | 55.9 (pp 47–102) | U §1; `F3_critical_path.md` §3 |
| §A.1 units in Theorem 1's `\ref` closure | 1,384 (1,649 with setting/notation) | 23.2 (26.3) | U §2 |
| §A.1 logically on the path | 1,103 | 17.7 | F3 §3 |
| Signed working proof `THM1.md` | 995 | – | U §1 |
| Lean: closure of `ThmD/Proof.lean` | 17,694 (65 files) | – | U §4 |
| of which fixed-design lemma / transfer / contraction wrapper | 6,301 / 1,306 / 1,082 | – | U §4, `ZB_core.md` §1c |

## 2. The critical path (graph and item table: `audit/F3_critical_path.md` §1–§2, `F3_items.tsv`)

Assumptions → display (1), as the present proof runs it:

1. **Scale** (A1): the posterior events and $d_H$ are unchanged under $y\mapsto(y-\alpha^*)/\sigma_*$; so $\alpha^*=0$, $\sigma_*=1$. [`lem:B-scale`]
2. **Window** (A4, A5 at $n\ge n_{C_qM+1}$): both hold on sets of at most $q_n(M)$ predictors; $M\log n\le\sqrt n$. [`lem:B-window`]
3. **Design event** $\mathcal E^+_{\rm des}(q_n(M))=\mathcal E_1\cap\mathcal E_2\cap\mathcal E_0$ (A1–A6): probability $\ge1-5p\,e^{-c_2n/L^4}$; on it all columns
   are retained, the Gram floor holds, and (E; $M_E$), (C; $M_C$), (ND; $c_D,m_n(t)$) hold. [`lem:B-aux-subg`, `prop:B-conc`, `lem:B-des`]
4. **Fixed-design core** (A1 normal noise, A2, A3): given a design with (E), (C), (ND), with probability $\ge1-2e^{-t/2}$
   the posterior gives mass $\le e^{-t/2}$ to $\{\|\hat\mu-\mu\|^2>C_Xt\}\cup\{|v-1|>C_X\sqrt{t/n}\}\cup\{|S|>s_0+\lceil32t/\log n\rceil\}$.
   Four model classes $\mathcal M_1$–$\mathcal M_4$. [`lem:B-aux-core` on `lem:B-score` and the auxiliary lemmas]
5. **Transfer** (A1 i.i.d.): sample to population on $d$-sparse directions, remainder $\eta_n^2\le C_Tt/n$. [`lem:B-aux-transfer`]
6. **Hellinger bound** and in-sample identity: $d_H^2\le(v-1)^2+\tfrac12\{\bar\varepsilon^2+\|\hat\mu-\mu\|^2/n\}+\eta_n^2$. [`lem:B-hell`]
7. **Contraction bound**: conditioning on the design (measurability, Fubini), the intercept event, the inclusion with
   the size clause kept, one union bound: $3e^{-t/2}+P^*((\mathcal E^{\rm if}_t)^c)$. [`prop:B-contract`]
8. **Constants and collect**: $t=M\log n/C_\star^2$; $c_H=1/(4C_\star^2)$, $M_0$, $C_1=33/C_\star^2$; $(\alpha)$, $(\beta)$. Display (1).
9. **Corollary 2(i)**: A9′ and A10 make the candidate problem an instance of the setting; apply Theorem 1. Display (2).
10. **Signed notes 3, 5, 8**: each clause alone; uniqueness of the sparse representation; almost-sure form.

## 3. On the path and off it, now (F3 §3)

| Block | Lines / pp | ON-T1 | Signed notes | LATER only | OFF: duplicate of Theorem 2 | OFF |
|---|---|---|---|---|---|---|
| A.1 intro (`A0_prel`) | 45 / 0.2 | 0 | 0 | 0 | 0 | 45 / 0.2 |
| A.1.1–4 (`A0a`) | 245 / 3.9 | 0 | 0 | 0 | 72 / 1.1 | 173 / 2.7 |
| A.1.5 (`A0b`) | 177 / 3.6 | 23 / 0.5 | 0 | 0 | 0 | 154 / 3.2 |
| A.1.6 (`A0c`) | 315 / 5.0 | 235 / 3.7 | 0 | 60 / 1.0 | 0 | 20 / 0.3 |
| A.1.7 (`A0d`) | 209 / 3.5 | 87 / 1.4 | 0 | 0 | 85 / 1.4 | 37 / 0.6 |
| A.1.8 (`A0e`) | 288 / 5.0 | 28 / 0.5 | 0 | 0 | 199 / 3.4 | 61 / 1.1 |
| A.1.9 (`A0f`) | 216 / 3.6 | 5 / 0.1 | 0 | 0 | 0 | 211 / 3.5 |
| A.1.10 (`A0g`) | 191 / 3.2 | 0 | 0 | 0 | 191 / 3.2 | 0 |
| A.1.11 (`A0h`) | 643 / 10.4 | 0 | 0 | 99 / 1.6 | 0 | 544 / 8.8 |
| A.1.12 (`A0i`) | 1,109 / 17.6 | 725 / 11.5 | 0 | 10 / 0.2 | 315 / 5.0 | 59 / 0.9 |
| **§A.1** | **3,438 / 55.9** | **1,103 / 17.7** | 0 | **169 / 2.7** | **862 / 14.2** | **1,304 / 21.3** |
| **§A.2** | **680 / 12.3** | **186 / 3.4** | **47 / 0.9** | 0 | 0 | **447 / 8.1** |

Kind of cut among the 1,751 OFF lines that are not Theorem 2 duplicates: DUPLICATE 1,172; TANGENT 422; WRITING 80;
INLINE 20; BOOKKEEPING 16. The mechanical usage map (`U_usage.tsv`) agrees on the dead chains; it differs only where a
`\ref` is not a logical need (F3 §3, last bullet).

**Largest tangents** (F3 §5): older Theorem 2 inside §A.1 (862 lines, T2's); older Theorem 3 / Cor 2 inside §A.1 (629);
A0f and the older density proposition (227); Proposition C in §A.2, a copy of `prop:B-A5` in Appendix B (133); notation
tables (126); "Results used" in §A.2 (105); Proposition S (92); the setting restated (72).

## 4. Target map of §A.1, per subsection

Target = the lead's plan with Q4 (Theorem-1-only lemmas move to §A.2). Owners per the split agreed with T2 and the manager.

| § (file) | Now, pp | Target, pp | Owner | What happens |
|---|---|---|---|---|
| A.1 intro (`A0_prel`) | 0.2 | 0.1 | T1 (joint) | roadmap of what survives |
| A.1.1–4 (`A0a`) | 3.9 | 0.4 | T1: l.1–88; T2: l.89–160; l.161–245 pending (§8 D4) | setting restated → pointer to Section 2; older statements go; `rem:th-thresholds` kept (Cor 2G cites it) |
| A.1.5 (`A0b`) | 3.6 | 1.3 | T1 (joint) | conventions once; one table for the surviving symbols |
| A.1.6 (`A0c`) | 5.0 | 4.0 | joint | `lem:B-score` 92→80, `lem:B-scale` 85→60, `lem:B-hell` 80→62, `lem:B-window` 24→12; `lem:B-post` untouched (LATER) |
| A.1.7 (`A0d`) | 3.5 | 0.4 | T1; T2 for the selection part | fixed designs and design events stay; contraction bound and (E), (C), (ND), $m_n(t)$ move to §A.2; selection part: T2 |
| A.1.8 (`A0e`) | 5.0 | 0.7 | T1: `lem:B-des`; T2: the rest | one design lemma (statement of `prop:B-conc` and `lem:B-des` merged, label `lem:B-des` kept) |
| A.1.9 (`A0f`) | 3.6 | 0 | T1 | the assembly is run once, in §A.2 |
| A.1.10 (`A0g`) | 3.2 | 0 | T2 | T2's proposal |
| A.1.11 (`A0h`) | 10.4 | 1.6 (or 10.4) | pending (§8 D4) | `lem:B-pop`, `lem:B-red` stay (Cor 3); the rest is cited by nothing |
| A.1.12 (`A0i`) | 17.6 | 4.9 | T1 to l.814; T2 from l.815 | auxiliary lemmas 172→140; design proof 199→160; core, transfer, contraction proof move to §A.2 (shortened) |
| **§A.1** | **55.9** | **≈ 13.5** (≈ 23.7 if A0h and A0a l.161–245 stay) | | |
| **§A.2** | **12.3** | **≈ 7.5–8** | T1 | conventions 14; definitions 10; core 210; transfer 40; contraction bound 76; constants 12; proof 50; notes 19; Cor 2(i) 10 |

Who removes what from §A.1's 55.9 pp: T1's own cuts ≈ 12 pp, T1 relocation to §A.2 ≈ 6 pp, T2's selection branch
≈ 14.2 pp (T2's CP-A), the older misspecification branch ≈ 10.2 pp (decision D4).

## 5. The same-proof plan, step by step (seed of the old ↔ new correspondence table)

Kinds: T = tangent, D = duplicate, I = inline, B = bookkeeping, W = writing, C = exact citation. Every event, class,
lemma role and union bound is kept. Sources: `F2_routes.md` §3.2, `F3` §4, `ZA_assembly.md` §4, `ZB_core.md` §3,
`ZC_design_transfer.md` §4.

| # | Step | Present location (all copies), lines on path | New form, target lines | Kind |
|---|---|---|---|---|
| K0 | Conventions; "Results used" (I-1)–(I-7) | A1 l.1–45; l.47–150 (105) | 14 lines; each lemma cited where used | D, T |
| K1 | Scale reduction | `lem:B-scale` (85); applied in A0i l.805–812, A0f Step 1, A1 Step 1 | lemma ≈ 60; applied once (Step 1, 6 lines) | D, T, W |
| K2 | Window and range | `lem:B-window` (24); A0f Step 0; A1 Step 0, (I-2) | (a) ≈ 12; (b) inlined in Step 0 | D, I |
| K3 | Design event and its probability | A0d l.75–121; `lem:B-aux-subg` (31); proof A0i l.203–401 (199); `lem:B-des` (89); A1 (I-3), (I-6), Step 4 | one statement in front of its proof ≈ 45; sub-Gaussian facts ≈ 28; proof ≈ 160; (b) cites the tail of (a) | D, T, W |
| K4 | (E), (C), (ND) on the design event | `def:B-fd`; A0f Step 4; A1 Step 4, (I-6) | definitions once (10); verified once (Step 4, 8 lines) | D, W |
| K5 | Core: constants | A0i l.408–440 (33) | ≈ 20: $\kappa_0=\tfrac12$ only; constants used once inlined; values unchanged | B, T |
| K6–K11 | Core: statement, notation, Steps 1–7 | A0i l.442–683 (243) | ≈ 190: same (G1)–(G3), (2a)–(2c), $\mathcal M_1$–$\mathcal M_4$, $\mathcal H_1$, $\mathcal H_2$, same counts | W, B |
| K12 | Auxiliary lemmas of the core | A0i l.49–189 (141) | ≈ 105: `-prior` and `-tail` share one proof of the common ratio; **every bound and its lettering are kept** (prior(b) has factor 1 for $s_0\ge1$, tail(c) factor 2 for $s_0\ge0$; Cor 2G cites the letters); the superset step stated once; `-det`(b) from `lem:B-score`(d); ridge facts proved once | D, W |
| K13 | Transfer | `lem:B-aux-transfer` (48) | ≈ 40 | W |
| K14 | Hellinger bound, in-sample identity | `lem:B-hell` (80) | ≈ 62 | W, (C) |
| K15 | Contraction bound | statement A0d l.123–159; proof A0i l.732–814 (83) | statement ≈ 16 at unit noise, $t\le\sqrt n$; proof ≈ 60: the four events, measurability, inclusion, union bound | T, D, W |
| K16 | Proof of Theorem 1 | A0f (216); A1 l.198–376 (179) | Steps 0–5, ≈ 50, same numbering as A0f; the event of the theorem throughout | D, T, I |
| K17 | Constants of the theorem | A0f l.28–45; A1 l.152–196 | ≈ 12: same boxed $c_H$, $M_0$, $C_1$, $n_0^{\rm A}$, $n_0(M)$; core applied once at $\bar s=s$ | B, D, I |
| K19–K21 | Notes 3, 5, 8 | A1 l.378–424 (47); A0f remark | 3 + 11 + 5 | D, I, W |
| K22 | Corollary 2(i) | A1 l.425–455 (31) | ≈ 10, self-contained (no citation of A0h) | D, W |
| K23 | Commentary: Propositions S and C | A1 l.456–680 (225) | 0 in §A.2 (C is a copy of `prop:B-A5`; S: decision D3) | D, T |

Totals: Theorem-1-only text ≈ 1,140 → ≈ 450 lines; shared tools on the path ≈ 780 → ≈ 540 lines; **≈ 1,920 → ≈ 990
lines (≈ 32 → ≈ 16.5 pp)**. This is F2's scenario (`F2_routes.md` §4). F3's table gives 17.5 pp before the block audits,
and the block audits summed by the lead give ≈ 16 pp; the three use overlapping evidence (the same line ranges, and
ZC's block overlaps ZA's by ≈ 115 lines), so they are consistent, not independent. CP-B reports measured pages.

**Deliverable form at CP-B.** The shortened proof is written as new tex units under `short/t1/tex/` (frozen files are
not edited), compiled locally to measure pages, with `short/t1/THM1_SHORT.md` holding the statement verbatim, the old ↔
new correspondence table, the removed/merged lemma list, the redirect list, the ledger and the Lean handoff note. The
proof is written once (tex), not twice.

## 6. Rulings by the lead (within the owner rule), and what was not adopted

| # | Ruling | Why it is the same proof |
|---|---|---|
| R1 | **Theorem 1 is proved once**, with both clauses; A0f and the older density proposition go; note 3 gives the density-only form | same steps, same order, same lemmas; A0f weakens the event the contraction bound already has, §A.2 keeps it. Lean does this already. Step numbers 0–5 kept (Cor 2G cites "Step 1") |
| R2 | **The contraction bound stays a proposition** (unit noise, $t\le\sqrt n$); not inlined | a main lemma keeps its role; inlining would save ≈ 15 lines and make one long argument |
| R3 | **Core and contraction bound stated at the consumed generality**: $\sigma_*^2=1$, $\kappa_0=\tfrac12$; $\mathsf B,\mathsf B',c_D$ stay symbols | nothing consumes the generality (grep: cited only in A0b, A0d, A0f, A0i, A1) |
| R4 | **Core applied once at $\bar s=s$**; the maxima over $k\le s$ go | $C_X$ does not depend on $\bar s$; $M_X$, $n_X$ are nondecreasing in it: the constants are the same numbers |
| R5 | **Constants: values kept** (F2's B2(a)); single-use names inlined by algebraic substitution only; the uniform-in-$n$ tests and the $\mathcal M_3/\mathcal M_4$ threshold stay visible. The core's budget is the R5-only one (no absorbing of constants) | no value moves |
| R6 | **One design lemma**: statement of `prop:B-conc` and `lem:B-des` merged, items lettered as now, label `lem:B-des` kept | `lem:B-des` only passes `prop:B-conc` through |
| R7 | **Proposition C leaves §A.2** | `prop:B-A5` (Appendix B) is the same proposition with its own proof; it is mathematically sufficient (it supplies the bound of A1's separate (ii′) and treats every sparse representation), not a verbatim copy |
| R8 | **Corollary 2(i) written out in ≈ 10 lines**, with no citation of A0h; kept: uniqueness of the target, the candidate marginal law, the identical posterior and failure convention, the candidate onset, the measurable-preimage bound for outer probabilities; its first two steps stay identifiable (`A3_thm3.tex` l.663 cites them) | §A.2 already re-derives (a)–(d); A0h's fate is then independent of Theorem 1 |

Not adopted, kept as they are: coarsening the core's constants (F2 B2(b); it changes the unprinted value of $C_\star$:
question Q1); replacing $\mathsf W_J$ by $P_{S_0\cup J}$ in the core's Step 1 (F2 B5: a changed estimate); dropping the
kernel step in the design proof (ZC-9: a later result may use it without A5); the scale lemma in original units (ZC-5:
later results cite its lettering; revisit with T2's comparison); inlining the contraction bound (ZC-4).

## 7. Exact citations (owner rule: only a step the proof already does)

| Step | Citation | Status | Lines |
|---|---|---|---|
| Chi-square tails (`lem:B-aux-chi`) | Laurent and Massart (2000), Lemma 1 | already cited; kept | 0 |
| Transfer: growth function; relative deviations | Sauer (1972); Anthony and Shawe-Taylor (1993), in the form of Boucheron, Bousquet and Lugosi (2005), Thm 5.1 | already cited; **not re-verified against the sources** in this audit: to verify before CP-B | 0 |
| Even moments of a sub-Gaussian variable (`lem:B-aux-subg` (i)–(ii)) | Boucheron, Lugosi and Massart (2013), Thm 2.1 | verified against a pre-publication PDF; adopt | −3 |
| Cauchy interlacing (`lem:B-score`(d)) | Horn and Johnson (2013), Thm 4.3.17 | number from secondary sources; adopt only if checked in the book | ≈ −6 |
| Hellinger affinity of two normal laws (`lem:B-hell`) | none verified | keep our 12 lines unless a numbered source is confirmed | (−8) |
| Normal–inverse-gamma conjugate formula (`lem:B-score`(g)) | none verified (published g-prior formulas do not cover the $+I$ slab) | keep | 0 |

No published theorem covers the design event $\mathcal E_2$ (intercept direction, explicit constant) or the contraction
result (the standard theorems need the model prior to decay like $p^{-c}$ per predictor; ours decays by about $\tfrac12$).
Details: `CITA_probability_design.md`, `CITB_posterior_contraction.md`.

## 8. Decisions asked of HQ / the manager

- **D0 (baseline witness; sharpened Q1, raised by Astra as its one blocker).** The paper's appendix and the signed
  working proof already choose different numerical witnesses: at $A=c_\psi=\bar\kappa=1$ the tex (A0i l.408–419) gives
  $C_X=10{,}344$, the pinned `X.md` gives $12{,}672$, so $c_H$ and $C_1$ differ numerically; the working proof also has
  a separate transfer onset; Lean has a third $C_T$. The signed statement is existential in $c_H$, $M_0$, $C_1$, so both
  are witnesses of it; the discrepancy predates this campaign. **The lead's baseline: the paper's appendix text.** The
  shortened proof keeps the tex's constants, onset $n_X$ and Step 3 exactly (R5), and the correspondence table is drawn
  against the tex. The working proof and Lean are recorded as differing from the paper, not changed. HQ to confirm, or
  to name the working proof's witnesses as the baseline (then the core is written with `X.md`'s constants and onset; the
  plan and its lengths stand either way).
- **D1 (rule check).** Confirm R1: proving Theorem 1 once counts as removing a duplicated step.
- **D2 (placement, Q4).** May the Theorem-1-only lemmas (core, transfer, contraction bound, (E)/(C)/(ND)) move from
  §A.1 to §A.2? No mathematics changes; §A.2 becomes self-contained like §A.3, and §A.1 holds only shared tools. The
  lead recommends yes. It moves ≈ 6 pp out of §A.1; Theorem 1's total is the same either way.
- **D3 (Proposition S, 92 lines, commentary, not signed).** It supports one sentence of Appendix B2 ("$C_1\ge2c_H$").
  Options: move it next to `prop:B-A5` in Appendix B (recommended), or drop the sentence and the proposition. Either way
  it leaves §A.2. Writing Dept / owner.
- **D4 (older misspecification branch: A0h except two lemmas, A0a l.161–245; 629 lines, 10.2 pp).** Cited by no result;
  §A.4 proves Theorem 3 without it; `lem:B-pop` and `lem:B-red` have exact twins `A3:M0`, `A3:R`. It is on neither
  team's path and the manager has ruled "LATER list only". It is the largest single block left in §A.1. The lead
  recommends authorising its removal now (four redirects in `A5_cor3.tex`), since no later proof is touched.
- **Q1 (constants).** Beyond D0: may constants be coarsened (F2's B2(b), ≈ 13 lines)? The plan does not do it.
- **Q5 (notation), revised in v1.2.** §A.1 and §A.2 use two notations for every object. The rewrite needs one. A
  count of symbols shows that §A.2, §A.3, §A.4, Cor 2G part 2 and Cor 3 use the notation of the signed working proofs
  ($\hat s_j$, $D_S$, $Q_S$); only A0c and A0i use the legacy one. **The single notation is the working proofs'**; the
  legacy tools are transliterated when they are rewritten or replaced by §A.3's copies (§15). Old labels stay as
  aliases, so no later proof is edited.

## 9. Joint cell, redirects, LATER

**Joint cell (T1 decides, T2 co-signs).** Agreed with the T2 orchestrator: one copy of each tool, in §A.1, and §A.3
cites it; the survivor carries every clause either theorem or a later result consumes; the surviving text is whichever
copy is shorter and at least as clear. T2 supplies the pairwise comparison and Theorem 2's clause list; T1 edits; a T2
reviewer reads each rewritten joint tool before CP-B. **Hold:** no joint tool is rewritten until that comparison lands.
Twins found so far: `lem:B-score`(a),(b),(d),(e) ↔ `A2:closedform`, `A2:invariance`, `A2:smoother`; `lem:B-aux-prior`/`-tail`
↔ `A2:weights`; `lem:B-aux-subg` ↔ `A2:scalar`; `prop:B-conc`(a),(c),(e) ↔ `A2:sampvar`, `A2:isometry`, `A2:eq:B.1`;
`lem:B-aux-chi` ↔ `A2:chisq` (≈ 310 lines of §A.1 against ≈ 230 lines of §A.3). This section is sent to T2 for
co-signature together with this CP-A.

**Redirect list (draft; full table in F3 §6).** Labels that must survive, with their lettering: `lem:B-score`,
`lem:B-scale`, `lem:B-hell`, `lem:B-des`, `lem:B-aux-det`/`-prior`/`-tail`/`-ridge`/`-chi` (cited by Cor 2G and Cor 3 at
≈ 45 places), `app:prelim`, `app:thm1`, `rem:th-thresholds`. Pointers that move: `eq:th-dens`, `eq:th-truth`,
`eq:th-pseudo` → Section 2; `A1:prop:C` → `prop:B-A5`; `lem:B-D-exc`(b) → one sentence of the collect step. Cor 2G cites
Theorem 1's named constants, "Step 1" and its design events: kept. Wrong pointer to fix: `A1_thm1.tex` l.306 cites
`def:B-msharp` for $m_n(t)$.

**LATER list** (`LATER.md`; not acted on): the older misspecification branch (D4); `lem:B-post` (twin `A2:summaries`);
Cor 2G re-runs the fixed-design lemma on its own (`A4_cor2g_part1.tex` ≈ l.400–605); the working proofs' DIST-2
material; Lean items shared with Theorem 2.

## 10. Lean

- **Now.** 65 files, 17,694 lines in the closure of the four Theorem 1 mains; the fixed-design lemma is 6,301 lines.
- **Effect of the same-proof plan.** Small. Lean already proves Theorem 1 once from the display, at unit noise and
  $\kappa_0=\tfrac12$, at $\bar s=s$, with no support or good-event lemma. The existing Lean proof stays a proof of the
  shortened paper proof; the signed Lean statements are untouched. Cleanup available to the Lean Dept (text scans, no
  build): ≈ 410 lines of declarations nothing references; ≈ 130 in `ThmD` (two steps duplicated from `ThmS/Reduce`,
  onset lemmas); ≈ 300 in the core's tree (duplicate diagonalisation, tails); ≈ 100 in design/scale. `NonVacuity.lean`
  (308) and `Size/Tail.lean` (9) are outside the closure.
- **One paper/Lean mismatch for the handoff.** Lean's Step 3 of the core follows the working proof `X.md` (a window
  argument), not the paper's shorter $\Gamma$-inequality step. Writing it from the paper would drop ≈ 350 lines, but
  `ThmS` reuses that subtree: a Lean Dept decision.
- **Prototypes.** None needed for the same-proof plan; no build requested.

## 11. Owner options (Priority 2; nothing above rests on them; nothing is carried out)

**O1, with dossier: the design event does the work of the transfer lemma.**
- *Sketch.* On $\mathcal E_2(q)$, for every $a$ and every $u$ with $|\operatorname{supp}u|\le q$, writing
  $a+u^\top x=\tilde a+w^\top\zeta$ ($w_j=\operatorname{sd}(x_j)u_j$): $E_x(a+u^\top x)^2=\tilde a^2+\operatorname{Var}(w^\top\zeta)\le\frac2n\sum_i(a+u^\top x_i)^2$.
  On $\mathcal E^+_{\rm des}(q_n(M))$ all columns are retained, and a draw outside the core's bad set has $|S|\le m_n(t)$
  (core (2c)), so for $t\le M\log n$: $|\operatorname{supp}u|\le\min\{p,k+|S|\}\le\min\{p,s+m_n(t)\}\le q_n(M)$
  (`prop:B-conc`(g)); it lies in the window. (v1.0 wrote the chain through $s_0+j_t\le m_n(t)$, which fails when the cap
  $K$ binds; corrected after Astra.) A4 gives finite positive variances, so the identity holds also for $u=0$. Hence
  $E_x\min\{1,\Delta^2/4\}\le\tfrac14E_x\Delta^2\le\tfrac12\{\bar\varepsilon^2+\|\hat\mu-\mu\|^2/n\}$: the present
  display with $\eta_n^2=0$. Checked by the lead and by Astra against the tex; found independently by `ZC`, `CITA`,
  `F2`, `F3`, `N1`.
- *What changes in the statements.* The contraction bound can no longer be the distribution-free proposition with only
  $P^*((\mathcal E^{\rm if}_t)^c)$ on the right: the design conditions alone give no population isometry. It is restated
  with the window and A4, and its remainder is the complement of a design event that includes $\mathcal E_2$ (in
  practice: it is applied directly on $\mathcal E^+_{\rm des}$, whose complement is bounded once). No later signed result
  needs the distribution-free form.
- *Length against the floor.* Removes `lem:B-aux-transfer`, the event $\mathcal E^{\rm tr}_t$, $d_{\rm tr}$, $C_T$ and two
  outside citations (one not yet verified): ≈ 65–75 paper lines (≈ 1.1 pp of 16.5), plus ≈ 210 working-proof lines.
- *Constants: two variants for the owner.* **O1a:** keep $C_\star$, $t$ and every constant as they are (the term $C_T$
  stays in $C_\star$ as slack, since $0\le C_Tt/n$): no witness moves. **O1b:** drop $C_T$, so $C_\star$ becomes
  $(C_X^2+C_X/2+1)^{1/2}$: then $c_H=1/(4C_\star^2)$ grows (a stronger level), $M_0$ falls, and $C_1=33/C_\star^2$ grows
  (a looser size cutoff at a fixed $M$); $n_R(A,L,c_H)$ moves too. The signed statements are existential, so both are
  admissible; O1a changes nothing numerically, O1b is cleaner to read. The lead recommends O1a tonight.
- *Error risk.* Low. One inequality; the window arithmetic is already in the proof. The paper's Cor 2G reportedly
  makes the same move (COR2G §2.8).
- *Lean impact (revised after Astra: larger than v1.0 said).* The Lean contraction lemma (`Dist/Dist1.lean` l.77–91)
  quantifies over an arbitrary design event with retention, (E), (C), (ND); under O1 its hypotheses gain the
  second-moment inequality and the moment assumptions, and its caller (`ThmD/Proof.lean` l.61, 141–153) must supply
  them from `E2` (`Design/B2.lean` l.279), transported from population-standardised coordinates to a raw affine draw.
  `Dist1/Pointwise.lean` and `Dist1/Numeric.lean` change. The 1,306 lines of `Dist/Transfer*` are the **gross** lines
  that would leave Theorem 1's import closure; the new proof lines are not estimated reliably (v1.0's 100–200 was a
  guess), and no build was run. The signed Lean statements stay as they are. The Lean Dept should size this before the
  owner decides.
- *Verification plan.* Write the 10-line replacement; Astra and the second Fable check it against `prop:B-conc`(c), (g)
  and core (2c); the Lean Dept confirms the delta on `lean/thm1-short`.
- *Confidence.* High for the mathematics; medium for the Lean saving. *Why it is still an option:* it removes a main
  lemma and an event, and it changes the hypotheses of the contraction bound.
- *Lead's recommendation.* Approve O1a for the paper once the Lean Dept has sized the Lean change; if tonight's
  bar (both consultants: clearly worth it) is not met, it waits for the morning and the same-proof plan proceeds with
  the transfer lemma kept (ruling R2 needs it).

**Sketch level only** (dossiers on request, after the floor is accepted):

| Option | Idea | Est. saving | Risk |
|---|---|---|---|
| O2 | one two-sided design event giving $\mathcal E_1$, $\mathcal E_0$ and the floor (F2 O2) | ≈ 55 lines | medium; Theorem 2 needs $d_j^2\le2\operatorname{Var}(x_j)$ exactly |
| O3 | one fixed-design frame for Theorems 1 and 2 (F2 O3; N2 X05b) | ≈ 80–110 lines, ≈ 2,000 Lean | high; a replacement proof of the core's Step 4; joint rewrite |
| O4 | no (G3), no interface (C) (F2 O4; F3 O2) | ≈ 15–20 lines, ≈ 300–500 Lean | medium |
| O5 | published lower-tail result for $\mathcal E_2$ (Oliveira, Thm 3.1) | ≈ 60 lines | needs $c_2$ halved; source's journal numbering unverified |
| O6 | a from-scratch proof (`N1_routes.md`): one design event, no transfer, plain $\chi^2$ moment in $\mathcal M_2$ | claims ≈ 4.3 pp in all | high; unverified sketch; all Theorem 1 Lean rewritten |

A general published contraction theorem is not an option: none applies to this prior (`CITB` item 3).

## 12. Risks and checks for CP-B

- **Later results.** Every removed or restated label is checked against A3–A7, Appendix B and the working proofs
  (COR2G.md, COR3.md) before it goes; the redirect list is part of CP-B.
- **Clean.** One notation (Q5); each lemma stated once, in front of its proof; every step justified. Astra reviews
  correctness and clarity; the second Fable checks the correspondence table against the frozen text step by step.
- **Frozen statement.** Untouched: statement, assumptions, the boxed constants, $n_0(M)$, the signed Lean statements.
- **Numbers.** All targets are estimates; CP-B reports measured pages from the compiled new units.
- **Three `\todo`s in §A.2** (l.18, 119, 452) and the two floor values $c_\psi/8$, $c_\psi/4$ are settled in the rewrite.

## 13. Execution after HQ signs (waves; no agent above high)

1. **Wave A (Theorem-1-only, no hold):** K16–K17 and K19–K22 (the one proof of Theorem 1, constants, notes, corollary);
   K15 (contraction bound); K5–K11 (core); K13 (transfer, unless O1 is approved). Three writers, the second Fable
   checking each unit against the frozen text.
2. **Wave B (joint tools, after T2's comparison and co-signature):** K1, K2, K3–K4, K12, K14, A0a/A0b.
3. **Wave C:** compile and measure; correspondence table; redirect list verified by grep; Astra review; T2 reviewer on
   joint tools; Lean handoff note; CP-B.

## 14. Amendments after Astra's review (v1.1), and the lead's responses

Astra's report: `audit/ASTRA_CPA_review.md` (verdict AGREE WITH CHANGES; 1 blocker, 5 major, 2 minor). Astra confirmed
R1 (the display covers partial retention under the original failure convention), R4 (exact in the tex, including
$s=0$), the mathematics of O1 on the design event, and the Boucheron–Bousquet–Lugosi (2005) Theorem 5.1 step of the
transfer lemma against the published text.

| # | Astra's finding | Response |
|---|---|---|
| 1 (blocker) | The tex and the signed working proof choose different numerical witnesses ($C_X$, onset, Step 3) | **Taken.** Now decision D0 (§8): the baseline is the paper's tex; HQ confirms or names the other. It does not change the plan's structure or lengths |
| 2 | R1 needs two support symbols and the original failure convention in the surviving proposition | **Taken; a writing requirement for K15–K16.** $r=\lvert R\cap\operatorname{supp}\beta^*\rvert\le k=\lvert\operatorname{supp}\beta^*\rvert\le s$: $r$ for the fixed-design core and the retained $m_n(t)$; $k$ for the theorem's centre and the bound on the support of the difference ($d_{\rm tr}=\min\{p,2k+j_t\}$); $s$ only for uniform constants. One sentence ($\lvert S\rvert>k+x\Rightarrow\lvert S\rvert>r+x$) replaces the support lemma. Kept: the null constant response (A0f l.100–103, A0i l.467–469), the Borel stratification by retained set, measurability of the posterior kernel and Fubini (A0i l.755–771); outer monotonicity for the final inclusion. $\sigma^2$ denotes the response-scale variance, $v$ the standardised one |
| 3 | O1: the support chain as written fails when the cap $K$ binds; the proposition's interface must change; $C_1$ grows if $C_T$ is dropped | **Taken.** §11 corrected: chain through $\lvert S\rvert\le m_n(t)$; restated proposition; variants O1a / O1b |
| 4 | O1's Lean impact is understated | **Taken.** §11 revised: signature and caller change; 1,306 is gross; Lean Dept to size it |
| 5 | Redirects are incomplete; D4 and the T2 hold have distinct outcomes | **Taken.** See the outcome table below |
| 6 | The length estimates use different denominators | **Taken.** §0 and §1 restated: −48% against the ≈ 32 pp printed proof, −25% against the 22.0 pp logical path; no ±10%; the 620 lines are not all R1; the three estimates are consistent, not independent; relocation, removal and joint savings are kept apart in §4 |
| 7 (minor) | R5, R6, R8, R7 hold under specific reading conditions | **Taken.** §5 K12 and §6 R5, R7, R8 reworded. R6: the merged design lemma keeps both probability bounds, the $\sigma_*^2$-scaled energy and coefficient claims, the arbitrary-$q$ and $M=1$ cases, (DG), (ND), (W), and an alias for (iv)′; references to `prop:B-conc`(a)–(g) in any surviving older proof are redirected |
| 8 (minor) | Complete the downstream record | **Taken.** Astra's table of consumers (its finding 8) is adopted as the checklist for the redirect list at CP-B: Cor 2G (paper and COR2G.md), Cor 3 (paper and COR3.md; the null-response fact gets a stable anchor in the collect step), Thm 3 (C.7 and the ordered reduction of Cor 2(i)), Appendix B and B2. The pinned working-proof citations stay as archival citations, with the new paper counterpart recorded next to each |

**Redirect outcomes that depend on decisions not yet taken** (Astra finding 5):

| Decision | Outcome | What the redirect list must then contain |
|---|---|---|
| D4 = the older misspecification branch stays | `thm:th-dist` is still cited at A0a l.219 and A0h l.17, 505, 541, 542 | the label `thm:th-dist` is kept on a three-line density consequence at note 3; nothing in A0h is edited |
| D4 = it goes, `lem:B-pop` and `lem:B-red` stay | A0h shrinks to the two lemmas (1.6 pp) | their prerequisites inside A0h are kept; l.505 is repaired to point to Theorem 1 / note 3 |
| D4 = it goes, and the twins `A3:M0`, `A3:R` replace the two lemmas | A0h goes entirely (0 pp) | `A5_cor3.tex` l.21 (two targets), 32, 607 redirected; `A3:R`(o)'s finite-moment and nonsingularity justification under A9′ checked |
| T2 removes the older selection branch | `lem:B-floor` is cited by Cor 2G (`A4_cor2g_part1.tex` l.726, 760) | T2 co-signs either a surviving `lem:B-floor` with its prerequisites (A0e l.94, 102–109, 133–141, 179, 192, 207), priced, or a redirect to `A2:design`; the §4 figure "0" for that block is T2's to confirm |

The plan's §4 budgets the second D4 outcome (two lemmas stay, 1.6 pp); the third would save 1.6 pp more.

## 15. Joint-cell decision (v1.2, after T2's comparison of the twin tools)

T2's clause-by-clause comparison arrived (`short/t2/audit/F3_partsAB_architecture.md` Part II). The lead's decisions are
in `JOINT_CELL.md` §7 (J1–J9), sent to T2 for co-signature. In short:
- **One Tools section in §A.1; where a twin exists the surviving text is §A.3's copy**, because it is identical in
  statement or strictly stronger (smoother and determinant bounds), complete where §A.1's proofs are sketched, and
  shorter; the items Theorem 1 and the later results need are added to it. Theorem 2's Parts C–D and Theorem 1's core
  then change references only. This is duplicate removal on both sides.
- **One notation: the working proofs'** (Q5 revised above).
- Two further cuts proposed by T2 on the shared copies are **not** taken now: one moves an internal constant ($c_1$;
  it waits on Q1), the other adds a hypothesis to a shared lemma.
- **Targets move:** Theorem 1's counted length ≈ 15 pp (v1.1: 16.5); §A.1 ≈ 12 pp (v1.1: 13.5); §A.3 about −4.3 pp
  (T2's count). Estimates, as before.
- §5's rows K1–K3, K12, K14 are read accordingly: K3's proofs of $\mathcal E_1$, $\mathcal E_2$ and the scalar facts, K12's
  prior, determinant and chi-square lemmas and the closed form in K14's neighbourhood are §A.3's text, not a rewrite
  of §A.1's.
- **Trace of $c_1$ (recorded at the manager's request; full table in `JOINT_CELL.md` §8).** $c_1$ appears only in the
  design tool (both copies), in Theorem 1's restatement and, through $(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}$,
  in bounds that need only $c_1\ge c_2$. No hit in Cor 2G, Theorem 3, Cor 3, Theorems 4 and 5 or their working proofs;
  Cor 2G's signed $193.9$ does not involve it. Lean states the design bounds with $1/576$ in two shared modules. So
  $c_1$ reaches no signed constant or rate; moving it stays "not now", pending D0/Q1, because it changes the paper's
  present witness and would leave Lean on the old value. The degenerate-direction cut stays "no": Cor 2G and Cor 3 do
  not verify its hypothesis verbatim.
