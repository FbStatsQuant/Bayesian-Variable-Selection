# CITATIONS_P2E: Fourier facts on $\mathbb R^n$ and Odlyzko (1988), original paper

Citation desk, Team C2G. Checked 2026-12-09. Nothing in the paper was edited. Downloads are in a temp folder outside the repo.

Confidence labels: **high** = statement read in the source itself; **medium** = read in a secondary restatement; **not verified** = no copy opened.

## Method

- **Odlyzko (1988), original.** Opened the author's own copy at the University of Minnesota:
  `https://www.dtc.umn.edu/~odlyzko/doc/arch/random.vectors.pdf` (link found on `https://www.dtc.umn.edu/~odlyzko/doc/complete.html`).
  The server's TLS certificate fails verification, so I fetched with `curl -k` and checked the file by content (16-page PDF, Ghostscript, created 1998). The PDF has a text layer, but the Symbol-font mathematics is lost in it, so I read the theorem, the proof sections and the references as **page images** (PyMuPDF, 110–300 dpi). Every quotation below is read from those images.
  This is a manuscript-layout copy (its own page numbers 1–13, not the journal's 124–133). I could **not** open the journal-paginated Elsevier version: ScienceDirect (`pii/0097316588900465`) and CORE answered 403 to automated requests, the Elsevier text API answered 429, the CiteSeerX copies are not in the Wayback Machine, and OpenAlex and Semantic Scholar list only the DOI as an open location. So the journal page and any theorem label in the printed version are **not verified**.
- **Teschl, *Mathematical Methods in Quantum Mechanics*, 2nd ed.** Author-hosted free PDF (AMS permission, single copy for personal use): `https://www.mat.univie.ac.at/~gerald/ftp/book-schroe/schroe2.pdf` (370 pages). Read Section 7.1 as page images (PDF pages 199, 201, 202, 203 = printed pages 187, 189, 190, 191) and as text. All quotations are from the images.
- **Folland, Stein–Weiss, Bhattacharya–Rao: not opened.** On the Internet Archive all three are lending-only (`access-restricted-item`), and I did not use a login. Search found no legal free full text of Folland. Rudin, Lieb–Loss and Grafakos are paid books; I did not look for copies.
- **Secondary source for Folland's numbering:** C. Bishop, Stony Brook MAT 533 course notes "Folland's Real Analysis: Chapter 8" (`https://www.math.stonybrook.edu/~bishop/classes/math533.S21/Notes/chap8notes.pdf`, 113 pp., text layer). These are lecture notes restating Folland's chapter, not Folland. Used only as a secondary restatement.
- **Durrett, *Probability: Theory and Examples*, 5th ed.** Author-hosted free PDF `https://services.math.duke.edu/~rtd/PTE/PTE5_011119.pdf` (text layer), searched for inversion statements on $\mathbb R^d$.
- **Bibliographic data:** Crossref API (Odlyzko, Teschl), Wiley product page (Folland), Open Library API (Folland).

---

# Part A. Three Fourier facts on $\mathbb R^n$

## A.1 What I could and could not read

| Source | Opened? | Has all three on $\mathbb R^n$? |
|---|---|---|
| Folland, *Real Analysis*, 2nd ed., Ch. 8 | **No** (lending-only) | not verified |
| Stein–Weiss 1971, Ch. I | **No** (lending-only) | not verified |
| Bhattacharya–Rao | **No** (lending-only) | not verified |
| Teschl, GSM 157, §7.1 | **Yes**, page images | yes, but inversion for $L^1$ only as a remark (see below) |
| Bishop's Folland-notes | yes (secondary) | yes, as restatements |
| Durrett, 5th ed. | yes | inversion on $\mathbb R^d$ only in the rectangle form (Thm 3.10.4); density form only on $\mathbb R$ (Thm 3.3.14) |

## A.2 Table: what the sources say

Convention in each source is in the last column. $\hat f$ denotes the source's own transform.

| Fact | Book | Number | Page | Verbatim statement | Convention | Confidence |
|---|---|---|---|---|---|---|
| 1. Riemann–Lebesgue | Teschl | **Lemma 7.7** | p. 191 (PDF 203) | "Lemma 7.7 (Riemann-Lebesgue). The Fourier transform as defined by (7.3) is a bounded injective map from $L^1(\mathbb R^n)$ into $C_\infty(\mathbb R^n)$ satisfying $\|\hat f\|_\infty \le (2\pi)^{-n/2}\|f\|_1$." (7.13). Here, p. 190: "let $C_\infty(\mathbb R^n)$ denote the Banach space of all continuous functions $f:\mathbb R^n\to\mathbb C$ which vanish at $\infty$ equipped with the sup norm". Stated for $\mathbb R^n$, $f\in L^1(\mathbb R^n)$ with no further hypothesis. | (7.3), p. 187: $\mathcal F(f)(p)\equiv\hat f(p)=\dfrac{1}{(2\pi)^{n/2}}\displaystyle\int_{\mathbb R^n} e^{-ipx}f(x)\,d^nx$. Sign $-$, no $2\pi$ in the exponent, $(2\pi)^{-n/2}$ in front (unitary). (7.3) is introduced for $f\in\mathcal S(\mathbb R^n)$, then extended to $L^1$ by Lemma 7.7 and Lemma 7.6. | **high** |
| 2. Inversion | Teschl | **Theorem 7.4** (Schwartz class) and a **remark** after Lemma 7.7 | pp. 189 and 191 (PDF 201, 203) | Theorem 7.4, p. 189: "The Fourier transform $\mathcal F:\mathcal S(\mathbb R^n)\to\mathcal S(\mathbb R^n)$ is a bijection. Its inverse is given by $\mathcal F^{-1}(g)(x)\equiv\check g(x)=\dfrac{1}{(2\pi)^{n/2}}\displaystyle\int_{\mathbb R^n}e^{ipx}g(p)\,d^np.$ (7.9) We have $\mathcal F^2(f)(x)=f(-x)$ and thus $\mathcal F^4=\mathbb I$." Remark, p. 191: "Note that $\mathcal F:L^1(\mathbb R^n)\to C_\infty(\mathbb R^n)$ is not onto (cf. Problem 7.6). Moreover, $\mathcal F^{-1}\mathcal F f=f$ whenever $f,\mathcal Ff\in L^1(\mathbb R^n)$ since this is all that was used in the proof of Theorem 7.4." | as above | **high** for what the text says. **Weak as a citation** for the paper's fact 2 (see A.3). |
| 3. Plancherel | Teschl | **Theorem 7.5** with **Lemma 7.6** and (7.10) | p. 190 (PDF 202) | Theorem 7.5 (Plancherel), p. 190: "The Fourier transform $\mathcal F$ extends to a unitary operator $\mathcal F:L^2(\mathbb R^n)\to L^2(\mathbb R^n)$. Its spectrum is given by $\sigma(\mathcal F)=\{z\in\mathbb C\mid z^4=1\}=\{1,-1,\mathrm i,-\mathrm i\}$." (7.11). Lemma 7.6, p. 190: "Let $f\in L^1(\mathbb R^n)\cap L^2(\mathbb R^n)$; then (7.3) continues to hold, where $\mathcal F$ now denotes the extension of the Fourier transform from $\mathcal S(\mathbb R^n)$ to $L^2(\mathbb R^n)$." Plancherel's identity (7.10), for $f\in\mathcal S$: $\int|\hat f(p)|^2d^np=\int|f(x)|^2d^nx$. The norm identity for $f\in L^1\cap L^2$ is the combination "unitary" (Thm 7.5) + "(7.3) still gives the transform" (Lemma 7.6); the book does not print it as one displayed line. | as above; constant in the norm identity is $1$ | **high** (combination is mine, two steps) |
| 1. Riemann–Lebesgue | Folland | stated by the desk as 8.22 | not opened | not opened. Bishop's notes (secondary) print, under "Theorem. 8.22: Suppose $f,g\in L^1(\mathbb R^n)$", item "f. (The Riemann-Lebesgue Lemma) $\mathcal F(L^1)\subset C_0$." | Bishop defines (secondary): "$\mathcal Ff(\xi)=\hat f(\xi)=\int_{\mathbb R^n} f(x)\exp(-2\pi i\,\xi\cdot x)\,dx$". Sign $-$, $2\pi$ in the exponent, no prefactor | **medium** (restatement) for the number "8.22" and the part "(f)"; Folland's own page: not verified |
| 2. Inversion | Folland | desk: 8.26 | not opened | Bishop's notes, unnumbered "The Fourier Inversion Theorem": "If $f\in L^1$ and $\hat f\in L^1$ then $f$ agrees almost everywhere with a continuous function $f_0$ and $(\hat f)^\vee=(f^\wedge)^\vee=f_0$." Next numbered items in the notes are "Cor 8.27" and "Cor 8.28", the preceding one is "Lemma 8.25", so the theorem sits in the gap at 8.26. That is an inference from a gap, not a printed number. | as above | **medium-low** for "8.26"; statement form medium |
| 3. Plancherel | Folland | desk: 8.29 | not opened | Bishop's notes, unnumbered "The Plancherel Theorem: If $f\in L^1\cap L^2$ then $\hat f\in L^2$ and $\mathcal F$ restricted to $L^1\cap L^2$ extends to a unitary isomorphism on $L^2$." It comes right after "Cor 8.28", so the number 8.29 is again a gap inference. | as above (so $\|\hat f\|_2=\|f\|_2$, constant $1$) | **medium-low** for "8.29" |
| Bonus: measure form, $\mathbb R^d$ | Durrett, 5th ed. | **Theorem 3.10.4** | p. 199 | "Inversion formula. If $A=[a_1,b_1]\times\cdots\times[a_d,b_d]$ with $\mu(\partial A)=0$ then $\mu(A)=\lim_{T\to\infty}(2\pi)^{-d}\int_{[-T,T]^d}\prod_{j=1}^d\psi_j(t_j)\varphi(t)\,dt$, where $\psi_j(s)=(\exp(-isa_j)-\exp(-isb_j))/is$." (the text layer shows "$\mu(A)=0$"; the set meant is the boundary — the symbol was lost in the text layer and I did not check it on an image). This is the rectangle form, not the density form. | prob.: $\varphi(t)=\int e^{it\cdot x}\mu(dx)$ | **high** that 3.10.4 is the rectangle form and is **not** the integrable-ch.f. density statement |
| Bonus: density form, $\mathbb R^1$ only | Durrett, 5th ed. | **Theorem 3.3.14** | p. 130 | "If $\int|\varphi(t)|\,dt<\infty$ then $\mu$ has bounded continuous density $f(y)=\frac1{2\pi}\int e^{-ity}\varphi(t)\,dt$." Stated for $\mu$ on $\mathbb R$ only. | prob. | **high**, but $\mathbb R^1$ only |
| Bonus: Bhattacharya–Rao, Thm 4.1 / 4.2 | | | | **not opened** (lending-only). The desk's memory (Theorem 4.1 density form, 4.2 Plancherel) is **not verified**. | | not verified |

## A.3 Observations on what the sources actually give

1. **Teschl covers fact 1 and fact 3 cleanly, fact 2 only thinly.** The only statement about $L^1$ inversion is the remark on p. 191. It does not say "almost everywhere", does not say the result is continuous, and its justification ("this is all that was used in the proof of Theorem 7.4") is loose. The last step of that proof (p. 189) is $\lim_{\varepsilon\to0}\int\phi_1(z)f(x+\sqrt\varepsilon z)\,d^nz=f(x)$, which is a pointwise limit for Schwartz $f$; for general $f\in L^1$ it holds in $L^1$ and almost everywhere along subsequences, not at every $x$. This is my reading of the book, not a statement in it. So I would not use Teschl as the only citation for fact 2. Folland's version (as restated by Bishop: a.e. equality with a continuous $f_0$, proved through Gaussian regularization) is exactly the paper's fact 2, once its number is checked.
2. **Folland's convention differs from Teschl's** ($e^{-2\pi i\xi\cdot x}$, no prefactor, versus $(2\pi)^{-n/2}e^{-ipx}$). The restatements below are derived for both.
3. **Teschl's hypotheses are on $\mathbb R^n$ throughout**, not only $\mathbb R^1$; the theorem and lemma numbers above all refer to $L^p(\mathbb R^n)$.

## A.4 The three facts in the probabilist's convention

Let $g\in L^1(\mathbb R^d)$ and $\varphi(z)=\int_{\mathbb R^d}e^{iz\cdot x}g(x)\,dx$. (For a density $g$, $\varphi$ is its characteristic function.)

**From Teschl's convention.** With $\hat g_T(p)=(2\pi)^{-d/2}\int e^{-ip\cdot x}g(x)\,dx$,
$$\varphi(z)=(2\pi)^{d/2}\,\hat g_T(-z).$$

1. **Riemann–Lebesgue.** $\hat g_T\in C_\infty(\mathbb R^d)$ (Lemma 7.7) and $z\mapsto\hat g_T(-z)$ is $\hat g_T$ composed with a reflection, so $\varphi$ is continuous and $\varphi(z)\to0$ as $|z|\to\infty$.
2. **Inversion.** If $g\in L^1$ and $\varphi\in L^1$ (equivalently $\hat g_T\in L^1$), then $g(x)=(2\pi)^{-d/2}\int e^{ip\cdot x}\hat g_T(p)\,dp$ for a.e. $x$. Insert $\hat g_T(p)=(2\pi)^{-d/2}\varphi(-p)$ and substitute $z=-p$:
$$g(x)=(2\pi)^{-d}\int_{\mathbb R^d}e^{-iz\cdot x}\varphi(z)\,dz\quad\text{for almost every }x.$$
The right side is a bounded continuous function (it is the Fourier transform of an $L^1$ function; Lemma 7.7).
3. **Plancherel.** For $g\in L^1\cap L^2$, $\|\hat g_T\|_2=\|g\|_2$ (Thm 7.5 and Lemma 7.6). Since $|\varphi(z)|^2=(2\pi)^d|\hat g_T(-z)|^2$,
$$\int|\varphi|^2\,dz=(2\pi)^d\int g^2\,dx\qquad(g\text{ real}\ \Rightarrow\ |g|^2=g^2).$$

**From Folland's convention** (as in Bishop's restatement, so medium): $\hat g_F(\xi)=\int g(x)e^{-2\pi i\xi\cdot x}dx$, hence $\varphi(z)=\hat g_F(-z/2\pi)$.

