# Cor 2G (§A.5) step map, OLD → NEW (Phase 1B, Pod 1)

*Pointers updated for the r2 rebase (2026-12-09). The paper was rebased from `theory/p1b-cor2g` (base `aedc6e2a`, tip `7e1dbf97`) onto origin/main `70c94d056` as `theory/p1b-cor2g-r2`. SHA map old → new: `b38933d3` → `c8eb639f8` (C1), `dec0a492` → `5aceba002` (C1 fix), `d4a8c039` → `3a5fefe6f` (C2), `133f4bb1` → `facee96c7` (C3), `877ee3ee` → `393c1c6bd` (C3 fix); pod record `54d9797c5`, gate record `bcbf13689`. Old SHAs below are historical (reviews read those exact commits). Lean rewrite: `origin/lean/p1b-cor2g` `43efa33c6`.*

Base `aedc6e2a` → final paper (tip `theory/p1b-cor2g-r2`; the two .tex files are those of old `877ee3ee` = `393c1c6bd`, byte-identical to old `7e1dbf97`; before: HEAD `a6019c13`, paper = `133f4bb1`). Files: `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex`
(Part I, §0–§3) and `A4_cor2g_part2.tex` (Part II). Line numbers are physical TeX lines: base = `aedc6e2a`, new = final paper (Part I "new" lines shifted from the C3 numbers: +1 from line 228, +2 from line 378, the two lines of fix `877ee3ee` = `393c1c6bd`; Part II unchanged). Statement,
assumptions, signed remarks, printed constants and `Lean/` are untouched on the paper branch (`lock_check.sh` PASS). The rewritten Lean is on `origin/lean/p1b-cor2g` (tip `43efa33c6`, tag `lean-cor2g-short` pending); the frozen pre-rewrite tree is the tag `lean-cor2g-original`, which the "Lean" column names refer to for old declarations.

