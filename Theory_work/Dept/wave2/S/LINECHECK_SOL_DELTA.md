# Sol delta line check (OPUS-1)

**Base** `5da5aea7` · **Head** `437296c2` · **Overall verdict** VERIFIED-WITH-AMENDMENTS

**Counts** 25 VERIFIED, 6 VERIFIED-WITH-AMENDMENTS (2 substantive interface clarifications and 4 NITPICK), 0 ERROR.

Reviewed the full diff under `Theory_work/Dept/wave2/` against LOCK v1.0.1 at `f47c99eb`. Thm S(a), Thm S(b) in the note-(5) form and Cor S1 follow by the revised route. The amendments concern the shared interfaces, source attribution and check records. The fixed-design core is used at its checked interface.

| Item at head | Verdict | Check |
|---|---|---|
| S01 · PROOF header, mathematical statements and note (5), lines 3–34 | VERIFIED | Version commits and R1 status match the history and records. The locked mathematical statements agree with [LS] lines 200–212 and 247–252. The marked abridgment preserves the quantifiers, dependence, two onsets and limit along the beta-min tail. The pointer to [LS] lines 227–240 covers the full note. |
| S02 · PROOF consumes table, lines 38–46 | VERIFIED | The two losses and row classes agree with L-RAND(U). SL0 is C-PACK:SL0@1.0.1, registry row 71. W2-APP:POST@1.0.7, row 153, is cited for the diagonal proof argument at lines 58–66, with the witness completion supplied in L-RAND. Prop. LB@1.0.1, row 346, has the two stated conditions, bound and source span. The hashes below agree. |
| S03 · PROOF route and T-24, lines 54–66, 194 | VERIFIED | [MPP] §2 S-4 uses the completed pair from B3 A-2 and [TC] line 31 scopes that requirement to the primary route. Step 3 uses a Borel zero extension of the tail kernel and Step 4 charges the full design complement. The R1 response approves this route. The sequence-level statement alone gives no class-uniform constants without a further argument. |
| S04 · PROOF Step 0, lines 69–79 | VERIFIED | The reduction on the proof domain preserves the model marginal and raw labels. The positive deterministic response scaling preserves nonconstancy, the support, the effects $b_j$, the design hypotheses and the beta-min onset. The rescaled coefficient convention agrees with L-FLOOR. A1 permits the truth's scale to vary by row, and the reduced noise variance is identically one along the sequence. |
| S05 · PROOF Step 1 and floor onset | VERIFIED | The single A4–A5 onset at $C_q+1$ and the three numerical thresholds give $(H_n)$. On $\mathcal A_n$ the fixed pair has the required class membership for its actual support size. BM membership is used for (b) only. |
| S06 · PROOF Step 2, lines 100–116 | VERIFIED | Full retention preserves the labels, and both pairs have centred response $X\theta^*+Ce$. Conditional on the design, $Ce$ has a density on $\mathbf1^\perp$, so the constant-response event is null. The fixed-design identity is now restricted to the domain. Inclusion $J_n\subseteq J_n^{\rm samp}(c)$ gives $Z_n^{(a)}\le Z^{\rm(iv)}$, and the (b) loss equals $Z^{\rm(i)}$, almost surely on $\mathcal A_n$. |
| S07 · PROOF Step 3, lines 118–130 | VERIFIED | The finite maxima work because the tail events shrink in the multiplier and the row meets the corresponding onset. The raw-design good set is Borel, the score kernel is Borel on it, and zero extension never evaluates the pair off that set. Independence yields the product integral. Its inner integral is bounded by $\eta\mathbf1_{\mathcal A_n}$ for either applicable class. |
| S08 · PROOF Step 4 SOL-1 onset, lines 133–139 | VERIFIED | The exponential bound tends to zero and is decreasing after $AL^4/c_2$. Since $c=C_\beta^2/16>c_0(s,A)$, taking the ceiling at the largest $c_0$ covers each support-specific $[{\rm T03R}]$ (C10) threshold. The extra max term preserves the prescribed dependence and the existing uniform bound. |
| S09 · PROOF Step 4(a)–(b), lines 141–154, and T-10/T-14 | VERIFIED | Both failure events include $\mathcal D_n^c$ at every threshold, including $K_\varepsilon r_n\ge1$. On $\mathcal A_n$ any remaining failure is in the relevant fixed-design tail up to the null response event. The bounds $\varepsilon/2+\varepsilon/2$ hold at the two displayed onsets. Taking the $\varepsilon=1/2$ constants also covers $\varepsilon\ge1$. Part (a) uses no $n_\beta$. |
| S10 · PROOF Step 4 PIP/HPM/MPM, lines 148–161 | VERIFIED | Missing an individual strong predictor implies missing the strong set. The raw-index zero extension makes the (b) PIP bound deterministic on the entire domain, including when $S_0$ is infeasible. Eventually $K_\varepsilon r_n<1/2$; success then excludes the sentinel and gives $\Pi(S_0)>1/2$, forcing the unique global HPM and the MPM to equal $S_0$. |
| S11 · PROOF Step 5, lines 163–169, and corollary onsets | VERIFIED | $C_\beta=C_{\rm sel}(s,A)+1$. The stated inequality in $\log n/n$ suffices for A7′(b) for every row from its least qualifying integer onward since $\log n/n$ decreases for $n\ge3$. Thus $n_\beta\le n^*(\underline b,\varphi,A,s)$; the other two onsets carry over from S(b). |
| S12 · PROOF §5 and T-20 | VERIFIED | The deferred per-row remark was removed as ruled. The two numeric multipliers reproduce [LS] note (1): $4\sqrt{775.55}\approx111.4$, and with $p=n^2$, $\sqrt{8(775.55)/2.5}\approx49.8$. Both are sufficient multipliers of $\sqrt{\log(p\sqrt n)/n}$ on $\varphi b_{\min}$, in the stated regimes. |
| S13 · PROOF T-25, T-30 and Lean annotations | VERIFIED | T-25 matches the DIST labels checked at F01. On the response scale $Q_S^c=s_y^2Q_S$, and the IG parameter becomes $b_0s_y^2+Q_S^c/2$ while $a_0=b_0=0.01$ on the working scale. Step 2's independence/conditioning annotation and the P4 consumer agree with the Lean plan, lines 33 and 52. |
| S14 · PROOF §8, STATUS and R1 records | VERIFIED | The earlier record has 14 VERIFIED and 7 VERIFIED-WITH-AMENDMENTS. Commits `b1527ade` and `22fce272` carry the applied first review and R1 triage, respectively. R1 triage, response, proof and status agree on the route, adopted fixes and deferred scope. The note-(7) source gives the cited case-(i) expectation estimate at `C_expectation.md:8–15`. Its application remains a separate check. |
| S15 · PROOF T-18 status language, line 190 | VERIFIED-WITH-AMENDMENTS | NITPICK. The proof header now says PROMISING, while the cited Wave 2 shared files say DRAFT. |
| F01 · L-FLOOR introduction and T-25 | VERIFIED | B3's current hash and drift status match Reconciliation D16. The retained arithmetic uses the A-1 clip. The DIST crosswalk is accurate at `W3-DIST/STATEMENT.md:175–180`; B3's Remark 1 at line 89 confirms its two older floor labels. |
| F02 · L-FLOOR deterministic interface, lines 48–51 | VERIFIED-WITH-AMENDMENTS | SUBSTANTIVE. With the enclosing $1\le s_0\le s$ premise, (i)–(vii) use the deterministic event, the current-row A5 floor and A7′(a) as stated. For standalone use, repeat $s_0\ge1$: A2 alone permits $S_0=\emptyset$, and the $J=\emptyset$ clause of (iii) is then an eigenvalue assertion on an empty Gram matrix. E2(ii) used in (iv) also requires $s_0\ge1$. The general-unit (v) identity follows from the definition of $b_j$. |
| F03 · L-FLOOR source table, lines 70–77 | VERIFIED | B1 lines 10–17 and B2-core lines 12–16 match the displayed excerpts after normalisation. B2 lines 19–24, 32–35 and 45–48 support the two floor premises, probability/onset and Gram identity. W3P lines 36–39 and T03R lines 49–54 support the cutoff and all the added restrictions. The independent E2(ii) check is at §9 of the specified Lead-D file at `d5d91ff8`, marked VERIFIED for the same T03R hash. The identifiers and check statuses match registry rows 344 and 500–502 and the L4 Sol review. |
| F04 · L-FLOOR Step 0, lines 81–87 | VERIFIED | The ceiling bound holds for $n\ge3$. A4–A5 at $C_q+1$ supply the window clause from $\max(3,n_{C_q+1})$. Adding $2s$ and $n_B$ supplies the whole of $(H_n)$. |
| F05 · L-FLOOR Step 2, SOL-2 energy, lines 94–102 | VERIFIED-WITH-AMENDMENTS | NITPICK (source span only). The displayed triangle inequality and squaring follow from the $\mathcal E_1$ upper variance ratio and A2/A6. They are deterministic. The cited B1 span contains the triangle bound at lines 67–69, and line 70 is the squared bound. |
| F06 · L-FLOOR Step 4 clip and row A5, lines 123–130 | VERIFIED | The stated $p=2,s_0=1,n=100$ example gives $K=m_n^\sharp=q_n=2$. The clipped inequality and the resulting lower bound hold. B2 lines 45–52 give the Rayleigh inequality from the two sample events and the row's A5 floor, with no sub-Gaussian premise in that calculation. |
| F07 · L-FLOOR Step 6 and revised pointer, lines 139–151 | VERIFIED | Each coordinate membership test is Borel on full retention, including a constant-false test for $j\notin S_0$. These tests generate the discrete sigma-algebra of the finite set space. The consumer's zero-extension calculation is now in S Step 3. |
| R01 · L-RAND frozen (T) and the (T)/(Q) split, lines 4–9, 41–46 | VERIFIED-WITH-AMENDMENTS | SUBSTANTIVE. (T) can be read using the general-noise definition in W3P 5(b) and the frozen L-T03♯ row. Write that definition explicitly to prevent applying the unit-noise strong set from (U)/(Q) to the unscaled coefficients in (T). With that scale accounted for, W3P item 6 supplies the joint-law conclusions. Its deterministic BM-∞ envelope also implies any one fixed BM constant eventually. |
| R02 · L-RAND errata (U)/(Q), lines 11–22, 36–39, 48–53 | VERIFIED | The R1 response registers the errata. (U) gives both tails with common class-only constants. (Q) changes equality to a.s. domination on the right class, which preserves the tail inclusion. The inequality is a row-wise statement; only the $O_P(r_n)$ corollary uses $P(\mathcal A_n^c)\to0$. |
| R03 · L-RAND Step 1 witness, lines 56–62 | VERIFIED | The dimensions permit $p=s_0+1$ orthonormal centred columns. After multiplying by $\sqrt{n-1}$ the two Gram floors hold, and $t^2=M/s_0$ gives exactly the support, energy and BM claimed by the onset. This construction works for every sufficiently large row in both classes. |
| R04 · L-RAND Step 2 and canonical pair, lines 64–75 | VERIFIED-WITH-AMENDMENTS | NITPICK. Interlacing the bad rows with witnesses produces one deterministic R1 sequence and contradicts each sequence-level rate. Taking componentwise maxima gives common constants. Specify the admissible integers for the least-pair rule, as is already implicit in using $k\in\mathbb N$. Over all of $\mathbb Z$ there is no least multiplier for $\eta\ge1$. |
| R05 · L-RAND Step 3 and remarks, lines 77–89 | VERIFIED | The almost-sure inequality justifies “up to a null event.” Write $\mathcal A_n=\Xi_n^{-1}(B_n)$ for a measurable subset of the design space; this is the good set meant in line 78. Restriction of the Borel kernel to $B_n$ followed by zero extension and independence gives the product integral, bounded by $\eta$. Conditioning on the pair in (T) and on the raw design for S uses the respective independence assumptions. |
| C01 · L-T03♯ source scope and added summaries, lines 9–43 | VERIFIED | W3P lines 63–90 support the displayed regime, hypotheses, (i), PIP/MPM/HPM results and 5(a),(b). T03R line 168 states the corresponding (ii)/(iii) results. Under the joint law, bounded loss and convergence in probability give expectation convergence, and Markov's inequality yields the HPM bound. The strict score maximiser follows from $\pi(S_0)>1/2$. The archival scope is global posterior selection. T03R lines 170 and 201–203 support the onset attribution. |
| C02 · L-T03♯ check record, lines 45–47 | VERIFIED-WITH-AMENDMENTS | NITPICK. The earlier Sol source-scope paragraph explicitly covers the two rates and their premises. Attribute the added (ii)/(iii) citation check to this delta record. |
| C03 · L-SCORE source attribution and invariance, lines 5–10, 44, 52–54 | VERIFIED | The archive and W3-T03ACC copies of [P1]/[P3] have the same LF hashes. The lemma labels and scoped checks agree with Reconciliation T2–T3 and registry row 483. W3P lines 21–29 give the working model and score; the conditional NIG laws and scaling follow from the calculation in L-SCORE. Both $n$ and $p_{\rm ret}$ are unchanged by response rescaling or standardising an already standardised retained design. |
| C04 · L-POST and record-only additions | VERIFIED | `L-POST.md` has an empty commit diff. Its changed citation in S02 agrees with SL0 at `I4_SL_corollaries.md:20–30`; the zero extension and strong-set event inclusion are given in L-POST itself. `LINECHECK_SOL.md` is the initial check record against the base; its source checks relevant to the edits agree with the pinned files. The new status/triage/response records are covered at S14. |

