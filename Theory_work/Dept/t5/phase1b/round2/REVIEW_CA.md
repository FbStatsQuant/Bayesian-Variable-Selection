Overall: Four of the five required fixes are complete, and J1-3 needs one correction to the assumption map for Lemma C.

| J1 item | FIXED / NOT FIXED | Reason and location |
|---|---|---|
| J1-1 | FIXED | §§1, 2.2, 2.4, 3.2 and 7 distinguish the shipped and augmented methods, label both augmented claims, and place implementation checks in RG-5. |
| J1-2 | FIXED | §§2.2 and 2.4 fix the candidate list before scoring and specify the path cap, eligibility, tie rules and prefix lengths. The ranking remains defined on a perfect fit. |
| J1-3 | NOT FIXED | §§2.2 and 4.6 give the required three-part C2 statement, proof and converse, but §4.5 still lists L-11 among the assumptions used by Lemma C. |
| J1-4 | FIXED | §§1, 2.1 and 2.4 bound the joint probability of launch and error for both the pooled MPM and Corollary S, including the two list-error tails. |
| J1-5 | FIXED | §§0, 2.2, 4.5 and 5 retain the sufficient constant and limit the counterexample to failure of the improving-addition lemma below the stated threshold. |

**L-34 through L-42 texts: CONFIRMED.** All nine exact statements and all nine Test texts in §§3.2–3.3 match the ledger verbatim at main commit `94038817`, after accounting for line wrapping and escaped vertical bars in the ledger's Markdown table.

**L-40 lines: CONFIRMED.** At `method-v3.1.1-listpip` (`7100bb3b`), `cpp/v3_engine.h:97` sets the score to log prior plus log marginal likelihood. Lines 389–399 evaluate every feasible addition and retain the highest-scoring neighbour. Lines 407–415 return the scanned centre with `no_improvement` only when no scanned neighbour scores strictly higher. At the size cap (H2) holds vacuously. The move-limit branch returns a different status. Both the final local search and LS0 call this routine at `cpp/v3_core.cpp:456,476`.

CA2-1 [minor] — J1-3, §4.5 lines 604 and 692–694, and §3.1 line 347. The heading of (C.1) cites L-11, and the closing list explicitly says Lemma C uses it. This contradicts the corrected use maps in §§3.1 and 4.6. The one-addition identity follows algebraically from the posterior score for any feasible addition. Remove the L-11 dependency from the heading and closing list, retain the score-formula citation, and narrow the L-11 table entry to comparisons performed by the ideal method. The C2 statements and their proof can stand as written.
