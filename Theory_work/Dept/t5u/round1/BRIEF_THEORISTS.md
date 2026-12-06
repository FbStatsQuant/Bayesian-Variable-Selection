# Theorem 5 unified proposal (T5U), round 1: brief to the theorist pair

Owner order 2026-12-05. **Proposal stage only:** no formal proof; nothing is adopted until the owner decides.
Binding background: `Docs/HQ/THEORY_PROTOCOL.md` (credibility rule; ledger).

## Team
- **Lead author (Fable 5.2):** holds the pen; the ONLY one who edits the proposal file.
- **Co-author and verifier (Astra):** proposes, checks every lemma, sends objections. Never edits the file.
- You talk directly with `t3_thread_send` (mode queue, environment `1fde6176-4453-43b0-82cc-70fda5110037`); the
  manager gives each of you the other's thread id. Iterate until you agree. Keep messages focused (lemma, objection, fix).
- When you agree, the lead author ends with the final file; the co-author ends with a short sign-off note
  (agree / points still disputed).

## Inputs (read all)
- main `Theory_work/Wave3/ADVISORS/thm5_bridge/`: `PACKET.md`, its `p_*.md` attachments, and four independent reports
  (`FABLE_CW.md`, `FABLE_CT.md`, `ASTRA.md`, `NEON.md`). They converge on: $S_0$ is sticky (a particle there leaves a
  round with probability at most $(B+3)\delta$); first-moment bounds on particle mass need no $M_n$ and no mixing;
  anchoring and a cheap search can put mass at $S_0$. **NEON.md overclaims in places: verify its lemmas before use.**
- `origin/dept/theory-t5`: `Theory_work/Dept/t5/phase1/round1/MERGED.md` (d529b1a8), the visit-condition route.
- main `Theory_work/Wave3/ADVISORS/thm5_assumptions/` (the HQ advisers' joint proposal).
- main: `Theory_work/Dept/t4/THM4.md` (final Theorem 4), `Theory_work/LEDGER.md`,
  `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` (Theorems 1–3). The v3 engine source, read-only.

## Owner's constraints
- Keep BOTH selection routes open: MPM (via the PIPs) and HPM. Prove whichever works, or both.
- The SMC engine is fixed. Engine changes (anchored start law, exact-weight insertion, atom island) only as clearly
  separated OPTIONS, each with its costs. Prefer routes that leave the engine untouched: a search that only adds
  scored candidates, checks on the outputs, the measured visit condition.
- Do not redo the proofs of Theorems 1–4. Ledger assumptions accepted for them may be used as given. Conclusions of
  other theorems are inputs.

## The proposal (`Theory_work/Dept/t5u/round1/PROPOSAL.md`), for EACH route
(anchored, search-only, certificate, visit condition, and any hybrid you find):
1. Precise statement(s) in LaTeX; which outputs each covers (PIPs, MPM, HPM, $\hat Z$) and in what regime.
2. Every assumption, tagged against the ledger (uses L-xx / NEW / CHANGES L-xx), with how defensible it is under the
   three tests (verified literature, fundamental, empirical) and whether our designs (S1 AR(1), $\rho=0.6$; the
   equicorrelated arm) satisfy it. Literature claims: exact reference + theorem/condition number + DOI for the verifier.
3. A proof sketch showing where each assumption is used.
4. Required engine changes, if any: exact description, compute cost, implementation risk.
5. Ramifications: Theorem 4's proof (none / local / larger; which lemmas or ledger rows); Theorems 1–3; whether
   existing simulations (S1/S2, 1M) need rerunning.
6. Gain-versus-cost summary per route (what it proves, how defensible, cost in theory, code, simulations).
End with an overall recommendation and a short "Literature items for the verifier" list.

## Rules
Public repo: no PDFs, nothing from `Papers/Own_work`, no secrets. No NOTS; no compute beyond small local checks.
Do not commit or push (the manager commits). Markdown with LaTeX; lean wording.

## Addendum (owner, via HQ, 2026-12-05): Theorem 4 update grading
For EVERY route that changes the SMC engine, the proposal must grade how aggressive the Theorem 4 update would be:
(a) grade: none / local / substantial; (b) the exact Theorem 4 lemmas, parts and ledger rows affected (THM4.md on main;
rows L-11…L-27); (c) estimated effort in protocol rounds and days; (d) new or changed assumptions and their
credibility route; (e) any code change, plus validation and rerun cost (S1/S2, 1M). This feeds the owner's
benefit-versus-cost decision.
