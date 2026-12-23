# Team T1 brief: shortening Theorem 1 + Corollary 2(i) (phase CP-A: audit and routes)

Lead: Fable 5.2 (T1 lead). Charter: `Theory_work/Dept/short/BRIEF.md` (read it in full first; it overrides this file).
This file is the common context for every T1 agent. Your own assignment is in your task message.

## 1. Goal of this phase
Owner order: make the proof of Theorem 1 with Corollary 2(i) **as short as possible, fully rigorous, statements frozen**.
This phase (CP-A) produces a **plan**, not the rewritten proof: a length ledger, the §5 audit table (redundancies, long
logic chains, dead weight, better tools), and candidate shorter routes with target lengths and risks. HQ signs the plan
before the bulk writing. So: find and size the cuts; sketch a route only as far as needed to judge that it is rigorous
and how long it would be.

## 2. What is frozen (hard rule)
- The signed statement, assumptions and constants: `Theory_work/Dept/t1/THM1.md` Part A (§1.1–§1.4 and notes 1, 2, 3, 5,
  7, 8) and Part B; `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.3; the signed Lean statements
  (`Lean/SmcBvs/ThmD/Proof.lean`: `thm_th_dist`, `thm_th_dist_window` and the two `_density` forms; map in
  `Lean/CP1_thm1_size.md`).
- A route that needs a stronger assumption, a weaker conclusion or worse constants/rates is **not** a shortening. List it
  separately as an "owner option"; do not build on it.
- Notes 4 and 6 and Part D of THM1.md (Propositions S and C) are commentary, not part of the signed statement.
- Never edit frozen files (THM1.md, the appendix .tex, the pinned inputs, `Lean/`). Write only the file named in your task.
- Other results cite the same lemmas (Thm 2, Thm 3, Cor 2, Cor 2G, Cor 3, Thm 4, Thm 5, Lean). Any removal, merge or
  restatement must say where the item is used elsewhere. Items in the shared §A.1 that Thm 2 also uses must be marked
  **SHARED** (the manager coordinates those with Team T2).

## 3. What counts toward the length
- Paper: §A.2 = `Manuscript/jrssb_draft/appendix/A1_thm1.tex` (pp 103–114 of `Manuscript/jrssb_draft/main.pdf`) plus the
  part of the shared §A.1 (`A0*.tex`, pp 47–102) that Theorem 1 / Corollary 2(i) actually use.
- Signed working proof: `Theory_work/Dept/t1/THM1.md` and the pinned files it cites.
- Lean: the lines of the Lean files that the Theorem 1 mains depend on (import closure of `Lean/SmcBvs/ThmD/Proof.lean`).

## 4. Map of the proof chain (starting points; verify, do not trust)
| Block | Paper (appendix) | Working proof (paths under `Theory_work/`) | Lean (`Lean/SmcBvs/`) |
|---|---|---|---|
| Assembly: Thm 1 from the pieces; constants; support lemma; joint bound; notes 3, 5, 8 | `A1_thm1.tex`, `A0f_proof_D.tex`, statements in `A0d_cited.tex` | `Dept/t1/THM1.md` C.0–C.9; [PD] `Dept/wave2/D/PROOF.md` | `ThmD/*`, `Size/Tail`, `Assumptions`, `Model` |
| Cor 2(i): candidate reduction | `A1_thm1.tex` (Cor part), Lemma R-M1 in `A0h_proof_M.tex` | THM1.md C.7; [PM] `Dept/wave2/M/PROOF.md` §8.1 | (check) |
| Commentary: Prop S (slack of order M), Prop C (A5 cannot be dropped) | `A1_thm1.tex` last two subsubsections | THM1.md Part D | none expected |
| Fixed-design core (Lemma X: posterior bound given the design) and its auxiliary lemmas | `A0i_cited_proofs.tex` (Prop B-contract, first part; auxiliary lemmas) | [D12] `Wave3/W3-DIST/lemmas/DIST12.md` D.4 Step 1; `Wave3/W3-DIST/lemmas/X.md` | `Dist/LemmaX`, `Dist/Dist1`, `Posterior/*`, `Prior/*`, `Probability/*` |
| Transfer (sample to population norm on sparse vectors) and Hellinger reduction | `A0i_cited_proofs.tex` (Prop B-contract, transfer part) | [D12] D.1–D.3; `Wave3/W3-DIST/work/B_transfer/T.md`, `H.md` | `Dist/Transfer`, `Hellinger/*`, `LinAlg/Net` |
| Design event | `A0e_design.tex`, statements in `A0d_cited.tex` | [DES] `Dept/wave2/shared/L-DES.md`; `Dept/a6_snr/BRIDGE.md` | `Design/*`, `LinAlg/*` |
| Scale reduction and tools | `A0c_tools.tex`, `A0a_setting.tex`, `A0b_notation.tex` | [SCA] `Dept/wave2/shared/L-SCALE.md` | `Scale/Basic` |

Theorem 2's proof, for cross-theorem duplicates: `A2_thm2.tex`, `Theory_work/Dept/t2/THM2.md`, Lean `ThmS/*`.

## 5. Audit categories (charter §5)
- **R1 redundancy:** the same bound/event/estimate proved twice (also across Thm 1, Thm 2, §A.1); lemmas that are special
  cases of others; hypotheses re-checked; parallel cases one argument covers.
- **R2 long chain:** A ⇒ B ⇒ C ⇒ D where A ⇒ D directly or by one standard result; single-use intermediate lemmas;
  detours through statements stronger than needed; ε/constant bookkeeping one uniform constant absorbs.
- **R3 dead weight:** lemmas, cases, remarks, cross-checks nothing downstream uses; generality beyond the signed statement.
- **R4 better tool:** a known theorem (exact citation: source, theorem number, hypotheses checked) or a cleaner
  decomposition (another good event, another order of the union bound) that collapses several steps.

## 6. Output format (every audit report)
Write one Markdown file at the path given in your task. Keep it under about 300 lines. Math in LaTeX (`$...$`).
1. **Length ledger** for your block: per step/lemma, paper lines (tex) and approximate pages, working-proof lines, Lean
   lines (file and declaration ranges). Say which parts Theorem 1 actually uses.
2. **Audit table**, one row per item:
   `ID | cat (R1–R4) | location (file:lines, label) | what is redundant/long | proposed action | est. saving (paper lines / pp; Lean lines) | used elsewhere (Thm 2…5, Cors, Lean) / SHARED? | risk to rigour or to the frozen statement | confidence (H/M/L)`
3. **Top cuts**: your five largest safe savings, in order.
4. **Route ideas** (if any): a different architecture for your block, with a rigour sketch and target length.
5. **Owner options**: anything that would be shorter only with a changed statement/assumption/constant. Listed, not adopted.
6. **Open questions** for the lead.

## 7. Working rules
- You are in a shared checkout on branch `dept/theory-t1-short`. **Do not run `git switch`, `git commit`, `git stash` or
  any command that changes the working tree other than writing your one report file.** The lead commits.
- No Lean builds and no NOTS use. Read Lean as text. Light local scripts (grep, line counts) are fine.
- All results are asymptotic by design; do not flag "holds only for large $n$" as a weakness.
- Be concrete: cite file and line ranges. Do not pad. A claim that a step can be cut must say why the result still follows.
- Do not start subagents.
- Finish by replying with a 10-line summary: the file path, total estimated saving, the top three cuts, any blocker.

## 8. Addendum, 2026-12-08 (HQ orders relayed from the owner; they override §1–§7 where they differ)
1. **Critical-path method first.** The owner expects most of the length to be tangents. Every item of §A.1 and §A.2
   (each lemma, proposition, remark, paragraph, case, constant) gets one label:
   - **ON-T1**: the signed Theorem 1 / Corollary 2(i) logically needs it (a `\ref` to it is not enough: a cross-check,
     a restatement or a sharper-than-needed constant is not needed);
   - **ON-T2**: Theorem 2 / Corollary 1 needs it (mark **SHARED** if both);
   - **LATER**: only a later result needs it (Thm 3, Cor 2(ii), Cor 2G, Cor 3, Thm 4, Thm 5). It stays, compressed, and
     goes on the redirect list; nothing on those results is rewritten now (savings there go to `LATER.md`);
   - **OFF**: nothing needs it. Remarks, complements, side results, generality beyond the signed statement, alternative
     proofs, constants sharper than needed, examples, sanity checks, motivation and restatements inside proofs. These
     are cut.
   Then the proof is rebuilt straight along the path.
2. **§A.1 (the 56-page shared appendix) is the main target.** Largest files: `A0i_cited_proofs` (~1,100 lines),
   `A0h_proof_M` (~640), `A0c_tools` (~315), `A0e_design` (~290); the overlap of `A0d` (statements) with `A0i` (proofs);
   notation duplicated between `A0a`/`A0b` and the main text. Wherever a published result covers a claim exactly
   (theorem number, every hypothesis checked), cite it and delete the proof.
3. **Clean is a hard constraint.** A rewritten section must read at least as clearly as now: full rigour, every step
   justified, consistent notation, no "it can be shown". A cut that makes the proof harder to follow is not a gain.
4. **Ownership of §A.1.** Items only Theorem 1 uses: the T1 lead. Only Theorem 2: the T2 lead. Both: the joint cell;
   the T1 lead decides, the T2 lead co-signs. Items later theorems use may be rewritten or merged but must stay valid for
   them (redirect list); outright removal waits for that theorem's turn.
5. **Reports** therefore add, per unit in the ledger: the path label and the pages (or lines) ON vs OFF.
6. Highest-yield moves first: exact citations, merging duplicate estimates, one good event, one uniform constant.

## 9. OWNER RULE, 2026-12-08 (relayed by HQ; overrides everything earlier in this file, including §6 item 4 and §8 item 6)
**The assumptions do not change, and it must be the SAME mathematical proof, only shorter.**
- **Keep:** the same strategy, skeleton, key ideas and main lemmas, each in the same role.
- **Allowed ways to shorten, and no others:** cutting tangents; removing duplicated steps and estimates; inlining lemmas
  used once; compressing bookkeeping; tighter writing.
- **Withdrawn:** rival routes; a different good event or decomposition; a different order of the union bound; new
  replacement proofs.
- **Citations:** allowed only if the published result states EXACTLY a step the proof already does, with the skeleton
  unchanged. Each such citation is listed at CP-A.
- **Route changes** may be listed at CP-A only as options for the owner. They are not carried out, and nothing is built
  on them.
- **Correspondence table:** an old ↔ new table for every main step is kept; Astra and HQ check it at CP-B.

Consequences for the reports: every proposed cut is tagged with its kind (TANGENT / DUPLICATE / INLINE / BOOKKEEPING /
WRITING / EXACT-CITATION). Anything that changes an event, a decomposition, a union-bound order or replaces a proof goes
under "Owner options" only, in a few lines, with its estimated saving.

## 10. Owner refinement, 2026-12-08 (relayed by HQ; refines §9)
- **Priority 1 (main, first):** the same proof, made as efficient as humanly possible (§9 applies in full).
- **Priority 2 (door open, high bar):** a NEW strategy under the SAME assumptions and statement.
  - Only once the same-proof floor is known (the CP-A estimate), and only if that floor is still long.
  - Scouting is limited to one Fable plus helpers, at sketch level only.
  - Dossier per candidate route: the sketch; estimated length against the floor; error risk; Lean impact (the existing
    Theorem 1 Lean code would be rewritten); verification plan; confidence.
  - The owner decides. Nothing is carried out without his go.
