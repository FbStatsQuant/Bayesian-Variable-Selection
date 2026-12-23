# G5 reasons, R1 fixes T4–T6 (Fable-2)

Scope: the reason text of rows b, e and o in the G5 table of `PROOFS_FIXES_R2.md`, and one sentence for the "test"
paragraph. The rulings do not change (b REJECT, e AMEND, o AMEND), the edit counts do not change (0, 3, 1), and
there is no tex change. Line numbers are at 05290403.

## 1. Replacement cells (column "Reason")

Paste each block as one line in place of the present reason cell of that row. The other three cells of each row stay.

**Row b** (T6; 337 characters)

```
$\theta$ is the Section 1 / Table B1 letter (the draw $(S,\theta_S,v)$), but the statement and proof of B.32 never use $\theta_S$, so the scalar $\theta$ (05g l.604–630) has one meaning there. $\mathcal A_n$ and $\tau_n$ are local to that proof. The proposed $\mathsf p$ and $\mathsf g_n$ are already used (05b l.177–184, 05f l.179–185).
```

**Row e** (T4; 370 characters)

```
"$x:=X_j$" (l.73) redefines the generic row (Table B1). The kept $x_k$, $x_{\abs S}$ (l.465–497) and $x_j$ (l.867–869) are the Table B1 glyph, so test (2) catches them. They stay as a recorded exception: each is the threshold of a union bound in a fixed-design lemma (B.40, B.42), defined in the step that uses it, and neither proof has a row $x$ or a coordinate of one.
```

**Row o** (T5; 338 characters)

```
The converse of test (1): two spellings, $e$ and $\mathsf e=P^\perp_{\one}e$, in one display (l.587). The sentence states that they agree in the cross terms $e^\top\mu$, $e^\top(I-\mathsf M_S)\mu$. "$\mathsf e$ throughout" is also correct, since $P_T\mathsf e=P_Te$ pathwise, but it rewrites 13 lines (l.462–621); one sentence is cheaper.
```

## 2. One sentence for the "test" paragraph

Insert after "…so those rows are rejected as churn." It records the exception of row e and says why row d is not one.

```
Test (2) has one recorded exception, the thresholds $x_k$, $x_{\abs S}$, $x_j$ kept in row e; row d is not excepted, because the proof of B.10 is a random-design proof in which the column s.d.s exist (they enter $\beta(\vartheta)$ at 05h l.750, and the token $d_1$ has its table meaning in B.32, 05g l.597–609), and $d_1$ is used at nine places over 55 lines with the free $d_{\rm tr}$ at hand.
```

No other change to the paragraph is needed. Tests (1) and (3) keep their wording; row o is now classified in its own
cell.

## 3. Evidence for the new statements

| Statement | Checked at 05290403 |
|---|---|
| b: $\theta$ is the Section 1 / Table B1 letter | 01_model l.55 "We write $\theta$ for coefficients"; 05a l.45 "$(S,\theta_S,v)$" |
| b: B.32 never uses $\theta_S$ | In 05g l.555–631, `\theta` occurs only at l.604, 621, 625, 626, 630, always the scalar $\theta:=(1+\eta)^5C_\beta^2/2$ |
| b: $\mathcal A_n$, $\tau_n$ local | $\mathcal A_n$ declared l.606, used to l.623; $\tau_n$ declared l.613, used to l.620. Tables B1–B4 have no $\mathcal A$; they have $\tau^2$ only (05a l.91) |
| e: the kept thresholds are the table glyph | 05a l.26 "$x_j$ … coordinate $j$ of the row"; 05h l.465 "Let $x_k:=k(\log p+1)+t+1$"; l.867 "Take $x_j:=j\log(2p)+\log n$" |
| e: fixed-design lemmas | 05h l.416 "a fixed design" (B.40); l.837–838 "every fixed design" (B.42) |
| e: defined in the step that uses it | $x_k$: Step 2 of B.40 is l.465–504, with uses at l.469 and l.497 only. $x_j$: item (G3), l.867–869 only |
| e: no row $x$ in either proof | In 05h l.430–655 and l.846–1037 the letter $x$ is only a threshold or a bound variable (l.472–478, 564, 596, 864–872, 1021). The rows $x_i$ occur in 05h only at l.204–254, 658–696 and 754 |
| e/d: the s.d.s exist in the proof of B.10 | 05h l.750 "$u:=\beta(\vartheta)-\bstar$", with $\beta(\vartheta)_j=\vartheta_j/d_j$ (05b l.132); rows $x_i$ at l.754; raw design $\Xr$ at l.719–742. The glyph $d_j$ itself is not printed in l.705–786, as the Fable seat notes |
| d: $d_1$ with its table meaning | 05g l.597 "$P^\perp_{\one}\Xr_1=d_1X_1$", and l.598, 601, 606, 608, 609 |
| d: nine places over 55 lines | 05h l.709, 711, 751, 754, 755, 757, 760 (×2), 764 |
| o: both spellings are correct | 05h l.442–443: "all column spaces lie in $\one^\perp$, so $P_S\mathsf e=P_Se$ and $\mathsf M^{(c)}_S\mathsf e=\mathsf M^{(c)}_Se$" |
| o: 13 lines | The bare $e$ stands at 05h l.462, 468, 469, 473, 476, 485, 493, 496, 553, 555, 587, 616, 621 |

Two points behind the choices:

- **Row e against row d.** Test (2) catches both. The difference is whether the table object can be meant where the
  glyph stands. In Lemmas B.40 and B.42 the design is fixed, so a coordinate of a random row has no referent, and each
  threshold is used twice, inside the step that defines it. In the proof of B.10 the design is random and the draw is
  mapped to original units, so the s.d. of column 1 is an object of the proof, and $d_1$ runs through 55 lines. The
  cost also differs: $d_{\rm tr}$ is free and self-explaining; for $x$ the candidates were $\mathsf l$ and $t_j$, which
  read worse or clash.
- **Row o.** A pass to "$\mathsf e$ throughout" would touch the 13 lines above, including the Gaussian identity at
  l.555, which is stated for $e\sim\Normal_n(0,I_n)$ and a general symmetric $\mathsf W$. The added sentence leaves
  those lines as they are.

## 4. NOTES.md sentences that these cells supersede

`drafts/fable2/NOTES.md` is not edited (this round writes only in `R1fix/`). Three of its sentences are withdrawn:

| Row | Withdrawn sentence in NOTES.md | Why |
|---|---|---|
| b | "none is a table glyph" | False for $\theta$. The reason is now that B.32 never uses $\theta_S$ |
| e | The tail arguments are "the argument $x$ of Lemma B.35(a) at a model size" (given as the whole reason) | This mixed the bound variable with the thresholds defined by `:=`. They are table glyphs, kept as a recorded exception |
| o | "'$\mathsf e$ throughout' is not right: (G2) and the identity at l.555 use the law … of $e$"; and the label "Real, type 1" | False: $P_T\mathsf e=P_Te$ pathwise. The reason is cost. Row o is the converse of test (1), not a case of it |

## 5. Declined

The optional tex rewrite of l.867–869 ("Take $x:=j\log(2p)+\log n$", proposed by the Fable and Neon seats) is not
made, as instructed. It would be correct; the recorded exception makes it unnecessary.
