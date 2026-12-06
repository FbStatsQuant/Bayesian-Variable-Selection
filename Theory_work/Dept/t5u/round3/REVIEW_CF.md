Overall: J2-1 is fixed as worded, and the diff against `round2/PROPOSAL.md` shows no other substantive change, only the four ruled nitpicks and record lines.

# T5U round 3: fix-check of J2-1, seat CF (Council-Fable)

Checked: `round3/PROPOSAL.md` at `92ad2cf9` against `round2/JUDGE_RULINGS.md` (J2-1) and a full line diff with
`round2/PROPOSAL.md` (53 insertions, 20 deletions). No other review read.

## J2-1: FIXED

§1 "Move count" now carries the judge's replacement text in full: $(B_n+5)\rho_{z_n}=o_P(1)$ replaces $B_n\le16$, controls only the
move-count term $(B_n+5)\delta_{z_n}$ of Theorem T, and does not by itself give consistency of the primary inclusion estimates, which also
needs the evidence shortfall $\mathbb E_0(1-W_r)^+$ in T(1) or the non-visit share $b_n$ in T(3); the rate clause is qualified by "where that
term is $O_P(r_n)$". The word "ensured" is gone. The J1-2 row of the round-2 change table is aligned with the same wording.
The new sentence is correct against T(1) and T(3) as stated in §2.1.

(For the record: I passed the old sentence in round 2. The judge's ruling on CA2-1 is right.)

## Other substantive changes: none

Every other hunk of the diff is one of:
- the four nitpicks, applied as ruled, none changing a claim:
  - CA2-2: "at most $K$ steps", stop rule, eligible true column before $S_0$ is covered (§3.1, §3.4; the cost figures are now labelled upper bounds);
  - CA2-3: "the only route found … under Theorem 2(b)'s hypotheses and (SP$_{\rm pre}$), with no premise on start mass, budget or visits" (§0, §12 item 1);
  - CA2-4: visit-grid rows give (AG-M) and (EV), and (AG-P) only where the stored best model equals the truth (§3.5);
  - CF note: item 4 covers every fixed window, item 2 backs the type (§3.2, §4.2);
- record lines: title, header paragraph, "Round-3 changes" table, §10.1 heading ("round 2 or round 3"), §14 round-3 sign-off and the
  note that the judge accepted the qualified J1-14(iii), §15 two rows.

Theorem T, Theorems S, C1, C2, the route A bounds, the rows N5-a to N5-e, the constants table and the Theorem 4 grades are textually unchanged.

## Remarks

None.
