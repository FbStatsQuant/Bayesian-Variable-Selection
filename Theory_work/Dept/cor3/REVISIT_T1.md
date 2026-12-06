VERDICT: REVISIT for citations and pins only. 20 edits to COR3.md, listed below, citing [LS] v1.2 (addendum, §3a). No statement, assumption or mathematics changes. Ledger: none.

# Corollary 3: REVISIT after the signature of Theorem 1 + Corollary 2(i) (judge ruling)

Judge: Fable 5.2, effort high, 2026-12-06. Order: HQ, "Run the Cor 3 REVISIT (citations and pins only) as planned"
(`Wave3/HQ_DECISIONS.md`, main `82dfc41c`). Plan: `Dept/t1/phase1/PROPOSAL_FINAL.md`, O-4; `Dept/t1/THM1.md`, G-2.
Read: `Dept/cor3/COR3.md` at main `82dfc41c` (sha256 `e126a04ffe82b1aa`, LF-normalised, first 16; every line that
names Lemma D⁺, a pin, [PD], [PM] Lemma R-M1, L-SCALE or DIST-1); `Dept/t1/THM1.md` at the same commit (sha256
`53242f532df05446`, last changed at `1a490eb3`): Part A §1.1–§1.5, C.2 with Lemma C.2, C.7, G-2; the ledger on main.
Line numbers below are those of `COR3.md` at `82dfc41c`. Line breaks inside a quoted passage are markup.

## 1. Ruling

Until now (II-a) and the headline rested on **Lemma D⁺**, a display from the proof of Theorem 1, pinned to lines of
`wave2/D/PROOF.md`. Theorem 1 and Corollary 2(i) are now signed with the model-size clause. The same display is
display (2) of Corollary 2(i). So Corollary 3 cites Corollary 2(i) as an input from another theorem, and the pins of
Lemma D⁺ and the derivation written in C.6 are no longer needed.

**No statement, assumption or mathematics changes.** The display of (II-a), its constants, its thresholds and every
proof step stay. Three sentences of Part A change, in citation only (R-8, R-9, R-10). The edits below are the whole
list; nothing else in `COR3.md` changes.

## 2. Corollary 2(i) as signed gives exactly what C.6 needs

| C.6 needs | Where Corollary 2(i) gives it (`Dept/t1/THM1.md`) | Verdict |
|---|---|---|
| The display $P^*[\Pi\{d_H(f,f_0)>\epsilon_n\ \text{or}\ \lvert S\rvert>\lvert S_0^{\mathcal C}\rvert+C_1M\mid D_n^{\mathcal C}\}>n^{-c_HM}]\le n^{-c_HM}$, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$ | §1.3, display (2) | the same display |
| The hypotheses of Part II: $\mathcal C_n$ fixed before the data, $2\le\lvert\mathcal C\rvert\le n^A$, A9′, A10, candidate A4–A6 | §1.3, first sentences ("hypotheses unchanged from [LS] Cor M1") | the same |
| $c_H$, $M_0$, $n_0(M)$ are those of [LS] Cor M1(i), which the signed (II-a) names | §1.5 note 3 ("the same $c_H$, $M_0$, $n_0(M)$"); C.7, "Relation to Lemma D⁺" | the same |
| $C_1>0$, depending only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ | §1.3 ("The constant $C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only"); Lemma C.2; C.7 item 4 | given. $C_1=33/C_\star^2$ is one value of the $C'_\star/C_\star^2$ of Lemma D⁺ |
| $n\ge n_0(M)$ implies $n\ge n_{C_qM+1}$, the candidate A4 onset (C.6 Step 1) | §1.3, last paragraph; §1.5 note 2: $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$ | given, in signed text |
| The same posterior, the same $f$ (plug-in intercept $\bar y-\bar x^\top\beta$), the same $d_H$ | §1.1, "Posterior", "The law attached to a draw", "Distance" | the same as C.0 (P1)–(P4) and Lemma A |
| Data sets with a constant response or fewer than two retained candidates: posterior probability read as 1 | §1.1, "Other data sets" | the convention of C.0 |
| $S_0^{\mathcal C}=\emptyset$ is allowed | §1.3 ("it may be 0") | given |

C.6 uses nothing else of its input: Step 2 is deterministic and Step 3 is an inclusion of events. An inclusion also
holds for outer probabilities, so the reading of $P^*$ in [T1] C.7 item 2(d) passes through without a new step.
(II-b) is untouched: its input is Corollary 2(ii)(b), which Theorem 1 did not change.

