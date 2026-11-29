# Appendix B (Proofs): flags after integrating the F1–F18 fix package

These flags come from integrating Theory's fix package and from feedback round 2 (see PROOFS_R2.md). None was fixed in the paper, except the one cross-reference recorded in G10. The mathematics stays as Theory delivered it.

- **Scope of the rule.** Symbol renames inside the delivered proof text are listed here. They are not applied, because they change proof text. The lead adopted only headings, linking sentences, cross-references, notation-table rows and typesetting.
- **Numbering.** Labels are given by their numbers in the current build (100 pages; Appendix B is pp. 49–100, and B.8 is pp. 83–100). Source lines refer to the section files at the current state.
- **BLOCKING** marks a flag that blocks journal submission. No flag blocks the build or this integration.

## G1. Section 3: two cap sentences still assume that every candidate is retained. BLOCKING (for submission; one-line wording)

F17 qualified the cap sentence of the candidate-set assumption (03_theory.tex l.430: "$K=\abs{\mathcal C}$ whenever all candidate columns are retained"). Two nearby sentences were not qualified.

- **l.452–453 ("What it is used for").** "Once $n\ge2\abs{\mathcal C}$ the cap no longer binds, so every candidate model has positive prior probability." A candidate that is constant in the sample is removed, and every model that contains it has posterior mass zero. Proposed: "Once $n\ge2\abs{\mathcal C}$ the cap no longer binds, so every model of retained candidates has positive prior probability; under Assumption A8(a) all candidates are retained for all large $n$ almost surely."
- **l.249 (comparison with Song and Liang).** "When $p\ge n/2$ our cap $K=\lfloor n/2\rfloor$ is of order $n$." With removed columns the cap is formed from the retained count. Proposed: "When $p_{\rm ret}\ge\lfloor n/2\rfloor$ …".

Both sentences are Section 3 text. Section 3 now equals LOCK v1.0.2, so they are left for HQ and Theory. Raised by both reviewers (Astra AS-1, Fable FB-18).

## G2. Section 3: "The explicit threshold in (ii) is needed" says more than Lemma B.32 shows. Not blocking (wording)

03_theory.tex l.568–570. Lemma B.32 shows that some lower bound on $C_\beta$ is needed: a constant below $\sqrt2$ is not sufficient. It does not show that the threshold $C_{\rm sel}$ itself is needed; for example, $C_{\rm sel}(1,1)=4\sqrt{128}\approx45.3$. Remark B.17 and the paragraph before Lemma B.32 already say this correctly. Proposed: "A lower bound on $C_\beta$ is needed: with $\abs{\mathcal C}=2$ …". The package's F3 answer reads the sentence in the weak sense and keeps it, so this is a wording decision for Theory. (Fable FB-19.)

## G3. Proposition B.11: the proof does not name $K_\eta$ and $N_\eta$. Not blocking

The statement gives a common multiplier $K_\eta$ and onset $N_\eta$, which Lemma B.18 and Step 3 of the proof of Theorem 3.3 use by name. The proof (end of B.8, "Proof of Proposition B.11") works with $K_\varepsilon=C_{\rm E}/\varepsilon$ and the threshold $\max\{n_{\rm s},n_{\rm fd}\}$. Its last sentence shows that $n_{\rm fd}$ serves for every design that meets the hypotheses at that $n$, but it never writes the identification. Proposed closing sentence: "Take $K_\eta=C_{\rm E}/\eta$ and $N_\eta=n_{\rm fd}$; along the stated sequence the bounds apply from $\max\{n_{\rm s},N_\eta\}$." This distinguishes the common onset from the first index of the sequence. (Integration adviser, item B1; Astra AS-3, second half.)

## G4. Dependence lists of $C_{\rm E}$ and $n_{\rm fd}$. Not blocking

Lemma B.42 and the proof of Proposition B.11 say that $C_{\rm E}$ depends only on $(\sz,A,\mathsf B,\varphi_0,g_0)$. By its formula (just before part (ii) of the proof of Lemma B.42), $C_{\rm E}$ does not involve $\varphi_0$. It does involve the fixed prior constants $a_0,b_0$, through $C_1$ ($c_{\rm IG}$ and the exponent $a_0+\frac12$). The "Notation of the proof" paragraph before Lemma B.42 records the $a_0,b_0$ dependence, but the proof of Proposition B.11 and the statement of B.11 repeat "depend only on …" without it. Proposed: add "(and on the fixed prior constants $a_0,b_0$)". Nothing is wrong, because $a_0,b_0$ are fixed throughout. (Fable FB-20.)