1. $\varphi(z)\to0$ because $\hat g_F\in C_0$.
2. Inversion $g(x)=\int e^{2\pi i\xi\cdot x}\hat g_F(\xi)\,d\xi$ a.e.; put $\xi=-z/2\pi$, so $d\xi=(2\pi)^{-d}dz$ and $e^{2\pi i\xi\cdot x}=e^{-iz\cdot x}$, giving the same formula $g(x)=(2\pi)^{-d}\int e^{-iz\cdot x}\varphi(z)\,dz$.
3. $\|\hat g_F\|_2=\|g\|_2$; $\int|\varphi(z)|^2dz=\int|\hat g_F(-z/2\pi)|^2dz=(2\pi)^d\int|\hat g_F|^2d\xi=(2\pi)^d\int g^2\,dx$.

Both conventions give the same three statements:

(1) $\varphi(z)\to0$ as $|z|\to\infty$; (2) if $g,\varphi\in L^1$, then $g(x)=(2\pi)^{-d}\int e^{-iz\cdot x}\varphi(z)\,dz$ a.e.; (3) $\int|\varphi|^2dz=(2\pi)^d\int g^2dx$ for $g\in L^1\cap L^2$.

These are checked algebra (two independent derivations agree), not source quotations. Their link to the sources is only as good as the source rows above.

