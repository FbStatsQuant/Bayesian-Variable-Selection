# XCHECK_v02_fable — adviser Fable's cross-check for v0.2 (2026-11-28)

Target: PROOF.md v0.1 (`e53abe71913037f6`, unchanged). Inputs: `LINECHECK_sol.md`, `FIX_v02_astra.md`,
`FIX_v02_lead.md`, `FIX_v02_fable.md`. Every OLD below is an exact substring of PROOF.md v0.1 and occurs once. Where
I amend an E-item, my OLD/NEW replaces the Lead's text for that item.

| Item | Verdict |
|---|---|
| Astra on R3 (locator; $\mathcal H_t$) | AGREE, both |
| Astra on R5 | AGREE (cosmetic: backticks) |
| Astra's interface edits (§1 DIST-1 row, §10 T-10 row) | AGREE |
| E1, E2, E10 | AGREE (pins re-checked) |
| E3 | AGREE (cosmetic: one pin, not two) |
| E4 | AMEND (pin only) |
| E5 | AGREE |
| E6 | AMEND (small) |
| E7 | AGREE |
| E8 | AMEND (math: $n_0$ is not comparable) |
| E9 | no objection (Astra's remit; I did not re-check the W3-MISR pins) |
| E11 | AMEND (wording; status word) |
| E12 | AMEND (last sentence only) |
| §9 status line | AGREE |

---

## (a) Astra's amendments to my text

**R3 locator — AGREE.** The OLD starts mid-line 236, after "Remark 3). ". My "237" was wrong.

**R3, $\mathcal H_t$ — AGREE.** My text defined $\mathcal H_t$ only off $\mathcal N$ and left it undefined on
$\mathcal D_n^c\subseteq G_t^c$, where the posterior is not used. Astra's sentence fixes that. The decomposition
$\mathcal G^c=G_t^c\cup\mathcal T_{1,t}^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c)$ and (c2), (c3) are unchanged, since
only $G_t\cap\mathcal H_t^c$ and $\mathcal G$ use $\mathcal H_t$.

**R5 — AGREE.** "Not the event of (1.1)" was too strong: the two indicators can agree on a data set, and on
$\mathcal N$ both readings give 1. Astra's sentence is the right one. Cosmetic only: write `` `DIST12.md:61` `` in
backticks, as elsewhere in the file.

**Astra's two interface edits — AGREE.** The DIST-1 row now names the proof lines that R2–R4 cite. The T-10 row
matches R1 and R4.

---

## (b) Lead's E1–E12

**E1, E2, E10 — AGREE.** Re-checked against [DIST] `dd90dc79`: (ND) is at l.60–61, $m_n(t)$ at l.67–68, the constant
dependencies at l.69–70, (A5) at l.180.

**E3 — AGREE.** `X.md:23` does say "with Q_S := Q^c_S". Cosmetic: the NEW cites `X.md:23` twice; keep the second only.

**E4 — AMEND (pin).** The math is right. `X.md:22` is a blank line; $s:=s_0^{\rm r}$ is at `DIST12.md:13` (and
`X.md:23`). Cite the file the formula comes from.

OLD:

```
- **$d_1:=\min\{p_{\rm raw},2s+\lceil32t/\log n\rceil\}$** (`DIST12.md:25`) is
```

NEW:

```
- **$d_1:=\min\{p_{\rm raw},2s_0^{\rm r}+\lceil32t/\log n\rceil\}$** (`DIST12.md:25`, which writes $s$ for
  $s_0^{\rm r}=|\operatorname{supp}\beta^*|$, `DIST12.md:13`; Thm D's $s$ is only an upper bound for it) is
```

**E5 — AGREE.** It reads correctly in front of R1.

**E6 — AMEND (small).** Deleting the clause is right. The NEW should point to §3.3, where the values are fixed, and
include $c_D$, which is the third interface constant of (1.1).

OLD:

```
$M_0,n_0$ are increased, or the
  interface constants are replaced by larger ones that still hold. So
```

NEW:

```
or $M_0,n_0$ are increased. The interface
  constants are not moved: (1.1) is applied at the fixed values $M=M_E$, $M'=M_C$ and $c_D=g_0/(1+g_0)$ of §3.3
  (§6, Step 2). So
```

**E7 — AGREE.**

**E8 — AMEND (math).** "Larger-or-equal $M_0,n_0$" is right for $M_0$ and not provable for $n_0$. The final $n_0$ of
Thm A is the §1 threshold recomputed with the final exponent $c\le c_H$ (`ASSEMBLY.md:55–57, 103`). As $c$ decreases,
$\lceil6^{1/c}\rceil$ grows but $n_R(A,L,c)$ shrinks, so the two thresholds are not ordered. Sol's "larger thresholds"
(LC-8) is loose on this point. Nothing in the proof depends on it; the text should just not claim it.

OLD (l.314–315):

```
are the reader constants of [DIST] Thm A(i)
(`ASSEMBLY.md:52–58`; [DIST]:264–266).
```

NEW:

```
are the constants of the (A4) route of
`ASSEMBLY.md` §1 (l.52–58; [DIST]:264–266). [DIST] Thm A(i) states the same display with its final reader constants,
which also cover the sentence without (A4) (`ASSEMBLY.md:100–106, 192–195`). The final exponent is a minimum, so it is
at most $c_H$. The final $M_0$ is a maximum, so it is at least the $M_0$ here. The final $n_0$ is recomputed with the
final exponent and is not compared with $n_0^{\rm A}$ (as $c$ decreases, $\lceil6^{1/c}\rceil$ grows and $n_R(A,L,c)$
shrinks).
```

OLD (l.321–322):

```
gives the display of Thm D, with $c=c_H$ and the same $M_0$, for all $n\ge n_0^{\rm A}$
and all $M_0\le M\le\sqrt n/\log n$.
```

NEW:

```
gives the display of Thm D with its final reader constants (§6.3 (4)), for
all $n$ and $M$ above its own thresholds with $M\le\sqrt n/\log n$.
```

OLD (l.323–324):

```
So Thm D is also
Thm A(i) restricted to one fixed $M$.
```

NEW:

```
So Thm A(i),
restricted to one fixed $M$, also proves Thm D, with its constants in place of $(c_H,M_0)$. Thm D only asserts that
such constants exist.
```

**E11 — AMEND (wording; status word).** "never `lem:num`" does not parse on its own, and `X.md:164–166` is the
conditional law of $v$ ($\beta_S=b+Q_S/2$), not a variance. Sol's §6 verdict is VERIFIED-WITH-AMENDMENTS, so the row
should not say VERIFIED.

OLD:

```
the data-dependent $b=b_0s_y^2$ enters only through the sandwich $b_-\le b\le b_+$ on $\mathcal B_n$ (`X.md:94`, 146, 229)
```

NEW:

```
the numerator-to-posterior comparison uses the sandwich $b_-\le b\le b_+$ on $\mathcal B_n$ (`X.md:94`, 146, 229). The data-dependent $b=b_0s_y^2$ also enters the score ratios (`X.md:103–106, 124`) and the conditional law of $v$ (`X.md:164–166`); `lem:num` is never applied at it
```

OLD:

```
✓ (to be confirmed by the Sol check)
```

NEW:

```
✓ (Sol line check §6: the identity passes; LC-11 applied)
```

**E12 — AMEND (last sentence only).** "None of these lines is used by Thm D" is not true as written: §5 cites
l.151–152 (and R1 cites l.152), and l.78 lies inside the span [DIST]:74–80 of the consumes table. Replace the last
sentence of the Lead's new §2.3 paragraph:

Lead's NEW, last line: `None of these lines is used by Thm D.`

Replace with:

```
Thm D uses none of the changed lines, with one exception: §5 cites l.151–152 (T5-R4) for the exceptional-set
convention. Line 78 lies in the span [DIST]:74–80 of §1 but is commentary after the display.
```

The rest of E12 (table cell, paragraph, STATUS.md sentence) is Astra's and the Lead's remit; no objection.

---

## (c) What I read differently in LINECHECK_sol.md

1. **LC-5 is not the same choice as R1. "Merged" overstates it.** Sol's second replacement keeps Thm D's own convention:
   on $\{2\le p_{\rm ret}<p\}$ with non-constant $y$, use the ordinary posterior. Under that reading v0.1's D-3.1(c) and
   Step 5 are already correct and the statement of (1.1) suffices. R1 takes the other branch: it reads the mass as 1
   there, and R2–R4 pay for it with the joint bound. The two are consistent, because Sol's event is the [LS] §0 event
   and R1's first bullet shows it is a subset of $\mathfrak E_n$. So v0.2 proves LC-5's reading and more.
   **Recommendation: keep R1–R5.** The larger set is the common exceptional set of [DIST]:152 and of T-10, and the
   selection proofs need $p_{\rm ret}=p$ anyway, so Wave 2 keeps one convention. Record LC-5 in the response as:
   "first replacement adopted (E5); second replacement taken in the stronger form (R1), which contains Sol's event".
   No text change is needed for this.
2. **LC-8, "larger thresholds".** True for $M_0$, not for $n_0$ (see E8).
3. **LC-6.** The source's own (R-c) has the "smaller-or-equal" direction (`ASSEMBLY.md:39–41`). E6 drops the clause
   instead of reversing it. That is the better choice: the proof never moves an interface constant.
4. **Two stale pins Sol did not list (Astra's remit, found while checking E4 and (R-a)).**
   - PROOF.md:68: `[DIST]:23–25` → `[DIST]:24–26` (the "Reading of the master statements" paragraph).
   - PROOF.md:117: `X.md:22` → `X.md:23` ($s:=s_0^{\rm r}$; l.22 is blank).
5. **LC-4 and R3 agree.** R3 runs the proof of (1.1) "with $s_0^{\rm r}=|\operatorname{supp}\beta^*|$ (R-b)", which is the
   index E4 now prints in $d_1$.
