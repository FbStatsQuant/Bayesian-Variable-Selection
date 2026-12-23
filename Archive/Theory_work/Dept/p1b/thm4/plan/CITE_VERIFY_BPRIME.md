# Phase 1B, Pod 4 B′ (Theorem 4): citation for Slutsky's lemma in R^d (replacing `A6_thm4.tex` Part 5(d) Step 5, l.677–686)

Verifier: Sonnet 5.5 (citation verifier, not a prover). Date 2026-12-09. Method and format follow `plan/CITE_VERIFY_P1B.md`. Nothing in `Lean/`, A6 or the bib was edited. I read the sources myself (text extraction, then I looked at the page images for every page quoted below, so the symbols in the quotes are as printed). Source files were downloaded to a scratch directory outside the repo.

---

## 0. What the paper needs (read from A6 l.677–686, `LEAN_CORRESPONDENCE_B.md` row 48 and F2)

Step 5 has $V_N\in\mathbb R^{p+1}$ with $\E e^{ia\cdot V_N}\to e^{-c^2a^\top\Sigma a/2}$ for every $a$ (so $V_N\Rightarrow V\sim\mathcal N_{p+1}(0,c^2\Sigma)$ by Lévy, Durrett Thm 3.10.5), and $z_T\to c>0$ in probability, $0<z_T\le1$ (A6 l.403). The target is
$$\tilde V_N=\Big(\tfrac{V_{N,0}}c,\tfrac{V_{N,1}}{z_T},\dots,\tfrac{V_{N,p}}{z_T}\Big)\Rightarrow \mathcal N_{p+1}(0,\Sigma).$$

**Point to know before citing.** $\tilde V_N$ is **not** a single scalar times $V_N$: the 0th coordinate is divided by the constant $c$, the others by the random $z_T$. So the bare statement "$c_NX_N\Rightarrow cX$ with one scalar $c_N$" does not literally apply to $\tilde V_N$. Two clean ways to apply the vector Slutsky lemma:

* **(R1) two applications of Slutsky (i)/(ii) with limit 0.** $\tilde V_N=\tfrac1cV_N+\varepsilon_N\,PV_N$, with $\varepsilon_N:=1/z_T-1/c\to0$ in probability, $P=\mathrm{diag}(0,1,\dots,1)$. Check: coordinate 0 is $V_{N,0}/c$; coordinate $k\ge1$ is $V_{N,k}(1/c+1/z_T-1/c)=V_{N,k}/z_T$. By continuous mapping $PV_N\Rightarrow PV$ and $\tfrac1cV_N\Rightarrow V/c$. By Slutsky (ii) with $c=0$: $\varepsilon_NPV_N\Rightarrow0$. By Slutsky (i) with the constant vector $0$: $\tfrac1cV_N+\varepsilon_NPV_N\Rightarrow V/c\sim\mathcal N_{p+1}(0,\Sigma)$.
* **(R2) joint convergence + continuous mapping (what the Lean does).** $(V_N,1/z_T)\Rightarrow(V,1/c)$, then the continuous map $g(v,s)=(v_0/c,\,sv_1,\dots,sv_p)$.

Both are covered by van der Vaart (below). The scalar-$c_N$ phrasing in the task is the special case $g(x,y)=yx$, Lemma 2.8(ii).

---

## C1. van der Vaart (1998), *Asymptotic Statistics*: Lemma 2.8 (Slutsky), p. 11

**Source.** A. W. van der Vaart, *Asymptotic Statistics*, Cambridge Series in Statistical and Probabilistic Mathematics, Cambridge University Press, 1998 (paperback 2000), DOI 10.1017/CBO9780511802256. **Not in `refs.bib`** (grep for `vaart`: only the three Castillo / Gao papers; `Asymptotic Statistics` appears nowhere in `Manuscript/jrssb_draft`).

