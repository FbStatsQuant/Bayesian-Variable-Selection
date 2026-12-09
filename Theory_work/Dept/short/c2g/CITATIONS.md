# CITATIONS: verification of the sources cited by the shortened proof of Corollary 2G (W1-E, wave 2, task 1)

Checked 2026-12-08 (evening). Method: the Hoeffding paper was opened as a page scan (UMBC course mirror, 18 page images read
directly); the DLMF page was fetched from NIST; DOIs and bibliographic fields were checked against the Crossref API. The
Odlyzko paper itself could not be opened (the Minnesota host refused the connection); its theorem was checked in a later paper
that restates it (Irmatov, arXiv 2405.05082, Thm 1.1), and its bibliographic data in Crossref.

## 1. Hoeffding (1963)

Source: W. Hoeffding, "Probability inequalities for sums of bounded random variables", J. Amer. Statist. Assoc. 58(301),
13–30. DOI 10.1080/01621459.1963.10500830. Copy read: <https://www.csee.umbc.edu/~lomonaco/f08/643/hwk643/Hoeffding.pdf>
(scan of the JASA pages; image page k = journal page k+12; no text layer, so the quotes below are read from the images).
Confidence in everything in this section: **high** (read from the paper).

**(a) Equation (4.16): CONFIRMED, with one remark on how it is stated.**
- Journal p. 22, in the proof of Theorem 2, with $\mu_i=EX_i$, $a_i\le X_i\le b_i$:
  (4.12) $E e^{h(X_i-\mu_i)}\le e^{L(h_i)}$, (4.13)–(4.14) define $L$, $h_i=h(b_i-a_i)$, $p_i=(\mu_i-a_i)/(b_i-a_i)$;
  (4.15) $L(h_i)\le L(0)+L'(0)h_i+\tfrac18h_i^2=\tfrac18h^2(b_i-a_i)^2$ (because $L''\le\tfrac14$);
  "Hence by (4.12)  **(4.16)**  $E e^{h(X_i-\mu_i)}\le e^{\frac18 h^2(b_i-a_i)^2}$."
- Remark: (4.16) is stated for the centred variable $X_i-\mu_i$ where $X_i\in[a_i,b_i]$ has mean $\mu_i$, i.e. for a variable of
  mean zero and range length $b_i-a_i$. The form used in the tex ($EY=0$, $a\le Y\le b$ $\Rightarrow$ $Ee^{hY}\le e^{h^2(b-a)^2/8}$) is the
  special case $X_i:=Y$, $\mu_i=0$, $a_i=a$, $b_i=b$ of the same line, so "(4.16)" is the right pointer. Hoeffding's own Lemma 1,
  eq. (4.2) (p. 21, the convexity bound $Ee^{hX}\le\frac{b-EX}{b-a}e^{ha}+\frac{EX-a}{b-a}e^{hb}$), is the step before it.
- Suggested citation text: "Hoeffding (1963, eq. (4.16))", or "Hoeffding (1963, proof of Theorem 2, eq. (4.16))".

**(b) Theorem 2 and its equation: it is eq. (2.6).** Not (2.3).
- Journal p. 16: "Theorem 2. If $X_1,\dots,X_n$ are independent and $a_i\le X_i\le b_i$ $(i=1,\dots,n)$, then for $t>0$
  $\Pr\{\bar X-\mu\ge t\}\le e^{-2n^2t^2/\sum_{i=1}^n(b_i-a_i)^2}$  **(2.6)**." ($\mu=E\bar X$.)
- (2.3) is the last bound of **Theorem 1** (p. 15): $\Pr\{\bar X-\mu\ge t\}\le e^{-2nt^2}$ for $0\le X_i\le1$ (the equal-range case;
  (2.1)–(2.3) belong to Theorem 1). Theorem 2 is "the extension of bound (2.3) to the case where the ranges of the summands need
  not be the same".
- The proof of (2.6) is on p. 23: (4.17) $\Pr\{\bar X-\mu\ge t\}\le e^{-hnt+\frac18h^2\sum_i(b_i-a_i)^2}$, minimised at
  $h=4nt/\sum(b_i-a_i)^2$, which "inserted in (4.17) gives inequality (2.6) of Theorem 2".
