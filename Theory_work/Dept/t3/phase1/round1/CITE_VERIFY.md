# Theorem 3 (misspecification) and Corollary 2 (many candidates), phase 1, round 1: citation verification (CITE_VERIFY)

Verifier: Sonnet 5.5, effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`, credibility rule 1 (Literature).
Input: `round1/MERGED.md` §6 (Part A: 18 references already in records; Part B: V-1 … V-5) and the ledger rows it cites
(§2: L-08, L-09, L-10 Evidence cells in `LEDGER.md`).
Not a prover. No subagent and no helper was used. No PDF is stored in the repo; working copies (text extractions, page
images) are in the session scratchpad only. Nothing was committed.

**How the work was split.**
- **Part A** (18 references): for each I checked that an existing verifier record covers the use made here ("covered by
  <record, item>"). Where the use differs I say so. The Evidence cells of L-08, L-09, L-10 in `LEDGER.md` name the same
  records and items (checked).
- **Part B**: read by the verifier itself, for this use, in full text, from the sources named under each item. Page
  images were read wherever extraction lost symbols (Song–Liang p. 957; Einmahl–Li p. 1; Etemadi p. 119; Durrett pp. 186,
  418; Feller p. 580).
- **DOIs**: every DOI of `MERGED.md` §6 (Part A and B, 23) and the three White DOIs of §5 were fetched from Crossref today
  (title, journal, volume, issue, pages, authors).

**Conventions** (as in the earlier records). *Strength* is from the point of view of our condition: **match** = same form
and strength; **weaker** = the cited condition is implied by ours; **stronger** = the cited condition implies ours;
**different** = not nested, or a different object. "(derived)" = a short argument by the verifier, for the council to
check, not a claim of the paper. Quotes are at most three sentences. Page = page of the version named.

**Records named** (all by Sonnet 5.5 verifiers; all are in this worktree):
`T2` = `Theory_work/Dept/t2/phase1/round1/CITE_VERIFY.md`; `C3R1` / `C3R2` = `…/cor3/phase1/round1/CITE_VERIFY.md` and
`…/round2/CITE_VERIFY.md` (with the round-2 erratum at the end of C3R1); `B1R2` = `…/b1/phase1/round2/CITE_VERIFY.md`;
`T1` = `Theory_work/Dept/t1/phase1/round1/CITE_VERIFY.md` (branch `dept/theory-t1`, read in its worktree).

## Summary table

| # | Item | Supports | Verdict |
|---|---|---|---|
| A | 18 references of Part A (table below) | L-01 … L-10 legs; note 9 | **18 covered**, same use. Three carry the caveat of their record: Buja (L-08(b): object only, moment condition not stated); Grünwald–van Ommen (arXiv v3 read, not the BA text); Vershynin (draft numbering) |
| V-1 | Song & Liang (2015), Theorem 4 / Corollary 2, p. 957 | note 1; L-08(a) "same type, not nested" | **VERIFIED.** The Corollary 2 display is $\pi(\tilde{\mathbf s}\subset\xi\mid D^{\mathbf s}_n)\xrightarrow{p}1$: **inclusion, in probability**, as `MERGED.md` says. Earlier record C3R1 item 6(a) dropped "$\subset\xi$" (erratum below). No result of §2.3 gives the exact projected support. One prose sentence after Corollary 2 says "if and only if" (see finding 1) |
| V-2(a) | Hartman & Wintner (1941), Amer. J. Math. 63(1), 169–176 | proof of (iii), [PM] Lemma L | **UNREACHABLE** (JSTOR). Reference confirmed through (c): pages 169–176. Nothing waits |
| V-2(b) | de Acosta (1983), Ann. Probab. 11(2), 270–276 | same | **UNREACHABLE** from this machine (Project Euclid answers curl with a bot-wall page). Open access, so the owner can read it in a browser. Reference confirmed through (c). Nothing waits |
| V-2(c) | Einmahl & Li (2005), Ann. Probab. 33(4), 1601–1624, §1 (1.1)–(1.2) | same | **VERIFIED**: the exact statement needed (hypotheses $EX=0$, $EX^2<\infty$ only; "if and only if"). Strength: match |
| V-2 extra | Durrett (2019), *Probability: Theory and Examples*, 5th ed., Theorem 8.5.2, p. 418 | same | **VERIFIED** (my addition, not in the list): the Hartman–Wintner theorem as a numbered theorem, variance 1 |
| V-3 | Etemadi (1981), Z. Wahrsch. Verw. Gebiete 55, 119–122, Theorem 1, p. 119 | proof of (i)–(iii), [PM] Lemma F2 | **VERIFIED.** Full text read. Strength: weaker hypothesis than ours (pairwise independent, identically distributed, $E\lvert X_1\rvert<\infty$) |
| V-4 | Feller (1971), Vol. II, 2nd ed., §XVII.5 | remark of §3.5 (commentary) | **VERIFIED**: Corollary 2 (p. 578) and Theorem 3(ii) (p. 580); the density statement is in §XVII.6, p. 582. Read in a third-party scan |
| V-4 | Durrett (2019), 5th ed., §3.8, Theorem 3.8.2, p. 186 | same | **VERIFIED**: the limit theorem for regularly varying tails; the no-centring and density steps are derived (below) |
| V-5 | the $\sqrt2$ example | commentary | **nothing for the citation verifier** (as `MERGED.md` says). I checked only that the three internal pointers exist and read as described |

**Counts.** Part A: 18 covered, 0 not covered. Part B, by source read: **VERIFIED 5** (Song–Liang V-1; Einmahl–Li; Etemadi;
Feller; Durrett §3.8) · PARTIAL 0 · NOT SUPPORTED 0 · **UNREACHABLE 2** (Hartman–Wintner 1941; de Acosta 1983).
The extra Durrett statement for V-2 is not counted. DOIs: **all 23 DOIs of §6 resolve to the intended paper**; the six
marked "from memory" or "origin not stated" are all correct; nothing to correct. The three White DOIs of §5 also match.

**Findings the council and the provers should see.**
1. **Song–Liang prose after Corollary 2 (p. 957).** The display is inclusion only. The next paragraph says that "for any
   true predictor $\mathbf x_t$ with $t\in\mathbf t\cap\mathbf s$, it will be asymptotically selected under this criterion if
   and only if $\beta_{0,t}\ne0$". The "only if" half (a zero projected coefficient is not selected) is not in the
   display, and the corollary's proof is only "following the proof of theorem 3"; the supplement has no proof of
   Corollary 2. So note 1 ("which they do not prove") is right for the theorem; the paper's own sentence is looser than its
   corollary. Suggested wording for note 1: "their Corollary 2 is inclusion in probability; a sentence after it states
   'if and only if', but no exclusion statement is displayed or proved". It does not weaken any route of ours.
2. **Song–Liang's Corollary 2 needs no model-size cap**: remark (c), p. 958, says that with an upper bound on the model
   size "corollary 2 does not hold anymore". This is consistent with ours: for $n\ge2\lvert\mathcal C\rvert$ the cap
   $K=\min(p_{\rm ret},\lfloor n/2\rfloor)$ is at least $\lvert\mathcal C\rvert$ and every subset is a model (A8, last
   sentence; derived). Worth one clause in note 1 if the paper compares the two corollaries.
3. **Erratum to C3R1 item 6(a).** It quotes Corollary 2 as "$\pi(\tilde s\mid D_{ns})\to_p1$". The printed display is
   $\pi(\tilde{\mathbf s}\subset\xi\mid D_n^{\mathbf s})\xrightarrow{p}1$. Nothing else in that item changes (the
   strength statements there concern Theorem 4 and Condition 4, and hold).
4. **Hartman–Wintner and the stable-law remark are covered by reachable sources**, so nothing in the proof of (iii) or in
   the commentary of §3.5 waits on an unreachable source.
5. **Etemadi is stronger than Kolmogorov's law needs** (pairwise independence), so the citation covers the i.i.d. use
   with room to spare. Durrett Theorem 2.4.1, p. 76, restates it with the same hypotheses.

---

## Part A. Covered by existing records

Each row: the reference as in `MERGED.md` Part A; **DOI check** = Crossref today; the use here; the record that covers it;
strength as in the record. In every row the use made in `MERGED.md` is the use the record verified, with the
qualifications under "Note".

| # | Reference | DOI check (Crossref, 2026-12-06) | Use here (row, locus) | Covered by | Strength and note |
|---|---|---|---|---|---|
| A1 | Buja et al. (2019), *Statist. Sci.* 34(4), 523–544 | same title, 34(4), 523–544, eight authors. OK | L-08(a) same form (§3.1–§3.2, (4), p. 6; i.i.d. p. 11); L-08(b) same object (Prop. 7, (16)–(18), p. 15) | C3R1 item 3 | (a) match. (b) match for the object; **the paper leaves the moment condition implicit** (C3R1: NOT VERIFIED as a stated condition). `MERGED.md` says exactly this ("the moment condition is left implicit"), so the use agrees with the record |
| A2 | Bühlmann & van de Geer (2015), *EJS* 9(1), 1449–1473 | same title, 9(1), 1449–1473. OK | L-08(a) (§3, (5)–(6), p. 3); L-08(b) stronger sufficient condition ((A2), p. 4) and finiteness of the score variance (remark after (A6), p. 5); L-10 same object ((A5)(b), p. 5; Cor. 1 and Prop. 3, p. 8); L-09 known limits (p. 3) | C3R1 item 4 with its round-2 erratum; C3R2 V-A2, V-A5b; B1R2 V-L10 | (a) match, stronger in the response law; (b) (A2) stronger; **(A6) is a lower bound** (erratum), and `MERGED.md` uses the remark after (A6), as the erratum says; L-10 same object, more permissive; L-09: limit sentence only (C3R1 4(c) does not support "A9′ holds"; `MERGED.md` does not claim it) |
| A3 | Song & Liang (2015), *JRSS B* 77(5), 947–972 | same title, 77(5), 947–972. OK | L-01 supp. (model (1) p. 947, density (2) p. 950); L-02, L-10 same form ((4), p. 950); L-05: Condition 3 p. 955 is a selection-theorem condition; L-08(a) same type, not nested (Condition 4, Theorem 4, Corollary 2, p. 957) | T2 items 1–2; C3R1 item 6; T1 items 1, 15 | as in the records. The p. 957 leg is re-read in **V-1** below (different strength, as C3R1 says) |
| A4 | Jiang (2007), *Ann. Statist.* 35(4), 1487–1511 | same title, 35(4), 1487–1511. OK | L-01 supp. (set-up, arXiv:0710.3458v1 p. 6) | T2 item 17 | different model class (GLM); supports i.i.d. pairs with a random design only. Same use |
| A5 | Wainwright (2009), Lasso, *IEEE TIT* 55(5), 2183–2202 | same title, 55(5), 2183–2202. OK | L-09 implied-by (§3, §3.1, p. 8; model only); L-07(a) case $J=\emptyset$ ((17), p. 8) | C3R1 item 7; T2 item 8 | model only; "every candidate subset satisfies A9′" is derived (Gaussian conditioning), as the L-09 row says. L-07(a): different (extra conditions), as T2. Same use |
| A6 | Cramér (1936), *Math. Z.* 41, 405–414 | same title, 41(1), 405–414. OK | L-09 equivalence sentence (Satz 1, p. 406); not a test | C3R1 item 9 | match for the theorem; independence of the summands is the prover's step. Same use |
| A7 | Grünwald & van Ommen (2017), *Bayesian Anal.* 12(4), 1069–1103 | same title, 12(4), 1069–1103. OK | related work, analogy only (note 9) | C3R1 item 10 | related work only (empirical inconsistency, no theorem). **Caveat of the record stays**: the arXiv v3 text (2014 version, new first page) was read, not the BA 2017 text. I could not close it: Project Euclid refuses automated fetches from here. Note 9 claims only an analogy, so no verdict moves |
| A8 | Narisetty & He (2014), *Ann. Statist.* 42(2), 789–817 | same title, 42(2), 789–817. OK | L-02, L-10 same form (Cond. 4.3, p. 11); L-07(b) (Cond. 4.4, p. 11) | T2 items 3(a)–(c) | 4.3: weaker in one respect, more general in another; 4.4: form and rate, **different** from a per-coefficient bound (T2 observation on Remark 5). The row says "form and the rate only". Same use |
| A9 | Johnson & Rossell (2012), *JASA* 107(498), 649–660 | same title, 107(498), 649–660. OK | L-02, L-10 same form (§2, p. 651) | T2 item 16; T1 item 4 | same form; ours weaker in letting $s_0$ vary. Same use |
| A10 | Shin, Bhattacharya & Johnson (2018), *Statist. Sinica* 28 | title and journal OK; **Crossref has no volume, issue or pages** and lists the authors as "Bhattacharya; Minsuk, Shin; Johnson" | L-03 supp. (comment after Assumption 5, p. 14) | T2 item 12; T1 item 5 (DOI resolved to the journal page, 28(2), 1053–1078) | supporting only. The reference in `MERGED.md` is right; Crossref's metadata is incomplete (T1 finding 5) |
| A11 | Rudelson & Zhou (2013), *IEEE TIT* 59(6), 3434–3447; Vershynin (2018), CUP | both OK (Vershynin: book record, issued 2018-09-27) | L-04 implied-by (Def. 1.5, Thm 1.6, pp. 5–6; Prop. 2.5.2, book pp. 24, 27) | T2 items 10, 11 | stronger than A4; centring needed (stated in the row). **Vershynin numbering is that of the author's draft of 20 May 2024**, not checked against the 2018 print (T1 item 7). Same use |
| A12 | Zhang & Huang (2008), *Ann. Statist.* 36(4), 1567–1594; Bickel, Ritov & Tsybakov (2009), 37(4), 1705–1732 | both OK | L-05, L-07(a) implied-by ((4.5), p. 14); L-05 same type (Assumption 2 and the next paragraph, pp. 8–9) | T2 items 9(c), 13 | ZH stronger than A5 and A7′(a) (derived $\rho_*/\rho^*$ floor); BRT same type, A5 weaker as a floor. Same use |
| A13 | Fan & Lv (2008), *JRSS B* 70(5), 849–911 | same title, 70(5), 849–911. OK | L-06 same form (Conditions 2–3, pp. 24–25) | T2 item 15(a) | match after rescaling ($\bar\kappa=C/\sigma^2$, derived). Same use |
| A14 | Yang, Wainwright & Jordan (2016), *Ann. Statist.* 44(6), 2497–2532; Castillo, Schmidt-Hieber & van der Vaart (2015), 43(5), 1986–2018; Rossell (2022), *Bayesian Anal.* 17(2), 565–591 | all three OK. **Rossell's DOI 10.1214/21-BA1262** (DRAFT_A, origin not stated) is correct: same title, 17(2), 565–591 | L-06 same type ((7a), p. 7); L-07(a) same form (Assumption B, pp. 8–9; Def. 2.3, p. 7); L-07(b) form and rate (Cor. 1 (9a), p. 9; Thm 5, pp. 13–14; (9), p. 11) | T2 items 4(a)–(c), 5(a)–(b), 6 | YWJ same type / stronger; CSV stronger, constant different; Rossell "$\gg$", constant different, and **T2's correction stands: Rossell is not a source for necessity**. `MERGED.md` uses Rossell only for form and rate. Same use |

**Part A conclusion.** All 18 references are covered for the use made here. No use differs from the verified one, so no
re-read was needed beyond Song–Liang (below, because the manager asked). The Evidence cells of L-08, L-09 and L-10 in
`LEDGER.md` cite the same items (C3R1 items 3(a), 3(b), 4(a), 4(b), 6(a); C3R2 V-A2; C3R1 items 7, 6, 9, 4(c), 10; T2 item
1(a); B1R2 V-L10; T2 items 1(b), 3(a), 16; C3R2 V-A5b).

---

## Part B

### V-1. Song & Liang (2015), Theorem 4 and Corollary 2, p. 957

**Reference.** Song, Q. and Liang, F. (2015). A split-and-merge Bayesian variable selection approach for ultrahigh
dimensional regression. *J. R. Stat. Soc. Ser. B* 77(5), 947–972. doi:10.1111/rssb.12095.
**DOI check.** Crossref: same title, JRSS B 77(5), 947–972, Song, Liang, online 2014-12-13. OK.
**Source read.** Journal version, owner's library copy `Papers/Core_bibliography/32_2015_Song_Liang_…pdf` (26 pages,
read in place, text extracted to the scratchpad; the page image of p. 957 was read) and `32b_2015_Song_Liang_supplement.pdf`
§1.3. Page = journal page.

**Locus and quotes (p. 956–958, §2.3).**
- p. 956, (17): the target is $f_0=\arg\min_{f\in\mathcal P_s}\int\ln(f^*/f)f^*$ for a fixed subset $\mathbf s$ that "does not
  include all of the true predictors of model (1)"; "the model $y=X_{\mathbf s}\beta_{\mathbf s}+\epsilon$ is misspecified".
- p. 957, Condition 4 and Theorem 4. "Assume that condition 4 holds for a given subset $\mathbf s$. Under the prior setting
  as described above, for any $\epsilon>0$, $\pi[\{f\in\mathcal P_s:d(f_0,f)>\epsilon\}\mid D_n^{\mathbf s}]\to0$, almost
  surely (18)". Condition 4: there is $\delta>0$ such that $E\{(\mathbf a^{\rm T}x_{\mathbf s})^2\}<\infty$ for all $\mathbf a$
  with $|a_i|\le\delta$.
- p. 957, **Corollary 2.** "Assume that the conditions of theorem 4 hold. If $x_{\mathbf s}$ does not have exact
  multicollinearity between variables, i.e. there does not exist a non-zero vector $\mathbf a\in\mathbb R^s$ such that
  $P(\mathbf a^{\rm T}x_{\mathbf s}=0)=1$, then for the posterior probability of model $\xi$, conditioned on the subset
  $D_n^{\mathbf s}$, we have $\pi(\tilde{\mathbf s}\subset\xi\mid D_n^{\mathbf s})\xrightarrow{\rm p}1$." Here $\tilde{\mathbf s}$ is
  "the subset of $\mathbf s$ corresponding to non-zero entries of $\beta_0$", with $\beta_0=\arg\min E(\beta_{\mathbf
  s}^{\rm T}x_{\mathbf s}-\beta^{*\rm T}x)^2$ (page image; (19): $\beta_0=\Sigma_{\mathbf s}^{-1}\operatorname{cov}(x_{\mathbf s},y)$).
- Proof pointers. Theorem 4: supplement §1.3 (their Theorem 2.4), by Corollary 1 of de Blasi and Walker (2013), with "the
  number of predictors $s$ is fixed". Corollary 2: "Following the proof of theorem 3"; **no separate proof in the supplement**.

**Answer to the question asked: the conclusion is inclusion, in probability.** The display reads
$\pi(\tilde{\mathbf s}\subset\xi\mid D_n^{\mathbf s})\to_{\rm p}1$: the posterior probability of the set of models $\xi$
that contain the projected support tends to one, in probability. `MERGED.md` is right, and the earlier quote (C3R1 item
6(a)) dropped "$\subset\xi$" (finding 3). "$\subset$" must be read as "$\subseteq$" (the natural case $\xi=\tilde{\mathbf
s}$ is included; derived).
**No exact-support result in §2.3.** I read pp. 956–958 in full (Theorem 4, Corollary 2, (19), Condition 5, remarks (a)–(d))
and supplement §1.3: the only results are the density result (18) and the inclusion in Corollary 2. There is **no** statement
that $\pi(\tilde{\mathbf s}\mid D_n^{\mathbf s})\to1$. One sentence after Corollary 2 is looser than its display (finding 1).

**Form and strength against our use.**
- *Against Theorem 3(i)* (the same type of conclusion): same object, the posterior mass of a Hellinger ball around $f_0$,
  same mode (almost surely). Their $d$ is $\sqrt2\,d_H$ (T1 item 15). **Strength: different** (not nested), as C3R1 item 6
  says: their full model is Gaussian linear with Gaussian error (stronger in the response law; ours asks $Ey^2<\infty$
  and $\sigma^2_{\mathcal C}>0$); their Condition 4 asks second moments of the candidates only, with no nonsingular
  covariance (weaker in the design); their prior is generic (inverse-gamma on $\sigma^2$, $N(0,\sigma^2V_\xi)$, any
  $\pi(\xi)>0$), ours is the specific working prior.
- *Against Theorem 3(ii)* (inclusion): same object ($S\supseteq S_0^{\mathcal C}$), but **their mode is weaker**: in
  probability, ours almost sure (derived from the displays; `MERGED.md` note 1 says the same). Their hypothesis "no exact
  multicollinearity, $P(\mathbf a^{\rm T}x_{\mathbf s}=0)=1$ for no $\mathbf a\ne0$" is slightly weaker than nonsingular
  $\operatorname{Var}(x_{\mathcal C})$ when an intercept is carried (C3R1).
- *Against Theorem 3(iii)* (exact support): not stated, not proved there.
- *Model-size cap:* see finding 2.
**Verdict: VERIFIED** (for note 1 as worded in `MERGED.md`; adopt the clause of finding 1 if the paper wants to pre-empt the
prose sentence).

---

### V-2. Hartman–Wintner law of the iterated logarithm

Statement needed: for i.i.d. $W_i$ with $EW=0$ and $EW^2=\varsigma^2<\infty$,
$\limsup_n\sum_{i\le n}W_i/\sqrt{2n\log\log n}=\varsigma$ almost surely, with no moment beyond the second.

**(c) Einmahl & Li (2005) — VERIFIED.**
*Reference.* Einmahl, U. and Li, D. (2005). Some results on two-sided LIL behavior. *Ann. Probab.* 33(4), 1601–1624.
doi:10.1214/009117905000000198. **DOI check.** Crossref: same title, Ann. Probab. 33(4), 1601–1624, Einmahl, Li, 2005-07. OK
(`MERGED.md`: "DRAFT_A, origin not stated": correct).
*Source read.* arXiv:math/0507462v1 (22 Jul 2005), the IMS electronic reprint ("differs from the original in pagination");
its first page carries the journal header "2005, Vol. 33, No. 4, 1601–1624". Page image of p. 1 read. The reprint's p. 1
is the article's first page, which is journal p. 1601 (inferred; the journal pagination of the introduction was not
separately checked).
*Locus.* §1, (1.1)–(1.2), first page. Quote: "The classical Hartman–Wintner law of the iterated logarithm (LIL) states that
$\limsup_{n\to\infty}\pm S_n/(2nLLn)^{1/2}=\sigma$ a.s. (1.1) if and only if $\mathbb EX=0$ and $\sigma^2=\mathbb EX^2<\infty$
(1.2)." With $Lx=\log_e\max\{e,x\}$, $LLx=L(Lx)$, $X,X_n$ i.i.d. real, $S_n=\sum_{i\le n}X_i$. The next lines give the
cluster set $[-\sigma,\sigma]$ and attribute the "if" part to Hartman–Wintner [8] and the converse to Strassen [24].
*Form and strength: match.* The hypotheses are exactly ours (i.i.d., mean zero, finite variance, nothing more) and the
conclusion is the one needed (the "$+$" sign gives the limsup of $\sum W_i$; for $n\ge16$, $LLn=\log\log n$). It is an
if-and-only-if, so it is stronger than the use. (derived) For each coordinate of the score vector, "eventually
$\lvert\sum_{i\le n}W_i\rvert\le(\varsigma+\eta)\sqrt{2n\log\log n}$" follows from (1.1) with both signs, which is what
[PM] Lemma L consumes.
*Reference list check.* The paper's list gives [8] Hartman, P. and Wintner, A. (1941), *Amer. J. Math.* 63, 169–176, and [2] de
Acosta, A. (1983), *Ann. Probab.* 11, 270–276: both bibliographic data of `MERGED.md` are confirmed there.
**VERIFIED.**

**(a) Hartman & Wintner (1941) — UNREACHABLE.**
*Reference.* Hartman, P. and Wintner, A. (1941). On the law of the iterated logarithm. *Amer. J. Math.* 63(1), 169–176.
doi:10.2307/2371287. **DOI check.** Crossref: same title, Amer. J. Math. 63(1), first page 169, Hartman, Wintner, 1941-01
(**the DOI was "from memory" in DRAFT_F: correct**; the end page 176 is not in Crossref and is confirmed by the Einmahl–Li
reference list above). JSTOR only; the JSTOR PDF link answers with a client-challenge page. No open copy found. The statement
is covered by (c) and by Durrett below; nothing waits on this item.
**UNREACHABLE.**

**(b) de Acosta (1983) — UNREACHABLE.**
*Reference.* de Acosta, A. (1983). A new proof of the Hartman–Wintner law of the iterated logarithm. *Ann. Probab.* 11(2),
270–276. doi:10.1214/aop/1176993596. **DOI check.** Crossref: same title (as "A New Proof of the Hartman-Wintner Law of the
Iterated Logarithm"), Ann. Probab. 11(2), 270–276, de Acosta, 1983-05 (**"from memory" in `MERGED.md`: correct**). The paper is
listed as open access on Project Euclid, but every PDF and page request from this machine returned the site's bot-wall
page. The "theorem as stated on its first page" (locus from memory) was therefore **not** read. Nothing waits on it: (c)
gives the statement. The owner can open it in a browser if the paper wants to cite de Acosta's proof.
**UNREACHABLE.**

**Extra (not on the list): Durrett (2019), Theorem 8.5.2, p. 418 — VERIFIED.** *Probability: Theory and Examples*, 5th ed.
(author's posted file "Version 5, January 11, 2019"; the numbering may differ from the Cambridge print, not checked).
Quote (page image): "Theorem 8.5.2. If $X_1,X_2,\dots$ are i.i.d. with $EX_i=0$ and $EX_i^2=1$ then
$\limsup_{n\to\infty}S_n/(2n\log\log n)^{1/2}=1$." Attributed there to Hartman and Wintner (1941). Variance 1; the general
$\varsigma$ is the scaling $W/\varsigma$ (derived). Strength: match.

---

### V-3. Kolmogorov's strong law, via Etemadi (1981) — VERIFIED

*Reference.* Etemadi, N. (1981). An elementary proof of the strong law of large numbers. *Z. Wahrsch. Verw. Gebiete* 55,
119–122. doi:10.1007/BF01013465. **DOI check.** Crossref: same title, 55(1), 119–122, Etemadi, 1981-02 (**"from memory":
correct**).
*Source read.* Publisher's PDF (Springer, 4 pages, full text; working copy in the scratchpad), page image of p. 119 read.
*Locus.* Theorem 1, p. 119 (locus from memory: **confirmed**). Quote: "Let $\{X_n\}$ be a sequence of pairwise independent,
identically distributed random variables. Let $S_n=\sum_{i=1}^nX_i$. Then $E|X_1|<\infty\Rightarrow\lim_{n\to\infty}S_n/n=EX_1$
a.s." The Summary says the proof does not use Kolmogorov's inequality and "we only require the random variables to be
pairwise independent".
*Form and strength: weaker* (the cited hypothesis, pairwise independence, is implied by ours, i.i.d.); the conclusion is the
strong law for i.i.d. integrable variables, which is the use ([PM] Lemma F2: the first and second sample moments of
$(x_{\mathcal C},y)$, integrable under A8(a); derived by Cauchy–Schwarz for the products). Durrett's Theorem 2.4.1, p. 76,
is the same theorem with the same hypotheses (page image not read; text extracted).
**VERIFIED.**

---

### V-4. Normalised sums with regularly varying tails: the stable limit (commentary §3.5 only)

Statement needed: $W_i$ i.i.d. symmetric with $P(\lvert W\rvert>t)\sim c\,t^{-a}$, $1<a<2$; then $n^{-1/a}\sum_{i\le n}W_i$
converges in law to a symmetric $a$-stable law (no centring), and that law has a density (so no atom at 0).

**Feller (1971), Vol. II, 2nd ed., §XVII.5 — VERIFIED.**
*Reference.* Feller, W. (1971). *An Introduction to Probability Theory and Its Applications*, Vol. II, 2nd ed., Wiley. A book,
no DOI. **Source read.** A third-party scan of the 2nd edition (its table of contents and page headers are those of the 2nd
edition: Chapter XVII "Infinitely divisible distributions", §5 "Stable distributions and their domains of attraction",
§6 "Stable densities"); pages of the scan are the book's pages; page image of p. 580 read, the other pages from OCR. The
owner's own copy would confirm the numbering of the print.
*Loci (the "§XVII.5" of `MERGED.md` is confirmed).*
- p. 578, Corollary 2: "A distribution $F$ belongs to the domain of attraction of a stable distribution with exponent
  $\alpha<2$ iff its tails satisfy the balancing condition (5.18) and the tailsum varies regularly with exponent $-\alpha$."
- p. 580, Theorem 3: with $U$ the stable law and $F$ in its domain, $\varphi^n(\zeta/a_n)\to\omega(\zeta)=e^{\psi(\zeta)}$ for
  $0<\alpha<1$; "(ii) If $1<\alpha\le2$ the same is true provided $F$ is centered to zero expectation." The text after
  it: "for $\alpha>1$ the natural centering to zero expectation suffices."
- §XVII.6, p. 582: "Since $e^\psi$ is absolutely integrable the corresponding distribution has a density" ($\alpha\ne1$).
*Form and strength: weaker* (the cited condition is implied by ours). A symmetric law with tailsum $\sim ct^{-a}$ has
balanced tails ($p=q$) and a tailsum that varies regularly with exponent $-a$, so Corollary 2 applies; $a>1$ gives a mean,
zero by symmetry, so Theorem 3(ii)'s centring is the trivial one. The limit is symmetric (limit of symmetric laws), so its
characteristic function is $e^{-b|\zeta|^a}$ with $b>0$ (derived from the canonical form), which is absolutely integrable:
density, no atom at 0.
**VERIFIED.**

**Durrett (2019), 5th ed., §3.8, Theorem 3.8.2, p. 186 — VERIFIED.**
*Source read.* The author's posted file (as above); page image of p. 186 read. **DOI check.** 10.1017/9781108591034:
Crossref "Probability", Durrett, Cambridge University Press, issued 2019-04-05, a book record (**"from memory": correct**).
*Locus.* §3.8 "Stable Laws" (locus from memory: **confirmed**), **Theorem 3.8.2**, p. 186. Quote: "Suppose $X_1,X_2,\dots$ are
i.i.d. with a distribution that satisfies (i) $\lim_{x\to\infty}P(X_1>x)/P(|X_1|>x)=\theta\in[0,1]$ (ii) $P(|X_1|>x)=x^{-\alpha}L(x)$
where $\alpha<2$ and $L$ is slowly varying. Let $S_n=X_1+\dots+X_n$, $a_n=\inf\{x:P(|X_1|>x)\le n^{-1}\}$ and
$b_n=nE(X_11_{(|X_1|\le a_n)})$. As $n\to\infty$, $(S_n-b_n)/a_n\Rightarrow Y$ where $Y$ has a nondegenerate distribution."
*Form and strength: weaker* (the cited condition is implied by ours; symmetric gives $\theta=1/2$ and $L\to c$). (derived)
Symmetry gives $b_n=0$ (the text after (3.8.7) and Example 3.8.4 say the same for symmetric laws). From $P(|W|>t)\sim ct^{-a}$,
$a_n\sim(cn)^{1/a}$, so $n^{-1/a}S_n\Rightarrow c^{1/a}Y$. The theorem does not state that the limit has a density; that
step is Feller (§XVII.6) or the integrable characteristic function $\exp(-b|t|^a)$, which for the symmetric case is the
case $\theta=1/2$ of (3.8.11). The "(3.8.1)–(3.8.3)" example on p. 183 is the exact-tail version.
**VERIFIED.**

---

### V-5. The $\sqrt2$ example (note 12) — nothing for the citation verifier

As `MERGED.md` says: no outside citation. I checked only that the internal pointers exist and say what is claimed:
`Theory_work/Dept/proofs_fix/COUNCIL_R1/FABLE.md:46` ("F3 — OK. `lem:B-aux-below` (Steps 1–3) proves the Section-3 sentence for
$|C|=2$, $C_\beta<\sqrt2$"), `COUNCIL_R1/NEON.md:19` (same lemma, "proves the $|\mathcal C|=2$ counterexample rigorously"),
`COUNCIL_R2/FABLE.md:35` (T8, Step 1 of the lemma), and `Dept/t2/THM2.md` §6.5 (heading "Note 4 (the $\sqrt2$ example), checked
from the exact score", l. 875). The mathematics was not examined; that is for phase 2.

---

## UNREACHABLE list (for the owner)

| # | Source | What waits on it |
|---|---|---|
| 1 | P. Hartman and A. Wintner (1941), *Amer. J. Math.* 63(1), 169–176, doi:10.2307/2371287 (JSTOR) | Nothing: V-2(c) and Durrett Theorem 8.5.2 state the theorem. Only the first-source attribution in the reference list |
| 2 | A. de Acosta (1983), *Ann. Probab.* 11(2), 270–276, doi:10.1214/aop/1176993596 (Project Euclid, open access; the machine is refused by its bot wall) | Nothing, if the paper cites Einmahl–Li or Durrett for the statement. If the paper wants to cite de Acosta's proof, someone must open it in a browser and confirm the theorem as stated on its first page |
| 3 | Carried from `MERGED.md` §5 (not retried today; nothing in them is needed): White (1980) IER 21(1), 149–170, doi:10.2307/2526245; White (1980) Econometrica 48(4), 817–838, doi:10.2307/1912934; White (1982) Econometrica 50(1), 1–25, doi:10.2307/1912526 | Nothing for a row or a proof step (L-08(b) rests on its own derivation; C3R1 finding 2). Their DOIs match Crossref (title, journal, volume, issue, first page) |
| 4 | Grünwald & van Ommen (2017), the Bayesian Analysis text (Project Euclid, open access; bot wall) | Only the wording "empirically, for their models and priors" of note 9, already checked against the arXiv v3 text (C3R1 item 10) |

## Notes for `MERGED.md` (none changes a verdict)

- §6 V-1 / note 1: the display is "inclusion in probability"; consider adding the clause of finding 1 (the "if and only
  if" sentence after Corollary 2 is not backed by a displayed result). O-7 can say that the erratum is recorded here (finding 3).
- §6 V-2: say that (c) is the reachable statement and that Durrett Theorem 8.5.2 is a second; (a) and (b) are unreachable and
  not needed. The DOIs of (a), (b), (c) are right; Crossref has only the first page for (a).
- §6 V-3 and V-4: loci confirmed (Etemadi p. 119; Feller §XVII.5, Corollary 2 p. 578, Theorem 3(ii) p. 580, density §XVII.6 p. 582;
  Durrett §3.8, Theorem 3.8.2, p. 186). The Feller and Durrett numbers are those of the 2nd edition and of the author's
  2019 draft.
- §6 header: "Every DOI in part B is to be confirmed": confirmed, all match; nothing to correct.
