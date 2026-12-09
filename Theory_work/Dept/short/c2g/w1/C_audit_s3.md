# W1-C: audit of Cor 2G Part I §3 (selection under the size-capped posterior)

Worker W1-C (Opus 5.5, effort high), Team C2G, 2026-12-08. Read-only audit; nothing edited except this file.

**Sources read in full.** `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` (all 961 lines; target lines 633–961);
statement `sections/04_main_results.tex:234–329` and `eq:csel` (`04_main_results.tex:49–55`); `appendix/A2_thm2.tex`
(lines 1–42, 101–135, 295–420, 420–715); `appendix/A0e_design.tex` (all); `appendix/A0d_cited.tex:40–209`;
`appendix/A0i_cited_proofs.tex:815–1109` (`lem:B-aux-fd`); `A0h_proof_M.tex:486–590`; `A3_thm3.tex` (outline);
`Theory_work/Dept/b1/COR2G.md` §3 (lines 731–1023: same text as the tex, markdown). On other branches, via `git show`:
`dept/theory-t2-short` `STATE.md`, `PATH_GRAPH.md`, `TARGET_MAP.md`, `audit/N1_cross.md` (and a grep of all T2 audits);
`dept/theory-t1-short` `STATE.md` (and a grep of all T1 audits).

**Conventions.** "A4:n" = `A4_cor2g_part1.tex` line n; "A2:n" = `A2_thm2.tex`; "A0e:n" = `A0e_design.tex`, and so on.
Savings are in tex lines of A4 §3. §3 now has **329 lines (633–961), 292 non-blank, pp 158–163 of `main.pdf` (≈5.5 pp)**.
Every claim below was checked against the text on both sides.

---

## 1. Block table (A4:633–961)

ON = needed for the signed Part I(ii). OFF = remark, motivation, cross-check, provenance or re-statement.

| # | lines | n | content | mark | used by |
|---|---|---|---|---|---|
| B1 | 633–634 | 2 | section heading | ON | — |
| B2 | 635–637 | 3 | "re-runs the selection argument…" + `\Aimp` TODO (old working names [T03R], [P3], [S]) | OFF (provenance; TODO to close) | — |
| B3 | 638–639 | 2 | assumptions of §3; "size tail not needed"; "nothing conditioned" | ON (first clause only) | all |
| B4 | 641–658 | 18 | §3.1 constants: $\vartheta$, $j_*$, $C_A$, $\tau_j$, $C_*$, $c_0^\varkappa$, $\Csel(s,A,\varkappa)$, $c$, $c'$, $\varphi_0$, $\eta_n$, $\rho_n$, $J_n$, $J^{\rm samp}_n$, $J(S)$, $J'(S)$, $S'$, $V_S$, $N_S$, $\Delta_S$, $\Xi_j$, $\bar\jmath$, $K_{s_0,j_1}$ | ON | $j_*$: B8, B9, B13, B18, B31; $C_*$, $c_0^\varkappa$, $c$, $c'$: B8, B18, B19, B28; $\rho_n$: B20, B27, B22; $K$: B22, B31, B33. **Duplicate definitions:** $\eta_n$ (also A4:128 in (D5)), $\Delta_S$ (also A4:132 in (D6)) |
| B5 | 659–670 | 12 | sequences $\tilde\delta_n,\delta''_n,\upsilon_n,\Delta^{\rm s}_n,\omega^{\rm s}_n,\varepsilon'_n,\varepsilon^\flat_n,\iota_n$ | ON | B15–B18, B20, B27, B8 |
| B6 | 671–673 | 3 | "Indeed … all tend to 0" (orders of magnitude) | ON-support (finiteness of $n_{\rm II}$); compress to 1 line | B8 |
| B7 | 675–677 | 3 | power $\lambda_n$, $\mathfrak q_n$ | ON | B22 |
| B8 | 679–689 | 11 | threshold $n_{\rm II}$ | ON | everything (see §4) |
| B9 | 691–697 | 7 | good event $\mathcal G_n$ = (D), (N1$'$), (S) at $t=\log n$, plus (G4$'$) | ON | B10–B19 |
| B10 | 699–714 | 16 | Lemma `A4:lem3.1` statement, (S1)–(S6), (F$_\lambda$) | ON | B20, B27, B28, B31, B33 |
| B11 | 715–721 | 7 | proof: probability $12/n$ | ON | B33 |
| B12 | 723–724 | 2 | (S1) proof | ON | — |
| B13 | 725–736 | 12 | (F$_\lambda$) written out (on $\mathcal E_3$, factor $1-\delta_n-\delta_n^2\ge\frac34$) | ON | B20 ($J=\emptyset$), B27, B28 |
| B14 | 737–738 | 2 | "alternative form of the same step" ($\mathcal E_2(q)$, factor $\frac n4$) | OFF (variant) — but see A-3 | — |
| B15 | 740–742 | 3 | (S2) proof | ON | B16, (3.1), B27(ii) |
| B16 | 744–747 | 4 | (S3) proof | ON | B20, B27(ii), B33 (domain) |
| B17 | 749–752 | 4 | (S4) proof | ON | B20, B22 (indicator) |
| B18 | 754–758 | 5 | (S5) proof | ON | B28 |
| B19 | 760–765 | 6 | (S6) proof | ON | B34, B35 |
| B20 | 768–785 | 18 | §3.3 heading; Lemma `A4:lem3.2` (one superset) + proof | ON | B21 only (single use) |
| B21 | 787–788 | 2 | $\Upsilon^{>j_1}_n$; display $\sum_{j>j_1}\Xi_j\le\Upsilon^{>j_1}_n$ on $\mathcal G_n$ | ON | B22, B31, B35 |
| B22 | 790–818 | 29 | Lemma `A4:lem3.3` (a)–(c) + proof | ON | B31, B34, B35 |
| B23 | 820–822 | 3 | "Where the rate comes from" | OFF (motivation) | — |
| B24 | 824–827 | 4 | Lemma `A4:cor3.4` + parenthetical | **OFF: never cited** (label appears only at A4:824; §3.5 re-derives the bound from Lemma 3.3 directly, A4:936–938) | — |
| B25 | 829–830 | 2 | §3.4 heading and standing hypotheses | ON | — |
| B26 | 832–833 | 2 | (U1) | OFF (re-statement of (D11), A4:164–170) | cited at A4:905, 919 → cite (D11) |
| B27 | 834–867 | 34 | (U2) (i)–(iii) + proof, incl. (3.1) | ON | B28 only (single use); (3.1) also B20 (forward ref) |
| B28 | 868–876 | 9 | (U3) signal + proof | ON | B34, B35 (through B31) |
| B29 | 878–880 | 3 | "This is where $\Csel$ enters" | OFF (motivation; keep 1 line as the audit pointer for 193.9, see A-16) | — |
| B30 | 882–892 | 11 | "Variant (a cross-check, not used by the proof)" + `\Aimp` at 890 | OFF | — |
| B31 | 895–917 | 23 | Lemma `A4:lem3.5` (assembling) + proof | ON | B34, B35 |
| B32 | 919–922 | 4 | "This is where the enlarged floor is needed" | OFF (motivation) | — |
| B33 | 924–929 | 6 | §3.5 set-up: $\Theta_\varepsilon$, $n_\varepsilon$, domain | ON | B34–B37 |
| B34 | 931–940 | 10 | Part I(ii)(a) | ON | statement |
| B35 | 942–949 | 8 | Part I(ii)(b) | ON | statement |
| B36 | 951–952 | 2 | PIP bound via (D7) | ON | statement |
| B37 | 954–957 | 4 | HPM, MPM via (D7) | ON | statement |
| B38 | 959–960 | 2 | dependence of $\Csel$ and the onsets on $c_w$ | ON-support (statement says the starting indices depend on $c_w$); 1 line | — |

