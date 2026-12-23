Overall: J1-1 through J1-4 are fixed, and J1-5 establishes an empty strong set in every listed cell but still needs two numerical qualifications.

| J1 item | FIXED / NOT FIXED | Reason and location in MERGED.md |
|---|---|---|
| J1-1 | FIXED | Sections 2.3, 4.2 and 6 distinguish the fixed-multiplier precedents from Rossell’s diverging multiplier and Narisetty–He’s projected-signal condition, qualify the necessity claim, and record the required citation corrections and source versions for all 18 items. |
| J1-2 | FIXED | Sections 2.1 and 2.3 assign Literature to the fixed standardised effect floor in L-07 Note 1, identify Fan–Lv as the core precedent, and specify where Song–Liang’s proofs use a fixed raw coefficient minimum. |
| J1-3 | FIXED | Section 3.1 distinguishes the two A4 clauses, restricts the signal bound to rivals inside both cutoffs, identifies the tail bounds for the remaining rivals, and records the true-support floor in the size bound and each assumption’s use in Step 6. |
| J1-4 | FIXED | Sections 0 and 1.1–1.5 implement Δ0–Δ3, including the posterior domain, both Δ2 bounds and their onset, the strict-superset condition for the lower bound, the Markov onset, and the conclusions inherited by Corollary 1. |
| J1-5 | NOT FIXED | Sections 0 and 4.5 establish the scope of the two-predictor example and the empty strong set across S1, S2 and the full plan. The stated million-predictor gap needs its sample sizes, and one S2 lower bound rounds upward. |

I compared the seven assumption texts in §2.2 with the exact-statement cells of L-01 through L-07 in `Theory_work/LEDGER.md` at `91f0a385`. All seven match character for character. The corollary is recorded as Note 1 on L-07, and the proposal uses the approved seven rows.

**CA2-1 [minor]** — J1-5, §0 and §4.5, lines 489–503. The quoted minimum gap $G=85.7$ at $p=10^6$ applies to the four tabulated rows at $n=200,400$. The same section includes the conditional $n=1000$ row in the plan-wide claim. At $(n,p,s_0)=(1000,10^6,5)$ the displayed formula gives $A_n=2$ and $C_{\rm sel}t_{n,p}\approx14.64$. With the stated $\varphi=0.5$, this gives $G\approx48.8$ for the strong signal and $81.3$ for the weak signal. Qualify the numerical range in §0 and the $G\ge85$ sentence in §4.5 with “for the tabulated $n=200,400$ rows.” Apply the same scope to ledger Note 2 when the manager reconciles its rounded figure of 86. The separate plan-wide $c_{\max}\le7.99$ argument already proves $J_n=\varnothing$ at the conditional row as well.

**CA2-2 [minor]** — J1-5, §4.5, line 496. For the S2 row $(n,p,s_0)=(50,1000,5)$, $A_n=\log(1000)/\log(50)$ and $j_0(5)=24$. Substitution in Δ1 gives $C_{\rm sel}=102.697218\ldots$, slightly below the printed lower bound $102.7$. Use $C_{\rm sel}>102.69$ for the two S2 pairings. The largest S2 multiplier is at most $2.61$, so the conclusion holds with this bound.
