# Fable-2 draft — G5, the rename bundle (rows a–s)

All line numbers are those of the section files at writing/main 05290403. Lemma numbers are those of the current
build: B.32 = `lem:B-aux-below` (05g), B.34 = `lem:B-aux-det`, B.35 = `lem:B-aux-chi`, B.38 = `lem:B-aux-ridge`,
B.39 = `lem:B-aux-mix`, B.40 = `lem:B-aux-core`, B.41 = `lem:B-aux-transfer`, B.42 = `lem:B-aux-fd` (05h).

## Outcome in one paragraph

Of the 19 rows, 4 are APPROVED, 6 are AMENDED and 9 are REJECTED. The ten accepted rows cost 49 substring edits on
43 lines (47 in `05h_cited_proofs.tex`, 2 in `05g_proof_M.tex`). No edit changes a line count, so every line number
of 05290403 stays valid. No edit touches `03_theory.tex`, `01_model.tex`, `05a_notation.tex` or `macros.tex`:
**there is no LOCK CHANGE in G5**. No edit overlaps a line that Fable-1 or Astra edits.

## The test applied to every row

A clash is **real** when one of these holds:

1. **Same scope.** One symbol has two meanings inside one statement or one proof (rows c, n, o, p).
2. **Table glyph.** The exact glyph of a symbol of Tables B1–B4 (same letter, font and index pattern) is declared
   with `:=` as a different named object. The tables are the index of the whole appendix (05a l.5–7), so this
   sends the reader to the wrong definition (rows a, d, e).
3. **Parallel proofs.** One name has two different definitions or values in Lemmas B.40 and B.42, whose proofs
   share their notation word for word, so the second looks like a misprint of the first (rows i, j; row q is the
   weak case).

A clash is **not real** when the two definitions are identical (g, h, l), when the item is a tag of one proof (k),
when the glyphs differ in form (θ against θ_S, a vector φ against the function φ(·;μ,σ²), 𝗊 against 𝗊(S), τ_n
against τ², 𝒰_t against 𝒰, 𝗐_j against 𝗐_S), or when the letter is the bound variable of a cited lemma (the x of
Lemma B.35(a)). These rows are rejected as churn.

## Summary table