**Version read.** The publisher's free preview of the Cambridge e-book of this title (ISBN 9781107266308), https://api.pageplace.de/preview/DT0400.9781107266308_A23760354/preview-9781107266308_A23760354.pdf: front matter plus Chapter 2 (48 pages), with the printed page numbers in the running heads. I looked at the page images for printed pp. 7, 10, 11. The preview is a later printing (the copyright page is cut), so I cannot say that the pagination is identical in the first 1998 printing; I would expect so for the same typeset book, but I did not check. The lemma number (2.8) agrees with the number the task gave. I also read the author's earlier lecture-notes version (`dictaat.pdf`, Lemma 1.12) as a cross-check: same statement.

**Setting (p. 5, §2.1).** "A random vector in $\mathbb R^k$ is a vector $X=(X_1,\dots,X_k)$ of real random variables." "A sequence of random vectors $X_n$ is said to converge in distribution to a random vector $X$ if $P(X_n\le x)\to P(X\le x)$ for every $x$ at which the limit distribution function $x\mapsto P(X\le x)$ is continuous." Portmanteau, Lemma 2.2 (p. 6), (ii): "$Ef(X_n)\to Ef(X)$ for all bounded, continuous functions $f$." (This is the same notion as A6's definition, l.~690: $\E F(Y_N)\to\E F(Y)$ for bounded continuous $F$.)

**Quote, Lemma 2.8 (p. 11).** "**2.8 Lemma (Slutsky).** *Let $X_n$, $X$ and $Y_n$ be random vectors or variables. If $X_n\rightsquigarrow X$ and $Y_n\rightsquigarrow c$ for a constant $c$, then (i) $X_n+Y_n\rightsquigarrow X+c$; (ii) $Y_nX_n\rightsquigarrow cX$; (iii) $Y_n^{-1}X_n\rightsquigarrow c^{-1}X$ provided $c\ne0$.*" Then: "In (i) the 'constant' $c$ must be a vector of the same dimension as $X$, and in (ii) it is probably initially understood to be a scalar. However, (ii) is also true if every $Y_n$ and $c$ are matrices (which can be identified with vectors, for instance by aligning rows, to give a meaning to the convergence $Y_n\rightsquigarrow c$), simply because matrix multiplication $(x,y)\mapsto yx$ is a continuous operation."
($\rightsquigarrow$ is the book's symbol for convergence in distribution.)

**Quote, the principle behind it (p. 11, just above Lemma 2.8).** "Assertion (v) of the lemma has some useful consequences. If $X_n\rightsquigarrow X$ and $Y_n\rightsquigarrow c$, then $(X_n,Y_n)\rightsquigarrow(X,c)$. Consequently, by the continuous mapping theorem, $g(X_n,Y_n)\rightsquigarrow g(X,c)$ for every map $g$ that is continuous at every point in the set $\mathbb R^k\times\{c\}$ in which the vector $(X,c)$ takes its values."

**Supporting statements.**
* **Theorem 2.7 (p. 10)**, "Let $X_n$, $X$ and $Y_n$ be random vectors. Then … (iii) $X_n\rightsquigarrow c$ for a constant $c$ if and only if $X_n\xrightarrow{P}c$; … (v) if $X_n\rightsquigarrow X$ and $Y_n\xrightarrow{P}c$ for a constant $c$, then $(X_n,Y_n)\rightsquigarrow(X,c)$." So the hypothesis "$Y_n\rightsquigarrow c$" in Lemma 2.8 is the same as "$Y_n\to c$ in probability", which is what A6 has for $z_T$ (Step 1).
* **Theorem 2.3 (Continuous mapping), p. 7:** "Let $g:\mathbb R^k\mapsto\mathbb R^m$ be continuous at every point of a set $C$ such that $P(X\in C)=1$. (i) If $X_n\rightsquigarrow X$, then $g(X_n)\rightsquigarrow g(X)$; …"

**Hypotheses against our use.**
1. *Vector case.* "random vectors or variables", $X_n,X$ in $\mathbb R^k$. Match ($k=p+1$).
2. *Scalar random normaliser converging in probability to a constant.* In (ii) $Y_n$ is a scalar sequence ("probably initially understood to be a scalar"); $Y_n\rightsquigarrow c$ with $c$ constant is equivalent to $Y_n\to c$ in probability (Thm 2.7(iii)). $X_n$ and $Y_n$ live on one probability space, as in A6 (all objects are functions of the same SMC run). Match. Part (iii) gives directly "$Y_n^{-1}X_n\rightsquigarrow c^{-1}X$, $c\ne0$", i.e. $V_N/z_T\Rightarrow V/c$ with $Y_N=z_T\to c>0$.
3. *The mixed normaliser (coordinate 0 by $c$, the rest by $z_T$).* Not literally (ii). Covered by route (R1) (Lemma 2.8(ii) with $c=0$, then (i) with $c=0$), or by (R2) via the quoted paragraph on p. 11 with $g(v,s)=(v_0/c,sv_1,\dots,sv_p)$, which is continuous on all of $\mathbb R^{p+1}\times\mathbb R$. Both need only statements that are printed as a theorem or lemma, no exercise.
4. *$z_T>0$ needed for $1/z_T$.* A6 has $0<z_T\le1$ (l.403), so $1/z_T$ is defined everywhere. In (R1) one uses only $\varepsilon_N=1/z_T-1/c\to0$ in probability, which follows from $z_T\to c>0$ by Theorem 2.3(ii) (continuous mapping for convergence in probability, p. 7).
5. *Limit.* $X$ need not be Gaussian; the lemma is distribution-free. The limit of $V_N$ itself is obtained from Lévy's theorem (Durrett Thm 3.10.5, already in the method list at A6 l.8–12).

**Verdict C1: VERIFIED** for the vector case and for a scalar random $Y_n\to c$ in probability, as a **Lemma with a number** (not an exercise). Page 11 (printed).

**LaTeX citation strings.**
* Main: `\citep[Lemma~2.8, p.~11]{VanDerVaart1998}`
* With the continuous-mapping/joint-convergence support: `\citep[Lemma~2.8 and Theorems~2.3 and~2.7, pp.~7, 10--11]{VanDerVaart1998}`
* Suggested wording: "…by Slutsky's lemma for random vectors \citep[Lemma~2.8, p.~11]{VanDerVaart1998} (applied with the constant limit $0$ and then with $c=0$ in part~(i))". If route (R2) is used: "…by joint convergence $(V_N,1/z_T)\Rightarrow(V,1/c)$ and the continuous mapping theorem \citep[Theorems~2.7(v) and~2.3(i), pp.~10 and~7]{VanDerVaart1998}".

**New bib entry needed: yes.** Exact text (style of the existing `@book{Durrett2019,…}`; the key follows the pattern `Vershynin2018`, `Durrett2019`; key `VanDerVaart1998` is unused):

```bibtex
@book{VanDerVaart1998,
  author    = {{van der Vaart}, A. W.},
  title     = {Asymptotic Statistics},
  series    = {Cambridge Series in Statistical and Probabilistic Mathematics},
  publisher = {Cambridge University Press},
  year      = {1998},
  doi       = {10.1017/CBO9780511802256}
}
```
(Author brace form as in `CastilloSchmidtHieberVanDerVaart2015`: `{van der Vaart}`. Cambridge Core dates the online edition 2000; 1998 is the first print and is the year the task gave. The `series` line is optional; drop it to match `Durrett2019`.)

---

## C2. Durrett 5e: **not a clean citation** (exercise, scalar only)

**Source.** Durrett, *Probability: Theory and Examples*, 5th ed., 2019 (`Durrett2019`, already in the bib), open copy https://services.math.duke.edu/~rtd/PTE/PTE5_011119.pdf ("Version 5 January 11, 2019", same file as in `CITE_VERIFY_P1B.md`). Printed page numbers; I looked at the image of p. 125.

**What is there (all of Section 3.2 and 3.10, searched for "converging together", "Slutsky", "continuous mapping").**
* **Exercise 3.2.13, p. 125** (an **exercise**, one-dimensional): "**3.2.13. Converging together lemma.** If $X_n\Rightarrow X$ and $Y_n\Rightarrow c$, where $c$ is a constant then $X_n+Y_n\Rightarrow X+c$. A useful consequence of this result is that if $X_n\Rightarrow X$ and $Z_n-X_n\Rightarrow0$ then $Z_n\Rightarrow X$."
* **Exercise 3.2.14, p. 125** (exercise, one-dimensional): "Suppose $X_n\Rightarrow X$, $Y_n\ge0$, and $Y_n\Rightarrow c$, where $c>0$ is a constant then $X_nY_n\Rightarrow cX$. This result is true without the assumptions $Y_n\ge0$ and $c>0$. We have imposed these only to make the proof less tedious."
* **Theorem 3.2.10 (Continuous mapping), p. 120**: "Let $g$ be a measurable function and $D_g=\{x:g$ is discontinuous at $x\}$. If $X_n\Rightarrow X$ and $P(X\in D_g)=0$ then $g(X_n)\Rightarrow g(X)$. If in addition $g$ is bounded then $Eg(X_n)\to Eg(X)$." It sits in §3.2 (real-valued random variables), and its proof uses an a.s. representation $Y_n\overset d=X_n$, $Y_n\to Y$ a.s.; Durrett says on p. 199 that this construction in $\mathbb R^d$ "is rather messy" and refers to Billingsley (1979). So it is not stated as an $\mathbb R^d$ theorem.
* **§3.10 (pp. 196–202), $\mathbb R^d$:** Theorem 3.10.1(vi) (p. 196, general metric space): "For all bounded functions $f$ with $P(X\in D_f)=0$, we have $Ef(X_n)\to Ef(X)$" — this is the continuous-mapping statement for random vectors, in the bounded-test-function form. Theorem 3.10.5 (Convergence theorem, p. 200) and Theorem 3.10.6 (Cramér–Wold device, p. 200): "A sufficient condition for $X_n\Rightarrow X$ is that $\theta\cdot X_n\Rightarrow\theta\cdot X$ for all $\theta\in\mathbb R^d$." **No vector converging-together or Slutsky statement, as theorem, lemma or exercise.** The words "Slutsky" and "continuous mapping" do not occur in §3.10.

**Assembling it from Durrett** (possible but not a one-line citation): for each $\theta$, $\theta\cdot\tilde V_N=\theta\cdot V_N/c+\varepsilon_N\,\theta\cdot PV_N$, apply Exercise 3.2.13 and 3.2.14 for real variables, then Theorem 3.10.6. That cites two exercises and a Cramér–Wold step. Not recommended.

**Verdict C2: NOT SUITABLE as the citation** (status: exercises, scalar case only; the $\mathbb R^d$ case is only reachable by Cramér–Wold from the exercises). Use it as support at most: `\citep[Theorem~3.10.6, p.~200; Exercises~3.2.13--3.2.14, p.~125]{Durrett2019}` for the reduction to real variables.

---

## C3. Billingsley (1999), *Convergence of Probability Measures*, 2nd ed.: Theorem 3.9, p. 37 (+ Thm 2.7, p. 21)

**Source.** P. Billingsley, *Convergence of Probability Measures*, 2nd ed., Wiley, 1999, DOI 10.1002/9780470316962. **Not in `refs.bib`.** Version read: an OCR'd scan of the book at https://www.ceremade.dauphine.fr/~bouchard/pdf/Billi.pdf (the second edition: title page and series list are the Wiley second edition; I looked at the page images of printed pp. 21, 27, 37; the PDF's own page counter is offset from the printed one by 9 pages, the cites below are printed numbers). Not the publisher's copy.

**Quotes.**
* **Theorem 3.9 (p. 37):** "Suppose that $T$ is separable. If $X_n'\Rightarrow X'$ and $X_n''\Rightarrow a''$, then $(X_n',X_n'')\Rightarrow(X',a'')$." ($T=S'\times S''$ is the product space; $\mathbb R^d\times\mathbb R$ is separable.)
* **Theorem 2.7, the mapping theorem (p. 21):** "If $P_n\Rightarrow P$ and $PD_h=0$, then $P_nh^{-1}\Rightarrow Ph^{-1}$." ($D_h$ = discontinuity set of $h$.)
* **Theorem 3.1 (p. 27):** "Suppose that $(X_n,Y_n)$ are random elements of $S\times S$. If $X_n\Rightarrow X$ and $\rho(X_n,Y_n)\Rightarrow0$, then $Y_n\Rightarrow X$." with Corollary (p. 28) for $X_n\equiv X$. (This is the "converging together" form. Billingsley's "$X_n\Rightarrow a$" for a constant is his "converges in probability", p. 27, display (3.6)–(3.7).)

**Match.** Theorem 3.9 gives route (R2): $(V_N,1/z_T)\Rightarrow(V,1/c)$ in $\mathbb R^{p+1}\times\mathbb R$, then Theorem 2.7 with $h=g$ continuous. Hypotheses: random elements of $\mathbb R^{p+1}$ and $\mathbb R$ (separable metric spaces), $1/z_T\Rightarrow 1/c$ a constant. All satisfied. Theorem 3.1 gives route (R1) in the "converging together" form: $\rho(\tilde V_N,V_N/c)=|\varepsilon_N||PV_N|\to0$ in probability, and $V_N/c\Rightarrow V/c$.

**Verdict C3: VERIFIED**, but it is a general metric-space book (heavier for a reader) and needs its own bib entry. Secondary choice.

**LaTeX string.** `\citep[Theorems~3.9 and~2.7, pp.~37 and~21]{Billingsley1999}`.
**New bib entry needed: yes.**
```bibtex
@book{Billingsley1999,
  author    = {Billingsley, Patrick},
  title     = {Convergence of Probability Measures},
  edition   = {2},
  publisher = {Wiley},
  year      = {1999},
  doi       = {10.1002/9780470316962}
}
```

---

## C4. Other sources in the bib

`refs.bib` has 84 entries; the books are DelMoral2004, Kolmogorov1933, Vershynin2018, Durrett2019, Feller1971, Teschl2014. I did not find or read a vector Slutsky / converging-together statement in any of them, and I did not search them beyond Durrett (Durrett is the only one with a probability-limit-theorem section of this type that I read). So: no other source in the bib, **not verified**; I offer none.

---

## Result

| Candidate | Location | Status of the statement | Vector? scalar random $Y_n\to c$ in prob.? | In bib | Verdict |
|---|---|---|---|---|---|
| **van der Vaart 1998** | Lemma 2.8 (Slutsky) p. 11; Thm 2.7(iii),(v) p. 10; Thm 2.3(i) p. 7 | Lemma, numbered | yes / yes (Thm 2.7(iii): $\rightsquigarrow c\iff\to_P c$) | **no** (entry above) | **VERIFIED** |
| Billingsley 1999 | Thm 3.9 p. 37; Thm 2.7 p. 21; Thm 3.1 p. 27 | Theorems | yes / yes (metric spaces) | no (entry above) | VERIFIED |
| Durrett 5e | Ex. 3.2.13–3.2.14 p. 125; Thm 3.2.10 p. 120; Thms 3.10.1(vi), 3.10.6 pp. 196, 200 | Exercises (1-d); CMT stated for r.v.s | **no** vector statement | yes | NOT SUITABLE |

## Recommendation

**Cite van der Vaart (1998), Lemma 2.8, p. 11**, with `\citep[Lemma~2.8, p.~11]{VanDerVaart1998}`, and add the `VanDerVaart1998` bib entry of C1. It is a numbered lemma, vector case stated, $Y_n$ a scalar sequence with $Y_n\rightsquigarrow c$ (the same as $\to c$ in probability), and the book states in the same paragraph the joint-convergence + continuous mapping form needed for the mixed normaliser of $\tilde V_N$. Write Step 5 as (R1) or (R2) of §0, not as a single scalar multiple of $V_N$. In the method list at A6 l.8–12, add "and from \citet{VanDerVaart1998} only Slutsky's lemma for random vectors (Lemma~2.8)". Unrelated but useful: `appendix/B_assumptions.tex` l.446 and l.454 use "Slutsky's lemma" without a citation; the same entry would serve there.

Caveats stated once: (a) page numbers for van der Vaart come from a later-printing e-book preview, for Billingsley from a scan, for Durrett from the author's open copy; (b) A6 was modified in the working tree when I started (`git status` shows `M A6_thm4.tex`), which I did not touch and did not diff.
