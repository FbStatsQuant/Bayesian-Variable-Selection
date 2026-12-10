# Theorem 3 (`thm:mis`): reduction analysis for the Pod 3 plan (lead theorist, Fable 5.2)

Planning wave, 2026-12-09. Nothing in the paper or in `Lean/` was edited. Sources read: `A3_thm3.tex` l.1–568 and
l.752–904 in full; `Theory_work/Dept/t3/THM3.md` (Part A, notes 1–12, outline of C and D); the frozen Lean at
`lean-thm3-original` (all 11 `ThmM` modules, declaration level; `lemma_H`, `lemma_F1_iii`, `PostP` §4 and `Proof.lean`
line by line); `THM3_FABLE.md` (verifier); the current §A.1 files `A0c_tools.tex`, `A0t_tools.tex`; `B_assumptions.tex`
l.370–504; `B2_result_remarks.tex` l.56–125; the Cor 2 scout.

**Main finding.** Almost all of the length that can go is duplication, not mathematics: Theorem 3 re-proves four
lemmas that §A.1 now holds in one copy, runs the proof of (i) twice, repeats Appendix B's Proposition B.3 with its
proof, and carries an audit section of pointers. Removing these needs **no Lean change**: the frozen Lean already
takes the same four lemmas from the baseline and follows only one of the two routes of (i). I found no route change
that buys more than a few paper lines; the three I examined are listed and not recommended.

**Three facts the plan should know first.**
1. The usage map (`A1_USAGE_MAP.md`, built at `c65882c3`) is stale for Theorem 3. `A0h_proof_M.tex` and the twins
   `lem:B-pop`, `lem:B-F1`, `lem:B-F2`, `lem:B-red` no longer exist; `A3:M0`, `A3:F1`, `A3:F2`, `A3:R` are now the
   only copies. The posterior algebra moved to `A0t_tools.tex` (labels `A2:*`, `A0t:*`).
2. No Lean module outside `Lean/SmcBvs/ThmM/` imports `ThmM` on any ref (checked: both tags, `lean/cor2*`,
   `lean/cor2g*`, `lean/thm4`, `lean/p1b-cor2g`, `dept/theory-cor3`). Only the root `SmcBvs.lean` lists it.
   `Cor2/Proof.lean` and `Cor2/LemmaR.lean` import `ThmD`, `ThmS`, `Cor2G` only. A Cor 3 Lean does not exist yet.
3. `A3_thm3.tex` has not changed since the build of `main.pdf` (`d5167480b`), so the PDF calibrates the pages.

---

## 1. Where the length is

Calibration from `main.pdf` (heading positions, `pdftotext`): §A.4 runs from p.130.68 to p.147.00 = **16.3 pp for
904 lines (55.4 lines/page)**. Theorem 3 proper (l.1–568) = **10.0 pp** (56.7 lines/page); Cor 2 (l.569–751) = 3.3 pp;
notes (l.752–775) = 0.4 pp; complements (l.776–904) = 2.6 pp.

