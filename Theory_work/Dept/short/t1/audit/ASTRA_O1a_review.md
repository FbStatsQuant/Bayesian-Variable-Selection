**AGREE WITH CHANGES** — reviewed commit `83934cd5`. Proposition `prop:B-contract` proves its stated bound. Theorem 1 retains its assumptions, constants, onset and both probability budgets. The requested changes concern the interpretation of the remark and the accuracy of the accompanying notes. No blocker or major finding.

## Minor findings and exact replacements

1. **Scope of the second-moment claim.** `tex_wp/O1a/T1_contraction.tex`, lines 112–113, from “The inequality” (the sentence starts at the end of line 111). The first two sentences of the remark are correct. In the last sentence, finite coordinate second moments make the population integral finite. The empirical lower bound requires a design condition. For instance, for a Rademacher coordinate, the affine function $x_j-1$ has population second moment 2 and sample second moment 0 whenever all observations of that coordinate equal 1. Also introduce the formal proof's sparsity bound $s$ locally. Replace that last sentence with

   ```tex
   Thus the paper's window $\min\{p,\sz+m_n(t)\}$ covers every support used here.
   The formal proof takes $s\ge\sz$ and assumes the same inequality on its good
   design set for supports of size at most $2s+j_t$, where $j_t=\lceil32t/\log n\rceil$.
   Finite coordinate second moments ensure that the population integral is finite.
   ```

   In `tex_wp/O1a/O1a.notes.md`, line 150, replace the last sentence with “Finite coordinate second moments (`MemLp … 2`) give integrability of the square. On the good design set, `dist1_good` separately assumes the displayed empirical bound.”

2. **Lean interface.** `tex_wp/O1a/O1a.notes.md`, lines 117–119. The description in Section 6 conflicts with the correct quotation in Section 6b. At `9a4379c2`, `dist1_good` already takes a general design set $G$ and charges its complement. It has no $q$ parameter. Its file still directly imports `SmcBvs.Dist.Transfer` at that revision. Replace item 4 with

   > 4. **Lean.** At `9a4379c2`, `dist1_good` assumes finite coordinate second moments and the raw inequality on $G$ for supports through $2s+j_t$. Its remainder charges designs outside $G$. The caller obtains the inequality from the design window. See Section 6b for the paper's corresponding window. The direct transfer import in `Dist1.lean` at this revision has been removed at `84d9bdd7`.

3. **Integration references.** `tex_wp/O1a/O1a.notes.md`, lines 102–106. The old alternate mentions the transfer lemma in comments and contains none of the three citation keys. Removing only the introduction sentence at A0i lines 9–10 would leave the second introductory reference at line 15. The old notation table also names the transfer event. Replace lines 102–106 with

   > Only the checked `tex_wp/T1_contraction.tex` cites these keys in the working-notation TeX files. For manuscript integration, replace the A0i contraction block beginning at line 402 and the old A1 theorem proof. Revise both A0i introductory passages at lines 8–10 and 14–16 and update the event list at `A0b_notation.tex` line 122. The three bibliography entries then have no remaining TeX citation.

4. **Line references.** `tex_wp/O1a/O1a.notes.md`, lines 26–29, 77 and 80. The ranges send the reader into adjoining paragraphs. In the new-file column at lines 26, 27 and 29, replace `73–92`, `94–100` and `102–105` with `73–90`, `92–98` and `100–105` respectively. At line 77 replace `(l.84–85)` with `(l.81–82)`. At line 80 replace `73–92` with `73–90`.

5. **Partial retention in Step 3.** `tex_wp/O1a/T1_thm1.tex`, lines 106–107. The parenthetical size implication is true. It describes the former argument and can suggest that it also controls the density clause on a partially retained design. The new proposition puts every such design in its remainder. Replace the passage from “with the same centre” through the parenthetical with

   ```tex
   with the same centre $s_0$. Any design that loses a column belongs to
   $\mathcal E_1^c\subseteq\mathcal E_{\rm des}(q_n(M))^c$ and is covered by the remainder.
   ```

