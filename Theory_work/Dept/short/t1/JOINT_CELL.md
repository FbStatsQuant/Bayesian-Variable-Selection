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

## 7. Decisions of the joint cell (T1 orchestrator, 2026-12-08 night; for T2's co-signature)

Basis: T2's comparison `short/t2/audit/F3_partsAB_architecture.md` Part II (dept/theory-t2-short ef228d9e; one Fable's
work, read by the T2 orchestrator, not re-derived; its claims about `lem:B-aux-core` rest on a grep), checked against
T1's audits (`ZB_core.md`, `ZC_design_transfer.md`, `CITA`, `CITB`, `F3_critical_path.md`). The hold on the joint tools
is lifted for planning; writing still waits for HQ's signature of CP-A.

| # | Decision | Reason |
|---|---|---|
| J1 | **One "Tools" section in §A.1, each tool once. Where a twin exists, the surviving text is §A.3's copy** (Part A: A.1–A.5; B.1–B.3; C.1), with the items other consumers need added to it | the statements are identical (closed form, invariance, prior weights (a), (c), chi-square, scalar facts, $\mathcal E_1$, $\mathcal E_2(q)$) or §A.3's is strictly stronger (smoother A.4(b), (c); determinant A.4(e)), so Theorem 2's Parts C–D go through unchanged; §A.3's text is also shorter ($\mathcal E_2$: 47 lines against 84) and complete where §A.1's proofs are sketched |
| J2 | **One notation: that of §A.2, §A.3 and the signed working proofs** ($\hat s_j$, $D_S$, $Q_S$, $\theta$ on the response scale). The legacy notation of A0c/A0i ($d_j$, $\mathsf D_S$, $\mathrm{SS}_S$, $\vartheta$) goes | a count of symbols shows A1, A2, A3, A4 part 2 and A5 all use the new notation; only A0c and A0i use the old one. This reverses the lead's proposal Q5 in CP-A v1.1. Theorem 1's core is rewritten anyway and is transliterated in the same pass |
| J3 | Items added to the kept copies for Theorem 1 and later results: the conditional laws (`lem:B-score`(g), (h)); the corollary line (f′) $I-\mathsf M\preceq(I-P)+\frac{1+1/g}{n+1}P$; `lem:B-aux-det`(a), (c); `lem:B-aux-tail`(a), (b) and the $s_0\ge1$ form of the prior bound; A.5(c) stated for $s_0\ge0$; level $M$ in $n_B$ | Theorem 1's core, Cor 2G and Cor 3 consume them; no consumer's argument changes |
| J4 | Stay Theorem 1's own, next to its core: `lem:B-aux-ridge` with general $c$ (the core uses $c=\frac12,2$); $\mathcal E_0$, (ND), $m_n(t)$, general $M$ (`prop:B-conc`(b), (f), (g), `lem:B-des`, `lem:B-window`); `lem:B-scale` (it cites the invariance tool); `lem:B-hell` | one copy cannot serve both theorems there, or Theorem 2 does not use them |
| J5 | Old labels (`lem:B-score`, `lem:B-aux-det`, `-prior`, `-tail`, `-chi`, `-subg`, `prop:B-conc`, `lem:B-post`) are kept as aliases on the surviving items, with a letter-by-letter crosswalk in the redirect list | Cor 2G and Cor 3 cite them by letter at about 45 places and are not edited in this campaign |
| J6 | **T2's item 1 (one Chernoff bound for B.1(iv), B.2 and B.3; $c_1$ from $1/576$ to $1/6912$; −8 lines): not now.** Theorem 1's signed statement does not pin $c_1$, and the design bound $5p\,e^{-c_2n/L^4}$ is unchanged since $c_1\ge c_2$ still holds. But it moves an internal constant of the paper's present witness; the same question is before HQ for Theorem 1's core (CP-A Q1). If HQ allows internal constants to move, adopt it | consistency with ruling R5 (values kept) until Q1 is answered |
| J7 | **T2's item 2 (drop the Moore–Penrose step for degenerate directions): no** | it adds a hypothesis ($\Gamma_T\succ0$) to a shared lemma; Cor 3's use is unchecked; T1 declined the same cut (ZC-9) |
| J8 | B.1(iii), which only re-derives $L\ge1$: goes from the shared copy; proofs cite A4 for $L\ge1$ | a restatement |
| J9 | `lem:B-post`/A.6, the cutoff $m^\sharp_n$, the rate lower bound, B.4/B.5 and `lem:B-floor`: T2 decides (Theorem 1 uses none) | ownership split of §6 |

