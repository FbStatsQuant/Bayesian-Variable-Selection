# CROSSCHECK: adviser review of FEASIBILITY.md and ROUTE.md (growing s0)

**Lead-G, 2026-11-28.** Both advisers reviewed the drafts at commit `593944ab`. They worked independently: Fable did not
read Astra's review. The full reviews are:
- `notes/XCHECK_FABLE.md` (Fable 5.2, claudeAgent_personal, high);
- `notes/XCHECK_ASTRA.md` (Astra 6.2, codex, high).

Neither adviser OBJECTs to any item. Every requested change was adopted in FEASIBILITY.md and ROUTE.md in the commit after
this record. The two points where the advisers differed are settled below; neither is a disagreement on a verdict.

## 1. Item-by-item outcome

| item | Fable | Astra | outcome |
|---|---|---|---|
| Verdict table (D, S(a), S(b), S1, M1, overall) | AGREE-WITH-CHANGES (D, S(b), S1, M1 agreed as printed; S(a) growth raised to the target, conditional on D′) | AGREE-WITH-CHANGES (D′ at 80% accepted; qualify O1; S(b) 75% as written, 85% with the repairs; M1 candidate-unit energy) | **Overall PARTLY, 80%: agreed by both.** S(a) is upgraded to "target if the D′ lemma holds". S(b) and S1 are recorded at 80–85% |
| Break-point table | AGREE-WITH-CHANGES (own rows transcribed correctly; add rows for $P(\mathcal B_n^c)$, $\rho_n$, $\delta''_n$; $U$-term in the S′ window; S2 condition; step number; $n$ not $N$ in row 5) | AGREE-WITH-CHANGES (own rows D1–D14 correct; D8 restriction obsolete; D9 step 4; D10 new cutoff; D11 $s+d$; D14 boundary case; S5–S7 recomputed at $j_0'$; S15/S18 energy terms) | all adopted (FEASIBILITY §3; new rows S19–S21) |
| Integration rider §3.4 ($b_0s_y^2$ damping) | AGREE-WITH-CHANGES: real and already in [P3] via $\delta''_n$; the shrinkage term dominates (8 vs 0.12); damping needs only $U\le cN$; **the cutoff shift $C_MU$ binds** | AGREE-WITH-CHANGES: the ridge floor $Q_S\ge N/(n+1)$ caps the IG-only part at about 2%; $U=o(n)$ is sufficient, not shown necessary; the Markov cutoff needs more than $U=o(n)$ | rider rewritten (FEASIBILITY §3.4). The S′(a) hypothesis becomes **$U=O(s_0\log n)$** |
| Window upgrade (S′(a) to the target) | works, conditional on D′ step 4; **65%** (lemma 80% × reduction 85%); A7″(a) need not grow | works at natural energy; **85%** conditional on D′; stronger-floor variant **75%**; at most 50% under only $U=o(n)$ | adopted as the main S′(a) route, with both variants (ROUTE §4). **Recorded at 65–75%** |
| A2′+ layer and S′ routes | AGREE-WITH-CHANGES (R7 formula error; $U$-term windows; cap and transfer conditions; $C_{\rm sel}(\bar s_n,A)$; drop $\Pi(S\supsetneq S_0)=O_P(r_n)$) | AGREE-WITH-CHANGES (R7 keeps $e^{-\omega_n}$; recompute $C_*$ at $j_0'$, coefficient $6A^2+6A+5$; D′ statement details) | all adopted (ROUTE §1–§4) |
| Literature / obstructions | O1 and O2 re-derived (D) | O1 qualified (admissible extension, $p\ge2s_0-1$, saturation); Rossell's remainder does not close the log gap; the HPM sketch gives no MPM obstruction | adopted |

## 2. Points where the advisers differed, and how they are settled

1. **Size of the IG damping.**
   - Astra: the IG-only factor is about 2%.
   - Fable: with the $g$-prior shrinkage term the damping is about 50× larger, $[1+1.02(1+U)/N]^{-1}$.

   **Settled: both are right.** They measure different terms of the same denominator $E_n$. Both are $O(U/n)$, neither
   binds for $U\le cN$, and both advisers identify the Markov-cutoff shift as the binding term. FEASIBILITY §3.4 records the
   decomposition.
2. **Confidence for the S′(a) upgrade, and which variant.**
   - Fable: 65% jointly, with A7″(a) unchanged.
   - Astra: 85% conditional on D′, and 75% for her variant with the strong floor through $s_0+d$.

   **Settled: report 65–75%**, i.e. the joint figure and the stronger-floor variant. Both variants stay in ROUTE §4, and the
   owner can choose the trade between a larger floor window and a smaller proof. Both advisers name **the line check of D′
   step 4** as the single most important next step. ROUTE §6 now starts there.

Neither point needed another round: the two positions are consistent once the terms are separated.

## 3. Corrections accepted from the advisers (Lead-G's own errors)

- O1 "fails as soon as $s_0\to\infty$" was wrong. The bound refutes the locked rate $r_n$ only on classes with
  $s_0/\sqrt{\log n}\to\infty$ and $p\ge2s_0-1$; for $s_0=\log\log n$ it is below $r_n$ (Astra).
- §3.4 claimed $U=o(n)$ was needed because of the IG damping. The damping is minor, and the binding requirement is the
  cutoff shift, which needs $U=O(s_0\log n)$ on the Markov route (both).
- The truncated-numerator lemma is ROUTE D′ step **4**, not step 3 (both).
- R7's $C_2n^{-1/2}e^{C_MM}$ came from Fable's note; Fable flagged it. The correct term is $C_2n^{-1/2}$ with $m^\sharp$ at $\omega_n$.
- The "necessary" $\sqrt{s_0}$ beta-min for S(a) is score-level only (D, 70%) and is now tagged as such (both).

## 4. Final positions (both advisers, after the changes)

- **Thm D:** PARTLY. Target reached at natural energy ($U=O(s_0\log n)$), $\epsilon_n^2\asymp(1+s_0)\log n/n$. Under A6 alone
  the frontier is $s_0=o(\sqrt n)$, and the obstruction O2 is a counterexample. Confidence 80% route / 95% obstruction.
- **Thm S(a):** PARTLY, likely YES at the target: $s_0\log p=o(n)$ via the D′ size bound (65–75%), or one log short
  without it (70%). Rate $r_n$ kept; $C_\beta\asymp\sqrt{s_0}$.
- **Thm S(b), Cor S1:** PARTLY. $s_0=o(\sqrt{n/\log n})$, rate $s_0r_n$, 80–85%. Beyond $\sqrt n$, exact posterior-mass
  selection is impossible (O1, deterministic).
- **Cor M1:** PARTLY, inherits D′/S′ (80%), with candidate-unit energy checks.
- **Overall:** PARTLY, 80%.
