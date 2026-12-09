# Z-C audit: random design, transfer, Hellinger reduction, scale (Theorem 1 + Cor 2(i))

Agent Z-C (Opus 5.5, high), 2026-12-08, branch `dept/theory-t1-short`, base e60aa1d9. Written after the §8 addendum
(path labels) and the §9 owner rule (same proof, only shorter) of `TEAM_BRIEF.md`. So every cut below is same-proof and
tagged by kind. Route changes, including my hypotheses 1 and 3 and the citation question 2, are listed only under §5
Owner options. Line numbers refer to the tex files in `Manuscript/jrssb_draft/appendix/` unless a path is given. Paper
density is about 60 tex lines per page.

**Bottom line.**
- **Paper (T1 path, my block):** 835 lines now, target ≈ 470. That saves ≈ 365 lines ≈ 6 pp. About 115 of those lines
  overlap Z-A's assembly block (the restatements in A1 and the inlining of Prop B-contract).
- **Working proof (my block):** ≈ 1,240 lines now, target ≈ 555.
- **Lean, same-proof:** ≈ 400 lines in my files (dead declarations, duplicate tails, the scale lemma).
- **Owner option O-1** (route change; transfer from the Gram event) would remove a further ≈ 75 paper lines and ≈ 1,300
  Lean lines.

## 1. Length ledger with path labels

Labels follow §8: ON-T1, ON-T2, SHARED, LATER, OFF. "Target" is the same-proof length. Kinds: TAN = TANGENT, DUP =
DUPLICATE, INL = INLINE, BK = BOOKKEEPING, WR = WRITING, CIT = EXACT-CITATION.