## Amendments

### F02 — SUBSTANTIVE, standalone deterministic interface

Old: “setting, A2, A3, A6, A7′(a), positive finite population variances, and A5 through $q_n$ at this row.”

New: “setting, A2 with $1\le s_0\le s$, A3, A6, A7′(a), positive finite population variances, and A5 through $q_n$ at this row.”

### R01 — SUBSTANTIVE, general-noise transfer interface

Replace the passage from “Under BM with common $c>c_0$” through “the corresponding maximum PIP deficit on the strong set.”

> If BM holds on those events with a common fixed constant $c_{\rm BM}>c_0$, L-T03♯(i)–(iii) hold under the joint law, including the PIP, MPM and global-HPM conclusions. Without requiring BM, [W3P] 5(a),(b) hold under the joint law: $\pi(S\supsetneq S_0)=O_P(r_n)$, and for every fixed $c>c_0$, with $J^{\rm samp}_{n,\sigma_*}(c):=\{j\in S_0:\theta_j^{*2}\ge c\sigma_*^2\log n/(n\varphi_0^2)\}$, $\pi(S\not\supseteq J^{\rm samp}_{n,\sigma_*}(c))=O_P(r_n)$ and $\max_{j\in J^{\rm samp}_{n,\sigma_*}(c)}(1-\mathrm{PIP}_j)=O_P(r_n)$, vacuously for the empty set. This is L-T03♯(iv) with the noise variance carried in the threshold.