| row | ruling | new symbol or fix | edits |
|---|---|---|---|
| a | AMEND | class letters only: 𝒲, 𝒲₀ (`\mathcal W`); member sets keep C | 9 |
| b | REJECT | — | 0 |
| c | APPROVE | reworded sentence, no new symbol | 2 |
| d | APPROVE | `d_{\rm tr}` | 9 |
| e | AMEND | write `X_j` at l.73–77; tail arguments x_k, x_{\|S\|}, x_j stay | 3 |
| f | REJECT | — | 0 |
| g | REJECT | — | 0 |
| h | REJECT | — | 0 |
| i | AMEND | one clause at l.977, no rename | 1 |
| j | AMEND | `b'_+` in Lemma B.42 only; `b_-` stays | 7 |
| k | REJECT | — | 0 |
| l | REJECT | — | 0 |
| m | REJECT | — | 0 |
| n | APPROVE | chain `T_l`, with `T_0=S` | 2 |
| o | AMEND | one added sentence at l.443 (the flag's second option, completed) | 1 |
| p | APPROVE | `\E_e` (all eight bare cases are in the proof of Lemma B.42) | 8 |
| q | AMEND | `C_{\rm add}` | 7 |
| r | REJECT | — | 0 |
| s | REJECT | — (all items go to the F18 list) | 0 |
| | | **total** | **49** |

Free-letter check (grep -F over all `sections/*.tex`, `macros.tex`, `preamble.tex`): `\mathcal W` 0 hits,
`d_{\rm tr}` 0, `b'_` 0, `C_{\rm add}` 0, `T_0` 0, `T_l` 0.

## Rulings, row by row

**a — AMEND (class letters only).** Real, type 2: `\mathcal C` is the first row of Table B3 (candidate set), and
05h l.672–673 declares "Let $\mathcal C$ be the class of the sets $C_{a,u,r}:=\dots$ … let $\mathcal C_0$ be the
countable subclass". Rename the class to `\mathcal W`, `\mathcal W_0` (9 places, l.672–698). The proposed rename of
the members ($W_{a,u,r}$, $W_k$, $W$, 27 more places) is dropped: the proof of Lemma B.41 contains no
constant $C_\ast$, and the members are not table symbols.

**b — REJECT.** All three are local to the proof of Lemma B.32 and none is a table glyph. θ is a scalar exponent
declared at 05g l.604 ("with $\theta:=(1+\eta)^5C_\beta^2/2<1$") and used on l.621–630; Table B1 lists the vector
$\theta_S$, which does not occur in the lemma or its proof. $\mathcal A_n$ at l.606 is an event of this proof; the
number $\mathcal A_n$ of l.338–345 belongs to the proof of Theorem 3.6(i). $\tau_n$ (l.613) carries an index;
$\tau^2$ occurs in Appendix B only in Table B3. Both proposed letters are also taken: `\mathsf p` is a density at
05b l.177–184 and reads as $p=2$ beside $\log(p\sqrt n)$; `\mathsf g_n` is a function at 05f l.179–185.

**c — APPROVE.** Real, type 1: 05g l.556–558 reads "let the rows $(x_i,\yr_i)$, $i\le n$, be i.i.d. with
$x=(x_1,x_2)^\top$", so $x_1$ is the first row and the first coordinate in one sentence. New wording: the generic
observation first (the term of 03 l.39), then "the data be $n$ independent copies of $(x,\yr)$" (the wording of
03 l.101). The proof uses only $\Xr_1$, $X_1$, $d_1$, so nothing else changes. Fragment
`G5_05g_c_below_statement.tex`.

**d — APPROVE.** Real, type 2: Table B1 lists $d_j$, the sample s.d. of column $j$, and Lemma B.32 uses $d_1$ in
that sense (05g l.597: "$P^\perp_{\one}\Xr_1=d_1X_1$"). 05h l.709 declares "$d_1:=\min\{p,2\sz+j_t\}$" in the proof
of Proposition B.10, a random-design proof (the flag calls this place "Lemma B.40, Step 7"). `d_{\rm tr}` matches
$\mathcal E^{\rm tr}$ and is free. 9 places, l.709–764.

**e — AMEND (first part only).** (1) Approved: 05h l.73 "Put $x:=X_j$" makes $x$ a column of the design, the use
that F5 removed from Section 1; Table B1 lists $x$ as the generic row. Write $X_j$ in the two displays (l.76–77)
and delete the definition (3 edits; fragment `G5_05h_e_det_column.tex`). (2) Rejected: the tail arguments $x_k$
(l.465), $x_{\abs S}$ (l.469, 497) and $x_j$ (l.867–869). They are the argument $x$ of Lemma B.35(a) ("For
$x>0$", l.90) at a model size, and the same lists use it without an index ("with $x=t$" l.472, "$x=\log n$"
l.864, 866, "Take $x:=\dots$" l.871). Both lemmas are fixed-design statements with no row $x$. The proposed
`\mathsf l` is hard to read, $t_j$ collides with the level $t$ and with $\mathsf t_n$, and no free letter reads
better (every lower-case sans letter except i, j, l, o is in use).

**f — REJECT.** $\phi$ is the bound variable of a minimisation (05h l.147: "$\min_{\phi\in\R^T}\{\dots\}$") and of
its substitution (l.447: "substitute $\phi=\vartheta^*_S+\phi'$"). All 11 lines with `\phi` in 05h are l.147–159
and l.447–457; the density $\phi(\cdot;\mu,\sigma^2)$ never occurs in 05h, and the floor $\varphi_0$ occurs only
from l.815 on. The proposed `\mathsf h` is taken ($\mathsf h_k$, l.191–195). The rename would cost 22 edits for no gain.

**g — REJECT.** $\bar a_n:=a_0+n/2$ at l.163, 383 and 797 is one definition written three times, each at the head
of its own scope (statement of Lemma B.39; constants of Lemma B.40; notation of Lemma B.42). A back-reference
would be longer than the definition. Table B4 already indexes it.

**h — REJECT.** The repeated objects have the same meaning in both places (l.431–443 and l.794–812), so there is
no clash. The two settings differ ($n\ge n_X$ and $\sz\le\bar s$, with $\sz=0$ allowed, in Lemma B.40; $n\ge3$ and
$1\le\sz\le K$ in Lemma B.42), and only the second states the equality~(B-fd-ratio). A merge would rewrite the
openings of both proofs and move text that G4 and G7 edit nearby. $P_T$ in Lemma B.38 (l.143–144) is a declared
shorthand for the same projection.

**i — AMEND (one clause, no rename).** Real, type 3: l.434 has "$\mathsf d_S:=\mu^\top(I-\mathsf M_S)\mu$" and
l.977 has "the lost signal $\mathsf d_S:=\norm{(I-P_S)\mu}^2$". Add at l.977 "(formed here with $P_S$, not with
$\mathsf M_S$ as in the proof of Lemma B.40)". The proposed $\mathsf d^{\rm ridge}_S$, $\mathsf d^{\rm proj}_S$
would cost 17 edits (10 in Lemma B.40, 7 in Lemma B.42) and two heavy symbols. Fragment
`G5_05h_i_fd_lost_signal.tex`.

