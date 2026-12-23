IMPORTANT: 1  NITPICK: 10

# Theorem 1 (density, Thm D) and Corollary 2(i), phase 1, round 1: judge rulings

Judge: Fable 5.2, effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Branch `dept/theory-t1` at
`36019749`; ledger and signed files on main `160f8cd8`.
Read: `BRIEF_PROVERS.md`, `BRIEF_COUNCIL.md`, `MERGED.md` in full, `REVIEW_CF.md`, `REVIEW_CA.md`, `REVIEW_CN.md`,
`CITE_VERIFY.md` in full, `Theory_work/LEDGER.md` (main), [LS] v1.1 (Thm D, Cor M1), `Dept/cor3/COR3.md` (main; header,
(II-a), C.6 with Lemma D⁺), [PD] §3.3, §4–§6, [D12] D.0–D.4, the Lean statement at `lean/thm1` `721cbf6f`
(`ThmD/Statement.lean`, `ThmD/Proof.lean`). Not read: the two drafts.

**What I checked myself.**
- **Pins.** LF-normalised sha256 today: [PD] `917441014785cc60`, [PM] `92a063a7dd52b1b4`, [D12] `111c31af7990b881`.
  They equal the pins of Lemma D⁺ in `COR3.md` C.6.
- **The size clause is already proved.** [D12] D.4: the bad set of (1.1) is
  $\{d_H>C\sqrt{t/n}\}\cup\{|S|>s_0+33\,t/\log n\}$. [PD] Lemma D-3.1(c2): on
  $(\mathcal G\cap\mathcal E^+_{\rm des})\setminus\mathcal N$, $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}=n^{-2c_HM}$,
  with the size clause inside $\mathrm{Bad}_t$. [PD] §6 Step 3 is the only place that drops it; Step 5's union bound
  is on $\mathcal G^c\cup\mathcal E^{+c}_{\rm des}\cup\mathcal N$ and does not change. No hypothesis, constant or
  threshold moves. The old statement follows from the new one by monotonicity, with the same $c_H$, $M_0$, $n_0(M)$.
- **Dependence of $C_1$.** [PD] §3.3: $C_\star$, $C'_\star$, $M_{0\star}$ are functions of $(s,A,\bar\kappa,c_\psi)$ only;
  $L$ enters $n_0(M)$ only. So $C_1=C'_\star/C_\star^2$ does not depend on $L$, as Lemma D⁺ says. [D12] D.0 has
  $M_0\ge16$, so $M_0\ge16C_\star^2$ and $C_1M\ge528$ at $C'_\star=33$ (note 4 is right).
- **Row texts.** The eight rows of §2.2 are verbatim the "Exact statement" cells of the ledger on main (checked by
  script). All eight have status "passed".
- **§3.5.** The prior-ratio identity and the bound $3^{-j}$ (it needs $p\ge2s_0+2j-3$) are correct, and so is the last
  step ($\lfloor C_1M\rfloor+1\ge2c_HM$ for all $M\ge M_0$ gives $C_1\ge2c_H$). The Bayes-factor bound from [T2] was not
  line-checked.
- **CF-2's example** (all $p=n$ predictors equal, $\beta^*=0$): A1–A4 and A6 hold, A5 fails, and every model of size
  $k\ge1$ has slab factor $nk/\{k(n-1)+1\}$. The outline is right; not line-checked.
- **The simulation grid.** `Experiments/S1S2/specs/settings.tsv` at `exp/P1M` `d97eecba`, 136 settings: $s_0\le10$,
  $\log p/\log n\le1.77$, $\rho\in\{0,0.35,0.6,0.7\}$, population signal-to-noise ratio at most 3.94 (S1) and 6 (S2).
- **Lean shape.** `thm_th_dist (s : ℕ) (A L cψ κbar : ℝ) … : ∃ cH …, ∃ M0 …`: every witness is chosen after `L`.

The three seats agree that every route is valid, that the clause hides no assumption, and that the old statement
follows. No seat and no prover disputes that a statement is true. The citation record is 16/16 VERIFIED and V-1 is
answered in full.

## Remark table

