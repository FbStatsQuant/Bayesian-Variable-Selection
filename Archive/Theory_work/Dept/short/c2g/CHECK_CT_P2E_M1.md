# CHECK_CT_P2E_M1: independent non-author check of P2-E, conservative M1 and the Odlyzko wording

Checker: Claude Third Fable (non-author), effort high, no subagents. Date: 2026-12-09.
Object: the uncommitted working tree on `dept/theory-c2g-short` at `b35b8971` (`git diff HEAD`), units
`tex/c2g_p2b.tex`, `tex/c2g_s2.tex`, `tex/c2g_s3.tex`, `tex/c2g_rem.tex`, and `CITATIONS_P2E.md`.
This file is the only file written. Nothing was committed or pushed.

## Verdicts

| Item | Verdict |
|---|---|
| **P2-E** (Fourier citations, `c2g_p2b.tex` Step 2) | **PASS** |
| HQ point 1, edition pin | **PASS** |
| HQ point 2, normalisation | **PASS** |
| HQ point 3, a.e. versus pointwise | **PASS** |
| **Conservative M1** (display (2.2), `c2g_s2.tex` §2.4 and `c2g_s3.tex` Lemma 3.2) | **PASS** |
| HQ condition 1, one display with the floor $g$ as a parameter | **PASS** |
| HQ condition 2, no sequence or threshold changed | **PASS** |
| HQ condition 3, both powers ($\lambda$, $\lambda_n$) and $\lambda_2$ kept | **PASS** |
| HQ condition 4, $\mathfrak q_n$ not redefined | **PASS** |
| HQ condition 5, Lean untouched | **PASS** |
| **Odlyzko wording** (`c2g_rem.tex`, (L2) step (2)) | **PASS** |

**Blocking issues: none.**

One commit condition that is not mathematical: `Teschl2014` is not yet in `Manuscript/jrssb_draft/refs.bib`
(remark R1). The citation is undefined until that entry is added.

## What I did

- Read the four diffs and the full text of `c2g_s0`, `c2g_s2`, `c2g_s3`, `c2g_p2b`, the (WF)/(DG) block of `c2g_s1`
  (l.78–89), and `CITATIONS_P2E.md`.
- Re-derived every changed step by hand (below).
- Teschl: read the cached `teschl.pdf` (2nd ed.), `teschl_1ed.pdf` and `teschl_errata2.pdf` myself: `pdfinfo`,
  full text extraction, and page images of PDF pages 199, 202, 203 (printed 187, 190, 191). Queried Crossref for
  DOI `10.1090/gsm/157`.
- Odlyzko: fetched the author's copy again (the old URL now redirects to
  `https://www-users.cse.umn.edu/~odlyzko/doc/arch/random.vectors.pdf`) and read the theorem on page images.
- Compiled the seven units twice with `build.sh new`, output sent to my scratch folder (not the repo): 23 pages,
  0 TeX errors; every `A4:` reference resolves, including `A4:eq2.2`; the only undefined references are labels of
  the rest of the paper, as expected in a stand-alone build. Citations are not resolved by this build (no BibTeX pass).

---

## 1. P2-E (`c2g_p2b.tex` l.38–70)

### 1.1 Step by step

- **Preamble (l.38–40).** $(\mathcal Fh)(z)=(2\pi)^{-1}\int_{\mathbb R^2}e^{-\mathrm iz\cdot x}h(x)\,dx$ is Teschl's (7.3)
  at $n=2$ (prefactor $(2\pi)^{-n/2}$, sign $-$, no $2\pi$ in the exponent; read on the image of p. 187). With
  $\psi(z)=\int e^{\mathrm iz\cdot x}h$, $(\mathcal Fh)(z)=(2\pi)^{-1}\psi(-z)$. Correct.
- **(2a) (l.41–45).** Unchanged except that the density is named $g_3$. Re-checked:
  $r\,dx\,dr=d\mathsf s\,d\mathsf q/(2\sqrt3)$, so $\Pr\{(\mathsf s,\mathsf q)\in E\}\le M_f^3\cdot2\pi\lvert E\rvert/(2\sqrt3)=M_3\lvert E\rvert$,
  $M_3=\pi M_f^3/\sqrt3$. Same constant.
