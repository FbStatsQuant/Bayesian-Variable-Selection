# Fable-1 notes — G1, G2, G8, G10 (Appendix B round-2 flags)

All line numbers are at writing/main 05290403 (`ROOT/.rc_tmp/writing/Docs/Writing/paper_smcbvs/sections/`).
Numbers of the current build (checked in `main.aux` of a scratch build): `a:th-dim` = A3, `a:th-subg` = A4,
`a:th-id` = A7′, `a:th-mom` = A8, `lem:B-F2` = **Lemma B.25** (F17's rationale called it B.24; the number moved),
`prop:B-fd` = B.11, `lem:B-unif` = B.18, `rem:B-csel` = Remark B.17, `lem:B-aux-below` = B.32,
`lem:B-aux-fd` = B.42, `eq:B-fd-ratio` = (B.25), `eq:B-fd-nfd` = (B.26), `eq:B-fd-split` = **(B.27)**.

| Item | Outcome | Fragment |
|---|---|---|
| G1, l.249 | **LOCK CHANGE** (five words added) | `LOCK_03_G1_cap_comparison.tex` |
| G1, l.452–454 | **LOCK CHANGE** (one phrase changed, one sentence added) | `LOCK_03_G1_cap_prior.tex` |
| G2, l.568–570 | **LOCK CHANGE** (wording; lemma not strengthened) | `LOCK_03_G2_lower_bound.tex` |
| G8 | **KEEP** (no edit) | none |
| G10 | **CONFIRMED** (no edit) | none |

Compile check: the three fragments were applied to a scratch copy (`ROOT/.rc_tmp/fable1/build/`); `latexmk` ends
with exit 0, 100 pages, no undefined reference, no overfull box. The paper source was not touched.

---

## G1. Two cap sentences — LOCK CHANGE (two fragments)

**Facts checked.**
- `01_model.tex` l.37–39 and l.67: after constant columns are removed, "$p$ denotes the number of retained
  predictors", and $K:=\min(p,\lfloor n/2\rfloor)$. So the cap is formed from the retained count.
- `03_theory.tex` l.40–43: in Section 3, $p$ is the count before removal; under A3 and A4 "no column is constant in
  the sample with probability tending to one, and then $p$ is also the number of retained predictors".
- `05a_notation.tex` l.144–146: "$\Om$ and $K$ are formed from the retained columns" ($p_{\rm ret}$ is an
  appendix-only symbol; Section 3 does not define it).

### (a) l.249, comparison with Song and Liang — edit recommended

- **Old (l.249):** `When $p\ge n/2$ our cap $K=\lfloor n/2\rfloor$ is of order $n$, far larger`
- **New:** `When $p\ge n/2$ and all columns are retained, our cap $K=\lfloor n/2\rfloor$ is of order $n$, far larger`
- **Why an edit.** The sentence states the identity $K=\lfloor n/2\rfloor$. With $p$ the raw count it holds exactly
  when the retained count is at least $\lfloor n/2\rfloor$; on a data set with removed columns it can fail. Under the
  hypotheses of Theorem 3.1 (A1–A6, which include A3 and A4) all columns are retained with probability tending to
  one, so the comparison keeps its force. If all $p\ge n/2$ columns are retained, $\min(p,\lfloor n/2\rfloor)=\lfloor n/2\rfloor$.
- **Why this wording.** It repeats F17's phrase ("whenever all candidate columns are retained", l.430) and adds no
  symbol. The reviewers' "$p_{\rm ret}\ge\lfloor n/2\rfloor$" would bring an appendix symbol into LOCK text that
  never defines it; not recommended.
- **Lead decides.** "No edit" is defensible (l.40–43 already say that $p$ is the retained count with probability
  tending to one), but the sentence would then be the only cap identity in Section 3 without the qualifier. I
  recommend the edit.

### (b) l.452–454, "What it is used for" — edit needed

- **Old (l.453–454; l.452 ends "Once $n\ge2\abs{\mathcal C}$ the cap no longer binds," and is unchanged):**
  `so every candidate model has positive prior probability; \citet[remark~(c), p.~958]{SongLiang2015} likewise`
  `do not claim their inclusion result under a binding cap.`
- **New:**
  `so every model of retained candidates has positive prior probability; \citet[remark~(c), p.~958]{SongLiang2015} likewise`
  `do not claim their inclusion result under a binding cap. Under part~(a), almost surely, all candidates are retained`
  `for all large $n$.`
- **First clause stays true without any qualifier.** For $n\ge2\abs{\mathcal C}$: retained count $\le\abs{\mathcal C}\le\lfloor n/2\rfloor$,
  so $K$ = retained count, and $\Om$ is every set of retained candidates; $\varpi(k)>0$ for $k\le K$
  (`01_model.tex` l.93–96). A model containing a removed candidate is not in $\Om$, so "every candidate model" was
  too strong; "every model of retained candidates" is exact.
- **The added sentence is proved in the paper.** A8(a) has $\Var(x_{\mathcal C})$ nonsingular (l.426), so
  $\Sigma_{jj}>0$ for every candidate. Lemma B.25(a) (`05g_proof_M.tex` l.178–195, proof l.203–215) gives, under
  A8(a) and on a probability-one event, an $N_0$ with $d_j^2\in[\Sigma_{jj}/2,2\Sigma_{jj}]$ for all $j$ and all
  $n\ge N_0$, "so all $p_{\mathcal C}$ columns are retained". This is the strong law for the finitely many second
  moments, which A8(a) makes finite. (A direct argument also works: "column $j$ is constant in the first $n$ rows"
  is decreasing in $n$ and its probability tends to $0$ unless $x_j$ is almost surely constant.) The proof of
  Theorem 3.6 uses retention only in this form (`05g` l.95–99).
- **Why the new sentence comes last.** "likewise" must stay next to the cap clause. The reviewers' version put the
  retention clause between the two, after which the Song–Liang clause would have had to be rebuilt.
- "part (a)" follows the paragraph's own usage ("Part (b) is used only …", l.450).

---

## G2. "The explicit threshold in (ii) is needed" — LOCK CHANGE (wording)

- **Old (l.568 last word to l.570):** `The explicit threshold in~(ii) is needed: with $\abs{\mathcal C}=2$ and one
  signal of size $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the posterior probability of the true model
  tends to zero.`
- **New:** `Some lower bound on $C_\beta$ in~(ii) is needed: with $\abs{\mathcal C}=2$ independent standard normal
  candidates and one signal of size $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the posterior probability of
  the true model tends to zero in probability (Lemma~\ref{lem:B-aux-below}).`
  (The fragment replaces l.568–570 whole; on l.568 only the last word changes.)
- **What Lemma B.32 proves** (`05g` l.555–568): $p=2$, $x\sim\Normal_2(0,I_2)$, unit Gaussian noise, one coefficient
  $\beta_n=C_\beta\sqrt{\log(2\sqrt n)/n}$ with fixed $C_\beta\in(0,\sqrt2)$; then $\Pin{\Sz}\to0$ in
  $\P^*$-probability and in expectation. The text after it (l.570–573) checks that the example meets every
  hypothesis of Corollary 3.7(ii)(b) except $C_\beta>C_{\rm sel}$. So every sufficient threshold is at least
  $\sqrt2$. Nothing is shown about constants between $\sqrt2$ and $C_{\rm sel}$.
- **Strengthening the lemma is not an option.** "The explicit threshold is needed" in the strong sense is false as
  far as the paper knows: Remark B.17 (`05d` l.214–216) says $C_{\rm sel}$ "is not necessary and … not sharp", and
  $C_{\rm sel}(1,1)=4\sqrt{128}\approx45.3$ (`05d` l.223) against $\sqrt2$. The new head matches the paragraph
  before Lemma B.32 (`05g` l.550–551: "some lower bound on the constant $C_\beta$ … is needed") and Remark B.17.
- **Three small additions, each separable** (the Lead may strike any of them; the head change alone answers the flag):
  1. "independent standard normal candidates" — the design of the lemma. Without it the clause reads as a claim
     about every two-candidate design, which the lemma does not prove.
  2. "in probability" — the mode the lemma proves. The law changes with $n$, so an unqualified "tends to zero"
     has no almost-sure reading here. Section 3 states its modes elsewhere (l.599).
  3. "(Lemma B.32)" — F3 left the pointer out only because it would have been a LOCK edit on its own; this sentence
     is now being edited anyway. Section 3 already points into Appendix B at l.323 and l.368.
- **Minimal variant (head only), if the Lead prefers the smallest LOCK change:**
  `Some lower bound on $C_\beta$ in~(ii) is needed: with $\abs{\mathcal C}=2$ and one signal of size`
  `$C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the posterior probability of the true model tends to zero.`
  (l.568 "The" becomes "Some"; l.569 "explicit threshold in~(ii) is needed" becomes "lower bound on $C_\beta$
  in~(ii) is needed"; l.570 unchanged.)
- "in (ii)" is kept from the old sentence: $C_\beta$ is fixed in the head of (ii), and the conclusion that fails is
  that of (ii)(b), which the clause "the posterior probability of the true model" names. "$C_\beta<\sqrt2$" is kept
  as it was; "one signal" already implies $C_\beta>0$.

---

## G8. Redundant onset term in Step 4 of the proof of Theorem 3.3 — KEEP

- **The redundancy is real.** Proposition B.11 states "with $N_\eta\ge c_{\rm bm}/\{c_{\rm bm}-c_0(\sz,A)\}$"
  (`05c_cited.tex` l.177–178). Its proof gives it: the threshold is $n_{\rm fd}$, and (B.26) lists
  $n\ge c_{\rm bm}/(c_{\rm bm}-c_0)$ among its conditions (`05h` l.823–826, l.1048–1049). Lemma B.18 takes the
  $K_\eta$, $N_\eta$ of Proposition B.11 unchanged (`05d` l.266). Step 3 sets
  $N^\circ_\eta=\max_{s'_0\le s}N_\eta(s'_0)$ at $c_{\rm bm}=c_\beta$ (`05f` l.75–78). Hence
  $N^\circ_{\varepsilon/2}\ge N_{\varepsilon/2}(s)\ge c_\beta/\{c_\beta-c_0(s,A)\}$, and the last term of
  $n'_\varepsilon$ (`05f` l.99) never changes which integers $n$ satisfy $n\ge n'_\varepsilon$.
- **The text is still correct.** An extra term in a maximum only raises a threshold, and l.104–105 say so ("a larger
  threshold keeps it"). The three sentences at l.101–104 are true: $c/(c-c_0)$ is increasing in $c_0<c$, and
  $c_0(s,A)\ge c_0(\sz,A)$ (`05c` l.160–161). The dependence "$(s,A,C_\beta)$ only" agrees with Remark 3.4 (l.354–355).
- **Why keep.** (1) No edit is asked. (2) The explicit term makes Step 4 readable without tracing $N_\eta$ back to
  $n_{\rm fd}$; until G3 lands, the proof of Proposition B.11 does not even name $N_\eta$. (3) Deleting it changes
  proof text for a cosmetic gain.
- **Deletion text, not recommended, given only for completeness** (safe, since Lemma B.18's $N_\eta$ is that of
  Proposition B.11): at `05f` l.99 drop `,\ \lceil c_\beta/\{c_\beta-c_0(s,A)\}\rceil`; replace l.101 "The last term
  is the onset" through l.104 "it depends on $(s,A,C_\beta)$ only." by
  `The onset $n\ge c_{\rm bm}/\{c_{\rm bm}-c_0(\sz,A)\}$ of Proposition~\ref{prop:B-fd} at $c_{\rm bm}=c_\beta$ needs no separate term: $N^\circ_{\varepsilon/2}\ge N_{\varepsilon/2}(s'_0)\ge c_\beta/\{c_\beta-c_0(s'_0,A)\}$ for every $s'_0\le s$.`
  No fragment was written for it.

---

## G10. "the right side of (B.27)" in Lemma B.42(ii) — CONFIRMED

- `05h_cited_proofs.tex` l.1023–1026 carries `\label{eq:B-fd-split}`; the build numbers it (B.27). It is the bound
  $\Pi\{S\not\supseteq J^{\rm samp}_n(c_{\rm bm})\}\le\mathbf 1_{\mathcal G^c}+\mathbf 1_{\mathcal G}\Pi\{\abs S>m^\sharp_n\}+\mathbf 1_{\mathcal G}\sum_{S\in\mathcal U}\mathsf q(S)/\mathsf q(\Sz)$,
  stated for each noise vector; "Take expectations" comes on the next line (l.1027).
- l.1034–1035 now read "So $1-\Pi(\Sz)$ is at most the right side of~`\eqref{eq:B-fd-split}` plus
  $\mathbf 1_{\mathcal G}\mathsf L_0$". This is the intended reference. The old "last display" was the definition
  of $C_{\rm E}$ (l.1029–1032), a constant, and made no sense there.
- **The step holds with this reference.** Under (BM), $J^{\rm samp}_n(c_{\rm bm})=\Sz$. A model $S\in\Om$,
  $S\ne\Sz$, has $\abs S>m^\sharp_n$, or lies in $\mathcal U$ (l.1007), or is $\Sz\cup J$ with
  $1\le\abs J\le m^\sharp_n$. By (B.25), $\Pi(S)\le\mathsf q(S)/\mathsf q(\Sz)$, and the third group sums to at most
  $\mathsf L_0$ (l.936–938, $j_1=0$). On $\mathcal G^c$ the indicator gives $1$. Taking expectations,
  $\E[\mathbf 1_{\mathcal G}\mathsf L_0]\le e^{\bar\rho}\mathsf k_0C_t\,r_n$ (Step 4 with $\mathsf t_n=C_tr_n$), which is
  the last term of $C_{\rm E}$ (l.1031). So (ii) holds "with the same $C_{\rm E}$".
- No text change.

---

## Interactions with other drafters' items

- **G3 ↔ G8.** G8's redundancy rests on the clause "$N_\eta\ge c_{\rm bm}/\{c_{\rm bm}-c_0\}$" of Proposition B.11.
  G3's closing sentence ("Take $K_\eta=C_{\rm E}/\eta$ and $N_\eta=n_{\rm fd}$ …") completes the proof side of that
  clause. No shared lines; with KEEP, G8 needs nothing from G3.
- **G5(m) ↔ G10.** If $\mathcal U$ is renamed ($\mathcal M_{\rm u}$), the rename must also reach display (B.27)
  (`05h` l.1025) and "lies in $\mathcal U$" in part (ii) (l.1034). The sentence confirmed under G10 does not
  otherwise change. G5(k) (tags (G1)–(G4) to (N1)–(N4)) and G5(q) ($C_t$) touch Steps 1–4, not the (B.27) sentence.
- **G5(b), (c) ↔ G2.** Those renames are inside Lemma B.32 and its proof (`05g` l.556 ff., l.604–617). The Section 3
  sentence uses none of the renamed symbols; the lemma label `lem:B-aux-below` is unchanged.
- **G4, G7.** No shared lines with my items.
- **Numbering.** If the package text cites the retention lemma by number, it is Lemma B.25(a) in this build, not B.24(a).

## For the Lead to decide

1. G1(a): take the five-word edit at l.249 (recommended) or leave l.249 as it is.
2. G2: full recommended sentence, or the minimal head-only variant; and whether the Section 3 pointer to
   Lemma B.32 is wanted.
3. G8: KEEP as recommended (the deletion text above is an option only).
