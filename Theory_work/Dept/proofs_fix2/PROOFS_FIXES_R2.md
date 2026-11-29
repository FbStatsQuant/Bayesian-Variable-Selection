# Appendix B round-2 flags (G1–G10): fix package

Lead-Q, Theory Dept. Branch `dept/theory-proofsfix2`. The inputs are read-only: writing/main @ **05290403**
(`Docs/Writing/reviews/PROOFS_FLAGS_R2.md`, `paper_smcbvs/sections/`; Section 3 = LOCK v1.0.2). The package follows
Lead-P's F1–F18 package (`../proofs_fix/`). Drafters (all at high effort): Fable-1 (Fable 5.2) drafted G1, G2, G8 and G10;
Fable-2 (Fable 5.2) drafted G5; Astra (Astra 6.2) drafted G3, G4, G6 and G7. The Lead integrated and checked every item.
Raw drafts with full rationale and line evidence are in `drafts/{fable1,fable2,astra}/NOTES.md`.

**Status:** DEFINITIVE — council PASS: R1 Fable 9.3 / Astra 9.4 / Neon 9.5 (fixes T1–T6, RESPONSE_R1.md); R2 (fix-only) Fable 9.6 / Astra 9.7 / Neon 9.8, 0 fatal; T1–T6 RESOLVED except Astra PARTIAL on T5 (explanation only: in G5(o) the two noise spellings agree in (G2) and the projected forms, while the Gaussian identity at 05h l.555 keeps the full noise $e$, as the paper does; see COUNCIL_R2/ASTRA.md).

## How to use this package

- **Primary route (Appendix B edits).** From the root of a fresh Writing checkout at 05290403, run
  `patch -p1 < tex/paper_core.diff`. It edits `05c_cited.tex`, `05d_design.tex`, `05g_proof_M.tex` and `05h_cited_proofs.tex`.
- **LOCK edits (only if HQ approves).** Then run `patch -p1 < tex/lock_03.diff`, which edits `03_theory.tex` (G1, G2).
- **Checked alternative.** On a fresh copy of the 05290403 sections run
  `python3 tex/apply_package.py SECTIONS_COPY [--with-lock]`. The script checks the SHA-256 of every target against
  05290403 before writing, prepares all edits in memory, and asserts that each OLD substring occurs exactly once in
  its line range. LOCK edits are applied only with `--with-lock`. Choose one route per copy.
- **Fragments.** `tex/fragments/` holds every edit with more than a token change. Each header names its target and
  base lines. The G5 token renames (rows a, d, j, p) have no fragment and are listed in the table under G5 and in
  `apply_package.py`.
- **Compile check.** The Lead built the paper in `.rc_tmp/lead/pkg/` with all edits, including LOCK. The build ran
  pdflatex, bibtex and pdflatex ×3, and gave 0 errors, 0 undefined references or citations, 0 overfull boxes and
  0 "labels may have changed" warnings. It has 100 pages, as at 05290403, and the lemma and equation numbers are
  unchanged. The patch route and the script route give identical files. No PDF is committed.
- No bibliography change. No new macro or package.

## Outcome table

| Flag | Outcome | Where | Drafter |
|---|---|---|---|
| G1 | **LOCK CHANGE** (both cap sentences now agree with F17) | 03_theory l.249; l.453–454 | Fable-1 |
| G2 | **LOCK CHANGE** (wording: "Some lower bound on $C_\beta$ … is needed"; lemma not strengthened) | 03_theory l.568–570 | Fable-1 |
| G3 | CORRECTED (closing sentence names $K_\eta=C_{\rm E}/\eta$, $N_\eta=n_{\rm fd}$) | 05h after l.1050 | Astra |
| G4 | CORRECTED (C_E: no $\varphi_0$, adds $a_0,b_0$; $n_{\rm fd}$, B.11, B.12, B.18: add $a_0,b_0$) | 05c l.177, l.183; 05d l.257, l.266; 05h l.833, l.837, l.1048–1049 | Astra |
| G5 | 9 of 19 rows taken: APPROVED c, d, n, p; AMENDED a, e, i, j, o; REJECTED b, f, g, h, k, l, m, q, r, s | 05g l.556–561; 05h (see table) | Fable-2 (q ruled by Lead) |
| G6 | KEEP separate (one clarifying phrase) | 05h l.136 | Astra |
| G7 | CORRECTED (reading aid "which does not use (2c)") | 05h l.892 | Astra, amended by Lead |
| G8 | KEEP (no edit) | none | Fable-1 |
| G9 | ACKNOWLEDGED (F4, F7, F8, F18 retained; G5(s) items added to the F18 list) | none | Lead |
| G10 | CONFIRMED ("the right side of (B.27)" is the intended reference) | none | Fable-1 |

