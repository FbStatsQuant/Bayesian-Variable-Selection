# Joint §A.1 cell: tools that both Theorem 1 and Theorem 2 would use

Decision owner: T1 orchestrator. Co-signer: T2 orchestrator. Coordinator: Theory manager. Opened 2026-12-08.

## 1. What "joint" means
In the paper as it stands, §A.3 (`A2_thm2.tex`, Theorem 2) cites nothing in §A.1: it carries its own copy of every tool
(`A2:slab` … `A2:design`, `A2:chisq`). So today no §A.1 item is on Theorem 2's path. An item is JOINT only under the
**one-copy decision**: §A.3 Parts A–B are deleted and §A.3 cites the §A.1 copies.

## 2. Agreed rule (T1 and T2 orchestrators, 2026-12-08)
1. One copy of each tool, located in §A.1; §A.3 cites it. This is removal of a duplicate.
2. **Condition (owner's same-proof rule, T2):** Theorem 2's Parts C–D must go through unchanged apart from the
   references. So each surviving tool must supply the clauses of §3 in a form that implies them **without touching
   Part C's constants**.
3. The same holds for Theorem 1 and for the later results (Cor 2G, Cor 3, Thm 3) that cite the §A.1 labels: lettering
   and labels are kept or redirected.
4. The surviving text is whichever copy is shorter and at least as clear.
5. A pair that cannot serve both proofs without changing an argument stays as two copies and is listed under owner
   options.
6. T2 supplies the pairwise comparison (`short/t2/audit/N1_cross.md`, `O3_partsAB.md`, and its third Fable's clause-by-
   clause comparison, to come) and reviews each rewritten joint tool before CP-B. T1 owns the edit.
7. **HOLD:** no joint tool is rewritten until T2's clause-by-clause comparison has arrived and T2 has co-signed.

## 3. What Theorem 2 / Corollary 1 consumes (from the T2 orchestrator, 2026-12-08; preliminary, not yet line-checked by T2)

| Thm 2 item (§A.3) | §A.1 counterpart | Consumed by Parts C–D |
|---|---|---|
| A.1 slab integral | `lem:B-score`(g), (h); `lem:B-aux-mix` | the integral identity for general $(a,\mathsf A,Y)$ (used at $a=n$ and at $a=n-1$ in contrast coordinates) **and** the minimum formula $Q=\min_\theta\{\lVert Y-\mathsf A\theta\rVert^2+\theta^\top(G+I)\theta/n\}$ |
| A.2 closed form | `lem:B-score`(a) | $\ell_0(S)=w(\lvert S\rvert)D_S^{-1/2}(2b_0+Q_S)^{-\nu}$, $\nu=a_0+n/2$ |
| A.3 invariance | `lem:B-score`(e); `lem:B-scale` | (i) shift and scale of the response; (ii) replacing the raw design by the standardised one |
| A.4 smoother and determinant | `lem:B-score`(b)–(d), (f); `lem:B-aux-det` | all of (a)–(e): $0\preceq\mathsf M\preceq\frac n{n+1}P$; $\mathsf M\succeq\frac n{n+1}\big(1-\frac1{(n+1)g}\big)P$ under $\lambda_{\min}\ge g$; monotone in $S$; $1\le D'/D\le(n+1)^j$; $D'/D\ge[(n+1)/(1+1/g)]^j$ |
| A.5 prior weights, cutoff | `lem:B-aux-prior`; `lem:B-aux-tail`; `def:B-msharp`; `prop:B-cutoff` | the ratio; (a) $w(k)/w(k')\le(2p)^{k'-k}$; (b) $q_{k+1}/q_k\le\frac12$; (c) $\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}\le2(j+1)^{s_0}2^{-j}$; (d) $m^\sharp_n$ defined by $R_m\le n^{-(s_0+2)/2}$, with its upper bound |
| A.6 summaries | `lem:B-post` | (1), (2), (3) |
| B.1–B.3 | `lem:B-aux-subg`; `prop:B-conc`(a), (c) | only through the two events and their probabilities and measurability: $\mathcal E_1=\{\frac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2\ \forall j\le p\}$; $\mathcal E_2(q)$ = lower isometry with factor $\frac12$ for $(a,u)$, $u$ with at most $q$ nonzero entries |
| B.4, B.5 | `lem:B-des`; `lem:B-floor` | T2-only (T2 keeps one of `A2:snr`/`A2:design` or `lem:B-floor`) |
| C.1 chi-square | `lem:B-aux-chi` | (a) both tails in the form $d+2\sqrt{dx}+2x\le2d+3x$, monotone in $d$; (b) $E[e^{\chi^2_d/2}\mathbf 1\{\chi^2_d\le\tau\}]\le(e\tau/d)^{d/2}$ |

