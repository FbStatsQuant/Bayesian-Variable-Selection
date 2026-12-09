# NOT: overlap audit of §A.1 (A0a/A0b vs main text; A0d vs A0i) and path labels for A0g, A0h

Agent NOT, Team T1. Branch `dept/theory-t1-short`, HEAD `d7812ff2` at the time of reading (no tracked file edited by me; only this report is new). Paths are under `Manuscript/jrssb_draft/` unless stated. Line numbers are those of the current `.tex` files. Page numbers come from `main.pdf` (built 2026-12-08 21:37; pdftotext page map): §A.1 = pp 47–102 (A0a pp 47–51; A0b+A0c pp 51–59, the four notation tables pp 52–55; A0d pp 59–63; A0e pp 63–68; A0f pp 68–71; A0g pp 71–75; A0h pp 75–85; A0i pp 85–103). Text density ≈ 61 source lines/page; the notation tables ≈ 36 lines/page. Scripts (label/ref matrix, symbol-use grep, structure lister) are in the session scratchpad `…\scratchpad\{refs,matrix,notuse,struct}.py`; they parse every `\label`/`\ref` in `appendix/*.tex`, `sections/*.tex`, `main.tex`.

## 0. Four findings that change the plan (read first)

1. **Theorem 2's proof (`A2_thm2.tex`, 820 lines) cites nothing in §A.1.** The label/ref matrix shows `A2 → {04_main_results: 3 refs}` and no `A0*` label at all; A2 re-proves the closed form, invariance, design event and fixed-design core with its own `A2:` labels (A2:31: "Every lemma is proved here"). So the charter's "both rely on the shared §A.1" is false for the current draft: the SHARED set is empty. Theorem 3 (`A3`) uses one A0 label (`lem:B-post`, A3:109). Theorems 4 and 5 (`A6`, `A7`) use none.
2. **No theorem, corollary or main-text section ever refers to the five "older propositions".** `thm:th-dist`, `thm:th-select`, `thm:th-mis`, `cor:th-many`, `cor:th-fixed` are cited only inside §A.1 (A0_preliminaries, A0a–A0h). See §3(b). They are legacy ports, superseded by Theorems 1–3 and Corollaries 1–2.
3. **The legacy chain is large and dead.** A0f (216), A0g (191), A0h (643) plus their private inputs (A0d:160–209, A0e:214–259 and 260–288, A0i:815–1109) ≈ 1,800 lines ≈ 30 of the 56 pages of §A.1 are used by no theorem; the only live exceptions are `lem:B-pop` and `lem:B-red`, each of which already has a twin in A3 (§3). See §4.
4. **Notation clash between A1 and the rest.** A1:28–35, 80–95 call the response-scale coefficient $\theta$ ($\theta^*=D_x\beta^*$) and the standardised one $\vartheta$; A0b (Table 1 row 46; "three scales" table A0b:149–157), main text §2 (02:72–78, 102–105) and A0d/A0i use the opposite roles ($\theta_S,v$ standardised; $\vartheta_S:=s_y\theta_S$, $\sigma^2=s_y^2v$ on the response scale; `\vartheta` 37× in A0i, `\theta` 12× vs `\vartheta` 1× in A1). Also: main text uses `y`, `\bar y` for the raw response, A0 uses `\yr`, `\bar y^{\mathrm r}` and uses `y` for the standardised response (A0b:36); main text `C_*(k,A)` (04:51) is `C_{\rm fd}(k,A)` in A0d:166 and A0b:71; main text `Q_S`, `D_S` are `\SSq_S`, `\mathsf D_S` in A0. A rewrite must fix one convention.

## 1. Part 1: notation and setting duplicated

### 1.1 A0a (`A0a_setting.tex`, 245 lines, ≈4.0 pp) against the main text

Verdict: **E** = identical or equivalent up to symbol names; **D** = different in a way that matters.