**Effect on the targets (estimates).** T2's figures: about 525 duplicate lines leave §A.1 and the single copies are
about 286 lines. Against CP-A v1.1's own shortening of the §A.1 copies, the tools on Theorem 1's path fall from about
540 to about 450 lines, so Theorem 1's counted length is about 900 lines, **≈ 15 pp** (v1.1: 16.5); §A.1 as a whole
about 12 pp (v1.1: 13.5); §A.3 loses about 4.3 pp (T2's count).

**Unverified, to check at writing:** that Theorem 1's core needs from the tools only the items T2's grep lists (T1's
core audit agrees, at the level of lettered parts); that A.4(e) implies `lem:B-score`(b), (d) and `lem:B-aux-det`(b) in
the forms the core uses (A0i l.544, 569, 628); the published statements T2 has not verified (its risks 1–3).

## 8. Trace of $c_1$ through every consumer (owed before any yes to T2's item 1; manager's instruction, 2026-12-08)

Method: grep for `576`, `6912` and for $e^{-c_1\cdots}$ over the appendix, the main text, the signed working proofs and
Lean (commands in the lead's log); the hits were read.

| Consumer | Where $c_1$ appears | Does it reach a signed constant or rate? |
|---|---|---|
| Design tool, §A.1 | `A0d_cited.tex` l.87 (definition); proof of `prop:B-conc`(a), (b): `A0i_cited_proofs.tex` l.221–231, 248 | – |
| Design tool, §A.3 twin | `A2_thm2.tex` l.208, 241–244 (B.1/B.2) | – |
| **Theorem 1** | `A1_thm1.tex` l.69 (restatement); through `lem:B-des`(P), (P$^+$): $(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}$, which needs only $c_1\ge c_2$ ($1/6912\approx1.4\times10^{-4}\ge10^{-5}$) | **No.** $n_B$, $n_R$ and so $n_0^{\rm A}$ depend on $c_2$ only; $c_H$, $M_0$, $C_1$ do not involve $c_1$ |
| **Corollary 2(i)** | through Theorem 1 only | No |
| **Theorem 2 / Corollary 1** | through $P(\mathcal A_n^c)\le5n^Ae^{-c_2n/L^4}$ and the existence constants $C_E$, $n_E$ (T2 orchestrator's statement) | No (T2's statement; not re-derived by T1) |
| **Corollary 2G** | no hit for `576` or $e^{-c_1\cdots}$ in `A4_cor2g_part1.tex`, `A4_cor2g_part2.tex`, `COR2G.md`. Its signed constant $193.9=C_*(5,2,26)$ comes from the chi-square form and the prior weights, not from $c_1$. It has its own concentration lemma (`A4:lemB`) | No, by the search; **the C2G orchestrator is asked to confirm** |
| **Theorem 3, Corollary 3** | no hit in `A3_thm3.tex`, `A5_cor3.tex`, `THM3.md`, `COR3.md`; Cor 3 uses `lem:B-des` only through its conclusions | No, by the search |
| **Theorem 4, Theorem 5** | no hit in `A6_thm4.tex`, `A7_thm5.tex`, `THM4.md`, `THM5.md` (Theorem 5 has its own design lemma) | No |
| **Lean** | `Design/B1.lean` (l.19, 133–203) and `Design/BR.lean` (l.13, 175–267) state the bounds with $1/576$; both modules are shared by `ThmD` and `ThmS`. The six signed Lean mains do not expose $c_1$ | No signed statement is reached, but the paper and Lean would then differ in this internal constant |

**Conclusion.** $c_1$ reaches no signed constant or rate, so the owner rule does not forbid T2's item 1. It would still
move an internal constant of the paper's present witness and leave Lean on the old value. Decision J6 stands: **not
now; yes only if HQ rules (CP-A D0/Q1) that internal constants may move**, and then with a line in the Lean handoff
note. The saving is 8 lines.

**T2's item 2 (degenerate directions).** Acceptable only if every consumer already verifies $\Gamma_T\succ0$ on the
window verbatim. Theorem 1 and Theorem 2 do (A5); Cor 2G and Cor 3 are unchecked. Decision J7 stands: **no**.

## 9. Constraints from the Cor 2G team on the surviving statements (relayed by the manager, 2026-12-08 night; binding on the joint cell)

Full table: `Theory_work/Dept/short/c2g/w1/E_ledger.md` §3 on `dept/theory-c2g-short`. Cor 2G is not edited in this
campaign's joint work, so each item below must survive with its label, its lettering and its present generality.

| Item | What must survive |
|---|---|
| `lem:B-post` | label and lettering; Cor 2G cites (a), (b), (d) at five places |
| `lem:B-scale` | the general deterministic pair $(a_\circ,\sigma_\circ)$; letters (a)–(f), with (e) the only item under A1; Cor 2G uses it under a non-Gaussian law. Theorem 1's unit-noise restriction (R3) does not reach this lemma |
| `lem:B-hell`(a) | the general-target form: any $P_x$, Borel $\mu^\dagger$, $\sigma_\dagger^2$, "for every data set" |
| `lem:B-score` | (a), (b), (f), (g) as algebra for every data set with $p_{\rm ret}=p$ and a non-constant response; letters kept |
| `lem:B-des` | a general integer window $q\ge1$; the events $\mathcal E_0$, $\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E^+_{\rm des}(q)$ by name, for a deterministic $\beta^*$, with no response law in the statement; items (i), (iii), (iv), (v)(DG) lettered as now; (P$^+$) at $q_n(1)$ with $n_B$, $c_2$; the values $g_0=c_\psi/8$, $c_D=g_0/(1+g_0)$, $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$; the remark "M = 1 is always admissible" |
| `lem:B-aux-det` | (b), (c) |
| `lem:B-aux-prior` | (a) |
| `lem:B-aux-tail` | (a), (b), (c), with $s_0=0$ allowed in (c) |
| `lem:B-aux-ridge` | (a), (b) at $c=1$ |
| `lem:B-aux-chi` | (a), both tails, in the form $2d+3x$ |
| Theorem 1 | the explicit-constant form ($M_0$, $c_H$, $n_0(M)$); the size clause inside the same event as the density clause; "Step 1"; the proof's design events at level 1 |
| `rem:th-thresholds` | not used by Cor 2G |

If lemmas are merged in the one-copy step (D5), either both labels are kept with these letters, or a letter map is
published with the merge. Cor 2G will not cite the fixed-design lemma (its Part I noise is not Gaussian), so ruling R3
(unit noise, $\kappa_0=\frac12$ in `lem:B-aux-core` and `prop:B-contract`) stands.

Requests from the Cor 2G team, answered by the T1 orchestrator under HQ's rule (no generalisation that serves another
result only): keep `lem:B-aux-subg`(iv): yes; state `lem:B-hell`(b) for an arbitrary residual vector: no; the surviving
smoother keeps `A2:smoother`(b)–(e) verbatim with $\frac n{n+1}$ and the lower bound: yes; keep `lem:B-aux-tail`(a),
(b): yes.

Note on `lem:B-aux-ridge`: Theorem 1's writing wave places it next to the fixed-design lemma (general $c$, used at
$c=\frac12,2$). Cor 2G cites (a), (b) at $c=1$, so the label and letters stay wherever it sits.