- **(2b) (l.46–48).** $0\le g_3\le M_3$, $\int g_3=1$ give $g_3\in L^1\cap L^2$ and $\int g_3^2\le M_3$. The
  characteristic function of $\xi_1+\xi_2+\xi_3$ is $\phi^3$, so $(\mathcal Fg_3)(z)=(2\pi)^{-1}\phi(-z)^3$. Theorem 7.5
  (unitary on $L^2$) with Lemma 7.6 (on $L^1\cap L^2$ the $L^2$ transform is the integral (7.3)) gives
  $\int\lvert \mathcal Fg_3\rvert^2=\int g_3^2$, and $\int\lvert \mathcal Fg_3\rvert^2=(2\pi)^{-2}\int\lvert \phi(-z)\rvert^6dz=(2\pi)^{-2}I_6$.
  So $I_6=(2\pi)^2\int g_3^2\le(2\pi)^2M_3$: the same bound as before.
- **(2c) (l.49–52).** Lemma 7.7 maps $L^1(\mathbb R^2)$ into $C_\infty(\mathbb R^2)$; $\phi(z)^3=2\pi(\mathcal Fg_3)(-z)\to0$,
  so $\lvert \phi(z)\rvert=\lvert \phi(z)^3\rvert^{1/3}\to0$. The strict step ($\lvert \phi(z)\rvert=1$, $z\ne0$, forces $z_1U+z_2U^2$ into
  a countable set, whose preimage under a non-constant polynomial of degree at most 2 is countable) and the
  compact-annulus conclusion are word for word the old text. $\rho_\delta<1$ follows as before.
- **(2d) (l.53–57).** Unchanged; the definition $c_\xi:=c_U+c_U^2+1$ moved here from (2c), same value, and it is
  not used before this line in the new text. $\delta_0$ unchanged.
- **(2e), integral bound (l.58–63).** Unchanged: $\int e^{-\lambda_-\lVert z\rVert^2/4}dz=4\pi/\lambda_-$, substitution
  $w=z/\sqrt n$ with $dz=n\,dw$, $I_{\rm FJ}=4\pi/\lambda_-+I_6\sup_{n\ge6}n\rho^{n-6}$.
- **(2e), inversion (l.64–70).** Checked under HQ points 2 and 3 below.

**Named constants.** $M_3$, $I_6$ (same integral, same bound), $c_\xi$, $\delta_0$, $I_{\rm FJ}$,
$\bar p=I_{\rm FJ}/(2\pi)^2$, $C_p^{\rm FJ}=\sqrt2\,I_{\rm FJ}/(4\pi^2)$: identical to `HEAD`, compared in the diff.
The strict $\lvert\phi\rvert<1$ step is preserved verbatim. Steps 1, 3, 4, 5 are untouched.

### 1.2 HQ point 1, edition pin: PASS

Evidence I read myself:

- **The cached `teschl.pdf` is the 2nd edition.** Title page: "SECOND EDITION", "Graduate Studies in Mathematics,
  Volume 157", American Mathematical Society. CIP page: "Second edition", "(Graduate Studies in Mathematics ;
  volume 157)", ISBN 978-1-4704-1704-8, LCCN 2014019123, "© 2009, 2014". 370 PDF pages; last numbered page 356
  (the index), so xiv + 356.
- **Crossref, DOI `10.1090/gsm/157`:** monograph, American Mathematical Society, container "Graduate Studies in
  Mathematics", author Gerald Teschl, published in print 2014-11-05, print ISBNs include 9781470417048;
  `doi.org` resolves to `https://www.ams.org/gsm/157`.
- **Cited numbers, 2nd edition (page images):** eq. (7.3) on p. 187; Theorem 7.4 on p. 189 (bijection of
  $\mathcal S$, inverse (7.9), "$\mathcal F^2(f)(x)=f(-x)$"; this one read in the text layer); Theorem 7.5
  (Plancherel) and Lemma 7.6 ($L^1\cap L^2$) on p. 190; Lemma 7.7 (Riemann–Lebesgue) on p. 191. The book's own
  cross-references and index agree ("see Lemma 7.7 below"; index "Riemann-Lebesgue, 191").