### 1a. Paper (tex lines)
| # | Unit (file:lines, label) | now | label | target | what goes (kind) |
|---|---|---|---|---|---|
| P1 | A0d:75–95 design events $\mathcal E_1,\mathcal E_2(q),\mathcal E_0,\mathcal E^+_{\rm des}$ | 21 | ON-T1 (+LATER B-floor) | 17 | repeated "function of $x_1..x_n$ only" prose (WR) |
| P2 | A0d:97–121 Prop B-conc statement | 25 | ON-T1 | merged into P5 | B-des repeats it item by item (DUP) |
| P3 | A0e:18–55 Lemma B-des statement | 38 | ON-T1 (+LATER Cor 2G, Cor 3) | merged into P5 | (ii) restates the definition of $\mathcal E_2$ (TAN); unit conversion of (iv) (BK) |
| P4 | A0e:57–80 B-des proof, 82–88 remarks | 31 | ON-T1 / remarks OFF | merged into P5 | the proof is "(x) is B-conc(y)" pass-through (DUP); remark 1 (clipping) repeats the proof, remark 3 ($M=1$) is Thm S's (TAN) |
| P5 | **new merged "Design lemma"**: P2+P3+P4 | 94 | ON-T1 | 45 | one statement (P)(P$^+$)(i)(iii)(iv)(v)(W); the proof keeps only the (P$^+$) arithmetic and (iv) in unit noise (INL, DUP) |
| P6 | A0i:18–47 Lemma B-aux-subg | 30 | ON-T1 (§A.3 copy `A2:scalar`) | 26 | WR |
| P7 | A0i:203–212 B-conc proof setup | 10 | ON-T1 | 8 | WR |
| P8 | A0i:213–236 B-conc(a) | 24 | ON-T1 | 18 | WR (three tails in one display) |
| P9 | A0i:237–266 B-conc(b) | 30 | ON-T1 | 16 | re-displays (a)'s upper tail (DUP); "Coefficients" repeats (e) (DUP) |
| P10 | A0i:268–352 B-conc(c) | 85 | ON-T1 | 70 | Step 1 (kernel of $\mathsf R_T$) is void under A5 on the window, which Thm 1 always has (TAN, see Q2); WR |
| P11 | A0i:354–399 B-conc(d)–(g) | 44 | ON-T1 | 34 | (e) via the identity $u^\top G_Tu=\min_a\sum_i(a+\tilde u^\top\zeta_i)^2$, as §A.3 (B.1) already writes it (WR) |
| P12 | A0e:3–16 section intro | 14 | ON-T1 / LATER | 4 | $M^{\rm sel}_E$ and prose (TAN → LATER) |
| P13 | A0e:90–288 B-floor, scope, $C_{\rm sel}$ remark, classes, B-unif | 199 | **LATER** (Prop th-select → Cor 2(ii), Cor 2G); not ON-T2 (§A.3 is self-contained) | off path | — (Remark B-csel "Values"/"power of $n$", ≈37 lines, is commentary: LATER.md) |
| P14 | A0d:123–158 Prop B-contract statement; A0i:402–406 intro | 41 | ON-T1, used once | 0 | inline its four events into the Thm 1 proof (INL); arbitrary $\sigma_*$, $\kappa_0$, "Moreover" constants (TAN) |
| P15 | A0i:684–730 Lemma B-aux-transfer | 47 | ON-T1, T1-only | 40 | "All real parameters" rational approximation 8 → 5 (WR); the VC inequality is already cited exactly |
| P16 | A0i:733–750 B-contract proof setup | 18 | ON-T1 | 8 | constants restated (INL) |
| P17 | A0i:776–801 good-event bound + probability | 26 | ON-T1 | 20 | WR |
| P18 | A0i:802–813 "General noise variance" | 12 | **OFF** | 0 | Thm 1 applies B-contract at $\sigma_*=1$ only (A0f (R-d), A1 Step 1): a second scale reduction (DUP) |
| P19 | A0c:128–211 Lemma B-scale + closing remark | 84 | ON-T1 (+LATER Cor 2G) | 40 | (b) and (d) inline into (c) (INL); state it in original units, so (f) and the response-scale detour go (BK); closing remark (TAN) |
| P20 | A0c:213–290 Lemma B-hell | 78 | ON-T1; (a) also LATER (A0h, Cor 2G, Cor 3) | 62 | (b) "whether or not columns of $\supp\beta^*$ are removed": the T1 path works on $\mathcal E^+$ only (TAN); trailing remark (TAN); WR |
| P21 | A0c:292–315 Lemma B-window | 24 | ON-T1 (last paragraph LATER) | 18 | the bound $q_n(M)\le(C_qM+1)\log n$ is re-derived in L-DES, B-des and A1 (DUP) |
| P22 | A0b:144–177 three scales, proof domain, thresholds | 34 | ON-T1 | 26 | thresholds paragraph duplicates A0a:59–71 (DUP) |
| P23 | A1:51–89, 108–116, 145–149: (I-1), (I-2), (I-3), (I-4)(c)(e), (I-6) | 61 | **OFF** | 0 | restatements of P5, P15, P19–P21 (DUP; overlaps Z-A) |
| P24 | A1:198–221 Lemma "retained and population support" | 24 | ON-T1 as bookkeeping | 3 | on $\mathcal E_1$ every column is retained, and the proof only uses the posterior on $\mathcal E^+$ (BK) |
| P25 | A1:268–280 Step 1 (scale) | 13 | ON-T1 | 7 | WR |
| P26 | A1:293–313 Step 4 (design event) | 21 | ON-T1 | 8 | re-derives B-des (iv), (v)(W) bullet by bullet (DUP) |
| | **Total on the T1 path** | **835** | | **≈470** | **≈365 lines ≈ 6 pp** (P23, P14, P16, P25, P26 ≈ 115 lines overlap Z-A) |

Not sized here: A0i:751–775 (posterior event, conditioning measurability, 25 lines) is Z-B's/Z-A's.

