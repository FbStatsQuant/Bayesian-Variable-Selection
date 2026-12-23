# T1_bridge notes (TR1, 2026-12-09)

Deliverable: `T1_bridge.tex` — run-in paragraph "Notation of the tools cited from Section A.1" (11 tex lines) and one
two-column table `T1s:tab-bridge` (6 rows), for the "Conventions and notation" subsubsection of §A.2
(`T1_thm1.tex` l.14, `A1:sec:conv`). It states that the scales are exchanged, gives (g) and (h) of `lem:B-score` in
the new letters, and says that the paragraph is temporary.

**Compiles:** `python Theory_work/Dept/short/t1/tex/measure.py Theory_work/Dept/short/t1/tex_wp/T1_bridge.tex` →
1 page, **0 errors**, 15 undefined references (all to labels outside the unit: the seven lemmas, `app:prelim`,
`sec:theory-setting`, `sec:B-notation`, the table label on the first pass).

## 1. Citations of the seven tools in Theorem 1's units (`python tr1_cites.py`)

Units scanned: `tex_wp/T1_core.tex`, `T1_contraction.tex`, `T1_design.tex`, `T1_scale_hell.tex`, `T1_thm1.tex`
(comment lines excluded). 24 citations; `T1_thm1.tex` cites none of the seven directly; `lem:B-post` is cited by no unit.

| unit | line | label | item(s) |
|---|---|---|---|
| T1_core | l.9 | `lem:B-score` | e |
| T1_core | l.86 | `lem:B-score` | h |
| T1_core | l.98 | `lem:B-score` | f |
| T1_core | l.101 | `lem:B-score` | a |
| T1_core | l.129 | `lem:B-aux-chi` | a |
| T1_core | l.131 | `lem:B-aux-chi` | a |
| T1_core | l.163 | `lem:B-aux-mix` | (whole) |
| T1_core | l.169 | `lem:B-aux-tail` | a |
| T1_core | l.171 | `lem:B-score` | b |
| T1_core | l.182 | `lem:B-aux-tail` | b |
| T1_core | l.196 | `lem:B-aux-prior` | a |
| T1_core | l.196 | `lem:B-aux-det` | b |
| T1_core | l.217 | `lem:B-aux-tail` | c |
| T1_core | l.250 | `lem:B-score` | b |
| T1_core | l.250 | `lem:B-aux-tail` | a,b |
| T1_core | l.259 | `lem:B-score` | h |
| T1_core | l.276 | `lem:B-aux-chi` | a |
| T1_core | l.286 | `lem:B-aux-chi` | a,2c |
| T1_contraction | l.90 | `lem:B-score` | e,h |
| T1_contraction | l.99 | `lem:B-score` | a |
| T1_contraction | l.100 | `lem:B-score` | h |
| T1_design | l.223 | `lem:B-score` | d,b |
| T1_scale_hell | l.38 | `lem:B-score` | a,g |
| T1_scale_hell | l.38 | `lem:B-score` | h |

Distinct cited items: `lem:B-score` (a), (b), (d), (e), (f), (g), (h); `lem:B-aux-det` (b); `lem:B-aux-chi` (a);
`lem:B-aux-prior` (a); `lem:B-aux-tail` (a), (b), (c); `lem:B-aux-mix` (whole). (`T1_core` l.286 "(2c)" is the core's
own step, not an item of `lem:B-aux-chi`.)

## 2. Legacy symbols in each cited statement → bridge entry

Method (`python tr1_bridge_check.py`, output `bridge_check.out`): for each cited item, the math of its statement
**and of the lemma's setting** (`A0c_tools.tex` l.34–46 for `lem:B-score`, `-aux-det`, `-aux-mix`, which are "in the
setting of Lemma B-score"; the one-line preamble for `-aux-chi`, `-aux-prior`, `-aux-tail`) is tokenised (control words
and single letters); each token is classified as *bridged* (it differs between the notations; the row of
`T1s:tab-bridge` is named), *same* (listed in the bridge's "same" sentence, or a generic operator/letter whose meaning does
not change), or *gap*. The surviving conventions `A0a` l.1–72 and `A0b` l.1–16, 143–177 are checked the same way.
Rows: 1 standardised draw and response; 2 response-scale draw; 3 coded truth, $d_j$, $D_X$; 4 centring and proof
domain; 5 $\mathrm{SS}_S$, $\mathsf D_S$; 6 data, posterior, law of the data.

