# Commit 2c gating review

**PASS.** The remaining proof establishes (DG) on its full domain. Every consumer retains the hypotheses and conclusions it invokes. No mathematical or cross-reference fix is required.

I reviewed the manuscript diff from `1fd799f25` to `6c6527f5e`. The checkout tip at review start, `d5e15fa74`, changes only the pod's status file. File and line citations below refer to `Manuscript/jrssb_draft/appendix/` at 2c unless a pod tip is named.

## Findings

1. **Low, optional clarity edit** at `A1_thm1.tex:38–39`. The sentence explaining why the ridge lemma is kept is accurate for 2c's copy of Corollary 2G. Pod 1's revised proof already drops that citation, so the sentence becomes stale when the proofs are combined. Keep the ridge lemma and replace lines 38–39 with

   ~~~tex
   Lemma~\ref{lem:B-aux-core} uses these two conditions only.
   ~~~

2. **Low, inherited heading, outside 2c** at `A0t_tools.tex:209`. “The size cutoff” in the title of the prior-weights lemma belonged to its former part (d), which defined $m_n^\sharp$. Parts (a)–(c) now give prior-weight ratios. This heading creates no dependency on $m_n(t)$. The current lock covers the heading. For a later editorial pass that revises the heading lock, the exact replacement is

   ~~~tex
   \begin{lemma}[prior weight ratios]\label{A2:weights}
   ~~~

## Proof and reference checks

- **Protected text.** A byte comparison with the parent confirmed the design-event definitions (`A0e_design.tex:8–27`), the lemma from its opening through (iv) (`:88–117`), and the ridge lemma and proof (`A1_thm1.tex:41` onward). The entire file containing the prior and tail crosswalks (`A0i_cited_proofs.tex:20,25`) is unchanged. The independent run of `lock_check.py` printed `NOTE 2f` and `LOCK CHECK PASS`.
- **Part (v).** At `A0e_design.tex:118–119,157–163`, every nonempty intermediate enlargement is a subset of $S\cup J$, hence has size at most $q'$. Part (iii) supplies its Gram floor. The one-column bound in `A0t_tools.tex:87–88` is at least $c_D(n+1)$ for each addition. Multiplication telescopes to the asserted ratio. For empty $J$, both sides equal one. The proof ends at (DG).
- **Definition and notation.** `A0e_design.tex:77–86` defines both inequalities before the lemma. Part (iv) uses the same $M_E,M_C$, scales the bounds by the noise variance, and divides it out for unit noise (`:112–117,151–155`). The frame uses the same $\mu=X\theta^*$, $n$, and energy inequality (`A0r_frame.tex:5–14`). The R1 core invokes that inequality at `A1_thm1.tex:35–38,83–86`, and the random-design application supplies it at `:255–265`. The sole printed reference to the definition, `A0b_notation.tex:106`, resolves in the built auxiliary file to Definition A.22, “Energy and coefficient size,” p. 59. The determinant constant and condition rows at `A0b_notation.tex:87,107` match the lemma, frame and Part C.
- **Whole-manuscript search.** Across the TeX sources, including the main text and Appendices A and B, the removed labels, (ND), and $m_n(t)$ have no live uses. Literal hits at `A0e_design.tex:3` and `A1_thm1.tex:10` are change-history comments. The nondecreasing quantities at `A1_thm1.tex:58,81` are a ridge objective in $c$ and thresholds in $\bar s$. Theorem 2 states its own (W) at `A2_thm2.tex:110`, establishes its random-design instance at `:57,77–78`, and uses it at `:162,246,299`. The other meanings of $\mathcal W$ are explicitly defined locally as a Gram event (`A4_cor2g_part2.tex:212`) and a finite set of times (`A7_thm5.tex:267`). Corollary 3 invokes (P+), (i), (ii) and (iv) at `A5_cor3.tex:517–521`.
- **Other pods.** At Pod 1 tip `7e1dbf979`, `A4_cor2g_part1.tex:163,186–194` uses the design events, obtains (DG) alone from (v), and takes both energy and coefficient bounds from (iv). Neither A4 part uses a deleted condition or label. Pod 3 tip `5d39bfa7b` has no manuscript edits relative to its common ancestor with 2c. Its `A3_thm3.tex:10,109,119` uses the theorem proof and posterior summaries. Its tracked draft fragments `cor2_A.tex` and `cor2_B.tex` likewise have no dependency on the deletions.

## Build verification

The requested private `build_check.sh` run on `6c6527f5e` produced **184 pages**, zero TeX errors, zero undefined references or citations, zero multiply defined labels and zero BibTeX warnings. pdfTeX separately reports repeated equation destinations. The checked definition, design lemma and (DG) have distinct destinations (`definition.A.22`, `lemma.A.23`, `equation.A.11`).

A second private build combining 2c with Pod 1's two A4 files and both branches' bibliography additions produced **181 pages** with the same zero error and reference counts. The branches append distinct entries to the same end of `refs.bib`. Retaining both `Oliveira2016` and `BobkovChistyakov2014` resolves the citation warning seen when testing Pod 1's bibliography alone.
