# Theory protocol (owner, 2026-12-05)

This is the standing routine for the five theorems. It supersedes the 12-04 pipeline that was used for Theorem 4.

## The five theorems
1. Consistency around the true distribution.
2. Consistency around the true model.
3. Both of the above, under misspecification. This adds consistency around the target model under misspecification.
4. Consistency of the SMC estimates (PIPs, $Z$) as the number of particles $N$ grows.
5. A clear bridge between consistency around the true model and what the SMC sampler reports: PIPs, median model, highest-probability model, as far as the theory allows. The provers decide the best form.

**Order:** reverse, Theorem 5 → 4 → 3 → 2 → 1.
**Gate:** each theorem needs the owner's signature before the next one starts.

## Credibility rule
An assumption is credible only if one of these holds:
1. **Literature.** A cited paper uses it, and a Sonnet verifier (not a prover) has read the paper and recorded the quote, the page, the theorem or condition number, and whether the condition matches ours in form and strength. Haiku only locates papers. Records go in the repo; PDFs never do (the repo is public). If a paper is unreachable, give the owner the full reference and DOI; he fetches it.
2. **Fundamental.** It is already accepted and fundamental to the model (e.g. normal noise, $p\le n^A$).
3. **Empirical.** It has strong empirical support. The results must be complete before the proposal goes to the council: hard stop, no "pending". Evidence comes from moderate-size simulations, never $p=10^6$. The grid is lean, fixed in advance, and comes with a pass threshold.

A conclusion of another theorem, used as an input, is taken as given. Its credibility is checked with that theorem.

## Phases
**Phase 1: statement and assumptions.** At most 5 rounds.
- Each prover delivers the best provisional statement, every necessary assumption, and a proof sketch showing where each assumption is used.
- Properties needing empirical support are named, with their thresholds, and their results are complete before the council sees the proposal.
- The council judges only the credibility of the assumptions.

**Phase 2: formal proof.** At most 4 rounds. Phase 2 starts only after the owner approves phase 1.
- The sketch becomes a complete proof.
- The statement and assumptions stay exactly as approved. Any needed change goes back through phase 1.

**At a cap:** stop and report to the HQ thread. Work resumes only with the owner's signature; he rules whether it is a safe stop or authorizes more rounds.

## Routine (every round, both phases)
All agents are children of the Theory Department manager and run at effort high.
1. **Provers**, working independently: Fable 5.2 on Claude Personal and Astra 6.2.
2. **Merge.** Astra sends his draft to Prover-Fable. Fable picks his own, Astra's, or (preferred) a unified, stronger version. He may revise his own work.
3. **Council**, reviewing independently: Fable 5.2 on Claude Third, Astra 6.2 (a separate thread), Gemini 4 Neon.
4. **Judge.** Fable 5.2 on Claude Work rules each remark sustained-and-important or nitpick, and sends the package to both provers.
5. **From round 2 on**, the council only checks whether the approved issues were fixed. A new issue is allowed only if it breaks the theorem.

**Experiment lead.** Opus 5.5 on Claude Personal works with the provers and runs any experiments the assumptions need.
- It may spawn Sonnet and Haiku workers and a Sol code reviewer. It accepts only important correctness fixes from Sol.
- Standing rules apply:
  - output-neutral instrumentation with a bit-identical test;
  - its own branch, never the 1M engine or the deploy folder;
  - NOTS notices to BQTF HQ through HQ, no swarming, the 600-task shared cap;
  - data on scratch only, with deletion only after a verified copy.

## Safe stop
- **Phase 1:**
  - the judge rules every approved issue resolved, with nothing theorem-breaking in the last round;
  - every assumption has a passed test recorded in the ledger;
  - the sketch uses every assumption;
  - the Haiku ledger check is clean;
  - the owner approves.
- **Phase 2:**
  - the judge rules every approved issue resolved;
  - every step is complete, and every lemma is proved, an input from another theorem, or a verified citation;
  - the statement is unchanged from phase 1;
  - the Haiku ledger check is clean;
  - the owner signs.
- **Pause and report instead** if:
  - a cap is reached;
  - the provers or the council dispute whether the statement is true;
  - an empirical result fails its threshold.

## Assumption ledger
`Archive/Theory_work/LEDGER.md` has one row per assumption: its exact statement, the theorems using it, its test, its evidence and its status. It is seeded from `Theory/locked_statements/LOCKED_STATEMENTS.md` with every row marked "not yet verified".
- The manager keeps it and writes rows only from the judge's rulings.
- Provers tag each assumption "uses L-xx", NEW, or CHANGES L-xx.
- The judge accepts or rejects every change.
- When a row changes, the manager marks every theorem using it REVISIT.
- A Haiku agent checks every theorem file against the ledger word for word at the end of each phase.