- **Why 7.6 versus 7.7.** In `teschl_1ed.pdf` (GSM 99, ISBN 978-0-8218-4660-5, © 2009, "Version: February 12, 2009")
  §7.1 runs Lemma 7.1, 7.2, 7.3, Theorem 7.4, Theorem 7.5 (unnamed), **Lemma 7.6 (Riemann-Lebesgue)** (p. 165),
  Lemma 7.7 (convolution). The 2nd edition inserts a new **Lemma 7.6** ($L^1\cap L^2$) after Theorem 7.5, so
  Riemann–Lebesgue becomes **Lemma 7.7** and the convolution lemma 7.8. The tex cites the 2nd-edition numbers.
- **Errata.** `teschl_errata2.pdf` (2nd edition, "Updated as of September 8, 2026") lists pages
  …, 176, 177f, 179, 180, 181, 182, 195, 200, …: **no entry for pp. 183–194**, so none in §7.1 (pp. 187–192).
- **Is the posted PDF the printed text?** `teschl.pdf` was compiled 2018-03-13. I sampled two errata entries:
  p. 12 (the PDF still has "x is a limit point of Y if and only if dist(x, Y) = 0") and p. 195 (the PDF still has
  $H^r\subset H^{r+1}$, the direction the erratum corrects). So the posted file carries the printed, uncorrected
  text at those places, with the printed pagination. Together with the empty errata range, §7.1 as read equals the
  published 2014 text.
- **BibTeX `Teschl2014`** (`CITATIONS_P2E.md` l.106–116): edition 2, series, volume 157, publisher, year 2014, ISBN,
  DOI all agree with the CIP page and Crossref. Accurate.

Limit of this check: no physical copy was compared. The pin rests on the CIP page, Crossref, the errata sheet and
the two sampled errata.

### 1.3 HQ point 2, normalisation: PASS

- $(\mathcal Fh)(z)=(2\pi)^{-1}\psi(-z)$ (one factor $(2\pi)^{-1}$, reflection).
- **Plancherel (2b):** $\lvert \mathcal Fg_3(z)\rvert^2=(2\pi)^{-2}\lvert \phi(-z)\rvert^6$; Lebesgue measure is reflection invariant;
  unitary constant $1$. Hence $(2\pi)^{-2}I_6=\int g_3^2$ exactly, and $I_6\le(2\pi)^2M_3$.
- **Inversion (2e):** $\hat p_n(z)=(2\pi)^{-1}\phi_n(-z)$. $\mathcal F^2h(x)=h(-x)$ gives
  $p_n(x)=(\mathcal F\hat p_n)(-x)$. By (7.3) at the point $-x$:
  $$(\mathcal F\hat p_n)(-x)=(2\pi)^{-1}\!\int e^{\mathrm iz\cdot x}\,(2\pi)^{-1}\phi_n(-z)\,dz
  =(2\pi)^{-2}\!\int e^{-\mathrm iw\cdot x}\phi_n(w)\,dw\qquad(w=-z).$$
  Factor $(2\pi)^{-1}\cdot(2\pi)^{-1}=(2\pi)^{-2}$ and sign $e^{-\mathrm iw\cdot x}$: both exact; this is the usual
  inversion formula for a density on $\mathbb R^2$.

### 1.4 HQ point 3, a.e. versus pointwise: PASS

1. $p_n\le nM_3$: $\sum_{i\le n}\xi_i=(\xi_1+\xi_2+\xi_3)+\sum_{i=4}^n\xi_i$ has the density $g_3*\mathrm{law}(\sum_{i\ge4}\xi_i)\le M_3$,
   and scaling by $n^{-1/2}$ in $\mathbb R^2$ multiplies the bound by $n$. So $p_n\in L^1\cap L^\infty\subseteq L^1\cap L^2$.
2. $\hat p_n$ is the $L^2$ transform of $p_n$ and equals $(2\pi)^{-1}\phi_n(-\cdot)$ (Lemma 7.6). It is in $L^1$
   ($\int\lvert \phi_n\rvert\le I_{\rm FJ}$) and in $L^2$ ($\lvert \phi_n\rvert\le1$, or unitarity).
3. $\mathcal F^2=\mathsf R$ (reflection) on $\mathcal S(\mathbb R^2)$ (Theorem 7.4). $\mathcal F^2$ and $\mathsf R$ are bounded
   on $L^2(\mathbb R^2)$ (Theorem 7.5; $\mathsf R$ is an isometry) and agree on the dense subspace $\mathcal S$, so they
   agree on $L^2$. Hence $p_n(x)=(\mathcal F\hat p_n)(-x)$ a.e.
