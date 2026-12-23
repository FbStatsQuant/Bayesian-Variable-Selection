# LOCKED_STATEMENTS v1.1 → v1.2: every changed span, and the check against the signed text

Prover-F, 2026-12-06. File edited: `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` (not committed). Base: the file at `dept/theory-t1` `18c73fee` (= main), LOCK v1.1. Signed text: `Theory_work/Dept/t1/THM1.md`, Part A (§1.1–§1.5); its Part A at this commit is character-identical to Part A at main `330e884d`, the signature merge (checked by script). Lock change approved by HQ under owner delegation, 2026-12-06.

## 1. Summary

- Eight spans changed (S0–S7): three for the version (title, status line, change note) and five for the content (Thm D heading, Thm D (math), Thm D (plain English), Cor M1 item (i), Cor M1 plain English item (i)).
- The four statement and plain-English spans (S4–S7) equal the signed text after the substitutions listed in §3; the script check passes for all four.
- Nothing else in the file changed: the line diff of the old and new file has 7 hunks, each inside one of S0–S7 (§4).
- One judgement call, to confirm: S3, the heading of Thm D. Its old text said "Statement unchanged from the draft (Thm 3.1)", which is no longer true, so I changed it. If the heading is to stay as it was, revert S3 only.

## 2. Old → new text of every changed span

### S0. title (line 1) (v1.2 line 1)

**Old:**

> (Wave 1 Lead-A, v1.0.1 LOCKED, 2026-11-28; **v1.1, 2026-12-01**)

**New:**

> (Wave 1 Lead-A, v1.0.1 LOCKED, 2026-11-28; **v1.1, 2026-12-01**; **v1.2, 2026-12-06**)

### S1. status line (v1.2 line 3)

**Old:**

> **Status: LOCK v1.1 (2026-12-01): A6 is now the bounded signal-to-noise ratio, and the wording around A9′ and Thm M is corrected (two owner decisions, 2026-12-01). Check record: council PASS at R2, 2026-12-01 (R1 Opus 8.6, Sol 8.4, Neon 8.3; R2 Opus 9.1, Sol 9.6, Neon 9.4; reviews in `Theory_work/Dept/a6_snr/COUNCIL_R1/`, `COUNCIL_R2/`).**

**New:**

> **Status: LOCK v1.2 (2026-12-06): Thm D and Cor M1(i) gain the model-size clause, aligned with the signed Theorem 1 / Corollary 2(i) (`Theory_work/Dept/t1/THM1.md`, main `330e884d`); lock change approved by HQ under owner delegation. No other change.**
>
> *Record of the v1.1 lock.* LOCK v1.1 (2026-12-01): A6 is now the bounded signal-to-noise ratio, and the wording around A9′ and Thm M is corrected (two owner decisions, 2026-12-01). Check record: council PASS at R2, 2026-12-01 (R1 Opus 8.6, Sol 8.4, Neon 8.3; R2 Opus 9.1, Sol 9.6, Neon 9.4; reviews in `Theory_work/Dept/a6_snr/COUNCIL_R1/`, `COUNCIL_R2/`).

### S2. change history (new bullet after the v1.1 bullet) (v1.2 line 32)

**Old:** (no v1.2 bullet; the history ended with the v1.1 bullet)

**New (added bullet):**

> - **v1.2 (2026-12-06):** Thm D and Cor M1(i) gain the model-size clause, aligned with the signed Theorem 1 / Corollary 2(i) (THM1.md, main 330e884d); lock change approved by HQ under owner delegation. No other change.
>   Edits in this file: the heading, (math) and (plain English) of Thm D; item (i) of Cor M1 and item (i) of its plain
>   English. Old and new texts, with the check against the signed text: `Theory_work/Dept/t1/LS_V12_DIFF.md`.

### S3. Thm D, heading (v1.2 line 244)

**Old:**

> ### Thm D — Consistency of the fitted density (SL Thms 1–2, Cor 1). Statement unchanged from the draft (Thm 3.1)

**New:**

> ### Thm D — Consistency of the fitted density, with the model size (SL Thms 1–2, Cor 1). The draft's statement (Thm 3.1) with the model-size clause added (v1.2)

### S4. Thm D, (math) (v1.2 line 246)

**Old:**

> **(math)** Assume A1–A6. There are fixed constants $c_H>0$ and $M_0$, depending only on $s,A,L,c_\psi,\bar\kappa$ (with $a_0=b_0=0.01$ fixed), such that, for every fixed $M\ge M_0$ and all
> $n\ge n_0(M)$,
> $$P^*\big[\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}\big]\le n^{-c_HM},\qquad \epsilon_n=\sqrt{M\log n/n}.$$

**New:**

