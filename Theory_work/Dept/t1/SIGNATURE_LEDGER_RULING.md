VERDICT: no "Theorems using it" cell changes at this signature. One change-log line is added. No row text, Test, Evidence or Status changes; no REVISIT.

# Theorem 1 + Corollary 2(i): ledger ruling at the signature

Judge: Fable 5.2, effort high, 2026-12-06. Read: `Theory_work/LEDGER.md` on main `82dfc41c` (the file last changed
at `8b4974b5`): the users cells of L-01 … L-10 and the change log; `Dept/t1/THM1.md` (signed; final proof
`dept/theory-t1` `1a490eb3`, merged to main `330e884d`); my phase-1 rulings (`f269b637`, `d9730ddf`), which said that
nothing is added to a users cell "now or at the signature".

## 1. Ruling: no users cell changes

The eight rows used, as they read on main today, with the entries that belong to this signature:

| Row | Entry for Theorem 1 | Entry for Corollary 2(i) | Change |
|---|---|---|---|
| L-01 | "Thm D (density) ✓" | "Cor M1 (many candidates) via A9′" | none |
| L-02 | "Thm D (density) ✓" | "Cor M1 (many candidates) via A10" | none |
| L-03 | "Thm D (density) ✓" | "Cor M1 (many candidates) cand." | none |
| L-04 | "Thm D (density) ✓" | "Cor M1 (many candidates) cand." | none |
| L-05 | "Thm D (density) ✓" | "Cor M1 (many candidates) cand." | none |
| L-06 | "Thm D (density) ✓ (with A4, A5)" | "Cor M1 (many candidates) cand." | none |
| L-09 | — | "Cor M1 (many candidates) ✓" | none |
| L-10 | — | "Cor M1 (many candidates) ✓" | none |

Every entry is accurate for the signed text: these are the rows and the qualifiers of `THM1.md` Part B and C.9.

Reasons.
1. **Precedent.** The three signature entries that changed cells (Theorem 5, Corollary 3, Corollary 2G) only removed
   a marker, "(phase 1, proposed)" or "(B1, proposed)", that had been added when the result entered the ledger. "Thm D
   (density)" and "Cor M1 (many candidates)" are seed labels from [LS] v1.1 and carry no marker. Theorem 2 is the
   matching case: it was signed, and its cells still read "Thm S(a) (inclusion)", "Thm S(b), Cor S1"; no cell changed.
2. **The users column records use, not signature.** The signature is recorded in `THM1.md`, in `HQ_DECISIONS.md` and
   in the change log.
3. **"Cor M1" cannot be relabelled now.** Only item (i) is signed. Corollary 2(ii) is still in protocol with
   Theorem 3, and the same entry covers both items (in L-07 it covers (ii) alone).
4. **A partial rename would mix labels.** Writing "Theorem 1" for "Thm D" while "Thm S", "Cor S1", "Thm M" and
   "Cor M1" stay would leave two naming schemes in one cell.

**Recommendation, not part of this ruling.** When Theorem 3 + Corollary 2 are signed, one bookkeeping pass can
replace all five seed labels by the paper numbers (Thm D → Theorem 1, Thm S → Theorem 2, Cor S1 → Corollary 1,
Thm M → Theorem 3, Cor M1 → Corollary 2) in every row at once, qualifiers kept. That is for the judge of that
signature to rule.

## 2. Change-log line to add (exact text)

Append to "## Change log". ‹commit› = the commit that carries this file on `dept/theory-t1`.

> - 2026-12-06: Theorem 1 + Corollary 2(i) SIGNED (HQ under owner delegation; final proof dept/theory-t1 1a490eb3, merged to main 330e884d). Per the Theorem 1 judge, signature ledger ruling (dept/theory-t1 ‹commit›): no "Theorems using it" cell changes. "Thm D (density)" in rows L-01 … L-06 is Theorem 1 and "Cor M1 (many candidates)" in rows L-01 … L-06, L-09, L-10 is Corollary 2; both are seed labels with no "(proposed)" marker, as for Theorem 2. Corollary 2(ii) stays in protocol with Theorem 3. No row text, Test, Evidence or Status changed; no REVISIT.

