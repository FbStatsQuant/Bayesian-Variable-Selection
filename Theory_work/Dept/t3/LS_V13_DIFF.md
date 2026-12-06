# LOCKED_STATEMENTS v1.2 → v1.3: every changed span, the check against the signed texts, and the pointers into the lock

Prover-F, 2026-12-07. File edited: `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` (not committed). Base: the file at `dept/theory-t3` `f1a4267e`, LOCK v1.2 (LF-normalised sha256 `10a7c7d50a8d9b63`); v1.3 has `c64ad819f6a14913`. Lock change approved by HQ under owner delegation (12-06/07); scope as in `phase2/round1/JUDGE_RULINGS.md`, "Owed at the final signature", item 1, with Thm S aligned in the same change (HQ).

**Signed sources.** [T3] = `Theory_work/Dept/t3/phase1/PROPOSAL_FINAL.md`, Part A (§1.1–§1.5; frozen; it is Part A of `THM3.md`). [T2] = `Theory_work/Dept/t2/THM2.md`, Part A (§1.1–§1.4; signed, on main). `Theory_work/Dept/t1/THM1.md`, Part A §1.3, for Cor M1(i).

## 1. Summary

- **Header:** title, status line (the v1.2 status is kept as "Record of the v1.2 lock"), and the dated change note.
- **A8:** the parenthesis "(used only for exact support)" leaves clause (b). The A8 sentence now equals ledger row L-08 and the row quoted in the signed Theorem 3.
- **Thm S:** (math) and (plain English) are the signed Theorem 2, word for word. Note (5) is the signed paragraph "Meaning of $O_P$", under its lock label. Note (7), which called the expectation bound a target, is replaced by the signed notes 6 and 7. The constants line before (math) is replaced by three bullets of the signed setting. The heading and notes (1)–(4), (6) are untouched, and every label (1)–(7) is kept.
- **Thm M:** heading, (plain English) and notes are the signed ones (notes 1–5). In (math), (i)–(iii) and the paragraph on $f_0$ are unchanged; the signed sentence that says what "Assume A8(a)" means is added.
- **Cor M1:** the hypotheses, item (ii) with "Meaning of $O_P$", the plain English other than item (i), and the notes (signed notes 6–9, and note 12 as commentary) are the signed ones. The inherited-hypotheses parenthetical is now note (7); the $\sqrt2$ example is note (12), still under Cor M1. Item (i) and its plain English are character-identical to v1.2. Five bullets of the signed setting are added as conventions.
- **Unchanged:** §0, A1–A7′, A9′, A10, §1a, Thm D, Cor S1, §3–§5. The line diff has 17 hunks, all inside the header, the A8 paragraph or the three blocks Thm S, Thm M, Cor M1 (§5).
- **Script check:** 21 comparisons, all EQUAL (§3).

## 2. Points to confirm (judgement calls)

1. **Conventions paragraphs (TS-1, CM-1).** The signed statements use $t_{n,p}$, $t_{n,\mathcal C}$, $b^{\mathcal C}_j$, "a data set with a defined posterior", the loss set to 1 in expectations, $C_E$-type constants computed at $s_{\mathcal C}$, and the explicit $C_*(k,A)$. The lock's §0 defines none of them, and §0 is outside this change. So the bullets of the signed §1.1 that define them are copied, verbatim, at the head of Thm S and of Cor M1. In Thm S they replace the old line "Let $c_0(s,A):=\dots$, with $C_*$ the T03 proof constant". Without them the old inline definition of $b^{\mathcal C}_j$ would be lost from the lock, since the signed item (ii) no longer carries it.
2. **A8.** It is in §1 of the lock, not inside Thm M. The ruling lists it ("so the text equals ledger row L-08"), and the signed Theorem 3 quotes that row, so it is in. Revert span A8 alone if it is not wanted.
3. **Thm S, notes.** The order was to keep every lock label. So the lock's notes (1)–(7) stay as a list, and the signed notes of Theorem 2 are not copied in their own numbering (their note 5 is another note). Only (5) and (7) change. The signed notes 4, 5 and 8 of Theorem 2 (the $\sqrt2$ remark, the free consequence for Theorem 5, the remark on Corollary 1) are not in the lock.
4. **Thm S, old note (5).** Its extra sentences are dropped with the alignment (list in TS-4 below). Nothing they said is lost: $n_{C_q+1}$ is in the conventions, $n_\beta$ is defined in A7′(b), and the starting indices are in the signed paragraph. The symbols $n^{(a)}_\varepsilon$, $n^{(b)}_\varepsilon$ are no longer in the lock.
5. **Thm M, (math).** The signed sentence '("Assume A8(a)" means: …)' is added; the ruling's list does not name it, but it is part of the signed §1.2.
6. **Tag "(v1.1, G-b)"** at the end of the plain English of Thm M: kept, as a lock label.
7. **Cor S1** is not edited. Its sentence "the conclusions of Thm S(b) hold" now covers the expectation bound and the rate, which is what the signed Corollary 1 says (its note 8).
8. **Not copied from the signed Theorem 3 + Corollary 2:** the setting bullets that §0 already has; commentary notes 10 and 11; the source parenthesis of §1.3(i).

## 3. Script check: each new span against its signed source

Rule: read the spans back from the written lock file; apply the lock-notation substitutions of §4 to the signed passage; collapse every run of white space to one space in both; compare exactly.

