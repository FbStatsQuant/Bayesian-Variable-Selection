# Theorem 3 + Corollary 2, PHASE 2, round 1: council brief (full review)

You are one of three independent council members (same seats as phase 1); you do not see the other reviews.
**Do not edit the proof.** Binding: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2" and "Safe stop". Nitpicking is forbidden.

- Proof under review: `Theory_work/Dept/t3/phase2/round1/MERGED.md` (worktree `C:\Users\felip\BVS-wt\T3`, branch
  `dept/theory-t3`).
- Signed statement: `Theory_work/Dept/t3/phase1/PROPOSAL_FINAL.md` (signed by HQ under owner delegation 2026-12-06,
  advisers Fable AGREE / Astra AGREE). Ledger L-01…L-10 (main). Signed inputs: `Dept/t1/THM1.md` (Corollary 2(i)),
  `Dept/t2/THM2.md` (Theorem 2, lemmas A.1, A.2, A.4, A.6), `Dept/cor3/COR3.md` (Proposition SH, note 12);
  [LS] v1.2. Citations: `phase1/round1/CITE_VERIFY.md` (the merge reports no new citation). Do NOT read `DRAFT_*.md`
  or other reviews.

## Check
1. **Frozen text:** statement, notes 1–9 and the ledger texts verbatim as signed (flag any change: it goes back to
   phase 1). Corollary 2(i) by citation of `THM1.md` and [LS] v1.2 only, never `COR3.md`.
2. **Correctness:** every step, with priority on: Theorem 3 on the single probability-one event (density step in the
   $\epsilon$-free form; the score-sum lemma where A8(b) enters; exclusion of strict supersets; underfitting rate);
   the inputs from `THM2.md` used exactly as stated; Corollary 2(ii) as Theorem 2 applied to the candidate problem,
   **including O-11** (the loss, set to 1 where no posterior is defined, is a function of the candidate data alone; its
   mean under a law in Theorem 2(b)'s class) and the rate for $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$;
   note 7 (candidate A7′(b) and A10 do not follow from the full model). Give the failing step or a counterexample.
3. **Commentary (outside the signed statement):** Proposition N (A8(b) remark: heavy-tailed example, limit law of the
   sample correlation, no-atom lemma) — proved? Does it claim more than "A8(b) cannot simply be dropped"?
4. **Completeness:** every lemma proved in the file, an exact input from a signed or pinned file, or a verified
   citation; HQ's outer-probability convention applied; boundary cases ($|\mathcal C|=2$, empty target support, empty
   left-out set, small $p$); the Lean delta (§7) consistent.

## Output
Write ONLY the file named in your task. First line `Overall: <one sentence>`. Numbered remarks `<SEAT>-1`, … with
location, problem, why it matters, concrete fix, suggested level `[important]`/`[minor]`. Do not commit or push.