> **(math)** Assume A1–A6. There are fixed constants $c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s,A,L,c_\psi,\bar\kappa)$
> (with $a_0=b_0=0.01$ fixed), such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
> $$P^*\Big[\,\Pi\big\{d_H(f,f^*)>\epsilon_n\ \ \text{or}\ \ |S|>s_0+C_1M\ \big|\ D_n\big\}>n^{-c_HM}\Big]\ \le\ n^{-c_HM},\qquad\epsilon_n=\sqrt{M\log n/n}.$$
> The constant $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only.
> Here $n_0(M)$ depends only on $M$, on the constants, and on the index $n_{C_qM+1}$ from which A4 and A5 hold on sets of
> at most $(C_qM+1)\log n$ predictors.

### S5. Thm D, (plain English) (v1.2 line 252)

**Old:**

> **(plain English)** Except on data sets of probability at most $n^{-c_HM}$, the posterior gives at most that much
> probability to joint laws of $(x,y)$ farther than $\sqrt{M\log n/n}$ from the truth. No beta-min condition and no fixed
> eigenvalue floor are needed.

**New:**

> **(plain English)** Except on data sets of total probability at most $n^{-c_HM}$, the posterior gives at most that much
> probability to (a) joint laws of $(x,y)$ farther than $\sqrt{M\log n/n}$ from the truth and (b) models with more than
> $C_1M$ predictors beyond the number of true ones. So posterior mass at least $1-n^{-c_HM}$ is on draws that meet both
> bounds: the posterior contracts at the rate $\sqrt{\log n/n}$, and the models it supports exceed the true model size by
> at most a fixed number of predictors, however many predictors there are. Part (b) bounds how many predictors are
> selected; it does not say that they are the true ones (Thm S treats their identities). No beta-min condition and
> no fixed eigenvalue floor are needed; what is asked is that no predictor is an exact or near-exact linear combination
> of a few others (A5). $s_0=0$ and arbitrarily small effects are covered.

### S6. Cor M1, item (i) (v1.2 line 374)

**Old:**

> - **(i)** The conclusion of Thm D holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$, and with
>   $s_{\mathcal C}$ in place of $s$ in the constants.

**New:**

> - **(i)** The conclusion of Thm D holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$,
>   $S_0^{\mathcal C}$ in place of $S_0$, and $s_{\mathcal C}$ in place of $s$ in the constants. In full: there are fixed
>   $c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, such that, for every fixed
>   $M\ge M_0$ and all $n\ge n_0(M)$,
>   $$P^*\Big[\,\Pi\big\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\ \big|\ D_n^{\mathcal C}\big\}>n^{-c_HM}\Big]\ \le\ n^{-c_HM}.$$
>   The constant $C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only.
>   $n_0(M)$ is that of Thm D with the candidate-problem index $n_{C_qM+1}$, $C_q$ computed at $s_{\mathcal C}$. The size
>   threshold is centred at the actual size of the projected support (it may be 0); the bound $s_{\mathcal C}$ enters only the
>   constants.

### S7. Cor M1, (plain English), item (i) (v1.2 line 396)

**Old:**

> (i) Under A10 and the candidate A3–A6, the posterior concentrates on joint laws of $(x_{\mathcal C},y)$ within
> $\sqrt{M\log n/n}$ of $f_0$, the law built from the best linear predictor from the candidates. This concerns the fitted
> law only: it says nothing about which candidates are selected, or about individual coefficients.

**New:**

> (i) Under A10 and the candidate A3–A6, the conclusion of Thm D holds for the candidate problem: the fitted law of $(x_{\mathcal C},y)$ is within $\sqrt{M\log n/n}$ of $f_0$, the law built from
> the best linear predictor from the candidates, and the fitted models have at most $C_1M$ candidates more than that
> predictor uses. This bounds how many candidates are selected. It does not say which, and it says nothing about
> individual coefficients.

## 3. Script check: the new Thm D and Cor M1(i) spans against `THM1.md` Part A

Rule: take the new lock span, drop the lock's own label at its start, take the matching signed passage, apply the listed substitutions to the signed passage, collapse every run of white space to one space in both, and compare the two strings exactly.

| Span | Signed passage | Lock label dropped | Substitutions applied to the signed passage | Result |
|---|---|---|---|---|
| S4 | the whole of §1.2 of Part A; the lock has no display numbers | `**(math)**` | `\tag{1}` → `(nothing)` | **EQUAL** |
| S5 | the *Theorem 1.* paragraph of §1.4; the lock calls Theorem 2 "Thm S" | `**(plain English)**` | `*Theorem 1.* ` → `(nothing)`; `(Theorem 2 treats their identities)` → `(Thm S treats their identities)` | **EQUAL** |
| S6 | §1.3 of Part A from "Then the conclusion …" to "… enters only the constants." | `- **(i)**` | `Then the conclusion of Theorem 1 holds` → `The conclusion of Thm D holds`; `$n_0(M)$ is that of Theorem 1 with` → `$n_0(M)$ is that of Thm D with`; `\tag{2}` → `(nothing)` | **EQUAL** |
| S7 | the *Corollary 2(i).* paragraph of §1.4 from "the fitted law of …" to its end | `(i) Under A10 and the candidate A3–A6,` | none | **EQUAL** |