| Span | Signed source (or the v1.2 text that must not move) | Result | Differences other than the §4 substitutions |
|---|---|---|---|
| A8 | signed Theorem 3, §1.2, the quoted row L-08; and the ledger cell L-08 | **EQUAL** | the whole A8 sentence of the lock now equals both; no substitution |
| TS-1 | [T2] §1.1, the last three bullets (rates; other data sets; constants) | **EQUAL** | no substitution |
| TS-2 | [T2] §1.2, from "Assume A1–A6" to the end of (b) | **EQUAL** | no substitution |
| TS-3 | [T2] §1.2, "Plain English" | **EQUAL** | no substitution; the label `*Plain English.*` is the lock's `**(plain English)**` |
| TS-4 | [T2] §1.2, "Meaning of $O_P$" | **EQUAL** | the body is equal; in the heading the self-reference "([LS] note (5))" is replaced by the lock label "(5)" |
| TS-5 | [T2] §1.4, notes 6 and 7 | **EQUAL** | the two signed notes, in this order, under the lock label (7) |
| TS-0 | lock v1.2: heading and notes (1)–(4), (6) of Thm S | **EQUAL** | kept word for word; every note label (1)–(7) is present |
| TM-1 | [T3] §1.2, title | **EQUAL** | signed title "Theorem 3 (misspecification: …)" in the lock's heading form, with the lock's "(SL Thm 4, Cor 2)" |
| TM-2 | [T3] §1.2, from "Assume A8(a)" to the end of the section | **EQUAL** | label `**Theorem 3.**` → `**(math)**` |
| TM-2b | lock v1.2: (i)–(iii) and the paragraph on $f_0$ | **EQUAL** | kept word for word |
| TM-3 | [T3] §1.4, "Theorem 3." | **EQUAL** | the lock's provenance tag "(v1.1, G-b)" is kept before the last full stop |
| TM-4 | [T3] §1.5, notes 1–5 | **EQUAL** | "k." → "(k)"; list indentation removed |
| CM-1 | [T3] §1.1, the last five bullets (rates; other data sets; constants of Theorem 2; thresholds; candidate form) | **EQUAL** | none |
| CM-2 | [T3] §1.3, first paragraph | **EQUAL** | none |
| CM-i | lock v1.2: Cor M1 item (i), and item (i) of its plain English | **EQUAL** | character-identical to v1.2 |
| CM-i2 | [T3] §1.3(i) from "Then" to "only the constants." (= THM1.md Part A §1.3) | **EQUAL** | "Then the" → "The"; Theorem 1 → Thm D; \tag{2} dropped (as in v1.2) |
| CM-i3 | THM1.md Part A §1.3 against [T3] §1.3(i) | **EQUAL** | the two signed texts agree word for word |
| CM-i4 | [T3] §1.4, item (i) | **EQUAL** | Theorem 1 → Thm D |
| CM-3 | [T3] §1.3(ii) with "Meaning of $O_P$" | **EQUAL** | label `**(ii) Selection.**` as a list item; "(as in Theorem 2)" → "(as in Thm S, note (5))" |
| CM-4 | [T3] §1.4, "Corollary 2." | **EQUAL** | none |
| CM-5 | [T3] §1.5, notes 6–9 and 12 | **EQUAL** | "k." → "(k)"; the heading "Commentary (not part of the signed statement)." is kept before (12); notes 10 and 11 are not copied |

## 4. Lock-notation substitutions applied to the signed text of Theorem 3 + Corollary 2

The signed Theorem 2 text needed none (TS-1 … TS-5).

| Signed text (pattern) | In the lock | Why | Spans where it occurs (count) |
|---|---|---|---|
| `\[LS\]` | lock v1.2 | inside the lock, "[LS]" would point to itself; the signed text means the lock as it stood, v1.2 | TM-4 (3), CM-4 (2), CM-5 (5) |
| `record V-1` | record V-1 of `Theory_work/Dept/t3/phase1/round1/CITE_VERIFY.md` | verifier record named by its file | TM-4 (1) |
| `(?<![Tt]heir )Corollary 2(?![G\w])` | Cor M1 | lock label (not applied to Song and Liang's "their Corollary 2", nor to "Corollary 2G") | TM-4 (1), CM-1 (3), CM-5 (3) |
| `Theorem 3` | Thm M | lock label | TM-4 (1), CM-1 (1), CM-5 (1) |
| `Theorem 2` | Thm S | lock label | CM-1 (1), CM-3 (2), CM-4 (1), CM-5 (2) |
| `\[T1\]` | `Theory_work/Dept/t1/THM1.md` | file key of the signed file written as a path, as the lock does ([T1] §1.1, §1.2 are Part A §1.1, §1.2 of THM1.md) | CM-1 (2) |
| `\[T2\]` | `Theory_work/Dept/t2/THM2.md` | file key written as a path | CM-1 (2) |
| `\[PM\]` | `Theory_work/Dept/wave2/M/PROOF.md` | file key written as a path | CM-1 (1), CM-5 (1) |
| `display \(2\)` | the display of (i) | the lock numbers no display | CM-1 (1) |
| `Theorem 1` | Thm D | lock label | CM-4 (1), CM-5 (1) |
| `note 4 of Theorem 2` | note 4 of the signed Theorem 2 (`Theory_work/Dept/t2/THM2.md` §1.4) | "note 4 of Theorem 2" is note 4 of the signed file; the lock's Thm S keeps its own note labels, where (4) is another note | CM-5 (1) |
| `\[C3\]` | `Theory_work/Dept/cor3/COR3.md` | file key written as a path | CM-5 (1) |

Other differences, all listed in §3: the lock's labels (`**(math)**`, `**(plain English)**`, list items, note labels "(k)"); no equation numbers; "(as in Theorem 2)" → "(as in Thm S, note (5))"; the tag "(v1.1, G-b)".

## 5. Nothing else changed

| Hunk | v1.2 lines | v1.3 lines | Inside |
|---|---|---|---|
| replace | 1–1 | 1–1 | header |
| replace | 3–3 | 3–5 | header |
| insert | after 34 | 37–42 | header |
| replace | 174–175 | 182–183 | A8 |
| replace | 271–272 | 279–287 | Thm S |
| replace | 274–274 | 289–290 | Thm S |
| replace | 276–280 | 292–302 | Thm S |
| replace | 282–286 | 304–308 | Thm S |
| replace | 296–309 | 318–323 | Thm S |
| replace | 312–314 | 326–329 | Thm S |
| replace | 338–338 | 353–353 | Thm M |
| replace | 352–355 | 367–375 | Thm M |
| replace | 358–363 | 378–397 | Thm M |
| replace | 367–372 | 401–418 | Cor M1 |
| replace | 383–391 | 429–447 | Cor M1 |
| replace | 393–395 | 449–458 | Cor M1 |
| replace | 400–420 | 463–503 | Cor M1 |

Cor S1 and Thm D are character-identical in v1.2 and v1.3 (asserted by the script). The version history up to v1.2 is intact.

## 6. Old → new text of every changed span

### S0. title (line 1)

**Old (v1.2):**

> …; **v1.2, 2026-12-06**)

**New (v1.3):**

> …; **v1.2, 2026-12-06**; **v1.3, 2026-12-07**)

### S1. status line

**Old (v1.2):**

> **Status: LOCK v1.2 (2026-12-06): Thm D and Cor M1(i) gain the model-size clause, aligned with the signed Theorem 1 / Corollary 2(i) (`Theory_work/Dept/t1/THM1.md`, main `330e884d`); lock change approved by HQ under owner delegation. No other change.**

**New (v1.3):**

> **Status: LOCK v1.3 (2026-12-07): Thm M and Cor M1 aligned with the signed Theorem 3 + Corollary 2 (`Theory_work/Dept/t3/THM3.md`); Thm S aligned with the signed Theorem 2 (`Theory_work/Dept/t2/THM2.md`); lock change approved by HQ under owner delegation. No other change.**
>
> *Record of the v1.2 lock.* LOCK v1.2 (2026-12-06): Thm D and Cor M1(i) gain the model-size clause, aligned with the signed Theorem 1 / Corollary 2(i) (`Theory_work/Dept/t1/THM1.md`, main `330e884d`); lock change approved by HQ under owner delegation. No other change.

### S2. change history (new bullet after the v1.2 bullet)