| A0a lines | content | main-text / other twin | verdict | proposal |
|---|---|---|---|---|
| 9–13 | roadmap of the five propositions | A0_preliminaries:19–35 (a second roadmap of the same) | E | delete one (both die with the legacy chain) |
| 15–31 | generic $(x,\yr)$, $p$ raw, "fixed" constants, truth (eq `th-truth`), $P_x$, $\zeta_j$, $b_j$, $\bbmin$ | 02:16–33, eqs `truth`, `beff` | E (A0a drops "$\varepsilon$ independent of $x$", main has it) | delete; one clause "raw quantities carry the superscript r" |
| 33–40 | original units, $\Pin{\cdot}$, `PIP/HPM/MPM` | 02:102–109, 134, 139–141 | E | delete, refer to §2 |
| 41–50 | fitted density, eq `th-dens` | 02:165–171 eq `dens` | E ($\bar y^{\mathrm r}$ vs $\bar y$) | keep only the superscript convention |
| 50–54 | Hellinger, eq `th-hell` | 02:172–176 | identical | delete |
| 55–57 | rates $r_n,\epsilon_n$ | 02:34–38 (`rates`, adds $t_{n,p}$) | identical | delete |
| 59–67 | sparse sets, $n_c$, "each result uses one window", thresholds | 03:54–57 (A4/A5 preamble); B_assumptions:198–201; A0b:173–177; A1:169–178 | E (stated 4×) | keep once, in 03 |
| 69–71 | exceptional data sets / proof domain | 02:156–160; A0b:165–171; A0f:47–64; A0g:28–31; A1:26–27,42–44 | E (stated 6×) | keep once (02:156–160) + one proof-domain sentence in A1 |
| 75–87 | Prop `th-dist` | 04:23–34 Thm 1 | **D**: Thm 1 adds the size clause $\abs S>\sz+C_1M$ and $C_1$; `th-dist` is strictly weaker | OFF |
| 91–106 | $j_0$, A7′(a),(b) in prose; Remark `th-floor` | 03:106–123; B_assumptions:220–223 (same checkable form $(2A+2)s+2$) | E | delete (Remark `th-floor`: no ref anywhere) |
| 108–127 | Prop `th-select` | 04:60–92 Thm 2 | E core; Thm 2 adds $\Es\{1-\Pin{\Sz}\}\le C_Er_n$, $\Ps(\HPM=\MPM=\Sz)\ge1-2C_Er_n$ | OFF |
| 129–145 | Remark `th-thresholds` ($C_q$, $n_\beta$, meaning of $\OP$) | 04:87–91 ("Meaning of $\OP$ …") | E | OFF (refs: A0a, A0b:68,73, A0c:296, A0d:209, A0g, A0h:558, A0i:1074 — all A0-internal) |
| 147–150 | rate lower bound $1-\Pin{\Sz}\ge1/(1+\sqrt{n+1})$ | `prop:B-lb` A0d:205–209; A2 Part D has its own complement | E | OFF ("no proof uses it", A0d:209) |
| 152–160 | Prop `th-fixed` | 04:108–113 Cor 1 (main text is more explicit, gives $n^*$) | E | OFF |
| 162–181 | pseudo-true objects, eq `th-pseudo` | 02:181–202, eq `pseudo` | E | delete |
| 183–189, 205–211 | A8, A9′, A10 in prose | 03:148–156, 167–171, 182–184 | E | delete |
| 190–203 | Prop `th-mis` | 04:133–147 Thm 3 | E | OFF |
| 213–233 | Prop `cor:th-many` | 04:167–225 Cor 2 | E (main adds explicit $J^{\mathcal C}_n$, size clause (i)) | OFF |
| 235–245 | inheritance of A4–A6 to the candidate problem; $C_\beta$ lower bound needed | B_assumptions:192–196; `lem:B-red(e)` A0h:509–514; A3:592–597 (A3:R(f)); `prop:B-Cbeta` B_assumptions:242 | E (stated 4×) | OFF |

Labels used from outside A0a: **none** (A1–A7, B, B2, sections never `\ref` an A0a label). Inside the appendix: `eq:th-dens` (A0c:135,159,203; A0i:796; A0h:93) and `sec:theory-setting` (A0c:46; A0h:74,95,504,521; A0b many) — all redirectable to 02 `eq:dens` / §2.

**Estimate A0a.** (S1) keep the legacy propositions, delete only the setting duplicates (rows 15–71, 91–106, 129–145 partly, 162–211): ≈ 90 lines ≈ 1.5 p. (S2) legacy chain removed (see §4): A0a collapses to a ≤12-line "Conventions" paragraph (superscript r for raw quantities, proof domain $\mathcal P_n$, thresholds point to 03:54–57): saves ≈ 233 lines ≈ 3.7 p.