## 3. Outside the ledger, for the manager

- [LS], [PD], [PM], [D12] and `Dept/cor3/COR3.md` are unchanged on main since `fb594821`, so the pins of Corollary 3
  still hold today.
- Corollary 3's own rule (header of `COR3.md`) fires when [LS] Cor M1(i) is edited to the signed text. From then it
  is REVISIT for citation and pins only; the edit due is in `THM1.md` G-2 and phase-1 O-4. This is not a ledger
  status: no row changes.

## 4. Diff check after the signature: `THM1.md`, D.3(iv) (`dept/theory-t1` `b16b0450`)

**Verdict: ACCEPT. The sentence is correct and in scope. Parts A and B are untouched. One header line is owed (exact
text below).**

**The diff.** `da3cca56` → `b16b0450` is one hunk, inside the proof of D.3(iv) (7 lines added, 1 removed; the old
closing sentence is kept after the new text). Against the checked final file (`1a490eb3`) the only other hunk is the
status paragraph of l.3, changed at the signature. By script: Part A still equals §1.1–§1.5 of
`phase1/PROPOSAL_FINAL.md` character for character, and Part B is identical to the checked file.

**Correctness, step by step.** The law is $x=(z,\dots,z)$, $y=\varepsilon\sim N(0,1)$ independent of $z$.
- *"A1 holds exactly for the triples $(0,\beta,1)$ with $\sum_j\beta_j=0$."* Correct. $x^\top\beta=cz$ with
  $c=\sum_j\beta_j$, and the residual $y-\alpha-cz$ has covariance $-c$ with $z$. Independence of $x$ forces $c=0$;
  then the residual is $\varepsilon-\alpha$, which is $N(0,\sigma^2)$ only for $\alpha=0$, $\sigma=1$. Conversely every
  such triple satisfies A1.
- *"For every such $\beta$ with $s_0'\le s$ the law $f^*$ is the same, A2 and A6 hold."* Correct: $x^\top\beta=0$
  almost surely, so the conditional mean and $\operatorname{Var}(x^\top\beta)=0$ do not depend on $\beta$. A3 and A4 do
  not involve $\beta$.
- *"The event of display (1) with centre $s_0'$ contains $\{|S|>s_0'+C_1M\}\supseteq\{|S|>m\}$, $m:=s+\lfloor C_1M\rfloor$."*
  Correct: $|S|$ is an integer, so $|S|>s_0'+C_1M$ iff $|S|>s_0'+\lfloor C_1M\rfloor$, and $s_0'\le s$.
- *"Because the limit of (iv) holds for every fixed $m$, display (1) fails in the same way."* Correct: $m$ is fixed,
  $\gamma=c_HM>\tfrac12$, and the posterior does not depend on which triple is named.
- *"Lemma C.6 does not apply."* Correct: its eigenvalue condition fails at $T=\{1,2\}$.

The letter $m$ is redefined two sentences after $m:=\lfloor C_1M\rfloor$. The redefinition is explicit and (iv) is
stated for every fixed $m$, so nothing is ambiguous. No edit is required.

**Scope.** In scope. The text is in Part D, which is commentary outside the signed statement (phase-1 freeze
ruling N-6). It adds no hypothesis and no new claim: it uses only (iv), already proved, and it closes the one reading
the proposition left open, that the failure might depend on which sparse representation is called the truth. It
agrees with the remark after Lemma C.6 ("without A5 the vector $\beta^*$ in A1 need not be unique"). It does not
widen what Proposition C shows: the "not claimed" list and the carry-forward sentence for the paper stand as ruled.

**Owed: one header line.** The header of `THM1.md` still says "with the edits of that ruling and no other". Insert
after that sentence, as Corollary 3's file records its sign-off edit:

> One text edit after the signature: D.3(iv), the sentences on the non-unique triple of A1 without A5 (adviser Fable; judge ACCEPT, `SIGNATURE_LEDGER_RULING.md` §4; `dept/theory-t1` `b16b0450`). Parts A and B are unchanged.

No new Haiku check is needed: no ledger text, Part A or Part B changed.

## 5. Scope check: `LOCKED_STATEMENTS.md` v1.2 (`dept/theory-t1` `bdc5ec60`; record `Dept/t1/LS_V12_DIFF.md`)

**Verdict: ACCEPT, with one edit of seven words in S7 (E-1 below). S3 is accepted. The three items left untouched
stay as they are; none is a required edit.**

**(1) Scope and equality.** Checked with my own script against `HEAD~1`.
- The file diff has exactly seven hunks, and each lies inside one of S0 … S7. Nothing else changed.
- S0, S1, S2 are the version record of the change. S1 keeps the v1.1 status sentence word for word as a "Record of
  the v1.1 lock", as the file already does for v1.0.1. In scope.
- S4, S5, S6, S7 equal the signed text under the substitutions listed in the diff file (my script: all four EQUAL).
  Part A of `THM1.md` at this commit equals Part A at the signature merge `330e884d`.
- S4 and S6 carry, besides the size clause, "$M_0\ge1$" and the sentences on $n_0(M)$. These are the signed §1.2 and
  §1.3. Aligning with the signed statement means copying them, so they are in scope.
- **One span is not a notation substitution: the lead of S7.** The signed paragraph reads "…, the same holds for the
  candidate problem: the fitted law of …". The lock drops "the same holds for the candidate problem:", so its item
  (i) now says that the fitted law *is* within the radius, with no reference to the posterior statement of Thm D.
  The v1.1 text had "the posterior concentrates on"; the signed text has "the same holds". Restore it:

  **E-1 (lock, v1.2 l.396; exact text of the opening of item (i)).** Replace
  > (i) Under A10 and the candidate A3–A6, the fitted law of $(x_{\mathcal C},y)$ is within

  by
  > (i) Under A10 and the candidate A3–A6, the conclusion of Thm D holds for the candidate problem: the fitted law of $(x_{\mathcal C},y)$ is within

  The rest of item (i) is unchanged. "The conclusion of Thm D" stands for the signed "the same", in the lock's own
  labels. In `LS_V12_DIFF.md`, the "New" text of S7 and the "Lead of S7" bullet of §3 are updated to match; the
  compared passage of S7 is unchanged, so its EQUAL stands. No further check is needed after E-1.

**(2) S3, the heading of Thm D: accept.** "Statement unchanged from the draft (Thm 3.1)" is false in v1.2, so the
heading had to change. The new title, "Consistency of the fitted density, with the model size", is the title of the
signed §1.2, and "the draft's statement (Thm 3.1) with the model-size clause added (v1.2)" is accurate. The heading
still begins "### Thm D — Consistency of the fitted density".

**(3) The three items left untouched: leave them.**
- *Note (3) of Thm D.* True as it stands, and narrower than the signed note 8. The signed text itself cites it as
  "[LS] note 3, unchanged". HQ's scope excludes it. If the lock is opened again, one clause ("for both parts") can be
  added then.
- *The "Two floors" sentence on Prop. NEC* (v1.2 l.154–155). Outside this scope, and not a statement of Thm D. It
  stays an open item for Writing and HQ (`THM1.md` G-4): the signed proof claims no necessity of A5 through NEC, and
  Proposition C covers the size clause only. Nobody should read v1.2 as endorsing that sentence.
- *Shifted line numbers.* No edit. The closed records cite "[LS] v1.1" lines, and v1.1 is in the history. New
  citations name v1.2 and its lines; `LS_V12_DIFF.md` §5 gives the map.

**For the manager, one consequence.** With this commit [LS] Cor M1(i) changes, so the rule in the header of
`Dept/cor3/COR3.md` now applies: Corollary 3 is REVISIT for citation and pins only (the edit due is in `THM1.md`
G-2). [PD], [PM] and [D12] are not touched by v1.2.