**Old (v1.2):**

> (no v1.3 bullet)

**New (v1.3):**

> - **v1.3 (2026-12-07):** Thm M and Cor M1 aligned with the signed Theorem 3 + Corollary 2 (THM3.md); Thm S aligned with the signed Theorem 2 (THM2.md); lock change approved by HQ under owner delegation. No other change.
>   Edits in this file: A8 (the parenthesis in (b), so that the text is ledger row L-08, as the signed Theorem 3 quotes
>   it); Thm S (conventions, (math), (plain English), notes (5) and (7)); Thm M (heading, the sentence on "Assume
>   A8(a)", (plain English), notes); Cor M1 (conventions, the hypotheses, item (ii), (plain English) other than item
>   (i), notes). Cor M1 item (i) and its plain English are those of v1.2, unchanged. Old and new texts, with the check
>   against the signed texts and the list of pointers into this file: `Theory_work/Dept/t3/LS_V13_DIFF.md`.

### A8. §1, A8, clause (b)

**Old (v1.2):**

> **(b)** (used only for exact
> support) $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for every $j\in\mathcal C$. Results concern $n\ge2|\mathcal C|$.

**New (v1.3):**

> **(b)**
> $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for every $j\in\mathcal C$. Results concern $n\ge2|\mathcal C|$.

### TS-1. Thm S, the paragraph before (math): constants → conventions

**Old (v1.2):**

> Let $c_0(s,A):=\max_{1\le s_0\le s}\max\{4C_*,\,32[s_0(A+1)+2]\}$, with $C_*$ the T03 proof constant, and
> $C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$.

**New (v1.3):**

> *Conventions (v1.3; from §1.1 of the signed Theorem 2: the items that §0 does not state. The tag [Δ1] in the display is that file's mark for the explicit $C_*$; it is kept because the text is copied word for word).*
> - $r_n:=\sqrt{\log n/n}$; $t_{n,p}:=\sqrt{\log(p\sqrt n)/n}$. $P^*$, $E^*$: probability and expectation under the truth.
> - **Other data sets** (constant response, or fewer than two non-constant predictors) count as failures in every
>   probability, and the loss $1-\Pi(\cdot\mid D_n)$ is set to 1 on them in every expectation. A data set **has a
>   defined posterior** if its response is non-constant and it has at least two non-constant predictors.
> - **Constants.** $j_0(k):=\lceil(2A+1)k\rceil+1$,
>   $$\textbf{[Δ1]}\quad C_*(k,A):=2k+3\big[A\,j_0(k)+k+\log(j_0(k)+1)+1\big],\qquad c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),\ 32[k(A+1)+2]\},$$
>   $$C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)},\qquad C_q:=2(s(A+2)+4)/\log2 .$$
>   $n_{C_q+1}$ is the index from which A4 and A5 hold on sets of at most $(C_q+1)\log n$ predictors.

### TS-2. Thm S, (math)

**Old (v1.2):**

> **(math)** Assume A1–A6 with $1\le s_0\le s$, and A7′(a). Fix a constant $C_\beta>C_{\rm sel}$.
> - **(a) Inclusion of strong predictors, with no lower bound on the other effects.** Let
>   $J_n:=\{j\in S_0:\ \varphi\,b_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$, a deterministic set. Then
>   $\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n)$. Hence $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$ (vacuous if $J_n=\emptyset$).
> - **(b) Exact selection.** If also A7′(b) holds with this $C_\beta$ (from its index $n_\beta$ on), so that $J_n=S_0$ for $n\ge n_\beta$, then
>   $$1-\Pi(S_0\mid D_n)=O_P(r_n),\qquad \max_{1\le j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n),$$
>   and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$.

**New (v1.3):**

> **(math)** Assume A1–A6 with $1\le s_0\le s$, and A7′(a). Fix a constant $C_\beta>C_{\rm sel}(s,A)$.
>
> - **(a) Inclusion of strong predictors, with no lower bound on the other effects.** Let
>   $J_n:=\{j\in S_0:\ \varphi\,b_j\ge C_\beta\,t_{n,p}\}$, a deterministic set. Then
>   $$\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n),\qquad\text{hence}\qquad\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n).$$
>   If $J_n=\emptyset$, then $\Pi(S\supseteq J_n\mid D_n)=1$ on every data set with a defined posterior.
> - **(b) Exact selection.** Suppose also that A7′(b) holds with this $C_\beta$ from its index $n_\beta$ on (so $J_n=S_0$
>   for $n\ge n_\beta$). Then, along $n\ge n_\beta$,
>   $$1-\Pi(S_0\mid D_n)=O_P(r_n),$$
>   and on every data set with a defined posterior
>   $\max_{1\le j\le p}\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}\rvert\le1-\Pi(S_0\mid D_n)$. Moreover, there are $C_E$ and
>   $n_E$, depending only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such that for every
>   $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$
>   $$E^*\{1-\Pi(S_0\mid D_n)\}\le C_E\,r_n\qquad\text{and}\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_E\,r_n .$$

### TS-3. Thm S, (plain English)

**Old (v1.2):**

> **(plain English)** (a) Every true predictor whose standardised effect clears the threshold by the factor $C_\beta/\varphi$ is
> included with posterior probability close to one, however small the other effects are (A6 still applies). (b) If every true effect clears it,
> the posterior concentrates on the exact true model at the rate $\sqrt{\log n/n}$. Every inclusion probability is then
> near 1 for true predictors and near 0 for the others, and, with probability tending to one, the highest-probability
> model and the median-probability model both equal the true model.

**New (v1.3):**

> **(plain English)** (a) Every true predictor whose standardised effect is above the threshold is included with posterior
> probability close to one, however small the other true effects are. (b) If every true effect is above the threshold,
> the posterior probability of the exact true model is $1-O(\sqrt{\log n/n})$, in probability and on average; every
> inclusion probability is within that distance of 0 or 1; and the highest-probability model and the median-probability
> model both equal the true model except on data sets of total probability $O(\sqrt{\log n/n})$.

### TS-4. Thm S, note (5)

**Old (v1.2):**