## 3. Edit list for COR3.md (old → new; nothing else)

[T1] is the label of `Dept/t1/THM1.md` introduced by R-4.

**R-1 (header, l.3).** After "(advisers Fable AGREE / Astra AGREE).**" insert:

> **REVISIT after the signature of Theorem 1 (citations and pins only) applied 2026-12-06: `Dept/cor3/REVISIT_T1.md`.**

**R-2 (header, l.5–6).** Old: "Lemma D⁺ was accepted by HQ at the phase-1 signature as a pinned checked lemma." New:

> When Corollary 3 was signed, the input of (II-a) was Lemma D⁺, a display from the proof of Theorem 1, accepted by HQ as a pinned checked lemma. Theorem 1 and Corollary 2(i) are now signed with the model-size clause, and the input is Corollary 2(i) ([T1] §1.3, display (2)): the same display, hypotheses and constants.

**R-3 (header, l.7–8).** Old: "with the edits of §5 and §7 of `phase2/round2/JUDGE_RULINGS.md` and no other." New:

> with the edits of §5 and §7 of `phase2/round2/JUDGE_RULINGS.md` and the edits of `Dept/cor3/REVISIT_T1.md`, and no other.

**R-4 (label key, l.12 and l.14–15).**
(a) l.12. Old: "[LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1)." New:

> [LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.2; it differs from v1.1 only in Thm D and Cor M1(i), which gain the signed model-size clause).

(b) l.14–15. Old: "L-SCALE = `Dept/wave2/shared/L-SCALE.md`. **Theorem 3** = Thm M of [LS];
**Corollary 2** = Cor M1 of [LS], with A9′." New:

> [T1] = `Dept/t1/THM1.md` (Theorem 1 and Corollary 2(i), signed 2026-12-06). **Theorem 3** = Thm M of [LS]; **Corollary 2(i)** = Corollary 2(i) of [T1], §1.3, locked as Cor M1(i) in [LS] v1.2; **Corollary 2(ii)** = Cor M1(ii) of [LS], with A9′.

**R-5 (l.17).** Old: "Part A is the signed text, copied by script." New:

> Part A is the signed text, copied by script, with the text-only edits named below.

**R-6 (pins, l.21–27).** Replace the whole paragraph, from "**Inputs as locked at [LS] v1.1" to "Part I for Lemma M0.", by:

> **Inputs: Theorem 3 = Thm M and Corollary 2(ii)(b) = Cor M1(ii)(b), as locked at [LS] v1.2 (both unchanged from v1.1); Corollary 2(i) as signed in [T1] (§1.3, with §1.5 note 2; main `330e884d`; file sha256 `53242f532df05446` @ `1a490eb3`) and locked as Cor M1(i) in [LS] v1.2. A change to one of these statements marks Corollary 3 REVISIT.** A change to [T1] outside §1.1–§1.3 and note 2 (its status line, for example) does not.
> Also consumed, as checked lemmas at these pins: [DES] v1.1 §3 (`7574af0fb7d0be6d` @ `97b9b890`); [SC] (1)(a), (1)(c), (2)(c) (`a24fa9fec91f7b1d` @ `3def1282`); [HL] §4 (`d37295316eda3ac8` @ `386c1992`); [PM] Lemma M0 and Lemma R-M1(a) (`92a063a7dd52b1b4` @ `97b9b890`); [PD] Lemma D-3.1(b) (`917441014785cc60` @ `97b9b890`). A change to one of them marks the part that uses it REVISIT: C.7 for [DES] and [PD]; C.3, C.5, C.7 and C.9 for [SC]; C.4 and C.6 for [HL]; Part I for Lemma M0; C.8 for Lemma R-M1(a).

**R-7 (l.35).** After the line "Text-only edit at sign-off: §1.5 note 3 (lower bound, now proved by Proposition SH)" add the line:

> Text-only edits at the REVISIT after Theorem 1 (citation only; `Dept/cor3/REVISIT_T1.md`): §0, first line "For the owner"; §1.3 (II-a), first sentence; §1.7, row (II-a), first two sentences of the third cell.

**R-8 (Part A heading, l.37, and §0, l.53–55).**
(a) Heading. Old: "cross-references to §2.3 and §3.4 inside Part A are to `phase1/PROPOSAL_FINAL.md`; Lemma D⁺ is quoted in C.6)". New:

> with the text-only edits named in the header; Corollary 2(i) is quoted in C.6)