---

## G1. Cap sentences in Section 3: LOCK CHANGE

Facts: $K:=\min(p,\lfloor n/2\rfloor)$ with $p$ the retained count (01_model l.38, l.67). In Section 3, $p$ is the
count before removal, and it equals the retained count with probability tending to one (03_theory l.39–43). F17 made
l.430 read "$K=\abs{\mathcal C}$ whenever all candidate columns are retained". The two companion sentences now say the same.

**(a) 03_theory.tex l.249.**
- Old: `When $p\ge n/2$ our cap $K=\lfloor n/2\rfloor$ is of order $n$, far larger`
- New: `When $p\ge n/2$ and all columns are retained, our cap $K=\lfloor n/2\rfloor$ is of order $n$, far larger`
- Why: the identity $K=\lfloor n/2\rfloor$ needs the retained count to be at least $\lfloor n/2\rfloor$. The flag's
  $p_{\rm ret}$ is not defined in Section 3, so F17's phrase is reused instead. Fragment `LOCK_03_G1_cap_comparison.tex`.

**(b) 03_theory.tex l.453–454** (l.452, ending "Once $n\ge2\abs{\mathcal C}$ the cap no longer binds,", is unchanged).
- Old: `so every candidate model has positive prior probability; \citet[remark~(c), p.~958]{SongLiang2015} likewise` /
  `do not claim their inclusion result under a binding cap.`
- New: `so every model of retained candidates has positive prior probability; \citet[remark~(c), p.~958]{SongLiang2015} likewise` /
  `do not claim their inclusion result under a binding cap. Under part~(a), almost surely, all candidates are retained` /
  `for all large $n$.`
- Why: a candidate that is constant in the sample is removed, and models containing it get no prior mass. The added
  sentence is proved in Appendix B (Lemma B.25(a), `lem:B-F2`, by the strong law: $\Var(x_{\mathcal C})$ is
  nonsingular, so no candidate is a.s. constant). It is placed last, so that "likewise" stays next to the cap clause.
  Fragment `LOCK_03_G1_cap_prior.tex`.

## G2. "The explicit threshold in (ii) is needed": LOCK CHANGE (wording)

- 03_theory.tex l.568–570. Old: `… rather than $\Sz$. The` / `explicit threshold in~(ii) is needed: with $\abs{\mathcal C}=2$ and one signal of size` /
  `$C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the posterior probability of the true model tends to zero.`
- New: `… rather than $\Sz$. Some` / `lower bound on $C_\beta$ in~(ii) is needed: with $\abs{\mathcal C}=2$ independent standard normal candidates and one` /
  `signal of size $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the posterior probability of the true model tends` /
  `to zero in probability (Lemma~\ref{lem:B-aux-below}).`
- Why: Lemma B.32 (05g l.555–568) proves that $\Pi(\Sz\mid\cdot)\to0$ in probability for $p=2$, $x\sim\Normal_2(0,I_2)$
  and $C_\beta<\sqrt2$. So every sufficient constant is at least $\sqrt2$. It says nothing about $C_{\rm sel}$ itself,
  which Remark B.17 calls "not necessary and … not sharp" ($C_{\rm sel}(1,1)\approx45.3$). Strengthening the lemma to
  match the old wording is therefore not available. The new sentence also states the design and the mode of
  convergence, and points to the lemma. F3 omitted the pointer only because it would have been a LOCK edit on its
  own. The sentence now matches 05g l.550–551 and Remark B.17. Fragment `LOCK_03_G2_lower_bound.tex`.