## 4. Constants pinned by Theorem 2's signed statement (must not move in a joint tool)
- $j_0$, $C_*$, $c_0$, $C_{\rm sel}$, $C_q$, and the onset $n_{C_q+1}$ (A4/A5 used only on sets of at most
  $q_n=\min\{p,\lceil C_q\log n\rceil\}$ predictors).
- Through $C_{\rm sel}=4\sqrt{c_0}$, these numerical factors: the band $[\frac12,2]$ of $\mathcal E_1$; the factor
  $\frac12$ of $\mathcal E_2$ (together: $u^\top G_Tu\ge\frac n4\lambda_{\min}(\Gamma_T)\lVert u\rVert^2$); the chi-square form
  $2d+3x$ (it gives $C_*$); $(2p)^{k'-k}$ and $(n+1)^j$ (they give $32[k(A+1)+2]$); $2(j+1)^{s_0}2^{-j}$.
- **Not pinned** (free, as long as they depend only on $L$ and $A$): $c_1=1/576$, $c_2=10^{-5}$. They enter Theorem 2
  only through $P(\mathcal A_n^c)\le5n^Ae^{-c_2n/L^4}$ and the existence constants $C_E$, $n_E$.

## 5. Open points
- **A.4(c) versus `lem:B-score`(f).** A.4(c) is stated with the error $\frac1{(n+1)g}$; `lem:B-score`(f) with
  $(1+1/g)/(n+1)$. The surviving copy must give the form A.4(c) implies, or Part C's bookkeeping changes. To settle
  with T2's comparison.
- `prop:B-cutoff` is more general than A.5(d) (arbitrary level; Theorem 2 uses one level). Theorem 1 uses neither.
- `lem:B-post`: Theorem 1 does not use it; Theorem 2 uses its twin `A2:summaries`; later results cite `lem:B-post`.
- T1's planned same-proof edits of joint tools (CP-A §5: K1–K3, K12, K14) are to be checked against §3–§4 before any
  writing: the merged prior-weight lemma must keep (a), (b), (c) and the superset step in the forms of §3; the design
  lemma must keep $\mathcal E_1$, $\mathcal E_2(q)$ with the factors of §4; `lem:B-aux-chi` keeps (a) in the form
  $2d+3x$ and (b); `lem:B-aux-det`(b) derived from `lem:B-score`(d) must still give $1\le D'/D\le(n+1)^j$.

## 6. Ownership inside §A.1 (agreed split)
- **T1-only:** A0f; `prop:B-contract`, `lem:B-aux-core`, `lem:B-aux-transfer` (A0i l.402–813); (E), (C), (ND), $m_n(t)$;
  `lem:B-des`; `lem:B-hell`; `A1_thm1.tex`.
- **T2-only:** A0g; A0i from l.815; `prop:B-fd`, `prop:B-fd-exp`, `prop:B-lb`; `lem:B-floor`, `lem:B-unif`, `rem:B-csel`,
  "Classes of fixed designs"; `def:B-msharp`, `prop:B-cutoff`; (F$_\lambda$), (F$_w$), (BM), $J^{\rm samp}_n$; A0a l.89–161
  (except `rem:th-thresholds`); the matching A0b rows and roadmap sentences. T1 has confirmed that Theorem 1 needs none
  of these (the citation of `def:B-msharp` at `A1_thm1.tex` l.306 is a wrong pointer).
- **Joint under the one-copy decision:** `lem:B-score`, `lem:B-scale`, `lem:B-window`, `lem:B-aux-subg`, `-det`, `-chi`,
  `-prior`, `-tail`, `-ridge`, `-mix`, `prop:B-conc`(a), (c), (e), the design events, A0a/A0b conventions,
  `rem:th-thresholds`.
- **Misspecification branch (A0a l.161–245, A0h):** T2 audits for the LATER list only (`short/t2/audit/O5_A1_misspec_branch.md`);
  `lem:B-red` stays T1's. T1's CP-A asks HQ (decision D4) whether it may be removed now.