(b) §0, first bullet. Old: "- The headline consumes Lemma D⁺ (§3.4), a display from the proof of Theorem 1, which has not yet been through the 12-05 protocol. The judge accepted it as a pinned checked lemma. If the owner declines, (II-a) is withdrawn and the headline is (II-b)." New:

> - The headline consumes Corollary 2(i) (density and model size), signed with Theorem 1 (`Dept/t1/THM1.md`). When Corollary 3 was signed, this input was Lemma D⁺: the same display, taken from the proof of Theorem 1 as a pinned checked lemma.

**R-9 (§1.3 (II-a), l.103–104).** Old: "Let $c_H$, $M_0$ be the constants of Corollary 2(i) and $C_1$ the constant of Lemma D⁺ (§3.4), which depends only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$." New (the text of O-4):

> Let $c_H$, $M_0$ and $C_1$ be constants of Corollary 2(i), with $C_1$ depending only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$.

**R-10 (§1.7, row (II-a), third cell, l.219).**
(a) Old: "Lemma D⁺ read in coefficient units through Lemma HL." New:

> Corollary 2(i) read in coefficient units through Lemma HL.

(b) Old: "[LS] says of Cor M1(i): "it says nothing about … individual coefficients"." New:

> Its plain English ([T1] §1.4; locked as Cor M1(i) in [LS] v1.2) says: "it says nothing about individual coefficients".

The quoted words are those of signed [T1] §1.4. The v1.1 sentence that the old text quoted is one of the two [LS]
passages that v1.2 changes, so the quotation moves to the signed text.

**R-11 (C.6, l.563–594).** Replace everything from the line "> **Lemma D⁺ (density and model size; …" to the end of derivation item 4 ("…so the bound of Step 5 holds for $\mathrm{Bad}_t$ itself.)") by:

> > **Input: Corollary 2(i)** ([T1] §1.3, display (2); signed; locked as Cor M1(i) in [LS] v1.2). Under the hypotheses above there are fixed $c_H>0$,
> > $M_0\ge1$ and $C_1>0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, with $C_1$ depending on
> > $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only, such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
> > $$P^*\Big[\,\Pi\big\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\ \big|\ D_n^{\mathcal C}\big\}>n^{-c_HM}\Big]\ \le\ n^{-c_HM}.$$
> > Here $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$ with the candidate-problem onset $n_{C_qM+1}$, $C_q$ computed at
> > $s_{\mathcal C}$ ([T1] §1.3 and §1.5 note 2). On a data set with a constant response or fewer than two retained
> > candidates the posterior probability in the display is read as 1 ([T1] §1.1), which is the convention of C.0.
>
> It is used as a conclusion; nothing inside its proof is used. The posterior, the fitted law $f$ and the distance
> $d_H$ of [T1] §1.1 are those of C.0. *History.* When Corollary 3 was signed, this display was Lemma D⁺, pinned to
> lines of the proof of Theorem 1, and a derivation from those lines stood here. That derivation is now [T1] C.7;
> the display, the hypotheses and the constants are the same ([T1] C.7, last paragraph).

The display is display (2) of [T1] §1.3, copied without its tag.

**R-12 (C.6 Step 1, l.601).** Old: "([PD] §3.3: $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$)". New:

> ([T1] §1.3 and §1.5 note 2: $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$, with the candidate-problem onset)

**R-13 (C.8, bullet "§1.7", l.776–778).** Old: "(II-a) is Lemma D⁺ read through Lemma HL: C.6;" New: "(II-a) is Corollary 2(i) read through Lemma HL: C.6;". And old: "and Lemma D⁺ is the display of the proof of Theorem 1." New:

> and Corollary 2(i) is then Theorem 1 ([T1] §1.2, display (1)).

**R-14 (Part D, l.1046–1048, 1053, 1054).**
(a) Replace the three rows "Corollary 2(i), Corollary 2(ii)(a)", "**Lemma D⁺**" and "L-SCALE §3 items 4–6" by the two rows:

> | Corollary 2(i) ([T1] §1.3, display (2); §1.5 note 2; [LS] v1.2 Cor M1(i)) | input from another theorem | used in C.6, conclusion only |
> | Corollary 2(ii)(a) | — | conclusion not used |

(b) Row [PM] Lemma R-M1. New:

> | [PM] Lemma R-M1(a) | checked lemma | cited in C.8 (scope sentence) |

(c) Row [PD] Lemma D-3.1(b): "checked lemma (in the pin)" becomes "checked lemma".