## A.5 Recommendation

- **For the paper, cite Folland** (Real Analysis, 2nd ed., Ch. 8), because the three facts are separate numbered results there, stated for $L^1(\mathbb R^n)$, and Bishop's restatement shows fact 2 in exactly the form the proof needs (a.e. equality, continuous representative). The numbers 8.22 (part f), 8.26, 8.29 are **not verified by me**: 8.22(f) is medium (printed in a restatement), 8.26 and 8.29 are gap inferences. **Someone with a library copy must look at these three numbers and pages before the paper prints them.** That check takes a few minutes.
- **Verified fallback now: Teschl**, Lemma 7.7 (fact 1) and Theorem 7.5 with Lemma 7.6 (fact 3), both read in the source. For fact 2 Teschl has only the remark on p. 191, which I would not rely on; either use Folland 8.26 after the check, or prove fact 2 in a few lines in the appendix.
- The measure form of inversion on $\mathbb R^k$ (bonus): not found in a source I could open. Durrett has the $\mathbb R^d$ rectangle form (Thm 3.10.4, p. 199) and the density form on $\mathbb R^1$ (Thm 3.3.14, p. 130). The density form on $\mathbb R^k$ follows from fact 2 above applied to the density, but the existence of the density is the point of the measure form, so Bhattacharya–Rao Thm 4.1 still needs a library check.