### 1.2 A0b (`A0b_notation.tex`, 177 lines, ≈4 pp: 3.3 pp of tables, 0.6 pp text)

* Lines 5–16: "Notation" paragraph; says symbols "used in one proof only … are not listed" but the tables list dozens (below). Lines 144–171: three-scales table and `coded quantities` = 02:102–105 + A1:28–31; proof domain 165–171 = A0a:69–71 = A0f:47–64 = A1:26–27; thresholds 173–177 = A0a:59–67 = 03:54–57.
* Table 1 (rows 25–52, 28 rows) is an index of §2 symbols whose "Defined in" column points to 02 or A0a; Table 2 (rows 64–74, 11 rows) points to A0a/04 (and `rem:th-thresholds`). Both are pure index of the main text.
* Rows whose symbols occur in **no** proof outside the legacy chain (symbol-use grep over A0c–A7; hits in A2/A3 for $J_n$, $K_\varepsilon$, $n'_\varepsilon$, $\underline b$ are those files' own definitions):
  * only A0h: Table 3 rows 86–91, Table 4 rows 137–139 ($\mathcal C,p_{\mathcal C},\Dn^{\mathcal C},\Pi(\cdot\mid\Dn^{\mathcal C}),\alpha_{\mathcal C},\beta^{\mathcal C},\Sz^{\mathcal C},f_0$ (also A1–A6), $s_{\mathcal C},b^{\mathcal C}_j,\mu_x,\Sigma,c_{xy},\sigma_y^2,\Upsilon,\sigma^2_S,\rho^2_S,\hat\Sigma,\hat c_{xy},Y_c,\mathrm{RSS}_S,\check X_S,u,U,\mathcal B_0,\mathcal B_1,\mathsf V$); row 91 ($O,\gamma,\alpha_O,\varepsilon_O,\tau^2$): $\varepsilon_O$ occurs nowhere;
  * only A0g: rows 99–100 ($M^{\rm sel}_E,c_\beta$), 125–126 ($\mathcal X_n,\mathbf c,\delta^{\rm inc},\delta^{\rm ex},K_\eta,N_\eta$), 129 ($\delta^{(a)}_n,\delta^{(b)}_n$), 92 ($\mathcal P_n$: A0f, A0g);
  * only A0f: row 128 ($\mathrm{Bad}_t,\mathcal F_n,\mathcal E^{\rm const}$), row 122 `good`;
  * only A0i: rows 133–136 ($\bar a_n,\mathsf e,\mathsf y,\hat b,\mathsf Q_S,\mathsf q(S),\mathsf M^{(c)}_T,\mathsf m_c,\mathsf C_n,\mathsf n_{S,v},\mathrm{ig}_c,\mathsf f$), 130–131 ($n_{\rm E},C_{\rm E},n_{\rm s},n_{\rm fd}$: used by A0g/A0i only).
* Nothing in A1 depends on A0b: A1 has its own conventions (A1:21–45) and cites no A0b label (only `sec:B-notation` from A0e:13, A0f:49,58, A0h:88, A0i:6).

**Estimate A0b.** Keep a ≈ 30-row index of the symbols that A0c–A0e, A0i and A1 share and that §2 does not define (Table 4 rows 115–124, 127, 132; the three-scales table; $q_n,\mathcal E$ events, $c_1,c_2,g_0,c_D$): tables 125 → ≈ 55 lines (−70), text 144–177 and 5–16 → ≈ 14 lines (−30). **Saves ≈ 100 lines ≈ 2.3 p** (S1 or S2; with the legacy chain removed the surviving index is the same size).

**Total A0a+A0b (8.0 pp, 422 lines):** S1 ≈ 190 lines ≈ **3.8 p**; S2 ≈ 333 lines ≈ **6.1 p**. No clarity loss: every deleted statement has an identical twin in §2/§3 (table above).

### 1.3 Repeats inside the appendix (definitions stated more than once)

