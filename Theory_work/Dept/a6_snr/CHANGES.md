# A6 → bounded signal-to-noise ratio (LOCK v1.1): change table (Lead-K, 2026-12-01)

Baseline: `dept/theory` @ `8639d450`. Branch: `dept/theory-a6snr`. Paper baseline for the fragments: `writing/main` @
`0fd2cb7c` (never edited). Review the proofs with `git diff 8639d450 -- Theory_work/Dept/wave2 Theory_work/Dept/wave1_plan`.

**Status: council review pending.**

## 1. What changes, in one paragraph

Old A6: a fixed $\bar b$ with $b_j\le\bar b$ for every $j$. New A6: a fixed $\bar\kappa$ with
$\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$. The proofs used A6 only to produce two design inequalities: the
energy bound (E) $\|\mu\|^2\le nM_E$ and the coefficient cost (C) $\|\theta^*\|^2\le nM_C$. `BRIDGE.md` produces both
from the new A6. On the density route (Thm D, Cor M1(i)) this needs one new design event, the signal event
$\mathcal E_0$ (probability of failure $\le e^{-c_1n/L^4}$), and gives $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$. On the
selection route (Thm S, Cor S1, Cor M1(ii)) the new A6 and A7′(a) give back the old A6 with
$\bar b=\sqrt{\bar\kappa}/\varphi$, so nothing else changes. No conclusion of any theorem changes. A2, A7′(b), $b_{\min}$
and $C_{\rm sel}$ are unchanged. The candidate-problem A6 of Cor M1 is now inherited from the full-model A1 and A6.

## 2. New files (`Theory_work/Dept/a6_snr/`)

| File | Content |
|---|---|
| `BRIDGE.md` (v0.2) | Lemma BR = L-DES (P$^+$) and (iv)′ (density route); Lemma BS (selection route); table of constants; sharpness example |
| `AUDIT.md`, `AUDIT_ASTRA.md` | dependency audit of every use of $\bar b$ / A6 (two independent passes; no blocker) |
| `LINECHECK_ASTRA.md` | Astra's line check of the bridge and of the edited proofs: VERIFIED-WITH-AMENDMENT, findings F1–F9 (§6 below) |
| `A6_REVIEW_2026-12-01.md` | input record (HQ adviser review; basis of the owner decision) |
| `gauss/GAUSS_*.md` | input records for the wording changes G-a, G-b |
| `gauss/COUNTEREXAMPLE_CHECK.md`, `gauss/COUNTEREXAMPLE_CHECK_ASTRA.md`, `gauss/gc_sim.py` | G-c: two independent line checks of the unequal-variance counterexample (verdict TRUE) and a sanity simulation. **A checked note only: not lock text, not paper text** |
| `tex/` | paper fragments, `apply_package.py`, `paper_core.diff`, `lock_03.diff` (§5 below) |
| `CHANGES.md` | this file |

## 3. Changed files (diff from `8639d450`)