## G3. Proposition B.11: name $K_\eta$ and $N_\eta$: CORRECTED

The statement (05c l.173–178) asks for, at each $\eta$, a multiplier $K_\eta$ and an onset $N_\eta$ that hold at
each $n\ge N_\eta$ for every fixed design satisfying the hypotheses at that $n$, with
$N_\eta\ge c_{\rm bm}/\{c_{\rm bm}-c_0\}$. The proof gives Markov with $C_{\rm E}/\varepsilon$ at every
$n\ge n_{\rm fd}$, for every such design (l.1050). $n_{\rm fd}$ meets the ratio condition by (B.26). New sentence
inserted after 05h l.1050 (fragment `G3_05h_B11_close.tex`):

> Thus for each $\eta>0$ take $K_\eta=C_{\rm E}/\eta$ and $N_\eta=n_{\rm fd}$, so the bounds apply along the stated
> sequence from $\max\{n_{\rm s},N_\eta\}$.

This keeps the common onset $N_\eta$ separate from the first index $n_{\rm s}$ of the sequence, as the flag asks.

## G4. Dependence lists of $C_{\rm E}$ and $n_{\rm fd}$: CORRECTED

From the formula of $C_{\rm E}$ (05h l.1029–1032), its inputs are $C_1$, $\bar\rho$, $\mathsf k_0$, $\mathsf k_{j_0}$,
$j_0$ and $C_t$ (l.814–819, l.897–899). These involve $\sz, A, \mathsf B, g_0$ and the prior constants: $a_0$ through
the exponent $a_0+\frac12$, and $b_0$ through $b'_+=8b_0(\mathsf B+1)$ in $c_{\rm IG}$ (written $b_+$ at 05290403; renamed $b'_+$ by G5(j)). They do not involve
$\varphi_0$ or $c_{\rm bm}$. The onset $n_{\rm fd}$ (B.26) also uses $\varphi_0$ and $c_{\rm bm}$, $a_0$ (through
$\mathsf u_n$) and $b_0$ (last condition). 05h l.812 already says the constants may depend on $a_0,b_0$. The lists now
state this at every occurrence:

| Place | Old | New | Fragment |
|---|---|---|---|
| 05h l.833 ($n_{\rm fd}$) | `$(\sz,A,\mathsf B,\varphi_0,g_0,c_{\rm bm})$` | `$(\sz,A,\mathsf B,\varphi_0,g_0,c_{\rm bm},a_0,b_0)$` | `G4_05h_nfd.tex` |
| 05h l.837 (Lemma B.42, $C_{\rm E}$) | `$(\sz,A,\mathsf B,\varphi_0,g_0)$` | `$(\sz,A,\mathsf B,g_0,a_0,b_0)$` | `G4_05h_B42_multiplier.tex` |
| 05h l.1048–1049 (proof of B.11) | "Both $C_{\rm E}$ and $n_{\rm fd}$ depend only on $(\sz,A,\varphi_0,\mathsf B,g_0)$ and $c_{\rm bm}$, and $n_{\rm fd}\ge\dots$ by (B.26). Neither depends on the sequence:" | "Here $C_{\rm E}$ depends only on $(\sz,A,\mathsf B,g_0,a_0,b_0)$, and $n_{\rm fd}$ depends only on these constants, $\varphi_0$ and $c_{\rm bm}$. By (B.26), $n_{\rm fd}\ge\dots$. Neither $C_{\rm E}$ nor $n_{\rm fd}$ depends on the sequence:" | `G4_05h_B11_proof.tex` |
| 05c l.177 (statement of B.11) | "…$g_0,c_{\rm bm})$," | "…$g_0,c_{\rm bm})$ and on the fixed prior constants $a_0,b_0$," | `G4_05c_B11_constants.tex` |
| 05d l.257, l.266 (Lemma B.18 and its proof, which quote B.11) | "depend(ing) only on $(\eta,\sz,A,\mathbf c)$" | "… $(\eta,\sz,A,\mathbf c)$ and on the fixed prior constants $a_0,b_0$" | `G4_05d_B18_statement.tex`, `G4_05d_B18_proof.tex` |
| 05c l.183 (statement of B.12) | "…$c_{\rm bm},g_0)$," | "…$c_{\rm bm},g_0)$ and on the fixed prior constants $a_0,b_0$," | `G4_05c_B12_constants.tex` |