```
lem:B-score (a) [A0c l.34-46; A0c l.50]: 36 distinct symbols, 5 differ (bridged), 0 gaps
    D            BRIDGE:5 (\mathsf D_S -> D_S)
    \Pin         BRIDGE:6
    \SSq         BRIDGE:5
    \pis         BRIDGE:6
    y            BRIDGE:1 (standardised response y -> tilde y; generic y of a density SAME)
lem:B-score (b) [A0c l.34-46; A0c l.51-53]: 42 distinct symbols, 5 differ (bridged), 0 gaps
    D            BRIDGE:5 (\mathsf D_S -> D_S)
    \Pin         BRIDGE:6
    \SSq         BRIDGE:5
    \pis         BRIDGE:6
    y            BRIDGE:1 (standardised response y -> tilde y; generic y of a density SAME)
lem:B-score (d) [A0c l.34-46; A0c l.55]: 36 distinct symbols, 5 differ (bridged), 0 gaps
    D            BRIDGE:5 (\mathsf D_S -> D_S)
    \Pin         BRIDGE:6
    \SSq         BRIDGE:5
    \pis         BRIDGE:6
    y            BRIDGE:1 (standardised response y -> tilde y; generic y of a density SAME)
lem:B-score (e) [A0c l.34-46; A0c l.56-59]: 49 distinct symbols, 6 differ (bridged), 0 gaps
    D            BRIDGE:5 (\mathsf D_S -> D_S)
    \Pin         BRIDGE:6
    \SSq         BRIDGE:5
    \pis         BRIDGE:6
    \sigma       BRIDGE:2 (response-scale variance; sigma^2 of original units SAME)
    y            BRIDGE:1 (standardised response y -> tilde y; generic y of a density SAME)
lem:B-score (f) [A0c l.34-46; A0c l.60-61]: 38 distinct symbols, 5 differ (bridged), 0 gaps
    D            BRIDGE:5 (\mathsf D_S -> D_S)
    \Pin         BRIDGE:6
    \SSq         BRIDGE:5
    \pis         BRIDGE:6
    y            BRIDGE:1 (standardised response y -> tilde y; generic y of a density SAME)
lem:B-score (g) [A0c l.34-46; A0c l.62-65]: 49 distinct symbols, 7 differ (bridged), 0 gaps
    D            BRIDGE:5 (\mathsf D_S -> D_S)
    \Pin         BRIDGE:6
    \SSq         BRIDGE:5
    \pis         BRIDGE:6
    \theta       BRIDGE:1/2 (scales exchanged)
    v            BRIDGE:1/2 (scales exchanged)
    y            BRIDGE:1 (standardised response y -> tilde y; generic y of a density SAME)
lem:B-score (h) [A0c l.34-46; A0c l.66-68]: 50 distinct symbols, 10 differ (bridged), 0 gaps
    D            BRIDGE:5 (\mathsf D_S -> D_S)
    \Pin         BRIDGE:6
    \SSq         BRIDGE:5
    \perp        BRIDGE:4 (P^perp_1 -> C; 1^perp hyperplane SAME)
    \pis         BRIDGE:6
    \sigma       BRIDGE:2 (response-scale variance; sigma^2 of original units SAME)
    \theta       BRIDGE:1/2 (scales exchanged)
    \vartheta    BRIDGE:1/2 (scales exchanged)
    v            BRIDGE:1/2 (scales exchanged)
    y            BRIDGE:1 (standardised response y -> tilde y; generic y of a density SAME)
lem:B-aux-det (b) [A0c l.34-46; A0i l.49-50; A0i l.54-55]: 40 distinct symbols, 5 differ (bridged), 0 gaps
    D            BRIDGE:5 (\mathsf D_S -> D_S)
    \Pin         BRIDGE:6
    \SSq         BRIDGE:5
    \pis         BRIDGE:6
    y            BRIDGE:1 (standardised response y -> tilde y; generic y of a density SAME)
lem:B-aux-chi (a) [A0i l.88; A0i l.90-91]: 8 distinct symbols, 1 differ (bridged), 0 gaps
    d            BRIDGE:3 (d_j; d of chi^2_d is a dummy: SAME)
lem:B-aux-prior (a) [A0i l.104; A0i l.106]: 5 distinct symbols, 0 differ (bridged), 0 gaps
lem:B-aux-tail (a) [A0i l.123; A0i l.125-126]: 9 distinct symbols, 0 differ (bridged), 0 gaps
lem:B-aux-tail (b) [A0i l.123; A0i l.127]: 5 distinct symbols, 0 differ (bridged), 0 gaps
lem:B-aux-tail (c) [A0i l.123; A0i l.128]: 7 distinct symbols, 0 differ (bridged), 0 gaps
lem:B-aux-mix ((whole)) [A0c l.34-46; A0i l.162-175]: 55 distinct symbols, 7 differ (bridged), 0 gaps
    D            BRIDGE:5 (\mathsf D_S -> D_S)
    \Pin         BRIDGE:6
    \SSq         BRIDGE:5
    \perp        BRIDGE:4 (P^perp_1 -> C; 1^perp hyperplane SAME)
    \pis         BRIDGE:6
    v            BRIDGE:1/2 (scales exchanged)
    y            BRIDGE:1 (standardised response y -> tilde y; generic y of a density SAME)
A0a conventions (l.1-72) [A0a l.1-72]: 72 distinct symbols, 9 differ (bridged), 0 gaps
    P*           BRIDGE:6 (\P^* -> \Ps)
    \Dn          BRIDGE:6
    \Pin         BRIDGE:6
    \pis         BRIDGE:6
    \sigma       BRIDGE:2 (response-scale variance; sigma^2 of original units SAME)
    \theta       BRIDGE:1/2 (scales exchanged)
    d            BRIDGE:3 (d_j; d of chi^2_d is a dummy: SAME)
    v            BRIDGE:1/2 (scales exchanged)
    y            BRIDGE:1 (standardised response y -> tilde y; generic y of a density SAME)
A0b conventions (l.1-16,143-177) [A0b l.1-16; A0b l.143-177]: 57 distinct symbols, 12 differ (bridged), 0 gaps
    P*           BRIDGE:6 (\P^* -> \Ps)
    \DX          BRIDGE:3
    \Dn          BRIDGE:6
    \perp        BRIDGE:4 (P^perp_1 -> C; 1^perp hyperplane SAME)
    \pis         BRIDGE:6
    \sigma       BRIDGE:2 (response-scale variance; sigma^2 of original units SAME)
    \theta       BRIDGE:1/2 (scales exchanged)
    \vartheta    BRIDGE:1/2 (scales exchanged)
    d            BRIDGE:3 (d_j; d of chi^2_d is a dummy: SAME)
    mathcalP     BRIDGE:4 (proof domain)
    v            BRIDGE:1/2 (scales exchanged)
    y            BRIDGE:1 (standardised response y -> tilde y; generic y of a density SAME)
TOTAL GAPS: 0
```

