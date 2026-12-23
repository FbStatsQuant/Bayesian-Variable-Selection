Overall: All six approved round-1 issues (J1-1 through J1-6) and all required nitpicks are fixed with no new statement-breaking issue, and both proposed wording corrections to the L-08(b) Test at the end of §2.3 are correct.

## Round-1 fix check

| J1 item | Status | Reason (location) |
|---|---|---|
| J1-1 | FIXED | Lemma D⁺ is named and pinned verbatim with its four-line phase-2 derivation plan (§3.4, lines 449–464), Theorem A(ii) is demoted to not used (§4 O-1, lines 535–536), §1.3/§1.7/§3.6 reference Lemma D⁺ explicitly (lines 109, 219, 520, 523), and the REVISIT line is added to the header (lines 13–14). |
| J1-2 | FIXED | §2.3 reproduces the ruled Test texts for L-08(a), L-08(b), and L-09 verbatim with statuses (lines 272–287), the exact scope sentence opens Part II in §1.4 (lines 142–143) and follows the headline in §0 (lines 52–53), and §5 moves item 4 to L-09 known limits and marks items 2, 5, and 8 as instructed (lines 558, 560–561, 564). |
| J1-3 | FIXED | L-08(b) uses the verified stronger bounded-covariates route via `round2/CITE_VERIFY.md` V-A2 (§2.3, lines 278–282), the unproved necessity sentence is deleted, the accepted `CHANGES L-08 (wording only)` tag is recorded (§2.1, line 229), §2.2 copies the updated L-08 text from main `96f38694` (line 255), and the old remark under §2.2 is deleted. |
| J1-4 | FIXED | §2.3 adds "A10 when predictors are left out" quoting ledger Note 4 verbatim with all three mathematically verified derivations (AR(1) $\rho^{|j-k|}$, independent blocks, equal correlation with no-cancellation instance) and primary-source verification of the S1/S2 simulation designs (lines 289–329), and fixes the passed-row citation pointer wording (lines 266–267). |
| J1-5 | FIXED | §0 opens with the exact $2\le|\mathcal C|\le n^A$ candidate hypothesis (lines 46–47), and §1.5 note 9 adds the exact L-07 Note 2 scope sentence for (II-b) (lines 193–195). |
| J1-6 | FIXED | §3.2 uses Route 1 (Lemma ID + Thm M(i) conclusion) as the proof with Route 2 marked cross-check only (lines 399–407); §3.3 derives the spread and centre directly from `[SC]`, SLLN ($E[v\mid S,D]\le2s_y^2$ verified for $n\ge3$), A8(a)–(b), and `[PM]` Lemma M0 without `[PM]` §6 Step 3 or Lemma F2 (lines 411–443); §3.6 lists only Thm M(i)–(ii) conclusions and `[PM]` Lemma M0 for Part I (lines 517–528). |

(Required "Apply" nitpicks CF-8, CN-6(2), and CN-6(3) are also applied cleanly in §2.1 lines 230, 233 and §3.5 lines 490–505.)

## View on the "For the judge" item (§2.3, lines 335–352)

1. **Centred-covariate bound:** **Correct** — `(A2)` on p. 4 bounds the centred covariates $|x_j-Ex_j|\le C_2$ a.s. (`round2/CITE_VERIFY.md`, V-A2), so $|x_j|\le C_2+|Ex_j|$ a.s. and $E\varepsilon^2_{\mathcal C}=\sigma^2_{\mathcal C}$ directly yield both $E\{(x_j-Ex_j)^2\varepsilon^2_{\mathcal C}\}\le C_2^2\sigma^2_{\mathcal C}$ and $E(x_j^2\varepsilon^2_{\mathcal C})\le(C_2+|Ex_j|)^2\sigma^2_{\mathcal C}<\infty$.
2. **(A6) correction:** **Correct** — matches the round-2 erratum (`round1/CITE_VERIFY.md`, lines 251–255; `round2/CITE_VERIFY.md`, lines 22–28) verbatim: `(A6)` is a lower bound on $\omega_{p;jj}^2=E|\varepsilon^{(0)}Z_j^0|^2$, while finiteness follows from `(A3)` and `(A7)` per the remark immediately after `(A6)` on p. 5.

## Remarks

None (0 `[important]`, 0 `[minor]`).