> (5) Meaning of $O_P$, with every starting index displayed. Let $n_{C_q+1}$ be the A4–A5 threshold at $c=C_q+1$. Let
> $n_\beta$ be the least integer such that A7′(b) holds with this $C_\beta$ at every $n\ge n_\beta$ ($n_\beta=1$ if it
> holds for all $n$); like $n_c$, it is a property of the sequence of laws. For every $\varepsilon>0$ there are
> $K_\varepsilon$ and $n'_\varepsilon$, depending only on $\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$
> ($n'_\varepsilon$ through $C_\beta$ also via $n\ge c/(c-c_0)$, [T03R] (C10)), such that:
> part (a): $P^*\{1-\Pi(S\supseteq J_n\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for every
> $n\ge n^{(a)}_\varepsilon:=\max\{n_{C_q+1},\,n'_\varepsilon\}$ ($n_\beta$ does not enter: $J_n$ is defined row by row
> and may be empty);
> part (b): $P^*\{1-\Pi(S_0\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for every
> $n\ge n^{(b)}_\varepsilon:=\max\{n_{C_q+1},\,n_\beta,\,n'_\varepsilon\}$.
> At a row $n<n_\beta$ with a true effect below the threshold, (b) claims nothing, and (a) still applies to
> $J_n\subsetneq S_0$. The limit $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$ is along $n\ge n_\beta$.
> A per-$n$ form (uniform over all laws satisfying the window condition at that $n$) is stated in the supplement only if
> Lead-S proves the optional route S-4alt (`MASTER_PROOF_PLAN.md`).

**New (v1.3):**

> (5) *Meaning of $O_P$, with every starting index shown.* For every $\varepsilon>0$ there are
> $K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such
> that the probability of a failure (an excluded data set, or a loss above $K_\varepsilon r_n$) is at most $\varepsilon$:
> in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$.

*Sentences of the old note (5) that are not in the signed paragraph, and where their content is now:* the definition of $n_{C_q+1}$ (conventions of Thm S); the definition of $n_\beta$ as a least integer (A7′(b), unchanged); the names $n^{(a)}_\varepsilon$, $n^{(b)}_\varepsilon$ and the remark on $n\ge c/(c-c_0)$ (proof details; the indices themselves are in the signed paragraph); "At a row $n<n_\beta$ … (b) claims nothing" (the signed (b) is stated along $n\ge n_\beta$); "The limit $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$" (replaced by the rate in (b)); the sentence on the optional route S-4alt (a plan of Wave 2; the signed note 6, now in (7), says that no bound uniform over laws at a single $n$ is claimed).

### TS-5. Thm S, note (7)

**Old (v1.2):**

> (7) Target for DEFINITIVE, not for Criterion 2: the
> expectation form $E^*\{1-\Pi(S_0\mid D_n)\}=O(r_n)$ in (b), via `W3-POST2/lemmas/C_expectation.md` case (i) and the
> per-$n$ bound $E\delta_n\le Cr_n+P(\mathcal A_n^c)$. It needs its own line check (Fable memo 4.3). It is not claimed for (a).

**New (v1.3):**

> (7) Not claimed: a bound uniform over all laws at a single $n$; an expectation bound in (a); the null model. In (b) one may take $K_\varepsilon=C_E/\varepsilon$ and $n'_\varepsilon$ the least $n\ge n_E$ with $C_Er_n<\varepsilon$.
> Then $K_\varepsilon r_n<1$, so every excluded data set (loss 1) lies in the upper tail, and Markov's inequality gives
> the bound. $C_E$ is an existence constant.

*Why:* the old note (7) said that the expectation form was a target that still needed its own line check. It is now part of the signed statement (b).

### TM-1. Thm M, heading

**Old (v1.2):**

> ### Thm M — Misspecification: fixed candidates, any response law (SL Thm 4, Cor 2)

**New (v1.3):**

> ### Thm M — Misspecification: fixed candidates, any response law with a finite second moment (SL Thm 4, Cor 2)

### TM-2. Thm M, (math): one paragraph added at the end; the rest is unchanged

**Old (v1.2):**

> **(math)** Assume A8(a). Then, $P^*$-almost surely (one null set for all $\epsilon$):
> - **(i) Density.** $\Pi\{d_H(f,f_0)>\epsilon\mid D_n^{\mathcal C}\}\to0$ for every fixed $\epsilon>0$.
> - **(ii) Inclusion.** $\Pi(S\supseteq S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$.
> - **(iii) Exact support.** If in addition A8(b) holds, i.e. $E(x_j^2\varepsilon_{\mathcal C}^2)<\infty$ for every $j\in\mathcal C$, then
>   $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$, and $\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C}$ for all large $n$.
>
> Here $f_0(x_{\mathcal C},y)=P_{x_{\mathcal C}}(dx_{\mathcal C})\,\phi(y;\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$
> is **defined** as the Gaussian linear law that maximises the expected Gaussian log score
> $E\log\phi(y;\alpha+x_{\mathcal C}^\top\beta,\sigma^2)$, uniquely by A8(a), and $d_H(f,f_0)$ compares two Gaussian
> conditional laws of $y$ averaged over the same $P_{x_{\mathcal C}}$, whatever the law of $y$,
> and $\Pi(\cdot\mid D_n^{\mathcal C})$ is the posterior computed from $(y,X_{\mathcal C})$ with $p$ replaced by $|\mathcal C|$.
> All statements hold along one i.i.d. sequence from the fixed law. $S_0^{\mathcal C}=\emptyset$ is covered.

**New (v1.3):**

> **(math)** Assume A8(a). Then, $P^*$-almost surely (one null set for all $\epsilon$):
> - **(i) Density.** $\Pi\{d_H(f,f_0)>\epsilon\mid D_n^{\mathcal C}\}\to0$ for every fixed $\epsilon>0$.
> - **(ii) Inclusion.** $\Pi(S\supseteq S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$.
> - **(iii) Exact support.** If in addition A8(b) holds, i.e. $E(x_j^2\varepsilon_{\mathcal C}^2)<\infty$ for every $j\in\mathcal C$, then
>   $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$, and $\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C}$ for all large $n$.
>
> Here $f_0(x_{\mathcal C},y)=P_{x_{\mathcal C}}(dx_{\mathcal C})\,\phi(y;\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$
> is **defined** as the Gaussian linear law that maximises the expected Gaussian log score
> $E\log\phi(y;\alpha+x_{\mathcal C}^\top\beta,\sigma^2)$, uniquely by A8(a), and $d_H(f,f_0)$ compares two Gaussian
> conditional laws of $y$ averaged over the same $P_{x_{\mathcal C}}$, whatever the law of $y$,
> and $\Pi(\cdot\mid D_n^{\mathcal C})$ is the posterior computed from $(y,X_{\mathcal C})$ with $p$ replaced by $|\mathcal C|$.
> All statements hold along one i.i.d. sequence from the fixed law. $S_0^{\mathcal C}=\emptyset$ is covered.
>
> ("Assume A8(a)" means: the sampling clause of A8, i.e. one i.i.d. sequence from one fixed law and a fixed finite
> candidate set with $2\le|\mathcal C|$, together with its clause (a). Under (a) and (b) one event of probability one
> serves the three conclusions and all $\epsilon$.)

### TM-3. Thm M, (plain English)

**Old (v1.2):**

> **(plain English)** Whatever the true law of the response, with a fixed set of candidates the posterior settles on the
> best Gaussian linear approximation built from them. Almost surely, the posterior probability of keeping every candidate
> that this approximation uses tends to one.
> If the scores have finite variance, it selects exactly those candidates.
> The limit is the best Gaussian linear approximation. It may differ from the true conditional law of the response:
> the theorem claims neither recovery of that law nor calibrated uncertainty (v1.1, G-b).

**New (v1.3):**

> **(plain English)** Take a fixed set of candidates and independent observations from one fixed joint law of the candidates and the response. The law is arbitrary, provided it has finite second moments, the candidates are not exactly collinear, and the response is not an exact linear function of them. The
> response may be discrete, heteroscedastic or nonlinear in the candidates. Then the posterior settles on the best
> Gaussian linear approximation built from the candidates. Almost surely, the posterior probability of keeping every
> candidate that this approximation uses tends to one. If, in addition, the scores (each candidate times the part of
> the response that the approximation leaves unexplained) have finite variance, it selects exactly those candidates.
> The limit is the best Gaussian linear approximation. It may differ from the true conditional law of the response:
> the theorem claims neither recovery of that law nor calibrated uncertainty (v1.1, G-b).

### TM-4. Thm M, notes

**Old (v1.2):**

> **Notes.** (1) SL Thm 4 assumes a Gaussian linear full model; A8 drops it. SL Cor 2 is inclusion in probability;
> (ii) is almost sure; (iii) adds exclusion, which SL do not prove. (2) The moment condition in (iii) is used only for
> exclusion, through the LIL. (3) $f_0$ is called the KL projection (SL (17); $\beta^{\mathcal C}$ is their (19)) only when some Gaussian working law
> has finite KL divergence from the truth (draft l.276–280). Example where it has none: $x_{\mathcal C}$ two independent
> $N(0,1)$ and $y\sim$ Bernoulli$(1/2)$ independent of them. Every Gaussian law has infinite KL divergence from the
> truth, yet the log-score maximiser $N(1/2,1/4)$ is unique (adviser memo, item 1).

**New (v1.3):**

> **Notes.**
> (1) **Relation to Song and Liang** (2015, §2.3, p. 957; lock v1.2 note (1); record V-1 of `Theory_work/Dept/t3/phase1/round1/CITE_VERIFY.md`). Their Theorem 4 assumes a Gaussian linear full model; A8 does not. Their Corollary 2 is inclusion in probability: the posterior probability of the models that contain the projected support tends to one in probability. Part (ii) is almost sure. Part (iii) adds exclusion, which they do not prove: a sentence after their Corollary 2 says "if and only if", but no exclusion statement is displayed or proved there.
> (2) **The moment condition (b)** (replaces lock v1.2 note (2)). In this theorem A8(b) is used in (iii) only, for the
> exclusion of the models that strictly contain $S_0^{\mathcal C}$, through the law of the iterated logarithm. Parts
> (i) and (ii) need second moments only. Elsewhere A8(b) has a second use: Corollary 3 (I-b) needs it for the
> $\sqrt n$ rate of the coefficients; this is why the row no longer says "used only for exact support".
> (3) **When (b) holds** (from the Test of L-08(b); the first and last items are derived here). Under A8(a) it holds:
> when the residual $\varepsilon_{\mathcal C}$ is independent of the candidates, whatever its law (then
> $E(x_j^2\varepsilon^2_{\mathcal C})=Ex_j^2\,\sigma^2_{\mathcal C}$); when the centred candidates are bounded; when
> $E\|x_{\mathcal C}\|^4<\infty$ and $Ey^4<\infty$ (so for Gaussian candidates with any response that has a fourth
> moment, and for a bounded or binary response with candidates that have fourth moments). A8(b) is used as a sufficient condition for (iii); its necessity is not claimed.
> (4) **$f_0$ and the Kullback–Leibler projection** (lock v1.2 note (3), unchanged). $f_0$ is called the KL projection (Song and
> Liang (17); $\beta^{\mathcal C}$ is their (19)) only when some Gaussian working law has finite KL divergence from the
> truth. Example where none has: $x_{\mathcal C}$ two independent $N(0,1)$ variables and $y\sim$ Bernoulli$(1/2)$
> independent of them. Every Gaussian law has infinite KL divergence from the truth, yet the log-score maximiser
> $N(1/2,1/4)$ is unique.
> (5) **Not claimed in Thm M:** a rate (Corollary 3 (I-b) gives one for the coefficients); recovery of the true
> conditional law; calibrated uncertainty; a law that changes with $n$ or a growing candidate set (Cor M1 under
> A9′; Corollary 2G for other residual laws); a candidate set chosen from the same data; laws without second moments;
> exactly collinear candidates (the predictor is then still unique, its coefficients and support are not).

### CM-1. Cor M1, new paragraph before (math): conventions

**Old (v1.2):**

> (none)

**New (v1.3):**

> *Conventions (v1.3; from §1.1 of the signed Theorem 3 + Corollary 2: the items that §0 and §1 do not state).*
> - **Rates.** $r_n:=\sqrt{\log n/n}$; $\epsilon_n:=\sqrt{M\log n/n}$ for a level $M\ge1$;
>   $t_{n,\mathcal C}:=\sqrt{\log(|\mathcal C|\sqrt n)/n}$.
> - **Other data sets.** A data set **has a defined posterior** if its response is non-constant and at least two
>   candidates are non-constant in the sample. The others count as failures in every probability: in the display of (i) the posterior probability inside the bracket is read as 1 on them (`Theory_work/Dept/t1/THM1.md` §1.1), and in Cor M1(ii) the loss $1-\Pi(\cdot\mid D_n^{\mathcal C})$ is set to 1 on them, in every probability and in every expectation (`Theory_work/Dept/t2/THM2.md` §1.1). In Thm M
>   this convention plays no part in the limits: under A8(a), almost surely, for all large $n$ the data set has a defined
>   posterior, no candidate is dropped and every subset of $\mathcal C$ is a model (`Theory_work/Dept/wave2/M/PROOF.md` Lemma F2(a)).
> - **Constants of Thm S** (`Theory_work/Dept/t2/THM2.md` §1.1). $j_0(k):=\lceil(2A+1)k\rceil+1$,
>   $C_*(k,A):=2k+3[A\,j_0(k)+k+\log(j_0(k)+1)+1]$, $c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}$,
>   $C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$, $C_q:=2(s(A+2)+4)/\log2$. In Cor M1 each of them is computed at $s=s_{\mathcal C}$. $C_q$ is used in (i) and (ii), the others in (ii).
> - **Thresholds.** A4 and A5 are assumed in the form "for every fixed $c>0$ there is $n_c$"; $n_c$ is a property of the sequence of laws, not of the constants. In Cor M1(i), $n_0(M)$ depends only on $M$, on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, and on the index $n_{C_qM+1}$ from which the candidate A4 and A5 hold on sets of at most $(C_qM+1)\log n$ candidates (`Theory_work/Dept/t1/THM1.md` §1.1, §1.2).
> - **Candidate form of an assumption.** "A4–A7′ for the candidate problem" means the assumption with
>   $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C},|\mathcal C|,S_0^{\mathcal C})$ in place of
>   $(x,\beta^*,\sigma_*^2,p,S_0)$. Projected effect: $b^{\mathcal C}_j:=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$
>   (units of $\sigma_{\mathcal C}$, not $\sigma_*$). In A4, $\zeta$ is the vector of the standardised candidates, $\zeta_j:=(x_j-Ex_j)/\operatorname{sd}(x_j)$ for $j\in\mathcal C$, and $w\in\mathbb R^{|\mathcal C|}$.

### CM-2. Cor M1, (math), the hypotheses

**Old (v1.2):**

> **(math)** Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$ for a fixed
> $A\ge1$. Assume A9′ and A10, and assume A4–A6 for the candidate problem (A4 and A5 are inherited from the full-design A4,
> A5 when those hold, and A6 from the full-model A1 and A6, with the same $\bar\kappa$, since then
> $\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\operatorname{Var}(x^\top\beta^*)$ and $\sigma^2_{\mathcal C}\ge\sigma_*^2$; A7′ is not, since
> its floor is anchored at $S_0^{\mathcal C}$ and its effects are those of $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, in units of
> $\sigma_{\mathcal C}$; v1.1), i.e. with
> $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$.

**New (v1.3):**

> **(math)** Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$ for a fixed $A\ge1$.
> Assume A9′ and A10, and A4–A6 for the candidate problem, i.e. with
> $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$.

### CM-3. Cor M1, item (ii), with the paragraph "Meaning of $O_P$"

**Old (v1.2):**

> - **(ii)** Suppose also $1\le|S_0^{\mathcal C}|$ (so $s_{\mathcal C}\ge1$), and write
>   $b^{\mathcal C}_j=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$ (units of $\sigma_{\mathcal C}$, not $\sigma_*$).
>   Fix $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. **(a)** If A7′(a) holds for the candidate problem, the conclusion of
>   Thm S(a) holds with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$ in place of $S_0$, $b_j$. **(b)** If, in addition, A7′(b) holds for
>   the candidate problem with this $C_\beta$, the conclusion of Thm S(b) holds with $S_0^{\mathcal C}$ in place of $S_0$.
>   (Some lower bound on $C_\beta$ is needed: with $|\mathcal C|=2$ independent standard normal candidates and one signal
>   of size $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the true model's posterior tends to 0 in probability; Plan
>   Council R1, SOL-3; wording of v1.0.3, G2.)
>   Thresholds are as in Thm S note 5, with the candidate-problem $n_c$ and, for (b), the candidate-problem $n_\beta$.

**New (v1.3):**

> - **(ii) Selection.** Suppose also $1\le|S_0^{\mathcal C}|$ (so $s_{\mathcal C}\ge1$), and fix
>   $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. **(a)** If A7′(a) holds for the candidate problem, the conclusion of
>   Thm S(a) holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$, $|\mathcal C|$ in place of
>   $S_0$, $b_j$, $p$. **(b)** If, in addition, A7′(b) holds for the candidate problem with this $C_\beta$, the conclusions
>   of Thm S(b) hold with $S_0^{\mathcal C}$ in place of $S_0$. In full, with $\varphi$ the floor of the candidate
>   A7′(a):
>   - **(a) Inclusion of strong candidates, with no lower bound on the other projected effects.** Let
>     $J^{\mathcal C}_n:=\{j\in S_0^{\mathcal C}:\ \varphi\,b^{\mathcal C}_j\ge C_\beta\,t_{n,\mathcal C}\}$, a deterministic set. Then
>     $$\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1-O_P(r_n),\qquad\text{hence}\qquad\max_{j\in J^{\mathcal C}_n}(1-\mathrm{PIP}_j)=O_P(r_n).$$
>     If $J^{\mathcal C}_n=\emptyset$, then $\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1$ on every data set with a
>     defined posterior, and the statement on the inclusion probabilities is vacuous.
>   - **(b) Exact selection of the target support.** Let $n_\beta$ be the index from which the candidate A7′(b) holds
>     with this $C_\beta$. Then, along $n\ge n_\beta$,
>     $$1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n),$$
>     and on every data set with a defined posterior
>     $\max_{j\in\mathcal C}\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0^{\mathcal C}\}\rvert\le1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})$.
>     Moreover, there are $C_E$ and $n_E$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such
>     that for every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$
>     $$E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_E\,r_n\qquad\text{and}\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_E\,r_n .$$
>
>   *Meaning of $O_P$, with every starting index shown* (as in Thm S, note (5)). For every $\varepsilon>0$ there are
>   $K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$,
>   such that the probability of a failure (a data set without a defined posterior, or a loss above $K_\varepsilon r_n$) is
>   at most $\varepsilon$: in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every
>   $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$. Here $n_{C_q+1}$ is the index from which the candidate A4 and A5 hold on
>   sets of at most $(C_q+1)\log n$ candidates, with $C_q$ computed at $s_{\mathcal C}$.

### CM-4. Cor M1, (plain English) other than item (i)

**Old (v1.2):**

> **(plain English)** If the measured candidates leave normal noise of constant variance behind (A9′), the candidate problem is itself a Gaussian
> linear model, with coefficients $\beta^{\mathcal C}$ and noise variance $\sigma^2_{\mathcal C}$. So Thm D and Thm S
> apply to it, each under its own hypotheses, and nothing more is claimed.
> [item (i): unchanged]
> (ii)(a) Under the candidate small-set floor A7′(a), every candidate whose projected effect $b^{\mathcal C}_j$ clears the
> threshold is included with posterior probability close to one. Nothing is claimed about excluding the other candidates.
> (ii)(b) If, in addition, every nonzero projected effect clears the threshold (candidate A7′(b)), the posterior
> concentrates on the target support $S_0^{\mathcal C}$ exactly.
> *What the target is (a property of $S_0^{\mathcal C}$, not of the method).* When the full model A1 also holds,
> $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ (remark after A9′). So $S_0^{\mathcal C}$ can contain a candidate with
> no effect of its own that stands in for a left-out predictor ($\beta^*_j=0$, $\gamma_j\ne0$), and it can omit a true
> predictor whose effect is cancelled ($\beta^*_j\ne0$, $\beta^*_j+\gamma_j=0$). The method is shown to keep a stand-in
> only when its projected effect is strong, under (ii)(a), and to drop a cancelled predictor only when exact selection
> holds, under (ii)(b). Without the selection hypotheses of (ii), we make no claim that the posterior recovers these
> features of the target support.

**New (v1.3):**

> **(plain English)** If the measured candidates leave normal noise of constant variance behind (A9′), the candidate problem
> is itself a Gaussian linear model, with coefficients $\beta^{\mathcal C}$ and noise variance $\sigma^2_{\mathcal C}$. So
> Thm D and Thm S apply to it, each under its own hypotheses, and nothing more is claimed.
> [item (i): unchanged]
> (ii)(a) Under the candidate small-set floor A7′(a), every candidate whose projected effect $b^{\mathcal C}_j$ is above
> the threshold is included with posterior probability close to one. Nothing is claimed about excluding the other
> candidates.
> (ii)(b) If, in addition, every nonzero projected effect is above the threshold (candidate A7′(b)), the posterior
> probability of the exact target support $S_0^{\mathcal C}$ is $1-O(\sqrt{\log n/n})$, in probability and on average, and
> the highest-probability model and the median-probability model both equal $S_0^{\mathcal C}$ except on data sets of
> total probability $O(\sqrt{\log n/n})$.
> *What the target is (a property of $S_0^{\mathcal C}$, not of the method; lock v1.2, unchanged).* When the full model A1 also
> holds, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ (lock v1.2, remark after A9′). So $S_0^{\mathcal C}$ can contain a candidate
> with no effect of its own that stands in for a left-out predictor ($\beta^*_j=0$, $\gamma_j\ne0$), and it can omit a
> true predictor whose effect is cancelled ($\beta^*_j\ne0$, $\beta^*_j+\gamma_j=0$). The method is shown to keep a
> stand-in only when its projected effect is strong, under (ii)(a), and to drop a cancelled predictor only when exact
> selection holds, under (ii)(b). Without the selection hypotheses of (ii), no claim is made that the posterior recovers
> these features of the target support.

### CM-5. Cor M1, notes

**Old (v1.2):**

> **Notes.** (1) Under A9′ the candidate data satisfy A1 with $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$,
> and $f_0$ is their true joint density. So Cor M1 is Thm D and Thm S applied to the candidate problem (one paragraph).
> (2) Optional sentence (supplement): the expectation form $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}=O(r_n)$
> follows from W3-POST2 Claim C case (i) (`W3-POST2/lemmas/C_expectation.md:8-16`). It is not part of Criterion 2. The rate needs the per-$n$ inequality $E\delta_n\le Cr_n+P(\mathcal A_n^c)$ with
> B3's exponentially small design-failure bound, preprocessing failures included under a bounded loss convention; mere
> $P(\mathcal A_n^c)=o(1)$ would lose the rate (adviser memo, item 8).
> (3) Grünwald and van Ommen are cited between Thm M and A9′ as **related work**: they show inconsistency empirically, for
> their models and priors. This is an analogy. It is not a result about this posterior or about many candidates, and it is
> not cited as the reason why the high-dimensional result needs A9′ (v1.1, G-b; the earlier text called it the sentence on
> "why the high-dimensional result needs A9′ and Thm M does not").

