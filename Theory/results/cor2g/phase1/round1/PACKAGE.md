# B1, phase 1: round 1 → round 2 package (to Prover-F and Prover-A)

Judge (round1/JUDGE_RULINGS.md, dept/theory-b1 ab6ebd28): IMPORTANT 9, NITPICK 7. **No pause condition**: CA-3 and
CN-6 are correct but hit example families (E6, one E3 cell), not Corollary 2G. Ledger on main (903fe9dc): NEW L-28 =
A9″ (passed; L-09 unchanged, Cor M1 not REVISIT); NEW L-29 = (R1) (pending J1-5). (R2), family rows, the L-10 test:
deferred to this round. (C), (R), CHANGES L-07: rejected.

**Options (judge):** A (Parts I + II), B (Part II on the families), C (Part I only), 0 (keep Cor 2 under A9′) stay;
Options 2 (as written), 4, 5 are off. Until the owner chooses, revise for **Option A** (all fixes); J1-4, J1-7 and most
of J1-5 are needed only if Part I stays — keep them self-contained so they can be dropped.

**Base text:** `round1/MERGED.md`. Each prover revises it independently; then Prover-A's draft goes to Prover-F for the
merge. You may read everything in `round1/` and the ledger on main. Do not read the other prover's round-2 draft.

**Required fixes (exact wording in `round1/JUDGE_RULINGS.md`, "Required fixes", "Ledger rulings", "Options"):**
J1-1 Part II on primitive family hypotheses + one transfer inequality with failure cases printed; J1-2 exact family
hypotheses (E6 fixed law or uniform bounds; E3 bounded $|\beta^*_O|/\sigma_*$; E4/E5 add (R1); E7 bounded support; E8
local; gated $W$ symmetric); J1-3 Part I is about the size-capped posterior, not the method's; "not replaced here; open";
J1-4 fix $c_w$, Remark (2), separate (SZ) forms; J1-5 (R1)/(R2) records, the (R1)-under-full-model lemma, $\varkappa$
bound inside (R2), $C_*$ at $j_0^\varkappa$; J1-6 when A10 holds outside A9′ (CF-2 counterexample), §4.3 sentence,
narrow "whatever the law", propose a test for L-10; J1-7 SC(a) proved by moment expansion, SC(b) range, SC(c) radii,
sample-projection step; J1-8 §6.1 rewritten to the judge's Options; J1-9 one label A9″, A9″ NEW, L-07 "uses", no
condition called (R). Propose exact texts for the deferred rows ((R2) in both forms, family rows, floor at
$j_0^\varkappa$ if kept, L-10 test, L-07 row note), each with its credibility route.

From round 2 the council checks only these fixes. Change nothing else of substance.
