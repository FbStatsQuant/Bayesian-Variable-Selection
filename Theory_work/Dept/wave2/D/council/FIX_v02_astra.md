# Thm D v0.2 — Astra's interface cross-check

Target: PROOF.md v0.1, LF-normalised sha256 prefix `e53abe71913037f6`. Each of Fable's six OLD strings occurs exactly once. The ranges below are inclusive. Amendments to R1–R5 refer to FIX_v02_fable.md.

**R1 — AGREE.** OLD spans PROOF.md:220–222. [DIST]:31 defines $\mathcal D_n$. [LS] §0:37–39 gives the locked failure convention. [DIST]:150–152 distinguishes that convention from the larger exceptional set used by the proofs. R1 explicitly defines the larger event for this proof. Reading the mass as 1 on additional data sets can only enlarge the theorem event.

**R2 — AGREE.** OLD spans PROOF.md:229–230. DIST12.md:51 gives the four factors of $G_t$. Lines 61–63 give the good event and its probability accounting. The definition of $\mathrm{Bad}_t$ is in PROOF.md:266–267. Claim (c3) keeps the union with design failure intact for use at the particular $t$ of Step 4.

**R3 — AMEND.** OLD spans PROOF.md:236–240. The replacement's source lines check out. DIST12.md:28–29,40,52–55 give the transfer, intercept and conditional posterior bounds. Lines 56–61 bound the mass for the instance constants. On the stated intersection, retained and raw support coincide. Increasing $C,C'$ only shrinks the union of the two bad sets. The master $n_{0\star},M_{0\star}$ cover the instance thresholds, including the transfer threshold of DIST12.md:51. All instances have $c=1/2$, so (c2) follows with the same exponent. For (c3), the three costs outside $G_t^c\cup\mathcal E_{\rm des}^c$ sum to at most $3e^{-t/2}$ by DIST12.md:21,62–63.

Correct the two R3 locator strings:

OLD

~~~
(l.237–240)
~~~

NEW

~~~
(l.236–240)
~~~

OLD

~~~
OLD (starts mid-line 237, after "Remark 3). "):
~~~

NEW

~~~
OLD (starts mid-line 236, after "Remark 3). "):
~~~

To define $\mathcal H_t$ everywhere in the event identity, use its source definition on $G_t\setminus\mathcal N$ and extend it explicitly elsewhere. The conditional bound only uses $G_t\cap\mathcal H_t^c$.

OLD

~~~
On $\mathcal N$, where the posterior is not defined, read
  $\mathcal H_t$ as failing. $\mathcal N$ is null by (b), so no probability changes.
~~~

NEW

~~~
Take $\mathcal H_t$ to fail on $G_t^c\cup\mathcal N$.
  Its value on $G_t^c$ drops out of $G_t\cap\mathcal H_t^c$, and $P^*(\mathcal N)=0$ by (b).
~~~

**R4 — AGREE.** OLD spans PROOF.md:285–286. At the $n,M,t$ of Steps 0–2, L-DES(i) gives $p_{\rm ret}=p\ge2$. L-DES(iv) gives (E), (C) in unit-noise units by A2 and A6. L-DES(v)(W) gives (ND) by A5 through $q_n$ and $t\le M\log n$. These are all four factors in DIST12.md:51. Thus $\mathcal E_{\rm des}(q_n)\subseteq G_t$ and $G_t^c\cup\mathcal E_{\rm des}(q_n)^c=\mathcal E_{\rm des}(q_n)^c$. L-DES.md:61–65,67–70,76–85 and PROOF.md:277–283 support the inclusion and the single $5n^Ae^{-c_2 n/L^4}$ charge. Lemma D-3.1(b) disposes of $\mathcal N$.

**R5 — AMEND.** OLD(a) spans PROOF.md:268–269. OLD(b) spans 269–270. The exponent and inclusion are correct. The last sentence about using the actual posterior needs the non-constant-response condition in [DIST]:150–152. State the distinction as a difference in how the mass is evaluated. The two event indicators can agree on particular data sets.

OLD

~~~
On $\{2\le p_{\rm ret}<p\}$ this is not the event of (1.1), which
uses the posterior itself there. So Step 5 works with the good event of the proof of (1.1), not with its statement.
~~~

NEW

~~~
On $\{2\le p_{\rm ret}<p\}\setminus\mathcal N$, §5 reads the mass as 1, while (1.1)
uses the actual posterior mass ([DIST]:31,150–152). Step 5 therefore uses the good event of DIST12.md:61.
~~~

## Interface edits for PROOF.md v0.1

**§1, DIST-1 row (line 39).** The LF-normalised proof sha is `111c31af7990b881`. W3-DIST/DEPS.tsv:2 includes §D.4 in the checked span.

OLD

~~~
| **W3-DIST:DIST-1@1.0.3**, display (1.1) | the core, cited | [DIST]:74–80 (quoted in §2.1) | `lemmas/DIST12.md` §D.0–D.5 @ `111c31af7990b881` | `claims.tsv:484` PROVED-CHECKED, council R2 (Astra 9.3, Opus 9.2); DEPS row TC/DIST-1 OK (Sol `L6_sol_DIST12.md`, `D1_sol_diff.md`, `D5_sol_diff.md`, `D6_sol_diff.md`: VERIFIED at this sha) |
~~~

NEW

~~~
| **W3-DIST:DIST-1@1.0.3**, display (1.1) | display (1.1) and the good event of its proof | [DIST]:74–80 (quoted in §2.1) and `DIST12.md:50–63` (§D.4, used in §5(c) and §6 Step 5) | `lemmas/DIST12.md` §D.0–D.5 @ `111c31af7990b881` | `claims.tsv:484` PROVED-CHECKED, council R2 (Astra 9.3, Opus 9.2); DEPS row TC/DIST-1 OK (Sol `L6_sol_DIST12.md`, `D1_sol_diff.md`, `D5_sol_diff.md`, `D6_sol_diff.md`: VERIFIED at this sha) |
~~~

**§10, T-10 row (line 370).** Record the larger exceptional set and the step that pays for it.

OLD

~~~
| T-10 | ✓ $p$ raw, $p_{\rm ret}=p$ on $\mathcal E_1$; domain $p_{\rm ret}\ge2$, $y$ non-constant; failures counted | §5 |
~~~

NEW

~~~
| T-10 | ✓ $p$ raw, $p_{\rm ret}=p$ on $\mathcal E_1$; domain $p_{\rm ret}\ge2$, $y$ non-constant; $\{p_{\rm ret}<p\}$ charged once to design failure, constant $y$ null | §5 D-3.1(a)–(c), §6 Step 5 |
~~~

**§2.2.** R-b and R-c already provide the maxima and monotonicity used in (c2). R3 supplies the pointwise argument at the actual raw sparsity.
