SCORE: 9.3/10

# Council R1, seat FABLE: Appendix B round-2 fix package (G1–G10)

Reviewed at branch `dept/theory-proofsfix2`, package commit b16b3686, against writing/main 05290403.
No BLOCKING and no MAJOR finding. Every new or changed sentence is mathematically correct, and the package applies
and builds cleanly. Two MINOR findings follow; neither changes a formula.

## Findings

R1-FABLE-1 [MINOR] `05d_design.tex` l.257 and l.266 (Lemma B.18 and its proof; not touched by the package) —
G4 now makes the statement of Proposition B.11 say that $K_\eta$, $N_\eta$ depend on
"$(\eta,\sz,A,\varphi_0,\mathsf B,g_0,c_{\rm bm})$ and on the fixed prior constants $a_0,b_0$". Lemma B.18 still says
"depending only on $(\eta,\sz,A,\mathbf c)$", and its proof (l.266) says of B.11's own constants "which depend only on
$(\eta,\sz,A,\mathbf c)$". After the edit that sentence no longer quotes B.11 as stated. This is the same loose
"depend only on" that G4 flags, one lemma downstream. Nothing is wrong mathematically, because $a_0,b_0$ are fixed.
— Fix: append "and on the fixed prior constants $a_0,b_0$" after `\mathbf c)$` at l.257 and at l.266 (2 substring
edits, no renumbering). The lists in `05f_proof_S.tex` l.78–79, l.103 and l.173–174 are about the model constants and
can stay; say so in one line of the G4 write-up, in place of "need no edit".

R1-FABLE-2 [MINOR] `PROOFS_FIXES_R2.md`, G5 table, reasons of rows b and e (and one clause of row o) — the rulings
are acceptable, but three stated reasons do not hold as written, and Writing can refute them from the tables.
- Row b says "none is a table glyph". $\theta$ is the Section 1 letter for standardised coefficients
  (`01_model.tex`, "We write $\theta$ for coefficients"; Table B1 row "$(S,\theta_S,v)$"). The rejection stands for a
  different reason: the proof of Lemma B.32 never uses the draw $\theta_S$, so the scalar $\theta$ has one meaning there.
- Row e keeps "$x_j:=j\log(2p)+\log n$" (`05h` l.867–869). $x_j$ is the exact Table B1 glyph for a coordinate of the
  row, so test (2) as stated catches it, just as it catches $d_1$ in row d (the proof of B.10 does not use $d_j$
  either). The two rows apply test (2) differently.
- Row o says "$\mathsf e$ throughout would be wrong, since (G2) uses the law of $e$". It would not be wrong:
  $\norm{P_T\mathsf e}^2=\norm{P_Te}^2$ identically. The real reason is cost (one sentence instead of many tokens).
— Fix (no tex change needed): reword the three reasons. For b: "local to the proof of B.32, which does not use the
draw $\theta_S$". For e: state that the tail arguments are kept because both proofs are fixed-design and contain no
row $x$, and that row d differs because the exact token $d_1$ occurs with its table meaning (05g l.606). For o: "one
sentence is cheaper than a token pass". Optional alternative for e: drop the subscript at l.867–869 ("Take
$x:=j\log(2p)+\log n$ for sets of size $j$"), 3 tokens, as (G2) of Lemma B.40 already does.

## Verdict per flag

- G1: OK. Both sentences are true. (a) With all columns retained, $p_{\rm ret}=p\ge n/2\ge\lfloor n/2\rfloor$, so
  $K=\lfloor n/2\rfloor$. (b) For $n\ge2\abs{\mathcal C}$, $K=p_{\rm ret}$, so every model of retained candidates is in
  $\Om$; the added sentence is Lemma B.25(a) (`lem:B-F2`: $d_j^2\ge\Sigma_{jj}/2>0$ for $n\ge N_0$, a.s.). Wording
  matches F17 (l.430).
- G2: OK. The new sentence states exactly what Lemma B.32 proves ($p=2$, $x\sim\Normal_2(0,I_2)$, $C_\beta<\sqrt2$,
  convergence in probability). It agrees with Remark B.17 ("not necessary … not sharp") and with 05g l.549–551.