**R-15 (Part E, l.1075).** Old: "(II-a): Lemma D⁺ covers $|S_0^{\mathcal C}|=0$ (A2 allows $s_0=0$; [LS] Thm D);" New:

> (II-a): Corollary 2(i) covers $|S_0^{\mathcal C}|=0$ ([T1] §1.3: the centre of the size clause "may be 0");

**R-16 (Part E, l.1084–1085).** Old: "(II-a): such data sets are inside the event of Lemma D⁺ (C.6, derivation line 4), so they are counted in the bound $n^{-c_HM}$." New:

> (II-a): such data sets are inside the event of Corollary 2(i) ([T1] §1.1: they count as failures), so they are counted in the bound $n^{-c_HM}$.

**R-17 (Part F, F-7, l.1158–1159).** Replace the item by:

> - **F-7. Dependence on Corollary 2(i).** (II-a) and the headline rest on Corollary 2(i) as signed in [T1]; Part I and (II-b) do not. If that statement changes (REVISIT line in the header), C.6 is the only section affected. Until Theorem 1 was signed this input was the pinned Lemma D⁺ (`Dept/cor3/REVISIT_T1.md`).

**R-18 (Part F, F-9, l.1162).** Old: "O-1 is covered by HQ's acceptance of the pin," New:

> O-1 is closed: Theorem 1 and Corollary 2(i) are signed with the size clause ([T1]), as O-1 asked,

**R-19 (Part G, l.1184–1191).**
(a) Old: "**Inputs from other theorems** (as locked at [LS] v1.1): Thm M(i) in C.4; Thm M(ii) in C.5; Cor M1(ii)(b) in C.7." New:

> **Inputs from other theorems.** As locked at [LS] v1.2 (unchanged from v1.1): Thm M(i) in C.4; Thm M(ii) in C.5; Cor M1(ii)(b) in C.7. As signed in [T1] and locked as Cor M1(i) in [LS] v1.2: Corollary 2(i) (§1.3, display (2); §1.5 note 2) in C.6.

(b) Delete the line "**Pinned lemma.** Lemma D⁺, source as quoted in C.6." and the blank line after it.
(c) In "Checked lemmas of the repository": delete "`Dept/wave2/shared/L-SCALE.md` §3 items 4–6; ", and "Lemma R-M1(a)–(d)" becomes "Lemma R-M1(a)".

**R-20 (the remaining mentions).** In these eleven places "Lemma D⁺" becomes "Corollary 2(i)", and nothing else in
the sentence changes: Part B, rows A9′, A3 and A5 (l.228, 230, 232); C.6 Step 2 (l.612); C.6 Step 3, twice (l.615,
616); C.6 "Standardised coefficients" (l.629); C.6 "Constants" (l.631); C.6 "Where the hypotheses enter", twice
(l.637, 639); Part E, "Constants" (l.1104).

**Not edited by this REVISIT:** `phase1/PROPOSAL_FINAL.md` and the files under `phase2/` (records of the signature);
`THM1.md`; [LS] (its v1.2 is written by its own owner and lands on main first, §3a).
The sentence "The names B1 and B2 inside [DES] and [PD] are the W3-DIST bridge lemmas" stays. C.7 keeps its citation
of [PD] Lemma D-3.1(b), and C.8 its citation of [PM] Lemma R-M1(a).

## 3a. Addendum: [LS] v1.2 (manager's note of 2026-12-06, after HQ approved it)

HQ approved `LOCKED_STATEMENTS.md` v1.2: Thm D and Cor M1(i) gain the signed model-size clause, and nothing else
changes. It lands on main before the `COR3.md` edits, in the same bundle. I wrote this section before v1.2 was on
main (main `82dfc41c` still has v1.1, sha256 `750278434503e4d0`), so I have not read it; item 8 of §5 checks it.

**What changed in the edit list above.** Seven texts now cite [LS] v1.2: R-4(a) (new: the version in the label key),
R-4(b), R-6, R-10(b) (new), R-11, R-14(a) and R-19(a). The count stays at 20 edits. Still citations only.

**Where `COR3.md` cites the lock, and what happens to each.**

| Citation of [LS] in `COR3.md` | Changed by v1.2? | Edit |
|---|---|---|
| Cor M1(i), as the input of (II-a) (header, C.6, Parts D and G) | yes: the size clause | cited as [T1] §1.3 and [LS] v1.2 Cor M1(i): R-4(b), R-6, R-11, R-14(a), R-19(a) |
| Cor M1(i), plain-English quotation in §1.7 (l.219) | yes | R-10(b): the quotation is taken from signed [T1] §1.4 |
| Thm D (l.1075, "[LS] Thm D") | yes | already replaced by [T1] §1.3 in R-15; no [LS] citation is left there |
| Thm M(i), (ii); Cor M1(ii), (ii)(b); §0; §1; Thm S note 5; the remark after A9′; "candidate form … as in [LS] Cor M1" (hypotheses) | no | none. They read at v1.2 through the label key (R-4(a)) |