**j — AMEND (`b'_+`, Lemma B.42 only).** Real, type 3: l.382 "$b_+:=3b_0(\mathsf B+1)$" and l.899
"$b_+:=8b_0(\mathsf B+1)$". The second enters $c_{\rm IG}$, hence $C_1$ and $C_{\rm E}$, whose dependence list G4
is correcting, so the value must be unambiguous. Rename in Lemma B.42 (7 places, l.899–924, all in Step 3). The
proposed $b'_-$ is dropped: $b_-=b_0/2$ in both proofs. **Interaction with G7:** none in the text. Step 3 cites
"(2c)" (l.900), whose statement "$b_0/2\le\hat b\le8b_0(\mathsf B+1)$" (l.880) writes the number and not $b_+$.
Astra's new Step 2 must keep the label (2c) and this statement.

**k — REJECT.** (G1)–(G4) and (2a)–(2c) are hand-typed tags (`\item[(G1)]`, `label=(2\alph*)`) and are cited only
inside their own proof: l.467–621 in Lemma B.40, l.856–981 in Lemma B.42, and nowhere outside 05h. They are as
local as "Step 2". The letter G matches the events $\mathcal G_t$ and $\mathcal G$; (N1)–(N4) would lose that.
**Interaction with G7:** Astra's new text for (2b)/(2c) (l.877–892) cites (G1)–(G3) and (2a)–(2c); with this
ruling it keeps the present tags. If the Lead overrules, G7's text must be retagged in the same pass (the tags stand on 13 lines of Lemma B.42).

**l — REJECT.** $j_t:=\lceil32t/\log n\rceil$ at l.418 and l.709 is one definition written twice, in the statement
of Lemma B.40 and in the proof that applies it. Same formula, same object.

**m — REJECT.** $\mathcal U_t$ (set of draws; l.418–768) and $\mathcal U$ (set of models; l.1007–1034) differ in
form and live in different proofs. $\mathcal U$ stands in display (B.27), the display that G10 asks Theory to confirm. The
proposed $\mathcal M_{\rm u}$ would sit beside $\mathcal M_1,\dots,\mathcal M_4$ of Lemma B.40 (l.501–503), which
are other sets.

**n — APPROVE.** Real, type 1: l.348 defines "$S_l:=S\cup\{j_1,\dots,j_l\}$" and l.351 displays
"$\mathsf D_{S_l}/\mathsf D_{S_{l-1}}$"; at $l=1$ this prints $S_0$ for an arbitrary $S$, three lines before
"$J\subseteq\set p\setminus\Sz$" (l.354), where $S_0$ is the true model. The chain $T_l$ also matches the set $T$
of part (e), which the same sentence applies. 2 edits; fragment `G5_05h_n_conc_chain.tex`.