Reading the output: a token reported as bridged may also occur in a meaning that does not change; the classifier is
per token, so those are listed once with both readings: $y$ = standardised response (row 1) or density argument /
generic response (same); $\sigma$ = response-scale variance (row 2) or $\sigma^2$ of the original-units draw,
$\sigma_\circ$ (same); $d$ = $d_j$ (row 3) or the degrees of freedom of $\chi^2_d$, $dx$ (same); $\perp$ = $P^\perp_{\one}$
(row 4) or the hyperplane $\one^\perp$ (same); $v$ = standardised variance in (g) (row 1), the response-scale variance
$\sigma^2=s_y^2v$ in (h) (row 2), or the integration variable of `lem:B-aux-mix` (said in the paragraph). I read each such
occurrence in the statements; each one falls under the reading given.

## 3. Gaps found and fixed

- First run: 27 unclassified tokens, all generic and unchanged: $\emptyset$, $\sim$, $\supp$, $\supseteq$, $\Pi$, and the
  letter $P$ (in $P_{X_S}$, $P_x$). Added to the checker's "same" list; none needed a bridge row.
- Symbols that differ and were **not yet in `SYMBOLS_FINAL.md`**: `\Pin{S}` and `\pis{S}` (→ $\Pi(S\mid D_n)$), the proof
  domain $\mathcal P_n$ (→ "data sets with a defined posterior"), and, as kept symbols, $z_S$, $\mathsf r_g$,
  $\mathsf n_{S,v}$, $\mathrm{ig}_c$, $b_j$, $\bbmin$, $\praw$. Added: new §5 of `SYMBOLS_FINAL.md` lists every symbol of
  every cited statement and of the surviving conventions, with its status and bridge row.
- Final run: **0 gaps**.

## 4. Points for the checker (Fable) and the lead

1. **Section 2 of the paper is on the legacy side of the seam too.** `sections/02_model_method.tex` l.54–121 writes the
   draw as $(S,\theta_S,v)$ on the standardised scale, $d_j$, $\DX$, $P^\perp_{\one}$ (but already $\tilde y$ via `\ty`
   and $Q_S$). So §A.2's $\theta$, $v$ (response scale) also disagree with Section 2's $\theta$, $v$ (standardised). The
   bridge sentence "there … here" covers Section 2 as well, but it names only Section A.1; if HQ wants it explicit, add
   "and in Section~\ref{sec:model}" after "written in an older notation". I did not add it (Section 2 is outside my brief).
2. The "same" judgements for letters are mine (by reading); the script only guarantees that no token went unread.
3. `\bar a_n` is treated as same: §A.2's units keep it (`SYMBOLS_FINAL` §4.2), and `lem:B-aux-mix` defines it.