| definition | first / canonical | repeats (file:lines) | note |
|---|---|---|---|
| "defined posterior", proof domain $\mathcal P_n$, failure convention | 02:54–55,156–160 | A0a:69–71; A0b:165–171; A0f:47–64; A0g:28–31; A1:26–27,42–44 | 6 copies; keep 02 + one sentence in A1 |
| three scales $(\theta_S,v)\to(\vartheta_S,\sigma^2)\to(\beta,\sigma^2)$ | 02:102–105 | A0b:144–157; A1:28–31 (with $\theta,\vartheta$ swapped, finding 4); A0h:86–90; A0i:450 (core lemma on the response scale), 805–814 | unify |
| design events $\mathcal E_1,\mathcal E_2,\mathcal E_{\rm des},\mathcal E_0,\mathcal E^+_{\rm des}$, $c_1,c_2,g_0$ | A0d:75–95 | A0e:3–5 (pointer); A0f:65–70 ($\mathcal E^M_{\rm des}$); A0b Table 3 row 94–95; A1:68–77 (I-3), 293–299 (Step 4 restates hypotheses) | A1 restates the whole statement |
| conditions (E),(C),(ND) of a fixed design | A0d:48–65 | A0e:40–56 ((iv),(v) restate them for the random design); A0f:65–80 ($\mathcal E^{\rm if}_t$); A1:81–86,99,299–310 (Step 4 re-verifies the same three) | the verification A1:299–310 = A0e:40–56 = A0d `prop:B-conc` (e),(f) |
| contraction bound `prop:B-contract` and its four events | A0d:130–153 | A0f:11–27 ((R-a)–(R-d)), 65–80; A0i:732–748; A1:90–126 (I-4); A0b rows 122–123 | stated 5× |
| constants $C_T=4[34(A+7)+8]$, $C'_{\rm ct}=33$, $C_{\rm ct}=(C_X^2+C_X/2+1+C_T)^{1/2}$ | A0d:140–141 | A0i:787,794; A1:110,124–126,157; A0b row 132 | 4× |
| $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$, $n_R$, $\bar n_0/n_0^{\rm A}$ | A1:152–173 | A0f:28–46 (same construction; `eq:B-D-constants`) | A0f is the legacy twin of A1's assembly |
| $C_{\rm sel},c_0,C_{\rm fd}$ (eq `B-csel`) | 04:49–55 (as $C_*$) | A0d:164–170; A0b row 71; A0e:222–259 (numerical remark `rem:B-csel`, ref only from A0d:175); A0i:841–843 | 4× |
| scale reduction (`lem:B-scale`) | A0c:141–212 | A1:51–60 (I-1); A0f:23–27; A0g:17–31 (Step 0); A0i:805–814; A2 `A2:invariance` (own proof) | A2 vs A0c is a cross-team duplicate (T2) |
| window `lem:B-window` | A0c:292–315 | A1:62–66 (I-2) | one paragraph restatement |
| closed form of the posterior / `lem:B-score` | 02:111–135 | A0c:48–127; A2 Part A (own); B_assumptions:13–25; A0i:821–840 (`eq:B-fd-ratio`); A1:476–484 | 5 derivations (A2 Part A ≈ 3 pp is T2's) |
| Lemma `B-des` | A0d `prop:B-conc` 97–121 | A0e:18–89 restates (P),(P⁺),(i)–(v) and the proof is a list of one-line pointers to `prop:B-conc` (A0e:57–89) | fold `B-des` into `B-conc`: ≈ 60 lines ≈ 1 p (design events are ON-T1) |
| A1 §A.2.1 "Conventions" and §A.2.2 "Results used" | — | A1:21–45 and 47–150 (≈ 130 lines ≈ 2 pp) restate A0c/A0d/A0e/A0f lemma statements "as used" (I-1…I-6), several as cross-checks "only" (A1:132–145, `lem:B-D-exc`(c2),(c3)) | replace by citations with the one output used each: ≈ 60–70 lines ≈ 1 p |

Not used in A1 (cited in A1 but explicitly "cross-checks only, not premises"): `lem:B-D-exc`(c2),(c3) (A1:132–145,160,290,323,345). Its (a),(b) are re-proved at A1:302 and trivially (constant $y$ is null). So A0f (216 lines, 3 pp) is a legacy twin of A1 Steps 0–5: see §4.

## 2. Part 2: A0d (statements, 209 lines) vs A0i (proofs, 1,109 lines)

| A0d lines | A0i lines | overlap | removed by merging? |
|---|---|---|---|
| 3–16 intro, "results are used as follows" | 3–16 intro ("proves … in this order"; "Auxiliary lemmas") | two roadmaps of the same eleven items; A0d:6–7 says why the split exists ("statements first so that §design–§proof-S read without interruption") — moot once A0g/A0h go | yes, ≈ 25 lines → 8 |
| 18–24 fixed design $(X,\vartheta^*)$, $\Pi_{X,\vartheta^*,e}$ | 821–840 "Notation of the proof" (re-introduces $\Pi:=\Pi_{X,\vartheta^*,e}$, $P_S$, $e$), 408–441 constants | 5–8 lines of setting repeated | yes, ≈ 8 lines |
| 26–46 `def:B-msharp`, `prop:B-cutoff` | 190–202 proof (one display, 13 lines) | no repeat; statement+proof adjacent after merge | layout only |
| 48–73 `def:B-fd`, $J^{\rm samp}$, $m_n(t)$ | — | definitions, needed before A0e/A0f/A1; stay | none |
| 75–95 design events | 203–207 ("Throughout $\zeta_{ij}$ …"), eq `B-aux-zeta` | ≈ 5 lines | yes, ≈ 5 lines |
| 97–121 `prop:B-conc` (a)–(g) | 203–401 proof (199 lines) | no repeat inside; but A0e:18–56 restates the whole statement (above) | yes, ≈ 60 lines via folding `B-des` |
| 123–128 setting of the contraction bound | 733–748 "The case of unit noise" (re-states $\sigs^2=1$, $j_t$, $d_{\rm tr}$, the four events, $\mathcal E^{\rm if}_t$ …) | ≈ 12 lines | yes, ≈ 12 lines |
| 130–154 `prop:B-contract` incl. 144–153 bullets (four events) | 732–814 proof re-defines each event and re-derives $C_T$, $C_{\rm ct}$, $C'_{\rm ct}=33$ | the 10-line bullet list and 3 constant lines are repeated | yes, ≈ 15 lines |
| 156–158 remark on $\mathcal E^{\rm int}_t$ | 735–738 | repeated | yes, 3 lines |
| 160–176 setting of fixed-design selection, eq `B-csel` | 821–843 "Notation of the proof", "Constants" ($j_0$, $C_{\rm fd}$, $c_0$ "as in eq `B-csel`") | ≈ 10 lines | yes, ≈ 10 lines (**but dead, §4**) |
| 178–190 `prop:B-fd` (a),(b) + $K_\eta,N_\eta$ | 862–872 `lem:B-aux-fd`(i),(ii) = same claims at each $n$; 1066–1080 proof of `prop:B-fd` (Markov; 15 lines) | `B-fd` ≡ `B-aux-fd` + Markov | yes ≈ 30 lines (state the lemma once) (**dead, §4**) |
| 192–200 `prop:B-fd-exp` | 1081–1086 proof = "take $n_{\rm E}:=n_{\rm fd}$ … is (ii)" | 6-line proof of a restatement | yes (**dead**) |
| 202–203 remark on $J=\emptyset$ | — | — | — |
| 205–209 `prop:B-lb` ("no proof uses it") | 1087–1109 proof | statement + remark 209 | OFF (**dead**; A2 has its own lower-bound complement) |

* `paragraph` narration, A0d: 3–16, 38–39, 67, 123–128, 156–158, 160–176, 202–203, 209 (≈ 60 lines); A0i: 3–16, 402–407, 815–820 (≈ 30 lines). No `remarkA` environments in either file.
* **Merged layout** (each statement directly followed by its proof; order: definitions A0d:18–96 → aux lemmas A0i:12–189 → `B-cutoff` → `B-conc` → `B-contract` with `B-core`/`B-transfer`) **removes ≈ 90–110 lines ≈ 1.5–1.8 p** from the live part (T1 path: `def:B-fd`, `def:B-msharp`, `B-conc`, `B-contract`, aux lemmas); adding the fold of `lem:B-des` into `prop:B-conc` ≈ 60 lines ≈ 1 p. Merge condition: A0e/A0f/A1 need the definitions and statements of `B-fd`, `B-conc`, `B-contract` before their own text; keep A0d:18–96 (79 lines) in place and move only statements+proofs.
* Dead tail of this pair (goes with A0g, not counted in the merge): A0d:160–209 (50) + A0i:815–1109 (295) + A0e:260–288 (29) ≈ 374 lines ≈ 6 pp. Verified by the ref matrix: `prop:B-fd`, `prop:B-fd-exp`, `prop:B-lb`, `lem:B-aux-fd`, `lem:B-unif` are referenced only from A0g, A0e:225,285, A0d, A0i, A0b.

## 3. Part 3: A0g, A0h

All reference lists are by `\ref{label}` over the whole draft (sections, appendix, main.tex). "A0-int." = inside `A0*.tex` only.

### 3.1 A0g (`A0g_proof_S.tex`, 191 lines ≈ 3.6 pp; pp 71–75)

| lines | item | referenced from | label |
|---|---|---|---|
| 1–15 | intro, plan | `sec:B-proof-S`: A0_prelim:28; A0a:150; A0b:69,95,129; A0d:6,15; A0e:246 (A0-int. only) | OFF |
| 16–137 | proof of Prop `th-select` (Steps 0–4; PIP/HPM/MPM paragraphs 127–137) | `thm:th-select`: A0-int. only | OFF (Theorem 2 is proved in A2 with no A0 input) |
| 138–148 | proof of Prop `th-fixed` | `cor:th-fixed`: A0_prelim:29; A0b:74; A0g:3,138 | OFF (A2 Part D proves Cor 1) |
| 149–191 | expectation paragraph + `prop:B-S-exp` | `prop:B-S-exp`: A0d:14 only; A0g:150 says "not used elsewhere" | OFF |

Outside the file: **no** reference from A1–A7, B, B2, main text. The inputs that only A0g uses (dead with it, §2): `prop:B-fd`, `-fd-exp`, `lem:B-aux-fd`, `lem:B-unif`, remark `rem:B-csel`. `lem:B-floor` (A0e:102–213) is also used by A4_cor2g_part1:726,760 (LATER: Cor 2G), so it stays.

### 3.2 A0h (`A0h_proof_M.tex`, 643 lines ≈ 9.7 pp; pp 75–85)

| lines | item | referenced from | label | twin elsewhere |
|---|---|---|---|---|
| 1–20 | intro | — | OFF | — |
| 21–101 | setting/notation under A8 (population, sample, posterior, `eq:B-M11/12/13`) | `eq:B-M1x`: A0h only; `sec:B-proof-M`: A0_prelim:28,32; A0a:13,203,245; A0b:14,137–139; A0c:289; A0i:7 | OFF | A3:16–81 (`A3:sec-conv`) |
| 102–147 | `lem:B-pop` (population LS) | **A5_cor3:21,32**; A0h-int. | **LATER (Cor 3)** | A3:153–202 `A3:M0` (same (a)–(e)); A5 can cite it |
| 149–176 | `lem:B-F1` (score bounds) | A0h only | OFF | A3:203–245 `A3:F1` |
| 178–230 | `lem:B-F2` (a.s. limits) + `rem:B-F2-event` | A0h only | OFF | A3:246–296 `A3:F2` |
| 231–260 | `lem:B-lil`, `rem:B-lil-raw` (no refs) | A0h only | OFF | A3 (LIL inside `A3:F2`/`A3:L`, A3:435) |
| 261–299 | proof `th-mis`(ii) | `thm:th-mis`: A0-int. | OFF | A3:297–328 (`A3:sec-ii`; PDF A.4.7) |
| 300–411 | proof `th-mis`(i), `rem:B-F2-all` (no refs) | — | OFF | A3:329–432 (`A3:sec-i`; A.4.8) |
| 412–478 | proof `th-mis`(iii) | — | OFF | A3:433–513 (`A3:sec-iii`; A.4.9) |
| 479–485 | `rem:B-M-moment` (no refs) | — | OFF | A3:514–568 (`A3:sec-setting`) and A3:776–  (`A3:sec-comm`) |
| 486–537 | **`lem:B-red`** (candidate problem) + proof | **A1_thm1:150, 435; A5_cor3:21, 607**; A0a:240; A0h:16,539 | see (a) | A3:569–658 `A3:R` ((o),(a)–(f)), A1:430–443 |
| 538–561 | proof `cor:th-many` | `cor:th-many`: A0-int. | OFF | A1:425–451 and A3:659–668, 687–751 |
| 562–643 | `lem:B-aux-below` (two candidates, $C_\beta<\sqrt2$) | A0_prelim:33; A0a:245; A0e:235; A0h:18 | OFF | A5:715–735+ `A5:SH` (stronger: also the $\sqrt{\log n/n}$ rate), B_assumptions:242–254 `prop:B-Cbeta` (its proof is "see A5:SH") |

Everything in A0h outside the three rows `lem:B-pop` and `lem:B-red` is referenced only inside A0h and (for `lem:B-aux-below`) A0 remarks.

**(a) What Corollary 2(i) needs from A0h.** Confirmed: the only A0h label cited by `A1_thm1.tex` is `lem:B-red`, at A1:150 ("(I-7) … Used in Section A.2.8") and A1:435 (item 2 of §A.2.8, "Proof of Corollary 2(i)", A1:425–451). It is lines **486–537 (52 lines)**. Strictly, even this is not a logical input: A1:430–443 re-derives parts (a)–(d) (A9′ ⇒ A1 for $(x_{\mathcal C},y)$, true density $f_0$, A10 = A2, $2\le\abs{\mathcal C}\le n^A$ = A3, posterior is the method's on candidate data and every event is a function of $\Dn^{\mathcal C}$), and the A0h proof of those parts is "A9′ word for word", "definitions" (A0h:518–521). Part (e) of `lem:B-red` (A4–A6 inherited, 509–514, 522–535) is not used by Cor 2(i), which *assumes* A4–A6 for the candidate problem (04:168–170). **Action (ON-T1): delete (I-7) (A1:150) and the citation at A1:435; nothing else of A0h is needed.** Uniqueness of the target (A1:430–434) is proved inline.

**(b) The older propositions: stated in the main text? cited by the theorems?** **No and no.** Zero references to `thm:th-dist`, `thm:th-select`, `thm:th-mis`, `cor:th-many`, `cor:th-fixed` exist in `sections/*.tex`, `main.tex`, `A1`–`A7`, `B_assumptions`, `B2_result_remarks`. Complete list (file:line):

* `thm:th-dist` (defined A0a:75): A0_preliminaries:22,26,29,32; A0a:12,219; A0b:70,99,128,176; A0c:289; A0d:3,5,12; A0e:14; A0f:3,32,48,57,59,131,133,136,215; A0h:17,505,541,542.
* `thm:th-select` (A0a:108): A0_preliminaries:27,29,32; A0a:133,154,157,226,228; A0b:72,99,177; A0c:314; A0d:3,5,13,176; A0e:15,223,233,240,246,256; A0g:3,11,16,145,149,154; A0h:17,505,547,551,556,582.
* `cor:th-fixed` (A0a:152): A0_preliminaries:29; A0b:74; A0g:3,138.
* `thm:th-mis` (A0a:190): A0_preliminaries:30 (×2); A0d:7; A0h:3,10,15,22,98,257,261,297,300,412.
* `cor:th-many` (A0a:213): A0_preliminaries:22,30,31,33; A0a:12; A0b:90; A0h:3,17,19,520,538,563,583.

The theorems are `thm:dist`, `thm:select`, `thm:mis`, `cor:fixed`, `cor:many`; their appendix proofs are A1, A2, A3 (own proofs, see §0). The old propositions are **superseded**: `th-dist` ⊊ Thm 1 (no size clause), `th-select`/`th-fixed` ⊆ Thm 2/Cor 1, `th-mis` ≡ Thm 3, `cor:th-many` ⊆ Cor 2. Their statements A0a:73–245 and their proofs A0f, A0g, A0h are labelled OFF for Theorem 1/Cor 2(i); for later results only `lem:B-pop`/`lem:B-red` matter (below). Lean mapping not checked (outside this task).

**(c) Could A0h's used material move to one later theorem's section?** Used material = `lem:B-pop` (A5_cor3:21,32) and `lem:B-red` (A1:150,435; A5_cor3:21,607). Only Cor 3 (A5) really needs them, and **A3 already contains both** as `A3:M0` (A3:155–204) and `A3:R` (A3:569–658), proved under the same hypotheses, with A3 placed before A5. So no relocation of mathematics is needed: delete A0h (643 lines ≈ 9.7 pp) and redirect:
  * A5_cor3:21,32 `lem:B-pop(a),(b)` → `A3:M0(a),(b)` (A5:21 is under A9′ as well as A8: `A3:R(o)` A3:598–601 says M0(a) for $S=\mathcal C$ needs only nonsingular $\Var(x_{\mathcal C})$ and finite second moments; cite both);
  * A5_cor3:21,607 `lem:B-red(a)` → `A3:R(a)` (or "A9′ is A1 for the candidate data");
  * A1_thm1:150,435 → delete / inline (above);
  * A0a:240 (dies with A0a:73–245); A0a:245, A0e:235, A0_prelim:33 `lem:B-aux-below` → `prop:B-Cbeta` (B_assumptions:242) / `A5:SH` (A5:715);
  * `sec:B-proof-M` refs (A0b:14,137–139; A0c:289; A0i:7) die with the chain or are edited (A0c:289 mentions Section B-proof-M "uses" `lem:B-hell`; A0i:7 says "no result of … B-proof-M").
  If the owner prefers not to touch A3/A5 cross-refs now, the fallback is to keep `lem:B-pop` and `lem:B-red` (A0h:102–147, 486–537 ≈ 100 lines ≈ 1.6 pp) as a stub in A5's own section (LATER) — still removing ≈ 540 lines ≈ 8 p from the shared §A.1.

**Labels (final).**
* **A0g: OFF** for T1 and T2 (no theorem uses any of it; Thm 2's proof is self-contained). Remove with its private inputs. Savings ≈ 191 + 374 (inputs, §2) ≈ 565 lines ≈ 9 pp of §A.1, none touching T1's chain.
* **A0h: OFF for T1 except `lem:B-red`, which is not logically needed (ON-T1 = ∅); `lem:B-pop` and `lem:B-red` are LATER (Cor 3), already twinned in A3; the rest (≈ 540 lines) OFF.** Savings ≈ 540–590 lines ≈ 8.5–9 pp.

## 4. Spillover for the lead (not asked, but it moves the target)

| file | lines | status | evidence |
|---|---|---|---|
| A0f (`B-proof-D`, `lem:B-D-exc`, `prop:B-D-explicit`, `rem:B-D-as`) | 216 ≈ 3 p | OFF for T1; legacy twin of A1 Steps 0–5 (A0f:28–46 ≡ A1:152–173; A0f:11–27, 65–80 ≡ A1:90–126) | A1 cites `lem:B-D-exc` only at A1:34,107,128,141,160,290: items (a),(b) re-proved in A1, (c2),(c3) "cross-checks only" (A1:132); `rem:B-D-as` no ref; A1:412–423 reproves the a.s. form |
| A0g + inputs | ≈ 565 | OFF | §3.1, §2 |
| A0h | 643 (−100 if stub kept) | OFF/LATER | §3.2 |
| A0e `rem:B-floor-scope` (214–221, no ref), `rem:B-csel` (222–259, ref only A0d:175) | 46 | OFF | ref matrix |
| A0a:73–245 legacy statements | 173 | OFF | §1.1 |
| total legacy ≈ | **≈ 1,800 lines ≈ 30 of 56 pp** | | |

Remaining live §A.1 for T1 (direct A1 citations): A0c `lem:B-score, B-scale, B-hell, B-window`; A0d `def:B-fd, def:B-msharp, prop:B-conc, prop:B-contract`; A0e `lem:B-des`; A0i `B-aux-det, B-aux-prior, B-aux-core, B-aux-transfer, eq:B-aux-CX` (+ their own aux lemmas; transitive closure not computed here). `lem:B-post` is used by A3/A4 only, `lem:B-floor` and the aux lemmas `-chi,-tail,-ridge` by A4 only (LATER).

## 5. Open points
1. Page estimates are from the Dec 8 PDF; the numbered pages may shift by ±1 after edits. Lines are exact.
2. I did not check Lean for any of these items. Before deleting A0f–A0h the lead should check `Lean/CP1_thm1_size.md` for anything mapped to `lem:B-red`/`B-pop` (the A0h items) and to `prop:B-D-explicit`.
3. A3:109, A3:89 and A5:715–735 carry `\todo{import…}` / "cross-reference: Proposition SH, Appendix A.5" placeholders; the redirects in §3.2(c) must be made together with those.
4. The $\theta/\vartheta$ and `y`/`\yr` inversions (finding 4) are mechanical but touch ≈ 50 lines of A1 and every `\vartheta` of A0i; decide the convention before the rewrite.
