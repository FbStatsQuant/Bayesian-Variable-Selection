Overall: The proof is complete, mathematically sound across every lemma, theorem part, constant, and note (including Proposition SH and $C_R$), preserves the signed text and ledger rows verbatim with F-1/F-2/F-3 confirmed as readings rather than changes, and has no important issues (two minor polish remarks only).

## Summary of brief checks

1. **Frozen text & open readings:** Part A (`MERGED.md` lines 47–227) matches `phase1/PROPOSAL_FINAL.md` (lines 19–199, heading levels shifted by one) character for character, and Part B (lines 249–258) matches `PROPOSAL_FINAL.md` (lines 226–235) and `Theory_work/LEDGER.md` on `main` `45a9ef37` (with markdown table pipe escapes removed). All three open points in Part F are **readings, not changes**:
   - **F-1 (Note 4, nonempty target):** Reading. (II-b) already assumes $|S_0^{\mathcal C}|\ge1$, and (I-b) remains valid for $S_0^{\mathcal C}=\emptyset$; Note 4 explains why a diverging $M_n$ is required for the theorem as stated, while Lemma N4(i) accurately states $T\neq\emptyset$ for Part I.
   - **F-2 (Note 5, centred candidates per model):** Reading. Note 5 already refers to a model $S$ ($\operatorname{Var}(x_S)^{-1}/n$), so reading $\tilde x$ as $\tilde x_S$ (implied for all $S$ by $S=\mathcal C$) is the exact reading that makes "agree exactly when" an equivalence, and Lemma N5(b) establishes the sandwich covariance directly on the leading term.
   - **F-3 (Note 7 via `[PM]` Lemma L):** Reading. Signed Note 7 already names `[PM]` Lemma L explicitly and sits outside the statement; Part I itself ((I-a) and (I-b)) respects Phase 1 J1-6 and uses only `[PM]` Lemma M0.
2. **Correctness:** Verified line by line across C.1–C.10: Lemmas N, A, V, PZ, M4, HL ($C_L=162L^2$ for $\epsilon\le1/(29L^2)$), SB (clean second-moment truncation without a net), ID, Q, C, SL; proofs of (I-a) (plus converse), (I-b), (II-a) (Lemma D⁺ pin verbatim and four-line derivation from `[PD]` v1.1 + `[PM]` Lemma R-M1 exact), and (II-b) ($n\ge4/\varphi^2$, $C_R=\{(24+32\bar\kappa)s_{\mathcal C}+4\bar\kappa\}/\varphi^2$ exact, and the bounded-dimension alternative to `[DES]` verified); C.8 plain-English checks; C.9 Note 1 ($0.421$), Lemma N2 (plus affinity cross-check), Proposition SH ($\beta_n^2<\log2<1$ for $n\ge4$, both $\{1\}$ and $\{1,2\}$ eliminated cleanly), Lemma N4(i)–(ii), Lemma N5(a)–(e) (Rademacher and $t_3$ examples), Note 7, Note 8; and C.10 left-out-predictor derivations.
3. **Completeness & boundaries:** Every lemma is proved in Section C, consumed as a theorem conclusion (Thm M(i), Thm M(ii), Cor M1(ii)(b)), consumed as pinned Lemma D⁺, or cited from checked repository lemmas (`[SC]`, `[HL]`, `[DES]`, `[PM]` M0/R-M1/L, `[PD]` D-3.1(b)). All boundary cases in Part E are handled, no new literature citation is introduced, and nothing uses B1 (`dept/theory-b1`, L-28–L-33).
4. **Elementary facts:** All classical tools listed in C.0, Part D, and Part G are standard textbook facts and do not need writing out (see CN-2 for two optional one-line hints).

## CN-1 `[minor]` — Four small internal consistency details (Lemma C onset, Lemma N(a) empty set, $\Omega_M$ reuse, unused `[SC]` sub-items)

- **Location:** `MERGED.md` C.0 (P3) (lines 295–296), C.1 Lemma N(a) (line 317), C.3 Lemma C (line 444) vs C.9 Note 1 (lines 777, 785), C.9 Lemma N4(i) (line 894), Part D (line 1010), Part G (line 1128).
- **Problem:**
  1. Lemma C (line 444) states the hypothesis $n\ge5$, whereas Note 1 (line 777) states $n\ge4$ and then invokes Lemma C(i) at line 785. Since $a_0=0.01>0$, $\nu=0.01+n/2>2$ already holds at $n=4$ (and Note 1 is an $n\to\infty$ limit anyway), so the bound is true, but the stated threshold in Lemma C does not literally cover $n=4$.
  2. Lemma N(a) (line 317) states $\lambda_{\min}(R_U)\|\delta\|_{\rm st}^2\le\|\delta\|_{\rm pr}^2\le|U|\|\delta\|_{\rm st}^2$ without writing "nonempty $U$" (every call in the proof already handles $U=\emptyset$ separately or has $|T|\ge1$, so no step fails).
  3. Lemma N4(i) (line 894) writes "Work on $\Omega_0\cap\Omega_M$ (Lemma SL; Theorem 3(ii))", reusing the symbol $\Omega_M$ introduced in C.4 (line 506) for the probability-one event of Theorem 3(i).
  4. C.0 (P3) (lines 295–296) records `[SC] (1)(d)`, and Parts D/G (lines 1010, 1128) list `[SC] (1)(d), (1)(e)`, but neither `(1)(d)` nor `(1)(e)` is invoked in Section C (Lemma N(b) proves rescaling invariance directly; Proposition SH factors $D_S$ directly from its definition via the spectral theorem).
- **Why it matters:** Purely bookkeeping/hygiene—none affects correctness of any claim, but tightening them makes every cross-reference exact for final sign-off.
- **Concrete fix:** (1) State $n\ge4$ in Lemma C (since $\nu=0.01+n/2\ge2.01>2$) or take $n\ge5$ in Note 1 line 777; (2) write "nonempty $U$" in Lemma N(a); (3) rename the Theorem 3(ii) event in Lemma N4(i) to $\Omega_{\rm inc}$ (or $\Omega_{M,\rm ii}$); (4) trim unused `(1)(d), (1)(e)` from C.0 (P3) and Parts D/G (or cite `(1)(e)` in Lemma N(b)).
- **Suggested level:** `[minor]`.

## CN-2 `[minor]` — Two optional one-line justifications for elementary facts in C.9

- **Location:** `MERGED.md` C.9 Lemma N2 (line 815) and Lemma N4(i) (line 896).
- **Problem:** Two elementary inequalities are asserted without a one-line reason: (a) in Lemma N2 (line 815), concavity of $f(t)=2\Phi(b\sqrt t/(2\sigma))-1$ on $[0,\infty)$; (b) in Lemma N4(i) (line 896), $[\Sigma_S^{-1}]_{jj}\ge1/\Sigma_{jj}$.
- **Why it matters:** Both are true and standard, so neither is a gap; adding a parenthetical one-liner makes C.9 completely self-contained to read.
- **Concrete fix:** Add `(its derivative on (0,\infty) is proportional to t^{-1/2}\exp\{-b^2t/(8\sigma^2)\}, which is decreasing)` at line 815, and `(since 1=(e_j^\top\Sigma_S^{1/2}\Sigma_S^{-1/2}e_j)^2\le\Sigma_{jj}[\Sigma_S^{-1}]_{jj} by Cauchy–Schwarz)` at line 896.
- **Suggested level:** `[minor]`.