## 10. T2's co-signature (2026-12-08 night) and its conditions

The T2 orchestrator co-signed the joint section of T1's CP-A. Record: `Theory_work/Dept/short/t2/JOINT_COSIGN.md` on
`dept/theory-t2-short` (3107bc47), with the clause list per item. Conditions, as they bind the one-copy merge (D5):

1. **The stronger statement survives, in two places.**
   - *Smoother and determinant.* Theorem 2's Part C uses: $0\preceq\mathsf M\preceq\frac n{n+1}P$; under
     $\lambda_{\min}(G)\ge g$, $\mathsf M\succeq\frac n{n+1}\big(1-\frac1{(n+1)g}\big)P$; monotone in the column set; for $j$
     adjoined columns $1\le D'/D\le(n+1)^j$ unconditionally and $D'/D\ge[(n+1)/(1+1/g)]^j$ under a floor on the larger set
     only. The merged lemma carries these (`lem:B-score`(f) is then a corollary), or the pair stays as two copies.
   - *Chi-square.* `lem:B-aux-chi` lacks "if $d\le d'$ then $P(\chi^2_d\ge t)\le P(\chi^2_{d'}\ge t)$", which Theorem 2 uses.
     One line to add to the surviving copy.
2. **Twin list, additions:** `A2:slab` ↔ the sketch inside `lem:B-score`(g) and `lem:B-aux-ridge`(a); `A2:smoother`(d) ↔
   `lem:B-score`(c); `A2:smoother`(e) ↔ `lem:B-score`(b), (d), `lem:B-aux-det`(b). Outside the cell: the cutoff and the
   rate lower bound are T2-only; `A2:summaries` ↔ `lem:B-post` is LATER (A.6 stays in §A.3 until then).