### BibTeX (style of `Durrett2019`, `Feller1971`)

ISBN 978-0-471-31716-6 is on the Wiley product page (title "Real Analysis: Modern Techniques and Their Applications, 2nd Edition", author Gerald B. Folland, April 1999, hardcover). Open Library lists ISBN-10 0471317160 for the same title, Wiley, 1999. No DOI appears on the Wiley page and none was found in Crossref.

```bibtex
@book{Folland1999,
  author    = {Folland, Gerald B.},
  title     = {Real Analysis: Modern Techniques and Their Applications},
  edition   = {2},
  publisher = {Wiley},
  year      = {1999},
  isbn      = {978-0-471-31716-6}
}
```

Fallback entry (Crossref, DOI `10.1090/gsm/157`: title, publisher American Mathematical Society, series Graduate Studies in Mathematics, issued 2014-11-05, ISBNs include 9781470417048; the volume number 157 is from the AMS page and the author's page, not from the Crossref record):

```bibtex
@book{Teschl2014,
  author    = {Teschl, Gerald},
  title     = {Mathematical Methods in Quantum Mechanics: With Applications to {S}chr{\"o}dinger Operators},
  edition   = {2},
  series    = {Graduate Studies in Mathematics},
  volume    = {157},
  publisher = {American Mathematical Society},
  year      = {2014},
  isbn      = {978-1-4704-1704-8},
  doi       = {10.1090/gsm/157}
}
```

---

# Part B. Odlyzko (1988), original paper

Source: author's copy (see Method). Title, author, abstract and the page numbers below are those of that copy. **Confidence: high** for the text of the author's copy; **not verified** for the printed journal pages and for whether the printed version labels the theorem.

## B.1 The theorem, verbatim (from the page images)

Page "1" of the copy (PDF p. 2), Section 1 "Introduction", after the sentence "We will prove this conjecture here." (the Kalai–Linial conjecture), the display is:

> **Theorem.** If $\mathbf v_1,\dots,\mathbf v_p$ are chosen at random from $\{\pm1\}^n$, then the probability $P$ that the linear subspace spanned by $\mathbf v_1,\dots,\mathbf v_p$ over the reals contain a $\pm1$ vector different from the $\pm\mathbf v_j$ equals
> $$P=P_3+O\!\left(\left(\tfrac{7}{10}\right)^{n}\right)\quad\text{as } n\to\infty,\tag{1.1}$$
> where
> $$P_3=4\binom{p}{3}\left(\tfrac34\right)^{n}+O\!\left(\left(\tfrac{7}{10}\right)^{n}\right)\quad\text{as } n\to\infty\tag{1.2}$$
> is the probability that some subset of 3 of the $\mathbf v_j$ has a linear combination in $\{\pm1\}^n$ that differs from the $\pm\mathbf v_j$, and where the above estimates are uniform for
> $$p\le n-10\,n\,(\log n)^{-1}.\tag{1.3}$$

- The theorem is **unnumbered** in this copy: it is headed "Theorem." and later called "our Theorem" and "The Theorem". Only equations (1.1)–(1.3) are labelled. Proposition 2.2 (the bound $P_m\le(0.69)^n$ for $5\le m\le p\le n-10n(\log n)^{-1}$, "for $n$ sufficiently large"), Prop. 2.3 and Prop. 2.4 are the numbered pieces. The proof closes with "The Theorem easily follows from all the estimates that have been obtained."
- **Typography of the copy:** in (1.2) and in the abstract, the "$p$" in the binomial coefficient is printed as an italic capital "P" (and $p^4$ in (2.13), (2.19) as "$P^4$"). From the context (subsets of 3 of the $p$ vectors; Prop. 2.3 "for $3\le p\le n$") it is $p$. This is a conversion artifact of this copy; the abstract also contains "????" where symbols were lost.
- Page of the theorem: manuscript pages 1–2 of 13 (it is displayed across the page break between "1" and "-2-"). Journal page: **not verified** (the paper starts on p. 124, so p. 124 or p. 125 is the likely place).
- **Roles:** $p$ is the **number of vectors**, $n$ the **length** ("chosen at random from $\{\pm1\}^n$ (the $\pm1$ vectors of length $n$)"). $\log$ has no base specified anywhere in the copy.
- **Standing assumptions, as far as the copy states them.** (a) Asymptotics in $n\to\infty$; the $O$-terms and the "$n$ sufficiently large" thresholds (the latter appear in Prop. 2.2, (2.10), (2.11)) are uniform in $p$ over the range (1.3): the abstract says "uniformly for $p\le n-10n/(\log n)$" and the theorem says "the above estimates are uniform for". The copy does not spell out that the implied constants and the threshold $n_0$ are independent of $p$, but that is what "uniform" means here. (b) "Chosen at random" is not defined; the proof uses independent uniform vectors with repetition allowed (e.g., "if $\mathbf v,\mathbf w\in\{\pm1\}^n$ then the only way to have $\alpha\mathbf v+\beta\mathbf w\in\{\pm1\}^n$ for $\alpha\beta\ne0$ is if $\mathbf v=\pm\mathbf w$, an event that has probability $2^{1-n}$", (2.12)). (c) The text also remarks that the reals can be replaced by any field of characteristic zero. (d) The paper says the error $O((7/10)^n)$ can be improved with additional effort, and that the range (1.3) "seems hard to improve (except for the value of the constant 10)".

## B.2 Comparison with `c2g_rem.tex`, paragraph "(L2)", step (2)

Text of ours (lines 72–74): "By Odlyzko's theorem \citep{Odlyzko1988}, for $n$ i.i.d. uniform sign vectors of length $p$ with $n\le p-10p/\log p$, the probability that their span contains a sign vector other than $\pm$ the $n$ vectors is $4\binom n3(3/4)^p+O((7/10)^p)$; with $p\ge2n$ the condition holds for large $n$ and the probability tends to $0$."

Dictionary: Odlyzko's (number of vectors, length) $=(p_O,n_O)$ is our $(n,p)$.

| Item | Odlyzko (author's copy) | Ours | Same? |
|---|---|---|---|
| Event | span over $\mathbb R$ contains a $\pm1$ vector different from the $\pm\mathbf v_j$ | span contains a sign vector other than $\pm$ the $n$ vectors | yes |
| Vectors | $p_O$ vectors, length $n_O$, "chosen at random" (independent uniform, repetition allowed, per the proof) | $n$ i.i.d. uniform sign vectors of length $p$ | yes after relabelling $(p_O,n_O)=(n,p)$ |
| Range | $p_O\le n_O-10n_O(\log n_O)^{-1}$ | $n\le p-10p/\log p$ | yes after relabelling |
| Main term | $4\binom{p_O}{3}(3/4)^{n_O}$ | $4\binom n3(3/4)^p$ | yes after relabelling |
| Error term | $O((7/10)^{n_O})$, in both (1.1) and (1.2) | $O((7/10)^p)$ | yes after relabelling |
| Combination | the theorem gives $P=P_3+O(\cdot)$ and $P_3=4\binom{p_O}3(3/4)^{n_O}+O(\cdot)$ as **two** displays; the sum of two $O((7/10)^{n_O})$ terms is $O((7/10)^{n_O})$ | one display | yes: a one-line corollary of (1.1)+(1.2) |
| Uniformity | stated: estimates uniform for $p_O$ in the range | not mentioned in (L2)(2), but not needed there beyond "for large $n$" (see below) | see below |
| Base of $\log$ | not specified | not specified in (L2); read as natural log | see below |
| Extra term | the printed theorem has no $p^4(5/8)^n$ term. The term $O(p^4(5/8)^n)$ is in **Proposition 2.3**, (2.13), for $3\le p\le n$; it is smaller than $(7/10)^n$ because $p^4\le n^4$ and $5/8<7/10$ | not carried | the earlier desk note (CITATIONS.md §3) attributed the $p^4(5/8)^n$ term to the theorem as restated by Irmatov (his $P_3$); in Odlyzko's own theorem the term is already absorbed in the $O((7/10)^n)$ of (1.2). No consequence for us. |

**Conclusion: our statement follows from his theorem exactly**, after relabelling $(p_O,n_O)\to(n,p)$ and adding (1.1) and (1.2). No difference in the event, the range, the main term or the error term. Confidence: **high** for the author's copy.

Points to note:

1. **Uniformity and the step "$p\ge2n$ gives the condition for large $n$."** Our $n$ (his $p_O$) varies with the sample, and our $p$ (his $n_O$) $\ge 2n\to\infty$. The theorem's uniformity in $p_O$ over the range is what lets us apply it to a sequence of pairs $(n,p)$ with $n_O=p\to\infty$. Check of the range: $n\le p/2\le p-10p/\log p$ iff $\log p\ge20$, which holds for large $p$, hence for large $n$ (as $p\ge2n$). This holds in every base; only the size of "large" changes. Check of the limit: $4\binom n3(3/4)^p\le\frac23p^3(3/4)^p\to0$ and $(7/10)^p\to0$ as $p\ge2n\to\infty$. Both $O$-terms and the main term go to 0. High.
2. **Base of the logarithm.** The copy never says. For the range itself, a larger base shrinks the allowed $p_O$-range; with natural log (ours) it is $n_O-p_O\ge10n_O/\ln n_O$. In the proof of Prop. 2.2 the length of the margin is set by "$n-p-q=\lfloor 7n\log2/\log n\rfloor$" (p. 9 of the copy), and $\log2/\log n=1/\log_2n$ is **base independent**, about $4.85\,n/\ln n$; so with natural log the range (1.3) leaves room for this choice. This reading of the proof is mine (the proof of the theorem itself is only "easily follows"), so I call the base question settled only for our use, not for Odlyzko's intention: for us the base never matters (point 1). **Suggested wording in the paper:** "(with $\log$ the natural logarithm; any other base only changes how large $n$ must be)".
3. **The statement in the author's copy and in the printed paper may differ in layout or numbering.** The copy is a 1998 conversion with lost symbols (e.g. "????" in the abstract). The mathematics in (1.1)–(1.3) is unambiguous in it. Not verified against the printed JCTA text.
4. **Do not cite "Theorem 1.1".** That is Irmatov's numbering (arXiv 2405.05082), not Odlyzko's.

## B.3 Citation text to use

Recommended: **Odlyzko (1988, main theorem, (1.1)–(1.3))**, in LaTeX `\citet[main theorem, (1.1)--(1.3)]{Odlyzko1988}`. In plain words: "the theorem of Section 1 of Odlyzko (1988), displays (1.1)–(1.3)". The theorem is unnumbered in the copy I read; if a reader or journal needs a page, it is on the first page of the article. If the printed version turns out to carry a label (such as "Theorem 1"), replace "main theorem" by that label. Until someone compares with the printed version: **not verified**.

Bibliographic data (`Odlyzko1988` in `refs.bib`) were verified last night against Crossref (CITATIONS.md §3) and re-confirmed today: Crossref gives title "On subspaces spanned by random selections of ±1 vectors", author "A.M. Odlyzko", volume 47, issue 1, pages 124–133, DOI 10.1016/0097-3165(88)90046-5; Odlyzko's own list gives "J. Combinatorial Theory A, 47 (1988), pp. 124-133". The copy itself says "AT&T Bell Laboratories, Murray Hill, NJ 07974". Confidence: high.

---

# Summary of confidence

| Item | Confidence |
|---|---|
| Odlyzko theorem text, range, main term, error term (author's copy) | **high** |
| Our (L2)(2) follows from Odlyzko's theorem exactly (relabelled; add (1.1)+(1.2)) | **high** |
| Odlyzko's theorem is unnumbered; printed journal page and printed label | **not verified** |
| Log base in Odlyzko | not specified in the copy; irrelevant for our use |
| Teschl Lemma 7.7, Theorem 7.5, Lemma 7.6, convention (7.3), pages | **high** |
| Teschl for $L^1$ inversion | statement only as a remark (p. 191), weak |
| Folland 8.22 (R–L, part f), 8.26 (inversion), 8.29 (Plancherel) | **medium** / medium-low (restatement; numbers 8.26 and 8.29 are inferred from gaps); Folland itself **not opened** |
| Stein–Weiss, Rudin FA, Lieb–Loss, Grafakos | not opened |
| Bhattacharya–Rao Thm 4.1 / 4.2 | **not verified** |
| Durrett Thm 3.10.4 (rectangle form, $\mathbb R^d$), Thm 3.3.14 (density, $\mathbb R^1$) | **high** |
| Probabilist's restatements (A.4) | derived and checked by hand in two conventions |
| BibTeX Folland (ISBN on Wiley page) and Teschl (Crossref DOI/ISBN) | high for the fields given |

---

## Orchestrator addendum (2026-12-09): $L^1\cap L^2$ 2-D inversion via Teschl (2014)

Directly verified in `schroe2.pdf` pp. 187–191 (AMS GSM 157, 2nd ed., 2014): in Step 2(2e) of the (FJ) proof, for
$n\ge6$ the random vector $(T_n,V_n)=n^{-1/2}\{(\xi_1+\xi_2+\xi_3)+\sum_{i=4}^n\xi_i\}$ already possesses a bounded
density $p_n\le nM_3$ by (2a) (convolution of $g_3\le M_3$ with the law of $\sum_{i=4}^n\xi_i$, scaled by $n^{-1/2}$).
Therefore $p_n\in L^1(\mathbb R^2)\cap L^2(\mathbb R^2)$, and its $L^2$-Fourier transform $\hat p_n=\mathcal Fp_n$ is
given by eq. (7.3) (**Lemma 7.6**, p. 190): $\hat p_n(z)=(2\pi)^{-1}\phi_n(-z)$. Since $\int|\phi_n|\le I_{\rm FJ}<\infty$
and $|\phi_n|\le1$, we also have $\hat p_n\in L^1(\mathbb R^2)\cap L^2(\mathbb R^2)$.

By **Theorem 7.4** (p. 189), $\mathcal F^2 h(x)=h(-x)$ on $\mathcal S(\mathbb R^2)$; by **Theorem 7.5** (p. 190),
$\mathcal F$ extends to a unitary operator on $L^2(\mathbb R^2)$, so $\mathcal F^2 h(x)=h(-x)$ extends by density of
$\mathcal S(\mathbb R^2)$ to all $h\in L^2(\mathbb R^2)$, giving $p_n(x)=(\mathcal F\hat p_n)(-x)$ a.e. Applying
**Lemma 7.6** to $\hat p_n\in L^1\cap L^2(\mathbb R^2)$ then gives
$$p_n(x)=(2\pi)^{-1}\!\int_{\mathbb R^2}e^{\mathrm iz\cdot x}\hat p_n(z)\,dz=(2\pi)^{-2}\!\int_{\mathbb R^2}e^{-\mathrm iw\cdot x}\phi_n(w)\,dw\quad\text{for a.e. }x\in\mathbb R^2.$$
The right-hand side is continuous and equals $p_n\ge0$ a.e., hence is a density of $(T_n,V_n)$ bounded everywhere by
$\bar p:=I_{\rm FJ}/(2\pi)^2$.

This avoids Teschl's unnumbered $L^1$-inversion remark on p. 191 entirely, and avoids citing unverified Folland theorem
numbers: all four citations used in the prepared P2-E edit (`c2g_p2b.tex`, Step 2) are numbered results read directly
in `Teschl2014` (eq. (7.3), Theorems 7.4–7.5, Lemma 7.6, Lemma 7.7). If HQ prefers Folland after a library check of
8.22(f), 8.26 and 8.29, swapping `Teschl2014` to `Folland1999` is a local edit.

### Edition pin for `Teschl2014` (mechanical pre-check, 2026-12-09, 09:10 CST)

Checked directly on Teschl's official book page (`https://www.mat.univie.ac.at/~gerald/ftp/book-schroe/`), both
posted PDFs (`schroe.pdf` = 1st ed. and `schroe2.pdf` = 2nd ed.), and `errata2.pdf` (updated 2026-09-08):
- **Why 7.6 vs 7.7 differs across editions:** in the **1st edition** (2009, AMS GSM 99, `schroe.pdf`), there is no
  $L^1\cap L^2$ lemma between Plancherel (Theorem 7.5) and Riemann–Lebesgue, so Riemann–Lebesgue is **Lemma 7.6**.
  In the **2nd edition** (2014, AMS GSM 157, `schroe2.pdf`), Lemma 7.6 ($L^1\cap L^2$ integral representation, p. 190)
  was added, making Riemann–Lebesgue **Lemma 7.7** (p. 191).
- **Match of `schroe2.pdf` to the published 2nd ed. (2014, AMS GSM 157):**
  - Title & copyright pages of `schroe2.pdf`: *Mathematical Methods in Quantum Mechanics: With Applications to
    Schrödinger Operators*, **Second Edition**, Graduate Studies in Mathematics, **Volume 157**, American Mathematical
    Society, Providence, RI, `© 2009, 2014`, ISBN `978-1-4704-1704-8` (DOI `10.1090/gsm/157` confirmed via Crossref;
    not printed in the PDF).
  - Pagination: `xiv + 356` pages (370 PDF pages; last numbered page is `356`), matching the AMS catalog listing
    (`Paging: 356 pp; hardcover`).
  - `schroe2.pdf` has PDF metadata `CreationDate: 2018-03-13`, but sampled errata entries from `errata2.pdf` (pp. 12
    and 195, checked in `CHECK_CT_P2E_M1.md`) remain uncorrected in the posted file, confirming it carries the printed
    text. Moreover, the official 2nd-edition errata sheet (`errata2.pdf`, updated 2026-09-08) has **zero entries** on
    pages 183–194 (it jumps directly from Page 182 to Page 195). Hence Section 7.1 (pp. 187–192) and all cited numbers
    (eq. (7.3), Theorem 7.4, Theorem 7.5, Lemma 7.6, Lemma 7.7) match the published 2nd edition (2014, AMS GSM 157)
    identically.
- Independently verified and PASSED by the Claude Third Fable check (`CHECK_CT_P2E_M1.md`, 2026-12-09).
