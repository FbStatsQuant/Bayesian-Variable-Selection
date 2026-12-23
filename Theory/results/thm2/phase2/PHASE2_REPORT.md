# Theorem 2 + Corollary 1 (protocol run): phase 2 report — SAFE STOP, awaiting the owner's signature

**Final proof:** `Theory_work/Dept/t2/THM2.md` (dept/theory-t2). **Rounds used:** 1 of 4.
- Judge2 round 1: IMPORTANT 0, NITPICK 11 (all applied as ruled). Every step complete; every lemma proved in the file
  (no inputs from other theorems, no literature citations); statement unchanged from the signed phase 1 (script).
- Route change ACCEPTED: the diagonal argument is replaced by a fixed-design expectation bound at each $n$ + Fubini +
  Markov; the core (~250 lines) was line-checked by hand by Council-Fable2 (plus numerical tests on 40 designs) and Judge2.
- Haiku ledger check: CLEAN (6/6; L-01…L-07 verbatim and passed; §1.1–§1.4 identical to PROPOSAL_FINAL.md).
- For the owner at signature: note 4 (the $\sqrt2$ example) is a remark outside the theorem; its full proof is not in
  this file (it names its earlier proof and record). The written proof also gives part (a) in expectation at rate
  $n^{-1/2}$ (outside the signed statement; adopting it would go back through phase 1).