| A3 lines | Content | Lines | Pages | Lean (tag `lean-thm3-original`) |
|---|---|---|---|---|
| 1–15 | Heading, organisation | 15 | 0.17 | — |
| 16–81 | Conventions, notation, measurability, elementary facts | 66 | 1.15 | `Statement` 176 (definitions); `ScoreF1` l.29–127 (regular index, eq. `A3:rss`) |
| 82–122 | Inputs (I-1)–(I-8), restated | 41 | 0.87 | baseline (`Posterior/ClosedForm`, `LinAlg/Spectral*`, `ThmS/Summaries`); `LILCore` 1076 = (I-6); Mathlib strong law in `LimitsF2.slln_ae` |
| 123–152 | Lemma P + proof | 30 | 0.38 | `PostP` §1 l.42–190 (IG moments), §4 l.374–518 (conditional law, on the baseline's `slabG_mul_likG_eq`) |
| 153–202 | Lemma M0 + proof | 50 | 0.80 | `PopM0` 1123 |
| 203–245 | Lemma F1 + proof + remark | 43 | 0.76 | `ScoreF1` l.301–551 (and l.129–300, least-squares design, used by (iii)) |
| 246–296 | Lemma F2 + proof | 51 | 0.76 | `LimitsF2` 801 |
| 297–328 | Proof of (ii) + remark | 32 | 0.59 | `PartII` 326 |
| 329–432 | Proof of (i): Lemma H (23), Steps 1–4 (77), remark (4) | 104 | 1.84 | `PostP` §2 l.192–208, §3 l.210–372, §5–8 l.520–1124; `PartI` 504 |
| 433–513 | Proof of (iii): Lemma L (25), Steps 1–3 (50), remark (6) | 81 | 1.49 | `LIL` 309 (+ `LILCore`); `PartIII` 496 |
| 514–568 | The setting and the remarks (nine bullets) | 55 | 1.20 | none (conclusion (0) = `lemma_M0_e`; "defined posterior eventually" = `PartII.eventually_not_exceptional_of_mem_Omega0`; `Proof` 75 assembles) |
| **1–568** | **Theorem 3 proper** | **568** | **10.0** | **`ThmM` 6561** |
| 776–891 | Complements: Proposition N + proof + reading (106), "how the two results fit" (10) | 116 | 2.32 | none (Proposition N is not formalised) |
| 893–904 | Complements on the Cor 2 side: lower bound on $C_\beta$, related work | 12 | 0.28 | none |

Lines 569–775 are Cor 2's (scout and Astra re-verification); they are not analysed here.

---

## 2. Candidate reductions

Order: by size and safety. **Z = zero-Lean** (prose and citations only; every Lean lemma keeps its statement and its
proof). **R = route change** (Lean re-proof). Page figures use 56.7 lines/page (49.6 in the complements, measured).

### Z1. Complements: drop the second copy of Proposition N and of the two notes (l.776–904)

- **What is duplicated.** `B_assumptions.tex` l.401–463 states and proves `prop:B-A8b` (printed Proposition B.3,
  PDF p.231): the same law ($x_1\sim t_\gamma$, $x_2\sim N(0,1)$, $y=\xi\abs{x_1}$), the same four items, the same
  proof: (3) from the closed form, $w(1)/w(0)=\tfrac13$, $D_{\{1\}}=n$, $Q_{\{1\}}=(n-1)\{1-(1-1/n)r^2\}$, odds
  $\ge\tfrac13n^{-1/2}\exp\{(n-1)r^2/3\}$; (4) Durrett Thm 3.8.2 for the norming, Feller XVII.5–6 for a limit with a
  density, the convergence-of-types step, then Slutsky and portmanteau for $(n-1)r^2/n^{4/\gamma-1}$. A3's copy
  differs only in wording (it spells the types lemma in six lines instead of three). "How the two results fit
  together" (l.883–891) is `B_assumptions.tex` l.496–499 ("Relation to A8"). "Some lower bound on $C_\beta$"
  (l.893–901) is `prop:B-Cbeta` (`B_assumptions.tex` l.334, printed Proposition B.2, PDF p.230) and remark 3 of
  `app:rem-cor2`. "Related work" (l.903–904) is
  `B_assumptions.tex` l.500–502.
- **New text.** Delete §`A3:sec-comm`. Keep at most three lines at the end of §`A3:sec-setting`: "That A8(b) cannot
  be dropped is Proposition~\ref{prop:B-A8b}; the relation between A8 and A9$'$ is in Section~\ref{app:B-mis}." The
  organisation paragraph (l.12–14) and the list of elementary facts (l.79–80, the items used "in Section N only") lose
  the matching clauses. The `\todo` at l.894 disappears with the paragraph.
- **Saved.** Thm 3 side (l.776–891): 113–116 lines, **2.25–2.32 pp**. Cor 2 side (l.893–904): 10–12 lines, 0.24–0.28 pp
  (credit it to the Cor 2 count, not to this one).
- **Lean.** 0. Nothing here is formalised.
- **Signature.** Notes 10–12 are commentary: "phase 2 may correct, complete or delete them, and that is not a
  statement change" (`THM3.md` l.196). `THM3.md` Part D keeps the working record.
- **Risk: Low.** The one real condition: the surviving copy is in Appendix B, which the pod does not own. The Theory
  manager must confirm that `prop:B-A8b`, `prop:B-Cbeta` and `app:B-mis` stay.

### Z2. Proof of (i): cite `lem:B-hell`(a) and keep one route (l.329–432)

- **Lemma H is `lem:B-hell`(a).** `A0c_tools.tex` l.97–144 proves, for any law $P_x$, any Borel mean $\mu^\dagger$
  and $\sigma_\dagger^2>0$, and every draw with the plug-in intercept:
  $d_H^2(f_{S,\theta,v},f^\dagger)\le(v/\sigma_\dagger^2-1)^2+E_x\min\{1,\Delta^2/(4\sigma_\dagger^2)\}$. With
  $(p,P_x,\mu^\dagger,\sigma_\dagger^2)=(k,P_{x_\Cc},\alpha_\Cc+x^\top\bC,\sigC^2)$ and $\min\{1,z\}\le z$ this is the
  bound Lemma `A3:H` is used for. Lean already does exactly this: `lemma_H` is seven lines on the baseline's
  `hellinger_sq_le`. So Lemma `A3:H`, its proof and the sentence after it (l.331–353, 23 lines) become one citation.
- **The proof runs twice.** Steps 1–3 prove $\Pi\{d_H>\epsilon\mid S\}\to0$ through the event split `A3:hellred`
  (constants $K_\Sigma$, index $N'(\omega,\epsilon)$, Chebyshev for $v$, Markov for $b$). Step 4 then proves it
  again through the posterior mean `A3:hellmean`, and the remark at l.428–431 says so. Lean follows Step 4 only
  (`draw_hell_sq_le`, `tendsto_hellMeanBound_zero`, `postProb_slice_hellinger_le`).
- **New route (the Step 4 route, alone).** Fix $\omega\in\Omega_0$, $n\ge N_0(\omega)$, $S\supseteq T$, a draw
  $(S,b,v)$, $\delta:=b-\bC$. (1) *Pointwise.* By `lem:B-hell`(a),
  $d_H^2(f,f_0)\le(v/\sigC^2-1)^2+E_x\Delta^2/(4\sigC^2)$, with $\Delta(x)=a_\Delta+(x-m)^\top\delta$,
  $a_\Delta=(\bar y-Ey)-(\bar x-m)^\top b$, so $E_x\Delta^2=a_\Delta^2+\delta^\top\Sigma\delta\le e_n+\kappa_n\norm\delta^2$
  with the present $e_n$, $\kappa_n$ ($e_n\to0$, $\kappa_n$ bounded on $\Omega_0$). (2) *Variance.*
  $E[(v/\sigC^2-1)^2\mid S]=\{\Var[v\mid S]+(E[v\mid S]-\sigC^2)^2\}/\sigC^4\to0$, because $v\mid S\sim\IG(\nu,B_S)$,
  $B_S/n\to\sigC^2/2$ (Lemma F2(b), M0(c)) and $\nu/n\to\tfrac12$. (3) *Coefficients.* Eq. `A3:cond` as now: the mean
  term tends to 0 by the display at l.404 and F2(c); the spread term is at most
  $E[v\mid S]\cdot4\abs S/\{(n-1)\lmin(R)\min_j\Sigma_{jj}\}\to0$. (4) Take the posterior mean of (1): `A3:hellmean`
  tends to 0 and does not involve $\epsilon$; Markov's inequality and `A3:split` finish. No $K_\Sigma$, no
  $N'(\omega,\epsilon)$, no `A3:hellred`, no Chebyshev display, no closing remark.
- **Saved.** 46–52 lines (104 → 52–58), **0.8–0.9 pp**.
- **Lean.** 0. Optional alignment, no line cost: write $\mathrm{tr}\,\Sigma$ for $\lambda_{\max}(\Sigma)$ in $\kappa_n$,
  which is Lean's `LcC` (verifier note N4).
- **Risk: Low.** The surviving route is the formalised one. Labels removed: `A3:H`, `A3:hellred` (§4).

### Z3. "The setting and the remarks" (l.514–568): keep the proofs, drop the pointers

- **What the section is.** Nine bullets that say where each sentence of the setting, of the plain-English text and
  of the signed notes 1–5 is proved. Six are pure pointers to a lemma or a step that already says the same thing
  ("each score has mean zero" → M0(b); "defined posterior for all large $n$" → F2(a); "$f_0$ is defined" → M0(e);
  "$\SzC=\emptyset$ is covered" → three places that already treat it inline, l.299, l.395, l.460; "the plain-English
  description"; "the moment condition", which repeats l.456–457).
- **What must stay,** because the signed notes assert it and no other place proves it: (a) *when A8(b) holds* (note
  3): independent residual, $E(x_j^2\epsC^2)=Ex_j^2\,\sigC^2$; bounded centred candidates,
  $E(x_j^2\epsC^2)\le(C_2+\abs{Ex_j})^2\sigC^2$; fourth moments, Minkowski then Cauchy–Schwarz (5 lines);
  (b) *$f_0$ and the Kullback–Leibler projection* (note 4): the log ratio of two working densities is a quadratic
  polynomial, hence integrable under A8(a), so the divergence is a constant minus $L(a,b,s^2)$ when finite; the
  Bernoulli example has no absolutely continuous working law, yet M0(a),(e) give the unique maximiser $N(1/2,1/4)$
  (8–9 lines); (c) *collinear candidates* (note 5): if $\Var(c^\top x)=0$, $c\ne0$, then $b$ and $b+tc$ give the same
  predictor (3–4 lines); (d) one sentence each for the dominating measure and for $\SzC=\emptyset$.
- **Saved.** 29–37 lines (55 → 18–26), **0.5–0.65 pp**.
- **Lean.** 0.
- **Risk: Low.** Every signed assertion keeps a proof; only the index is cut. Check at writing time that each
  retained quotation still matches the main text word for word (§6).

### Z4. Inputs and Lemma P by reference (l.82–152)

- **Inputs.** (I-1) is the completed square in the proof of Lemma `A2:slab`; (I-2) is Lemma `A2:closedform`; (I-3)
  is Lemma `A2:smoother` (a), (b), (c), (e); (I-4) is Lemma `A2:summaries`, items 1–2 (already reached through
  `lem:B-post`). All four are stated and proved in `A0t_tools.tex`, in the same notation ($G$, $H$, $D$, $Q$,
  $\mathsf M$, $f$). The four `\todo{import: …}` markers at l.89, 98, 103, 109 are stale references to these.
  Replace the four restatements (28 lines) by one sentence each; keep (I-5), (I-6) (the latter reworded, §3) and
  (I-7), (I-8) for Cor 2. Keep the numbering (I-4) and its item numbers 1, 2: Cor 2 cites them.
- **Lemma P.** Items 1–2 of `A3:P` are Lemma `A0t:condlaw`(a), (b) verbatim: $v\mid S\sim\IG(\nu,s_y^2(b_0+Q_S/2))$
  and $\theta_S\mid v,S\sim N(nH_S^{-1}X_S^\top C\yr,\ nvH_S^{-1})$, with $C\yr=Y_c$. Item 3 is the mean and variance of
  an inverse-gamma law, which the list of elementary facts already names. So `A3:P` becomes a five-line lemma whose
  proof is "Lemma `A0t:condlaw`(b); the third item is the inverse-gamma mean and variance". Keep the label `A3:P`
  and the symbols $B_S$, $\bar\theta_S$. (I-1) is then unused and leaves the list.
- **Saved.** Inputs 25–28 lines, Lemma P 21–23 lines: 46–51 lines, **0.8–0.9 pp**.
- **Lean.** 0. Lean never proved items 1–2 afresh: `PostP` §4 rests on `slabG_mul_likG_eq`
  (`Dist/LemmaX/CondLaw.lean`); the inverse-gamma moments (`ig_moment_one`, `ig_moment_two`, `ig_variance`) stay.
- **Risk: Low.** Theorem 3 becomes a new consumer of `A2:closedform`, `A2:smoother`, `A0t:condlaw`,
  `A2:summaries` (§4): their item letters must not move while Pods 1 and 2 work on §A.1.

### Z5. Lemma F1: same statement, proof by citation; delete the cross-check remark (l.203–245)

- **Statement unchanged** ((o), (i), (ii), (iii); Lean has one lemma per item).
- **Proof.** (o) `A2:closedform` with $\pret=k$, $\Om=2^{\Cc}$, and the weight ratio as now (2 lines). (i)
  Interlacing. (ii) `A2:smoother`(e): $D_S\le(n+1)^{\abs S}$; with no column before and $X_S$ adjoined, under the
  floor $g=1$, $D_S\ge f(1)^{\abs S}=\{(n+2)/2\}^{\abs S}$. (iii) Lemma `A0t:ridgefit` with $g=1$:
  $Q_S\ge\norm{(I-P_{X_S})\tilde y}^2$ and $I-\mathsf M_S\preceq(I-P_{X_S})+\tfrac2{n+1}P_{X_S}$, so
  $0\le Q_S-\mathrm{RSS}^{\rm std}_S\le\tfrac2{n+1}\norm{P_{X_S}\tilde y}^2\le\tfrac{2(n-1)}{n+1}<2$. This is the
  proof Lean has (`lemma_F1_iii` calls `Qscore_ge_proj` and `one_sub_Msmooth_le_of_gram`, with the same
  $(1+1/g)/(n+1)$).
- **Remark at l.238–244** ("a cross-check, not used"): delete.
- **Saved.** 19–23 lines, **0.35–0.4 pp**.
- **Lean.** 0.
- **Risk: Low.**

### Z6. Conventions and repeated prose (l.1–81 and the paragraphs after M0, F2, H, L)

- **Sample objects (l.33–54).** $X$, $\tilde y$, $s_y$, $\hat s_j$, $G_S$, $H_S$, $D_S$, $Q_S$, $\nu$, $a_0$, $b_0$,
  $w$ are the standing notation of §`sec:B-posttools` (`A0t_tools.tex` l.11–18). Cite it and keep only what is new
  here: $\hat\Sigma$, $\hat c_{xy}$, $\hat D$, $\mathbb X$, $\mathbb Z_S$, $Y_c$, the two residual sums and eq. `A3:rss`.
  The "response scale" paragraph merges into the short Lemma P.
- **"One null set".** Said five times (l.68–74, l.291, l.424–426, l.429–430, l.505–506). Keep the Measurability
  paragraph (shortened) and one clause at the end of (iii).
- **"Where A8 is used".** Four audit paragraphs (l.199–201, l.292–295, l.353, l.543–546) repeat
  `B_assumptions.tex` l.376–392 ("Role of (a)", "Role of (b)"). Keep one sentence, after Lemma L: A8(b) is used
  there and nowhere else.
- **Organisation (l.5–14)** shrinks with Z1 and Z3.
- **Saved.** Heading and organisation 4–6; conventions 16–22; after M0 3–6; after F2 5–8: 28–42 lines,
  **0.5–0.75 pp**.
- **Lean.** 0.
- **Risk: Low.** Readability check: every symbol used in the proofs must still be defined in A3 or by an explicit
  pointer.

### Z7. Proofs of (ii) and (iii): small trims (l.297–328, l.433–513)

- **(ii).** Delete the remark at l.322–327 or keep its first sentence (the exact exponent is not used). 4–7 lines.
- **(iii), Step 1.** Shorter and equivalent: $\mathrm{RSS}_T\le\norm{\mathsf u}^2$, because
  $y-\alpha_\Cc\one-\mathbb X_T\bC_T=\mathsf u$ is feasible for $T$; and $\mathrm{RSS}_S=\norm{(I-P_{\mathbb Z_S})\mathsf u}^2$,
  because $y-\mathsf u$ lies in the column space of $\mathbb Z_S$. So
  $0\le\mathrm{RSS}_T-\mathrm{RSS}_S\le\norm{P_{\mathbb Z_S}\mathsf u}^2\le\norm{\mathbb Z_S^\top\mathsf u}^2/\lmin(\mathbb Z_S^\top\mathbb Z_S)$.
  No difference of projections. This is Lean's `rssRaw_sub_le_proj_Zmat` with `colProj_quad_le_div`.
- **(iii), Step 2.** The two-line sentence on the sign of $Q_T-Q_S$ becomes the clause "since $g_n>0$". The remark at
  l.508–512 goes, or keeps one sentence. The last sentence of Step 3 repeats the Measurability paragraph.
- **Saved.** 12–20 lines, **0.2–0.35 pp**.
- **Lean.** 0 (the constants $2(V+1)$, $4(V+1)/\lmin(\Gamma)$, $N_1\ge16$ stay).
- **Risk: Low.**

### Z8. N3: state the upper bound of the iterated logarithm that is used (§3 below). 0 to −1 line. Lean 0. Risk Low.

### Route changes examined (none recommended in this wave)

**R1. One odds lemma for (ii) and (iii), with the determinant ratio.** At a regular $n$ with $\lmin(G_\Cc)\ge1$,
for $S,S'\subseteq\Cc$, eq. `A3:post` gives
$\log\{\pi(S)/\pi(S')\}\le\log c_k-\tfrac12\log(D_S/D_{S'})-\nu\log\{(2b_0+Q_S)/(2b_0+Q_{S'})\}$. For (ii) take
$S'=\Cc\supseteq S$ and $D_\Cc/D_S\le(n+1)^{k-\abs S}$; for (iii) take $S\supsetneq S'=T$ and
$D_S/D_T\ge f(1)^d\ge\{(n+1)/2\}^d$; both ratio bounds are `A2:smoother`(e). F1(ii) is then not needed and the
constant $\tfrac{\abs S}2\log2$ of `A3:odds` becomes $\tfrac d2\log2$. *Paper:* −4 to −6 lines (0.1 pp). *Lean:*
−40 to −90 lines: `ScoreF1` l.443–484 (`F1_half_le_f`, `lemma_F1_ii_lower`, `lemma_F1_ii_upper`, `lemma_F1_ii`;
used only in `PartII`, `PartIII`) replaced by the baseline's `Dfac_le_of_subset`, `Dfac_ge_of_subset`
(`LinAlg/SpectralDet`), and one shared lemma for `PartII.postModel_le_exp` (l.84–150) and the first half of
`PartIII.tendsto_postModel_zero_of_ssuperset` (l.193–394). *Risk: Low–Medium* (two verified modules are re-proved
for six paper lines). Worth doing only if the Lean pod reopens `PartII`/`PartIII` for another reason.

**R2. One in-sample decomposition for all three parts (no sub-model population theory).** Use
$y=\alpha_\Cc\one+\mathbb X\bC+\mathsf u$ everywhere, not only in (iii). Add to $\Omega_0$ the strong laws for $u^2$
and $Zu$ ($E\abs{x_ju}\le(Ex_j^2\,Eu^2)^{1/2}<\infty$ under A8(a)): $\norm{\mathsf u}^2/n\to\sigC^2$,
$\mathbb Z_\Cc^\top\mathsf u/n\to0$. For $S\supseteq T$:
$\norm{\mathsf u}^2-\norm{\mathbb Z_\Cc^\top\mathsf u}^2/\lmin(\mathbb Z_\Cc^\top\mathbb Z_\Cc)\le\mathrm{RSS}_\Cc\le\mathrm{RSS}_S\le\norm{\mathsf u}^2$,
so $\mathrm{RSS}_S/n\to\sigC^2$. For $S\not\supseteq T$, with $j\in T\setminus S$ and
$d:=(\alpha_\Cc,\bC)-(a,b)$ for any $(a,b)$ supported on $S$, $\norm d\ge\abs{\beta^\Cc_j}>0$ and
$\norm{y-a\one-\mathbb Xb}^2=\norm{\mathsf u}^2+2d^\top\mathbb Z_\Cc^\top\mathsf u+d^\top\mathbb Z_\Cc^\top\mathbb Z_\Cc d\ge\norm{\mathsf u}^2+n\{\tfrac{\lmin(\Gamma)}2\norm d^2-2\norm{\mathbb Z_\Cc^\top\mathsf u/n}\norm d\}$,
which eventually exceeds $\norm{\mathsf u}^2+n\lmin(\Gamma)(\beta^\Cc_j)^2/4$: a gap in $\mathrm{RSS}_S-\mathrm{RSS}_\Cc$
linear in $n$. M0(c) shrinks to the line $c_{Sy}=\Sigma_S\bC_S$ for $S\supseteq T$ (normal equations). This removes
$\sigma^2_S$, $\rho^2_S$, $\beta^S$ for general $S$, M0(c),(d), F2(b). *Paper:* −10 to −15 lines (0.2–0.3 pp), and
(ii) loses its plain reading "the limit of the ratio is $\sigma^2_S/\sigC^2>1$". *Lean:* removable ≈ 450 lines
(`PopM0` l.575–785 sub-blocks and l.871–903; `LimitsF2` l.583–770, of which `rssRaw_eq_schur` is 94), new ≈ 150–250
lines in `PartI`, `PartII`, `LimitsF2`; net −250 to −350. *Risk: Medium–High* (all three parts re-proved). *Not
recommended:* the paper gain is a quarter page, and M0(a) must keep its general form anyway for Lemma R(o) and
Cor 3.

**R3. A weaker iterated-logarithm bound.** (iii) needs only $\sum_{i\le n}W_i=o(\sqrt{n\log n})$ almost surely. That
has a shorter proof than the sharp bound: truncate at $\sqrt i$ ($\sum_iP(\abs{W_i}>\sqrt i)\le EW^2<\infty$,
Borel–Cantelli); the centring costs $\sum_{i\le n}E\abs W\ind{\abs W>\sqrt i}\le2\sqrt n\,EW^2$; Bernstein's bound with
a maximal inequality on the blocks $n\le2^{j+1}$ gives probabilities $\le C\exp(-c\sqrt j)$, summable. *Paper:* 0
lines ((I-6) is a four-line citation either way; a self-made bound would add lines). *Lean:* perhaps −300 to −500
of `LILCore`'s 1076, with a new proof. *Risk: High. Rejected:* no paper gain, and `LILCore` is verified,
Mathlib-only and reusable.

**R4 (rejected).** Bounding the spread in Step 3 of (i) by $n\,\mathrm{tr}\{((n^2-1)\hat\Sigma_S)^{-1}\}$ would remove
$\lmin(R)$ and the bounds on $\hat s_j$ from F2(a) (−3 paper lines), but Lean's `theta_lintegral_le` uses the scalar
floor $H_S\succeq(n+1)gI$, and a Loewner bound on an inverse is harder there.

### Lean-only tidying (no paper change; the Lean pod decides)

Declarations in `ThmM` that nothing references (name scan over the 11 modules, 90 lines): `LILCore`
`hartman_wintner_upper_lil` (32); `PopM0` `integrable_x_mul_x`, `integrable_x_mul_y`, `integrable_y_sq`,
`one_sub_rho2S_ge`, `lambdaMin_popCovX_pos_of_A8a`, `lambdaMin_popCorrX_pos_of_A8a`, `lemma_M0_c_of_A8a`,
`lemma_M0_d_of_A8a` (43); `ScoreF1` `rssRaw_antitone` (15). Docstrings that quote A3 line numbers go stale after
any paper cut; that is a comment-only refresh. A future Cor 3 Lean will want `PopM0` (M0(a),(b)) and possibly
`lemma_L`; keep their names.

---

## 3. N3 cleanup: (I-6) and Lemma `A3:L`

No statement or assumption changes; the lemma `A3:L` and eq. `A3:lil` keep their text and constants.

**(I-6), replace l.115–118 by:**

```latex
\item[(I-6)] \emph{Upper bound in the Hartman--Wintner law of the iterated logarithm} (\citealp{HartmanWintner1941};
  \citealp[\S1, (1.1)--(1.2), p.~1601]{EinmahlLi2005}, where the two-sided law is stated; only its upper half is
  used here). If $W_1,W_2,\dots$ are i.i.d.\ real with $\E W_1=0$ and $\varsigma^2:=\E W_1^2<\infty$, then for every
  $\delta>0$, almost surely, there is $N<\infty$ with
  $\big|\sum_{i\le n}W_i\big|\le(\varsigma+\delta)\,(2n\log\log n)^{1/2}$ for all $n\ge N$. Equivalently,
  $\limsup_{n\to\infty}\big|\sum_{i\le n}W_i\big|\big/(2n\log\log n)^{1/2}\le\varsigma$ almost surely. The case
  $\varsigma=0$ is included.
```

This is `hartman_wintner_upper_eventually` (`LILCore.lean` l.959), hypothesis for hypothesis: i.i.d., mean zero,
finite second moment, and nothing else. The cited two-sided law implies it.

**Proof of Lemma `A3:L`, replace l.449–452 ("By (I-6), applied to coordinate $j$ with both signs, … sum over $j$.") by:**

```latex
By (I-6), applied to coordinate $j$ with
$\delta_j:=\big(\E W_{1j}^2+\tfrac1{k+1}\big)^{1/2}-\big(\E W_{1j}^2\big)^{1/2}>0$, there is an event of probability
one on which $\big(\sum_{i\le n}W_{ij}\big)^2\le\big(\E W_{1j}^2+\tfrac1{k+1}\big)\,2n\log\log n$ for all large $n$.
Let $\Omega_1$ be the intersection of these $k+1$ events, and for $\omega\in\Omega_1$ let $N_1(\omega)\ge16$ be an
index from which the $k+1$ bounds hold. Summing over $j$ gives~\eqref{A3:lil}, because
$\sum_{j=0}^k\E W_{1j}^2=V$.
```

The parenthesis on $\E W_{1j}^2=0$ is no longer needed ((I-6) covers it). Lean takes the same $\delta_j$ (`lilSet_ae`).

**Three matching phrases:**
- l.8–9: "two classical limit theorems, the strong law of large numbers and the law of the iterated logarithm" →
  "… the strong law of large numbers and the upper bound in the law of the iterated logarithm".
- l.72–73: "defined by finitely many strong laws and laws of the iterated logarithm" → "defined by finitely many
  strong laws and finitely many bounds of the form (I-6)".
- l.456–457: "then it is a sum of i.i.d.\ centred vectors and (I-6) applies as it stands" → "then each coordinate
  is a sum of i.i.d.\ centred variables and (I-6) applies as it stands".

Outside A3, signed note 2 (`B2_result_remarks.tex` l.74–76) and `B_assumptions.tex` l.389–390 say "through the law
of the iterated logarithm". That is accurate and is not pod text; see §7.

---

## 4. Shared-item impact

**A3 labels removed** (searched: every `.tex` under `Manuscript/`; consumers outside A3: none for any of them).

| Label | Consumers (all inside A3) | Redirect |
|---|---|---|
| `A3:H` | l.353, 364, 380, 415, 531, 544 | `lem:B-hell`(a) |
| `A3:hellred` | l.395, 429 | none (both sentences go) |
| `A3:N`, `A3:sec-N`, `A3:sec-comm` | l.12, l.79 | `prop:B-A8b`, `app:B-mis` |

**A3 labels kept, with unchanged item letters** (interface for other files):

| Label | External consumers | Constraint |
|---|---|---|
| `A3:M0` | `A5_cor3.tex` l.21, l.32 ((a), (b)) | items (a)–(e) keep their letters; (a) stays stated for every $S$ |
| `A3:R` | `A1_thm1.tex` l.619 ((o), (a)–(d)); `A5_cor3.tex` l.21, 530, 607 ((a)) | Cor 2 scout's item; untouched here |
| `app:thm3` | `04_main_results.tex` l.156, 232; `A5_cor3.tex` l.14, 16, 17 | unchanged |

Kept and internal only: `A3:P` (as a short lemma), `A3:F1`, `A3:F2`, `A3:L`, all equation labels except
`A3:hellred`, and the section labels `A3:sec-conv` … `A3:sec-setting`. `A3:sec-P` must stay because l.6 and l.18
cite the range `A3:sec-P`–`A3:sec-iii`.

**§A.1 items: no edit to any of them.** Today Theorem 3 cites one (`lem:B-post`, l.109). After Z2, Z4, Z5, Z6 it
cites, read-only:

| §A.1 item | File | Used for | What must not move |
|---|---|---|---|
| `A2:closedform` | `A0t_tools.tex` l.42 | F1(o) | statement |
| `A2:smoother` | l.78 | F1(ii) | item (e), including the ratio clause |
| `A0t:condlaw` | l.118 | Lemma P | item (b) |
| `A0t:ridgefit` | l.144 | F1(iii) | statement, with $\mathsf r_g=(1+1/g)/(n+1)$ |
| `A2:summaries` (through `lem:B-post`) | l.255 | (iii) Step 3; Cor 2 | items 1, 2 |
| `lem:B-hell` | `A0c_tools.tex` l.97 | (i) Step 1 | item (a), general target |
| `sec:B-posttools` (standing notation) | `A0t_tools.tex` l.11–18 | conventions | symbols $G_S$, $H_S$, $D_S$, $Q_S$, $\nu$, $w$ |

The Theory manager should tell Pods 1 and 2 that these seven are Theorem 3 dependencies, and have the usage map
refreshed. All seven are already used by Theorems 1–2 or Cor 2G, so none is at risk of deletion; the risk is a
renumbered item.

**Appendix B.** Z1 makes `prop:B-A8b`, `prop:B-Cbeta` and the "Relation to A8" paragraph of `app:B-mis` the only
copies. No edit to Appendix B.

---

## 5. Interaction with Cor 2 (l.569–751)

What the Cor 2 part takes from the Theorem 3 part, and what each cut does to it:

| Used by Cor 2 | Where | Effect of the cuts |
|---|---|---|
| The argument of M0(a) for $S=\Cc$ (Gram matrix positive definite, strict convexity, normal equations), under second moments and nonsingular $\Var(x_\Cc)$ only | R(o), l.599–601; note l.763 | M0(a) keeps its statement and its proof for general $S$. Z6 removes only the audit paragraph after M0. **Do not adopt R2** without rewriting R(o). |
| "Normal equations" (the residual is uncorrelated with the candidates) | R(e), A6 part, l.620–621 | stated generically there; unaffected |
| (I-4), items 1 and 2 | l.715, 736, 741 | Z4 keeps the entry (I-4) and its item numbers |
| (I-7), (I-8) | l.119–120; §`A3:sec-cor2i`, §`A3:sec-T2` | kept |
| Conventions paragraph "For Corollary cor:many" and the first sentence on measurability | l.64–69 | kept |
| §`A3:sec-setting`, case (1) of "when A8(b) holds" | l.881, l.889 (complements) | both citing passages go with Z1; the case itself stays (Z3) |
| Theorem 3(iii), as a statement | l.890 ("how the two results fit") | the passage goes with Z1; Appendix B keeps it |

Cor 2 uses nothing else: not $\Omega_0$, $\Omega_1$, F1, F2, H, L, P. The Lean side agrees (`Cor2/*` does not import
`ThmM`). Lines 752–775 (plain English and remarks of Cor 2) cite `A3:R` and §`A3:sec-cor2i/ii`, `A3:sec-T2` only.

---

## 6. Lock list

**Byte-identical (the pod edits none of these files, so the lock holds by construction; verify by diff at delivery):**
- `sections/04_main_results.tex` l.133–147: the theorem environment `thm:mis`. Also l.149–154 (plain English, signed
  §1.4) and the definition of the target `eq:pseudo`.
- `sections/03_assumptions.tex` l.148–156: A8, including "Results concern $n\ge2\abs{\Cc}$" and the sentence on $K$;
  and its description l.157–165.
- `appendix/B2_result_remarks.tex` l.68–95 (signed notes 1–5 of Theorem 3).
- Lean: the header of `SmcBvs.thm_mis`, `ThmM/Proof.lean` l.34–59 (26 lines, 1586 bytes, sha256 `f327c3b7…`, equal
  to CP1 `3ca0a822`), and every definition it uses in `ThmM/Statement.lean`: `prefixData`, `popMeanX`, `popMeanY`,
  `popCovX`, `popCovXY`, `popVarY`, `popRisk`, `popRiskInf`, `betaC`, `alphaC`, `sigma2C`, `epsC`, `S0C`,
  `expectedLogScore`, `gaussLinearLaw`, `IsUniqueLogScoreMax`, `dH_mis`, `FixedCandA8a`, `FixedCandA8b`; and the
  baseline's `postProb`, `postModel`, `mpm`, `IsHPM`, `Exceptional`, `hellinger`.

**Printed constants.** The statement of Theorem 3 prints none. A8 prints $2\le\abs{\Cc}$ and $n\ge2\abs{\Cc}$; the
working model prints $a_0=b_0=0.01$ and the prior $1/\binom{2\pret-1}{\abs S}$ (Section 2). A3 repeats these at
l.44, l.60–62, l.101 and uses $2.02=2+2b_0$ at l.308: they must stay equal to Section 2.

**Inside A3: nothing is byte-locked for Theorem 3,** because A3 does not print the theorem. Three kinds of text
restate statement material:
1. *§`A3:sec-setting` (l.514–567).* Its bullet heads quote signed sentences. It is proof text, **not lock-bound**. Two
   rules: a quotation that is kept must match the main text word for word; and each signed assertion with
   mathematical content must keep a proof in the paper (Z3 lists them).
2. *Conventions (l.16–62).* They restate the posterior, the response scale and "regular index". Not lock-bound; they
   must agree with Section 2 and with §`sec:B-posttools`.
3. *Internal constants* ($c_k$, $2(V+1)$, $4(V+1)/\lmin(\Gamma)$, $N_1\ge16$, $C_{1,P}$, $C_{2,P}$, $K_\Sigma$): free.
   The zero-Lean plan keeps all that Lean prints and removes only $K_\Sigma$ and $N'(\omega,\epsilon)$, which Lean
   never had.

**Interface-locked, not signature-locked:** the item letters of `A3:M0` and `A3:R` (§4).

**Not locked:** Proposition N and the notes 10–12 (commentary, `THM3.md` l.196).

On the Cor 2 side, l.571–572, l.661–667 and §`A3:sec-T2` (l.671–685) restate the hypotheses of Cor 2 and the
statement of Theorem 2; if kept they must be faithful. That is the scout's lock list.

---

## 7. Options that need a statement or assumption change (listed, not adopted)

None of Z1–Z8 needs one. For the record:
1. **Signed note 2** ("through the law of the iterated logarithm", `B2_result_remarks.tex` l.74–76;
   `B_assumptions.tex` l.389–390) could say "through the upper bound in the law of the iterated logarithm". Signed
   text; accurate as it stands; N3 is fully settled inside the proof.
2. **Move the proofs of notes 3–5** from §`A3:sec-setting` to Appendix B, beside the remarks they prove. This would
   take another 18–26 lines out of §A.4 but edits Appendix B, which is outside the pod.
3. **`FixedCandA8a.Q_prob`** is redundant (verifier note N2). It is in the signed Lean header; leave it.

---

## 8. Totals

| | TeX lines | Pages | Lean lines |
|---|---|---|---|
| **Zero-Lean, Theorem 3 proper (l.1–568): Z2–Z8** | **−180 to −226** (568 → 342–388) | **−3.2 to −4.0** (10.0 → 6.0–6.8) | **0** |
| Zero-Lean, complements on the Theorem 3 side (l.776–891): Z1 | −113 to −116 | −2.25 to −2.3 | 0 |
| **Zero-Lean, Theorem 3 side in all** | **−293 to −342** | **−5.4 to −6.3** | **0** |
| (Zero-Lean, complements on the Cor 2 side, l.893–904; credit to Cor 2) | −10 to −12 | −0.25 | 0 |
| Route R1 (optional, not recommended now) | −4 to −6 | −0.1 | −40 to −90, with re-proof of `PartII`, `PartIII` |
| Route R2 (not recommended) | −10 to −15 | −0.2 to −0.3 | −250 to −350 net, all three parts re-proved |
| Route R3 (rejected) | 0 | 0 | −300 to −500, speculative |
| Lean-only tidying (Lean pod's choice) | 0 | 0 | −90 (unused declarations) |

By block, zero-Lean: organisation 4–6; conventions 16–22; inputs 25–28; Lemma P 21–23; M0 3–6; F1 19–23; F2 5–8;
(ii) 4–7; (i) 46–52; (iii) 8–13 (+ N3 0–1); setting and remarks 29–37.

**Recommendation (superseded for route changes by §9, which adopts two of the Astra scout's routes as a separate
commit B).** Adopt Z1–Z8, in that order of value; adopt no route change. Lean stays at the frozen tag, so
"re-verification" is the existing verdict plus a check that the old → new step map still matches module by module
(it does: every surviving step is the one Lean formalises, and three of the cuts move the paper *towards* the Lean:
`lem:B-hell`, `A0t:ridgefit`, the single route of (i)).

**Old → new map of main steps (for the hand-off memo).**

| Old | New |
|---|---|
| (I-1)–(I-4) restated | citations of `A2:slab`, `A2:closedform`, `A2:smoother`, `A2:summaries` |
| (I-6), two-sided | (I-6), upper bound, "for all large $n$" form |
| Lemma P, proved | Lemma P = `A0t:condlaw`(b) + inverse-gamma moments |
| Lemma M0, F2 | unchanged statements and proofs; audit paragraphs removed |
| Lemma F1, proved from (I-3) | same statement; proof from `A2:closedform`, `A2:smoother`(e), `A0t:ridgefit` |
| (ii) | unchanged; remark removed |
| Lemma H, proved | `lem:B-hell`(a) |
| (i) Steps 1–3 through `A3:hellred`, then Step 4 | (i) through `A3:hellmean` only |
| Lemma L | same statement; proof from the upper bound with $\delta_j$ |
| (iii) Steps 1–3 | same route and constants; Step 1 without the difference of projections |
| Setting and remarks, nine bullets | proofs of notes 3, 4, 5 and two one-line pointers |
| Proposition N and the two notes | Appendix B (`prop:B-A8b`, `prop:B-Cbeta`, `app:B-mis`) |

**Open coordination items (not blockers for the plan).**
1. Theory manager's OK that Appendix B's copies become the only copies (Z1).
2. Item letters of the seven §A.1 items of §4 frozen for Pods 1 and 2; usage map refreshed.
3. Line and page figures are estimates from a reading, not from a rewritten file; the measured PDF after the write
   wave is the number to report.

---

## 9. Adjudication of the Astra route proposals

Source: `ASTRA_THM3_SCOUT.md`, "Proof-route reductions". Checked against the frozen baseline:
`Dist/LemmaX/CondLaw.lean` (`igMeasure_tail` l.59, `gauss_tail_generic` l.183, `cond_theta` l.300),
`Dist/LemmaX/Good.lean` (`good_cond` l.538–619), `Posterior/ClosedForm.lean` (`cond_law_integral` l.387,
`postNum_univ_pos_lt_top` l.429), and against `A1_thm1.tex` l.312–328. Paper savings below are **in addition to**
Z1–Z8 (each line counted once). My own R1 of §2 is the same idea as Astra's R2 and is replaced by it.

**Summary.** Astra's R1 is right and I missed it: the baseline already holds both conditional tail bounds with no
hypothesis on the data, and the proof of Theorem 1 already uses this technique in print. Astra's R2 is better than
my R1, because it replaces the explicit envelopes by limits. R3 and R4 are correct but buy almost nothing in the
paper.

### R1 (Astra). Part (i) through two conditional tails — ADOPT, in commit B

**(a) Mathematics: correct and complete.** Fix $\omega\in\Omega_0$, $S\supseteq T$, $t>0$.
- *Variance.* Given $S$, $v=B_S/\mathsf G$ with $\mathsf G\sim\mathrm{Gamma}(\nu,1)$. Outside a conditional event of
  mass at most $2e^{-t}$, $\nu-\sqrt{2\nu t}<\mathsf G<\nu+\sqrt{2\nu t}+t$. For $n$ large the left end is positive
  ($\nu\ge n/2>2t$), so $v$ lies between $B_S/(\nu+\sqrt{2\nu t}+t)$ and $B_S/(\nu-\sqrt{2\nu t})$. Both ends tend
  to $\sigC^2$, because $B_S/\nu\to\sigC^2$ (F2(b), M0(c)) and $t$ is fixed. So $\sup\abs{v-\sigC^2}$ over the good
  draws tends to 0. One point to write out, which the scout leaves implicit: the positivity of the left end.
- *Coefficients.* Given $(S,v)$, $X_S(\theta_S-\bar\theta_S)\sim N(0,v\mathsf M_S)$ with $\mathsf M_S\preceq P_{X_S}$
  (`A0t:condlaw`(b), `A2:smoother`(b)). Outside a conditional event of mass at most $e^{-t}$,
  $\norm{X_S(\theta_S-\bar\theta_S)}^2\le v(2\abs S\log2+4t)$ (chi-square moment generating function at $1/4$:
  $2^{\abs S/2}e^{-(2\abs S\log2+4t)/4}=e^{-t}$). Then
  $\norm{b-\bar b}^2\le\norm{X_S(\theta_S-\bar\theta_S)}^2/\{\lmin(G_S)\min_j\hat s_j^2\}\le4v(2\abs S\log2+4t)/\{(n-1)\lmin(R)\min_j\Sigma_{jj}\}$
  by F2(a), which tends to 0 uniformly on the good draws, where $v$ is bounded.
- *Uniformity.* On the good draws, $d_H^2\le(v/\sigC^2-1)^2+\{e_n+\kappa_n(2\norm{\bar b-\bC}^2+2\norm{b-\bar b}^2)\}/(4\sigC^2)$,
  and every term is bounded by a quantity that depends on the data and on $t$ only and tends to 0. So there is
  $N(\omega,S,t,\epsilon)$ from which every good draw has $d_H\le\epsilon$.
- *Joint slice and limit.* For $n\ge N$, $\Pi(S,\ d_H>\epsilon\mid\Dn)\le3e^{-t}\,\pi(S)\le3e^{-t}$ (Tonelli over
  $v$; union of the two bad sets). Hence $\limsup_n\Pi(S,d_H>\epsilon\mid\Dn)\le3e^{-t}$ for every $t>0$, so the
  limit is 0. $\Omega_0$ is fixed before $S$, $t$, $\epsilon$: one null set, as required.
- *Empty model.* $T=\emptyset$, $b=\bC=0$; the coefficient event is empty and only the variance tail is used.
  `cond_theta` holds for $S=\emptyset$ (its condition reads $4vt<0$).
- *Normaliser (Lean).* `good_cond` is the template: a pointwise bound in $v$ by `cond_theta`, then
  `cond_law_integral` and `igMeasure_tail`, give
  `modelMass D S E ≤ ofReal (3 * exp (-t)) * modelMass D S ⊤` for any event `E` that fails on the good draws.
  `lintegral_mono` needs no measurability of `E`. `modelMass D S ⊤` is one term of `postNum D ⊤`, which is positive
  and finite at a regular index (`postNum_univ_pos_lt_top`); divide and take `toReal`. The integrability
  obligations of the present moment route (`integrable_PsiV`, `lintegral_ig_PsiV`) disappear.

**(b) Composition with Z2.** It composes. Z2's citation of `lem:B-hell`(a) and Step 1 stay. R1 then keeps the
*event* form of Steps 2–3 (the present `A3:hellred` structure, with exponential tails in place of Chebyshev and
Markov) and deletes Step 4 and `A3:hellmean`; Z2 as written does the opposite. So R1 swaps which of the two routes
survives: `A3:hellmean`, `A3:cond` and item 3 of Lemma P (inverse-gamma moments) go; `A3:hellred` goes as well (no
$K_\Sigma$, no $N'$). On paper the two tails can be taken as in `A1_thm1.tex` l.312–324, from `A2:chisq`(a), with
$4e^{-t}$ in place of $3e^{-t}$; the constant does not matter since $t\to\infty$. Do not cite Step 6 of the proof of
Theorem 1 itself: it is not a labelled item and Pod 1 is rewriting it.

**(c) Net estimate.** *Paper:* 0 to −10 lines beyond Z2 (the trace identity and the spread display, 9 lines, become
6; the moment step and Lemma P item 3 lose 2–3; the tail statement and the "$t$ arbitrary" sentence add 4–6). The
scout's 30–48 lines for l.355–431 is measured against the present text; Z2 already takes 24–29 of them. *Lean:*
candidates for removal ≈ 840–875 lines (`PostP` l.42–190 inverse-gamma moments, l.210–372 Gaussian spread,
l.387–518 `theta_lintegral_le` and helpers, l.700–996 `PsiV` to `postProb_slice_hellinger_le`; `PartI`
`tendsto_condMeanV`, `tendsto_condVarV`, `tendsto_spread`, `tendsto_hellMeanBound_zero`). New ≈ 270–390 lines: the
slice bound after `good_cond` (70–85), the transfer to `postProb` (30–50), the deterministic estimate on good draws
(60–100), its limit on $\Omega_0$ (80–110), the $t\to\infty$ step (30–45). **Net −450 to −600**; if the
inverse-gamma moments are kept as library facts, −300 to −450. The scout's −480 to −680 is the optimistic end of
the same count. *Risk: Medium.* Part (i) is re-proved (`PostP` §5–7, `PartI` §4–5); what lowers the risk is that the
pattern already compiles in `good_cond`, and that the two tail lemmas take no hypothesis on the data.
`draw_hell_sq_le`, `ex_delta_sq_le`, `delta_sq_le`, `betaBar_eq`, `tendsto_betaBar_S`, `tendsto_meanErr`,
`tendsto_eN`, `tendsto_kappaN` and the type of `tendsto_postProb_slice_hellinger_zero` stay.

**(d) ADOPT**, as commit B1, separable. If the Lean pod cannot close it, drop the commit: commit A stands on the
frozen tag.

### R2 (Astra). One log-odds comparison, in limit form, for (ii) and (iii) — ADOPT, in commit B

**(a) Mathematics: correct.** With $q_S:=2b_0+Q_S>0$ at a regular index,
$\log\{\pi(S)/\pi(U)\}=\log\{w(\abs S)/w(\abs U)\}-\tfrac12\log(D_S/D_U)-\nu\log(q_S/q_U)$.
- *(ii), $U=\Cc$.* The first two terms are $O(\log n)$ (F1(o), (ii)). $q_S/(n-1)\to1-\rho^2_S$ and
  $q_\Cc/(n-1)\to1-\rho^2_\Cc>0$ (F2(b)), $\nu/n\to\tfrac12$. So
  $n^{-1}\log\{\pi(S)/\pi(\Cc)\}\to-\tfrac12\log(\sigma^2_S/\sigC^2)<0$ for $S\not\supseteq T$ (M0(d)), hence
  $\pi(S)\to0$. This is the present remark at l.322–327 used as the proof; $\varrho_n(S)$, $\eta_S$, $N_S$, $2.02$
  and the display `A3:ex` are not needed.
- *(iii), $U=T\subsetneq S$.* $\nu\log(q_T/q_S)\le(\nu/q_S)(Q_T-Q_S)\le(\nu/q_S)\,g_n$ with the present $g_n>0$; the
  second inequality needs only $\nu/q_S>0$, whatever the sign of $Q_T-Q_S$. $\nu/q_S\to\tau_y^2/(2\sigC^2)$, so this
  term is $O(\log\log n)$. With F1(ii), $\log\{\pi(S)/\pi(T)\}\le\log c_k+\tfrac{\abs S}2\log2-\tfrac d2\log(n+1)+O(\log\log n)$;
  divide by $\log(n+1)$: the upper limit is at most $-d/2<0$. $N''_S$, $C_{1,P}$, $C_{2,P}$ are not needed.
- Boundary cases $T=\emptyset$ and $T=\Cc$ are covered as now. Logs are taken on the eventually regular tail, where
  every $\pi(S)>0$.

**(b) Composition.** It overlaps Z7. Z7 already removes the two remarks and trims Step 1 and Step 3 of (iii); R2
adds the shorter (ii) display and the shorter Step 2 of (iii). The scout's 18–29 lines include the remarks; beyond
Z7 the gain is 8–14 lines. Labels `A3:ex` and `A3:odds` are internal (l.323, 502, 510, 535) and may go or be
re-attached. F1 keeps its statement (my R1 would have dropped F1(ii); not needed).

**(c) Net estimate.** *Paper:* −8 to −14 lines beyond Z7. *Lean:* −60 to −140 (`PartII` `postModel_le_exp` l.84–150,
`half_mul_log_succ_le` l.152–170; `PartIII` `mul_log_le_quarter` l.169–191 and the envelope half of
`tendsto_postModel_zero_of_ssuperset` l.193–394; replaced by one comparison lemma and two little-o steps). The two
terminal limits keep their types. *Risk: Low–Medium*; independent of R1.

**(d) ADOPT**, as commit B2, separable from B1.

### R3 (Astra). Ridge centre and score limit together — OPTIONAL, not in the package

**(a) Correct.** $Q_S=\tilde y^\top\tilde y-(X_S^\top\tilde y)^\top m_S$ with $m_S=\hat D_S\bar b_S/s_y$ and
$X_S^\top\tilde y=(n-1)\hat D_S^{-1}\hat c_{Sy}/s_y$ gives the exact identity
$s_y^2Q_S/(n-1)=s_y^2-\hat c_{Sy}^\top\bar b_S$, also for $S=\emptyset$. With $\bar b_S\to\beta^S$ for every $S$
(display l.404, F2(c)) the right side tends to $\tau_y^2-c_{Sy}^\top\beta^S=\sigma^2_S$; F1(iii) and `A3:rss` give the
other two limits of F2(b). The sample Schur identity is not needed.
**(b)** It moves the "mean" computation of (i) Step 3 into Lemma F2, so F2(b) then depends on the ridge algebra;
it shares the centre limit with R1 (count once). **(c)** *Paper:* 0 to −4 lines (the scout says 3–8). *Lean:* −30 to
−80 (`rssRaw_eq_schur`, `rssRaw_empty`, about 100 lines, against a new identity and a reordering of `PostP` §8 below
`LimitsF2`). *Risk: Medium* for almost no paper gain, and it couples two lemmas that are now independent.
**(d) OPTIONAL.** Take it only if the Lean pod asks for it; it needs a four-line paper change to keep paper and Lean
on the same route.

### R4 (Astra). Factor the full-measure events — REJECT as a paper item; Lean-only tidying

**(a) Correct** (complement of the measurable hulls of finitely many null sets). **(b)** Its paper saving is the
"one null set" repetition, already counted in Z6: 0 lines beyond Z6. **(c)** *Lean:* −8 to −25. **(d)** No paper
change, so it is not a route change; it joins the Lean-only list of §2, with the `phi_inj` simplification (−12 to
−24; the two evaluations $\ell(1)+\ell(-1)-2\ell(0)=-1/s$ and $\ell(1)-\ell(-1)=2m/s$ are right).

### Other differences from the scout

- *Complements.* The scout proposes a shorter Fourier proof of step 4(a) of Proposition N (−9 to −15 lines). Z1
  removes the whole A3 copy because Appendix B proves the proposition (`prop:B-A8b`); Z1 stands.
- *N3.* The two wordings agree; either can be used.
- *Weak iterated-logarithm bound.* Same conclusion as my R3 of §2: rejected.

### Final recommended package for Theorem 3

| Commit | Content | TeX lines (Thm 3 proper, l.1–568) | Pages | Lean lines |
|---|---|---|---|---|
| **A** (zero-Lean) | Z1–Z8 | −180 to −226; complements a further −113 to −116 | −3.2 to −4.0; complements −2.3 | 0 |
| **B1** (route) | Astra R1: (i) through two conditional tails | 0 to −10 more | 0 to −0.2 | −450 to −600 |
| **B2** (route) | Astra R2: one log-odds comparison, limit form | −8 to −14 more | −0.15 to −0.25 | −60 to −140 |
| **A + B** | | **−188 to −250** (568 → 318–380), plus complements | **−3.3 to −4.4**, plus 2.3 | **−510 to −740** (`ThmM` 6561 → about 5820–6050) |

Not in the package: R3 (optional), R4 and `phi_inj` (Lean-only, up to −50), unused declarations (−90, of which the
43 lines in `PopM0` and 15 in `ScoreF1` are independent of B; `ig_variance` is inside B1's removal).

**Order of work.** Commit A first; it is valid on the frozen tag by itself. B1 and B2 touch disjoint paper text
((i) Steps 2–4; (ii) and (iii) Step 2) and disjoint Lean modules (`PostP`/`PartI`; `PartII`/`PartIII`), so each can
be dropped without the other. If B1 is approved before the write wave, write (i) directly in the tail form to avoid
writing Steps 2–4 twice, but keep it as its own commit. The hand-off memo for B must give the Lean pod the
template (`good_cond`), the two tail lemmas and the list of declarations whose types must not change
(`tendsto_postProb_slice_hellinger_zero`, `tendsto_postModel_zero_of_not_superset`,
`tendsto_postModel_zero_of_ssuperset`, `thm_mis_partI_of_partII`, `thm_mis_partII`, `thm_mis_partIII`).