**ON vs OFF in the current text (835 lines).** About 470 lines are ON after tightening. About 365 lines are OFF or
removable: restatements, pass-through, tangents, the second scale reduction, the support bookkeeping. LATER: 199 lines
(P13) are off the T1 path. ON-T2: none of my §A.1 units, because §A.3 carries its own copies (see R1-X below).

**Which parts the theorems consume.**
- **Prop B-conc.** Thm 1 consumes (a) through (g), all through B-des. Thm 2 in the paper (§A.3) consumes none of them,
  because it uses `A2:scalar`, `A2:sampvar`, `A2:isometry`, `A2:snr` and `A2:design`. LATER consumers: B-floor (Prop
  th-select → Cor 2(ii), Cor 2G) uses (a), (c), (d), (e); Cor 2G and Cor 3 use B-des.
- **Lemma B-des.** Thm 1 consumes (P), (P$^+$), (i), (iii), (iv), (v)(DG→ND) and (v)(W). Item (ii) is consumed by
  nobody as an item: it is the definition of $\mathcal E_2$, used inside (e). The remarks are consumed by nobody.
- **Lemmas B-floor and B-unif.** Consumed by neither Thm 1 nor Thm 2 (§A.3). They are LATER.

### 1b. Working proof
| Unit | now | label | target | what goes |
|---|---|---|---|---|
| THM1.md C.1 (I-1), (I-3), (I-4)(c)–(e), (I-6) | ≈60 | OFF (restatements) | 0 | DUP; cite |
| THM1.md C.3 Lemma C.3, Step 1, Step 4 | 47 | ON | 15 | BK, DUP (as P24–P26) |
| [DES] `wave2/shared/L-DES.md` | 166 | ON | 70 | §1 frozen interface with the superseded old (iv) (TAN); §2 sources/crosswalk, §5 fidelity, §6 Lean note (BK) |
| `a6_snr/BRIDGE.md` | 182 | Part A ON-T1; Part B (Lemma BS) LATER (THM2 proves BS in its own file, B.4) | 60 | §0 history, §2.3 remarks 4–6 (TAN); §4 constants table (BK) |
| [SCA] `L-SCALE.md` | 119 | ON | 45 | as P19 |
| E_bridges `B1.md`, `B2core.md`, `B2.md` | 285 | ON (sources of P8–P11) | 200 | stale headers; old-A6 B1(c) (TAN) |
| [D12] D.0–D.3, D.4 Step 2 | ≈35 | ON | 25 | WR |
| [D12] D.1 $d_2$, D.4 "Consequences", D.6, D.7 | ≈25 | OFF | 0 | DIST-2 is not claimed (note 7) (TAN) |
| `B_transfer/T.md` | 203 | ON | 60 | cite Prop R in the form the paper already cites (Anthony–Shawe-Taylor 1993, via Boucheron–Bousquet–Lugosi 2005 Thm 5.1) (CIT, check by CIT-A); Appendix T.A, T.5 and the editorial note (TAN) |
| `B_transfer/H.md` | 117 | ON | 80 | H.7 (H-in) is unused (its own words) (TAN); H.8 (WR) |
| **Total** | **≈1,240** | | **≈555** | |

### 1c. Lean (import closure of `ThmD/Proof.lean` = 65 files, 17,694 lines)
Files of my block in that closure: Design B1 282, B2 823, BR 526, LDes 711; LinAlg 2,070; Hellinger 431; Dist/Transfer
plus 5 subfiles 1,306; Dist1.Numeric 166 and Pointwise 151; Scale 349; Probability.SubExp 867. Total ≈ 7,680.

At import level (closure of ThmD versus ThmS):
- **T1-only:** Transfer (1,306) and Dist1.Numeric/Pointwise (317).
- **SHARED with ThmS:** everything else in the list (Design, LinAlg, Hellinger via LemmaX.Defs, Scale via ThmS.Reduce,
  SubExp).