3. **`rem:th-thresholds`.** Superseded by later rulings: HQ had T2's stub deleted, and T1 consented that T2's deletion
   commit redirects the three density-side pointers to $C_q$ (`A0a` l.85–86, `A0b` l.68, `A0c` l.295–299) to `eq:csel`.
4. **Notation.** Superseded: the final notation is the working proofs' (HQ, condition confirmed), so §A.3 needs no
   bridge; the §A.1-sourced units are transliterated instead.
5. **Design lemma, what Theorem 2 needs:** (a) the band $[\frac12,2]$ for all $j\le p$ with $c_1=1/576$; (c) the lower
   isometry with factor $\frac12$ for $(a,u)$ on at most $q$ nonzeros, $c_2=10^{-5}$, with measurability; (e); the
   sub-Gaussian facts (i), (ii) and (iv) with its coefficients 16 and 8. T1's new unit `tex/T1_design.tex` keeps all of
   these unchanged. (T2 also asked for (e) in the general form $u^\top G_Tu\ge\frac n4\lambda_{\min}(\Gamma_T)\lVert u\rVert^2$;
   HQ later ruled that this general display is not added for Cor 2G's sake. (e) keeps its present statement, and the
   general inequality stays a line of its proof.)
6. Figure for T2's selection branch: about 868 lines, 14.5 pp.

## 11. Division of the one-copy merge (D5), final (agreed with the T2 orchestrator, 2026-12-08 about 23:55 CST)

T2 co-signed J1–J7 and J9 as written, and J8 corrected (B.1(iii) is KEPT: HQ). J6 is closed (not adopted).

- **T2 writes the Tools file** `Manuscript/jrssb_draft/appendix/A0t_tools.tex` from its short proof: unit 1 = posterior
  algebra (A.1 slab integral, A.2 closed form, A.3 invariance, A.4 smoother and determinant, A.5 prior weights and
  cutoff, A.6 summaries) and the chi-square facts (C.1); unit 2 = scalar sub-Gaussian facts, sample variances, lower
  isometry (B.1–B.3). Primary labels are the present `A2:*` ones with their present letters. §A.3 keeps its Lemma B.5,
  Part C, Part D and cites the file. It lands with T2's §A.3 port on `dept/theory-a1-short` (tex expected about
  02:30–03:00 CST).
