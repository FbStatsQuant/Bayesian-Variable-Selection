VERDICT: item 7 is a reference, not a use. ACCEPT, no edit to `PROPOSAL_FINAL.md` or to the ledger. The ledger check is CLEAN.

# Theorem 1, phase 1: judge ruling on the Haiku ledger check

Judge: Fable 5.2, effort high, 2026-12-06. Read: `phase1/LEDGER_CHECK.md` (FAIL (1), item 7; FLAG, item 9);
`phase1/PROPOSAL_FINAL.md` at `dept/theory-t1` `a7782099` (l.189–190, l.240–250); the L-07 Test on main `fb594821`.

## 1. Item 7 (l.246, "as in ledger L-07(a)"): a reference, not a use

- The sentence is in §2.3, V-2, which is headed "a derivation, not an empirical test". It checks that A5 holds on
  the S1 and S2 designs: every principal block of the correlation matrix $\rho^{|j-k|}$ has smallest eigenvalue at
  least $(1-|\rho|)/(1+|\rho|)$.
- "As in ledger L-07(a)" says where the same fact is already recorded: the L-07 Test has "It holds for correlation
  $\rho^{\lvert j-k\rvert}$ with $\varphi^2=(1-\lvert\rho\rvert)/(1+\lvert\rho\rvert)$ … (derived)". The fact is about a
  matrix. It does not depend on A7′.
- A7′ (row L-07) is not a hypothesis of Theorem 1 or of Corollary 2(i), is not tagged in §2.1, and is used in no
  step of the sketch. L.189–190 say so, and that is correct.
- V-2 is outside the signed statement and carries no credibility route.

**Ruling: accept. Nothing changes.** An edit would add a hunk beyond the seven ruled edits and would need a new
check, for no gain.

**The cause is mine.** Item 7 of my check list (`round2/JUDGE_RULINGS.md`) said "not used anywhere in the file". It
should have said "not used as an assumption: not tagged in §2.1, not named in §1.2–§1.3, not in §3.3–§3.4". The
Haiku agent compared as told and was right to report the mention.

**Item 7 is reclassified PASS (reference only).** With it the check has 0 FAIL: **the Haiku ledger check is clean.**

## 2. The flag (item 9)

Accept, no edit. `d9730ddf` is the commit that carries `round2/JUDGE_RULINGS.md`; filling the placeholder with it is
what the ruling asked.

## 3. Line for the manager

Add under the first line of `phase1/LEDGER_CHECK.md`:

> Judge ruling (`phase1/HAIKU_RULING.md`): item 7 is a reference to a fact recorded in the L-07 Test, not a use of row L-07 as an assumption; accepted, no edit. Item 9: the placeholder is correctly filled. Check CLEAN.
