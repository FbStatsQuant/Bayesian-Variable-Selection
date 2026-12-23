# D5 same-proof cuts — `T1_thm1` and `T1_contraction`, both versions (writer W2, 2026-12-09)

Source of the cuts: `D5_PLAN.md` §2 rows 1–4 and 8–10 (= `audit/ASTRA_CPB_review.md` §D, rows T1_thm1 and
T1_contraction). Base: HEAD `e75dcfe4` (the lead's gate fixes of `O1a/fixes_gate.py` already in). The four thm1 cuts are
applied by one script, `tex_wp/d5_thm1_cuts.py`, with the same replacement pairs to both versions (each pair matched
exactly once in each file). No event, constant, label, item letter or union-bound term changes.

## Lines before → after

| File | Before | After |
|---|---|---|
| `tex_wp/T1_thm1.tex` (checked, with $\mathcal T_{1,t}$) | 224 | 215 |
| `tex_wp/O1a/T1_thm1.tex` | 227 | 218 |
| `tex_wp/T1_contraction.tex` (checked) | 140 | 138 |
| `tex_wp/O1a/T1_contraction.tex` | 117 | 116 |

## The cuts

| Row | File(s) | Before (HEAD lines; checked / O1a) | After (lines; checked / O1a) | What went | Where the content still is |
|---|---|---|---|---|---|
| 1 | both thm1 | 9–12 / 9–12 (4 lines) | 9–10 / 9–10 | the roadmap sentence naming the complements and the corollary sections | the opening keeps reduction, level $t=M\log n/C_\star^2$, design event, one union bound; the sections are announced by their headings |
| 2 | both thm1 | Step 3, 101–104 / 104–107; Step 5, 132 and 139 / 135 and 142 | 99–101 / 102–104; 129; 136 | Step 3 no longer restates $C_\star\sqrt{t/n}=\epsilon_n$, $C'_\star t/\log n=C_1M$, nor "$e^{-c_\star t}=n^{-2c_HM}\le n^{-c_HM}$"; Step 5 no longer restates "$e^{-t/2}=n^{-2c_HM}$" after the union bound | `A1:eq:arith` (l.71–75, unchanged), cited in Step 3 ("By~\eqref{A1:eq:arith}, $B_n$ is the set of display …") and at the first use in Step 5 ("$\Pi(B_n\mid D_n)\le e^{-t/2}=n^{-2c_HM}\le n^{-c_HM}$ by~\eqref{A1:eq:arith}") |
| 3 | both thm1 | `T1s:density` 155–167 / 158–170 (two displayed bounds, 3-line proof) | 151–160 / 154–163 | the two displays become one quantified sentence: each $B\in\{\{d_H(f,f^*)>\epsilon_n\},\{\abs S>s_0+C_1M\}\}$, $\Ps[\Pi(B\mid D_n)>n^{-c_HM}]\le n^{-c_HM}$ | same content: each clause, same $c_H$, $M_0$, $C_1$, $n_0(M)$, same failure convention, exceptional sets inside $\AoneF_n$; proof: $B\subseteq B_n$ and Section `A1:sec:proof`. Label `T1s:density` kept |
| 4 | both thm1 | Corollary 2(i), items 2(d) and 3: 214–215, 219–223 / 217–218, 222–226 | 206–207, 211–214 / 209–210, 214–217 | item 2(d) in one line; item 3 no longer repeats "its $f^*$ is $f_0$, its $S_0$ is $\SzC$, its posterior is $\Pi(\cdot\mid\DnC)$" | item 2(b) (true law $f_0$, support $\SzC$) and 2(d) (the candidate posterior), now cited in item 3 as "By item 2(b), (d)"; $c_H$, $M_0$, $C_1$, $C_q$ at $s_\Cc$, $n_0(M)$ from the candidate onset, dependence of $C_1$: all kept |
| 8 | both contraction | proof's first paragraph: checked 80–81, O1a 45–46 | checked 80–81, O1a 45–46 | the proof no longer restates the range $n\ge n_X$, $M_X\log n\le t\le\sqrt n$ and "then $t\ge16$" | the statement (range $M_{\rm ct}\log n\le t\le\sqrt n$ with $M_{\rm ct}=M_X$, $n_{\rm ct}=n_X$; "On the range of $t$, $t\ge16$"); the proof says "Let $n$ and $t$ [and $q$] be as in the statement" |
| 9 | checked contraction only | pointwise paragraph 109–126 | 109–125 | B-hell(a) and the transfer bound are chained in one display ending at the Hellinger bound; the closing "Hence $d_H^2\le\ldots$ with $\eta_n^2\le C_Tt/n$" sentence goes | the display (l.117–120) gives $d_H^2(f,f^*)\le(v-1)^2+\bar\varepsilon^2/2+\norm{X_S\theta_S-\mu}^2/(2n)+\eta_n^2(d_{\rm tr},e^{-t})$; the $\eta_n^2$ calculation (l.121–125) is kept verbatim. The paragraph stays isolated; the next paragraph still uses only its conclusion |
| 10 | both contraction | probability bound: checked 135–139, O1a 101–105 | checked 134–137, O1a 101–104 | the closing "This proves (eq) with $c_{\rm ct}=\frac12$, and the statements on the four events" | the paragraph ends after the costs are summed ($\Ps\{\cdot\}+3e^{-t}+2e^{-t/2}\le\Ps\{\cdot\}+3e^{-t/2}$, resp. with $2e^{-t}$ in O1a); $c_{\rm ct}=\frac12$ is in the statement; the four events' bounds are proved where they are defined |

**Retained, as Astra's "retain" column asks:** `T1s:null` and its proof (conditional nullity, Fubini); the inclusion
$\AoneF_n\subseteq\mathcal G^c\cup\mathcal E^{+c}\cup\mathcal N$ and the actual terms of the union bound; ($\alpha$), ($\beta$); the
two identifiable candidate steps (items 2 and 3) and the measurable-preimage justification (item 2(d)); in the
contraction unit the finite-strata kernel (measurability paragraph), the conditional Fubini bound, the isolated
pointwise step, the two support sizes. Labels `T1s:null`, `T1s:density`, `A1:eq:arith`, `A1:eq:consts`, `A1:lem:uniq`
unchanged. No cut was declined: none touched an event or a constant.

## The two versions still differ only in the O1a passages

**`T1_thm1`.** `diff tex_wp/T1_thm1.tex tex_wp/O1a/T1_thm1.tex` has the same seven hunks before and after the cuts
(conventions *Events*; Step 2; Step 3 last sentence; Step 5 $\mathcal G$; Step 5 inclusion sentence; union display;
"$3e^{-t}$" vs "$2e^{-t}$"). Comparing the `<`/`>` lines of the old diff with those of the new diff, the only differences
are the two hunks that contain a shared cut: Step 3 (the shared removal of "Also $e^{-c_\star t}=\ldots$") and the
union-bound sentence (the shared removal of ", and $e^{-t/2}=n^{-2c_HM}$"). Both sides of those hunks lost the same
words; the O1a-specific words are untouched.

**`T1_contraction`.** `diff` (ignoring the CRLF line ends of the checked file) gives hunks only at O1a passages: the
transfer lemma (checked 1–42) vs the O1a header (1–2); the setting (variances, $\zeta$, $\mathcal E_{\rm des}$); the
statement (the $q$ condition, $G_t$ before the display, the remainder); the second event and the good-event clause; the
first proof paragraph ($d_{\rm tr}$, $\mathcal T_{1,t}$ vs the Borel event $\mathcal E_{\rm des}(q)$); the pointwise
paragraph (including row 9, checked only); the good-event bound ($=C_{\rm ct}^2$ vs $\le C_{\rm ct}^2$, $C_T\ge0$); the
probability bound ($\mathcal T_{1,t}$, $3e^{-t}$ vs $\mathcal E_{\rm des}(q)$, $2e^{-t}$); the remark `T1s:rem-sm`. The
fixed-design paragraph and the measurability paragraph are identical in the two versions.

## Compile (`tex/measure.py`, `tex_wp/_shim.tex` first)
| File | Pages | Errors | Overfull | Undefined refs (outside the unit) |
|---|---|---|---|---|
| `T1_thm1.tex` | 4 | 0 | 0 | 41 |
| `O1a/T1_thm1.tex` | 4 | 0 | 0 | 42 |
| `T1_contraction.tex` | 3 | 0 | 0 | 13 |
| `O1a/T1_contraction.tex` | 2 | 0 | 0 | 17 |