My declaration-level scan matches names, so it overconnects; read the counts as lower bounds on dead code. It finds
these declarations unreachable from all six mains (≈260 lines):

| File | Unreachable declarations (lines) |
|---|---|
| LDes | `Edes_prob_sample5` 34, `Edes_prob_data` 16, `rowLaw_prob`, `Edes_truth_iff`, `zrow_DX` (≈65) |
| SpectralCore | `one_sub_McSmooth_ge` 28, `one_sub_Msmooth_ge_inv` 20, … (58) |
| Proj | `colProj_unique` 19, `colProj_posSemidef` 10, … (37) |
| SubExp | `B1_1_lower_centered` 24 |
| Scale | `postProb_dH_affine` 13, … (17) |
| Dist1.Meas | 16 |
| SpectralDet | 14 |
| B1 | `B1b_support`, `B1a_one_le` (13) |
| B2 | `corrMat_eq_submatrix` (8) |
| Transfer.Comb | `mem_halfFam` (6) |

The Lean Dept should confirm these with an unused-declaration check.

## 2. Audit table

Columns: kind, location, finding, action, saving (paper; Lean), used elsewhere, risk, confidence.

| ID | kind (cat) | location | finding | action | saving | used elsewhere | risk | conf |
|---|---|---|---|---|---|---|---|---|
| ZC-1 | DUP+INL (R1, R2) | A0d:97–121 + A0e:18–88 | B-des restates B-conc item by item, and its proof is a list of "(x) is B-conc(y)" | one Design lemma, statement once, proofs in A0i | 49; Lean 0 (already one chain) | B-des: Cor 2G, Cor 3 (LATER, redirect: keep the label as alias); B-conc: B-floor (LATER) | none | H |
| ZC-2 | DUP (R1) | A1:51–149 (I-1)–(I-6); THM1.md C.1 | §A.2 restates every §A.1 input before using it | cite by label | 61 (+60 WP) | — | none; Z-A overlap | H |
| ZC-3 | DUP (R1) | A0i:802–813 | B-contract proves its own general-$\sigma_*$ reduction; Thm 1 reduces first (Step 1) and applies B-contract at $\sigma_*=1$ | delete | 12 | B-contract has no other user | none | H |
| ZC-4 | INL+TAN (R2, R3) | A0d:123–158, A0i:402–406, 733–750 | Prop B-contract is used once (Thm 1); its generality (any $\sigma_*$, $\kappa_0$, remainder as interface events) is unused | define the four events inside the Thm 1 proof | 51 | refs only in A0b, A0d, A0f, A0i, A1 | low; the role of the step is unchanged; Z-A overlap | H |
| ZC-5 | INL+BK (R2) | A0c:128–211 (B-scale) | (b) only feeds (c); (d) is two lines from (a)+(c); (f) is needed only because the lemma is stated on the response scale | state in original units: (a) posterior image, (c) distance, events, (e) truth | 44; Lean ≈60 | Cor 2G (A4) cites B-scale: redirect; §A.3 has its own `A2:invariance` (SHARED, see R1-X) | low | H |
| ZC-6 | BK (R3) | A1:198–221, THM1.md C.0 "two supports", C.3; A0d:125–128; A0c:280–284 | retained versus population support is tracked although the posterior is used only on $\mathcal E^+$, where all columns are retained | one sentence in Step 4 | ≈30 | none | none (C.5 already charges $\{p_{\rm ret}<p\}$ to $\mathcal E^{+c}$) | H |
| ZC-7 | DUP (R1) | A1:293–313; THM1.md Step 4 | Step 4 re-derives (E), (C), (ND) from (iii), (iv)′, (v) | cite the Design lemma | 13 | — | none | H |
| ZC-8 | DUP (R1) | A0i:237–266 (b) | the upper-tail Chernoff display of (a) is repeated for $\xi$ | "(a)'s second bound with $\xi$ for $\zeta_{\cdot j}$" | 14; Lean ≈50 (BR `E0_prob_sample` reuses B1's `B1a_col` tail) | — | none | H |
| ZC-9 | TAN (R3) | A0i:285–296, (c) Step 1 | the kernel of $\mathsf R_T$ is trivial when A5 holds on $\lvert T\rvert\le q$, which Thm 1 always has | drop Step 1 and the $\rho_T$ finiteness argument; keep $\mathsf R_T^{-1/2}$ | 11 | LATER consumers of (c) (B-floor; Cor 2G and Cor 3 through B-des): keep if one uses (c) without A5 | low | M |
| ZC-10 | WR (R2) | A0i:359–375 (e) | longer than the one-identity form of §A.3 (B.1) | adopt the identity | 7 | — | none | H |
| ZC-11 | TAN (R3) | A0c:213–290 (b) and the remark after it | "whether or not columns are removed" generality; "used only…" remark | cut | 8 | (a) is used LATER (A0h, A4, A5); (b) is Thm 1 only | none | H |
| ZC-12 | DUP (R1) | A0c:292–315; A0e:24, 65–66; A1:62–67 | the window bound and $s_0\le q_n(M)$ are proved three times | once, in B-window | 8 | — | none | H |
| ZC-13 | WR (R2) | A0i:684–730 (transfer) | the rational-approximation paragraph is longer than needed | shorten; keep the countable class (measurability) | 7 | T1-only | none | H |
| ZC-14 | CIT (R4), WP only | `B_transfer/T.md` §T.1–T.4 | the WP re-proves the VC relative-deviation inequality that the paper cites (Anthony–Shawe-Taylor 1993; BBL 2005 Thm 5.1: $4S(2n)e^{-n\eta^2/4}$) | WP cites what the paper cites (CIT-A to check) | WP ≈140 | paper unchanged; Lean must still prove it | low | M |
| ZC-15 | DUP (R1) | A0b:173–177 vs A0a:59–71 | thresholds and onsets explained twice | keep A0a | 8 | — | none | H |
| ZC-16 | TAN (R3) | WP: [D12] D.1 $d_2$, D.6, D.7, D.4 "Consequences"; H.7; T.A; L-DES §1, old (iv); BRIDGE Part B, §4 | DIST-2 and old-A6 material, unused corollaries | drop from the T1 dossier | WP ≈160 | BRIDGE Part B: Cor M1(ii) (LATER) | none | H |
| ZC-17 | DUP (R1), Lean | `Design/B2.lean:443–628` vs `LinAlg/Net.lean` | B2 wraps the generic net (`exists_netQ`, `netQ_*`, `Qemp_lower_of_net`) around `exists_net_linear` and `quad_lower_of_net` | call Net directly | Lean ≈40 | ThmS (SHARED) | none | M |
| ZC-18 | TAN (R3), Lean | §1c list | ≈260 Lean lines unreachable from all six mains | delete after an unused-declaration check | Lean ≈260 | none, by construction | none | M |
| R1-X | DUP across theorems (SHARED) | §A.3 Part B (`A2_thm2.tex`:204–388) vs §A.1 (B-aux-subg, B-conc(a)(c)(d)(e), BRIDGE BS) and `A2:invariance` vs B-scale(a) | the paper proves the same scalar facts, sample-variance event, sparse lower isometry and invariance twice | one copy for both (joint cell; T1 lead decides, T2 co-signs) | paper ≈120 in total (not on the T1 path) | Thm 2 (ON-T2), LATER | none; constants identical ($c_1,c_2$, $\tfrac45$/$\tfrac12$ net) | H |

## 3. Top cuts (safe, same proof), by size
1. **ZC-2 + ZC-7 + ZC-4.** Stop restating §A.1 inside §A.2, and inline the single-use Prop B-contract without its unused
   generality. Saves ≈125 paper lines (overlaps Z-A) and ≈75 WP lines. Kinds: DUP, INL, TAN.
2. **ZC-1.** Merge Prop B-conc and Lemma B-des into one Design lemma, stated once, with unit noise from the start.
   Saves ≈50 lines. Kinds: DUP, INL, BK.
3. **ZC-5 + ZC-3.** The scale lemma in original units, used once; drop the second scale reduction inside B-contract.
   Saves ≈56 paper lines and ≈60 Lean lines. Kinds: INL, BK, DUP.
4. **ZC-6.** Retained-versus-population support bookkeeping. Saves ≈30 lines. Kind: BK.
5. **ZC-8 + ZC-9 + ZC-10 + ZC-12.** Duplicate tails and the kernel case in the design proofs. Saves ≈40 lines. Kinds:
   DUP, TAN, WR.

Plus, outside the T1 path: **R1-X** (≈120 paper lines, joint cell) and the Lean items ZC-17 and ZC-18 (≈300 lines).

## 4. Old ↔ new correspondence (my block; for CP-B)
| Old item | New item | Role kept |
|---|---|---|
| Prop B-conc (a)–(g) + Lemma B-des (P)(P$^+$)(i)(iii)(iv)(v)(W) | Design lemma, same items, same events $\mathcal E_1\cap\mathcal E_2(q_n(M))\cap\mathcal E_0$, same bound $5p\,e^{-c_2n/L^4}$, same $c_1,c_2,g_0,c_D,M_E,M_C$ | the design event supplies (E), (C), (ND), $p_{\rm ret}=p$ |
| B-conc proofs (a)–(g) | same proofs; (b) cites (a)'s tail; (c) without the kernel step; (e) via one identity | unchanged arguments |
| B-des (ii), remarks | — | restatements |
| Lemma B-aux-transfer | same lemma, same $\eta_n^2$, same citations | sample → population on $\lvert\operatorname{supp}u\rvert\le d_{\rm tr}$ |
| Prop B-contract (statement, unit-noise proof) | four events $\mathcal E^{\rm if}_t,\mathcal E^{\rm tr}_t,\mathcal E^{\rm int}_t,\mathcal E^{\rm post}_t$ defined in the Thm 1 proof; the same bound (D.3) $d_H^2\le(v-1)^2+\tfrac12\{\bar\varepsilon^2+\lVert\hat\mu-\mu\rVert^2/n\}+\eta_n^2$ and $C_T=4[34(A+7)+8]$ | same good event, same union bound |
| Prop B-contract "General noise variance" | — | duplicate of Thm 1 Step 1 |
| Lemma B-scale (a)–(f) | Scale lemma: posterior image, distance invariance, events, truth (original units) | Step 1 |
| Lemma B-hell (a), (b) | same, minus the dropped-column clause | pointwise Hellinger bound + in-sample identity |
| Lemma B-window (a), (b) | same | window and $n_M$ |
| A1 Lemma "retained/population support" | one sentence in Step 4 | bookkeeping |

## 5. Owner options (route changes; not adopted, nothing built on them)
- **O-1. Transfer from the Gram event** (my hypothesis 1).
  - *Finding.* The Gram floor and the transfer are not two net arguments. $\mathcal E_2(q)$ is a sub-Gaussian net
    argument. The transfer is distribution-free VC theory (Sauer, relative deviations).
  - *Idea.* Under A4, $\mathcal E_2(q_n(M))$ already gives $E_x\Delta(x)^2\le2n^{-1}\sum_i\Delta(x_i)^2$ for every
    draw with $\lvert\operatorname{supp}(b-\beta^*)\rvert\le q_n(M)$. Write $\Delta=a'+w^\top\zeta$; then
    $E_x\Delta^2=a'^2+\operatorname{Var}(w^\top\zeta)$. Outside $B_X$ the support is at most
    $2s+\lceil32M/C_\star^2\rceil\le C_qM\log n$ once $\log n\ge3$, which $n_0^{\rm A}\ge1296$ covers.
  - *Effect.* This gives (D.3) with $\eta_n^2=0$. It drops $\mathcal T_{1,t}$, $d_1$, $C_T$, Lemma T and the truncation
    $\min\{1,\cdot\}$.
  - *Constants.* $C^{(k)}$ can only decrease, or $C_\star$ can be kept as it is (R-c).
  - *Saving.* ≈75 paper lines, ≈210 WP lines, ≈1,300 Lean lines (Transfer subtree plus `etaSq_le` and `d_succ_le`;
    ≈+100 Lean lines to use `E2` and `integral_shift_sq`).
  - *Why it is an option only.* It changes the good event. It is the largest single saving in my block.
- **O-2. $\mathcal E_1$ from a two-sided $\mathcal E_2$.**
  - *Idea.* The net step already shows $\rho_T^2\le200/81$, so make $\mathcal E_2$ two-sided at no probability cost.
    Then $\hat s_j^2/\operatorname{Var}(x_j)\in[\tfrac12,\tfrac{100}{27}]$, and $g_0=c_\psi/8$ survives
    ($0.135\,c_\psi\ge c_\psi/8$).
  - *Saving.* ≈25 T1-path lines; 0 in Lean ($\mathcal E_1$ is SHARED with ThmS).
  - *Why it is an option only.* It changes an event.
- **O-3. $\mathcal E_0$ absorbed into a two-sided $\mathcal E_2$.**
  - *Saving.* ≈30 paper lines, ≈100 Lean lines.
  - *Cost.* It moves the internal $M_E$ from $2\bar\kappa$ to $200\bar\kappa/81$ (so $C_\star$ grows, which is worse),
    or a finer net moves $c_2$ (and so $n_B$, $n_R$). Not recommended.
- **O-4. Another Hellinger route** (my hypothesis 3).
  - With Lemma T kept, the truncation is forced, and the chain closed-form affinity → pointwise bound → identity is
    already minimal.
  - The only shorter chain is O-1's untruncated $E_x\Delta^2$ form. No separate saving.
- **O-5. Citing the $\mathcal E_2$ concentration** (my hypothesis 2; pointer only, CIT-A owns it).
  - Vershynin, *HDP* (2018), Thm 4.6.1 and Ex. 4.7.3, assume mean-zero (isotropic) sub-Gaussian rows.
    $\check\zeta=(1,\zeta_T)$ is not mean-zero, and the absolute constants are unspecified (so is $c_2$). Rudelson–Zhou
    (2013) has the same issues.
  - Not an exact citation of the step the proof does. Saving ≈65 lines if the owner accepted it.
- **O-6. Feed the Gram floor to Lemma X instead of the interfaces (C) and (ND).**
  - It changes a main lemma's interface (Z-B's block). Saving ≈15 lines.

## 6. Open questions for the lead
1. **Z-A overlap.** ZC-2, ZC-4 and ZC-7 overlap Z-A's assembly cuts. Count them once, under whichever ledger the lead
   prefers.
2. **ZC-9.** Do Cor 2G or Cor 3 use B-des (P) without A5 on the window? If one does, keep (c) Step 1 for them, and Thm 1
   simply does not need it.
3. **R1-X (§A.3 vs §A.1 duplicate design machinery).** This is ≈120 paper lines, outside the T1 path. It needs the
   joint cell (T1 decides, T2 co-signs).
4. **ZC-14.** CIT-A should confirm the exact form of the Anthony–Shawe-Taylor bound ($4S(2n)e^{-n\eta^2/4}$, ratio
   form) that the paper already cites. Then the WP can drop T.md §T.1–T.4. The paper and Lean are unchanged.
5. **O-1.** This is the largest saving in my block (≈1,300 Lean lines). It is worth putting to the owner as an option,
   with the one-paragraph sketch above.
6. **Blockers.** None.