The statements of B.11 and B.12 change, but only in their dependence clauses. They are Appendix B text, not LOCK.
Lemma B.18 quotes the constants of B.11, so its list follows B.11 (R1 fix T1). The lists in 05f (l.78–79, l.101–103,
l.173–174) concern the model constants of Section 3 and need no edit: 01_model l.114 fixes $a_0=b_0=0.01$ throughout,
which covers the maxima over support sizes and the combined onsets there.

## G5. Rename bundle: ruling per row

The test (Fable-2, adopted by the Lead): a clash is **real** when (1) one symbol has two meanings in one statement or
proof; (2) an exact glyph of Tables B1–B4 is redefined as another object; or (3) Lemmas B.40 and B.42, whose proofs
share their notation, give one name two different values. Identical repeated definitions, proof-local tags, glyphs
that differ in form, and bound variables are not clashes, so those rows are rejected as churn. Test (2) has one recorded exception, the thresholds $x_k$, $x_{\abs S}$, $x_j$
kept in row e. Row d is not excepted: the proof of B.10 is a random-design proof in which the column s.d.s exist,
$d_1$ has its table meaning in B.32 (05g l.597–609), and the free $d_{\rm tr}$ is at hand. No row touches
Section 1, Section 3 or a LOCK symbol, so G5 contains **no LOCK CHANGE**. Every new symbol was checked by grep and is
free in all section files, `macros.tex` and `preamble.tex`.