| Remark | Ruling | Item | Reason |
|---|---|---|---|
| CF-1, CN-1 (Corollary 2(i) matches Lemma D⁺ in the display, not in the constant clause) | **IMPORTANT** | J1-1 | Sustained. The signed Corollary 3 (II-a) says that $C_1$ "depends only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$". Phase 2 edits will break the pins of Lemma D⁺, so Corollary 3 must then cite Corollary 2(i), and that statement must carry the dependence. The statement freezes at this signature; a later fix goes back through phase 1. Not adopted from CF-1: "$C_1=C'_\star/C_\star^2$" inside the statement (proof symbols; it stays in note 4). Not adopted from CN-1: leaving the dependence in a note only. |
| CF-2, CA-1, CF-8, verifier findings 1–2 (A5 in a density theorem; V-1; Prop. NEC) | NITPICK, apply | N-1 | The L-05 route stands for Theorem 1 on Zhang–Huang (4.5) and Bickel–Ritov–Tsybakov; no seat disputes it. V-1 is answered, so §2.3 must say that the Song–Liang leg does not apply here, and must not lean on NEC. The scope goes into the L-05 Test (Ledger rulings). |
| CF-3, CN-3(2) (nonsingular $\operatorname{Var}(x_{\mathcal C})$ now used by Corollary 2(i)) | NITPICK, apply | N-2 | True: the centre $\lvert S_0^{\mathcal C}\rvert$ of (2) needs a unique $\beta^{\mathcal C}$. No assumption is added; the clause is in L-09 with a passed Fundamental ruling for exactly this. A where-used line is missing. |
| CF-4, CN-3(1) (retained and population $s_0$; "identity of events") | NITPICK, apply | N-3 | True and simpler than the plan of §3.2: the retained support is a subset of $\operatorname{supp}\beta^*$ on every data set. |
| CF-5, CA-4, CN-4 (V-2 says "every simulated design") | NITPICK, apply | N-4 | The sentence contradicts the next one. V-2 is a derivation and carries no route, so nothing is pending. I read the grid; exact text below. |
| CF-6, CN-5 (Lean delta: declarations, names, guard, decision log) | NITPICK, apply | N-5 | The delta is complete for statements. The list of declarations has gaps and one ambiguity (L-Δ3 keeps the names that L-Δ4 changes). Planning only; names are the Lean Department's choice. |
| CF-7 (which notes the signature freezes) | NITPICK, apply | N-6 | Ruled below: note 6 and the numbers of note 4 are commentary outside the signed statement. |
| CA-2 (quantifier in note 6 and §3.5) | NITPICK, apply | N-6 | True: with $p=2$ the hypotheses of Theorem 2(b) hold and the size event is empty. The note must say "there is a law sequence". |
| CA-3 ($d_1$ in §3.1 step 4) | NITPICK, apply | N-7 | True: [D12] D.1 has $d_1=\min\{p,2s+\lceil32t/\log n\rceil\}$ with $s=\lvert\operatorname{supp}\beta^*\rvert$. A slip of the sketch. |
| CN-2 ([SCA] item 4 is for intersections) | NITPICK, apply | N-8 | True. Pass to the complement, as `COR3.md` C.6 step 2 does. |
| Verifier findings 3–5 and notes (item 16 locator; item 4 provenance; DOIs) | NITPICK, apply | N-9 | Bookkeeping in §6. |
| Judge (O-8 would break the pins of the signed Corollary 3) | NITPICK, apply | N-10 | `COR3.md` marks Corollary 3 REVISIT on any change to [PD] §3.3, §5, §6. O-8 plans to edit them in phase 2. |

REJECT: none. Nothing theorem-breaking in this round.

## Required fixes

**J1-1 (the dependence of $C_1$ in both statements).**
1. §1.2, insert directly after display (1), before "Here $n_0(M)$ depends only on …":
   > The constant $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only.
2. §1.3, insert directly after display (2), before "$n_0(M)$ is that of Theorem 1 …":
   > The constant $C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only.
   Nothing else in §1.2 or §1.3 changes. The existential clause keeps one list, $(s,A,L,c_\psi,\bar\kappa)$, for the
   three constants, as proposed and as locked for $c_H$, $M_0$.
3. §0, first bullet, replace "it is then Lemma D⁺ of [C3] §3.4, word for word." by:
   > it then has the display, the hypotheses, the constants $c_H$, $M_0$, the threshold $n_0(M)$ and the dependence of $C_1$ of Lemma D⁺ of [C3] §3.4. Lemma D⁺ is this statement with the witness $C_1=C'_\star/C_\star^2$ named (note 4).
4. §1.6: add the new sentence to the rows "Theorem 1, constants" and "Corollary 2(i)". In "Why", item 1, replace the
   last sentence by: "With (2) and the sentence after it, Corollary 2(i) states everything that Corollary 3 takes
   from Lemma D⁺, at its original threshold."
