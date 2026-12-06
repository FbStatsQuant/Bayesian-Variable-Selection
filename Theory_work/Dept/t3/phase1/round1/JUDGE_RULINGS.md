IMPORTANT: 2  NITPICK: 14

# Theorem 3 (misspecification, Thm M) and Corollary 2 (many candidates, Cor M1), phase 1, round 1: judge rulings

Judge: Fable 5.2, effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Branch `dept/theory-t3` at
`a28e88c3` (`round1/MERGED.md` as the council read it; citation record at `419c0b56`). Ledger and signed files on
main `82dfc41c`; `Theory_work/LEDGER.md` was last changed at `8b4974b5`.
Read: `BRIEF_PROVERS.md`, `BRIEF_COUNCIL.md`, `MERGED.md` in full, `REVIEW_CA.md`, `REVIEW_CF.md`, `REVIEW_CN.md`,
`CITE_VERIFY.md` in full, the ledger on main (rows L-07 … L-10, Notes 2 and 4, change log), [LS] v1.1 (Thm M,
Cor M1), the signed Theorem 2 (`Dept/t2/THM2.md` §1.1, §1.2, note 4, §6.5; phase 1 O-11), the signed Corollary 3
(`Dept/cor3/COR3.md` header, C.6, C.9, F-7; its round-1 citation record, item 6 and the round-2 erratum), Theorem 1
(`phase1/PROPOSAL_FINAL.md` §1, §4; `THM1.md` on main), [PM] §0a, §8, §10, the Lean tree at `lean/thm1` `721cbf6f`.
Not read: the two drafts.

**Rule used for the two levels.** IMPORTANT: the remark is true and bears on the truth of a statement, on the
credibility of an assumption, on what the signature covers, or on a part of the file that the brief requires. It is
fixed by the provers and checked in the merged text. NITPICK, apply: true, applied in the same pass with the text
given here, not a gate. Five nitpicks touch the signed text (marked "statement side"); none adds a claim.

**What I checked myself.**
- **Pins.** LF-normalised sha256 today: [PM] `92a063a7dd52b1b4`, [PD] `917441014785cc60`, [D12] `111c31af7990b881`,
  [LS] `750278434503e4d0`. They equal the header of `MERGED.md`.
- **Row texts, by script.** The ten statements of §1.2 and §2.2 are the "Exact statement" cells of L-01 … L-10 on
  main, with the table escape read. The two parts of the L-08 Test in §2.3 are the ledger cell, word for word. Nine
  rows have status "passed"; L-08 has "passed; Thm M REVISIT (wording only)".
- **Theorem 3.** The block from "Assume A8(a)" to "is covered." is [LS] l.327–338, word for word (script).
- **Corollary 2(i).** From "Then" to "only the constants." it is §1.3 of Theorem 1's signed statement, word for word
  (script, against `phase1/PROPOSAL_FINAL.md` and against `THM1.md` on main).
- **Theorem 1 was signed during this round.** `Dept/t1/THM1.md` (Theorem 1 + Corollary 2(i), final proof) was merged
  to main at `330e884d`; the signature is recorded in `Wave3/HQ_DECISIONS.md` at `82dfc41c`. Its Part A is the
  phase-1 statement, §1.3 included; its Part C proves Corollary 2(i). The ledger, [LS] and the Corollary 3 files did
  not change between `50f6f42c` and `82dfc41c`.
- **Corollary 2(ii) against the signed Theorem 2.** Read clause by clause: (a), (b), the paragraph on $O_P$, the
  constants and the indices are those of `THM2.md` §1.2 with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$, $|\mathcal C|$,
  $s_{\mathcal C}$ substituted. [PM] Lemma R-M1(d) says that every posterior quantity in the conclusions is a function
  of $D_n^{\mathcal C}$ alone and that the failure convention is the same; so the loss of Theorem 2(b), set to 1 on
  data sets without a defined posterior, has the same expectation in the candidate problem. [PM] §0a and §10 do not
  consume the expectation form; the transfer line is new and is for phase 2 to write.
- **§3.5.** $\operatorname{Cov}(x_1,y)=\operatorname{Cov}(x_2,y)=0$, so $\beta^{\mathcal C}=0$ and $\varepsilon_{\mathcal C}=y$;
  A8(a) holds; $E(x_1^2\varepsilon^2_{\mathcal C})=Ex_1^4=\infty$ for $\gamma<4$, while
  $E(x_2^2\varepsilon^2_{\mathcal C})=Ex_1^2<\infty$ (CA-5 is right: one score, not all). $D_{\{1\}}=n$,
  $Q_{\{1\}}=(n-1)\{1-(1-1/n)r^2\}$, prior ratio $1/3$, and $\nu\ge n/2$ with $(n-1)/\{2(n-0.98)\}\ge1/3$ give the
  displayed bound. The stable limit rests on a verified citation (V-4). Not line-checked beyond this.
- **CN-2's cancellation example.** With correlation $\rho^{|j-k|}$, $\mathcal C=\{2,4\}$, $S_0=\{1,2\}$ and
  $\beta^*_2=-\rho\beta^*_1$: $E[x_1\mid x_2,x_4]=\rho x_2$, so $\beta^{\mathcal C}=0$. Right.
