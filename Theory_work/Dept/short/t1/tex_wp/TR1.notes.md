# TR1 notes: transliteration of T1_core, T1_contraction, T1_alt_E2 to the working proofs' notation

TR1, Team T1, 2026-12-08/09 CST. Dictionary: `../SYMBOLS_FINAL.md` (rules C1–C17). Nothing but symbols was changed.

## Files

| file | made by | how |
|---|---|---|
| `T1_core.tex`, `T1_contraction.tex`, `T1_alt_E2.tex` | `tr1_apply.py` | rule-by-rule regex over `../tex/*.tex`, comment lines untouched; context rules restricted by file / line range / lookbehind (below) |
| `tr1_apply.py` | TR1 | re-run it to re-apply the dictionary if a source in `../tex/` changes (it prints the source size and md5) |
| `tr1_check.py` | TR1 | the diff check (independent: it *deletes* every old and new dictionary form from both lines, then compares) |
| `_shim.tex` | copy of `appendix/A0_preliminaries.tex` l.7–17 | measuring aid only (guarded `definition` environment, `\providecommand{\Px}` etc.), as `../tex/T1_core.notes.md` l.6–7 says its author did; not part of the unit |

**Sources used** (re-apply if any differs):

| source | size (bytes) | mtime (CST) | md5 |
|---|---|---|---|
| `tex/T1_core.tex` | 21618 | 2026-12-08 22:55:52 | cadb304118ee2405287b833934b6fb9d |
| `tex/T1_contraction.tex` | 11703 | 2026-12-08 22:54:04 | 91f5d6bea739ec240190aa25224252d6 |
| `tex/T1_alt_E2.tex` | 3098 | 2026-12-08 22:54:27 | b39daf1d2557283a12001f81d773dc80 |

## Symbol changes, per file (counts = substitutions)

**T1_core.tex** (53 lines changed of 302; line count unchanged)
- C2/C3 `\vartheta` → `\theta` (coded truth $\theta^*$, response-scale $\theta_S$): 26
- C4 `\sigma^2` → `v` (response-scale draw variance): 13
- C11 `\mathsf D_` → `D_`: 10
- C1 `P^\perp_{\one}` → `C`: 4
- C12 `\SSq_S` → `Q_S`: 2
- C9 `y=\mathsf y/s_y` → `\tilde y=\mathsf y/s_y` (l.98): 1
- C16 `\mathcal G_t` → `\mathcal Z_t` (local noise event): 19
- C17 `\mathcal H_1` → `\mathcal L_1`: 6; `\mathcal H_2` → `\mathcal L_2`: 7

