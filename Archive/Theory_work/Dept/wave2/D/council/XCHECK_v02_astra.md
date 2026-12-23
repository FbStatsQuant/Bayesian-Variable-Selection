# Thm D v0.2 — Astra cross-check

Each literal OLD in Lead-D's E1–E12 matches once at the stated location. E12's longer prose replacement spans PROOF.md:80–91. Amendments below target Lead-D's NEW text unless a v0.1 file is specified.

**E1 AGREE.** [DIST]:136–138 gives independent copies, 173–180 gives all five reader assumptions, and 69–70 lists the DIST-1 dependencies including $c_D$.

**E2 AGREE.** [DIST]:60–61 gives both the clipped range and the averaged determinant inequality.

**E3 AGREE.** X.md:23 defines the score on all subsets and specifies $Q_S:=Q_S^c$. X.md:229 identifies the coded $b=b_0s_y^2$.

**E4 AMEND.** The dimension is correct. X.md:22 is blank. DIST12.md:13,25 and [DIST]:338–340 give the definition directly.

OLD

~~~
`DIST12.md:25`, where $s:=s_0^{\rm r}$, `X.md:22`
~~~

NEW

~~~
`DIST12.md:13,25`, where $s:=s_0^{\rm r}$
~~~

Apply the same correction to the notation crosswalk in PROOF.md:117. X.md:35 defines the internal bound, and X.md:94 uses it.

OLD

~~~
(`X.md:37`). `X.md` and `DIST12.md` write $s:=s_0^{\rm r}$ (`X.md:22`). Neither enters a statement used here.
~~~

NEW

~~~
(`X.md:35,94`). In `X.md:23` and `DIST12.md:13`, $s:=s_0^{\rm r}$ is the actual raw sparsity used in the transfer level (§4(4)).
~~~

**E5 AGREE.** [LS]:37–39 gives the proof domain and the single-column engine convention. E5 and Fable R1 apply to disjoint text.

**E6 AGREE.** The output constants can be weakened in the directions listed. The argument fixes the interface pair before choosing those constants (ASSEMBLY.md:48–50).

**E7 AGREE.** Lowering $\kappa_0$ raises the ceiling at fixed $n>1$. X.md:51–58 checks the starting index at that ceiling.

**E8 AMEND.** ASSEMBLY.md:52–58,98–105,191–195 give the two regimes and final constants. The exponent and $M_0$ have the claimed order. The formula for final $n_0$ recomputes $n_R$ at final $c$. A smaller $c$ weakens the condition defining $n_R$ while increasing the prefactor cutoff, so ordering the two computed maxima needs a separate argument. A comparison needs only the final threshold. [DIST]:264–266 gives the rescaling and size constant. Use ASSEMBLY for the combined thresholds.

OLD

~~~
Those combine
two regimes, so they have a smaller-or-equal exponent and larger-or-equal $M_0,n_0$
~~~

NEW

~~~
Combining the two regimes gives $c\le c_H$, a lower cutoff for $M$ at least as large as ours, and the final $n_0$ evaluated at this $c$
~~~

OLD

~~~
($c\le c_H$, $M_0$ and $n_0$ at least those here; §6.3 (4))
~~~

NEW

~~~
(§6.3 (4))
~~~

Also update the closing comparison in PROOF.md:323–325 for the adopted R4 proof.

OLD

~~~
So Thm D is also
Thm A(i) restricted to one fixed $M$. The proof above repeats `ASSEMBLY.md:46–86` step for step, with the shared-lemma
IDs in place of the bridge names, so that the paper's proof depends on DIST-1 plus the shared lemmas only.
~~~

NEW

~~~
At each fixed $M$ above the final reader cutoff, Thm A(i) therefore gives the same form of bound with its reader exponent and threshold. Our proof uses the (A4) route of `ASSEMBLY.md:46–86` and the joint event bound of §6 Step 5.
~~~

**E9 AMEND.** Both new pins are right. Apply the domain pin to the quantifier too. W3-MISR/STATEMENT.md:19–24 requires $n\ge3$ and at least one retained column. Lines 75–77 give the positive-scale parameter map. Replace E9 by this single L-SCALE.md:30–31 edit.

OLD

~~~
for every raw design $x$ (constant
  columns dropped) and every non-constant $y^{\rm r}$ (`W3-MISR/STATEMENT.md:20–22`).
~~~

NEW

~~~
for $n\ge3$, every raw design $x$ with at least one retained column,
  and every non-constant $y^{\rm r}$ (domain `W3-MISR/STATEMENT.md:19–24`, response-scale map l.75–77).
~~~

**E10 AGREE.** [DIST]:67–68 defines $m_n(t)$. Lines 60–61 give the averaged (ND) bound.

**E11 AMEND.** X.md:94,143–146,229 supports the numerator and sandwich statements. Lines 103–106,124,164–166 support the other uses of $b$. Quote Sol's actual §6 verdict.

OLD

~~~
✓ (Sol line check §6: VERIFIED)
~~~

NEW

~~~
✓ (Sol line check §6: VERIFIED-WITH-AMENDMENTS, LC-11)
~~~

**E12 AMEND.** I reproduced the LF-normalised SHA-256 prefixes for D3 at e252caa5, pre-T5 at 97f9c8c3^ and the current carrier: 1662ba905918bb90, 70b367001c7509ab and dd90dc79c3187892. Raw byte slices at lines 75–77 and 185–189 agree between D3 and current. The D3 digest is recorded at reviews/D3_sol_diff.md:1. Against pre-T5 the current diffs are at lines 78, 96–97, 152 and 497. Other D3-to-current hunks occur at 1, 85–87, 295, 359–366, 423 and within 449–496. LOG.md:360–367 records the sweep. DIFFS_D4.patch and DIFFS_R1_to_R2.patch document the intervening versions. Keep the carrier-row edit. In §2.3 assign line 497 to T5 and retain the use of T5-R4 in §5.

OLD

~~~
T5-R4 (l.151–152, the inadmissible-data convention that §5 uses)
~~~

NEW

~~~
T5-R4 (l.152, the exceptional-data wording used in §5), with the T5 changelog row at l.497
~~~

OLD

~~~
changelog rows (l.449–497)
~~~

NEW

~~~
changelog rows (within l.449–496)
~~~

OLD

~~~
None of these lines is used by Thm D.
~~~

NEW

~~~
Section 5 uses the exceptional-data wording at l.152. The two cited theorem displays retain their D3 text.
~~~

**Fable R1 AGREE · R2 AGREE · R4 AGREE.** Sol's LC-5 proposes using the ordinary posterior throughout the locked domain. R1 instead bounds an event containing the locked event. R2 and R4 prove that stronger bound from DIST12.md:50–64. L-DES.md:67–85 gives all four factors of $G_t$ on the design event at the chosen $t$. Consequently $G_t^c\cup\mathcal E_{\rm des}^c=\mathcal E_{\rm des}^c$. The design charge enters once.