The source reading is correct. The alternative reading with the unit-noise threshold and unscaled coefficients would be false. For example, take two centred orthogonal columns of squared norm $n-1$, $\varphi_0=1$, $S_0=\{1\}$, $\theta_1^{*2}=c\log n/n$, fixed $\sigma_*^2>c>c_0$, and the entire deterministic design space as the good event. Both floors and the energy bound hold for all sufficiently large rows. The unit-noise set contains predictor 1. By the coded score, for each $S\subseteq\{2\}$, the determinant ratio for adding 1 is $n$, the prior ratio is constant in $n$, and $(Q_S-Q_{S\cup\{1\}})/\log n\to c/\sigma_*^2$ in probability. Indeed $s_y^2\to\sigma_*^2$ and the projection on the first unit column is $(\sqrt{n-1}\theta_1^*+O_P(1))/s_y$; the ridge multiplier tends to one. Also $Q_S/n\to1$ in probability. The log posterior odds for adding 1, divided by $\log n$, tend to $-1/2+c/(2\sigma_*^2)<0$. Hence $\mathrm{PIP}_1\to0$ in probability. The general-noise set in W3P excludes this predictor, as required.

### F05 — NITPICK, B1 source span

Old: `B1.md:66-69`. New: `B1.md:67-70`.