## G5. Notation in the new text: clashes and double definitions. Not blocking; recommended as one bundled rename

Each item is declared locally, so none is an error. Together they break the rule "one symbol, one meaning" that Tables B1–B4 enforce elsewhere. The renames are mechanical. If Theory approves them, Writing can apply them in one pass and line-check them.

| # | Where (current build) | Clash | Proposed |
|---|---|---|---|
| a | Lemma B.41 proof (05h l.673–702) | $\mathcal C$, $\mathcal C_0$ are a class of sets (members $C_{a,u,r}$, $C_k$, $C$); $\mathcal C$ is the candidate set (Table B3), and $C_\ast$ are constants | $\mathcal W$, $\mathcal W_0$; $W_{a,u,r}$, $W_k$, $W$ |
| b | Lemma B.32 (05g l.604–617) | $\theta$ (standardised coefficients, Table B1); $\mathcal A_n$ is an event here but a number at 05g l.338–343; $\tau_n$ (calibration tier $\tau$, Section 1) | $\mathsf p$; $\mathcal G_n$ (or $\mathcal E^{\rm corr}_n$); $\mathsf g_n$ |
| c | Lemma B.32 (05g l.556 ff.) | $x_1$ is the first sampled row, then the first coordinate, in one sentence | state the generic law first, then the i.i.d. copies |
| d | Proof of Lemma B.40, Step 7 (05h l.709–765) | $d_1:=\min\{p,2\sz+j_t\}$; $d_j$ is the sample s.d. of column $j$ (and $d_1$ is used in that sense in Lemma B.32) | $d_{\rm tr}$ |
| e | 05h l.465, 467, 499; l.867–869; l.73 | $x_k$, $x_{\abs S}$, $x_j$ are real tail arguments; $x_j$ is a coordinate of $x$. At l.73, "$x:=X_j$" makes $x$ a column again, which F5 removed from Section 1 | $\mathsf l_k$, $\mathsf l_{\abs S}$, $\mathsf l_j$ (or $t_j$); write $X_j$ at l.73–77 |
| f | Lemma B.38, Step 1 of Lemma B.40 | $\phi$, $\hat\phi$, $\phi'$ are coefficient vectors; $\phi$ is the normal density (Table B1), and the glyph is close to the floor $\varphi$ | $\mathsf h$, $\hat{\mathsf h}$, $\mathsf h'$ |
| g | 05h l.163, 383, 797 | $\bar a_n:=a_0+n/2$ is defined three times | keep l.163, refer back |
| h | 05h l.430–440 and l.794–812 | $\mathsf e$, $\mathsf y$, $\hat b$, $\mathsf Q_S$, $\mathsf q(S)$, $P_S$, $\mathsf f$ and the null-event sentence are defined twice, in the same words (Lemma B.38 also writes $P_T$ for $P_{X_T}$) | define once, before Lemma B.40, and refer back in Lemma B.42 (keep "for every $S$, not only $S\in\Om$") |
| i | 05h l.434 and l.977 | $\mathsf d_S$ is $\mu^\top(I-\mathsf M_S)\mu$ in Lemma B.40 and $\norm{(I-P_S)\mu}^2$ in Lemma B.42; the first can be positive when the second is zero | $\mathsf d^{\rm ridge}_S$, $\mathsf d^{\rm proj}_S$ |
| j | 05h l.382 and l.899 | $b_+=3b_0(\mathsf B+1)$ in B.10, $b_+=8b_0(\mathsf B+1)$ in Lemma B.42 | $b'_\pm$ in Lemma B.42 |
| k | 05h l.467–472 and l.856–864 | tags (G1)–(G3) and (G1)–(G4), and (2a)–(2c), label different events in Lemmas B.40 and B.42 | (N1)–(N4) in Lemma B.42 |
| l | 05h l.418 and l.709 | $j_t$ is defined twice | "With $j_t$ as in Lemma B.40, …" |
| m | 05h l.418 and l.1007 | $\mathcal U_t$ is a set of draws, and $\mathcal U$ a set of models | $\mathcal M_{\rm u}$ |
| n | B.9(f) proof (05h l.348–351) | the chain $S_l$ starts at an arbitrary $S$, so $S_{l-1}$ at the first step reads $S_0$, the true support, which keeps its usual meaning four lines later | $T_0=S$, $T_l=T_{l-1}\cup\{j_l\}$ |
| o | Lemma B.40, event list and Steps 2, 5, 6 | $e$ and $\mathsf e$ are mixed in the same quadratic forms; the values agree, because the ranges lie in $\one^\perp$ | use $\mathsf e$ throughout, or say once that $e$ may be replaced by $\mathsf e$ |
| p | B.8 | expectations over the noise are written both $\E_e$ and $\E$ (Table B3 now lists $\E_e$) | $\E_e$ throughout |
| q | 05h l.818 and Proposition B.10 | $C_t$ beside $C_T$ (case only); $C_t$ reads as depending on the $t$ of B.10 | another letter |
| r | 05h l.208 and l.981 | $\mathsf w_j$ (B.9) and $\mathsf w_S$ (Lemma B.42) | distinct letters |
| s | minor local letters | $\mathsf q:=\sigma^2/\sigma_\dagger^2$ (B.4 proof) against $\mathsf q(S)$; $\tau$ in Lemma B.35(b) against the tier $\tau$; $\eta_1,\eta_2,\eta_n(d,\delta)$ against the level $\eta$; $\mathcal A_T$, $\mathcal V_T$ (Section 1 grid set $\mathcal V$), $\rho_T$, $\bar\rho$ against $\rho^2_S$; $C_A$ beside $\mathsf c_A$; $C:=G_S+I$; $\mathsf u_{n,t}$ and $\mathsf u_n$; $I$ as an interval beside the identity matrix; $F(v)$ against the log score $F$; $c$ in Remark B.17 against the window $c$; $w_1,w_2$ as variances (B.3 proof) against $w(k)$ | for the F18 list; only the first is worth a rename ($\mathsf q_\sigma$) |

