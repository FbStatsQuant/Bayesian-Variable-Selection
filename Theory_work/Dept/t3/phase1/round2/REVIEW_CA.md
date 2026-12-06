Overall: All 16 approved fixes and all three flag rulings are implemented, with one wording correction to the source parenthesis and no change to the mathematics.

| Issue | Result | Location and check |
|---|---|---|
| J1-1 | FIXED | §1.5, signature paragraph and note 3, and §3.2. The signed note states sufficiency of A8(b) for (iii) and disclaims necessity. The counterexample claim and its sketch are confined to commentary. |
| J1-2 | FIXED | §5 O-9 and §7 L3-Δ0–Δ6. The Lean worktree is at 721cbf6f. The delta matches the ruling, including the joint density-and-size event, the separate premise for exact support, and the expectation and selection bounds with their witnesses, starting index and exceptional-data loss. |
| N-1 | FIXED | §2.4 S-2 gives the fixed bound $s_{\mathcal C}=2s$, requires a nonempty projected support for (ii)(a), and illustrates both omission and cancellation. The simulation scope is limited to the effects actually tabulated. |
| N-2 | FIXED | §2.4 S-1 distinguishes the second moments sufficient for (i)–(ii) from the score moments needed for (iii) in the omitted-binary-predictor example. |
| N-3 | FIXED | §1.5 note 1, §5 O-7 and §6 V-1 give Song–Liang's inclusion-in-probability conclusion, identify the erratum, and leave the model-cap comparison outside the signed note. |
| N-4 | FIXED | §1.1 “Other data sets” assigns 1 to the inner posterior probability in display (2) and to the loss in the probability and expectation bounds of (ii) on exceptional data. |
| N-5 | FIXED | §1.1 defines the candidate $C_q$, the dependence of $n_0(M)$ on the candidate onset, and the standardised candidate vector $\zeta$. |
| N-6 | FIXED | §1.4 restores sampling from one fixed joint law and names Theorem 1 in the lead for (i). The words after that lead match the v1.2 lock. §1.6 C2-8 records the edit. |
| N-7 | FIXED | §§2.1, 2.3 and 3.3 distinguish the centred population and sample floor references, give the small- and large-dimension rate sources, and require A7′(b) only for (ii)(b). |
| N-8 | FIXED | §0, §1.5 note 10 and §3.5 fix the Student law, identify the one infinite-variance score, cite the stable-limit and density results, and give the odds bound for $n\ge3$. The conclusion concerns the empty model. Phase 2 must supply the script or drop the numerical results. |
| N-9 | FIXED | §3.1 step 6 applies the LIL across observations for each coordinate and intersects the finitely many probability-one events. |
| N-10 | FIXED | §5 O-5 restricts the cited lower bound to nonempty proper targets and marks the empty-target extension as unchecked. |
| N-11 | FIXED | §1.5 note 12, §5 O-4 and §6 V-5 cite signed Proposition SH. The true singleton's posterior mass is bounded by its inclusion probability, which SH proves tends to zero. |
| N-12 | FIXED | The header, §§3.3–3.4, §4 and §5 O-1 identify the signed Theorem 1 and its Part C proof. The Lemma D⁺ comparison records the downstream citation history. |
| N-13 | FIXED | §§5–6 record the two unreachable LIL sources, the verified Einmahl–Li statement, the Etemadi and stable-law locators, and confirmation of the 23 DOIs. |
| N-14 | FIXED | §§0, 1.3, 1.6, 2.1–2.3, 4 and 5 incorporate the rulings and close the former alternatives. The obsolete flag paragraph is gone. The three quoted parts of the L-08 Test, joined, match the ledger cell at bf5f9795 verbatim. |
| J-1 | FIXED | §1.3(ii)(b) retains every signed Theorem 2(b) conclusion. §3.3 transfers the expectation using the candidate-data law and the same exceptional-data convention. |
| J-2 | FIXED | §1.2 retains the ruled finite-second-moment title. §1.4 spells out the joint-law, rank and residual conditions. |
| J-3 | FIXED | §1.3(i), §3.3 and §5 O-1 give the signed Theorem 1 as the sole proof input. From “Then” through “only the constants.” the statement matches THM1.md, Part A §1.3, word for word. |

I compared the actual §§1.1–1.5 of both proposals. The 13 changed units match §M2.3. Twelve implement ruling items, including two edits to commentary. The remaining unit is the manager-ordered source parenthesis. The entire §1.2, including (i)–(iii) and the $f_0$ paragraph, is identical across rounds. No fix introduced an assumption or altered a conclusion.

**CA-R2-1 [minor] — F-1, §1.3(i) source parenthesis.** The lock at d7c14db3 starts “The conclusion of Thm D”; the signed text starts “Then the conclusion of Theorem 1”. The parenthesis lists the theorem name and the equation number as differences but misses that opening word. Calling the lock “the same mathematical statement” would make the citation precise. The signed text itself passes the word-for-word check.