**Does any `COR3.md` pin to [LS] change?** `COR3.md` holds no hash of [LS]; it cites [LS] by version only. So no
hash changes. The version label changes from v1.1 to v1.2 in three places: the label key (R-4(a)), the inputs line
(R-6) and Part G (R-19(a)). I add no hash for [LS]: the inputs line is a rule on statements, and the statements of
Theorem 3 and Corollary 2(ii)(b) are the same at both versions.

**Order.** Prover-F applies the list only after v1.2 is on main. If v1.2 turns out to change anything outside Thm D
and Cor M1(i) that `COR3.md` cites (item 8 of §5), stop and return to me before editing.

## 4. Ledger

**None.** No row text, Test, Evidence, Status or "Theorems using it" cell changes. Corollary 3 uses the same ten
rows L-01 … L-10 in the same places; Part B changes only the name of the input in three "Where in the proof" cells
(R-20). The status of Corollary 3 after the edit is signed, with the REVISIT closed; no theorem is marked REVISIT by
it.

## 5. What the Haiku check of the edited COR3.md must cover

Run it on the edited `COR3.md` against `COR3.md` at main `82dfc41c` (sha256 `e126a04ffe82b1aa`), this file,
`Dept/t1/THM1.md` and the ledger at the current main commit. Name the commits in the report. Mechanical; no
mathematics.

1. **Every edit applied exactly.** For R-1 … R-19: the new text is present and the old text is absent. For R-20:
   the eleven sentences read "Corollary 2(i)" and are otherwise identical.
2. **Nothing else changed.** Every hunk of the diff between the two versions of `COR3.md` maps to one of R-1 … R-20.
3. **Part A.** Equal to `phase1/PROPOSAL_FINAL.md` §0 and §1.1–§1.7 (heading levels shifted by one), except: note 3
   of §1.5 (the sign-off text, `phase2/round2/JUDGE_RULINGS.md` §7), and the three new texts of R-8(b), R-9, R-10.
4. **The quoted display.** The display in the C.6 input block equals display (2) of `THM1.md` §1.3, character for
   character, without `\tag{2}`.
5. **Strings.** "Lemma D⁺" occurs exactly four times: header (R-2), §0 first bullet (R-8(b)), C.6 history (R-11),
   F-7 (R-17). These strings do not occur: "§3.4", "L-SCALE", "DIST-1", "D-3.1(c2)", "R-M1(a)–(d)", "derivation
   line 4", "Pinned lemma".
6. **Pins.** The sha256 values in the header (R-6) equal the files' LF-normalised sha256, first 16, at the commit
   checked. If `THM1.md` has changed since `1a490eb3` only in its status line, report the new hash as a FLAG; the
   manager then updates that one hash.
7. **Ledger.** Items 6.1–6.3 of `phase2/round2/JUDGE_RULINGS.md` again: the ten row texts of Part B equal the
   ledger's; tags are L-01 … L-10 only (and "L-28 onward" in the header); each of the ten rows names "Corollary 3"
   with its qualifier. "cand." for "candidate form" is not a difference.

8. **[LS] v1.2.** (a) The header of `Dept/wave1_plan/LOCKED_STATEMENTS.md` at the commit checked says v1.2.
   (b) Every hunk of its diff against v1.1 (`97b9b890`, sha256 `750278434503e4d0`) lies in the header and change
   history, in Thm D, or in Cor M1(i) (statement, plain English, notes of these two items, and a table row that
   names them). No hunk touches §0, A1–A10, Thm M, Cor M1(ii), Thm S or the remark after A9′. (c) The display of
   Cor M1(i) in v1.2 equals display (2) of `THM1.md` §1.3 up to markup. (d) In `COR3.md` the string "[LS] v1.1" does
   not occur; "(v1.1)" remains only after [PD] and [DES]. A failure of (b) or (c) is a finding about [LS]: report
   it to the manager, who returns it to the judge before `COR3.md` is edited.

In item 3, R-10 now has two new texts, (a) and (b). In item 1, R-4 has two parts.

A difference in markup only (line breaks, table escapes) is reported as markup and is not a failure.