5. §3.4, last sentence, add: "$C_1$ is a function of $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ ([PD] §3.3, with
   $s_{\mathcal C}$ for $s$)."
6. §4. L-Δ1 (new text) and L-Δ5 gain the sentence. L-Δ2, row "Witnesses", add: "The statement also says that $C_1$
   can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only. In the present Lean shape every witness is chosen after
   `L`, so the quantifier order does not express this. To carry it, `C1` is bound before `L`, or is a named function
   of `(s, A, cψ, κbar)` (in the proof it is `33 / Cs ^ 2`, and `Cs` comes from `dist1_good`, which does not take
   `L`); or `DECISIONS.md` records that Lean proves the list with `L`. The choice is the Lean Department's."
7. O-4, replace the last sentence by: "Once Theorem 1 is signed (final), Corollary 3 is marked REVISIT for citation
   and pins only, by the rule in its own header. Edits due there, none mathematical: in (II-a), 'Let $c_H$, $M_0$ be
   the constants of Corollary 2(i) and $C_1$ the constant of Lemma D⁺ (§3.4), which depends only on
   $(s_{\mathcal C},A,c_\psi,\bar\kappa)$' becomes 'Let $c_H$, $M_0$ and $C_1$ be constants of Corollary 2(i), with $C_1$
   depending only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$'; C.6 cites Corollary 2(i) in place of the pinned lemma; the
   header pin line, Part D and F-7 follow."

**Nitpicks to apply in the same round** (N-6 contains statement-side text).

- **N-1 (§2.3, row L-05 and V-1; O-6; O-7; item 15).** Row L-05: replace "Same type, a floor that may tend to zero on
  sets of moderate size: items 9 and 1 (Condition 3). See V-1 for the use in a density theorem" by "Same type: item 9.
  Item 1, Condition 3, is a condition of Song and Liang's selection theorem and is not a leg for Theorem 1 (item 15)".
  Rewrite V-1 as a result, not a request: Song and Liang's Theorems 1–2 and Corollary 1 assume no floor on a Gram or
  correlation matrix (record, item 15); Theorem 1 asks A5, which supplies the Gram floor and (ND) of the proof, used
  for the rate with a fixed prior and for the size clause. State no necessity: NEC is a draft, fixed-design and
  in-sample, and is not used. CF-2's example may be added next to §3.5 under the same rule (line-checked in phase 2,
  or dropped); it is not a gate. §1.4: after "no fixed eigenvalue floor are needed" add "; what is asked is that no
  predictor is an exact or near-exact linear combination of a few others (A5)". O-6: replaced by the Ledger rulings
  below. O-7: add "the sentence of [LS] l.149–150 is for Writing and HQ, outside this theorem".
- **N-2 (§2.1, §3.4, §1.5 note 5).** §2.1, row A9′, and §3.4: add "A9′, nonsingular $\operatorname{Var}(x_{\mathcal C})$:
  makes $\beta^{\mathcal C}$ unique, so it defines $S_0^{\mathcal C}$, the centre of the size clause of (2)". Note 5, add:
  "Under A2 and A5, for $n\ge n_0(M)$ the coefficient vector with at most $s$ nonzero entries is unique (two such
  vectors differ on at most $2s\le C_qM\log n$ predictors, inside the A5 window), so $s_0$ is a feature of the law."
- **N-3 (§3.2, fourth and fifth bullets; O-8).** Write "an identity of events on $\mathcal E^+_{\rm des}$". Add: "On
  every data set the retained support is a subset of $\operatorname{supp}\beta^*$, so
  $\{|S|>|\operatorname{supp}\beta^*|+x\}\subseteq\{|S|>s_0^{\rm ret}+x\}$; Lemma D-3.1(a) gives equality on
  $\mathcal E^+_{\rm des}$."
- **N-4 (§2.3, V-2).** Replace from "A6 holds with $\bar\kappa$ the largest …" to the end of V-2 by:
  > A6 holds with $\bar\kappa=6$: the population signal-to-noise ratio is at most 3.94 in S1 and at most 6 in S2. A2 and A3 hold with $s=10$ and $A=2$ ($s_0\le10$; $\log p/\log n\le1.77$). So A1–A6 hold on every design of the S1 and S2 grids (`Experiments/S1S2/specs/settings.tsv`, branch `exp/P1M`, `d97eecba`, 136 settings), with $L=1$ and $c_\psi=3/17$ (the value at $\rho=0.7$). The $p=10^6$ runs are not covered: their specification was not read ([C3] O-8).

  The provers confirm the numbers against the file when they apply this.