- G3: OK. Markov with $K_\eta=C_{\rm E}/\eta$ gives level $\eta$ at every $n\ge n_{\rm fd}$ for every design meeting
  the hypotheses at that $n$ ($\sz\le K$ follows from $n\ge2\sz$). $n_{\rm fd}\ge c_{\rm bm}/(c_{\rm bm}-c_0)$ by (B.26).
- G4: OK for the five edits; see R1-FABLE-1 for the downstream lists. I recomputed the inputs of $C_{\rm E}$:
  $C_1(\sz,\mathsf B,a_0,b_0)$, $\bar\rho(\mathsf B)$, $\mathsf k_0,\mathsf k_{j_0}(\sz,A)$, $j_0(\sz,A)$, $C_t(A,g_0)$.
  No $\varphi_0$ and no $c_{\rm bm}$. $n_{\rm fd}$ uses all eight constants ($a_0$ through $\mathsf u_n$, $b_0$ through
  the last condition of (B.26)).
- G5: OK on all 19 rulings; see R1-FABLE-2 for three reason texts. The nine applied rows are correct and complete:
  no `\mathcal C`, `d_1` or bare `\E` remains in the edited proofs; $\mathcal W$, $d_{\rm tr}$, $b'_+$, $T_l$ are free
  in all section files and in `macros.tex`/`preamble.tex`; $b_+$ of B.10 (l.382–633) is untouched. The row-o sentence
  is correct ($u^\top P^\perp_{\one}e=u^\top e$ for $u\in\one^\perp$) and covers every mixed form in the proof of B.40
  (l.462, 468, 476, 493, 553, 587, 616). The row-i clause is accurate ($\mathsf d_S=\mu^\top(I-\mathsf M_S)\mu$ at l.434).
- G6: OK. B.36(b) gives the bound of B.37(c) without the factor 2 for $s_0\ge1$. Keeping two lemmas is the right call.
- G7: OK. The display uses (G1)–(G3) and $\sz+m^\sharp_n\le C_m\log n$ only.
- G8: OK (keep). $N^\circ_{\varepsilon/2}\ge N_{\varepsilon/2}(s)\ge c_\beta/\{c_\beta-c_0(s,A)\}$; the extra term is harmless.
- G9: OK.
- G10: OK. `eq:B-fd-split` is (B.27) in the build, and part (ii) follows from it plus $\mathbf 1_{\mathcal G}\mathsf L_0$.

## What I checked in detail

- Compile: copied the paper to `.rc_tmp/fable_seat/paper`, ran `apply_package.py … --with-lock`, then pdflatex,
  bibtex, pdflatex ×3. Result: 0 errors, 0 undefined references or citations, 0 overfull boxes, 100 pages. The
  brief's recipe (pdflatex ×2 after bibtex) leaves one "Label(s) may have changed" warning; a third pass clears it.
- Base build at 05290403 for comparison: all labels keep their numbers; only the page of (B.19) moves (87 → 86).
- Patch route (`patch -p1` of `paper_core.diff`, then `lock_03.diff`) gives files identical to the script route.
  Without `--with-lock`, `03_theory.tex` is byte-identical to 05290403. The script refuses an already patched copy
  (SHA-256 check). LOCK edits are separate (own diff, own flag, `LOCK_` fragments).
- Read in full, in the patched text: `03_theory.tex` l.236–256, l.415–460, l.520–575; `05c` l.140–198; `05d`
  l.244–269; `05f` l.70–108, l.164–176; `05g` l.178–201, l.535–631; `05h` l.56–140, l.326–356, l.400–500, l.596–640,
  l.776–1081 (all of Lemma B.42 and the proofs of B.11, B.12).
- Evidence of the G5 rejections: $\mathsf p_1,\mathsf p_2$ (05b l.177–184), $\mathsf g_n$ (05f l.179–184),
  $\mathsf h_k$ (05h l.191), $\mathcal A_n$ as a number (05g l.338–343); all as the package says.