- **Proposition SH** (`COR3.md` C.9, signed). It proves $\Pi(1\in S\mid D_n)\to0$ in probability for the example of
  note 12, by a direct computation from the closed form. It uses neither Corollary 2 nor Lemma D⁺.
- **The earlier record of Song and Liang's Corollary 2.** `Dept/cor3/phase1/round1/CITE_VERIFY.md`, item 6(a), prints
  the display without "$\subset\xi$". No signed text of Corollary 3 quotes that display: `COR3.md` does not name the
  paper, and `cor3/phase1/PROPOSAL_FINAL.md` names "Corollary 2, p. 957" in its citation table only.
- **Lean.** At `lean/thm1` `721cbf6f`, `Lean/SmcBvs/Assumptions/Basic.lean` has predicates for A1–A6 only. A search of
  `Lean/SmcBvs` for A8, A9, A10, Thm M, Cor M1, "misspec" and "candidate" finds nothing, and `Lean/*.md` names neither
  Theorem 3 nor Corollary 2. [PM] §10, l.487 and l.491, is as CF-1 quotes it.

The three seats agree that every credibility route is valid, that no statement change hides a new or stronger
assumption, and that the LOCK v1.1 conclusions follow. No seat and no prover disputes that a statement is true. The
citation record has 5 of 5 reachable items VERIFIED and two unreachable items on which nothing waits.

## Remark table

| Remark | Ruling | Item | Reason |
|---|---|---|---|
| CA-2, CF-2 (signed note 3 says that (b) "cannot be dropped") | **IMPORTANT** | J1-1 | Sustained. The claim has no support except §3.5, which phase 2 may delete, and it says more than the L-08(b) Test ("its necessity is not claimed"). A signed sentence cannot wait on commentary. |
| CA-3, CF-1, CN-4 (no Lean delta) | **IMPORTANT** | J1-2 | Sustained. The council brief asks for it and Theorem 1's signed file has one. Under J-1 the plan row of [PM] §10 for Cor M1 becomes wrong. No statement and no assumption depends on it, and no Lean declaration exists for either result, so the delta is short. |
| CA-1, CF-4, CN-2 (S-2: "any prespecified candidate set") | NITPICK, apply | N-1 | True: (ii) also needs a nonempty projected support, and it can be empty. S-2 is a derivation and carries no route, so nothing is pending. |
| CN-3 (S-1, closing sentence) | NITPICK, apply | N-2 | True: a bounded left-out predictor does not give A8(b) by itself. The body of S-1 is right; its last sentence can be misread. |
| CF-3, CN-1; verifier findings 1–3; O-7 (note 1 and V-1) | NITPICK, apply (statement side) | N-3 | V-1 is VERIFIED, so the condition of CN-1 is met and note 1 stands. The wording is ruled under "Citation record". |
| CF-6 (convention for other data sets in display (2)) | NITPICK, apply (statement side) | N-4 | True: display (2) is Theorem 1's and needs Theorem 1's reading. Wording of the setting; no content. |
| CN-5, CF-7(c) ($n_0(M)$, $C_q$, $\zeta$) | NITPICK, apply (statement side) | N-5 | True: three symbols of the statement are used and not defined in §1.1. |
| CF-7(a), (b) (plain English) | NITPICK, apply (statement side) | N-6 | True: "the same holds" has no referent in this file, and the sampling clause is missing from the first sentence. |
| CA-4 (L-07 in the route and use tables) | NITPICK, apply | N-7 | True. The ledger Test already has the Rossell leg; the summary row dropped it. (ii)(a) does not assume A7′(b). |
| CA-5, CF-8, CN-6(2) (§3.5, note 10, §0) | NITPICK, apply | N-8 | True, all commentary: one score has infinite variance; the law should be fixed; the numbers come from a script that is not in the repository. |
| CA-6 (§3.1 step 6) | NITPICK, apply | N-9 | True: independence is over $i$, for each coordinate. A slip of the sketch. |
| CA-7 (O-5, the lower bound) | NITPICK, apply | N-10 | True: the cited bound needs $1\le s_0<p$. O-5 is not proposed, so only its wording changes. |
| CN-6(1) (note 12 has a signed proof) | NITPICK, apply | N-11 | True (checked). Phase 2 cites Proposition SH and has nothing to line-check there. |
| CF-5; judge (Theorem 1 is signed) | NITPICK, apply | N-12 | Ruled under J-3. Several lines of the file are out of date since `330e884d`. |
| Verifier findings 4–5 and notes | NITPICK, apply | N-13 | Bookkeeping in §5 and §6. |
| Judge (flags and options after the rulings) | NITPICK, apply (statement side: one paragraph deleted) | N-14 | The text must show the rulings, not the options. |

REJECT: none. Parts of sustained remarks that are not adopted:
- CF-4, "by Note 2 the strong set is empty on the tabulated cells, so (ii)(a) is there the statement about the empty
  set". Note 2 tabulates the full-model effects. The projected effects of a candidate subproblem were not tabulated.
  N-1 says what is known.