4. Lemma 7.6 applied to $\hat p_n\in L^1\cap L^2$: $\mathcal F\hat p_n$ is a.e. the integral (7.3). So
   $p_n=\mathsf q_n$ a.e., $\mathsf q_n(x):=(2\pi)^{-2}\int e^{-\mathrm iw\cdot x}\phi_n(w)\,dw$.
5. $\mathsf q_n$ is continuous (dominated convergence, $\phi_n\in L^1$) and $\lvert \mathsf q_n(x)\rvert\le(2\pi)^{-2}\int\lvert \phi_n\rvert\le\bar p$
   at **every** $x$.
6. Real and nonnegative everywhere: $\{x:\mathsf q_n(x)\notin[0,\infty)\}$ is open (continuity) and null (as
   $\mathsf q_n=p_n\ge0$ a.e.), hence empty. (Realness also follows from $\overline{\phi_n(w)}=\phi_n(-w)$.)
7. $\mathsf q_n=p_n$ a.e. gives $\Pr\{(T_n,V_n)\in E\}=\int_E\mathsf q_n$: $\mathsf q_n$ is a version of the density with
   $0\le\mathsf q_n\le\bar p$ everywhere. Step 1 then applies with supremum at most $\bar p$: the bijection
   $(T_n,V_n)\mapsto(t,v)$ has Jacobian $\sqrt{n/(2(n-1))}\ge1/\sqrt2$, so $(t,v)$ has a density at most
   $\sqrt2\,\bar p=C_p^{\rm FJ}$. No gap. (For the use in (K) an a.e. bound would already suffice.)

The route does not use Teschl's unnumbered remark on p. 191.

---

## 2. Conservative M1

### 2.1 Display (2.2) (`c2g_s2.tex` l.128–135)

Claim: for $J\subseteq[p]\setminus S_0$, $1\le\lvert J\rvert=j\le\min(\bar m,p-s_0)$ ("as in (S)"), if (DG) holds, $b>0$, and
$s_0=0$ or $\lambda_{\min}(G_{S_0})\ge g>0$, then
$$\mathrm{BF}_J\le\frac{w(s_0+j)}{w(s_0)}[c_D(n+1)]^{-j/2}\exp\Big\{\frac\nu{2b+Q_{S_J}}\cdot\frac n{n+1}\Big[\chi^2_J+\frac{\lVert y_c\rVert^2}{(n+1)g}\Big]\Big\}.$$

Check:

- §0.2: $\ell(S)=w(\lvert S\rvert)D_S^{-1/2}(2b+Q_S)^{-\nu}$ and $Q_{S_0}-Q_{S_J}=t_{S_J}-t_{S_0}$, so
  $\mathrm{BF}_J=\frac{w(s_0+j)}{w(s_0)}(D_{S_0}/D_{S_J})^{1/2}\big(1+\frac{t_{S_J}-t_{S_0}}{2b+Q_{S_J}}\big)^\nu$. The denominator is
  positive: $b>0$ and $Q_{S_J}\ge0$ ((D1): $M_S\preceq\frac n{n+1}P_S\preceq I$).
- (DG) for the disjoint pair $(S_0,J)$ with $\lvert S_0\cup J\rvert\le q$ (§0.3, as $j\le\bar m$): determinant factor at most
  $[c_D(n+1)]^{-j/2}$. For $s_0=0$ this is (DG) at $S=\emptyset$, $D_\emptyset=1$.