Sources: Fable FB-1 to FB-8; Astra AS-2, AS-4, AS-5, AS-6 (last part), AS-7; integration adviser, items B2 and B3.

## G6. Lemmas B.36 and B.37 overlap. Not blocking

Lemma B.37(b) is Lemma B.36(a) at $k=0$, and B.37(c) is B.36(b) extended to $s_0=0$. Proposed: one lemma "Prior weights" with items (a)–(e) and one proof. In the meantime B.37 is retitled "Sums and tails of the prior weights" (typesetting). Citations to update if merged: six places in the proofs of B.10 and Lemma B.42. (Fable FB-13.)

## G7. Lemma B.42, Step 2: (2b) and (2c) cite each other. Not blocking (reading aid)

(2b) cites (2c) for its upper bound, and (2c) cites the case $J=\emptyset$ of the display in (2b). There is no circle, because (2c) uses only the lower bound, but it reads like one. Proposed: add "(the display does not use (2c))", or prove the items in the order (2a), lower bound of (2b), (2c), upper bound of (2b). (Fable FB-16.)

## G8. Redundant onset term in the proof of Theorem 3.3. Not blocking (no edit asked)

Proposition B.11 now gives $N_\eta\ge c_{\rm bm}/(c_{\rm bm}-c_0)$, so the last term of $n'_\varepsilon$ in Step 4 of the proof of Theorem 3.3, and the three sentences that explain it, are redundant but still correct. (Fable FB-12, note.)

## G9. Retained as Theory recommends: F4, F7, F8, F18

No action. F4 stays appendix-only (Proposition B.22, retitled paragraph). F7, F8 and F18 are retained without a LOCK edit. The new local clashes from B.8 are listed in G5, so they can be added to the F18 list if Theory wishes.

## G10. Cross-reference corrected in Lemma B.42(ii), for Theory to confirm. Not blocking

In part (ii) of the proof of Lemma B.42, "the right side of the last display" pointed to the formula that defines $C_{\rm E}$. The intended object is the random bound
$\Pi\{S\not\supseteq J^{\rm samp}_n\}\le\mathbf 1_{\mathcal G^c}+\mathbf 1_{\mathcal G}\Pi\{\abs S>m^\sharp_n\}+\mathbf 1_{\mathcal G}\sum_{\mathcal U}\mathsf q(S)/\mathsf q(\Sz)$,
displayed before expectations are taken. That display is now numbered (B.27), and the sentence reads "the right side of (B.27)". No formula changed. Theory should confirm that this is the intended reference. (Astra AS-3, first half.)
