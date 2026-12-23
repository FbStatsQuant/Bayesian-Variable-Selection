# Wave 2 Thm D — Sol line check

Checker: gpt-6.2-sol (high), 2026-11-28. SHA-256 prefixes are LF-normalised with `tr -d '\r' | sha256sum | cut -c1-16`.

| File | SHA-256 prefix |
|---|---|
| `Theory_work/Dept/wave2/D/PROOF.md` | `e53abe71913037f6` |
| `Theory_work/Dept/wave2/shared/L-SCALE.md` | `8daa3ae4179e7c41` |
| `Theory_work/Dept/wave2/shared/L-HELL.md` | `d95b488724553c31` |
| `Theory_work/Dept/wave2/shared/L-DES.md` | `a9aed1b2dea8ed33` |
| `Theory_work/Wave3/W3-DIST/STATEMENT.md` (carrier) | `dd90dc79c3187892` |
| `Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md` (E2(ii)) | `1497376391655759` |

Below, unqualified `PROOF.md` denotes the Thm D proof. `STATEMENT.md`, `DIST12.md`, `X.md` and the bridge names denote the W3-DIST files. W1 denotes the pinned W1-T03R proof above. LS denotes `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`.

## 1. D-1 — VERIFIED-WITH-AMENDMENTS

The crosswalk matches LS:49–85 to `STATEMENT.md:136–138,164–180`. The reader's sampling convention supplies the i.i.d. clause of (A1). Its (A4) is read on nonempty sets, as in B2's explicit interface (`B2.md:18–20`). At a fixed level $M$, $q_n\le C_qM\log n+1\le(C_qM+1)\log n$ for $n\ge3$. A4 and A5 therefore apply at the one onset $n_{C_qM+1}$, including the singleton requirement of B1. The integer $n_M$ exists and works for all larger $n$, since $\sqrt u/\log u$ increases on $[8,\infty)$ and tends to infinity (`PROOF.md:121–140`).

In `PROOF.md:144–167`, `DIST12.md:19–27,56–72` permits $c_\star=1/2$, $C'_\star=33$, and maxima for $C_\star,M_{0\star},n_{0\star}$ over raw sparsities from 0 to $s$. With unit noise, fixed $\kappa_0=1/2$, the B1 energy and cost, and B2's $c_D$, these constants depend only on $(s,A,c_\psi,\bar b)$. The bound on $M_{0\star}$ follows from `X.md:33–40` and is nondecreasing in the sparsity index. Thus $c_H=1/(4C_\star^2)$ and $M_0=\max\{1,C_\star^2M_{0\star}\}$ have the required dependence. The left side of the defining inequality for $n_B$ is $O(\sqrt N\log N)=o(N)$. The expression defining $n_R$ tends to zero. The maximum of these two thresholds, $3,2s,n_{0\star}$, the prefactor cutoff, $n_M$, and the law-sequence onset has the stated dependence.

- **LC-1 — MINOR.** Stale carrier pins. `PROOF.md:108`: “l.169–179” → “l.173–180 (i.i.d. sampling at l.136–138)”. The old span omits (A5). `PROOF.md:61–62`: “[DIST]:63–64” → “[DIST]:69–70” for the list of constant dependencies.

## 2. D-2 — VERIFIED-WITH-AMENDMENTS

1. `B2.md:28–31,76–88` gives the uncut ceiling bound and monotonicity in $t$. The (ND) range in `STATEMENT.md:60–61` clips $j$ at $p_{\rm ret}-s_0$. On the design event $p_{\rm ret}=p$ in paper notation. `X.md:84,123–128` uses the corresponding clipped bounds on $T$ and $J'$.
2. `H.md:39` gives the sample identity including $\bar\varepsilon^2$. `DIST12.md:39–48` includes it in the intercept event and the term with coefficient $1/(2\sigma^2)$ in (D.3). The intercept failure contributes $2e^{-t}$ to the union bound in `DIST12.md:61–64`.
3. `PROOF.md:163–167,196–199` fixes $M$ first and imposes both $n_{C_qM+1}$ and $n_M$. The A4–A5 onset can depend on $M$.
4. The population window $q_n$ serves design/ND control. Lemma T uses a deterministic transfer dimension and arbitrary i.i.d. design, with a separate $e^{-t}$ failure probability (`STATEMENT.md:328–340`, `DIST12.md:23–30,56–64`). Neither construction requires comparing the two sparsity levels.