| Row | Ruling | Reason (short; full evidence in drafts/fable2/NOTES.md) | Edits |
|---|---|---|---|
| a | AMEND: class $\mathcal C,\mathcal C_0\to\mathcal W,\mathcal W_0$; members $C_{a,u,r},C_k,C$ kept | $\mathcal C$ is the candidate set (Table B3), so the clash is real. The members are not table symbols, and the proof has no constant $C_\ast$. | 9 |
| b | REJECT | $\theta$ is the Section 1 / Table B1 letter (the draw $(S,\theta_S,v)$), but the statement and proof of B.32 never use $\theta_S$, so the scalar $\theta$ (05g l.604–630) has one meaning there. $\mathcal A_n$ and $\tau_n$ are local to that proof. The proposed $\mathsf p$ and $\mathsf g_n$ are already used (05b l.177–184, 05f l.179–185). | 0 |
| c | APPROVE (reworded, no new symbol) | $x_1$ is both the first row and the first coordinate in one sentence (05g l.556–558). The new wording states the generic law first, then the copies. | 2 |
| d | APPROVE: $d_1\to d_{\rm tr}$ in the proof of B.10 | $d_j$ is the sample s.d. (Table B1), used as such in B.32. | 9 |
| e | AMEND: write $X_j$ at 05h l.73–77; keep the tail arguments $x_k,x_{\abs S},x_j$ | "$x:=X_j$" (l.73) redefines the generic row (Table B1). The kept $x_k$, $x_{\abs S}$ (l.465–497) and $x_j$ (l.867–869) are the Table B1 glyph, so test (2) catches them. They stay as a recorded exception: each is the threshold of a union bound in a fixed-design lemma (B.40, B.42), defined in the step that uses it, and neither proof has a row $x$ or a coordinate of one. The proposed $\mathsf l$ / $t_j$ read worse or clash. | 3 |
| f | REJECT | $\phi$ is a bound variable (05h l.147–159, l.447–457), and the density $\phi$ never occurs in 05h. The proposed $\mathsf h$ is taken ($\mathsf h_k$). | 0 |
| g | REJECT | $\bar a_n:=a_0+n/2$ is the same definition, repeated at the head of each scope. | 0 |
| h | REJECT | The duplicated objects mean the same in both places, and merging would rewrite both proof openings. | 0 |
| i | AMEND: one clause at 05h l.977, no rename | The clash is real (ridge vs projection), but one clause "(formed here with $P_S$, not with $\mathsf M_S$ as in the proof of Lemma B.40)" fixes it at 1 edit instead of 17. | 1 |
| j | AMEND: $b_+\to b'_+$ in Lemma B.42 only; $b_-$ kept | The value differs from B.10 ($8b_0$ vs $3b_0$) and enters $C_{\rm E}$ (G4). $b_-=b_0/2$ in both proofs. | 7 |
| k | REJECT | The tags are proof-local and never cited across proofs. (G…) matches the events $\mathcal G$. | 0 |
| l | REJECT | $j_t$ is the same formula in the statement and in the proof that uses it. | 0 |
| m | REJECT | $\mathcal U_t$ and $\mathcal U$ differ in form and live in different proofs. The proposed $\mathcal M_{\rm u}$ would sit beside $\mathcal M_1,\dots,\mathcal M_4$. | 0 |
| n | APPROVE: chain $T_l$, $T_0=S$ | At $l=1$ the chain prints $S_0$, which is the true model three lines later (05h l.348–354). | 2 |
| o | AMEND: one sentence at 05h l.443 (the flag's second option, completed) | The converse of test (1): two spellings, $e$ and $\mathsf e=P^\perp_{\one}e$, in one display (l.587). The sentence states that they agree in the cross terms $e^\top\mu$, $e^\top(I-\mathsf M_S)\mu$. "$\mathsf e$ throughout" is also correct, since $P_T\mathsf e=P_Te$ pathwise, but it rewrites 13 lines (l.462–621); one sentence is cheaper. | 1 |
| p | APPROVE: $\E\to\E_e$ (8 places in the proof of B.42) | This makes B.40, B.42 and Table B3 agree. | 8 |
| q | REJECT (Lead; drafter marked it the weakest row) | $C_t$ and $C_T$ differ by case and sit in different proofs. Renaming is churn. | 0 |
| r | REJECT | $\mathsf w_j$ and $\mathsf w_S$ differ in index type, sit 750 lines apart, and neither is a table symbol. | 0 |
| s | REJECT; add the items to the F18 list | They are local letters scoped where used, which is the F18 treatment. | 0 |

Token edits (each OLD occurs exactly once on its line at 05290403; no line count changes). The lines of the prose
rows c, e, i, n and o are also given as whole-line fragments (`G5_*.tex`), and the Lead checked that they equal the
patched lines.

| Row | File | Lines | Old → new |
|---|---|---|---|
| a | 05h | 672, 673, 681, 685, 687, 690, 693, 696, 698 | `\mathcal C` → `\mathcal W`, `\mathcal C_0` → `\mathcal W_0` |
| c | 05g | 556, 561 | see `G5_05g_c_below_statement.tex` |
| d | 05h | 709, 711, 751, 754, 755, 757, 760 (×2), 764 | `d_1` → `d_{\rm tr}` |
| e | 05h | 73, 76, 77 | see `G5_05h_e_det_column.tex` |
| i | 05h | 977 | see `G5_05h_i_fd_lost_signal.tex` |
| j | 05h | 899 (×2), 904, 905 (×2), 910, 924 | `b_+` → `b'_+` |
| n | 05h | 348, 351 | see `G5_05h_n_conc_chain.tex` |
| o | 05h | 443 | see `G5_05h_o_core_noise.tex` |
| p | 05h | 896, 928, 930, 940, 956, 962, 1017, 1036 | `\E` → `\E_e` |

## G6. Lemmas B.36 and B.37 overlap: KEEP (one phrase)

The proof of B.37 already says "(b) is Lemma B.36(a) with $k=0$" and "(c) For $s_0\ge1$ this is Lemma B.36(b)"
(05h l.136–137), so the overlap is stated where it occurs. Merging would renumber the lemmas and change six
citations for no mathematical gain. One phrase records that B.36(b) is sharper (it has no factor 2). At 05h l.136,
"For $s_0\ge1$ this is" becomes "For $s_0\ge1$ the stronger bound without the factor $2$ follows from" (fragment
`G6_05h_B37_overlap.tex`). The retitle "Sums and tails of the prior weights" is kept.

## G7. Lemma B.42 Step 2, (2b) and (2c): CORRECTED (reading aid)

The display in (2b) (05h l.883–887) uses only (G1)–(G3) and the cutoff bound $\sz+m^\sharp_n\le C_m\log n$, and not
(2c). The upper bound of (2b) uses (2c). The lower bound of (2c) uses only the display at $J=\emptyset$. So there is
no circle. At 05h l.892, "the case $J=\emptyset$ of the display." becomes "the case $J=\emptyset$ of the display
in~(2b), which does not use~(2c)." (fragment `G7_05h_B42_lower.tex`). Astra drafted a longer pointer, and the Lead
shortened it to the flag's own wording. G5(k) is rejected, so the tags stay as they are.

## G8. Redundant onset term (proof of Theorem 3.3, Step 4): KEEP

Proposition B.11 gives $N_\eta\ge c_{\rm bm}/\{c_{\rm bm}-c_0(\sz,A)\}$ (05c l.178, via (B.26); now also explicit
through G3). Hence $N^\circ_{\varepsilon/2}\ge c_\beta/\{c_\beta-c_0(s,A)\}$, and the last term of $n'_\varepsilon$
(05f l.99) never changes the threshold. The text stays correct: an extra term in a maximum only raises a threshold,
and l.104–105 say so. It also lets Step 4 be read without tracing $N_\eta$ back to B.11, and no edit was asked. Keep.

## G9. Retained items: ACKNOWLEDGED

F4 stays appendix-only (Proposition B.22, retitled paragraph). F7, F8 and F18 are retained without a LOCK edit. The
local letters of G5(s) are added to the F18 list: $\mathsf q:=\sigma^2/\sigma^2_\dagger$; $\tau$ in B.35(b);
$\eta_1,\eta_2,\eta_n(d,\delta)$; $\mathcal A_T,\mathcal V_T,\rho_T,\bar\rho$; $C_A$; $C:=G_S+I$;
$\mathsf u_{n,t},\mathsf u_n$; the interval $I$; $F(v)$; $c$ in Remark B.17; $w_1,w_2$ in the proof of B.3. Rows b, f,
k, m, q and r join them.

## G10. Cross-reference in Lemma B.42(ii): CONFIRMED

`eq:B-fd-split` (05h l.1023–1026) is numbered (B.27) in the build. It is the bound
$\Pi\{S\not\supseteq J^{\rm samp}_n\}\le\mathbf 1_{\mathcal G^c}+\mathbf 1_{\mathcal G}\Pi\{\abs S>m^\sharp_n\}+\mathbf 1_{\mathcal G}\sum_{\mathcal U}\mathsf q(S)/\mathsf q(\Sz)$
for each noise vector, and "Take expectations" follows on l.1027. Part (ii) (l.1034–1035), "the right side of (B.27)
plus $\mathbf 1_{\mathcal G}\mathsf L_0$", is the intended reference. Under (BM), $J^{\rm samp}_n=\Sz$, and every
$S\ne\Sz$ in $\Om$ is large, lies in $\mathcal U$, or is $\Sz\cup J$ with $1\le\abs J\le m^\sharp_n$. Those last
models sum to at most $\mathsf L_0$. The step holds with the same $C_{\rm E}$. No edit.