Commits: **C1** = `b38933d3` (= `c8eb639f8` after rebase) + `dec0a492` (= `5aceba002`) (zero-Lean P1–P6; `dec0a492` = Part II clarity fixes). **C2** = `d4a8c039` (= `3a5fefe6f`) (Part I route R1–R3).
**C3** = `133f4bb1` (= `facee96c7`) (paper-only tightening; every lemma/proposition statement byte-identical to C2, "C3 e#" = edit # of `W_TIGHTEN.md`).
Fates: KEPT / SHORTENED / MERGED / REPLACED / REMOVED / NEW. Lean impact: none, or **P1R** = Part I rewrite track (`LEAN_SKETCH_PART1.md`).
Sources: `W_PART1_ZEROLEAN.md`, `W_PART2_ZEROLEAN.md`, `W_TIGHTEN.md`, `LEAN_SKETCH_PART1.md` §1, `PLAN.md` §3–4, `HANDOFF.md`, the TeX.

## Part I (§0–§3)

| Old step (base lines) | New step (HEAD lines) | Fate | Commit | Lean |
|---|---|---|---|---|
| Opening: "Inputs" ¶, Symbols (18–25) | Symbols ¶ (18–21) | SHORTENED; A7′ clause assigned to I(ii)/I(ii)(b); "Inputs" ¶ and roadmap dropped | C1, C3 e1 | none |
| §0.1 reduction, (P0), (0.1) (26–41) | §0.1 (22–37) | KEPT | C1 (P1 wording) | none |
| §0.2 contrasts, (0.2), size cap (42–68) | §0.2 (38–62) | KEPT; $y_c,M_S,Q_S$ defined for constant $y$, $\ell$ only for $s_y>0$ (P6); cap stated for $p_{\rm ret}=p$, $s_y>0$ | C1, C3 e2 | none |
| §0.3 window, standing onset (69–72) | §0.3 (63–69) | SHORTENED; one onset $n_*$ uniform in $p\le n^A$, $s_0\le s$, allowed caps; per-result level ranges | C1, C3 e3 | none |
| §0.4 (D1)–(D11) (73–116) | §0.4 (70–102) | SHORTENED: (D1),(D2),(D3),(D4),(D5),(D7) cite `A2:smoother`, `A2:weights`, `A0t:weights`, `A2:slab`, `A2:summaries` (P2) | C1 | none |
| (D6) (99–102) | — | REMOVED (population-floor route replaces it) | C2 | P1R |
| §1.1 Lemma B (119–141) | §1.1 (105–124) | KEPT, $640c^4$ stays; (b) via `A2:scalar`(iv) | C1 | none |
| §1.2 Lemma E3, nets, whitened blocks (142–192) | §1.2 (125–184) | KEPT; **NEW** identity (1.1) `A4:eqOrth` $\|W_D\|^2=\|W_A\|^2+\|W_{D\mid A}\|^2$ | C2 | P1R (small, Tools) |
| "What the design event gives" (193–205) | (185–196) | SHORTENED; items cite Lemma B-des (iii),(v),(iv) | C1, C3 e4 | none |
| §1.3 Lemma SC (a) cumulant (206–226) | SC(a) (statement 199–212) | KEPT | — | none |
| SC(b) sharp tail + (LM) (227–265) | SC(b) plain net tail, one family, $\|W\|^2\le8\varkappa x$, prob. $1-5^de^{-x+\dots}$ | REPLACED; (LM) `A4:eqLM` REMOVED (R3) | C2 | P1R (`lemSC_net_tail`) |
| SC(c) truncated moment at power $\lambda$ | SC(c) at the critical power $1/\varkappa$, $2e^{24b^3R^3/\sqrt n}(4eR^2/d)^{d/2}$ | REPLACED (R1) | C2 | P1R (`lemSC_crit_mgf`) |
| Three SC proof environments | one proof (a)–(c) (213–243) | MERGED | C3 e5 | none |
| §1.4 Lemma PR (266–292) | §1.4 (244–270) | KEPT (R4 not adopted) | — | none |
| §2.1 constants (298–313) | §2.1 (275–288) | SHORTENED; $\lambda,\Gamma$ gone; **NEW** $C_W$, $C_{\mathfrak q}$ | C1, C2 | P1R |
| §2.2 sequences, $n_{\rm I}$ (a)–(f) (314–347) | §2.2 (289–317), conditions (a)–(e) | REPLACED: $\bar\varkappa_n,\omega_n,\lambda_2$ and (f) gone; **NEW** $\varrho_n,h_n,\varsigma_n,\mathfrak q_n$; $\varepsilon_3$ checked at $t=(\log n)^2$ | C1 (letters), C2 | P1R |
| §2.3 (S) two families, Lemma 2.1 ($9e^{-t}$), Lemma 2.2 (348–417) | §2.3 (318–400): (S) one family, Lemma 2.1 ($7e^{-t}$), Lemma 2.2, **NEW** (2.3) `A4:eq2.3` | RESTATED (R3); (E2′) range to $[1,(\log n)^2]$, (E5′) $\chi^2_J\le\|W_J\|^2+h_n$ | C2; proof of (N2′),(E5′) C3 e7 | P1R |
| §2.4 Steps 1–3, (2.2), Step 5 (418–462) | Lemma Sup (a),(b),(c) `A4:lemSup` (401–462); (2.2) kept with label | REPLACED (R1): one superset lemma, exact power $1/\varkappa$, weak floor $g_0$; also replaces old Lemmas 3.2, 3.3 | C2; e9–e11 C3 | P1R |
| §2.4 Step 4 non-supersets, Step 5 Markov (451–462) | "Sizes in $(d_t,\bar m]$" (463–476) | KEPT; Markov at $1/\varkappa$ with $\mathcal F_2=\{A_n\Upsilon_{j_1}\le e^{-t}\}$ | C2 | P1R |
| §2.5 far models (463–471) | §2.5 (477–485) | KEPT | — | none |
| §2.6 good models, (D9) (472–505) | §2.6 (486–520) | SHORTENED: (D9)(iii) by `A2:chisq`/Markov at $1/4$ | C1, C3 e12 | none |
| §2.7 Prop. in-sample core (506–515) | §2.7 `A4:propXw` (521–531) | KEPT (counts $7+1\le10$, $5e^{-t}$, $10e^{-t}$) | C2 | none |
| §2.8 window, (D8), proof of I(i) (516–547) | §2.8 (532–561) | SHORTENED; $n_0(M)$ inline | C1, C3 e13 | none |
| §3.1 constants, $c'$, $\varphi_0$, $\eta_n,\rho_n,\dots$, $n_{\rm II}$ (17 conditions) (552–602) | §3.1 (566–589), $n_{\rm II}$ = 5 conditions | REPLACED: 3 selection conditions (C1), then sequences removed, **NEW** $\rho_u$ (C2). $j_*,C_*,c_0^\varkappa,C_{\rm sel}$, 193.9 line unchanged | C1, C2 | P1R |
| §3.2 (G4′), (S1)–(S6), $J^{\rm samp}_n$, (3.1), Lemma 3.1 (603–669) | §3.2 (590–603), Lemma 3.1 `A4:lem3.1` ($7/n$, $\mathcal G_n=\mathcal E_{\log n}$) | REPLACED (R2,R3); (S1)–(S6), (F$_\lambda$), (G4′), (3.1) `A4:eq3.1` REMOVED; $J_n=S_0$ under A7′(b) kept | C2 | P1R |
| §3.3 Lemma 3.2 `lem3.2`, Lemma 3.3(a),(b),(c) `lem3.3` (670–719) | Lemma Sup (b),(c) | MERGED into Lemma Sup; 3.3(b) replaced by $\mathfrak q_n^\varkappa\le C_{\mathfrak q}r_{n,\varkappa}$ | C2 | P1R |
| §3.4 (U2),(U3) (720–756) | §3.3 Lemma U `A4:lemU` (604–652) | REPLACED (R2): population floor, one underfitting model; "Signal" paragraph; $U2,U3$ labels REMOVED | C2; e14, e15 C3 | P1R (`lemU`, `signal`) |
| Lemma 3.5 Assembling (757–778) | §3.4 Assembling `A4:lem3.5` (653–674) | RESTATED: $\kappa_n\to n^{-2}$ built in; tail exponent $s_0+(\varkappa-1)j_*$ | C2; e16 C3 | P1R |
| §3.5 proof of I(ii), (a), (b) (779–811) | §3.5 "The two bounds" (675–706) | SHORTENED; one $K_\varepsilon$ for inclusion and exact selection (no $c_w$) | C1, C2, C3 e17 | P1R (`Keps`, `ThetaEps` arity) |

## Part II (transfer, families, FJ, remark proofs, B-R2)

Lean impact: **none** on every row (`HANDOFF.md` §3: $C_p^{\rm FJ}$ and (FG) constants are instances of Lean's; Part II does not import Part1).

| Old step (base lines) | New step (HEAD lines) | Fate | Commit |
|---|---|---|---|
| Lemmas Ref, Meas, (K) (6–52) | same (6–52) | KEPT | — |
| Prop. Transfer `A4:propTransfer` (53–81) | (53–83) | KEPT + clarified: nonpositive $\chi'$, $\mathsf F$ in failure events, empty $J_n$ | C1 (+`dec0a492`) |
| Family prop., (FG) definition (82–106) | (84–108) | KEPT | — |
| Step 1 common kernel, Lemma Kernel, (A4.1) `A4:comp` (107–144) | (109–143) | KEPT; (A4.1) split described in words, label and bound kept | C3 e18 |
| Step 2 `lemDens` (145–170), Step 3 `lemLow`, `step3` (171–191) | Steps 2–3 `A4:lemRatio` (144–169), `A4:step2`, `A4:gam` | MERGED into the two halves of the ratio lemma; generic constants in $(k,C_0,c_0,a_0)$ | C1 |
| Step 4 `lemHoef` (192–201), `lemTail` (202–233) | `A4:lemTail` (170–195) | `lemHoef` REMOVED (Hoeffding cited at each use); `lemTail` KEPT as three paragraphs | C1 |
| Step 5 (234–245) | (196–205) | SHORTENED; same bound, covers zero reference probability | C1 |
| (FG-0), (FG-H) instances (246–271) | (206–231) | SHORTENED; generic constants | C1 |
| (FJ) Fourier bound, Steps (2a)–(2e), 3–5 (272–327) | (FJ) (232–266) | (2a) KEPT; (2b)–(2e) REPLACED by one step via Bobkov–Chistyakov (2014) Cor. 2, density $\le4eM_3$ (was $I_{\rm FJ}/(2\pi)^2$); Steps 3–5 call the ratio/tail lemmas | C1 |
| Remark 1 bridge: `lemSZ` (342), `lemSZK` (357), `propBridge` (370) (332–385) | `A4:bridge`, `A4:propBridge` (271–306) | `lemSZ`, `lemSZK` MERGED into the bridge proof (two cap arguments) | C1 |
| Remark 4 limits, fourth moment (386–433) | `A4:limits` (307–357) | SHORTENED; limsup at fixed $R$, then $R\to\infty$ | C1 (+`dec0a492`) |
| Remark 5 thresholds (434–436) | (358–360) | KEPT | — |
| "A bounded density is not enough", Student $t_3$ (437–450) | (361–368) | SHORTENED; one integral for the scaled density | C1 |
| Prop. B-R2(b),(c) `A4:counter`, `A4:score`, `A4:chimaxj` (451–512) | (369–427) | SHORTENED; rows → (1), columns via E3 at sparsity 2 → (2), score → (3); Mills-ratio check by one inequality (C3) | C1, C3 e19 |

## Labels (`\label{}` in the two files; `comm` of sorted sets, base vs HEAD)

Removed, 10: `A4:eq3.1`, `A4:eqLM`, `A4:lem3.2`, `A4:lem3.3` (C2); `A4:lemDens`, `A4:lemLow`, `A4:step3`, `A4:lemHoef`, `A4:lemSZ`, `A4:lemSZK` (C1).
New, 5: `A4:lemRatio` (C1); `A4:eq2.3`, `A4:eqOrth` (1.1), `A4:lemSup`, `A4:lemU` (C2).
No label added, removed or renamed in C3. Fact labels (`\AfourLab`, 39 → 28) removed: `A4:D6`, `A4:Flam`, `A4:G4p`, `A4:S1`–`A4:S6`, `A4:U2`, `A4:U3` (C2); none added.
`lock_check.sh`: no removed label is referenced outside the two files. Kept: `A4:propCounter` (cited from `B_assumptions.tex`), `A4:gam`, `A4:chimaxj`.

## Line counts (`git show <rev>:<path> | wc -l`)

| File | base `aedc6e2a` | C1 `dec0a492` (= `5aceba002`) | C2 `d4a8c039` (= `3a5fefe6f`) | C3 `133f4bb1` (= `facee96c7`) |
|---|---:|---:|---:|---:|
| `A4_cor2g_part1.tex` | 811 | 786 | 727 | 704 |
| `A4_cor2g_part2.tex` | 512 | 430 | 430 | 427 |
| Total | 1,323 | 1,216 | 1,157 | 1,131 |
| Step Δ | — | −107 | −59 | −26 |

Final (C3 + review fix `877ee3ee` = `393c1c6bd`; = the paper at `theory/p1b-cor2g-r2`): part1 706, part2 427, total **1,133** (−190 vs base); the fix adds 2 lines of proof prose (REVIEW_C3).
(`b38933d3` (= `c8eb639f8`) alone: 786 + 425 = 1,211; `dec0a492` adds 5 Part II lines of review fixes.)
Pages from the logs and `STATE.md`/`HANDOFF.md`: whole paper 190 → 189 (C1) → 188 (C2) → 187 (C3). §A.5: 22.33 → 19.96 pp (C2) → 19.12 pp (C3, pdftotext method of `W_TIGHTEN.md`, 20.00 → 19.12 like for like).

## Paper ↔ Lean correspondence: accepted differences (HQ, 2026-12-09)

Source: non-author gate `GATE_R2_B.md` (CORRESPONDS-WITH-NOTES, 0 blocking) against `origin/lean/p1b-cor2g` 43efa33c6.

- **SC(c):** paper proves by Gaussian shift + Tonelli + SC(a); Lean `lemSC_crit_mgf` derives the identical statement from `lemSC_trunc_mgf` (Route B). HQ accepted 2026-12-09 under the refined route rule (self-contained tool lemma; identical statement and constants 2, 24, 4e; same role; material saving). Optional Lean re-proof by the paper's route queued for Lean Phase 2.
- **N2, N3 (onset-only differences):** window onset $c_w+s+1$ (Lean) vs $c_w+s$ (paper); HPM/MPM step $K_\varepsilon r_{n,\varkappa}\le\tfrac14$ (Lean) vs $<\tfrac12$ (paper). Both sit inside existential thresholds; ACCEPTED.