- Verifier finding 2 (a clause on the model-size cap in note 1). It is a derivation by the verifier that no seat
  checked, and note 1 is signed. It goes to §6 as a remark for Writing.
- CA-5, "also bound the mass of $\{2\}$". Not needed: the text is changed to say only what is proved.
- CN-5, a new sentence in §1.5. The sentence goes into §1.1, where the thresholds belong.
- CA-7's singleton argument for the empty target. Recorded in O-5 as not checked.

Nothing theorem-breaking in this round.

## Rulings on the three flags

**J-1. Corollary 2(ii)(b) takes all conclusions of the signed Theorem 2(b), as proposed.** The alternative of §5 O-2
is not taken.
- It is true, and the three seats and both provers agree. The candidate problem is an instance of Theorem 2 under
  the stated hypotheses (R-M1(a)–(c)), and the loss is a function of the candidate data alone (R-M1(d)).
- No assumption is added. $C_E$ and $n_E$ depend on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ only, as in
  Theorem 2.
- The v1.1 conclusions follow ($2C_Er_n\to0$), so no consumer breaks. Corollary 3 (II-b) and Corollary 2G, Part II,
  use conclusions that are still there.
- It answers [T2] phase 1, O-11. A corollary proved by "apply Theorem 2" should not state less than Theorem 2 gives.
- Phase 2 writes the transfer line itself; [PM] does not have it.

**J-2. The title "Theorem 3 (misspecification: fixed candidates, any response law with a finite second moment)"
stands, as proposed,** with the plain-English sentence of N-6. The locked title promised more than A8(a) gives. The
title still leaves out the rank condition and $\sigma^2_{\mathcal C}>0$; the first plain-English sentence states both.

**J-3. Corollary 2(i) has one input: the signed Theorem 1.**
- Corollary 2(i) is now a signed statement with a signed proof: `Dept/t1/THM1.md` (main `330e884d`), Part A §1.3
  and Part C. This run does not reopen it. Its text in §1.3 here must stay word for word; a change would be a change
  to a signed statement.
- Phase 2 of this run cites `THM1.md` for (i) and does not re-prove it.
- Corollary 2(i) never cites `COR3.md`, in any section. Corollary 3 consumes Corollary 2, so the order is
  Theorem 1 → Corollary 2(i) → Corollary 3 (II-a). The Corollary 3 REVISIT that HQ started at the Theorem 1 signature
  (citations and pins only) replaces the pinned Lemma D⁺ in C.6 by a citation of Corollary 2(i). With this ruling
  there is no loop (CF-5).
- That display (2) is also Lemma D⁺ stays in the file as one sentence of record, not as an input (N-12).
- Commentary note 12 may cite Proposition SH of `COR3.md` C.9. That is not a loop: Proposition SH is a direct
  computation and uses neither Corollary 2 nor Lemma D⁺, and note 12 is outside the signed statement.

## Citation record: rulings

1. **The record is accepted** (`round1/CITE_VERIFY.md`, `419c0b56`). Part A: 18 references covered by earlier records
   for the use made here. Part B: V-1, V-2(c), V-3, V-4 (Feller; Durrett) VERIFIED. V-2(a) and V-2(b) are UNREACHABLE
   and nothing waits on them: the law of the iterated logarithm is verified through Einmahl and Li (2005), §1,
   (1.1)–(1.2), with Durrett (2019), Theorem 8.5.2, as a second statement. All 23 DOIs are confirmed. No row test
   rests on an item of Part B.
2. **Note 1, wording (signed).** The verifier's clause from finding 1 is adopted, because it is verified and it says
   exactly what "do not prove" means. The clause of finding 2 is not adopted (see above). Exact text in N-3.
3. **The erratum to the Corollary 3 record.** It is recorded in two places and nowhere else:
   - `round1/CITE_VERIFY.md` of this run, V-1 and finding 3. That is the erratum of record.
   - the ledger, row L-08: a note at the end of the Test and a pointer in the Evidence cell, which names item 6(a)
     (texts under "Ledger rulings").

   No file under `Dept/cor3/` is edited. `Dept/cor3/phase1/round1/CITE_VERIFY.md` stays as it is, wrong display
   included. Corollary 3 is not marked REVISIT on this account: none of its signed text quotes the display, and the
   verdict of item 6 rests on Theorem 4 and Condition 4, which the re-read confirms.

## Required fixes

Base: `round1/MERGED.md`. Texts in block quotes are exact.

**J1-1 (what the signature covers; note 3).**
1. §1.5, note 3: replace the last two sentences, "It is a sufficient condition. It is not shown necessary, but it
   cannot be dropped (note 10).", by:
   > A8(b) is used as a sufficient condition for (iii); its necessity is not claimed.
2. §1.5, replace the paragraph "*Proposed freeze.* …" by:
   > *What the signature covers (judge, round 1).* The signed statement is §1.1–§1.4 and notes 1–9. Notes 10–12 and §3.5 are commentary: phase 2 may correct, complete or delete them, and that is not a statement change. No signed sentence relies on them.
