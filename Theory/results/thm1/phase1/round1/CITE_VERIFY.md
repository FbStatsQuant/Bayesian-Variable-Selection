# Theorem 1 (density consistency) and Corollary 2(i), phase 1, round 1: citation verification (CITE_VERIFY)

Verifier: Sonnet 5.5, effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`, credibility rule 1 (Literature).
Input: `MERGED.md` §6 (16 items) and the rows L-01 … L-10 it cites (§2.2, §2.3).
Not a prover. No Haiku helper was used and no subagent was started. No PDF is stored in the repo; working copies
(text extractions, page images) are in the session scratchpad only. Nothing was committed.

**How the work was split.**
- Item 15 (V-1) and item 16 (new): read by the verifier itself, for this use, from the owner's library copies
  (read in place, not copied).
- Items 1–14 back rows that already passed. For each I checked that an existing verifier record covers the use made
  here ("covered by <record, item>"). Where the use differs I say so and re-read. Item 1 (Song–Liang) and item 4
  (Johnson–Rossell) were also re-read in the owner's journal copies. Item 5 was re-read in the journal version
  (Statistica Sinica accepted preprint). This is extra, not a requirement.
- Every DOI was checked today against the Crossref record (title, journal, volume, issue, pages, authors), and for
  item 5 also by resolving the DOI.

**Conventions** (as in the earlier records). *Strength* is from the point of view of our condition: **match** = same
form and strength; **weaker** = the cited condition is implied by ours; **stronger** = the cited condition implies ours;
**different** = not nested, or a different object. "(derived)" = a short argument by the verifier for the council to
check, not a claim of the paper. Quotes are at most three sentences.

**Records named** (all by Sonnet 5.5 verifiers):
- `T2` = `Theory_work/Dept/t2/phase1/round1/CITE_VERIFY.md` (on `main`, and in this worktree), 18 items.
- `C3R1` / `C3R2` = `Theory_work/Dept/cor3/phase1/round1/CITE_VERIFY.md` and `…/round2/CITE_VERIFY.md` (branch `dept/theory-cor3`).
- `B1R2` = `Theory_work/Dept/b1/phase1/round2/CITE_VERIFY.md` (branch `dept/theory-b1`).
  The C3 and B1 records are not on this branch; they were read in their worktrees.

## Summary table

| # | Item | Supports | Verdict |
|---|---|---|---|
| 1 | Song & Liang (2015), JRSS B | L-01 supp.; L-02, L-10 same form; L-03 supp.; L-04, L-05 same type; L-06 implied-by; L-09 supp. | VERIFIED (covered by T2 1(a)–(e), 2(d); C3R1 6; re-read today). **Scope flag: the L-05 "same type" leg (Condition 3) belongs to their selection theorem, not to their density theorems: see item 15** |
| 2 | Jiang (2007), Ann. Statist. | L-01 supp. | VERIFIED (covered by T2 17) |
| 3 | Narisetty & He (2014), Ann. Statist. | L-02, L-10 same form; L-05 supp. (Condition 4.5, not nested) | VERIFIED (covered by T2 3(a), 3(c)) |
| 4 | Johnson & Rossell (2012), JASA | L-02, L-10 same form | VERIFIED (covered by T2 16; now also read in the owner's journal copy, p. 651) |
| 5 | Shin, Bhattacharya & Johnson (2018), Statist. Sinica | L-03 supp. | VERIFIED (covered by T2 12; journal-version text also read; DOI confirmed by resolution) |
| 6 | Rudelson & Zhou (2013), IEEE TIT | L-04 implied-by | VERIFIED (covered by T2 10) |
| 7 | Vershynin (2018), HDP, CUP | L-04 implied-by (moment equivalence) | VERIFIED (covered by T2 11; draft numbering, as there) |
| 8 | Zhang & Huang (2008), Ann. Statist. | L-05 implied-by | VERIFIED (covered by T2 9(c)) |
| 9 | Bickel, Ritov & Tsybakov (2009), Ann. Statist. | L-05 same type | VERIFIED (covered by T2 13) |
| 10 | Fan & Lv (2008), JRSS B | L-06 same form | VERIFIED (covered by T2 15(a)) |
| 11 | Yang, Wainwright & Jordan (2016), Ann. Statist. | L-06 same type | VERIFIED (covered by T2 4(a)) |
| 12 | Wainwright (2009), Lasso, IEEE TIT 55(5) | L-09 implied-by (model only) | VERIFIED (covered by C3R1 7 and T2 8; the candidate implication is derived, as `MERGED.md` says) |
| 13 | Cramér (1936), Math. Z. | L-09 equivalence sentence (not a row test) | VERIFIED (covered by C3R1 9) |
| 14 | Bühlmann & van de Geer (2015), EJS | L-10 same object; L-09 known limits only | VERIFIED for both uses (covered by B1R2 V-L10, C3R1 4(c), C3R2 V-A5b) |
| 15 | **V-1.** Song & Liang (2015), Theorems 1–2 (and Corollary 1) | L-05: scope of the "same type" leg for a density theorem | VERIFIED: answered in full. Conditions listed below; **no condition on the design Gram matrix, on collinearity or on a beta-min** |
| 16 | Castillo, Schmidt-Hieber & van der Vaart (2015), Ann. Statist. | related work for a model-size clause; no row | VERIFIED as related work (Theorem 1 "Dimension", p. 10 of the v3 reprint; form **different**, see item) |

**Counts: VERIFIED 16 · PARTIAL 0 · MISMATCH 0 · UNREACHABLE 0.**
DOIs: all 15 distinct DOIs resolve to the intended paper (items 1–14 and 16; item 15 shares item 1's).

**Findings the council or the provers should see** (none changes a verdict).
1. **V-1 answer (item 15).** Song and Liang's Theorems 1 and 2 assume no condition on the dependence among predictors
   in the sense of a Gram or correlation floor. Their only design-side requirements are bounded predictors (Theorem 1)
   or the upper-tail Condition 1 (Theorem 2). Their prior-side quantities $B(r_n)$, $\bar B(r_n)$, $\tilde B_n$
   (largest eigenvalues of the prior matrices $V_\xi^{-1}$, $V_\xi$) are conditions on the prior, not on the design, and
   are met by the ridge-type choice they recommend on p. 953. Their prior also carries a hard cap $|\xi|\le\bar r_n$ on the
   model size, with $\bar r_n$ tuned, so a growing size bound is built into the method.
2. **L-05 and item 1.** `MERGED.md` §2.3 lists Condition 3 (p. 955) as a "same type" leg for L-05. It is a condition of
   their selection and screening theorem (Theorem 3), not of their density theorems. For a density theorem the leg
   does not apply; this is what V-1 suspected. The L-05 route for Theorem 1 therefore rests on its other legs (items 8
   and 9: Zhang–Huang (4.5), Bickel–Ritov–Tsybakov Assumption 2), as `MERGED.md` already says.
3. **Item 16** is confirmed as "Theorem 1 (Dimension)", p. 10 of arXiv v3 (the paper's own numbering). Its excess-size
   bound is multiplicative in $s_0$ (slack $\propto s_0$) and is a limit statement for a fixed design with known noise
   variance, not additive $C_1M$ with a stated probability bound.
4. **Item 4.** The provenance caveat of `MERGED.md` ("read from a third-party posting") can be dropped: the owner's
   library copy is the publisher's journal PDF and carries the same text on p. 651.
5. **Item 5.** Crossref has no volume or pages for this DOI and lists the author names in a different order and split
   (Bhattacharya first, then "Shin Minsuk"). The DOI resolves to the journal page *Statistica Sinica* 28(2), 1053–1078,
   authors Shin, Bhattacharya, Johnson. The reference in `MERGED.md` is right.

---

## Item 1. Song & Liang (2015), main paper and supplement

**Reference.** Song, Q. and Liang, F. (2015). A split-and-merge Bayesian variable selection approach for ultrahigh
dimensional regression. *J. R. Stat. Soc. Ser. B* 77(5), 947–972. doi:10.1111/rssb.12095.
**DOI check.** Crossref 2026-12-06: same title, JRSS B 77(5), 947–972, Song, Liang, online 2014-12-13. OK.
**Source read.** Journal version, owner's copy `Papers/Core_bibliography/32_2015_Song_Liang_…pdf` (26 pages, read in
place) and `32b_2015_Song_Liang_supplement.pdf`. Page = journal page.

**Coverage.** Every locator in the `MERGED.md` row is covered by an existing record, and I re-read the main-text pages
today; they agree with the records:
- Model (1), p. 947 and density (2), p. 950: T2 1(a); C3R1 6 ("L-09, same model"). Re-read: (1) reads "$y=X\beta^*+\varepsilon$ … $\varepsilon\sim N_n(0,\sigma^{*2})$ is Gaussian random error" (p. 947); (2) is the product form $\phi(y;x^T\beta^*,\sigma^*)\nu_x(dx)\,dy$ (p. 950).
- Strict sparsity (4), p. 950 (L-02, L-10 same form): T2 1(b). Re-read: "the strict sparsity condition (4) implies that the true model … has a finite model size" (p. 950). Strength: match for L-02. For L-10 it is the same form applied to the true model, not to a projection (the object differs; the row text says "same form", which is right).
- (3) with $\lvert x_j\rvert\le1$, Theorem 1, pp. 950, 952 (L-06 implied-by): T2 1(c). Re-read: Theorem 1 assumes "all predictors $|x_i|\le1$" (p. 952); (3) is $\lim\sum_j|\beta_j^*|<\infty$ (p. 950). Strength: stronger than A6 (ℓ1 bound on β*, bounded predictors, fixed σ*).
- Condition 1, p. 953 (L-04 same type): T2 1(d). Re-read (below, item 15). Strength: different, not nested.
- Condition 3, p. 955 (L-05 same type): T2 1(e). **Scope flag**, see item 15 and finding 2.
- Supplement Corollary S1, p. 16 (L-03 supp.): T2 2(d).

**Verdict for this use.** All legs as in the records. VERIFIED.

---

## Item 2. Jiang (2007)

**Reference.** Jiang, W. (2007). Bayesian variable selection for high dimensional generalized linear models: convergence rates of the fitted densities. *Ann. Statist.* 35(4), 1487–1511. doi:10.1214/009053607000000019.
**DOI check.** Crossref: same title, Ann. Statist. 35(4), 1487–1511, Jiang, 2007-08. OK.
**Coverage.** L-01 supporting, set-up (i.i.d. pairs from $p^*\nu_x\nu_y$), arXiv:0710.3458v1 p. 6. Covered by T2 item 17 (quote, page, strength "different model class (GLM); supports i.i.d. pairs with a random design only"). The use here is the same. VERIFIED.

---

## Item 3. Narisetty & He (2014)

**Reference.** Narisetty, N. N. and He, X. (2014). Bayesian variable selection with shrinking and diffusing priors. *Ann. Statist.* 42(2), 789–817. doi:10.1214/14-AOS1207.
**DOI check.** Crossref: same title, Ann. Statist. 42(2), 789–817, Narisetty, He. OK.
**Coverage.** Condition 4.3 (arXiv:1405.6545v1, p. 11), "the size of the true model $|t|$ is fixed": T2 3(a), strength weaker than ours in one respect (ours lets $s_0$ move in $\{0,\dots,s\}$) and more general in another. Condition 4.5, supporting, not nested for L-05: T2 3(c). Use here is the same.
**Note on L-10.** Condition 4.3 bounds the support of the true $\beta$, not of a projection. "Same form" is correct, "same object" would not be; the row text claims only the form. VERIFIED.

---

## Item 4. Johnson & Rossell (2012)

**Reference.** Johnson, V. E. and Rossell, D. (2012). Bayesian model selection in high-dimensional settings. *J. Amer. Statist. Assoc.* 107(498), 649–660. doi:10.1080/01621459.2012.682536.
**DOI check.** Crossref: same title, JASA 107(498), 649–660, Johnson, Rossell, 2012-06. OK.
**Coverage.** §2, p. 651: T2 item 16 (read there from a course posting of the publisher PDF).
**Re-read today in the owner's library copy** `Core_bibliography/17_2012_Johnson_Rossell_…pdf`, the publisher's journal PDF (the cover page gives the DOI above; journal pages 649–660). On p. 651: "The dimension of the true model is regarded as fixed." Theorem 1 (same page) assumes $p\le n$ and eigenvalue bounds on all of $X_n'X_n$, as T2 records. Strength: same form as A2 for L-02 and L-10 (a fixed bound on the number of nonzeros); ours is weaker in letting $s_0$ vary. The provenance caveat in `MERGED.md` is resolved. VERIFIED.

---

## Item 5. Shin, Bhattacharya & Johnson (2018)

**Reference.** Shin, M., Bhattacharya, A. and Johnson, V. E. (2018). Scalable Bayesian variable selection using nonlocal prior densities in ultrahigh-dimensional settings. *Statist. Sinica* 28(2), 1053–1078. doi:10.5705/ss.202016.0167.
**DOI check.** Crossref has the title, journal (Statistica Sinica), year 2018, but no volume, issue or pages, and the authors as "Bhattacharya; Shin Minsuk; Johnson". Resolving the DOI gives `www3.stat.sinica.edu.tw/statistica/J28N2/J28N223/J28N223.html`: "Minsuk Shin, Anirban Bhattacharya and Valen E. Johnson (2018) … Vol 28 No. 2, 1053-1078. Statistica Sinica 28 (2018), 1053-1078". OK.
**Coverage.** L-03 supporting, the polynomial-$p$ remark: T2 item 12 (arXiv:1507.07106v4, p. 14). Also read today in the journal version (Statistica Sinica accepted preprint SS-2016-0167R2, `www3.stat.sinica.edu.tw/ss_newpaper/SS-2016-0167_na.pdf`, preprint p. 14, fetched to the scratchpad only). Quote: "Assumption 1 allows p to grow sub-exponentially with n. Our theoretical results continue to hold when p grows polynomially in n …" (the exponent symbols were lost in extraction; they read "$O(n^\gamma)$ for some $\gamma>1$" in T2's page image of v4). Strength for L-03: supporting only ($p$ polynomial is a stated regime, not our $2\le p\le n^A$ as such). VERIFIED.

---

## Item 6. Rudelson & Zhou (2013)

**Reference.** Rudelson, M. and Zhou, S. (2013). Reconstruction from anisotropic random measurements. *IEEE Trans. Inform. Theory* 59(6), 3434–3447. doi:10.1109/TIT.2013.2243201.
**DOI check.** Crossref: same title, IEEE TIT 59(6), 3434–3447, Rudelson, Zhou, 2013-06. OK.
**Coverage.** Definition 1.5 and Theorem 1.6, arXiv:1106.1151v1 pp. 5–6; the definition does not state centring: T2 item 10, strength stronger than A4 (all directions, isotropic), centring needed for the implication (stated in the L-04 row). Same use. VERIFIED.

---

## Item 7. Vershynin (2018)

**Reference.** Vershynin, R. (2018). *High-Dimensional Probability: An Introduction with Applications in Data Science.* Cambridge University Press. doi:10.1017/9781108231596.
**DOI check.** Crossref: "High-Dimensional Probability", Vershynin, Cambridge University Press, issued 2018-09-27 (a book record, no volume or pages). OK.
**Coverage.** Proposition 2.5.2 (author's draft of 20 May 2024, book pp. 24, 27): T2 item 11. The numbering is that of the draft; the 2018 print numbering was not checked there and was not checked here. Same use. VERIFIED.

---

## Item 8. Zhang & Huang (2008)

**Reference.** Zhang, C.-H. and Huang, J. (2008). The sparsity and bias of the Lasso selection in high-dimensional linear regression. *Ann. Statist.* 36(4), 1567–1594. doi:10.1214/07-AOS520.
**DOI check.** Crossref: same title, Ann. Statist. 36(4), 1567–1594, Zhang, Huang, 2008-08. OK.
**Coverage.** (4.5) and Proposition 2, arXiv:0808.0967v1 p. 14; zero mean is assumed in Proposition 2, not printed with (4.5): T2 item 9(c), including the derivation $\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge\rho_*/\rho^*$ for every $T$. Same use (A5 holds with $c_\psi=\rho_*/\rho^*$). Strength: stronger than A5 (a fixed floor on every set, plus an upper bound). VERIFIED.

---

## Item 9. Bickel, Ritov & Tsybakov (2009)

**Reference.** Bickel, P. J., Ritov, Y. and Tsybakov, A. B. (2009). Simultaneous analysis of Lasso and Dantzig selector. *Ann. Statist.* 37(4), 1705–1732. doi:10.1214/08-AOS620.
**DOI check.** Crossref: same title, Ann. Statist. 37(4), 1705–1732, Bickel, Ritov, Tsybakov, 2009-08. OK.
**Coverage.** Assumption 2 and the next paragraph, arXiv:0801.1095v3 pp. 8–9: T2 item 13. Sample quantities; a floor $c/\log n$ on sets of size $s\log n$ with $\phi_{\max}$ bounded. Our A5 is weaker as a floor. Same type. Same use. VERIFIED.

---

## Item 10. Fan & Lv (2008)

**Reference.** Fan, J. and Lv, J. (2008). Sure independence screening for ultrahigh dimensional feature space. *J. R. Stat. Soc. Ser. B* 70(5), 849–911. doi:10.1111/j.1467-9868.2008.00674.x.
**DOI check.** Crossref: same title, JRSS B 70(5), 849–911, Fan, Lv, 2008-10. OK.
**Coverage.** Conditions 2–3, arXiv:math/0612857v2 pp. 24–25, used on p. 30: T2 item 15(a), including "$\operatorname{var}(Y)=O(1)$ with unit-variance predictors and fixed $\sigma$ gives A6 with $\bar\kappa=C/\sigma^2$" (derived). Same use. VERIFIED.

---

## Item 11. Yang, Wainwright & Jordan (2016)

**Reference.** Yang, Y., Wainwright, M. J. and Jordan, M. I. (2016). On the computational complexity of high-dimensional Bayesian variable selection. *Ann. Statist.* 44(6), 2497–2532. doi:10.1214/15-AOS1417.
**DOI check.** Crossref: same title, Ann. Statist. 44(6), 2497–2532, Yang, Wainwright, Jordan, 2016-12. OK.
**Coverage.** Assumption A, (7a), arXiv:1505.07925v1 p. 7: T2 item 4(a). Same type (bound on signal energy in noise units; theirs grows with the hyperparameter $g$). Same use. VERIFIED.

---

## Item 12. Wainwright (2009), Lasso

**Reference.** Wainwright, M. J. (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inform. Theory* 55(5), 2183–2202. doi:10.1109/TIT.2009.2016018.
**DOI check.** Crossref: same title, IEEE TIT 55(5), 2183–2202, Wainwright, 2009-05. OK.
**Coverage.** §3 and §3.1, arXiv:math/0605740v1 p. 8: C3R1 item 7 (and T2 item 8 for the same page). The paper states the jointly Gaussian random design with independent normal noise; it states no result on the residual of a subset. That the residual given any candidate subset with nonsingular $\operatorname{Var}(x_{\mathcal C})$ satisfies A9′ is derived by Gaussian conditioning, as `MERGED.md` L-09 says ("derived … not a statement of the paper"). Same use. VERIFIED.

---

## Item 13. Cramér (1936)

**Reference.** Cramér, H. (1936). Über eine Eigenschaft der normalen Verteilungsfunktion. *Math. Z.* 41, 405–414. doi:10.1007/BF01180430.
**DOI check.** Crossref: same title, Math. Z. 41(1), 405–414, Cramér, 1936-12. OK.
**Coverage.** Satz 1, p. 406: C3R1 item 9 (open scan, GDZ). "Wenn die Summe von zwei unabhängigen nicht-konstanten stochastischen Variablen normal verteilt ist, so ist auch jede Komponente für sich normal verteilt." Used only for the equivalence sentence of L-09, not as a test of the row (`MERGED.md`). Same use. VERIFIED.

---

## Item 14. Bühlmann & van de Geer (2015)

**Reference.** Bühlmann, P. and van de Geer, S. (2015). High-dimensional inference in misspecified linear models. *Electron. J. Stat.* 9(1), 1449–1473. doi:10.1214/15-EJS1041.
**DOI check.** Crossref: same title, EJS 9(1), 1449–1473, Bühlmann, van de Geer, 2015. OK.
**Coverage** (arXiv:1503.06426v1; pages as in `MERGED.md`):
- L-10 "same object": (A5)(b), p. 5, $s_0=|S_0|=\|\beta^0\|_0^0=o(\sqrt n/\log p)$, with $\beta^0$ the least-squares projection (6), p. 3: C3R2 V-A5b and B1R2 V-L10. Same object (support of the population projection). Strength: more permissive than L-10 (growing sparsity allowed; a fixed bound is a special case when $p\le n^A$). Sufficient routes: Corollary 1 and Proposition 3, p. 8 (B1R2 V-L10).
- L-09 "known limits only", p. 3: C3R1 4(c) ("$E[\varepsilon^{(0)}\mid X^{(0)}]\ne0$ in general": the projection error is uncorrelated with, but not mean-independent of, the design, so A9′ can fail even for a Gaussian design when $f^0$ is nonlinear). Used here only as the limit sentence, which is what the record verified.
- C3R1 4(c) marks the cited item NOT VERIFIED as support that A9′ *holds*; `MERGED.md` does not use it for that. Consistent.
The earlier erratum (C3R2) concerns (A6), which is not used here. VERIFIED for both uses.

---

## Item 15. V-1: which conditions Song & Liang's Theorems 1–2 assume

**Reference.** As item 1. **Source read.** Journal version, owner's copy, pp. 947–957 re-read in full for this item (page images, with the display on p. 952 re-checked at high resolution), and the supplement's proofs of Theorems 2.1 and 2.2 (supplement §1.1, pp. 1–4; their numbering for main-text Theorems 1 and 2). Page = journal page.

### 15.1 Setting common to both theorems

- Model (1), p. 947: Gaussian linear model, $\varepsilon\sim N_n(0,\sigma^{*2})$. Density (2), p. 950: $f^*(y,x)\,dy\,dx=\phi(y;x^T\beta^*,\sigma^*)\,\nu_x(dx)\,dy$, a random design with its own law $\nu_x$ and noise independent of it. Growth: "$P_n\succ n^\theta$ for some $\theta>0$" (p. 950).
- Prior (p. 951): each predictor included with probability $\lambda_n=r_n/P_n$, model size capped, $\pi(\xi)\propto\lambda_n^{|\xi|}(1-\lambda_n)^{P_n-|\xi|}I(|\xi|\le\bar r_n)$ (6); $\sigma^2\sim\mathrm{IG}(a_0,b_0)$; $\beta_\xi\mid\xi,\sigma^2\sim N(0,\sigma^2V_\xi)$ with $V_\xi$ positive definite and free. The cap $\bar r_n$ and the matrices $V_\xi$ are tuning choices. The text says the cap "is not crucial" and "can be removed by imposing an appropriate rate" (p. 951).
- Definitions (p. 952), with $ch_i$ / $ch_i'$ the $i$-th largest / smallest eigenvalue: $B(r_n)=\sup_{|\xi|=r_n}ch_1(V_\xi^{-1})$, $\bar B(r_n)=\sup_{|\xi|=r_n}ch_1(V_\xi)$, $\tilde B_n=\sup_{|\xi|\le\bar r_n}ch_1(V_\xi)$, $\Delta(p)=\inf_{|\xi|=p}\sum_{i\notin\xi}|\beta_i^*|$. These are eigenvalues of the **prior** matrices.
- Distance: $d(f_1,f_2)^2=\iint\{f_1^{1/2}-f_2^{1/2}\}^2dx\,dy$ (their $d$ equals $\sqrt2\,d_H$ in our normalisation, as `MERGED.md` §1.1 says).

### 15.2 Theorem 1 (p. 952)

Quote: "Assume that the data set $D_n$ is drawn from model (1) and all predictors $|x_i|\le1$. If there is a sequence $\{\epsilon_n\}\in(0,1)$ such that $n\epsilon_n^2\succ1$, and the following conditions hold, … then the posterior consistency holds, i.e. there is a constant $c_1>0$ such that $P^*[\pi\{d(f,f^*)>\epsilon_n\mid D_n\}>\exp(-c_1n\epsilon_n^2)]<\exp(-c_1n\epsilon_n^2)$ (15), for sufficiently large $n$."
The conditions are, verbatim from the display:
$\Delta(r_n)\prec\epsilon_n$ (8); $\bar r_n\ln(1/\epsilon_n^2)\prec n\epsilon_n^2$ (9); $\bar r_n\ln(P_n)\prec n\epsilon_n^2$ (10); $\bar r_n\ln(n\epsilon_n^2\tilde B_n)\prec n\epsilon_n^2$ (11); $1\le r_n\le\bar r_n<P_n$ (12); $r_n\prec P_n$ (13); $B(r_n)\prec n\epsilon_n^2$ (14).
Also assumed: sparsity (3), $\lim_n\sum_j|\beta_j^*|<\infty$ (p. 950, and "the sparsity condition (3) holds", p. 952), and standardised, uniformly bounded predictors (p. 952).

### 15.3 Theorem 2 (p. 953)

Quote: "Assume that the data set $D_n$ is generated from model (1) and all the predictors satisfy condition 1. Given a sequence $\{\epsilon_n\}$, $\epsilon_n\to0$, $n\epsilon_n^2\to\infty$, if the conditions (9)–(14) of theorem 1 hold, the model is strictly sparse, i.e. condition (4) holds, and $r_n\succ1$, then the posterior consistency still holds, i.e. there is a constant $c_1>0$ such that, for sufficiently large $n$, $P^*[\pi\{d(f,f^*)>\epsilon_n\mid D_n\}>\exp(-c_1n\epsilon_n^2)]<\exp(-c_1n\epsilon_n^2)$."
Next: "Note that condition (8) is redundant here as, for large $n$, $r_n>|\mathbf t|$ and $\Delta(r_n)=0$ hold under the sparsity condition (4)" (pp. 953–954).
**Condition 1** (p. 953): "There are some constants $M>0$ and $\delta>0$ such that for any subvector of $x$, $(x_{j_1},\dots,x_{j_r})^T$ with $1\le j_1<\dots<j_r\le P_n$, $r\le\bar r_n$, and $|a_i|\le\delta$ for $i=1,\dots,r$, we have $E[\exp\{(\sum_{i=1}^ra_ix_{j_i}/r)^2\}]\le\exp(M)$." The remark (p. 954): "If the distribution of a predictor is heavy tailed, then condition 1 fails." (their Condition 2, p. 954, asks only $E(\sum a_ix_{j_i}/r)^2\le M$ and gives the weaker convergence in probability, (16).)

### 15.4 Corollary 1 (p. 954)

"Consider a strict sparse model, i.e. condition (4) holds. Suppose that $P_n<\exp(Cn^\alpha)$ for some $\alpha\in(0,1)$, and the prior specification in Section 2.1.1 is used such that $B(r_n)\lesssim Br_n^v$ and $\tilde B_n\lesssim Bn^v$ for some positive constants $B$ and $v$. Take $r_n<\bar r_n\prec\log^k(n)$ …" Then "the convergence rate in theorem 2 can be taken as $\epsilon_n=O\{n^{-(1-\alpha)/2}\log^{k/2}(n)\}$" (or an $n^{-(\min\{1-\alpha-q,1-vq\})/2}$ rate for $\bar r_n\prec n^q$).

### 15.5 Answer to V-1

**The conditions of Theorems 1 and 2 are only these:**

| Kind | Theorem 1 | Theorem 2 |
|---|---|---|
| Model | Gaussian linear (1), random design with density (2); $P_n\succ n^\theta$ | same |
| Sparsity | (3): $\lim\sum_j\lvert\beta_j^*\rvert<\infty$ | (4): finite number of nonzeros; this makes (8) redundant |
| Predictors | standardised, $\lvert x_i\rvert\le1$ | Condition 1: upper tail of bounded linear combinations of at most $\bar r_n$ predictors, absolute scale |
| Rate and sizes | $\epsilon_n\in(0,1)$, $n\epsilon_n^2\succ1$; (8)–(14) | $\epsilon_n\to0$, $n\epsilon_n^2\to\infty$; (9)–(14); $r_n\succ1$ |
| Prior | $\lambda_n=r_n/P_n$, cap $\bar r_n$, matrices $V_\xi$: (11) and (14) bound their eigenvalues | same |

**Not assumed:** (i) any lower bound on an eigenvalue of the sample or population covariance or Gram matrix of the predictors (their $l_n$ of (22), $ch_1'$ of Condition 3 and the identifiability of Condition 3 appear only in Theorem 3, Theorem S and Corollary S1); (ii) any restriction on the correlation among predictors beyond what Condition 1 puts on upper tails of combinations; (iii) any lower bound on $|\beta_j^*|$ (their $\Delta(r_n)$ in (8) is a bound on the *tail mass* of $\beta^*$ outside a model of size $r_n$, and vanishes under (4)); (iv) any statement on which predictors are selected.
**Checked in the proofs** (supplement §1.1, pp. 1–4): the density proof verifies the three conditions of a general lemma (Jiang 2005's Theorem 6): a covering bound, a prior mass bound on the sieve, and a prior mass bound on a Kullback–Leibler-type neighbourhood of $f^*$. These use $B(r_n)$, $\tilde B_n$, $\Delta(r_n)$, the prior cap and the tail condition. No smallest eigenvalue of any design Gram matrix appears. The only place where the design's covariance enters is through the choice of $V_\xi$ (next paragraph). So `STATEMENT.md` l. 64–65 (no condition on the dependence among predictors in the density theorems) is **confirmed**, with the precision that Condition 1 constrains the joint law through upper tails.

**How covariance can enter, and how weakly (p. 953).** $B(r_n)\lesssim Br_n^v$ and $\tilde B_n\lesssim Br_n^v$ hold "for most choices of $V_\xi$", constants for $V_\xi=cI_{|\xi|}$. For the Zellner-type choice $V_\xi^{-1}\propto E(x_\xi^Tx_\xi)$ the text says $\tilde B_n$ "can be shown to be bounded" for some covariance structures (equicorrelation, finite-order AR or MA). "In general, for standardized $x_i$s, we can choose a 'ridge prior' as suggested by Gupta and Ibrahim (2009): let $V_\xi^{-1}=E(x_\xi^Tx_\xi)+c_nI_{|\xi|}$; then $B(r_n)\lesssim r_n+c_n$ and $\tilde B_n\lesssim c_n^{-1}$, where $c_n$ is proportional to $1/n$." So with a ridge-type prior nothing is asked of the design. By (11), $\tilde B_n$ may even be large: only $\ln\tilde B_n=o(n\epsilon_n^2/\bar r_n)$ is needed.

### 15.6 What Theorem 1 asks that Song–Liang's theorems do not (for the paper; statements are the verifier's reading, derived where marked)

1. **A5, a floor on the population correlation matrices of sets of $c\log n$ predictors.** They ask nothing of this kind in Theorems 1–2. (They do in Theorem 3, via Condition 3, p. 955, and in Theorem S, (22).)
2. **A fixed-$M$ sharp rate with a size clause and a fixed prior.** Ours: radius $\sqrt{M\log n/n}$ for a fixed $M\ge M_0$ and probability $n^{-c_HM}$, a clause $|S|\le s_0+C_1M$, and a prior with no tuned parameters (Beta$(1,p)$ mixture, size cap $\lfloor n/2\rfloor$). Theirs: an $\epsilon_n$ tied to tuned sequences $r_n,\bar r_n$ with $r_n\succ1$ (Theorem 2), a size cap $\bar r_n$ that is part of the prior, and $c_1$ unspecified.
3. **(derived; for the provers to check before use)** For $P_n=n^A$, strict sparsity and bounded $B(r_n)$, $\tilde B_n$, reading (8)–(14) directly gives any $\epsilon_n^2\succ\bar r_n\log n/n$ with $\bar r_n\ge r_n\to\infty$ arbitrarily slowly, i.e. the rate $\sqrt{\omega_n\log n/n}$ for any $\omega_n\to\infty$, with probability $\exp(-c_1n\epsilon_n^2)$. Their printed Corollary 1 rate for general $P_n<\exp(Cn^\alpha)$ is the slower $n^{-(1-\alpha)/2}\log^{k/2}n$.
4. **A6 (bounded signal-to-noise ratio).** Theorem 1 of theirs gets it from (3) and bounded predictors. Theorem 2 states no bound on $\beta^*$ beyond strict sparsity (4); I did not check whether its proof uses one (the proof of Theorem 2.2 in the supplement is given only as modifications of that of Theorem 2.1).
5. **A4.** Theirs is absolute-scale and bounded in coefficients (Condition 1) or boundedness (Theorem 1); ours is relative to $\operatorname{Var}(w^T\zeta)$ for all $t$ (T2 1(d): different, not nested).
6. **p range.** Theirs $P_n\succ n^\theta$ with $P_n<\exp(Cn^\alpha)$ in Corollary 1; ours $2\le p\le n^A$ (a narrower regime).
7. **(observation, derived; Writing department to check)** Our slab covariance $n\tau^2(X_S^\top X_S+I)^{-1}$ has the ridge form of the p. 953 recommendation with $c_n=1/n$, and $ch_1(V)\le n\tau^2$ whatever the design. Whether the paper can cite p. 953 for the claim "no design floor is needed for the prior-side quantities" needs a line-by-line check, since our $\tau^2$ is random and our $X$ is the sample matrix. This is not claimed here.

**What the paper can say safely, with these locators.** Song and Liang's density theorems (their Theorems 1 and 2, pp. 952–953, and Corollary 1, p. 954) assume no condition on the Gram matrix or on the collinearity of the predictors; their identifiability Condition 3 (p. 955) is a condition of their sure-screening theorem, Theorem 3 (p. 956). Our A5 is therefore not supported by them for a density theorem and rests on items 8 and 9 and on the fundamental route.
**VERIFIED** (the question is answered from the printed statements, with the proofs checked for hidden design conditions).

---

## Item 16. Castillo, Schmidt-Hieber & van der Vaart (2015)

**Reference.** Castillo, I., Schmidt-Hieber, J. and van der Vaart, A. (2015). Bayesian linear regression with sparse priors. *Ann. Statist.* 43(5), 1986–2018. doi:10.1214/15-AOS1334.
**DOI check.** Crossref: same title, Ann. Statist. 43(5), 1986–2018, Castillo, Schmidt-Hieber, van der Vaart, 2015-10. OK.
**Source read.** arXiv:1403.0735v3 (journal-format reprint), owner's copy `Papers/Priors_and_decision_rules/Castillo_SchmidtHieber_vanderVaart2015_Sparse_priors_regression.pdf`, read in place; page numbers are the reprint's (the T2 offset $+1985$ gives the journal page, not checked separately). Page images read for pp. 6 and 10.

**Locator confirmed.** The "dimension" theorem is **Theorem 1 (Dimension), p. 10** (general result: Theorem 10, §6). Quote: "If $\lambda$ satisfies (2.1) and $\pi_p$ satisfies (2.2) then, with $s_0=|S_{\beta^0}|$ and for any $M>2$, $\sup_{\beta^0}E_{\beta^0}\Pi\big(\beta:|S_\beta|>s_0+\frac M{A_4}\big(1+\frac{16}{\tilde\phi(S_0)^2}\frac\lambda{\bar\lambda}\big)s_0\mid Y\big)\to0$." Prose above it (p. 10): "the posterior distribution does not overshoot the true dimension of the parameter by more than a factor".
**Setting** (pp. 1, 4–6): fixed design $X$, known standard normal noise, $\|X\|$ the maximal column norm, a Laplace slab with parameter $\lambda$ restricted by (2.1) to $\|X\|\le\lambda\le2\bar\lambda$ with $\bar\lambda=2\|X\|\sqrt{\log p}$ (the symbols were checked only as far as the extraction allows), a dimension prior with $A_1p^{-A_3}\pi_p(s-1)\le\pi_p(s)\le A_2p^{-A_4}\pi_p(s-1)$ (2.2); the Beta$(1,p^u)$, $u>1$, slab-and-spike prior is Example 5 (p. 6). The result is stated "in limit form, for $p,n\to\infty$" (p. 10), uniformly over $\beta^0$.
**Form and strength against the size clause of Theorem 1: different.** Same object (the posterior mass of models larger than the true one by a given amount). Differences: (i) fixed design, known noise variance, Laplace slab with a tuned $\lambda$; ours is a random design with unknown variance and a Zellner-type slab; (ii) the slack is **multiplicative in $s_0$**, $\frac M{A_4}(1+\dots)s_0$, and depends on the compatibility number $\tilde\phi(S_0)$, whereas ours is additive, $C_1M$, with a constant independent of $s_0$; for $s_0=0$ theirs gives no slack; (iii) theirs is a limit statement ($\to0$) with no explicit probability bound; ours has $n^{-c_HM}$; (iv) their prior has $u>1$ against our $u=1$ (recorded in T2 item 5 for Writing). It is related work for the form of a size clause, and is not a test of any row (`MERGED.md`).
**Strength: different.** VERIFIED as related work.

---

## Notes for `MERGED.md` (no change to any verdict)

- §6 header says all DOIs are "to be confirmed": confirmed, all match. The item-5 reference needs no change; Crossref's metadata for it is incomplete (finding 5).
- Item 16: number and page are now Theorem 1, p. 10 of the arXiv v3 reprint.
- Item 4: the "third-party posting" note can be dropped (finding 4).
- §2.3, row L-05: the item 1 "same type" leg (Condition 3, p. 955) is a selection-theorem condition (finding 2). Ledger text O-6 could say so for Theorem 1.