### R04 — NITPICK, admissible integers for the pair rule

Old: “the least integer $K$ for which some $N$ works, then the least such $N$”.

New: “the least positive integer $K$ for which the tail bound holds for all rows from some integer $N\ge N_0$ onward, then the least such $N$”.

### C02 — NITPICK, provenance of the citation check

Old: “Quotes, line references, shas and registry rows verified by Astra (Lead-S adviser, 2026-11-28) and by the Sol line check (`Dept/wave2/S/LINECHECK_SOL.md`, "L-RAND — source scope").”

New: “Astra (Lead-S adviser, 2026-11-28) checked the quotes, line references, shas and registry rows. The original Sol check covered the two rate inputs (`Dept/wave2/S/LINECHECK_SOL.md`, ‘L-RAND — source scope’). The additions are checked in `Dept/wave2/S/LINECHECK_SOL_DELTA.md`.”

### S15 — NITPICK, T-18 status language

Old: “headers DRAFT; old files cited by registry row + sha”.

New: “PROOF header PROMISING; shared lemma headers DRAFT; prior results cited by registry row and sha where applicable”.

## File hash and source ledger

Recomputed these first 16 hexadecimal digits of SHA-256 after LF normalisation. Paths are relative to `Theory_work/`. Archive paths are defined explicitly at `Wave3/W3-POST/STATEMENT.md:8–13`.

| File | Prefix |
|---|---|
| `Wave3/W3-POST/STATEMENT.md` | `48d0db53bdb1adaa` |
| `Wave3/W3-POST/lemmas/LB_rate_lower_bound.md` | `0bd7b77fc252403d` |
| `Wave2/W2-APP/lemmas/L1_POST.md` | `38d0d65010d1c3cc` |
| `Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md` | `1497376391655759` |
| `Wave3/W3-DIST/work/E_bridges/B1.md` | `9c06b7ffabb109ce` |
| `Wave3/W3-DIST/work/E_bridges/B2core.md` | `77eaa30c4d7ba5ef` |
| `Wave3/W3-DIST/work/E_bridges/B2.md` | `5c1328b5bad99922` |
| `Wave3/W3-DIST/work/E_bridges/B3.md` | `2caeb0ea293b1e43` |
| `Wave3/W3-T03ACC/sources/P1/PROOF_v3.tex` and archive [P1] | `585fe943e7766bf0` |
| `Wave3/W3-T03ACC/sources/P3/PROOF_v2.tex` and archive [P3] | `bbc0bc0a346a5147` |
| `Wave1C/C-PACK/lemmas/I4_SL_corollaries.md` | `8c7f8dadd2025258` |