**T1_contraction.tex** (51 lines changed of 139; line count unchanged)
- C1 VC sets of the proof of `lem:B-aux-transfer` (l.14–41 only) `C`, `C_{a,u,\tau}`, `C_k` → `W`, `W_{a,u,\tau}`, `W_k`: 30
- C1 `P^\perp_{\one}` → `C`: 4
- C2/C3 `\vartheta` → `\theta`: 17
- C4 `\sigma^2` → `v`: 6 (l.130 `(S,\beta,\sigma^2)` is the original-units draw: **kept**, by a lookbehind)
- C4 `\sigma\mathsf M_S^{1/2}e'` → `\sqrt v\,\mathsf M_S^{1/2}e'`: 1 (l.101; forced, see below)
- C8 `\DX` → `D_x`: 1
- C10 `\Dn` → `D_n`: 4
- C11 `\mathsf D_S` → `D_S`: 1
- C12 `\SSq_S` → `Q_S`: 1
- C13 `\P^*` → `\Ps`: 10
- C14 `\mathcal E^{\rm if}_t` → `G_t`: 12; `\mathcal E^{\rm tr}_t` → `\mathcal T_{1,t}`: 9; `\mathcal E^{\rm int}_t` → `\mathcal I_t`: 6;
  `\mathcal E^{\rm post}_t` → `\mathcal H_t`: 8. (`\mathcal E^{\rm tr}(d,\delta)`, the lemma's own event, kept.)
- C15 `r` → `s_0^{\rm ret}`: 10

**T1_alt_E2.tex** (6 lines changed of 32; line count unchanged)
- C14: `G_t` 1, `\mathcal I_t` 1, `\mathcal H_t` 1 (`\mathcal E_{\rm des}(q_n(M))` kept)
- C2/C3 `\vartheta` → `\theta`: 4; C4 `\sigma^2` → `v`: 3; C15 `r` → `s_0^{\rm ret}`: 2; C7 `d_j` → `\hat s_j`: 1

Total: 110 changed lines.

## Diff check (`python tr1_check.py`)

```
== T1_core: 302 source lines, 302 new lines (same count)
   changed lines: 53; lines differing beyond dictionary symbols: 0
== T1_contraction: 139 source lines, 139 new lines (same count)
   changed lines: 51; lines differing beyond dictionary symbols: 1
   l.101
     old: $X_S_S=\mathsf M_S\yr+\mathsf M_S^{1/2}e'$, $=(b_0s_y^2+s_y^2S/2)/\mathsf G$, where
     new: $X_S_S=\mathsf M_SC\yr+\mathsf M_S^{1/2}e'$, $=(b_0s_y^2+s_y^2S/2)/\mathsf G$, where
== T1_alt_E2: 32 source lines, 32 new lines (same count)
   changed lines: 6; lines differing beyond dictionary symbols: 0
TOTAL changed 110, residual 1
```
The one residual is an artefact of the checker: the new `C` is glued to the subscript in `\mathsf M_SC\yr` (from
`\mathsf M_SP^\perp_{\one}\yr`), so the checker's "bare C" pattern does not see it. It renders $\mathsf M_S C y^{\mathrm r}$
(TeX takes one token as subscript). No other difference.

## Places where the change forced a wording / layout edit

1. `T1_contraction.tex` l.101: `\sigma\mathsf M_S^{1/2}e'` → `\sqrt v\,\mathsf M_S^{1/2}e'` (the draw's s.d. is now $\sqrt v$; `\,` added for spacing).
2. TeX spacing only: a space after a control word where the new symbol is a letter: `\mid v` (core l.262),
   `\mid D_n` (contraction l.92, l.103). No prose word changed anywhere.

## Compilation (`measure.py`)

`python Theory_work/Dept/short/t1/tex/measure.py [tex_wp/_shim.tex] tex_wp/<file>.tex`, run 23:40–23:47 CST:

| unit | without shim | with `_shim.tex` | source in `tex/` (with shim) |
|---|---|---|---|
| `T1_core` | 5 pp, **2 errors** (`definition` environment undefined: the known preamble gap) | **5 pp, 0 errors**, 19 undef. refs | 5 pp, 0 errors, 19 undef. refs |
| `T1_contraction` | 3 pp, 0 errors, 12 undef. refs | 3 pp, 0 errors, 12 | 3 pp, 0 errors, 12 |
| `T1_alt_E2` | 1 p, 0 errors, 4 undef. refs | 1 p, 0 errors, 4 | 1 p, 0 errors, 4 |

Same page counts and same numbers of undefined references as the sources (all to labels outside the units). The new
macros used (`\Ps`, `\mathcal Z`, `\mathcal L`, `\mathcal T`, `\mathcal I`, `\tilde y`, `\hat s_j`) compile.
Sources re-checked at 23:47 CST: md5 unchanged, so no re-application was needed.

## Ambiguities / things for the checker

1. **Comments not transliterated.** `T1_alt_E2.tex` l.1–14 (and the one-line headers) are TeX comments written in ASCII
   with the legacy names (`E^tr_t`, `E_des`, `sz`, `d_tr`); left unchanged, since comments do not render. If the joint cell
   wants them updated: `E^tr_t` → `T_{1,t}`, `sz` → `s_0`.
2. **Parentheses on complements.** `(\mathcal E^{\rm tr}_t)^c` became `(\mathcal T_{1,t})^c`, `(\mathcal E^{\rm if}_t)^c`
   became `(G_t)^c`; `T1_thm1.tex` writes `\mathcal T_{1,t}^c`, `G_t^c`. Removing the parentheses is typographic, not a
   symbol change, so I did not do it.
3. **(G1)–(G3) in the core** keep their item letters (brief), although the event they define is now $\mathcal Z_t$ (C16).
4. **$S_0$, $s_0$ inside the core** = support/size of the abstract fixed design's $\theta^*$; in the application they are
   $S_0^{\rm ret}$, $s_0^{\rm ret}$ (the contraction says so). See SYMBOLS_FINAL §4.1.
5. **`\bar a_n` kept** although WP-A2 calls it $\nu$ (brief's keep list). SYMBOLS_FINAL §4.2.
6. **Label `def:B-fd`.** `T1_contraction.tex` l.50 cites `Definition~\ref{def:B-fd}` while `T1_core.tex` defines
   `T1s:def-fd` (T1_core.notes.md item 1, an open redirect). Not a symbol: untouched.
7. **Lemma B-hell** (in `T1_scale_hell.tex`, not mine) is stated with $\sigma^2$ of $f_{S,\vartheta,\sigma^2}$; under the
   dictionary it becomes $f_{S,\theta,v}$ and $(v/\sigma_\dagger^2-1)^2$, which matches the $(v-1)^2$ now used in the
   contraction and alt_E2. Whoever transliterates `T1_scale_hell.tex` must apply C4 there in the same way.
8. **`tex/WRITER_RULES.md` rule 7** asks for $r$ (retained) and $k$ (population). Per the brief and `T1_thm1.tex` the
   target is $s_0^{\rm ret}$ and $s_0$; so $r\to s_0^{\rm ret}$ and no $k$ appears (SYMBOLS_FINAL §4.4).