**New (v1.3):**

> **Notes.**
> (6) **One-paragraph proof** (lock v1.2 note (1)). Under A9′ the candidate data satisfy A1 with
> $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$, and $f_0$ is their true joint law. A10 is A2 with
> $s=s_{\mathcal C}$, and $2\le|\mathcal C|\le n^A$ is A3. So Cor M1 is Thm D and Thm S applied to the
> candidate problem.
> (7) **Hypotheses that follow from the full model** (the parenthetical of lock v1.2 Cor M1, moved here; `Theory_work/Dept/wave2/M/PROOF.md` Lemma R-M1(e)).
> The candidate A4 and A5 follow from the full-design A4 and A5 when those hold (same $L$, $c_\psi$, $n_c$). The
> candidate A6 follows from the full-model A1 and A6, with the same $\bar\kappa$, since then
> $\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\operatorname{Var}(x^\top\beta^*)$ and
> $\sigma^2_{\mathcal C}\ge\sigma_*^2$. The candidate A7′ does not follow: its floor is anchored at $S_0^{\mathcal C}$ and
> its effects are those of $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, in units of $\sigma_{\mathcal C}$. The candidate
> A10 does not follow from A2 either (ledger Note 4 on L-10).
> (8) **The constant.** $C_{\rm sel}(s_{\mathcal C},A)$ is the proof constant of Thm S; it is a sufficient constant,
> it is not sharp, and the inequality $C_\beta>C_{\rm sel}$ is strict. The scope note of the ledger on L-07 (Note 2)
> applies as it stands: no simulated or planned cell satisfies the beta-min with a constant above $C_{\rm sel}$.
> (That some lower bound on $C_\beta$ is needed is commentary: note 12.)
> (9) **Not claimed in Cor M1:** in (i), which candidates are selected, or anything about individual coefficients
> (that is Corollary 3 (II-a)); in (ii)(a), exclusion of the other candidates, and an expectation bound; the null
> target $S_0^{\mathcal C}=\emptyset$ in (ii) (it is covered in (i)); a bound uniform over all laws at a single $n$; a
> candidate set chosen from the same data (the data-split remark of lock v1.2 after A9′ stays a remark, not part of the
> corollary); a residual that is not normal or depends on the candidates (Thm M for a fixed law; Corollary 2G).
> Grünwald and van Ommen (2017) is related work, an analogy only (lock v1.2 note (3), unchanged).
> *Commentary (not part of the signed statement).*
> (12) **Some lower bound on $C_\beta$ is needed in (ii)(b)** (the $\sqrt2$ example; the parenthetical of lock v1.2
> Cor M1(ii), moved out of the statement). With $|\mathcal C|=2$ independent standard normal candidates, unit noise
> and one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $0<C_\beta<\sqrt2$, the posterior probability of the true model
> tends to 0 in probability. It is note 4 of the signed Theorem 2 (`Theory_work/Dept/t2/THM2.md` §1.4), a remark outside that theorem. A line-checked proof is in the signed Corollary 3: Proposition SH (`Theory_work/Dept/cor3/COR3.md` C.9) shows, for this example, $\Pi(1\in S\mid D_n)\to0$ in probability, by a direct computation from the closed form that uses neither Cor M1 nor Lemma D⁺. The true model is $\{1\}$, so its posterior probability tends to 0. Phase 2 cites Proposition SH. The note stays commentary.