## Proof checks

- **Retention and both cutoffs.** The condition on $q$ uses the deterministic full-design cutoff from $(n,p,s_0)$ (contraction lines 21–23). The cutoff inside $G_t$ uses $(n,p_{\rm ret},s_0^{\rm ret})$ on each retention stratum (lines 9–15, 24, 60–64). On $G_t$ there are at least two columns. On $\mathcal E_{\rm des}(q)$ the citation to design lemma (i) is exact, and $\mathcal E_1$ alone forces full retention by its variance lower bound. The two cutoffs agree at the point of application.
- **Support and centring.** Outside $\mathcal U_t$, full retention gives $|S|\le s_0+j_t$. Since $\log n\ge8$, the ceiling in the second term defining $m_n(t)$ dominates $j_t$. Separately $S\in\Omega$ gives $|S|\le K$. These are the deterministic first assertion of core (2c), including when $K$ binds. Thus $|\operatorname{supp}u|\le\min(p,s_0+m_n(t),2s_0+j_t)$. Positive coordinate standard deviations preserve support under $w_j=u_j\operatorname{sd}(x_j)$. With the draw fixed, $a'=a+u^\top E x$ gives $E_x\Delta^2=(a')^2+\operatorname{Var}(w^\top\zeta)$. The simultaneous quantifiers in $\mathcal E_2(q)$ allow this data-dependent pair. Hellinger (b) converts the resulting empirical term to $\bar\varepsilon^2/2+\|X_S\theta_S-\mu\|^2/(2n)$. The squared radius coefficient is $1+C_X/2+C_X^2$, covered by the printed $C_{\rm ct}^2$.
- **Events and probability.** $\mathcal E_1$ is Borel, and design lines 127–139 represent $\mathcal E_2(q)$ as a finite intersection of closed positive-semidefinite constraints. The fixed-design conditions are relatively closed on each Borel retention stratum. Off the conditionally null constant-response set, the finite posterior mixture and its Gaussian/Gamma draw representation make $\Pi(\mathcal U_t\mid D_n)$ measurable by Tonelli. The conditional core estimate gives $P(G_t\cap\mathcal H_t^c)\le2e^{-t/2}$ by Fubini. The Gaussian sample mean costs $2e^{-t}$. Their sum is at most $3e^{-t/2}$ for $t\ge2\log2$, covered by $t\ge16$. The standalone remainder includes both design failures.
- **Theorem 1.** The diff gives four hunks. Design proposition (g), lines 74–75, states both monotonicity and $s+m_n(M\log n)\le\lceil C_qM\log n\rceil$ under A2 for $M\ge1$, $n\ge2$. These give precisely Step 2 after clipping at $p$. The theorem verifies $p\ge2$, A4–A5 on the window, $n\ge n_B$, and $M\log n\le\sqrt n$ before invoking the design probability. Steps 4–5 give $\mathcal E^+\subseteq G_t\cap\mathcal E_{\rm des}(q_n(M))$, so the displayed union equality holds and charges design failure once. The constant-response event has probability zero. The two remaining bounds are $3n^{-2c_HM}$ and $5n^Ae^{-c_2n/L^4}$. The tests $n^{c_HM}\ge6$ and $10n^Ae^{-c_2n/L^4}\le e^{-c_H\sqrt n}\le n^{-c_HM}$ give the two halves. The definitions of $c_H,M_0,C_1,n_0(M)$ and both tests are byte-identical in the two theorem files.
- **Dependencies and layout.** No surviving probabilistic step uses the transfer event, its VC bound or its truncation remainder. The simpler pointwise proof explains the support restriction and keeps $C_T$ as slack. I checked the existing two-page contraction log (including the remark) and four-page theorem log. Both report zero TeX errors and zero overfull boxes. Their unresolved cross-references are external to the isolated unit builds. This layout check covers those builds only.