- **T1 then makes the D5 commit** on top: removes the §A.1 copies of the twins; adds the J3 items; keeps every old
  label alive as a thin **crosswalk lemma** with its old letters and no proof ("(a) is `A2:closedform`; (b), (d) are
  `A2:smoother`(e); …"), so that Cor 2G's, Cor 3's and Thm 3's lettered citations stay valid unedited; points Theorem
  1's citations at the survivors. `lem:B-post`: letters (a), (b), (d) kept for A.6(1), (2), (3); its unused item (c) goes.
- **J3 wording** (the conditional laws; the corollary line (f′); `lem:B-aux-det`(a), (c); `lem:B-aux-tail`(a), (b) and the
  $s_0\ge1$ form; `lem:B-aux-ridge`; `lem:B-aux-mix`; the level-$M$ clause of $n_B$) is produced by T1 in the working
  proofs' notation: agent J3 → `tex_wp/J3_additions.tex`, `tex_wp/J3_crosswalk.tex`, `tex_wp/J3.notes.md`; sent to T2
  by about 02:00 CST; if late, T1 adds the items in its D5 commit.
- A Fable who wrote none of it checks the merged text against THM1.md and THM2.md (HQ's condition).
- If D5 is not in by 05:00 CST, both CP-Bs mark it pending.

## 12. The Cor 2G orchestrator's own answers (2026-12-08 night; they refine §8 and §9)

Source: message to the T1 orchestrator; full table `Theory_work/Dept/short/c2g/w1/E_ledger.md` §3 on
`dept/theory-c2g-short`. "Aliases with a letter-by-letter crosswalk are all Cor 2G needs."

| Label | Items Cor 2G's shortened units use | Form relied on |
|---|---|---|
| `lem:B-post` | (a), (b), (d) | for any probability vector on models |
| `lem:B-score` | (a), (b), (h); (d) in the remark unit | algebra for every data set with $p_{\rm ret}=p$ and a non-constant response; (h): the conditional laws on the response scale; (d) at the floor $N/2$ |
| `lem:B-scale` | (a)–(d), (f) | a general deterministic pair; no use of the law of the data ((e) not used) |
| `lem:B-hell` | (a) | general target, for every data set |
| `lem:B-des` | (i), (ii), (iii), (iv), (v)(DG) | general integer window $q\ge1$; the four events by name, deterministic $\beta^*$, no law of the response; (iii) as $\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0$ |
| `lem:B-aux-det` | (b), (c) | as now |
| `lem:B-aux-prior` | (a) | as now |
| `lem:B-aux-tail` | (b), (c) | (c) with $s_0=0$ allowed; (a) no longer needed by Cor 2G (Theorem 1's core still uses it) |
| `lem:B-aux-ridge` | (a), (b) | at $c=1$ only |
| `lem:B-aux-chi` | (a) | both tails, the $2d+3x$ form |
| `thm:dist`, `thm:select` | statements | constants as symbols; the size clause in the same event as the density clause |

Numerical forms Cor 2G's signed constants depend on: $g_0=c_\psi/8$, $c_D=g_0/(1+g_0)$, $M_E=2\bar\kappa$,
$M_C=16\bar\kappa/c_\psi$; $w(k)/w(k')\le(2p)^{k'-k}$; $\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}\le2(j+1)^{s_0}2^{-j}$;
$1/w(s_0)\le2(2p)^{s_0}$; $1\le D_T/D_S\le(n+1)^{\lvert T\rvert-\lvert S\rvert}$; (DG) with $[c_D(n+1)]^{\lvert J\rvert}$; the band
$[\frac12,2]$; the factor $\frac12$ in $\mathcal E_2(q)$. Its $193.9=C_*(5,2,26)$ has no §A.1 input.

Confirmed by C2G: Cor 2G does not depend on $c_1$ or $c_2$ (this closes the "by search" row of §8); it never uses
$\mathcal E_2$ on a set with a singular population correlation matrix; it no longer leans on the proof of
`lem:B-score`(f), on `lem:B-floor`, on "Step 1" of Theorem 1's proof or on `lem:B-des`(P$^+$); its notation is the
working proofs' and the notation switch does not touch it (its Part 1 uses a sans-serif D for a set, not for the
determinant); it will reword one sentence of its §0.2 to T1's final symbols for $\mathsf M_S$, $P_{X_S}$. Cor 2G's own
Hellinger step takes the sample-to-population comparison from $\mathcal E_2(q)$ directly, with no transfer lemma: if
the owner approves option O1 for Theorem 1, the two proofs share that step.
