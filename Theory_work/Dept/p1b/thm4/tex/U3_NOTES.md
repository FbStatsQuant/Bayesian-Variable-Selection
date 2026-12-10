# U3 notes (base A6 l.195-295: Lemma 1 `A6:lem1`, Lemma 2 `A6:lem2`)

Lines: 101 -> 94 (-7; target -8..-12, stopped short to keep every step). LF line ends.
Lemma 1 and Lemma 2 environments, the 5 labels, the (a) display, the (c) display and the (P2) t<T display are byte-identical.
Check: simulated splice into a copy of base A6 -> `stepstable.py 757c3eab` PASS (45 labels, 16 envs, 13 displays, 54 cited names).

Changes:
- l.224-231 (Z6, Lemma 1(b)): product measure by uniqueness (Durrett Thm 1.7.1), boundedness => integrability, Fubini (Thm 1.7.2) gives measurability of g-bar and the identity with 1_C, pointer to Example 4.1.7. All three citations are verbatim. The double-integral display is now inline. Dropped "on the product sigma-field" (the product measure lives there) and "for this probability measure". 8 -> 4 lines, -4.
- l.233-240 (Z4, Lemma 1(c) induction): the induction is still stated in full. The three facts (kind/input/number of reads are functions of Y_{<i-1} by (M2)(i); Borel in U_{tau_{i-1}+1} by (C2); {tau_i=n} decided by U_1..U_n) are joined into one sentence. "Now take draw i. Its kind" -> "Now the kind ... of draw i". 8 -> 7 lines, -1.
- l.244-248 (Z4, Lemma 1(c) grouping): two sentences joined with ";", "by its definition:" -> "by its definition, as". 0 lines (no line could be saved without dropping content).
- l.254-257 (struct preamble): "One island is fixed ..., with the calibration fixed" -> "One island and its calibration are fixed ...", then reflowed. 4 -> 3 lines, -1.
- l.283-288 (Z3, (P2) t=T): the paragraph and the regrouping-by-slot product are kept. "is the product of all these kernels; regrouped by slot it is" -> "As for $t<T$, the joint conditional probability regrouped by slot is"; "The bracket ... . So" -> "whose bracket ...; so". l.288 "The interleaving of the particles in the order of execution does not matter." is verbatim. 6 -> 5 lines, -1.
- l.290-292 (P3): unchanged (execution order kept for the Lean).
- l.218-222 ((a)) and l.271-281 ((P1), (P2) t<T): unchanged; no line could be gained.

A7 consumers: (b) still gives measurability of g-bar and the conditional mean (A7 l.77). (c) keeps the padded bound bar-kappa and the tau_i induction (A7 l.102-103, Lemma 12 l.879).
Unsure: nothing about the steps. Style point for the reviewer: the (b) formula is now inline and breaks across a source line before "=\E[\bar g ...".