- $t_{S_J}\ge t_{S_0}$ ((D1), monotone), so the argument of $\log(1+x)\le x$ is nonnegative.
- (D10) with $S=S_J\supseteq S_0$ and floor $g$: $t_{S_J}-t_{S_0}\le\frac n{n+1}[\chi^2_J+\frac{\lVert y_c\rVert^2}{(n+1)g}]$, with
  $\chi^2_J=\lVert(P_{S_0\cup J}-P_{S_0})e\rVert^2$ as defined in (E5$'$); no last term if $s_0=0$.

The display is correct. Its proof text is the old proof of Lemma 3.2, moved.

Hypotheses asked about:

- **(DG):** a hypothesis of the display; $c_D=g_0/(1+g_0)$ stays tied to $g_0$ through (DG) in both uses (as before).
  The parameter $g$ enters only through (D10).
- **$b>0$:** a hypothesis; it is the non-constant-response half of the §0.2 domain ($b=b_0s_y^2$).
- **Floor:** "$s_0=0$ or $\lambda_{\min}(G_{S_0})\ge g>0$" is exactly the hypothesis of (D10).
- **(D1), (D10):** deterministic, used as stated.
- **Index range of $J$:** "as in (S)" in §2.4; Lemma 3.2 has $1\le\lvert J\rvert=j\le\bar\jmath=\min(\bar m,p-s_0)$,
  $J\subseteq[p]\setminus S_0$ (§3.1). Same range.
- **$p_{\rm ret}=p$:** not listed in the display's hypotheses. It is implicit, since $\ell$, $D_S$, $Q_S$, (DG) are defined
  only on the §0.2 domain, and both instantiations supply it: (E0) contains "$p_{\rm ret}=p\ge2$", and (S1) contains (E0).
  No error; see remark R4 for an optional wording.

### 2.2 Instantiation at $g=g_0$ (`c2g_s2.tex` l.137–140, §2.4 Step 1, on $\mathcal E_t$)

- Hypotheses: (WF) at $T=S_0$ when $s_0\ge1$ ($s_0\le q$ by (a)); $s_0=0$ allowed (no last term); (DG) by (E0);
  $b>0$ by (E2$'$).
- $\frac\nu{2b+Q_{S_J}}\le\frac\nu{Q_{S_J}}\le\frac{1+\varepsilon_3}2$ by (E3$'$) ($S_J\supseteq S_0$, $\lvert S_J\rvert\le q$, $t$ in (2.1)).
- $\frac n{n+1}\chi^2_J\le\chi^2_J$; $\frac n{n+1}\frac{\lVert y_c\rVert^2}{(n+1)g_0}\le\frac{nN}{(n+1)^2}\cdot\frac{2(M_E+1)}{g_0}\le\rho_w$ by (E2$'$).
- With (E5$'$) the exponent is at most $\frac{1+\varepsilon_3}2\{(1+5\delta_n)\lVert\mathsf W_J\rVert^2+\omega_n+\rho_w\}$: the final
  display of Step 1, which is unchanged character for character.

Difference from the old text: the old Step 1 bounded the ratio by $(Q_{S_0}/Q_{S_J})^\nu$ and then by the exponential;
the new one bounds by $\exp\{\nu x\}$ with $2b+Q_{S_J}$ and then drops $2b$. The end display and all constants are the
same. This is the HQ-approved merge.

### 2.3 Instantiation at $g=N\varphi_0^2$ (`c2g_s3.tex` l.134–138, Lemma 3.2, on $\mathcal G_n$)

- Hypotheses: (F$_\lambda$) at $J=\emptyset$ gives $\lambda_{\min}(G_{S_0})\ge N\varphi_0^2>0$ ($s_0\ge1$ in §3); (DG) by
  (S1); $b>0$ by (S3).
- $\frac1{(n+1)g}=\eta_n$; $2b+Q_{S_J}\ge N(1-\tilde\delta_n)\ge N/2$ by (S3) and $n_{\rm II}$.
- $\frac{\nu n}{(n+1)N}=\frac{(n/2+0.01)n}{n^2-1}=\frac12\big(1+\frac{0.02n+1}{n^2-1}\big)$, so the $\chi^2_J$ term is at most
  $\frac{\upsilon_n}2\chi^2_J$; the last term is at most $\rho_n$ by (3.1) (denominator $\ge N/2$).
- Exponent at most $\frac{\upsilon_n}2\chi^2_J+\rho_n$: the same intermediate bound as before. The (S4) lines after it
  are unchanged and give $a_j\,e^{\lVert\mathsf W_J\rVert^2/2}$ with the indicator equal to $1$.

### 2.4 HQ's five conditions

1. **One display, floor as parameter: PASS.** One new display `A4:eq2.2`, tag (2.2), unique in the repo's tex
   sources; $g$ appears as a free parameter; used at `c2g_s2.tex:137` and `c2g_s3.tex:134`.
2. **No sequence or threshold changed: PASS.** The diffs touch only `c2g_s2.tex` l.128–139 and the proof body of
   Lemma 3.2. §2.1, §2.2 ($n_{\rm I}$, (a)–(f)), §3.1 (sequences, $n_{\rm II}$) have no changed line.
3. **Both powers and $\lambda_2$ kept: PASS.** $\lambda$, $\lambda_2$ (§2.4 Step 2) and $\lambda_n$ (Lemma 3.3) are untouched.
4. **$\mathfrak q_n$ not redefined: PASS.** Its definition (`c2g_s3.tex` l.42–43) is untouched.
5. **Lean untouched: PASS.** `git diff HEAD -- Lean/` is empty and `git status --short -- Lean` is empty.

---

## 3. Odlyzko wording (`c2g_rem.tex` l.72–75): PASS

- Against `CITATIONS_P2E.md` Part B: the theorem is unnumbered ("Theorem.", displays (1.1)–(1.3)), so
  `\citep[main theorem, (1.1)--(1.3)]{Odlyzko1988}` is the right pointer and "Theorem 1.1" is rightly avoided.
- With $(p_O,n_O)=(n,p)$: (1.1)+(1.2) give $4\binom n3(3/4)^p+O((7/10)^p)$ as $p\to\infty$, and (1.3) says the
  estimates are uniform over the number of vectors in the range, that is, **uniformly in our $n$** for
  $n\le p-10p/\log p$. The added words are correct, and they are needed: $n$ varies with $p$ in the next clause.
- "with $p\ge2n$ the condition holds for large $n$": $n\le p/2\le p-10p/\log p$ once $\log p\ge20$. The probability
  tends to $0$: $4\binom n3(3/4)^p\le\frac23p^3(3/4)^p\to0$ and the $O$-constant does not depend on $n$.
- My own read of the author's copy (pages 1–2 as images) agrees with Part B: title, unnumbered "Theorem.",
  (1.1), (1.2), "the above estimates are uniform for" (1.3). In my render the Symbol glyphs are missing, so the
  "$\le$" and "$-$" of (1.3) are read from the context (the text says the limitation "seems hard to improve (except
  for the value of the constant 10)" and treats $p=n$ as outside it); Part B read them at higher resolution.
  The printed JCTA label and page remain unverified, as Part B says.

---

## Non-blocking remarks

- **R1 (commit condition, bibliography).** `Teschl2014` is in neither `Manuscript/jrssb_draft/refs.bib` nor
  `Docs/Writing/shared/refs.bib`. Add the entry of `CITATIONS_P2E.md` l.106–116 with the commit or at integration
  (`cpb_front.md` already lists it as an outside edit). The stale comment at `Manuscript/jrssb_draft/refs.bib` l.858
  ("Odlyzko's title is NOT in any source") can go: the title matches the author's copy and Crossref.
- **R2 (wording, `c2g_p2b.tex:67`).** The clause "$\mathcal F^2h(x)=h(-x)$ extends to $L^2(\mathbb R^2)$" sits inside the
  optional argument of `\citep`, so it reads as a statement of the book. Teschl states it for $\mathcal S$ only
  (Theorem 7.4); the extension is our one-line density step. Optional fix, same content:
  `Since $\mathcal F^2h(x)=h(-x)$ on $\mathcal S(\R^2)$ and $\mathcal F$ is unitary on $L^2(\R^2)$ \citep[Theorems~7.4--7.5]{Teschl2014}, the identity extends to $L^2(\R^2)$ by density; with \citet[Lemma~7.6]{Teschl2014} for $\hat p_n$,`
  followed by the present formula.
- **R3 (record, `CITATIONS_P2E.md`).** l.229: the DOI is not printed anywhere in `schroe2.pdf` (the string
  `10.1090` does not occur in the file); it comes from Crossref. l.232: "recompiled … incorporating errata" is not
  supported: the errata entries I sampled (pp. 12, 195) are not applied in the posted PDF. The conclusion of that
  paragraph is unaffected (and is slightly stronger: the posted file is the printed text).
- **R4 (optional, `c2g_s2.tex:129`).** To make (2.2) self-contained, "If \Ar{DG} holds, $b>0$, …" could read
  "For data as in $\S$\ref{A4:s0.2}, if \Ar{DG} holds, …" ($p_{\rm ret}=p$ is otherwise implicit; see §2.1 above).
- **R5 (notation, cosmetic).** In `c2g_p2b.tex`, $h$ is the centred function of the (FG-0)/(FG-H) proofs (l.10, l.23)
  and a generic function in l.39–40 and l.67; $p_n$ is a density while $p$ is the number of candidates. No
  ambiguity in context.