| File | Change | Kind |
|---|---|---|
| `wave1_plan/LOCKED_STATEMENTS.md` | **LOCK v1.1.** Title, status and change history (v1.0.2 and v1.0.3 recorded as already approved, with their F16, F17, G2 wordings entered). **A6** statement, plain English, relation to bounded effects, change note. §1a table: A6 column and note. Thm D and Thm S note 5: $\bar b\to\bar\kappa$ in the constant lists. Thm D note (1): the source theorem has one $n_0$ only on the bounded-effects sub-class. Cor S1 nesting note: old effect conditions imply the new ones. **Cor M1 parenthetical: the candidate A6 is inherited** (consequential). §3: the old bounded-effects form is now the supplement remark. **G-a**: remark after A9′. **G-b**: plain English of A9′, of Thm M, of Cor M1; Cor M1 note (3) | LOCK CHANGE |
| `wave2/shared/L-DES.md` (v1.1) | New signal event $\mathcal E_0$ and $\mathcal E^+_{\rm des}(q)=\mathcal E_{\rm des}(q)\cap\mathcal E_0$. New item (P$^+$): $P(\mathcal E_0^c)\le e^{-c_1n/L^4}$, $P\{\mathcal E^+_{\rm des}(q)^c\}\le(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}$, needs $s_0\le q'$. Item (iv) replaced by (iv)′: (E; $2\bar\kappa$) on $\mathcal E_0$ and (C; $16\bar\kappa/c_\psi$) on $\mathcal E^+_{\rm des}(q)$ under A5. Crosswalk and §4 heading: (P$^+$) and (iv)′ are proved in BRIDGE Lemma BR; B1(c) is no longer used on the density route | proof change |
| `wave2/D/PROOF.md` (v1.1) | Constants $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$; $c_H$, $M_0$ depend on $(s,A,L,c_\psi,\bar\kappa)$. Design event $\mathcal E^+_{\rm des}(q_n(M))$ in §§5–6. Step 0: scaling keeps the ratio and the event $\mathcal E_0$. Step 4: uses (P$^+$) and (iv)′, $s_0\le q_n$, bound $(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$. Crosswalk row, §6.3 (4) and §6.4: the reader theorem [DIST] Thm A(i) is stated for the old A6 and covers only that sub-class; no ordering of constants is claimed. Lock line references refreshed | proof change |
| `wave2/shared/L-FLOOR.md` | v1.1 note; $\bar b:=\sqrt{\bar\kappa}/\varphi$ under Constants; first sentence of Step 2 (ii) derives $b_j\le\bar b$ from A6 and A7′(a) (Lemma BS); constant list; crosswalk sentence. No event, bound or step changes | proof change (one step added) |
| `wave2/S/PROOF.md` | Step 0: one clause on scaling of the ratio. Step 1: $\bar b:=\sqrt{\bar\kappa}/\varphi$, $M_E=2s^2\bar\kappa/\varphi^2$. Constant lists $\bar b\to\bar\kappa$. Lock line references refreshed. No event changes (still $\mathcal E_{\rm des}(q_n)$ and $4p$) | constants only |
| `wave2/M/PROOF.md` | Cor M1 statement quote synced with the lock (candidate A6 inherited; G2 wording). Lemma R-M1(e): new proof that the candidate A6 follows from the full-model A1 and A6 with the same $\bar\kappa$. "Consumes" rows: the pinned Thm D / Thm S are the old-A6 records; Cor M1 invokes the v1.1 versions. Threshold citation | proof change (one lemma part added) |
| `wave2/shared/L-SCALE.md` | item 5: the ratio $\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$ is unchanged by affine scaling | one sentence |
| `wave1_plan/MASTER_PROOF_PLAN.md` | one dated v1.1 note at the top; the locked plan text is untouched | note |
| `wave1_plan/TRANSCRIPTION_CHECKLIST.md` | bracketed v1.1 notes in T-14, T-25, T-29 | note |

Not changed: Thm M proof (uses A8 only), `L-SCORE`, `L-WINDOW`, every Wave 3 source file (historical; they keep the old
A6 and are cited only for the abstract interfaces (E), (C)).

## 4. Lock text, old and new

**A6.**
- OLD (v1.0–v1.0.3): "**A6 (Bounded effects).** There is a fixed $\bar b>0$ with
  $b_j=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*\le\bar b$ for every $j$."
- NEW (v1.1): "**A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with
  $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$."

**Cor M1 parenthetical (consequence of the new A6).**
- OLD: "(A4 and A5 are inherited from the full-design A4, A5 when those hold; A6 and A7′ are not, since
  $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ in units of $\sigma_{\mathcal C}$)"
- NEW: "(A4 and A5 are inherited from the full-design A4, A5 when those hold, and A6 from the full-model A1 and A6, with
  the same $\bar\kappa$, since then $\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\operatorname{Var}(x^\top\beta^*)$ and
  $\sigma^2_{\mathcal C}\ge\sigma_*^2$; A7′ is not, since its floor is anchored at $S_0^{\mathcal C}$ and its effects are those
  of $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, in units of $\sigma_{\mathcal C}$; v1.1)"

**G-a (remark after A9′).**
- OLD: "(Without nonsingularity, $\beta^{\mathcal C}$ is not unique and the equivalence fails: Plan Council R1, NEON-2.)"
- NEW: "(Without nonsingularity the best linear predictor from the candidates and its residual are still unique, as
  random variables; only the coefficients (the intercept and $\beta^{\mathcal C}$), and hence the support
  $S_0^{\mathcal C}$, are not unique and would need a convention. Plan Council R1, NEON-2; wording corrected at v1.1,
  G-a: the earlier text said "the equivalence fails", which was too broad.)" The preceding sentence also gains
  "; joint Gaussianity is sufficient, not necessary".

**G-b (prose).**
- A9′ plain English. OLD: "given the measured candidates, the response is still Gaussian and linear. Only the
  coefficients and the noise variance change." NEW: "the candidates leave normal noise of constant variance. Given the
  measured candidates, the response is a linear function of them plus normal noise whose variance does not depend on
  them. Compared with A1, only the coefficients and the noise variance change." plus a new paragraph "What it does and
  does not require": A9′ does **not** ask the predictors to be jointly Gaussian, exactly or approximately.
- Thm M plain English, added: "The limit is the best Gaussian linear approximation. It may differ from the true
  conditional law of the response: the theorem claims neither recovery of that law nor calibrated uncertainty."
- Cor M1 plain English: "leave Gaussian noise behind" → "leave normal noise of constant variance behind (A9′)".
- Cor M1 note (3). OLD: "The Grünwald–van Ommen sentence (why the high-dimensional result needs A9′ and Thm M does not)
  stays between Thm M and A9′." NEW: Grünwald and van Ommen are cited as **related work**; an analogy; not a result
  about this posterior or about many candidates; not cited as the reason why the high-dimensional result needs A9′.

