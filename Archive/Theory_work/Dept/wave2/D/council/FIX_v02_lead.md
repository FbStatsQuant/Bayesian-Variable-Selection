# FIX_v02_lead — Lead-D draft fix text for the Sol line check LC-1…LC-12 (2026-11-28)

**Status: DRAFT, not applied.** Fable and Astra cross-check this and may amend it. Where they disagree with me, their
text wins. Target: PROOF.md v0.1 (`e53abe71913037f6`), `shared/L-SCALE.md` (`8daa3ae4179e7c41`) and `shared/L-DES.md`
(`a9aed1b2dea8ed33`). Each OLD below is an exact substring. LC-5 is merged into Fable's R1 plus one extra sentence
(E5 below).

Remit: math and wording are Fable's (LC-4, LC-5, LC-6, LC-7, LC-8, LC-11). Citations, interface and checks are
Astra's (LC-1, LC-2, LC-3, LC-9, LC-10, LC-12).

## E1 (LC-1) — carrier pins
- PROOF.md:108. OLD `| Paper ([LS]) | [DIST] (reader, l.169–179) | Remark |` → NEW
  `| Paper ([LS]) | [DIST] (reader, l.173–180; i.i.d. sampling l.136–138) | Remark |`
- PROOF.md:62. OLD `([DIST]:63–64). The proof` → NEW `([DIST]:69–70). The proof`

## E2 (LC-2) — (ND) pin
- PROOF.md:173. OLD `([DIST]:54–55). L-DES(v)(W)` → NEW `([DIST]:60–61). L-DES(v)(W)`

## E3 (LC-3) — standardised $Q$ in the score
- PROOF.md:182. OLD `$\ell(S')=w(|S'|)D_{S'}^{-1/2}(2b+Q_{S'})^{-\nu}$, which is defined for every $S\subseteq[p]$ (`X.md:23`).`
  → NEW `$\ell(S')=w(|S'|)D_{S'}^{-1/2}(2b+Q^c_{S'})^{-\nu}$, with $b=b_0s_y^2$ and $Q^c$ the contrast form (`X.md:23` sets $Q_S:=Q^c_S$), which is defined for every $S\subseteq[p]$ (`X.md:23`).`

## E4 (LC-4) — transfer level uses the actual raw sparsity
- PROOF.md:206. OLD `- **$d_1:=\min\{p_{\rm raw},2s+\lceil32t/\log n\rceil\}$** (`DIST12.md:25`) is`
  → NEW `- **$d_1:=\min\{p_{\rm raw},2s_0^{\rm r}+\lceil32t/\log n\rceil\}$** (`DIST12.md:25`, where $s:=s_0^{\rm r}$, `X.md:22`; Thm D's $s$ is only its upper bound) is`

## E5 (LC-5) — the first sentence of §5 (Fable's R1 replaces the rest)
- PROOF.md:218–219. OLD `Outside it the posterior is not
defined, and the probability in Thm D counts the data set as a failure:` → NEW `Outside it the proof does not use the
posterior (the engine does run with one retained column, [LS] §0), and the probability in Thm D counts the data set as
a failure:`

## E6 (LC-6) — (R-c) direction for the interface constants
- PROOF.md:73–74. OLD `$M_0,n_0$ are increased, or the
  interface constants are replaced by larger ones that still hold. So` → NEW `or $M_0,n_0$ are increased. The interface
  constants $(M,M')$ are not moved: (1.1) is applied at the fixed pair $(M_E,M_C)$ (Step 2). So`

## E7 (LC-7) — direction of $\kappa_0$
- PROOF.md:305. OLD `A larger $\kappa_0$ would widen the range but enlarge $n_{0\star}$` → NEW
  `A smaller $\kappa_0$ would widen the range of $t$ (ceiling $n^{1-\kappa_0}$) and may enlarge $n_{0\star}$`