- The lower tail follows by applying the theorem to $-X_i$ (ranges $[-b_i,-a_i]$); Hoeffding states only the upper tail.
- Suggested citation text: "Hoeffding (1963, Theorem 2, eq. (2.6))".

**Existing bib entry `Hoeffding1963` (refs.bib line 909): CORRECT.** Crossref gives: title "Probability Inequalities for Sums of
Bounded Random Variables", Journal of the American Statistical Association, vol. 58, issue 301, pp. 13–30, March 1963, author
Wassily Hoeffding, DOI 10.1080/01621459.1963.10500830. The entry matches in every field (title case differs only in style).

## 2. NIST DLMF §5.6, eq. 5.6.1

Source: <https://dlmf.nist.gov/5.6> (fetched; page footer "Version 1.2.8; Release date 2026-09-15").
Confidence: **high**.
- §5.6 "Inequalities", §5.6(i) "Real Variables", the first display, labelled **(5.6.1)** (anchor `#E1`):
  $x>0$ and $1<(2\pi)^{-1/2}x^{(1/2)-x}e^{x}\Gamma(x)<e^{1/(12x)}$.
  So the equation number is 5.6.1 and the range is real $x>0$ with strict inequalities, exactly as in the plan. The page's note says
  "For (5.6.1) see §5.11(ii)" (error bounds for Stirling's series), so the lower bound is $1<\ldots$, the upper $e^{1/(12x)}$.
- Cite as "\citet[eq.~5.6.1]{DLMF}" (the equation number is that of the Release 1.2.8 page; DLMF equation numbers are stable
  across releases for this section, and the same inequality is eq. (5.6.1) of the printed Handbook, Olver et al., 2010).

**BibTeX entry for the Writing Dept** (key `DLMF`, style of `refs.bib`: `@misc` with `howpublished`; it is NOT added to refs.bib
by me). Two options; the first is the recommended one.

```bibtex
@misc{DLMF,
  author       = {{National Institute of Standards and Technology}},
  title        = {{NIST} Digital Library of Mathematical Functions},
  year         = {2026},
  howpublished = {Release 1.2.8 of 2026-09-15, \url{https://dlmf.nist.gov/}, edited by F.~W.~J. Olver, A.~B. Olde Daalhuis,
                  D.~W. Lozier, B.~I. Schneider, R.~F. Boisvert, C.~W. Clark, B.~R. Miller, B.~V. Saunders, H.~S. Cohl and
                  M.~A. McClain}
}
```

If the Writing Dept prefers the printed handbook (same equation number, citable without a release date):

```bibtex
@book{OlverEtAl2010,
  editor    = {Olver, Frank W. J. and Lozier, Daniel W. and Boisvert, Ronald F. and Clark, Charles W.},
  title     = {{NIST} Handbook of Mathematical Functions},
  publisher = {Cambridge University Press},
  year      = {2010}
}
```
(I did not check the printed handbook; the equation number 5.6.1 is checked only on the online DLMF.) If the entry uses
`\url` in `howpublished`, `url` or `hyperref` must be loaded; `main.tex` loads `hyperref` (colorlinks), so this is fine. Other
`@misc` entries of `refs.bib` (Schweizer2012a, Duan2019) use the same `howpublished` field.

## 3. Odlyzko (1988)

Existing entry `Odlyzko1988` (refs.bib line 881): author "Odlyzko, Andrew M.", title "On subspaces spanned by random selections of
{$\pm 1$} vectors", Journal of Combinatorial Theory, Series A, vol. 47, no. 1, pp. 124–133, 1988, DOI
10.1016/0097-3165(88)90046-5. Confidence that the bibliographic data are right: **high**.
- Crossref (DOI 10.1016/0097-3165(88)90046-5): title "On subspaces spanned by random selections of ±1 vectors", container
  "Journal of Combinatorial Theory, Series A", volume 47, issue 1, pages 124–133, issued January 1988, author "A.M. Odlyzko".
  All fields of the entry agree. (The comment in refs.bib lines 855–858 that the title was "supplied from memory and must be checked"
  can now be removed: the title is verified.) Crossref lists the author as "A.M. Odlyzko"; "Andrew M." is the author's first name
  (AT&T Bell Laboratories); if the Writing Dept wants strict agreement with Crossref, use `Odlyzko, A. M.`.
- Also confirmed independently: Irmatov (arXiv 2405.05082, reference [11]) cites it as "A. M. Odlyzko, On subspaces spanned by
  random selection of ±1 vectors, J. Combin. Theory Ser. A, 47 (1988), 124–133".
- **The theorem as used in the tex** (`A4_cor2g_part2.tex` 457-459, and the same in the new units). Irmatov's Theorem 1.1 restates
  Odlyzko: for $p$ i.i.d. uniform vectors in $\{\pm1\}^n$ (Odlyzko's $p$ = number of vectors, $n$ = length) with
  $p\le n-10n/\ln n$, the probability that their real span contains a $\{\pm1\}$-vector other than $\pm v_1,\dots,\pm v_p$ is
  $P_3(p,n)+O((7/10)^n)$, with $P_3(p,n)=4\binom p3(3/4)^n+O(p^4(5/8)^n)$, and the implied constants do not depend on $p$.
  With the roles renamed as in the tex (number of vectors $n$, length $p$): condition $n\le p-10p/\log p$, probability
  $4\binom n3(3/4)^p+O((7/10)^p)$. **The tex statement matches** (conditions, main term and error term); it does not carry the
  secondary term $O(n^4(5/8)^p)$ of $P_3$, which is absorbed in the $O((7/10)^p)$ because $(5/8)<(7/10)$ and $n\le p$.
  This was checked in the restatement, not in Odlyzko's paper itself (could not open it): **medium-high** confidence for the
  theorem content, **high** for the bibliographic data.
- The step "with $p\ge2n$ the condition holds for large $n$": $n\le p/2\le p-10p/\log p$ iff $\log p\ge20$, true when $p\ge2n$ and
  $n$ is large. Fine.

## 4. Summary for the orchestrator

| item | verdict | confidence |
|---|---|---|
| Hoeffding eq. (4.16) = $Ee^{h(X_i-\mu_i)}\le e^{h^2(b_i-a_i)^2/8}$ (centred, range $b_i-a_i$) | correct; the tex form is the case $X_i=Y$, $\mu_i=0$ | high |
| Hoeffding Theorem 2 | equation **(2.6)**, not (2.3) ((2.3) is Theorem 1, equal ranges) | high |
| DLMF eq. 5.6.1 | correct number; range real $x>0$; strict inequalities | high |
| `Hoeffding1963` entry | correct in all fields | high |
| `Odlyzko1988` entry | title, journal, volume, issue, pages, year, DOI correct | high |
| Odlyzko theorem as quoted in the tex | matches the published statement (via Irmatov's restatement) | medium-high |
| `DLMF` bib entry | provided above (not added to refs.bib) | n/a |

## 5. Follow-up verification (2026-12-09): `CITATIONS_P2E.md`

Full record in `Theory_work/Dept/short/c2g/CITATIONS_P2E.md`:
- **Odlyzko (1988), original paper (author's copy):** read on page images of `random.vectors.pdf` (author's UMN page).
  The theorem is unnumbered ("Theorem.", displays (1.1)–(1.3)); our (L2) step (2) follows from (1.1)+(1.2) on the range
  (1.3) after relabelling $(p,n)\to(n,p)$, uniformly in $n$. Cite as `\citep[main theorem, (1.1)--(1.3)]{Odlyzko1988}`
  (not "Theorem 1.1", which is Irmatov's numbering). The stale comment in `refs.bib` l.858 ("title supplied from memory")
  can be removed. Printed journal pagination/label in JCTA remains unverified (Elsevier 403).
- **Fourier facts on $\mathbb R^2$ (P2-E):** Folland (1999), Stein–Weiss and Bhattacharya–Rao are lending-only and were
  not opened. Verified directly from the author's PDF of **Teschl (2014)** (*Mathematical Methods in Quantum Mechanics*,
  2nd ed., AMS GSM 157, DOI `10.1090/gsm/157`): eq. (7.3) (p. 187), Theorem 7.4 (p. 189), Theorem 7.5 (Plancherel, p. 190),
  Lemma 7.6 ($L^1\cap L^2$ integral representation, p. 190), and Lemma 7.7 (Riemann–Lebesgue, p. 191). Using
  $p_n\in L^1\cap L^2(\mathbb R^2)$ from (2a), all three P2-E steps follow from these verified numbered results without
  relying on Teschl's remark on p. 191 or unverified Folland numbers. BibTeX entry `Teschl2014` is in `CITATIONS_P2E.md`.