A1 and A9′ themselves are unchanged. No theorem statement and no proof changes for G-a or G-b. **No paper fragment** is
produced for G-a or G-b (Writing rewords the prose; one site to check is `03_theory.tex` l.574, "leave Gaussian noise
behind").

## 5. Paper package (`tex/`)

Format of `proofs_fix2/tex/`. `python3 apply_package.py SECTIONS_DIR --with-lock` on a **copy** of `sections/` at
`0fd2cb7c`. The script checks the SHA-256 of every target before it writes, and refuses a second run.

- **LOCK CHANGE (Section 3, `03_theory.tex`; `lock_03.diff`; 7 edits):** `LOCK_03_A6_statement.tex` (l.206–208),
  `LOCK_03_A6_words.tex` (l.210–212), `LOCK_03_A6_fair.tex` (l.214–218), `LOCK_03_A6_use.tex` (l.220–223),
  `LOCK_03_A6_inherited.tex` (l.567–569), and two token edits $\bar b\to\bar\kappa$ in the constant lists of
  Theorem `thm:th-dist` (l.229) and of Theorem `thm:th-select` (l.355). The label `a:th-bs` is kept.
- **Appendix B (`paper_core.diff`; 44 edits in 8 files):**
  - `05a_notation.tex`: table rows ($\bar\kappa$; $\mathcal E_0$, $\mathcal E^+_{\rm des}$; $M_E$, $M_C$, $M^{\rm sel}_E$).
  - `05b_tools.tex`: scaling keeps the ratio.
  - `05c_cited.tex`: definition of $\mathcal E_0$, $\mathcal E^+_{\rm des}(q)$; Proposition `prop:B-conc`(b) restated.
  - `05h_cited_proofs.tex`: new proof of Proposition `prop:B-conc`(b) (new label `eq:B-aux-signal`).
  - `05d_design.tex`: constants; Lemma `lem:B-des` (P$^+$), (iv) and their proofs; Lemma `lem:B-floor`: (E; $M^{\rm sel}_E$)
    and Step 2 (the bound $b_j\le\sqrt{\bar\kappa}/\varphi$).
  - `05e_proof_D.tex`: constants; $\mathcal E^M_{\rm des}:=\mathcal E^+_{\rm des}(q_n(M))$; Steps 0, 4, 5.
  - `05f_proof_S.tex`: $M_E\to M^{\rm sel}_E$ and $\bar b\to\bar\kappa$ in constant lists.
  - `05g_proof_M.tex`: Lemma `lem:B-red`(e) and its proof (candidate A6 inherited).
- **One notational choice.** The paper had one symbol $M_E$ with one value. It now has two energy constants: $M_E=2\bar\kappa$
  (density route) and $M^{\rm sel}_E=2s^2\bar\kappa/\varphi^2$ (selection route), so that no symbol has two values.
- **Build.** Patched copy under `.rc_tmp/` (TeX Live, `latexmk -pdf`): **0 errors, 0 undefined references or citations,
  0 multiply defined labels, 0 overfull boxes, 0 underfull boxes; 102 pages** (baseline at `0fd2cb7c`: 100 pages, also
  clean). One display in `05e_proof_D.tex` Step 4 is set as `multline*` because the new bound would overfill the line by
  2.8pt. No PDF is committed.
- **Notes for Writing.** (i) `05g_proof_M.tex` l.343–349 uses a local $\bar\varkappa$ in the proof of Theorem M; it is
  unrelated to the new $\bar\kappa$ and is left as it is. (ii) Intro, abstract and Section 6 prose that says "bounded
  effects" is outside this package. (iii) G-b prose, see §4.

## 6. Astra line-check findings and what was done (`LINECHECK_ASTRA.md`)

All nine were fixed before council. Each fix was drafted by the Lead from Astra's proposed correction.

| # | Level | Finding | Fix |
|---|---|---|---|
| F1 | SHOULD-FIX | D Step 4 wrote $s_0\le s\le q_n$; false when $s>p$ | $s_0\le\min\{p,\lceil C_qM\log n\rceil\}=q_n$ (D Step 4; BRIDGE; paper (P$^+$)) |
| F2 | SHOULD-FIX | unsupported ordering between the reader theorem's constants and the new ones | removed (D §6.3 (4), §6.4; lock Thm D note (1)) |
| F3 | SHOULD-FIX | "$n_R$ unchanged" | the function $n_R(A,L,c)$ is unchanged; it is used at the new $c_H$ (BRIDGE table) |
| F4 | MINOR | Lemma X line citations; one list of selection constants | corrected; two lists (BRIDGE) |
| F5 | MINOR | sharpness example underspecified; event notation in L-DES and D §§5–6 | example written out; $\mathcal E^+_{\rm des}$ kept throughout |
| F6 | MINOR | $s=0$ in "old A6 implies new A6" | "(any $\bar\kappa>0$ if $s=0$)" (lock, D) |
| F7 | MINOR | stale lock line references | refreshed (D, S, M) |
| F8 | SHOULD-FIX | M quoted the pre-G2 remark; "consumes" rows did not separate the old pins from the v1.1 versions | fixed (M; L-DES §4 heading) |
| F9 | MINOR | G-a: the intercept is also not unique; Thm M wording; units of $\beta^{\mathcal C}$ | fixed (lock; M Lemma R-M1(e)) |

## 7. Council record

Pending.