## E8 (LC-8) — reader constants of Thm A(i)
- PROOF.md:314–315. OLD `are the reader constants of [DIST] Thm A(i)
(`ASSEMBLY.md:52–58`; [DIST]:264–266).` → NEW `are the constants of the (A4) route of
`ASSEMBLY.md` §1 (l.52–58). [DIST] Thm A(i) states the same display with its final reader constants. Those combine
two regimes, so they have a smaller-or-equal exponent and larger-or-equal $M_0,n_0$ (`ASSEMBLY.md:98–105, 191–195`;
[DIST]:264–266).`
- PROOF.md:321. OLD `gives the display of Thm D, with $c=c_H$ and the same $M_0$, for all $n\ge n_0^{\rm A}$` → NEW
  `gives the display of Thm D with its final reader constants ($c\le c_H$, $M_0$ and $n_0$ at least those here; §6.3 (4)), for all $n$ at least its $n_0$`

## E9 (LC-9) — L-SCALE pins
- L-SCALE.md:31. OLD `(`W3-MISR/STATEMENT.md:20–22`)` → NEW `(domain `W3-MISR/STATEMENT.md:19–24`; response-scale map l.75–77)`

## E10 (LC-10) — L-DES pins
- L-DES.md:85. OLD `cutoff of `W3-DIST/STATEMENT.md:62`` → NEW `cutoff of `W3-DIST/STATEMENT.md:67–68``
- L-DES.md:114. OLD `(`W3-DIST/STATEMENT.md:54–55`)` → NEW `(`W3-DIST/STATEMENT.md:60–61`)`

## E11 (LC-11) — T-31 row
- PROOF.md:385. OLD `the data-dependent $b=b_0s_y^2$ enters only through the sandwich $b_-\le b\le b_+$ on $\mathcal B_n$ (`X.md:94`, 146, 229)`
  → NEW `the numerator-to-posterior comparison uses the sandwich $b_-\le b\le b_+$ on $\mathcal B_n$ (`X.md:94`, 146, 229); $b=b_0s_y^2$ also enters the score ratios and the conditional variance (`X.md:103–106, 124, 164–166`), never `lem:num``
- Same row: OLD `✓ (to be confirmed by the Sol check)` → NEW `✓ (Sol line check §6: VERIFIED)`

## E12 (LC-12) — statement carrier
- PROOF.md:47, the carrier row, last cell. OLD `sha differs from the Sol-checked `1662ba905918bb90` by the wording patches T5-R1, T5-R2, T5-R4 only; none touches (1.1) or Thm A(i) (§2.3)`
  → NEW `display (1.1) and Thm A(i) are byte-identical to the Sol-checked carrier `1662ba905918bb90` (Sol line check §8; §2.3)`
- PROOF.md §2.3, l.80–91: replace the paragraph "The current [DIST] has sha … could not confirm it by hash." with:
  > The current [DIST] has sha `dd90dc79c3187892`. Sol's last diff check (`reviews/D3_sol_diff.md:1`) read
  > `1662ba905918bb90`. The Lead-D Sol line check (`council/LINECHECK_sol.md` §8) recovered that exact file from Git
  > (`e252caa5`) and compared it byte by byte. **Display (1.1) (l.75–77) and Thm A(i) (l.185–189) are identical in the
  > two carriers.** The difference is:
  > - the three pre-Lean wording patches T5-R1 (l.96–97), T5-R2 (l.78, "Equivalently" → "In particular (dropping the
  >   size clause)") and T5-R4 (l.151–152, the inadmissible-data convention that §5 uses), relative to the pre-T5
  >   carrier `70b367001c7509ab` (`Theory_work/Wave3/PRE_LEAN_PASS/T5/`);
  > - the intervening v1.4.9–v1.4.10 edits and review-trail wording: version header, rate gloss (l.85–87), DIST-C sentence
  >   (l.295), Lemma X route summary (l.359–366), its consumes entry (l.423) and changelog rows (l.449–497)
  >   (`W3-DIST/LOG.md:360–367`, `reviews/DIFFS_D4.patch`, `reviews/DIFFS_R1_to_R2.patch`).
  >
  > None of these lines is used by Thm D.
- STATUS.md §3: same correction, one sentence. This is mine to edit.

## Status line for §9 (mine)
§9: replace "Record: `council/LINECHECK_sol.md` (pending)." with "Record: `council/LINECHECK_sol.md` (gpt-6.2-sol high,
2026-11-28): VERIFIED-WITH-AMENDMENTS, 12 findings (0 FATAL, 0 MAJOR, 12 MINOR), all fixed in v0.2 (see
`council/RESPONSE_v02.md`)."