**OFF-PATH total: 33 lines (≈10 %)**: B2 3, B3 ≈1, B14 2, B23 3, B24 4, B26 2, B29 3, B30 11, B32 4.
Everything else is on the path. Single-use ON blocks: B20 (Lemma 3.2 → display B21), B27 ((U2) → (U3)).
Not used in §3 although listed: (WF) in (S1) (A4:702; only (DG) is used, at A4:777); the $\lVert P_Te\rVert^2$ clause of
(S2) (A4:705–706) is used only by (S3).

---

## 2. Duplicate map: §3 against Thm 2 (§A.3 file `A2_thm2.tex`), Thm 3, §A.1, and §2 of this proof

Classes: **(I)** identical statement already proved, citable as it stands; **(II)** same computation with one step or one
parameter changed (citable only if the source is restated with a parameter or on an abstract event: a request to the
owner of the shared item, not our edit); **(III)** genuinely new. "In-file" = the duplicate is in Cor 2G's own §0–§2.

**Main finding.** §3 is a line-by-line re-run of **Thm 2 Part C** (`A2:goodprob`–`A2:assemble`, A2:505–670, and the proof of
`A2:FD`, A2:679–707), with three substitutions: (1) every Gaussian noise step (chi-square laws of $e_c$, $\chi^2_J$, $N_S$)
is replaced by Lemma SC + Lemma PR; (2) the window $j_0$ by $j_*=\jzk$ and $C_*(s_0,A)$ by $\varkappa C_*(s_0,A,j_*)$;
(3) the expectation bound (Fubini over the design) by a bound in probability at the power $\lambda_n$. It is **not** a
re-run of §A.1's `lem:B-aux-fd` (A0i:862–1064), which T2 removes. Thm 3 / `cor:many` (`A3_thm3.tex`, `A3:R`;
`A0h_proof_M.tex:486–560` `lem:B-red`) only applies Thm 2 verbatim under A9$'$: **no step of §3 duplicates Thm 3**.