**Why each difference from the signed text exists (all are the lock's own notation or structure).**
- *`\tag{1}`, `\tag{2}` dropped.* The lock numbers no display.
- *"Theorem 1" → "Thm D", "Theorem 2" → "Thm S".* The lock uses its working labels ([LS] "Numbering").
- *"Then the conclusion …" → "The conclusion …" (S6).* In the lock the hypotheses of Cor M1 are a preamble and (i) is a list item; the preamble is unchanged.
- *Signed sentences of §1.3 not copied into S6:* the first two ("Let $\mathcal C=\mathcal C_n$ …", "Assume A9′ and A10, … (hypotheses unchanged from [LS] Cor M1)."), because they are the lock's own, unchanged preamble of Cor M1, with the same hypotheses; and the last ("Corollary 2(ii) is not touched."), which describes the change and is not statement content.
- *Lead of S7.* The signed paragraph opens "If the measured candidates leave normal noise of constant variance behind (A9′), the same holds for the candidate problem:". The lock's plain-English paragraph already opens with that condition, and its item (i) keeps its own lead, "(i) Under A10 and the candidate A3–A6,", followed by "the conclusion of Thm D holds for the candidate problem:" (the signed "the same holds for the candidate problem:" in the lock's labels; judge E-1, `SIGNATURE_LEDGER_RULING.md` §5). From "the fitted law of" to the end the text is the signed one.
- *Labels `**(math)**`, `**(plain English)**`, `- **(i)**`, `(i)`.* The lock's layout.
- *Not carried into the lock, by the scope of this change:* the setting §1.1 (the lock's §0 is unchanged; $|S|$ is the number of predictors in the model) and the signed notes of §1.5.

## 4. Nothing else changed

Line diff of the file before and after (old lines → new lines):

| Hunk | v1.1 lines | v1.2 lines | Span |
|---|---|---|---|
| replace | 1–1 | 1–1 | S0 (title) |
| replace | 3–3 | 3–5 | S1 (status line and the record of the v1.1 lock) |
| insert | after 29 | 32–34 | S2 (change note) |
| replace | 239–239 | 244–244 | S3 (Thm D heading) |
| replace | 241–246 | 246–259 | S4, S5 (Thm D (math) and (plain English)) |
| replace | 361–362 | 374–382 | S6 (Cor M1 (i)) |
| replace | 376–378 | 396–399 | S7 (Cor M1 plain English (i)) |

The version history up to v1.1 is intact: the v1.0 … v1.1 bullets and the "Record of the v1.0.1 lock" paragraph are unchanged, and the old status sentence is kept, word for word, as "Record of the v1.1 lock".

## 5. Left as it was, for the manager to note

These parts of the lock touch Thm D or Cor M1(i) and were **not** changed, because the order was "no other change".
- **Thm D note (3)** (v1.2 line 267): "Optional corollary (supplement): $\Pi\{d_H>\epsilon_n\mid D_n\}\to0$ almost surely when $c_HM>1$". The signed note 8 adds that the almost-sure form now covers both parts (`THM1.md` C.8). The lock's sentence is still true; it is narrower.
- **Thm D notes (1), (2)**: unchanged and still correct; the signed text now also states the dependence of $n_0(M)$ inside (math), so note (2) repeats part of it.
- **The A7′ paragraph "Two floors"**: "the paper claims A5's necessity only for density (Prop. NEC, fixed-design core)". This is the sentence already flagged for Writing and HQ (`THM1.md` G-4); Proposition C of `THM1.md` is the proved defence of A5 for the size clause.
- **§1a, §3, §4** (assumption table, dropped items, Song–Liang map): unchanged; none states the conclusion of Thm D.
- **Cor M1 note (1)** and the prose rule on stand-ins: unchanged.
- **Line numbers.** Earlier files cite v1.1 line numbers of this file (for example l.149–150, l.241–243, l.361–362, l.377–378). In v1.2 the text below the header moved down by the hunks above: the "Two floors" sentence is at l.154–155, Thm D (math) starts at l.246, Cor M1 (i) at l.374, and its plain-English item (i) at l.396.

## 6. How the check was run

A Python script (kept outside the repo) built the four new spans from Part A of `THM1.md`, wrote them into the lock file, and then compared each span as in §3. It also asserted that Part A of `THM1.md` in this worktree equals Part A at main `330e884d`, and that the line diff of the lock file has exactly the hunks of §4. All assertions passed.