3. §3.2, last sentence before "Classical theorems consumed": replace "and §3.5 shows that the conclusion itself can
   fail" by "and §3.5 (commentary) sketches a law on which the conclusion fails".
4. Note 10 keeps its claim and its heading. It is commentary, and N-8 corrects its wording.

**J1-2 (Lean delta).** Replace §5 O-9 by "**O-9 (Lean).** See §7." and add at the end of the file:

> ## 7. Delta for the Lean Department
>
> For planning only. No Lean work was done and nothing below was compiled. Lean is held by the owner's gate; this delta goes to the Lean Department with that of Theorem 1 (`Dept/t1/THM1.md`, Part I) when Lean is reopened.
>
> **L3-Δ0. Baseline.** `lean/thm1` at `721cbf6f`: `Lean/SmcBvs/Assumptions/Basic.lean` has predicates for A1–A6 only. There is no predicate for A8, A9′ or A10 and no declaration for Theorem 3 or Corollary 2; `Lean/*.md` names neither. So nothing compiled depends on either statement. The Lean rows of [PM] §10 are a plan of Wave 2, not code: Lemma L at tier 3 on the named axiom P6 (Hartman–Wintner, one-sided, registered in O-form), and "§8 Cor M1: as Thm D / Thm S (Thm S Step 6, the note (7) form, is not consumed)".
>
> **L3-Δ1. Theorem 3: no formal change.** (i)–(iii) are unchanged. The hypotheses keep their shape: the sampling clause and (a) for (i)–(iii), and (b) as a separate added premise of (iii). The conclusions hold almost surely, with one null set for all $\epsilon$. The parenthesis deleted from A8(b) has no formal content. The title, the plain-English text and the notes are wording. P6 in O-form is enough for (iii).
>
> **L3-Δ2. Corollary 2(i).** As [T1] L-Δ5: one more witness $C_1>0$; the draw event becomes $d_H(f,f_0)>\epsilon_n\ \lor\ |S|>|S_0^{\mathcal C}|+C_1M$ inside the one posterior probability, centred at the actual projected size of the candidate instance; hypotheses, $c_H$, $M_0$ and $n_0(M)$ unchanged. The sentence that $C_1$ is free of $L$ carries the caveat of [T1] L-Δ2.
>
> **L3-Δ3. Corollary 2(ii)(a).** The conclusion of Theorem 2(a) for the candidate instance; no change in content. The case $J^{\mathcal C}_n=\emptyset$ is now explicit: the posterior probability is 1 on every data set with a defined posterior (set inclusion).
>
> **L3-Δ4. Corollary 2(ii)(b) (judge, J-1).** Kept: the $O_P(r_n)$ bound and the PIP inequality. New against [LS] v1.1: two more witnesses $C_E$ and $n_E$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ and chosen before the sequence of laws. For every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$ (candidate indices): $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_Er_n$, with the loss equal to 1 on data sets without a defined posterior, and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_Er_n$ in place of the limit. So the plan row of [PM] §10 for Cor M1 changes: the candidate instance also consumes the expectation form of Theorem 2 (Thm S Step 6).
>
> **L3-Δ5. The old statements are consequences of the new ones.** (i): the old draw event is contained in the new one, and the posterior probability is monotone in the event. (ii)(b): $2C_Er_n\to0$ gives $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$. A caller of the v1.1 forms is not affected.
>
> **L3-Δ6. Wording only (no formal content).** The setting of §1.1 written out; the convention for data sets without a defined posterior, which is that of Theorems 1 and 2; the notes of §1.5; the plain-English text.

The provers confirm L3-Δ0 on the current Lean branch when they apply this, and correct it if the tree has moved.

**Nitpicks to apply in the same round.** N-3 … N-6 and one line of N-14 touch the signed text.

- **N-1 (§2.4, S-2).** Replace from "A10 holds with $s_{\mathcal C}\le\dots$" to "… the ledger's scope note (note 8)."
  by:
  > A10 holds with the fixed bound $s_{\mathcal C}=2s$, because $|S_0^{\mathcal C}|\le|S_0\cap\mathcal C|+2|S_0\setminus\mathcal C|\le2s$ at every $n$ (each left-out active predictor projects on its nearest candidate on each side only; ledger Note 4 on L-10). So, for this design family, the hypotheses of Corollary 2(i) hold for every candidate set fixed in advance with $|\mathcal C|\ge2$ (here $|\mathcal C|\le p\le n^2$). Those of (ii)(a) hold when, in addition, the projected support is not empty. It can be empty: at $\rho=0$ when no active predictor is a candidate, and by exact cancellation (for example $\mathcal C=\{2,4\}$, $S_0=\{1,2\}$, $\beta^*_2=-\rho\beta^*_1$). Part (i) still applies then. That the hypotheses hold says nothing about the size of the strong set: with $C_\beta>C_{\rm sel}(s_{\mathcal C},A)\ge45.25$ the scope note of the ledger (Note 2 on L-07) applies to (ii)(a) as it does to (ii)(b). In every tabulated cell of the full model the strong set is empty; the projected effects of a candidate subproblem were not tabulated.

  Replace the last sentence of S-2 by:
  > With equal correlation $\rho\in(0,1)$ and one left-out active predictor, $S_0^{\mathcal C}$ is all of $\mathcal C$ unless a coefficient cancels; when none cancels, A10 fails once $|\mathcal C|>s_{\mathcal C}$ (same ledger note).