- **N-5 (§4).** L-Δ3 and L-Δ4: say that the Lean Department decides which declarations keep the names
  `thm_th_dist` and `thm_th_dist_window` (`Lean/scripts/check.sh` lists them), and that a kept density-only form gets
  its own name. L-Δ4: the new witness is `∃ C1 : ℝ, 0 < C1 ∧ …`, before `∃ N` in the companion. Add to the list:
  `Dist/Dist1/Pointwise.lean` (`dH_sq_good`; the size half of the inclusion has no lemma today); the bridge
  `supSize (tr.β n)` = `(tr.S0 n).card`; `postProb_dH_affine` (`Scale/Basic.lean`) as the existing joint-event scale
  lemma; the docstrings of `ThmD/Companion.lean`, `ThmD/Proof.lean`, `Dist/Dist1.lean`; `Lean/DECISIONS.md` row L-9.
  O-8: add the paper file `03_theory.tex` l.229–237, quoted by `ThmD/Statement.lean`.
- **N-6 (§1.5: what the signature freezes; notes 4 and 6).** Ruling of record: the signed statement is §1.1–§1.4 and
  notes 1, 2, 3, 5, 7, 8 of §1.5. Notes 4 and 6 and §3.5 are commentary. Phase 2 may correct, complete or delete them,
  and that is not a statement change. Mark them so:
  - Note 4, heading: "**$C_1$ (commentary; not part of the signed statement).**" Its sentence on the dependence now
    restates §1.2; add "in Corollary 2(i), with $s_{\mathcal C}$ for $s$".
  - Note 6, replace by:
    > 6. **A slack of order $M$ is necessary (commentary; not part of the signed statement; §3.5, line-checked in phase 2 or deleted).** If $C_1<2c_H$, there is a law sequence that satisfies the hypotheses of Theorem 1 and of Theorem 2(b), with $p\to\infty$, on which the display fails for every large enough level $M$ and all large $n$. In particular "$|S|>s_0$" cannot replace the size clause on the whole class at any level with $c_HM>\tfrac12$.
- **N-7 (§3.1 step 4).** Write $d_1=\min\{p,\,2|\operatorname{supp}\beta^*|+\lceil32t/\log n\rceil\}$ ([D12] D.1; [PD]
  §4(4)).
- **N-8 (§3.1 step 1).** Write "[SCA] item 4 preserves $\{d_H\le\epsilon_n,\ |S|\le s_0+C_1M\}$, hence its complement,
  the event of (1)".
- **N-9 (§6).** Header: "all DOIs confirmed (`CITE_VERIFY.md`)". Item 4: delete the third-party note. Item 15:
  "answered; record item 15". Item 16: "Theorem 1 (Dimension), arXiv:1403.0735v3 p. 10; slack multiplicative in $s_0$,
  fixed design, limit form: related work only".
- **N-10 (O-8).** Phase 2 does not edit [PD], [PM] or [D12] in place: their pins are inputs of the signed
  Corollary 3. The final proof of Theorem 1 goes in its own file and cites them at the pins, with the changed lines
  (statement, $C_1$ in §3.3, the event of §5, Steps 3 and 5) written out there. [LS] is edited by the manager at the
  final signature. If HQ prefers to edit [PD], it re-pins Corollary 3 in the same commit.

## Statement changes after this ruling

Against [LS] v1.1, and nothing else:
1. Theorem 1: "$c_H>0$ and $M_0$" becomes "$c_H>0$, $M_0\ge1$ and $C_1>0$"; the draw event gains "or
   $|S|>s_0+C_1M$"; one sentence on the dependence of $C_1$ (J1-1).
2. Corollary 2(i): "$S_0^{\mathcal C}$ in place of $S_0$", display (2), the same sentence for $C_1$.
3. Plain English of both; $d_H$ written with a dominating measure (wording).

Hypotheses, $c_H$, $M_0$, $n_0(M)$, both probability levels, Corollary 2(ii): unchanged. No assumption is added,
removed or changed.

## Ledger rulings

‹commit› = the commit that carries this file on `dept/theory-t1`.

**Row texts: none.** No NEW row, no CHANGES. The tags of §2.1 are accepted: uses L-01 … L-06 (Theorem 1); uses
L-09, L-10 and the candidate forms of L-03 … L-06 (Corollary 2(i)). No theorem is marked REVISIT by the ledger.

**Statuses: none.** L-01 … L-06, L-09, L-10 stay "passed". The passes cover Theorem 1's window $c=C_qM+1$: each row is
stated for every fixed $c$, and the implied-by legs bound every set and every direction.