- **LC-2 — MINOR.** `PROOF.md:173`: “[DIST]:54–55” → “[DIST]:60–61”. The latter lines state the clipped (ND) sum.
- **LC-3 — MINOR.** `PROOF.md:182` prints the score using $2b+Q_{S'}$, while the paper's $Q$ is standardised (`MASTER_PROOF_PLAN.md:42–43`, `PROOF.md:384`). In the quoted `X.md:23` notation, $Q_{S'}=Q^c_{S'}$. Write $2b+Q^c_{S'}$, with $b=b_0s_y^2$.
- **LC-4 — MINOR.** `PROOF.md:206`: $2s+\lceil32t/\log n\rceil$ → $2s_0^{\rm r}+\lceil32t/\log n\rceil$ in the definition of the transfer level. The $s$ in `DIST12.md:13,25` is the actual raw sparsity, while Thm D's $s$ is its fixed upper bound. `STATEMENT.md:338–340` spells out the correct index. The assembly takes maxima of the DIST-1 constants.

## 3. D-3 — VERIFIED-WITH-AMENDMENTS

Part (a) follows from `B1.md:11–15`. For (b), conditional on the design the noise vectors giving constant response form an affine line in $\mathbb R^n$. This line is null for the nondegenerate conditional Gaussian law when $n\ge2$ (LS:49–51, `B0.md:118–119`). For (c), `DIST12.md:50–64` establishes the posterior bound on $G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$, up to the null set of constant responses. Data with fewer than two retained columns belong to $G_t^c$. Assigning probability 1 on inadmissible data therefore fits the same remainder.

- **LC-5 — MINOR.** `PROOF.md:218–230` should specify which data trigger the convention. “Outside it the posterior is not defined” → “Outside it the proof reads the displayed posterior probability as 1.” LS:37–39 says the engine runs with one retained column. “Data sets with $p_{\rm ret}<p$ … are also put in the exceptional set” → “All data with $p_{\rm ret}<p$ are covered by the design failure budget. If $2\le p_{\rm ret}<p$ and $y$ is non-constant, use the ordinary posterior in the displayed event.” That case can lie outside $\mathcal D_n^c\cup\mathcal N$, while it always lies in $\mathcal E_{\rm des}^c$. This reading gives the inclusion in Step 3 with the same convention as (1.1).

## 4. Assembly — VERIFIED-WITH-AMENDMENTS

Step 0 establishes the sample-size, dimension and window conditions for L-DES (`PROOF.md:249–253`). Step 1 identifies the Hellinger events under the fixed affine response map. The map preserves response constancy and the retained design, and the transformed law is in (RD) at the given $n$, with one of the raw sparsities used for the maxima (`L-SCALE.md:47–58`, `STATEMENT.md:19–26`). Step 2 gives $M_{0\star}\log n\le t\le M\log n\le\sqrt n$ and $n\ge n_{0\star}$ as required by `STATEMENT.md:74–77`. Step 3 has $C_\star\sqrt{t/n}=\epsilon_n$. The bad set of (1.1) contains the density-only bad set. Since $e^{-c_\star t}=n^{-(c_\star/C_\star^2)M}=n^{-2c_HM}\le n^{-c_HM}$, the outer event inclusion also has the right direction, with the convention of item 3.

In Step 4, `L-DES.md:61–85` verifies all four remainder interfaces on the design event in unit-noise units. The complement bound is at most $(4p+1)e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$, since $c_2<c_1$ and $1\le p\le n^A$. In Step 5, ($\alpha$) follows from $n^{c_HM}\ge n^{c_H}\ge6$. For ($\beta$), $10n^Ae^{-c_2n/L^4}\le e^{-c_H\sqrt n}\le n^{-c_HM}$ by the definition of $n_R$ and $M\log n\le\sqrt n$. Each term contributes at most half the target probability. The proof uses DIST-1 (1.1), L-SCALE and L-DES, and the exceptional-data reading checked in item 3. Theorem A(i) serves as a cross-check.

- **LC-6 — MINOR.** `PROOF.md:73–74` gives the wrong direction for an automatic change to the interfaces in (R-c). For (E) and (C), larger constants enlarge the success sets and shrink the remainder, so a bound at one pair does not transfer by monotonicity to a larger pair. Delete “or the interface constants are replaced by larger ones that still hold” or use the smaller-or-equal $M,M'$ direction from `ASSEMBLY.md:39–41`. Step 2 evaluates the theorem at its fixed interface constants.
- **LC-7 — MINOR.** `PROOF.md:305–306`: “A larger $\kappa_0$ would widen the range but enlarge $n_{0\star}$” → “A smaller $\kappa_0$ would widen the upper range of $t$ and may enlarge $n_{0\star}$.” The ceiling is $n^{1-\kappa_0}$ and the cited conditions are imposed at that ceiling (`X.md:49–59`).
- **LC-8 — MINOR.** `PROOF.md:314–317,321–323` identifies $c_H,M_0,n_0^{\rm A}$ with the final reader constants. The match is to the (A4) route before combining Theorem A's two regimes (`ASSEMBLY.md:48–59`). The combined statement takes the smaller exponent and larger thresholds (`ASSEMBLY.md:98–105,191–195`). Replace the exact-constants assertion with “Theorem A(i) gives the same form of display with its reader constants. The constants here are those of the (A4) route in ASSEMBLY §1.”

## 5. L-SCALE, L-HELL and L-DES — VERIFIED-WITH-AMENDMENTS

- L-SCALE §4. `W3-MISR/STATEMENT.md:70–77` supplies the posterior map at arbitrary positive scale. The fitted intercept transforms with the same $a,\sigma$ as the conditional mean of the truth (`L-SCALE.md:69–85`). The conditional density factors in the affinity cancel the integration Jacobian, and Tonelli averages over the unchanged predictor law. Pushing forward the indicator gives the event identity. The transformed rows and standardised effects are as stated at l.92–95. A7′(b) carries over through invariant $b_{\min},p,n$ (LS:87–95). The column rescaling in item 6 commutes with the response map.
- L-HELL §4. The normal affinity is pointwise in the two means and variances (`H.md:44–53`). Tonelli with $P_x\otimes\mathrm{Leb}$ gives the integrated expression for a Borel target. The bounds $(1-A)\le(r-1)^2$ and $1-B\le\min\{1,\Delta^2/(4\sigma_\dagger^2)\}$ follow exactly as in `H.md:63–80`. The identity involving $\bar\varepsilon$ is used with the true model only.
- L-DES §§3–4. `B1.md:11–19` supplies retention and the energy/cost bounds. `B2core.md:13–17` supplies the event with intercept and the $n^{-1}$-normalised covariance bound. `B2.md:24–34,45–92` supplies the Gram floor $c_\psi/4$, determinant bound, clipped (ND) and the entropy cutoff. Applying the two cited failure bounds once yields $4p e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p e^{-c_2n/L^4}$.

- **LC-9 — MINOR.** `L-SCALE.md:30–31`: the response-scale mapping is at `W3-MISR/STATEMENT.md:75–77`, and the design/response domain is at l.19–24. Replace the lone “:20–22” reference with those two pins.
- **LC-10 — MINOR.** `L-DES.md:85`: “`W3-DIST/STATEMENT.md:62`” → “`W3-DIST/STATEMENT.md:67–68`” for $m_n(t)$. `L-DES.md:114`: “:54–55” → “:60–61” for (ND). B2's own older citations reflect the previous carrier numbering.

## 6. T-31 — VERIFIED-WITH-AMENDMENTS

The identity passes. `X.md:143` invokes `lem:num` solely on $m^c_{b_-}$, with data-free $b_-=b_0\sigma^2/2$ confirmed at l.228–230 and locked P1 `PROOF_v3.tex:58,317–321`. The switch to the coded posterior at `X.md:94,144–147` uses the mixed-endpoint inequality on $\mathcal B_n$. The reuse at l.200 takes the same numerator event.

- **LC-11 — MINOR.** `PROOF.md:385` says “the data-dependent $b=b_0s_y^2$ enters only through the sandwich”. The score ratios also use $b$ (`X.md:103–106,124`), and the conditional variance uses $b+Q_S/2$ (`X.md:164–166`). Replace that clause with “the numerator-to-posterior comparison uses the sandwich $b_-\le b\le b_+$ on $\mathcal B_n$”.

## 7. T-33 — VERIFIED

`X.md:23,102–106` defines and uses the all-subset score $\ell$. At l.123–131, $S'$ occurs only through its score or its score components, and $\ell(S')/\ell(S_0)$ enters the sum through $BF_{J'}$. The actual posterior masses in the comparison are for $S\in\Omega$ and $S_0\in\Omega$, or sums over allowed models. The normalization is over $\Omega$.

## 8. Statement carrier — VERIFIED-WITH-AMENDMENTS

Recovered the exact old carrier from the read-only Git snapshot `e252caa5:Theory_work/Wave3/W3-DIST/STATEMENT.md`. Its LF-normalised hash starts with `1662ba905918bb90`, matching `reviews/D3_sol_diff.md:1` and `reviews/DIFFS_D3.patch:3`. Compared the old bytes with the working carrier and with the pre-T5 and applied snapshots `97f9c8c3^` and `97f9c8c3`. The pre-T5 file hashes to `70b367001c7509ab`. The exact D3 and current copies have identical lines 75–77 and 185–189. The T5 hunks change l.78, 96–97, 152 and add a changelog row at l.497. The applied R1 changelog row also carries additional review-trail wording relative to the staged patch.

- **LC-12 — MINOR.** `PROOF.md:47,80–91`: “the difference is three pre-Lean wording patches” → “The three T5 changes are relative to the pre-T5 carrier `70b367001c7509ab`. The exact D3-to-current diff also includes intervening v1.4.9–v1.4.10 edits and review-trail changes. Display (1.1) and Theorem A(i) are byte-identical in the exact D3 and current carriers.” Beyond T5, the full diff changes the version header, the rate gloss (current l.85–87), the DIST-C predictive sentence (l.295), the Lemma X route summary (l.359–366), its consumes entry (l.423) and the changelog (l.449–496). See `LOG.md:360–367`, `reviews/DIFFS_D4.patch:1–57` and `reviews/DIFFS_R1_to_R2.patch:1–28`.

## 9. L-SIZE-E, E2(ii) — VERIFIED

The cutoff is the minimum over integers $m\ge s_0$ that meet the tail threshold (W1:44–47). Let $m$ be the right side of E2(ii) (W1:49–54). If $m=K$, $R_K=0$ gives admissibility. Otherwise the ceiling term is nonnegative under $p\ge2,\ s_0\ge1,\ s_0\le K,\ \omega\ge0$, so $m\ge s_0$. For $m\ge s_0\ge1$, $m(m-1)-(s_0-1)(s_0-2)\ge 2(s_0-1)\ge0$. Thus $\gamma_m\ge0$ in E1(b) (W1:24–25). The ceiling gives $2^{-(m-s_0)}\le\binom p{s_0}^{-1}n^{-(s_0+1)/2}e^{-\omega}$. Substituting into E1(b) gives the threshold in the definition, so the minimum is at most $m$ (W1:60). `L-SIZE.md:22,89–92` carries this bound with the same restrictions. The earlier check explicitly excluded the proof of E2(ii) (`LC_A_line_check_sol.md:22,108`).

OVERALL: VERIFIED-WITH-AMENDMENTS; findings: 12 (FATAL 0, MAJOR 0, MINOR 12)