- **N-2 (§2.4, S-1).** Replace the last sentence ("No Gaussianity of the left-out part is needed: … a fixed
  candidate set.") by:
  > No Gaussianity of the left-out part is needed. So, for a fixed law and a fixed candidate set, Theorem 3 covers the case that the L-09 row lists as a known limit of A9′ (an active left-out binary predictor): parts (i) and (ii) under second moments, and part (iii) when A8(b) also holds, for example when the candidates have fourth moments. A bounded left-out predictor does not give A8(b) by itself: it can fail when a candidate has no fourth moment.
- **N-3 (§1.5 note 1; §5 O-7; §6 V-1). Statement side.** Note 1 becomes:
  > 1. **Relation to Song and Liang** (2015, §2.3, p. 957; [LS] note (1); record V-1). Their Theorem 4 assumes a Gaussian linear full model; A8 does not. Their Corollary 2 is inclusion in probability: the posterior probability of the models that contain the projected support tends to one in probability. Part (ii) is almost sure. Part (iii) adds exclusion, which they do not prove: a sentence after their Corollary 2 says "if and only if", but no exclusion statement is displayed or proved there.

  O-7 becomes:
  > **O-7 (closed).** The display of Song and Liang's Corollary 2 is $\pi(\tilde{\mathbf s}\subset\xi\mid D_n^{\mathbf s})\to1$ in probability (record V-1). The earlier record, `Dept/cor3/phase1/round1/CITE_VERIFY.md`, item 6(a), dropped "$\subset\xi$". The erratum is finding 3 of `round1/CITE_VERIFY.md` of this run and is noted in the Test and Evidence cells of L-08. The Corollary 3 files are not edited.

  §6, V-1: "VERIFIED (`round1/CITE_VERIFY.md`, V-1)". Add: "For Writing, not part of note 1: their remark (c),
  p. 958, says that their Corollary 2 fails under a cap on the model size; here the cap is not binding for
  $n\ge2|\mathcal C|$ (A8, last sentence). A derivation by the verifier, not checked by the council."
- **N-4 (§1.1, "Other data sets"). Statement side.** Replace the second sentence ("The others count as failures … in
  every expectation ([T1] §1.1, [T2] §1.1).") by:
  > The others count as failures in every probability: in display (2) the posterior probability inside the bracket is read as 1 on them ([T1] §1.1), and in Corollary 2(ii) the loss $1-\Pi(\cdot\mid D_n^{\mathcal C})$ is set to 1 on them, in every probability and in every expectation ([T2] §1.1).
- **N-5 (§1.1). Statement side.**
  1. "Constants of Theorem 2": the heading loses ", used in Corollary 2(ii)". Add at the end of the bullet: "In
     Corollary 2 each of them is computed at $s=s_{\mathcal C}$. $C_q$ is used in (i) and (ii), the others in (ii)."
  2. New bullet after it:
     > - **Thresholds.** A4 and A5 are assumed in the form "for every fixed $c>0$ there is $n_c$"; $n_c$ is a property of the sequence of laws, not of the constants. In Corollary 2(i), $n_0(M)$ depends only on $M$, on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, and on the index $n_{C_qM+1}$ from which the candidate A4 and A5 hold on sets of at most $(C_qM+1)\log n$ candidates ([T1] §1.1, §1.2).
  3. "Candidate form of an assumption": add "In A4, $\zeta$ is the vector of the standardised candidates,
     $\zeta_j:=(x_j-Ex_j)/\operatorname{sd}(x_j)$ for $j\in\mathcal C$, and $w\in\mathbb R^{|\mathcal C|}$."

  §1.3 itself does not change.
- **N-6 (§1.4). Statement side.**
  1. Theorem 3, first sentence, becomes two:
     > Take a fixed set of candidates and independent observations from one fixed joint law of the candidates and the response. The law is arbitrary, provided it has finite second moments, the candidates are not exactly collinear, and the response is not an exact linear function of them.
  2. Corollary 2, item (i): replace "(i) (verbatim from [T1] §1.4) If the measured candidates leave normal noise of
     constant variance behind (A9′), the same holds for the candidate problem:" by "(i) Theorem 1 holds for the
     candidate problem:". The rest of the item stays word for word. §1.6, row C2-8, says so: the words after the
     colon are those of [T1] §1.4.
- **N-7 (§2.1, §2.3, §3.3).**
  1. §2.3, row L-07(a): "Zhang and Huang (2008), (4.5), for centred variables; Yang, Wainwright and Jordan (2016),
     Assumption B, the same form for the sample Gram matrix of a fixed design".
  2. §2.3, row L-07(b): "Yang, Wainwright and Jordan (2016), (9a), and Castillo, Schmidt-Hieber and van der Vaart
     (2015), Theorem 5: the order $\sqrt{\log p/n}$, which is the order of the threshold when $|\mathcal C|\ge n^a$ for
     a fixed $a>0$. Rossell (2022), (9): the two-term rate $\log p+\tfrac12\log n$, which sets the order when
     $|\mathcal C|$ grows more slowly than every power of $n$ (Corollary 2 allows $|\mathcal C|=2$ at every $n$).
     Narisetty and He (2014), Condition 4.4, is a condition on the whole signal and only corroborates the rate.
     Never for the constant (ledger Note 2)". These are the legs of the ledger Test.
  3. §2.1, row A7′(b), "Used by", and §3.3, last row of the table: "Corollary 2 (ii)(b), as a hypothesis. (ii)(a)
     does not assume it: only the number $C_\beta\,t_{n,\mathcal C}$ enters there, to define $J^{\mathcal C}_n$."
- **N-8 (§0, note 10, §3.5; commentary).**
  1. §0, last bullet, and note 10: replace "whose scores have every moment of order below a chosen
     $\gamma/2\in(1,2)$ but no variance" and "whose scores have all moments of order below $\gamma/2$ and no variance"
     by "in which every score has all moments of order below $\gamma/2$ and one score has infinite variance" (with
     "a chosen $\gamma/2\in(1,2)$" kept in §0).
  2. §3.5, claim: fix the law. "$x_1$ Student's $t$ with $\gamma$ degrees of freedom (symmetric, continuous,
     $P(|x_1|>t)\sim c\,t^{-\gamma}$)". After "$E(x_1^2\varepsilon^2_{\mathcal C})=\infty$" add "(the score of $x_2$ has
     finite variance: $E(x_2^2\varepsilon^2_{\mathcal C})=Ex_1^2$)".
  3. §3.5, the stable limit: cite Feller (1971), §XVII.5, Corollary 2 and Theorem 3(ii), and §XVII.6 for the density
     (record V-4).
  4. §3.5, the display of the odds: "$(n\ge2)$" becomes "$(n\ge3)$".
  5. §3.5, "Reading", first sentence, becomes: "With A8(a) alone the empty target loses its posterior mass: the
     model $\{1\}$, whose candidate has a heavy-tailed score, has odds of order at least $\sqrt n$ against it. The
     gain in fit is of order $n^{4/\gamma-1}$, a power of $n$, against an Occam penalty of $\tfrac12\log n$."
  6. §3.5, last sentence ("The script is not in the repository; it can be supplied.") becomes: "The script is not
     in the repository. Phase 2 commits it with the proof file or drops these numbers; the argument does not use
     them."
- **N-9 (§3.1 step 6).** Replace the first sentence by: "For each coordinate $j$ of $Z$, the variables $Z_{ij}u_i$,
  $i\ge1$, are i.i.d., centred, with finite variance (the intercept coordinate by $Eu^2=\sigma^2_{\mathcal C}$, the
  others by (b)). Different coordinates of one observation may be dependent." Then: "Hartman–Wintner for each of the
  finitely many coordinates, on the intersection $\Omega_1$ of the events of probability one: …".
- **N-10 (§5 O-5).** Replace "When $S_0^{\mathcal C}\ne\mathcal C$ this is the exact order, by the lower bound
  $1/(1+\sqrt{n+1})$ of Prop. LB ([T2] note 3)." by: "When $\emptyset\ne S_0^{\mathcal C}\ne\mathcal C$ this is the
  exact order, by the lower bound $1/(1+\sqrt{n+1})$ of Prop. LB ([T2] note 3, which needs $1\le s_0<p$). For the
  empty target the comparison with the singletons should give the same order (seat CA); not checked."
- **N-11 (note 12; §5 O-4; §6 V-5).** Note 12, replace the last two sentences (from "It is note 4 of Theorem 2 …")
  by:
  > It is note 4 of Theorem 2, a remark outside that theorem. A line-checked proof is in the signed Corollary 3: Proposition SH ([C3] C.9) shows, for this example, $\Pi(1\in S\mid D_n)\to0$ in probability, by a direct computation from the closed form that uses neither Corollary 2 nor Lemma D⁺. The true model is $\{1\}$, so its posterior probability tends to 0. Phase 2 cites Proposition SH. The note stays commentary.

  O-4 and V-5 follow: for note 12 nothing is left to line-check; §3.5 is line-checked in phase 2 or deleted.
- **N-12 (Theorem 1 is signed; header, §3.3, §4, §5 O-1).**
  1. Header, after the line that defines [T1]: "Theorem 1 + Corollary 2(i) are signed in final form: [T1F] =
     `Dept/t1/THM1.md` (main `330e884d`; signature recorded in `Wave3/HQ_DECISIONS.md`, `82dfc41c`). Its Part A is
     §1.1–§1.5 of [T1]; its Part C proves Corollary 2(i). Section numbers [T1] §… are those of the phase-1 file."
  2. §3.3, "(i)": add "Corollary 2(i) is proved in [T1F], Part C. Phase 2 of this run cites it and does not re-prove
     it." Replace the paragraph "*A second, independent input for (i) (DRAFT_A; flag J-3).* …" by:
     > *Input of record for (i) (judge, J-3).* Corollary 2(i) is a signed statement with a signed proof ([T1F]). Phase 2 cites [T1F] for (i) and nothing else. It does not cite [C3]: Corollary 3 consumes Corollary 2, so the order is Theorem 1 → Corollary 2(i) → Corollary 3 (II-a). For the record, display (2) is also Lemma D⁺ as pinned in [C3] C.6 (same display, hypotheses, constants and threshold); the Corollary 3 REVISIT replaces that pin by a citation of Corollary 2(i).
  3. §4, the paragraph "Theorem 1 ([T1]; phase 1 signed, phase 2 running)" becomes:
     > **Theorem 1 ([T1F], signed).** Corollary 2(i) here is §1.3 of Theorem 1's signed statement, word for word from "Then". Nothing in this run changes it; a change would be a change to a signed statement.
  4. §4, Corollary 3 table, row "Lemma D⁺", column "Effect": add "HQ started this REVISIT (citations and pins only)
     at the Theorem 1 signature." In the row "O-7 of its phase-1 file" delete "(if J-1 is ruled for the proposed
     form)".
  5. §5, O-1 becomes: "**O-1 (closed).** Theorem 1 + Corollary 2(i) are signed in final form ([T1F]). J-3 is ruled:
     phase 2 cites [T1F] for (i)."
  6. §3.4: "the consumes rows 'Thm D', 'Thm S' replaced by [T1F] and [T2]".
- **N-13 (§5 list of unreachable sources; §6).** §6 header: "Part B is verified in `round1/CITE_VERIFY.md`
  (`419c0b56`); all 23 DOIs confirmed." Remove the marks "from memory" and "origin not stated". V-2: "(c) is the
  statement of record; second statement: Durrett (2019), Theorem 8.5.2, p. 418 (author's posted 5th edition); (a)
  and (b) unreachable, not needed". V-3: "Theorem 1, p. 119, VERIFIED". V-4: "Feller §XVII.5, Corollary 2 (p. 578)
  and Theorem 3(ii) (p. 580); density §XVII.6 (p. 582); Durrett Theorem 3.8.2 (p. 186); VERIFIED". §5, list: add de
  Acosta (1983), *Ann. Probab.* 11(2), 270–276, DOI 10.1214/aop/1176993596 (open access; the verifier's machine was
  refused; nothing waits on it); Hartman and Wintner (1941): "tried; JSTOR only; nothing waits on it".
- **N-14 (the rulings in the text). One line is statement side.**
  1. §1.3: delete the paragraph "*Flag J-1 (not part of the statement).* …".
  2. §0: "(flag J-1)" becomes "(judge, J-1)". §1.6, "Why", item 4: delete "Flag J-1.".
  3. §5: O-2 becomes "**O-2 (closed; J-1).** (ii)(b) takes all conclusions of the signed Theorem 2(b). The v1.1
     conclusions follow." O-3 becomes "**O-3 (closed; J-2).** The title is as proposed."
  4. §4, "Theorem 2 + Corollary 1": the sentence on O-11 becomes "[T2] phase 1, O-11 is answered: Corollary 2(ii)(b)
     takes all conclusions of Theorem 2(b), and the expectation form is checked for the candidate problem (§3.3)."
  5. §M and its "Flags for the judge" are the record of the round-1 merge. The round-2 text carries its own short
     table (item → where fixed) in their place.
  6. §2.1, row A8(b), status: "passed (REVISIT discharged; judge, round 1)". §2.2 header and §2.3: recopy the L-08
     Test from main after the ledger write below, and name that commit.

## Statement changes after this ruling

Against [LS] v1.1, and nothing else:
1. **Theorem 3.** No change to (i)–(iii) or to the paragraph on $f_0$. A8 is quoted as ledger row L-08. Title and
   plain English as ruled (J-2, N-6). Notes 1–5.
2. **Corollary 2(i).** The signed text of Theorem 1's statement (display (2), the sentence on $C_1$).
3. **Corollary 2(ii).** Re-anchored to the signed Theorem 2. In (b), the expectation bound and the rate for
   $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$ replace the limit (J-1). The two parentheticals of the (math) block
   move to note 7 (signed) and note 12 (commentary).
4. **Setting and plain English** written out (wording).

Hypotheses of both results: unchanged. No assumption is added, removed or changed.

## Ledger rulings

‹commit› = the commit that carries this file on `dept/theory-t3`.

**Row texts: none.** No NEW row, no CHANGES. The tags of §2.1 are accepted: Theorem 3 uses L-08 (a), (b);
Corollary 2 uses L-09, L-10, the candidate forms of L-03 … L-07, and L-01, L-02 through L-09, L-10. No theorem is
marked REVISIT by the ledger.

**L-08, Status.** "passed; Thm M REVISIT (wording only)" becomes:
> passed

The REVISIT is discharged: §1.2 quotes the row as it stands (script; three seats), and note 2 limits "used in (iii)
only" to this theorem. Neither is touched by a required fix.

**L-08, Test (append at the end of the cell; exact text).**
> Note on (a) (Theorem 3 judge, phase 1 R1): Song and Liang's Corollary 2 is an inclusion result, in probability: the posterior probability of the models that contain the projected support tends to one, $\pi(\tilde{\mathbf s}\subset\xi\mid D_n^{\mathbf s})\to1$ in probability (journal p. 957). "The support result" in (a) is this result. No result of their §2.3 gives the exact projected support.

**L-08, Evidence (append).**
> ; T3 phase 1 R1 JUDGE_RULINGS.md (dept/theory-t3 ‹commit›); T3 phase 1 R1 CITE_VERIFY.md (dept/theory-t3 419c0b56), V-1 and finding 3 (erratum to Cor 3 phase 1 R1 CITE_VERIFY.md, item 6(a): the display of Song and Liang's Corollary 2 has "$\subset\xi$"; that file is not edited)

**Other rows: none.** L-01 … L-07, L-09, L-10 are used as they are; their passes stand, and each Test applies to the
candidate problem as it stands (the candidate problem is a Gaussian linear model in its own right, R-M1(a)).

**"Theorems using it": no change.** "Thm M (any law)" is Theorem 3 and "Cor M1 (many candidates)" is Corollary 2;
both are in the cells of the rows used, with the right qualifiers. The label "any law" is a label and stays.

These are a status change that clears a mark, and Test and Evidence additions. No row text changes, so no REVISIT.
The words of the L-08 Test that the signed Corollary 3 files quote are not altered; text is only added after them.

**Suggested change-log line.**
> 2026-12-06: Theorem 3 judge, phase 1 R1 (dept/theory-t3 ‹commit›): rows L-01–L-10 used as they are (no NEW, no CHANGES; passes stand). L-08: "Thm M REVISIT (wording only)" cleared, status "passed"; Test gains a note on (a) (Song and Liang's Corollary 2 is inclusion in probability) and Evidence gains T3 V-1 with the erratum to Cor 3 R1 item 6(a). No row text or users cell changed; no REVISIT.

**Outside the ledger.**
- Corollary 3 carries its own rule (header of `COR3.md`). It is already under REVISIT for citations and pins since
  the Theorem 1 signature. This run adds only pointers to it: "Corollary 2, meaning of $O_P$" for "[LS] Thm S note
  5", and note 12 for "the example of [LS] Cor M1(ii)" (§4 of `MERGED.md`). They are due when [LS] Cor M1 is edited
  at the final signature of this run, not before.
- Corollary 2G: no REVISIT. Its Part II lists its conclusions. For its sentence "Corollary 2 holds exactly as stated
  in three cases", the reading is "Corollary 2 as locked at v1.1". This is a point for HQ; the signed file is not
  edited.

## Pause check

**No pause.** Round 1 of 5. No prover and no seat disputes that a statement is true. No empirical route is
proposed, so no threshold can fail.

## Phase-1 safe-stop check

**Verdict: not yet a safe stop. Round 2 is needed, as a fix-check only.** J1-1 changes a signed note, J1-2 adds a
section, and four nitpicks change wording inside §1.1, §1.4 and §1.5. Text inside the signed statement is not changed
by an edit list after the last review: the judge rules it resolved on the merged text. No new mathematics is
involved, and every text is given above.

Round 2: the provers apply J1-1, J1-2, the three flag rulings and N-1 … N-14 (`round1/PACKAGE.md`). The council
checks J1-1 and J1-2 and confirms the statement-side edits N-3 … N-6 and N-14(1) against this file. The judge
compares the signed text of the two rounds by script and rules.

Against the protocol's list:
1. **Issues.** J1-1 and J1-2 open until round 2. Nothing theorem-breaking in round 1.
2. **Every assumption has a passed test in the ledger.** Yes: L-01 … L-10, with the L-08 changes above. No row is
   pending and no citation is pending.
3. **The sketch uses every assumption.** Yes: §3.2 for every part of A8; §3.3 for A9′ (three clauses), A10 and the
   candidate forms of A3–A7′. An assumption that is a hypothesis of an input theorem and is used inside it counts as
   used.
4. **Haiku ledger check.** Not yet run; it runs on `PROPOSAL_FINAL.md`. Its list comes with the round-2 ruling. §1.2
   and §2.2 match the ledger on main today.
5. **Signature** by HQ and its two advisers.

**Owed, none a gate for phase 1.**
- Phase 2: the transfer line for the expectation form (J-1); the proof of (i) by citation of [T1F] (J-3); the law of
  the iterated logarithm cited from Einmahl and Li (2005), with Hartman and Wintner (1941) as the original
  attribution only, since it was not read; §3.5 line-checked or deleted; the pinned files [PM], [PD], [D12] not
  edited in place. The outer-probability convention ruled by HQ for all five theorems applies.
- HQ: the reading of the sentence in Corollary 2G; the pointer edits in Corollary 3 at the final signature.
- The $p=10^6$ design specification is still unread ([C3] O-8), so S-2 covers S1 and S2 only.