**"Theorems using it": no change.** "Thm D (density)" is Theorem 1 and "Cor M1 (many candidates)" is Corollary 2;
both are already in the cells of the rows used, with the right qualifiers. Nothing is added now or at the signature.

**L-05, Test (append at the end of the cell; exact text).**
> Scope for Theorem 1 (a density theorem): the Song and Liang (2015) leg does not apply. Their Condition 3 is a condition of their selection and screening theorem (Theorem 3, p. 956); their density theorems (Theorems 1 and 2, pp. 952–953, and Corollary 1, p. 954) assume no lower bound on an eigenvalue of a Gram or correlation matrix of the predictors. For Theorem 1 the test rests on Zhang and Huang (2008), (4.5), and on Bickel, Ritov and Tsybakov (2009), Assumption 2. In Theorem 1, A5 supplies the Gram floor and the non-degeneracy condition of the proof, used for the rate $\sqrt{\log n/n}$ with a fixed prior and for the model-size clause; it is not shown necessary there. Known limit: an exact linear dependence among at most $c\log n$ predictors (duplicated columns, a full set of dummy columns, compositional parts) violates A5.

**L-05, Evidence (append).**
> ; T1 phase 1 R1 JUDGE_RULINGS.md (dept/theory-t1 ‹commit›); T1 phase 1 R1 CITE_VERIFY.md (dept/theory-t1 74cfa620), items 1, 15

**L-02, Evidence (replace the parenthesis after "16").**
> (item 16 read there from a third-party posting of the journal file; re-read in the publisher's journal PDF, p. 651: T1 phase 1 R1 CITE_VERIFY.md (dept/theory-t1 74cfa620), item 4)

These are Test and Evidence additions. No row text changes, so no REVISIT.

**Suggested change-log line.**
> 2026-12-06: Theorem 1 judge, phase 1 R1 (dept/theory-t1 ‹commit›): rows L-01–L-06, L-09, L-10 used as they are (no NEW, no CHANGES; passes stand). L-05 Test extended (scope for a density theorem; role of A5 in Theorem 1; known limit) and Evidence extended; L-02 Evidence note updated. No row text, status or users cell changed; no REVISIT.

**Outside the ledger.** Corollary 3 carries its own rule (header of `COR3.md`). It is marked REVISIT, for citation
and pins only, when Theorem 1 is signed (final) and [LS] Cor M1(i) changes (J1-1, point 7; N-10). The old statements
of Theorem 1 and Corollary 2(i) follow from the new ones with the same constants, so no other user is affected.

## Pause check

**No pause.** Round 1 of 5. No prover and no seat disputes that a statement is true. No empirical route is
proposed, so no threshold can fail.

## Phase-1 safe-stop check

**Verdict: not yet ready for signature. One more round is needed, as a fix-check only.** J1-1 changes statement
text, and the protocol asks the judge to rule it resolved. Round 2: Prover-F applies J1-1 and N-1 … N-10 (Prover-A
reads the result); the council checks J1-1 only; the judge rules. No new mathematics is involved.

Against the protocol's list:
1. **Issues.** J1-1 open until round 2. Nothing theorem-breaking in round 1.
2. **Every assumption has a passed test in the ledger.** Yes: L-01 … L-06, L-09, L-10, with the Test additions above.
   No row is pending.
3. **The sketch uses every assumption.** Yes (§3.3, §3.4), once N-2 records the use of the nonsingularity clause of
   A9′. The candidate forms of A3–A6 are used through Theorem 1 applied to the candidate problem; that counts as used.
4. **Haiku ledger check.** Not yet run; it runs on the round-2 text. §2.2 matches the ledger on main today.
5. **Signature** by HQ and its two advisers.

**Owed, none a gate for phase 1.**
- For the signature package, one line each: one statement change, no assumption change; A5 is asked where Song and
  Liang's density theorems ask no design floor, it buys the fixed prior at the rate $\sqrt{\log n/n}$ and the size
  clause, and its necessity is not shown; Corollary 3 goes REVISIT (citation and pins) at the final signature; the
  compiled Lean theorem becomes a corollary of the new statement and the new statement needs Lean work.
- Phase 2: line-check or delete §3.5 (and CF-2's example, if added); write out N-3; keep the pins (N-10).
- Writing and HQ: the sentence of [LS] l.149–150 on the necessity of A5 through Prop. NEC (a draft; fixed design,
  in-sample).
- The $p=10^6$ design specification is still unread ([C3] O-8).