| # | §3 block (A4) | counterpart | class | what differs; statement form needed to cite | saving if cited | constants |
|---|---|---|---|---|---|---|
| D-1 | (S1) first part, 702, 723 | (E0) of Lemma 2.2, A4:484, 499 | (I) in-file | none: "(E0) at $t=\log n$" | 1 | — |
| D-2 | $\theta^{*2}_j\ge(b^{\Cc}_j)^2/2$, 702, 723–724 | `lem:B-floor`(v) A0e:121, 156; `A2:design`(v) A2:347 | (II) | sources sit under A1 / the unit-noise Gaussian problem; the step is deterministic on $\mathcal E_1$. Not worth a citation (1 line) | 0 | — |
| D-3 | (F$_\lambda$), 703–704, 725–738 | main computation (728–736, on $\mathcal E_3$, $\frac{3n}8$): **no counterpart**; alternative form (737–738, on $\mathcal E_2(q)$, $\frac n4$) = `lem:B-floor` Step 3 (A0e:165–174) = `A2:design`(iii) with (B.1) (A2:352–363) | alt. form: **(I) now**, via `lem:B-des`(ii) (A0e:35–37, general $q$) and $G_T=n\Theta_T\hat\Sigma^\zeta_T\Theta_T$ (A0d:86–87); one-line form: (II) | (II) request: state (B.1) as a lemma item, "$\lmin(G_T)\ge\frac n4\lmin\{\Corr(x_T)\}$ for $1\le\abs T\le q'$ on $\mathcal E_1\cap\mathcal E_2(q)$", at a **general window $q$** (Cor 2G uses $q=\lfloor(c_w+s)\log n\rfloor$, not $q_n$). This is N1_cross X8's proposal (T2). Then (F$_\lambda$) = size check + A7$'^\varkappa$(a) + cite + interlacing, 3 lines | (I): 10; (II): 11 | $\varphi_0=\varphi/2$ unchanged; both forms reach exactly $N\varphi_0^2$ |
| D-4 | (S2), 705–706, 740–742 | (E1$'$), (N2$'$), A4:485–486 | (I) in-file | "(E1$'$), (N2$'$) at $t=\log n$" verbatim ($29K^2\sqrt{nt}$, $C_N(\abs T\log n+t)$). The $\lVert y_c\rVert^2$, $b$ bounds = `A2:ongood`(a) (A2:542) with (G1) replaced by (E1$'$): (II) | 2 | — |
| D-5 | (S3), 707–708, 744–747 | (E3$'$) first clause, A4:490, 511; `A2:ongood`(b) A2:543 | (I) in-file | **$\tilde\delta_n=\varepsilon_2$ at $t=\log n$ exactly** (A4:427 vs 662). (E3$'$)'s proof uses only (E1$'$), (N2$'$), which Lemma 2.2 already allows for $1\le t\le(\log n)^2$; add (E3$'$)'s first clause to that list (A4:481–482) under "$\varepsilon_2\le\frac12$" (given by (d) in §2, by $n_{\rm II}$ in §3) | 2 | — |
| D-6 | (S4), 709–710, 749–752 | second clause = (E5$'$), A4:494–495, 514–518; first clause = (S) + the (G3) arithmetic of `A2:goodprob` (A2:523–524) | (I) in-file, after replacing $\Delta^{\rm s}_n,\omega^{\rm s}_n$ by $\Delta_n,\omega_n$ of §2.2 (A4:429) | (E5$'$) holds for $1\le t\le(\log n)^2$ and gives $\chi^2_J\le(1+5\delta_n)\lVert\mathsf W_J\rVert^2+\omega_n$ (no factor $j$). Lemma 3.2 then has $e^{\upsilon_n\omega_n/2}\le e^{j\upsilon_n\omega_n/2}$; (S5) uses $\Delta_n$ (its additive term is $\le\Delta_n$ by the same two bounds as A4:515–516). $\Delta_n/\sqrt{\log n}$ and $\omega_n$ still $\to0$ | 5 (defs 665–666, proof 749–752) | changes only $\varepsilon^\flat_n$, $\iota_n$ and the value of $n_{\rm II}$; $\Csel,C_*,j_*,c_0^\varkappa,C_{\mathfrak q}$ unchanged (the $e^{0.1}$ in $C_{\mathfrak q}$ needs only $\varepsilon^\flat_n\le0.1$, kept) |
| D-7 | (G4$'$) + (S5), 695–696, 716–721, 754–758 | (G4) of `A2:goodprob`, A2:510, 524–529 (also `lem:B-aux-fd` Step 1, A0i:893–902, to be removed) | (II) | same $x$, same count $(j+1)p^{j}2^{s_0}$, same arithmetic $2s_0+3x\le C_*\log n$, with $j_0\to j_*$; the chi-square tail is replaced by SC(b) + PR. Citable part = the arithmetic only ("as in (G4) of `A2:goodprob`, with $j_*$ for $j_0$") | 2 | $C_*(s_0,A,j_*)$ = $C_*(k,A)$ of `eq:csel` with $j_0(k)\to j_*$; unchanged |
| D-8 | (S6), 712, 760–765 | `lem:B-floor`(vi) Step 5, A0e:122–124, 194–205; `A2:design`(vi), A2:374–378 | (II) | computation verbatim (A4:763 = A0e:197–199). Sources carry A1/unit-noise hypotheses and the clause $c>c_0(s,A)$ (Thm 2's constant, not $c_0^\varkappa$). Needed form: a deterministic item "on $\mathcal E_1$, for every $C_\beta>0$: $J_n\subseteq J^{\rm samp}_n(C_\beta^2/16)$; $=S_0$ under A7$'$(b) at $n$", with no noise hypothesis and the $c_0$ clause split off | 5 | $c=C_\beta^2/16$ unchanged |
| D-9 | Lemma 3.2, 770–785 | `A2:superset` A2:565–585 (+ `A2:supersums`(a) A2:598); in-file: §2.4 Step 1, A4:525–532 | (II) | determinant factor identical ($[c_D(n+1)]^{-j/2}=(n+1)^{-j/2}(1+1/g_0)^{j/2}$); numerator via (D10) with $g=N\varphi_0^2$ identical; $\delta_n\to\tilde\delta_n$, $M\to M_E$; the $\chi^2_J$ term replaced by (S4). Needed form: `A2:superset` on abstract inputs ($Q_{S_J}\ge N(1-\delta)$, $\lVert y_c\rVert^2\le4n(M+1)$, (F$_w$), (F$_\lambda$) at $J=\emptyset$; output with $\exp\{\frac{\upsilon_n}2\chi^2_J+\rho_n\}$). In-file §2.4 Step 1 is the same bound with the weak floor ($\rho_w$): see OPT-1 | 4 | $\rho_n$, $\upsilon_n$ internal |
| D-10 | (3.1), 862–864 | `A2:ongood`(d), A2:546, 561–562 | (II) | identical with $M\to M_E$, $B\ge N/2$ | 2 | — |
| D-11 | Lemma 3.3, 790–818 | `A2:supersums`(b), A2:587–605; in-file §2.4 Steps 2–3, A4:534–552 | **(III)** for the power $\lambda_n=(1-1/\log n)/\bar\varkappa_n$, SC(c) at gap $1/\log n$, $\mathfrak q_n$ and (b) (the rate $\rnk$); the (D3) combinatorics and the $K_{s_0,j_1}$ geometric sum are identical to A2:603 (trivial) | — | 0 | — |
| D-12 | (U1), 832–833 | (D11), A4:164–170 (in-file); `A2:sagainst`(a), A2:609–611 | (I) in-file; (I*) for `A2:sagainst`(a) (stated "for every data set" but inside Part C's class setting) | cut (U1), cite (D11) at A4:905, 919 | 2 | — |
| D-13 | (U2), 834–867 | `A2:ongood`(c) A2:544–545, 557–560 + `A2:sagainst`(b) A2:612–628 | (II) | **the whole computation is the same text** (same $E_n$, same "first step/second step", same $\frac{V}{E_n+V}\ge\min(\frac V{2E_n},\frac12)$, $\frac n5$); inputs differ: $3\sqrt{N\log n}\to29K^2\sqrt{n\log n}$, $\delta_n\to\tilde\delta_n$, $\delta''_n$'s formula, $M\to M_E$. Needed form: one deterministic lemma "if (F$_\lambda$) on $S'$, $N\varphi_0^2\ge1$, $\abs{\lVert e_c\rVert^2-N}\le\delta N$, $\lVert y_c\rVert^2\le4n(M+1)$, $b\le6b_0(M+1)$, $\delta\le\frac12$ and $E_n\le2N$, then (U2)(iii)". (D5) is the in-proof step of `A2:sagainst`(b) from `A2:smoother`(b),(c) | 25 | — |
| D-14 | (U3), 868–876 | `A2:signal` A2:630–647 (+ (C.5) A2:683–686) | (a): (I) (= (D6)); (b): (II) | Thm 2 takes $N_S\le C_*\log n$ from (G4) and $L\ge4C_*$. Needed form: "if $N_S\le C\log n$ and $\Delta_S\ge L\log n$ with $L\ge4C$" (parameter $C$). Cor 2G applies it with $C=\varkappa(1+\iota_n)C_*$, $L=c'$ | 5 | $c_0^\varkappa=\max\{4\varkappa C_*,32[s_0(A+1)+2]\}$ unchanged |
| D-15 | Lemma 3.5, 895–907 (decomposition) | `A2:assemble` A2:649–668 | (II) | same decomposition $\ell(S)/\ell(S_0)=\frac{\ell(S)}{\ell(S')}\frac{\ell(S')}{\ell(S_0)}$, $2^{s_0}$ fibres, crude bound beyond the window. Needed form: deterministic, in terms of $\Xi_j$ and a window parameter $j_w$: $\sum_{\mathcal U}\frac{\ell(S)}{\ell(S_0)}\le2^{s_0}\kappa_n(1+\sum_{j\ge1}\Xi_j)+2^{s_0}(2p)^{s_0}(n+1)^{s_0/2}\sum_{j>j_w}\Xi_j$ | 4 | — |
| D-16 | Lemma 3.5 tail, 908–916; "enlarged floor" 919–922 | `A2:assemble` expectation (A2:662–668) | **(III)** | $p$ kept, exponent $\mathsf e(a)$, $\varkappa>1$: genuinely new | 0 | — |
| D-17 | §3.5, 924–960 | proof of `A2:FD` (A2:679–707) + Part D Steps 5–6 (A2:767–793) | (III) for the in-probability assembly (no Fubini); (D7) = `lem:B-post`(a),(b),(d) already cited (I) | — | 0 | — |
| D-18 | §3.1 constants, 643–649 | `eq:csel` 04_main_results.tex:49–55 | notation (II) | define $C_*(s_0,A,j_*)$ as "$C_*(k,A)$ of `eq:csel` with $j_0(k)$ replaced by $j_*$"; at $\varkappa=1$, $j_*=j_0$, $c_0^\varkappa=c_0$, $\Csel(s,A,1)=\Csel(s,A)$ | 0 (clarity) | unchanged |
| D-19 | (D1), (D5), (D10) as used at 777, 842–844, 856–857 | `A2:smoother`(b),(c),(d), A2:101–135 | **(I)** | `A2:smoother` is a general matrix lemma (setting of `A2:slab`); (b),(c) are exactly (D1) incl. the factor $\frac n{n+1}$ and the lower bound that A4:117 marks TODO, and give (D5) (A4:130, TODO) in two lines, as A2:576, 616–617 do. §0 is W1-B's, but §3 consumes these | §0: ≈ closes 2 TODOs | — |

**Do not cite** §A.1's selection branch (`lem:B-aux-fd` Steps 1, 5, 6 at A0i:893–1064 duplicate D-7, D-13, D-14, D-15;
`prop:B-fd`, `A0g`, `thm:th-select`): T2 removes all of it (TARGET_MAP §2, rows A.1.7, A.1.10, A.1.12).

### 2a. Planned T1/T2 changes that touch what §3 cites or duplicates

| planned change (source) | §3 item touched | breaks a Cor 2G step? | needed |
|---|---|---|---|
| `lem:B-floor` removed, refs redirected to `A2:design` (T2 `TARGET_MAP.md` row A.1.8; T1 `STATE.md` l.117: "A4_cor2g_part1.tex l.726, 760 → A2:design") | A4:726, 760 (provenance pointers only) | **No.** Both steps are written out; only a dangling `\ref` if the pointers are not updated. **But** A4:725–726 is inaccurate as it stands: the main computation (728–736, on $\mathcal E_3$) is *not* the two-floors Step 3; only the alternative form (737–738) is. Same for `A2:design`(iii) | new pointers: 726 → "`A2:design`(iii), (B.1), with $j_*$, $q$ for $j_0$, $q_n$"; 760 → "`A2:design`(vi)". Better: take A-3 |
| `lem:B-aux-fd`, `prop:B-fd`, `A0g`, `thm:th-select` removed (T2) | none cited; the `\Aimp` at A4:637 names "[S] Steps 0–4 with the floor lemma" | No | close TODO 637 with a pointer to `A2:goodprob`–`A2:assemble` and the proof of `A2:FD` |
| one-copy tools: `A2:smoother` ↔ `lem:B-score`(b)–(f), `lem:B-aux-ridge`, `lem:B-aux-det` (joint cell; T1 decides) | (D1), (D2), (D5), (D10), (D11) at A4:777, 842–844, 854–857, 905; (3.1) at A4:863 | **Only if the survivor drops $\frac n{n+1}$ or the lower bound (c).** Without the factor $\frac n{n+1}$ in $M_S\preceq\frac n{n+1}P_S$, (3.1) fails as written (it needs $n^3\le(n+1)^2(n-1)$ with $\nu\le n$; it can be repaired with $\nu\le(n+0.02)/2$, but that is a re-derivation) and $\upsilon_n$'s formula changes | request (T1's own survivor rule): the surviving copy states `A2:smoother`(b), (c), (d), (e) verbatim |
| generalise `lem:B-des`(iii) / `prop:B-conc`(e) to a set-dependent floor (T2 N1_cross X8) | (F$_\lambda$) | No; it helps (D-3) | support it; keep a **general window $q$** (Cor 2G's $q\ne q_n$) and keep `lem:B-des`(ii) and the identity $G_T=n\Theta_T\hat\Sigma^\zeta_T\Theta_T$ (A0d:86–87) |
| T2 inlines single-use `A2:superset` (C.5) and `A2:signal` (C.8) (T2 PATH_GRAPH §3) | D-9, D-14 | No for the current text; it removes the targets of the (II) citations | coordinate: if Cor 2G is to cite them, they must stay stated (ideally on abstract inputs) |
| T2 owner options (Stirling in C.2, merged scale event, drop (G2)) | none: §3 has no size tail and no scale event | No | — |

---

## 3. Audit table inside the same route

Risk: L = low (bookkeeping only), M = moderate (needs a re-check of a threshold or a sequence).

| # | location (A4) | what | proposed action | saving | risk |
|---|---|---|---|---|---|
| A-1 | 882–892 | Variant (cross-check, "not used by the proof"), incl. `\Aimp` at 890 | cut; the TODO disappears with it | 11 | L |
| A-2 | 824–827 | Lemma `A4:cor3.4` is never cited (§3.5 uses Lemma 3.3(b),(c) and the display A4:788 directly) | cut | 4 | L |
| A-3 | 725–738 | (F$_\lambda$): 9-line computation on $\mathcal E_3$ plus a 2-line "alternative form" that is Thm 2's own computation | keep only the alternative form, citing `lem:B-des`(ii) at window $q$ (via Lemma E3(ii), $\mathcal E_3(q,t)\subseteq\mathcal E^+_{\rm des}(q)$) and the $G_T$ identity; both forms give exactly $N\varphi_0^2$. Orchestrator's call (both forms are in the signed text); the minimal alternative is to cut 737–738 only (2 lines) | 10 | L |
| A-4 | 820–822, 878–880, 919–922, 635–637 | motivation and provenance paragraphs | cut; keep one sentence at 878 naming where the two entries of $c_0^\varkappa$ are used (needed for the 193.9 audit, A-16) and one line at 635 pointing to Thm 2 Part C (closes TODO 637) | 11 | L |
| A-5 | 832–833; 905, 919 | (U1) = (D11) verbatim | cut (U1); cite (D11) | 2 | L |
| A-6 | 662; 707, 745 | $\tilde\delta_n=\varepsilon_2(\log n)$ exactly; (S3)'s first clause = (E3$'$) | write $\tilde\delta_n:=\varepsilon_2\vert_{t=\log n}$; (S3) := "(E3$'$) at $t=\log n$"; move (E3$'$)'s first clause into Lemma 2.2's "only $1\le t\le(\log n)^2$" list under $\varepsilon_2\le\frac12$ (with W1-B) | 3 | L |
| A-7 | 705–706, 740 | (S2)'s first two clauses = (E1$'$), (N2$'$) at $t=\log n$ | cite them; keep the $\lVert y_c\rVert^2$, $b$ bounds | 2 | L |
| A-8 | 665–666, 709–710, 749–752, 757–758, 668–669 | $\Delta^{\rm s}_n,\omega^{\rm s}_n$ duplicate §2.2's $\Delta_n,\omega_n$; (S4)'s second clause = (E5$'$) | drop $\Delta^{\rm s}_n,\omega^{\rm s}_n$; (S4) := "(S) at $t=\log n$, $2j+3x_j\le\tau_j$, and (E5$'$)"; use $\Delta_n$ in (S5) and $\iota_n$, $\omega_n$ in $\varepsilon^\flat_n$ (D-6) | 5 | M (re-check $\iota_n\to0$, $\varepsilon^\flat_n\to0$: both hold, $\Delta_n/\sqrt{\log n}\sim(\log n)^{3/2}/\sqrt n$, $\omega_n\sim(\log n)^3/\sqrt n$) |
| A-9 | 702, 723 | (S1)'s first part = (E0) | cite (E0); drop (WF) from the list (unused in §3) | 1 | L |
| A-10 | 664 | $\upsilon_n=\frac n{n+1}(1+\varepsilon_3)\vert_{t=\log n}$ (check: $\frac{\nu n}{(n+1)N}=\frac n{n+1}\cdot\frac{n+0.02}{2N}$) | define it that way (one formula fewer) | 1 | L |
| A-11 | 663, 683, 851, 865 | $\delta''_n$ is used only to get $E_n\le2N$ | replace by the $n_{\rm II}$ condition "$(12b_0+8)(M_E+1)+29K^2\sqrt{n\log n}\le N$" and state (U2)(ii) as $N/2\le E_n\le2N$ | 1 | L |
| A-12 | 780, 862–864 | forward reference from Lemma 3.2 to (3.1) inside (U2) | move (3.1) into Lemma 3.1 as a clause of (S2): "for every $B\ge N/2$: $\nu\frac n{n+1}\eta_n\lVert y_c\rVert^2/B\le\rho_n$" (= `A2:ongood`(d)); drop "which uses only $\nu\le n$ and (S2)" | 2 | L |
| A-13 | 650, 655 | $\eta_n$ defined twice (also A4:128, where $\varphi_0$ is not yet defined), $\Delta_S$ twice (also A4:132) | one definition each (with W1-B: define $\varphi_0$ before (D5), or move (D5), single use at A4:856, into §3) | 1 | L |
| A-14 | 770–788 | Lemma 3.2 used once, to give the display A4:788 | merge: state the display as the lemma, one-superset bound inside its proof (Thm 2's `A2:supersums`(a) layout) | 2 | L |
| A-15 | 834–876 | (U2) used once, by (U3) | state one item "(U) signal" whose proof runs (U2)(i)–(iii); keep (3.1) out (A-12). Keep the $\frac{V}{E_n+V}$ step and the first/second-step justification (one line each) | 3 | L |
| A-16 | 645–647 | $C_*$, $c_0^\varkappa$, $\Csel(s,A,\varkappa)$; weak spot "κ=1 constant 193.9" | define $C_*(s_0,A,j_*)$ as `eq:csel`'s $C_*$ with $j_0\to j_*$ and add one auditable line: at $\varkappa=1$, $j_*=j_0$; $C_*(5,2)=10+3(52+5+\log27+1)=184+3\log27=193.887$ (matches `rem:B-csel`, A0e:237–238) | 0 (+1) | L |
| A-17 | 895–900 | Lemma 3.5's parameter $\kappa_n$ is always $e^{\rho_n}n^{-2}$ ((a) and (b) both) | fix $\kappa_n$ and $\mathcal U$ = models missing an element of $J^{\rm samp}_n$ | 1 | L |
| A-18 | 671–673 | "Indeed …" order-of-magnitude paragraph | one sentence | 2 | L |
| A-19 | 682–684 | redundant $n_{\rm II}$ conditions (§4) | drop "$(Aj_*+j_*+2s+2)\log n\le(\log n)^2$", "$n\ge5$", "$\log n\ge2$" | 1 | L |
| A-20 | 959–960, 924–929, 931–957 | tighter writing (dependence paragraph, repeated "outside an event of probability", (a)/(b) restatements, (F$_\lambda$) prose about standardised columns) | rewrite | ≈ 10 | L |
| A-21 | §2.4 Steps 2–3 (A4:534–552) vs Lemma 3.3(a) (A4:808–815) | same template (SC(c) at a power, (D3), geometric sum) at power $\lambda_2$ resp. $\lambda_n$ | one parametrised lemma for both (with W1-B); exponents differ ($p\le n^A$ used in §2.4, $p$ kept in §3) | ≈ 8 over §2+§3 | M |
| A-22 | 868 (U3), 132 (D6) | (D6) used only by (U3) (and by the Variant, cut) | inline (with W1-B) | 0 in §3 | L |

Not proposed (checked, keep): $\rho_n$ vs $\rho_w$ (A4:650 vs 402) are **different estimates** ($\rho_w$ uses the weak floor
$g_0$ and stays bounded; $\rho_n$ uses $N\varphi_0^2$ and tends to 0; (U2) needs $\rho_n$). Merging them is OPT-1, a route
change. $\varepsilon'_n$ and $\iota_n$ are genuinely new. $J_n$ and $J^{\rm samp}_n$ are both needed.

**TODO markers in §3 (4 of the file's markers):** A4:637 (close by A-4 pointer), 835 (close by "as `A2:ongood`(c) and
`A2:sagainst`(b)"), 868 (close by "as `A2:signal`"), 890 (removed with A-1). §3 also consumes the §0 TODOs at A4:117
(D1) and A4:130 (D5): both close by citing `A2:smoother`(b),(c) (D-19), provided that clause survives the one-copy
decision.

---

## 4. Check of the threshold list $n_{\rm II}$ (A4:679–689)

| condition | used at (A4) | verdict |
|---|---|---|
| $n\ge n_{\rm I}$ (so (a)–(c) of §2.2) | 716 (Lemma 2.1 at $t=\log n$); (S1)/(E0); (S2) via (N2$'$) ($\delta_n\le\frac18$, $\bar\varkappa_n\le2$); 718 (SC(b) range via (c)); 732 ($1-\delta_n-\delta_n^2\ge\frac34$); 809 (radius $\le\sqrt n/(16\mathsf b)$ via (c)) | used |
| $s+j_*\le q$ | 728 (F$_\lambda$), 717 (G4$'$), 756 (PR in (S5)) | used |
| $(Aj_*+j_*+2s+2)\log n\le(\log n)^2$ | only implicitly at 718 ($48(s_0+x_G)\le C_R^2(\log n)^2$); not named there | **redundant**: $s_0+x_G\le d+x_d$ with $d=s_0+j_*\le q$ and $t=\log n$, so the radius bound of Lemma 2.1 (A4:474) applies; drop it and say so at 718 |
| $\tilde\delta_n\le\frac12$ | 746 ($s_y^2\ge\frac12$), 741 ($\le1$ suffices), 850 + (3.1) ($E_n\ge N/2$), $\upsilon_n$ finite | used |
| $\delta''_n\le1$ | 865 ($E_n\le2N$) | used (A-11 rewrites it) |
| $N\varphi_0^2\ge1$ | 840–844 ((U2)(i)) | used |
| $\rho_n\le1$ | 815 ($e^{\rho_n}\le e$), 939 ($K_\varepsilon$) | used |
| $n\ge5$ | 867 ($n\ge4$), 874 ($\log2+\frac12\log(n+1)\le\log n$) | **redundant**: $n\ge n_{\rm I}\ge e^8$ (§2.2(a), A4:438) |
| $n/5\ge(c'/32)\log n$ | 875 | used |
| $(\bar\varkappa_n/\varkappa-1)\log n\le1$ | 800 ($\varsigma_n\le4/\log n$) | used |
| $\log n\ge2$ | 800 ($1/\log n\le\frac12$), 754 | **redundant** ($\log n\ge8$) |
| $\lambda_n\ge\frac12$ | 805, 817 | implied (with $\varkappa<1+\frac1{2A}\le\frac32$, the previous condition and $\log n\ge8$: $\lambda_n\ge\frac{7/8}{(3/2)(9/8)}>0.518$); keeping it as a condition costs nothing |
| $\varepsilon^\flat_n\le0.1$ | 803 ($e^{0.1}$ inside $C_{\mathfrak q}$) | used |
| $\max_{s_0}(1+\iota_n)4\varkappa C_*\le c'$ | 872 | used |
| $(1-\frac1n)c\ge c'$ | 871 | used |
| $C_{\mathfrak q}n^{-\vartheta}(\log n)^{\varkappa/2}\le\frac14$ | 806 ($\mathfrak q_n\le\frac12$), 938 ($\rnk\le1$; uses $C_{\mathfrak q}\ge1$) | used |
| $2^{1.5s}C_{\mathfrak q}^{j_*+1}(\log n)^{\varkappa j_*/2}n^{-\vartheta}\le1$ | 916 | used |

**Missing conditions: none found.** Every inequality used in §3.2–§3.5 is either in the list, in $n_{\rm I}$'s (a)–(c), or
holds for all $n\ge3$ (I checked: $29n\le44N$ at 851, $n^3\le(n+1)^2(n-1)$ at 863, $\frac{n^2}{8(n^2-1)}$ at 866,
$\frac32d\log2\le R_0^2$ inside SC, $2\varkappa\log\log n/\log n\le1.2$ at 802 since $\varkappa<\frac32$, $\frac12e^{1.3}\le e$ at
804). The extra onset "$(K_\varepsilon+\Theta_\varepsilon C_{\mathfrak q})\rnk<\frac12$" (A4:954) is stated where used.
Statement claim "(d)–(f) are not used in §3" (A4:682) is **correct**: (S2), (S3) re-derive what (E2$'$), (E3$'$) would need (d) for.
Also correct: $\varkappa\ge1$ (needed for "$\lambda_n\le1$" at 809 and for $n^{-2}\le\rnk$ at 938) is part of R2
(`03_assumptions.tex:221`).

---

## 5. Estimated length of §3

| version | tex lines | ≈ pp |
|---|---|---|
| now (A4:633–961) | 329 (292 non-blank) | 5.5 (pp 158–163) |
| in-route rewrite (A-1–A-20; incl. the category-(I) citations of D-3/A-3, D-4–D-6, D-12) | **≈ 255** (range 245–265) | ≈ 4.3 |
| … plus the category-(II) citations D-7, D-8, D-9, D-10, D-13, D-14, D-15 (needs Thm 2 Part C lemmas restated on abstract inputs, and `A2:design`(vi) split) | **≈ 210** (range 200–220) | ≈ 3.5 |

Breakdown of the in-route saving (≈ 74): OFF-PATH 34; duplicates with §2 and duplicated definitions 15; (F$_\lambda$) via
`lem:B-des`(ii) 8 more; inline/merge 6; tighter writing ≈ 10. The (II) saving (≈ 45) is dominated by (U2) (≈ 25).
Two caveats: the (II) citations move lines into Thm 2's statements (paper-wide gain smaller); and making $n_{\rm II}$ fully
checkable (charter §2.4) may add ≈ 3–5 lines (a "used at" note per condition).

---

## 6. Route-changing ideas (OPTIONS for the owner; not developed)

| id | idea | saving | risk |
|---|---|---|---|
| OPT-1 | Replace Lemma 3.2 by §2.4 Step 1 at $t=\log n$ (weak floor $g_0$, constant $\rho_w$, instead of (F$_\lambda$) at $J=\emptyset$ and $\rho_n$ for the ridge term on $S_0$). Needs (E2$'$)'s upper half at $t=\log n$ (one more $n_{\rm II}$ condition). Borderline: arguably removal of a duplicated estimate, but it changes which floor serves a step | ≈ 10 | L–M: $K_\varepsilon$ and $n_{\rm II}$ change; $\Csel,C_*,j_*,c_0^\varkappa,C_{\mathfrak q}$ do not |
| OPT-2 | (S5) by the Variant (Markov + SC(c) at $\lambda_n$ on $\lVert\mathsf W_{S'}\rVert$), dropping (G4$'$) and $\iota_n$ | ≈ 3–5 net | M: the Variant is a sketch ("$o(1)$ uniformly"); different good event. Not recommended |
| OPT-3 | Ridge corrections in (U2) with the weak floor $g_0$ (Variant, second half); (F$_\lambda$) only for (D6) | ≈ 3–5 | M: changes the role of A7$'^\varkappa$(a). Not recommended |
| OPT-4 | Drop the factor $\frac n{n+1}$ throughout (use (E3$'$)'s $\nu/Q_S\le(1+\varepsilon_3)/2$ in Lemma 3.2, $\nu\le(n+0.02)/2$ in (3.1)) | ≈ 3 | L–M: bookkeeping only, but every $\upsilon_n$-step must be re-checked; also decouples §3 from Thm 2's layout |

No option touches the power $\lambda_n$, the window $j_*$, or the in-probability assembly: those are the new content
(D-11, D-16, D-17), and the "fixed gap" alternative would lose a power of $n$ (A4:820).

---

## 7. Summary (15 lines)

1. §3 (A4:633–961) = 329 tex lines, pp 158–163; 33 lines (10 %) are OFF-PATH: Variant 882–892, motivations 820–822, 878–880, 919–922, provenance 635–637, alt. form 737–738, (U1) 832–833, and Lemma `A4:cor3.4` (824–827), which **nothing cites**.
2. §3 re-runs Thm 2 Part C (`A2:goodprob`–`A2:assemble`, A2:505–707) almost verbatim. Only the noise steps (SC+PR instead of chi-square), the window $j_*$, $\varkappa C_*$ and the in-probability assembly differ. Nothing duplicates Thm 3 / `cor:many`.
3. Inside the proof: $\tilde\delta_n=\varepsilon_2(\log n)$ exactly; (S2), (S3), (S4) restate (E1$'$), (N2$'$), (E3$'$), (E5$'$) at $t=\log n$; $\Delta^{\rm s}_n,\omega^{\rm s}_n$ can become §2's $\Delta_n,\omega_n$; $\upsilon_n=\frac n{n+1}(1+\varepsilon_3)$; $\rho_n$ vs $\rho_w$ are genuinely different (keep).
4. Category (I), citable now: `lem:B-des`(ii) for (F$_\lambda$) (the signed alternative form, −10 lines); `A2:smoother`(b),(c) closes the (D1)/(D5) TODOs that §3 uses.
5. Category (II), needs restated shared items: (U2) = `A2:ongood`(c)+`A2:sagainst`(b) (−25), (U3) = `A2:signal` with a noise parameter $C$, Lemma 3.2 = `A2:superset`, Lemma 3.5 = `A2:assemble` with a window parameter, (S6) = `A2:design`(vi) split from A1. No constant of the statement changes.
6. Category (III): $\lambda_n$, $\mathfrak q_n$, Lemma 3.3, the tail of Lemma 3.5 (rate $\rnk$, $p$ kept), the in-probability §3.5.
7. `lem:B-floor` → `A2:design` redirect: **no Cor 2G step breaks** (A4:726, 760 are provenance only). But A4:725–726 wrongly calls the main (F$_\lambda$) computation "Step 3" of the two-floors lemma; only the alt. form 737–738 is that computation.
8. Risk from the one-copy merge: if the surviving smoother lemma drops $M_S\preceq\frac n{n+1}P_S$ or the lower bound `A2:smoother`(c), then (3.1) (A4:863) and $\upsilon_n$ need re-derivation. Ask T1 to keep `A2:smoother`(b)–(e) verbatim.
9. If Cor 2G is to cite them, T2 must not inline `A2:superset`/`A2:signal`.
10. $n_{\rm II}$: every condition traced. Redundant: $(Aj_*+j_*+2s+2)\log n\le(\log n)^2$ (follows from $s+j_*\le q$; its one use at 718 is implicit), $n\ge5$, $\log n\ge2$ (both from $n\ge e^8$). $\lambda_n\ge\frac12$ is implied. **None missing.**
11. Other single-use or duplicated items: Lemma 3.2 (→ display 788), (U2) (→ (U3)), (U1)=(D11), the forward ref to (3.1) (780→862), $\eta_n$ and $\Delta_S$ defined twice, $\delta''_n$ used only for $E_n\le2N$, $\kappa_n$ generality in Lemma 3.5 unused.
12. TODOs in §3: 637, 835, 868 close with A2 pointers; 890 goes with the Variant. One auditable line reproduces $C_*(5,2)=184+3\log27=193.887$.
13. Length: 329 → ≈ 255 lines in-route (≈4.3 pp); ≈ 210 (≈3.5 pp) with the (II) citations.
14. Options for the owner (not done): OPT-1, Lemma 3.2 via §2.4 Step 1 with the weak floor (−10, low–moderate risk); OPT-2/3, the Variant routes (not recommended); OPT-4, dropping $\frac n{n+1}$.
15. Correctness: no error found in §3. Every inequality was line-checked, including $\varsigma_n\le4/\log n$, $e^{1.3}/2\le e$, the exponent identity $(A+\frac12)\{\frac12-a(\varkappa-1)\}-(a+\frac12)\vartheta=\frac\varkappa2(A-a)$, and the $12/n$ count.