*Old notes and where they went:* old (1) is the signed note 6, now (6); old (2), the optional expectation sentence, is gone because the bound is now in (ii)(b); old (3), on Grünwald and van Ommen, is the last sentence of the signed note 9, now (9). The two parentheticals of the old (math) block are now (7) and (12).

## 7. Downstream pointers into the lock whose target text or label moves

Found by a search of the signed files, the ledger and the Lean branch for references to the lock. "Holds" means that the pointer still lands on text that says what the citing file takes from it. None of these needs a mathematical change; where an edit is due it is text only.

| Citing file | What it points to | Status in v1.3 |
|---|---|---|
| `Dept/cor3/COR3.md` l.13, l.19, l.1152 (header and inputs) | "Cor M1(ii) of [LS]"; "Theorem 3 = Thm M and Corollary 2(ii)(b) = Cor M1(ii)(b), as locked at [LS] v1.2 (both unchanged from v1.1)" | **Text-only REVISIT** (the rule in its header fires): name the lock v1.3 and `Dept/t3/THM3.md`. Thm M(i)–(iii) is word for word the same; Cor M1(ii)(b) now also carries the expectation bound and the rate |
| `COR3.md` l.114, l.618 (Part A §1.3; C.7) | "[LS] Thm S note 5", for the reading of $O_P$ and the starting indices, with the candidate-problem thresholds | Holds: the label is kept, and the signed paragraph gives $K_\varepsilon$, $n'_\varepsilon$ and the indices $\max\{n_{C_q+1},n'_\varepsilon\}$, $\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$. The same paragraph is now also inside Cor M1(ii) |
| `COR3.md` l.159, l.819, l.1147 (note 3; C.9) | "the example of [LS] Cor M1(ii)" (the $\sqrt2$ example) | Holds in substance: the example is still under Cor M1, now as note (12) (commentary) instead of a parenthesis inside item (ii). C.9 may add "(note 12 of Corollary 2)", as the ruling says |
| `COR3.md` l.174 | "[LS] Thm M plain English says the same" (no calibrated uncertainty) | Holds: the sentence is in the new plain English, word for word |
| `COR3.md` l.62, l.491, l.511, l.1013–1014 | "[LS] §1 and Thm M"; "[LS] Thm M(i)", "Thm M(ii)" | Hold: (i)–(iii) and the paragraph on $f_0$ are unchanged |
| `COR3.md` l.616, l.1016 | "[LS] Cor M1(ii)(b)" | Holds: the $O_P$ statement it consumes is the same sentence with the same indices |
| `COR3.md` l.230 | "as in [LS] Cor M1" (hypotheses) | Holds: same hypotheses; the inherited-hypotheses parenthetical moved to note (7) |
| `Dept/t2/THM2.md` l.68 (signed §1.2) | "([LS] note (5))" on its paragraph "Meaning of $O_P$" | Holds: Thm S note (5) is now that paragraph itself |
| `THM2.md` l.102 (signed note 4) | "([LS] Cor M1(ii))" for the $\sqrt2$ example | Holds in substance: Cor M1 note (12), which is headed "in (ii)(b)". `THM2.md` is not edited (ruling) |
| `THM2.md` l.124; `LEDGER.md` L-07 (row text); `Dept/b1/COR2G.md` l.139; `Dept/t5/THM5.md` l.258; `COR3.md` l.241 | "§0, Thm S note 5" inside the text of A7′(b) | Holds: label kept; §0 is unchanged. The least-integer definition of $n_\beta$ is in A7′(b) itself |
| `Dept/b1/COR2G.md` l.100, l.1094 | "the constants $K_\varepsilon$, $n'_\varepsilon$ of Thm S note 5" | Holds: both constants are in the signed paragraph, with the same dependence |
| `COR2G.md` Remark 1 ("Under A9′ the conclusions of Part II are Cor M1") | Cor M1 as a whole | **Read at the lock v1.1**, as ledger Note 7 says; the ruling extends Note 7 at the signature (Corollary 2G does not claim the size clause, the expectation bound or the rate). `COR2G.md` is not edited |
| `COR2G.md` l.1060 | "[LS] §0, l.53–67" | §0 text unchanged; the line numbers were v1.1 numbers and have moved (v1.3: l.66 on) |
| `Dept/t1/THM1.md` l.81, l.114, l.116, l.140 | "[LS] Cor M1" (hypotheses); "[LS] Thm D note 1", "note 2", "note 3" | Hold: Thm D is untouched; Cor M1 has the same hypotheses |
| `THM1.md` l.866 | "[LS] l.149–150" (the sentence on A5 and Prop. NEC) | Text unchanged; line numbers moved (v1.3: l.162–163) |
| `Dept/t3/phase1/PROPOSAL_FINAL.md` = Part A of `THM3.md` | "[LS] note (1)", "note (2)", "note (3)", "the parenthetical of [LS] Cor M1", "[LS] Cor M1(ii)", "[LS], remark after A9′" | These read the lock at v1.2 (its header says so). In the lock itself they are written "lock v1.2 …" (§4). No edit of the signed file |
| `Dept/wave2/M/PROOF.md` (pinned) l.153, l.368, l.65 | "[LS] Thm M note 3" (KL projection); "[LS] Thm M note 2" (moment condition); "[LS] Thm S verbatim (incl. note 5 thresholds)" | Pinned file, read at the lock v1.1; not edited. In v1.3 the KL note is Thm M note (4); the moment note is still (2); the names $n^{(a)}_\varepsilon$, $n^{(b)}_\varepsilon$ of its §8.3 are no longer in note (5) |
| `Dept/wave2/S/PROOF.md` l.6 | "[LS] note (7)" (the expectation form as a target) | Read at v1.1. In v1.3 the expectation bound is in Thm S(b) and note (7) has other content |
| `LEDGER.md`, users cells | seed labels "Thm S(a)", "Thm S(b)", "Cor S1", "Thm M (any law)", "Cor M1 (many candidates)" | Labels of the lock are unchanged, so the cells hold. The ruling replaces them by the paper numbers at the signature (its item 3); that is the manager's write |
| `LEDGER.md`, L-08 | "Thm M REVISIT (wording only)" | Already cleared (main `bf5f9795`, Theorem 3 judge, phase 1 R1). The lock's A8 now also equals the row. |
| Lean (`lean/thm1`): `ThmD/Statement.lean` l.8, `Assumptions/Basic.lean` l.8, `CP1_v1.1.md`, `plan/NEON_CP1_v1.1_READ.md` | `LOCKED_STATEMENTS.md` l.110, l.116, l.241–243 at LOCK v1.1 (A6; Thm D) | Texts unchanged in v1.3 (A6, Thm D). They are v1.1 line numbers and moved already in v1.2; in v1.3 A6 is at l.123 and Thm D (math) at l.254. No Lean file cites Thm S, Thm M or Cor M1 |
| `Dept/t1/LS_V12_DIFF.md` §5 | v1.2 line numbers of the lock | A record of v1.2; not edited. All lines below A8 moved |

**New line numbers in v1.3:** A8 l.179; Thm S l.277 ((math) l.289; note (5) l.319); Cor S1 l.331; Thm M l.353; Cor M1 l.399 (item (i) l.420; item (ii) l.429; note (12) l.500).

## 8. How the check was run

A Python script (kept outside the repo) cut the signed passages out of the three signed files, applied the substitutions of §4, wrote the new spans into the lock, read the lock back and made the comparisons of §3. It asserted that every comparison is equal, that Cor M1 item (i), its plain-English item (i), Cor S1 and Thm D are character-identical to v1.2, that notes (1)–(4) and (6) of Thm S are kept, and that every hunk of the line diff lies in the header, the A8 paragraph or one of the three blocks.
