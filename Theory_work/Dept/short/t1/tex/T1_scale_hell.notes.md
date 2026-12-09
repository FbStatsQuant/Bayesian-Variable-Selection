# W4 notes: `T1_scale_hell.tex` (Lemmas `lem:B-scale`, `lem:B-hell`)

Source: `Manuscript/jrssb_draft/appendix/A0c_tools.tex` l.128–291. New: `Theory_work/Dept/short/t1/tex/T1_scale_hell.tex`.
Compiled with `measure.py`: **3 pages, 0 errors, 6 undefined references (labels outside the unit), 0 overfull boxes**.
Baseline (source l.128–291 compiled alone): 3 pages, 0 errors. Finer measure (pdftotext text lines on 3 pages):
166 → 149, i.e. about 2.45 pp → 2.3 pp.

## (a) Correspondence

| Item | Old (A0c) | New (T1_scale_hell) | Kind | Why the mathematics is unchanged |
|---|---|---|---|---|
| Setting paragraph | 128–139 | 1–11 | WRITING | Same objects and definitions ($\tilde y^{\rm r}$, $\mathsf T$, $\beta(\vartheta)$, $\hat\alpha$, $f^{\yr}$, $f^*$, $\tilde f^*$, $\Pi$); "deterministic $(a_\circ,\sigma_\circ)$" kept as the hypothesis |
| B-scale (a) Posterior | 144–146 | 16–17 | UNCHANGED | verbatim |
| B-scale (b) Intercept | 147–148 | 18–19 | UNCHANGED | verbatim |
| B-scale (c) Distance | 149–150 | 20–21 | UNCHANGED | verbatim |
| B-scale (d) Events | 151–152 | 22–23 | UNCHANGED | verbatim |
| B-scale (e) Truth (incl. A2–A6, A7′) | 153–157 | 24–28 | UNCHANGED | verbatim (A7′ clause kept, see (e) below) |
| B-scale (f) Original units | 158–159 | 29–30 | UNCHANGED | verbatim |
| B-scale closing sentence (unit noise) | 161–162 | 32–33 | UNCHANGED | verbatim |
| Proof (a) | 166–172 | 37–41 | WRITING | Same steps: $P^\perp_{\one}\tilde y^{\rm r}=P^\perp_{\one}\yr/\sigma_\circ\ne0$; same standardised data ⇒ same posterior by B-score(a),(g); B-score(h) gives the two response-scale draws, related by $\mathsf T$; $\mathsf T$ keeps $S$ ⇒ marginals |
| Proof (b) | 173–176 | 42–44 | WRITING | Same two identities, same computation |
| Proof (c) | 177–194 | 45–58 | WRITING | Same argument: substitution $y=a_\circ+\sigma_\circ u$ preserves the affinity and maps normals to normals; conditional laws via (b); Tonelli per $x$; same final display. The 4-line display `eq:B-hell-affine` is said in one sentence (label dropped, no citation anywhere in the repo) |
| Proof (d) | 195–197 | 59–61 | UNCHANGED | verbatim up to punctuation |
| Proof (e) | 198–201 | 62–66 | WRITING | Dropped the restatement $(\yr_i-a_\circ)/\sigma_\circ=$; same facts (noise law, independence, row-wise map, $b_j$ invariance, A2–A5 and A7′(a) depend on $x$ and support only) |
| Proof (f) | 202–204 | 67–68 | UNCHANGED | verbatim, two sentences joined |
| Closing remark | 207–211 | 70–71 | TANGENT + WRITING | Kept only the facts consumers use (A0i l.806–809, A0e l.44): design, $X$, $d_j$ unchanged; coded truth and signal become $\vartheta^*/\sigma_\circ$, $\mu/\sigma_\circ$ |
| B-hell (a) General target | 216–224 | 76–84 | UNCHANGED | verbatim (general $f^\dagger$, $\mu^\dagger$ Borel, any $\Px$) |
| B-hell (b) In-sample identity | 225–230 | 85–90 | UNCHANGED | verbatim, incl. "whether or not columns of $\supp\bstar$ have been removed" (ZC-11 rejected) |
| Proof (a): measurability | 234–235 | 94–95 | UNCHANGED | verbatim |
| Proof (a): affinity of two normal laws | 237–255 | 96–114 | WRITING | Same completing-the-square identity, same reason (leading coefficient, minimiser, minimum), same closed form (2-line align kept), same Tonelli integration; heading "Affinity of two normal laws" kept because A5_cor3 l.135 cites it by that name. No citation substituted (CITB item 1: no verified source) |
| Proof (a): pointwise bound | 257–268 | 115–124 | WRITING | Same split $1-\mathsf a_\sigma\mathsf a_\mu\le(1-\mathsf a_\sigma)+(1-\mathsf a_\mu)$, same $\mathsf a_\sigma\ge\mathsf a_\sigma^4=4\mathsf q/(1+\mathsf q)^2$, same $1-e^{-u}\le\min\{1,u\}$, same $\sigma^2+\sigma_\dagger^2\ge\sigma_\dagger^2$ (implicit in the last $\le$); the two bounds now share one display. "Uses neither the linearity of $\mu^\dagger$ nor the model equation" kept, and the remark's "$\E_x\Delta^2$ may be infinite; no condition on $\Px$" folded into it |
| Proof (b) | 270–286 | 125–138 | WRITING | Same steps: $X_j=P^\perp\Xr_j/d_j$, coordinate of $P^\perp\Xr b$, $P^\perp\Xr\beta(\vartheta)=\hat\mu$; model equation enters only via $\bar y^{\rm r}$ (kept: A4 part 1 l.142 relies on it); same $\Delta_i$ display, orthogonality, Pythagoras; same "whether or not removed" justification |
| Remark after B-hell | 289–290 | — | TANGENT | Cited `thm:th-dist` and `sec:B-proof-M` (removed branch, lead's correction); the only mathematical content ("needs no condition on $\Px$", "$\E_x\Delta^2$ may be infinite") moved into the last sentence of proof (a) |

## (b) Lines before → after (source lines, incl. blank lines)

| Item | Before | After |
|---|---|---|
| Setting paragraph | 13 | 12 |
| `lem:B-scale` statement | 23 | 22 |
| its proof | 41 | 34 |
| closing remark | 5 | 2 (+1 blank) |
| **B-scale total** (A0c 128–211 vs new 1–72) | **84** | **72** |
| `lem:B-hell` statement | 20 | 20 |
| its proof | 55 | 47 |
| remark | 2 (+1 blank) | 0 |
| **B-hell total** (A0c 212–291 vs new 73–139) | **80** | **67** |
| **Unit** | **164** | **139** |

The scale lemma is above the 60–65 target because its statement (a)–(f) and the setting are kept verbatim (Cor 2G, A0f,
A0i, A1 cite every letter); all cuts are in the proof and the remark. B-hell is at 67 against 62–66.

## (c) Removed, with reason

1. Closing remark of B-scale, sentences 1–2: "Only deterministic … never applied with $(\bar y^{\rm r},s_y)$ … the
   standardisation by $s_y$ is part of the definition of the posterior" — TANGENT; the hypothesis "deterministic, may
   depend on $n$ but not on the data" stays in the Setting, which is what the proofs rely on.
2. Display `eq:B-hell-affine` (4 lines) — replaced by one sentence stating the same invariance; label used only on the
   next lines of the same proof.
3. Proof (e): the restatement "$(\yr_i-a_\circ)/\sigma_\circ=$" — DUPLICATE of the definition.
4. Proof (a) of B-hell: the second separate display for $1-\mathsf a_\sigma$ merged with the one for $1-\mathsf a_\mu$;
   the intermediate "$1-4\mathsf q/(1+\mathsf q)^2=$" dropped (the value $4\mathsf q/(1+\mathsf q)^2$ of $\mathsf a_\sigma^4$
   is stated just before, so the equality $1-4\mathsf q/(1+\mathsf q)^2=(\mathsf q-1)^2/(\mathsf q+1)^2$ is one line of algebra).
5. Remark after B-hell — see the last table row (removed citations of `thm:th-dist`, `sec:B-proof-M`).

## (d) Labels

- Kept: `lem:B-scale`, `lem:B-hell`; lettering (a)–(f) and (a)–(b) unchanged.
- Dropped: `eq:B-hell-affine` (repo-wide grep: no use outside A0c's own proof).
- Created: none.
- Cited by the unit: `lem:B-score` ((a), (g), (h)), `eq:th-dens`, `eq:standardise`.

## (e) Every citation of the two lemmas elsewhere, checked

| Citing location | Cites | Still there, same letter and content? |
|---|---|---|
| A0b l.51, 116, 117 | B-scale (plug-in intercept; $a_\circ,\sigma_\circ,\tilde y^{\rm r},\mathsf T$; $f^{\yr}$, $\tilde f^*$, $\tilde\alpha,\tilde\beta,\tilde\sigma^2$) | yes, all defined in the Setting |
| A0b l.118, 119 | B-hell ($\mu^\dagger,\sigma_\dagger^2,f^\dagger,\Delta,\E_x$; $\bar\varepsilon$) | yes, (a) and (b) |
| A0d l.158 | B-hell(b) | yes |
| A0e l.44 | B-scale with $(\alpha^*,\sigs)$; $\mu$, $\vartheta^*$ scaled | yes (statement's last sentence; closing sentence on $\mu/\sigma_\circ$, $\vartheta^*/\sigma_\circ$) |
| A0f l.23 (R-d), l.69 | B-scale (events same for $\yr$ and $\tilde y^{\rm r}$) | yes, (d), (f) |
| A0f l.145–148 | B-scale (d), (f), (e) incl. A2–A6 | yes |
| A0h l.5, 317, 352 | B-hell(a), truncation $\min\{1,\cdot\}$ | yes (file being removed tonight) |
| A0i l.776, 779 | B-hell(a) with $f^\dagger=f^*$; B-hell(b) | yes |
| A0i l.796 | B-scale(f) bijection | yes |
| A0i l.805–809 | B-scale, (e), (d), (f); $\mu,\vartheta^*$ divided by $\sigs$ | yes (closing sentence kept) |
| A1 l.30, 51, 58, 60 | B-scale (f), (d), (e) | yes |
| A1 l.91, 113, 120, 122 | B-hell, (a), (b) | yes |
| A4 part 1 l.31 | both lemmas | yes |
| A4 part 1 l.51 | B-scale (a)–(d), (f), "proofs use no property of the law of the data" | yes; the proofs of (a)–(d), (f) are unchanged and use no law |
| A4 part 1 l.141–142 | B-hell(a) with $\mu^\dagger(x)=x^\top\beta$, $\sigma_\dagger=1$; (b) "whose proof uses only the model equation" | yes; sentence "the model equation enters only through $\bar y^{\rm r}$" kept |
| A4 part 2 l.508 | B-scale (a), (e) with $(\alpha,\sigma)$ | yes |
| A5 l.20, 135 | B-hell(a), "the identity for the affinity of two normal laws, no condition on the law of $x$" | yes; heading "Affinity of two normal laws" and "any law $\Px$" kept |

**Who uses B-hell(a) with a target that is not the truth** (lead's correction): Cor 2G, `A4_cor2g_part1.tex` l.141
($\mu^\dagger(x)=x^\top\beta$, $\beta=\bC/\sigC$, i.e. the reduced candidate-model target $\tilde f_0$); Cor 3,
`A5_cor3.tex` l.135 (the affinity identity with target $f_0$, mean $\alpha_{\Cc}+x^\top\bC$, variance $\sigC^2$). The
removed `A0h` (l.317) was the third. With the truth: A0i l.776, A1 l.113/122. Part (a) keeps its general target.

**Removed-branch citations** (`thm:th-select`, `thm:th-mis`, `cor:th-many`, `sec:B-proof-S`, `sec:B-proof-M`,
`thm:th-dist`): in A0c l.128–291 only l.289 (`thm:th-dist`, `sec:B-proof-M`), in the remark after B-hell — removed.
`lem:B-scale`, its setting and its remark cite none of them. The new unit cites none.

**A7′ clause in (e)**: kept. A7′(b) is used by Theorem 2 (`A2_thm2.tex` l.737, 764), and JOINT_CELL §3 row "A.3
invariance" makes §A.3 cite `lem:B-scale`; A0f Step 1 also cites (e) for the assumptions. In doubt, kept as instructed.

## (f) Doubts / source observations (not fixed)

1. B-scale (e) states that A6 and A7′ hold with the same constants; the proof shows $b_j$ invariance (A7′(b)) and that
   A2–A5, A7′(a) depend on $x$ and the support only, but leaves the A6 ratio $\Var(x^\top\tilde\beta)/\tilde\sigma^2
   =\Var(x^\top\bstar)/\sigs^2$ to the statement itself. It is immediate; A0f Step 1 writes it out. Kept as in the source. [Resolved 2026-12-09 by B5-F1: the proof of (e) now states the ratio, l.64–65.]
2. The Setting fixes $p_{\rm ret}\ge2$ and a non-constant $\yr$ (the proof domain $\mathcal P_n$ of A0b); unchanged.
3. None of the source's steps looked wrong.

## Changes after the checks (2026-12-09)

Fixes applied to `T1_scale_hell.tex` by the lead (pairs: `tex/fixes_cpb.py`; `git diff c0c60397 298f244f`). Line numbers are
those of the file as it stands now (139 lines; 137 when delivered). Every line reference of section (a), (b) above was
re-derived from this file on 2026-12-09.

| Line (now) | What changed | Source of the fix |
|---|---|---|
| 27–28 | (e): "each of Assumptions A2–A6 and A7$'$ that holds for the original problem holds with the same constants for the transformed problem" (was: "Assumptions A2–A6 and A7$'$ hold …"); one line added | Astra minor 8 |
| 49 | Proof of (c): "given $x$ the fitted density of the draw $\mathsf T(S,\vartheta,\sigma^2)$ built from $(\Xr,\yr)$ is that of …" (was: "the draw … has law …"): the Gaussian law is that of the fitted density | Astra minor 8 |
| 64–65 | Proof of (e): the ratio is stated, "$\Var(x^\top\tilde\beta)/\tilde\sigma^2=\Var(x^\top\bstar)/\sigs^2$ (Assumptions A6 and A7$'$(b))" (one line added). Doubt (f) 1 is settled | CHECK_F3 B5-F1 (recommended); Astra minor 8 |

Net effect: lines 28 to 63 moved down by 1, lines after 64 by 2 (137 → 139 lines).
