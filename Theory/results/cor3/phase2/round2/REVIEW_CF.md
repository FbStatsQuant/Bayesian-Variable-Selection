Overall: all three required fixes, the thirteen nitpicks and the four readings are applied as ruled, Part A is identical to the signed text, the sentence the merge added after the J6-2 text is correct, and I found no new issue that breaks a statement or a proof step.

# Corollary 3, phase 2, round 2: fix-check by Council-Fable (CF)

Reviewed: `phase2/round2/MERGED.md` at `dept/theory-cor3` `4e039e25`, against `phase2/round1/JUDGE_RULINGS.md`.
Not read: the round-2 drafts, other reviews.
Counts: FIXED 20, NOT FIXED 0. Remarks: [important] 0, [minor] 0.

## Frozen text and scope of the changes

| Check | Result |
|---|---|
| Part A against `phase1/PROPOSAL_FINAL.md` §0–§1.7 (by script, heading levels unshifted) | identical, 180 lines |
| Row texts L-01 … L-10 against `Theory_work/LEDGER.md` on main `2d20f754` (by script) | all ten match |
| Quoted block of Lemma D⁺ against signed §3.4 (by script) | identical, 8 lines |
| Pins (recomputed, LF-normalised; last commit of each file) | [PD] `917441014785cc60`, [PM] `92a063a7dd52b1b4`, DIST12 `111c31af7990b881`, [DES] `7574af0fb7d0be6d`, [SC] `a24fa9fec91f7b1d`, [HL] `d37295316eda3ac8`, L-SCALE `86da8d247fc6ef2e`: all match the header, with the commits it names |
| Full diff of `round1/MERGED.md` against `round2/MERGED.md` (56 hunks, all read) | every change belongs to a ruled item, to the header and merge notes, or to Part H; no proof step outside the ruled items changed |
| Part H script, run by me | reproduces the table of Part E and the enumeration line exactly |

## Fix table

| Item | Status | Reason (location) |
|---|---|---|
| **J6-1** Lemma D⁺ scale step | FIXED | The judge's paragraph is appended to derivation item 2 of C.6, word for word. L-SCALE §3 items 4–6 is in Part D and Part G. The quoted block of Lemma D⁺ is untouched. |
| **J6-2** C.8 radius sentence | FIXED | C.8, bullet "§1.6", carries the ruled text word for word; F-10 is in Part F as ruled. The added sentence is checked below. |
| **J6-3** premises of C.8 and C.10 | FIXED | (i) C.8, bullet "§1.7": "A9′ is A1 together with a nonsingular $\operatorname{Var}(x)$". (ii) C.10 opens with A1, A2 and a nonsingular $\operatorname{Var}(x_{\mathcal C})$, and has the paragraph "Both premises are needed". (iii) Case 1 ends with $s_{\mathcal C}=2s$; case 2 has "$b$ fixed" and $s_{\mathcal C}=\max\{1,b-1\}s$. Both bounds are correct. |
| N-1 (F-1) | FIXED | Part F, F-1: the Theorem 3(iii) sentence and the class-of-laws sentence, as ruled. |
| N-2 (F-2, F-3) | FIXED | Part F, F-2: per-model scope and the scope of "needs A8(b)", as ruled. F-3 says no reading is needed. |
| N-3 (after Lemma N2) | FIXED | C.9, note 2: the ruled replacement; the sequence depends on the procedure. |
| N-4 (Lemma N5(d)) | FIXED | The example is $y=x_1+x_2+x_3+\sqrt{1+\tfrac12x_1x_2x_3}\,\xi$, with $\beta^{\mathcal C}=(1,1,1)$ and $S_0^{\mathcal C}=\mathcal C$. The enumeration is rerun (Part H); my run gives $\operatorname{Cov}(x,y)=(1,1,1)$, $\sigma^2_{\mathcal C}=1$, $\Omega_{\mathcal C}=I_3$. |
| N-5 (numerical check) | FIXED | Part E has the 4000-replication table; the script is in the file (Part H). "Within noise" is deleted. |
| N-6 (scope of $C\ge1$) | FIXED | Proposition SH, closing paragraph, and F-4: "for every choice of the constants with $s_{\mathcal C}\ge1$", with the ruled reason. |
| N-7 (note 8) | FIXED | C.9, note 8: $E_x\Delta^2=h^\top\Gamma h\le\lambda_{\max}(\Gamma)K_0^2\eta^2$. |
| N-8 (elementary facts) | FIXED | (a), (b) Lemma N2; (c) Lemma N4(i); (d) Part D, classical row; (e) C.7 Step 2. All five lines are present and correct. |
| N-9 (record-keeping) | FIXED | (a) Header: the five pins and the REVISIT rule per part. (b) (P3) keeps [SC] (1)(c) only; no "(1)(d)" or "(1)(e)" is left outside the change table; Proposition SH cites "definition of $D_S$ and the spectral theorem". (c) Header: the name-clash sentence. |
| N-10 (alternative to [DES]) | FIXED | C.7: headed "Remark (not the proof of record)"; "along every sequence of laws allowed, from its A4 onset on"; the retention sentence is added. Part E: "all columns of the models used". |
| N-11 (A9′ usage; full target) | FIXED | Part B, row A9′; C.6, "Where the hypotheses enter"; Part E, full-target check with the retention clause. |
| N-12 (three small points) | FIXED | Lemma C: $n\ge4$ in the statement and in the proof. Lemma N(a): "nonempty $U$". $\Omega_{\rm inc}$ in C.5 and Lemma N4(i). |
| N-13 (Part A cross-references) | FIXED | The heading note of Part A names `phase1/PROPOSAL_FINAL.md` for §2.3 and §3.4. The copied text is not edited. |
| Reading F-1 | FIXED | Recorded as ruled: a statement about the class of laws. |
| Reading F-2 | FIXED | Recorded as ruled: per model, $\tilde x=\tilde x_S$. |
| Reading F-3 | FIXED | Recorded as ruled: no reading needed. |
| Reading F-10 | FIXED | Recorded as ruled: units of $\sigma_{\mathcal C}$. |

## The sentence added after the J6-2 text (C.8)

Correct.
- *The two equivalences.* The radius is $C_L\sigma_{\mathcal C}\epsilon_n/\sqrt{\phi_n(M)}=C_L\sigma_{\mathcal C}\sqrt{M\log n/\{n\,\phi_n(M)\}}$.
  With $C_L$ and $M$ fixed, the radius divided by $\sigma_{\mathcal C}$ tends to 0 if and only if
  $n\,\phi_n(M)/\log n\to\infty$, and the radius itself if and only if $\sigma^2_{\mathcal C}\log n/\{n\,\phi_n(M)\}\to0$.
- *The example.* With two independent standard normal candidates and $y=\sqrt n\,e$: the residual is $\sqrt n\,e$,
  so A9′ holds with $\beta^{\mathcal C}=0$ and $\sigma_{\mathcal C}=\sqrt n$; A10 with $s_{\mathcal C}=0$; A4 with $L=1$;
  $R=I$, so A5 holds and $\phi_n(M)=1$; A6 because $\operatorname{Var}(x^\top\beta^{\mathcal C})=0$; and
  $\sigma_{\mathcal C}\epsilon_n=\sqrt{M\log n}$. The sentence does not name A3, which holds trivially
  ($|\mathcal C|=2\le n^A$).
- It is consistent with F-10 and changes nothing in the ruled text.

## Remarks

None.