**o — AMEND (the flag's second option, completed).** Real, type 1, mild: l.587 mixes
"$2e^\top(I-\mathsf M_S)\mu+\mathsf e^\top(I-\mathsf M_S)\mathsf e$". The proof already says at l.442–443 "all
column spaces lie in $\one^\perp$, so $P_S\mathsf e=P_Se$ and $\mathsf M^{(c)}_S\mathsf e=\mathsf M^{(c)}_Se$", but
this does not cover the cross terms $e^\top\mu$ (l.485) and $e^\top(I-\mathsf M_S)\mu$ (l.469, 476, 587). Add one
sentence there. Check: $e-\mathsf e=n^{-1}(\one^\top e)\one$, and $\mu$ and the range of $\mathsf M_S$ lie in
$\one^\perp$. "$\mathsf e$ throughout" is not right: (G2) and the identity at l.555 use the law $\Normal_n(0,I_n)$
of $e$. Fragment `G5_05h_o_core_noise.tex`.

**p — APPROVE.** Real, type 1: that proof writes $\P_e$ (l.862) and then
a bare $\E$ eight times (l.896–1036), while Lemma B.40 writes $\E_e$ (l.514–579), Table B3 lists $\E_e$, and 05a
l.12–13 reserves the unstarred law for the row. These eight are the only bare noise expectations in B.8; the other
bare $\E$ in 05h are over a generic variable (Lemmas B.33, B.35) or over the row (proof of B.9).

**q — AMEND (`C_{\rm add}`).** Type 3, weak: l.818 "$C_t:=\{e\,C_A(1+1/g_0)\}^{1/2}$" differs from $C_T$
(Table B4; l.760–767) by case only, and in B.8 an index $t$ elsewhere means "at level $t$" ($\mathcal G_t$, $j_t$,
$\mathcal U_t$, $\mathsf u_{n,t}$). $C_t$ enters the formula of $C_{\rm E}$ (l.1031). `C_{\rm add}` is the
constant of adding one predictor (Step 4, l.941). 7 places. This is the least valuable accepted row; the Lead can
drop it without touching any other row.

**r — REJECT.** $\mathsf w_j$ (l.208–227, proof of B.9(a), random design) and $\mathsf w_S$ (l.981–994, Lemma
B.42, fixed design) differ in index type and are 750 lines apart. Neither is a table symbol.

**s — REJECT (all items; add them to the F18 list).** $\mathsf q:=\sigma^2/\sigma_\dagger^2$ is used on three
lines of the proof of Lemma B.4 (05b l.259–261), far before $\mathsf q(S)$ is introduced, and has another form (a
number, not a function of a model). The other items are bound variables or one-step letters. The treatment is that
of F18: scoped where used, retain.

## Edit table (apply mechanically)

Each old substring occurs exactly once on its line at 05290403. Two edits on one line (l.760, 818, 899, 905, 1031,
1036) do not overlap. The same list is in `g5_edits.py` as data.

| row | file | line | old substring | new substring |
|---|---|---|---|---|
| a | 05h | 672 | `\mathcal C` | `\mathcal W` |
| a | 05h | 673 | `\mathcal C_0` | `\mathcal W_0` |
| a | 05h | 681 | `\mathcal C` | `\mathcal W` |
| a | 05h | 685 | `\mathcal C_0` | `\mathcal W_0` |
| a | 05h | 687 | `\mathcal C_0` | `\mathcal W_0` |
| a | 05h | 690 | `\mathcal C_0` | `\mathcal W_0` |
| a | 05h | 693 | `\mathcal C` | `\mathcal W` |
| a | 05h | 696 | `\mathcal C_0` | `\mathcal W_0` |
| a | 05h | 698 | `\mathcal C` | `\mathcal W` |
| c | 05g | 556 | `let the rows $(x_i,\yr_i)$, $i\le n$, be i.i.d.\ with` | `let the generic observation $(x,\yr)$ satisfy` |
| c | 05g | 561 | `is independent of $x$.` | `is independent of $x$, and let the data be $n$ independent copies of $(x,\yr)$.` |
| d | 05h | 709 | `d_1` | `d_{\rm tr}` |
| d | 05h | 711 | `d_1` | `d_{\rm tr}` |
| d | 05h | 751 | `d_1` | `d_{\rm tr}` |
| d | 05h | 754 | `d_1` | `d_{\rm tr}` |
| d | 05h | 755 | `d_1` | `d_{\rm tr}` |
| d | 05h | 757 | `d_1` | `d_{\rm tr}` |
| d | 05h | 760 | `(d_1,e^{-t})` | `(d_{\rm tr},e^{-t})` |
| d | 05h | 760 | `\,d_1\log n` | `\,d_{\rm tr}\log n` |
| d | 05h | 764 | `d_1` | `d_{\rm tr}` |
| e | 05h | 73 | `Put $x:=X_j$ and $B:=X_SX_S^\top$` | `Put $B:=X_SX_S^\top$` |
| e | 05h | 76 | `x^\top\{I+(n+1)B\}^{-1}x` | `X_j^\top\{I+(n+1)B\}^{-1}X_j` |
| e | 05h | 77 | `x^\top(I+B)^{-1}x` | `X_j^\top(I+B)^{-1}X_j` |
| i | 05h | 977 | `$\mathsf d_S:=\norm{(I-P_S)\mu}^2$ satisfies` | `$\mathsf d_S:=\norm{(I-P_S)\mu}^2$ (formed here with $P_S$, not with $\mathsf M_S$ as in the proof of Lemma~\ref{lem:B-aux-core}) satisfies` |
| j | 05h | 899 | `$b_+:=8b_0(\mathsf B+1)$` | `$b'_+:=8b_0(\mathsf B+1)$` |
| j | 05h | 899 | `\mathrm{ig}_{b_+}(v)` | `\mathrm{ig}_{b'_+}(v)` |
| j | 05h | 904 | `(2b_++\mathsf Q_{\Sz})` | `(2b'_++\mathsf Q_{\Sz})` |
| j | 05h | 905 | `\frac{b_+}{b_-}` | `\frac{b'_+}{b_-}` |
| j | 05h | 905 | `\mathsf m_{b_+}` | `\mathsf m_{b'_+}` |
| j | 05h | 910 | `\mathsf m_{b_+}` | `\mathsf m_{b'_+}` |
| j | 05h | 924 | `\mathsf m_{b_+}` | `\mathsf m_{b'_+}` |
| n | 05h | 348 | `$S_l:=S\cup\{j_1,\dots,j_l\}$. Each $S_l$ with $l\ge1$ has $1\le\abs{S_l}\le q'$, so $\lmin(G_{S_l})` | `$T_l:=S\cup\{j_1,\dots,j_l\}$ for $0\le l\le r$, so that $T_0=S$. Each $T_l$ with $l\ge1$ has $1\le\abs{T_l}\le q'$, so $\lmin(G_{T_l})` |
| n | 05h | 351 | `\frac{\mathsf D_{S_l}}{\mathsf D_{S_{l-1}}}` | `\frac{\mathsf D_{T_l}}{\mathsf D_{T_{l-1}}}` |
| o | 05h | 443 | `for every $c>0$.` | `for every $c>0$. Likewise $u^\top\mathsf e=u^\top e$ for every $u\in\one^\perp$, in particular for $u=\mu$ and $u=(I-\mathsf M_S)\mu$. So $\norm{P_Se}^2$, $e^\top\mathsf M^{(c)}_Se$ and $e^\top(I-\mathsf M_S)\mu$ do not change when $e$ is replaced by $\mathsf e$.` |
| p | 05h | 896 | `\E\big[` | `\E_e\big[` |
| p | 05h | 928 | `\E\{` | `\E_e\{` |
| p | 05h | 930 | `\E\big[` | `\E_e\big[` |
| p | 05h | 940 | `\E[` | `\E_e[` |
| p | 05h | 956 | `\E\Big[` | `\E_e\Big[` |
| p | 05h | 962 | `\E[` | `\E_e[` |
| p | 05h | 1017 | `\E[` | `\E_e[` |
| p | 05h | 1036 | `\E[` | `\E_e[` |
| q | 05h | 818 | `C_t:=` | `C_{\rm add}:=` |
| q | 05h | 818 | `:=C_t\,r_n` | `:=C_{\rm add}\,r_n` |
| q | 05h | 1018 | `C_t^{\,j_0+1}` | `C_{\rm add}^{\,j_0+1}` |
| q | 05h | 1019 | `C_t^{\,j_0+1}` | `C_{\rm add}^{\,j_0+1}` |
| q | 05h | 1031 | `C_t^{\,j_0+1}` | `C_{\rm add}^{\,j_0+1}` |
| q | 05h | 1031 | `\mathsf k_0C_t` | `\mathsf k_0C_{\rm add}` |
| q | 05h | 1036 | `\mathsf k_0C_t` | `\mathsf k_0C_{\rm add}` |

## Fragments (prose items; built from the table, so they agree with it)

| fragment | target | rows |
|---|---|---|
| `G5_05g_c_below_statement.tex` | 05g l.556–561, replace | c |
| `G5_05h_e_det_column.tex` | 05h l.73–77, replace | e |
| `G5_05h_n_conc_chain.tex` | 05h l.347–352, replace | n |
| `G5_05h_o_core_noise.tex` | 05h l.442–443, replace | o |
| `G5_05h_i_fd_lost_signal.tex` | 05h l.976–977, replace | i |

Rows a, d, j, p and q are pure token swaps and have no fragment; use the table.

## Overlap with the other drafters

| drafter, item | lines they edit | my edits there |
|---|---|---|
| Fable-1, G1/G2 | 03_theory l.249, 452–453, 568–570 | none (03 is not touched) |
| Fable-1, G8 | 05f, Step 4 of the proof of Theorem 3.3 | none (05f is not touched) |
| Astra, G3 | 05h l.1046–1050 (end of the proof of B.11) | none; nearest is l.1036 |
| Astra, G4 | 05h l.837 and l.1048 ("depending only on") | none |
| Astra, G6 | 05h l.103–139; citations at l.514, 528, 542, 565, 601, 960, 967 | none on these lines |
| Astra, G7 | 05h l.874–892 (Step 2 of Lemma B.42) | none; nearest is l.896 |

Two things the Lead should pass on. (1) If G6 merges two lemmas, the line numbers below l.139 shift; my edits are
keyed to 05290403, so apply them before G6 or from the bottom up. My new text uses `\ref` only, never a lemma
number. (2) Rows j and k and G7: see the two "Interaction with G7" notes above.

## Checks run

- `python3 g5_edits.py check <sections>`: 49 edits on 43 lines, 0 failures (each old substring once on its line,
  no overlapping spans).
- Build in `ROOT/.rc_tmp/fable2/` (TMPDIR inside it), `latexmk -pdf`: the unedited copy gives 100 pages; the
  edited copy gives **99 pages**, because p.100 held only the last seven lines of the proof of Proposition B.13 and they now fit on p.99.
  Both logs have no warning, no overfull box and no undefined reference. Lemma numbers B.32–B.42 and equation
  (B.27) are unchanged. Writing should update "Appendix B is pp. 49–100" if the count stays at 99 after the
  other items go in.
- `03_theory.tex` is byte-identical before and after (`cmp`).
- Not checked: the rendered pages were not read by eye. I compared the logs, the labels in `main.aux` and the
  text of the last page.

## For the Lead to decide

1. **Row q** is optional (weakest real clash). Dropping it removes 7 edits and nothing else.
2. **Row j**: if a rename in Step 3 is unwanted, the one-edit fallback is a clause at l.899, "(this $b_+$ is not
   the constant $3b_0(\mathsf B+1)$ of the proof of Lemma~\ref{lem:B-aux-core})". I recommend the rename, because
   $b_+$ enters $C_{\rm E}$.
3. **Row p**: the one-edit fallback is a sentence after l.862, "Expectations $\E$ in this proof are taken under
   $\P_e$." I recommend the eight token edits, which make B.40, B.42 and Table B3 agree.
4. **Row e, tail arguments**: if the exact glyph $x_j$ must go at l.867–869, this needs no new letter (not in the
   edit list): l.867 `Take $x_j:=` → `Take $x:=`; l.868 `$\sum_{j\ge1}p^je^{-x_j}\le1/n$` →
   `$n^{-1}\sum_{j\ge1}p^j(2p)^{-j}\le1/n$`; l.869 `$2j+3x_j\le` → `$2j+3x\le`. It is correct because
   $e^{-x}=(2p)^{-j}/n$. Then $x_k$ in Lemma B.40 (l.465, 469, 497) would still stand.
5. **Row s**: Theory adds these items to the F18 list (G9 offers this); no text change.
