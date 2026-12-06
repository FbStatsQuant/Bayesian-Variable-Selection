Overall: Every assumption used by Theorem 3 and Corollary 2 (L-01…L-10) has a valid, already-passed credibility route resting on Route F and previously verified Part A literature records, the L-08 wording-only REVISIT is cleanly discharged, and neither the verbatim Corollary 2(i) size clause nor the full Theorem 2(b) conclusions in Corollary 2(ii)(b) hides a new or stronger assumption; I raise 1 `[important]` remark (gating the frozen Note 1 on V-1 in `CITE_VERIFY.md`) and 5 `[minor]` remarks (qualifications on S-2 and S-1, the missing Lean-delta summary, minor self-containedness gaps in §1.1/§1.5, and commentary pointers).

---

## Numbered remarks

### CN-1
- **Location:** `MERGED.md` §1.5 Note 1 (lines 246–248) and §6 Part B, V-1 (line 757); `CITE_VERIFY.md` not yet present at review time.
- **Problem:** None of the assumption credibility routes (L-01…L-10) depends on Part B (see the route table below). However, **Note 1** ("Their Theorem 4 assumes a Gaussian linear full model; A8 does not. Their Corollary 2 is inclusion in probability; (ii) is almost sure; (iii) adds exclusion, which they do not prove.") is explicitly included in the proposed frozen signed statement (§1.5, line 241: "The signed statement is §1.1–§1.4 ... and notes 1–9"). Its literature claims are currently unverified: the earlier Corollary 3 record (`Dept/cor3/phase1/round1/CITE_VERIFY.md` item 6(a)) truncated Song and Liang's (2015) Corollary 2 display without `⊂ξ`, and `MERGED.md` §6 V-1 notes that Prover-F's own check "is not a verification".
- **Why it matters:** Under `Docs/HQ/THEORY_PROTOCOL.md`, a literature claim placed inside the signed statement cannot rely on a prover's reading; Note 1 stands or falls with V-1 in `CITE_VERIFY.md`.
- **Concrete fix:** Gate the freezing of Note 1 on the Sonnet verifier's `CITE_VERIFY.md` confirming V-1 (Song & Liang 2015, p. 957: full Gaussian linear model in Theorem 4, inclusion in probability `⊂ξ` in Corollary 2, and no exact-support exclusion theorem in §2.3); if V-1 finds any discrepancy, adjust Note 1 to match the verified record before phase-1 sign-off.
- **Suggested level:** `[important]` (conditional on `CITE_VERIFY.md` V-1; immediately resolved once V-1 is confirmed).

### CN-2
- **Location:** `MERGED.md` §2.4, S-2 (lines 438–450).
- **Problem:** S-2 states: "For any candidate set fixed in advance: ... So the hypotheses of Corollary 2(i) and (ii)(a) hold for this design family with any prespecified candidate set." Two hypotheses are omitted:
  1. Candidate **A3** requires $2\le |\mathcal C|\le n^A$ (so $|\mathcal C|\ge 2$ is required; $|\mathcal C|\le p\le n^2$ holds across S1/S2).
  2. **Corollary 2(ii)(a)** requires **$1\le |S_0^{\mathcal C}|$** (non-empty target support). The S2 suite includes $\rho=0$ (`Experiments/S1S2/specs/settings.tsv`; `[T1]` §2.3 V-2); for any prespecified $\mathcal C$ with $\mathcal C\cap S_0=\emptyset$ at $\rho=0$, we have $\beta^{\mathcal C}=0$ and $S_0^{\mathcal C}=\emptyset$, so Corollary 2(ii)(a) does not apply. Even when $\rho>0$ and $\mathcal C\cap S_0\ne\emptyset$, exact cancellation of projected effects can give $S_0^{\mathcal C}=\emptyset$ (e.g., $\mathcal C=\{2,4\}$, $S_0=\{1,2\}$, $\beta^*_2=-\rho\beta^*_1$, where $E[x_1\mid x_2,x_4]=\rho x_2$ yields $\beta^{\mathcal C}=0$).
- **Why it matters:** All other steps of S-2 hold (A9′, candidate A4 with $L=1$, candidate A5 and A7′(a) with $c_\psi=\varphi^2=(1-|\rho|)/(1+|\rho|)$ by Cauchy interlacing on the AR(1) correlation matrix, candidate A6 with full-model $\bar\kappa$ via Lemma R-M1(e), and A10 with $|S_0^{\mathcal C}|\le |S_0\cap\mathcal C|+2|S_0\setminus\mathcal C|\le 2s$ by the Gaussian AR(1) Markov property), but the unqualified claim "with any prespecified candidate set" is literally false for (i)–(ii)(a) when $|\mathcal C|\le 1$ and for (ii)(a) when $S_0^{\mathcal C}=\emptyset$.
- **Concrete fix:** Qualify S-2 to "any prespecified candidate set $\mathcal C$ with $|\mathcal C|\ge 2$ (and, for (ii)(a), with $S_0^{\mathcal C}\ne\emptyset$, excluding e.g. $\mathcal C\cap S_0=\emptyset$ at $\rho=0$ or exact cancellation of projected effects)".
- **Suggested level:** `[minor]` (added derivation outside the signed statement and not a credibility Test).

### CN-3
- **Location:** `MERGED.md` §2.4, S-1 (lines 430–437).
- **Problem:** S-1's derivation of A8(a) ($\sigma^2_{\mathcal C}\ge\sigma_*^2>0$) and of A8(b) under fourth moments of both $x_{\mathcal C}$ and the left-out signal $x_O^\top\beta^*_O$ is correct. However, the closing sentence — "No Gaussianity of the left-out part is needed: Theorem 3 covers the case that the L-09 row lists as a known limit of A9′ (an active left-out binary predictor), for a fixed law and a fixed candidate set." — can be misread as asserting that Theorem 3(iii) covers a left-out binary predictor under second moments of $x_{\mathcal C}$ alone. Because $\varepsilon_{\mathcal C}=\varepsilon+x_O^\top\beta^*_O-(\alpha_O+x_{\mathcal C}^\top\gamma)$, a bounded (binary) $x_O$ guarantees $E(x_O^\top\beta^*_O)^4<\infty$ but does not control $E[x_j^2(x_{\mathcal C}^\top\gamma)^2]$: if $x_1$ has only finite second moments (e.g. $t_3$) and is correlated with $x_O$ ($\gamma_1\ne 0$), then $E(x_1^2\varepsilon_{\mathcal C}^2)=\infty$ and A8(b) fails (so (i)–(ii) hold while (iii) does not apply).
- **Why it matters:** Keeps the left-out binary predictor derivation exact and consistent with §3.5's demonstration that second moments alone do not suffice for (iii).
- **Concrete fix:** Clarify the closing sentence of S-1: "for Theorem 3(i)–(ii) under second moments of the candidates, and for Theorem 3(iii) whenever the candidates also have finite fourth moments (or are bounded, or are uncorrelated with the left-out binary predictor so $\gamma=0$)."
- **Suggested level:** `[minor]`.

### CN-4
- **Location:** `MERGED.md` §5, O-9 (lines 707–708); no Lean-delta section in `MERGED.md`.
- **Problem:** `BRIEF_COUNCIL.md` item 4 asks to verify that the Lean delta is complete for every statement change. `MERGED.md` has no Lean-delta section and says only `O-9 (Lean). Not examined. [PM] §10 says the LIL is registered in Lean in O-form (a pathwise constant); (iii) needs only that.` Checking the repository directly: `Lean/` on both `main` and `lean/thm1` formalizes **Theorem 1 only** (`SmcBvs.thm_th_dist`, `SmcBvs.thm_th_dist_window`); there is no active Lean module for Theorem 3 or Corollary 2 (only a historical pre-v3 snapshot under `Theory_work/Old_Projects/.../L-LEAN/`), and `[PM]` §10's reference to `LEAN_PLAN §2` / axiom `P6` is from Wave 2 planning rather than the current `Lean/` codebase.
- **Why it matters:** Leaving Lean "Not examined" omits the explicit delta for every statement change in this proposal:
  1. **Theorem 3:** displays (i)–(iii) and the $f_0$ paragraph are character-identical to `[LS]` v1.1 (wording-only changes to L-08, title, plain English, and notes) → **no mathematical Lean delta**.
  2. **Corollary 2(i):** adopts Theorem 1's size clause verbatim → inherits the Lean delta already documented in `[T1]` §4 (`L-Δ1`–`L-Δ4`, baseline `lean/thm1`: new witness `C1 > 0` depending on `(s_C, A, c_ψ, κbar)`, disjunctive draw event `dH > epsN ∨ |S| > |S_0^C| + C1*M`).
  3. **Corollary 2(ii):** relative to `[LS]` v1.1, adds the explicit $J_n^{\mathcal C}=\emptyset$ clause in (a) (`=1` on defined posteriors) and, under Flag J-1 (proposed form), adds $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_Er_n$ and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge 1-2C_Er_n$ for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$ in (b), matching `[T2]`.
- **Concrete fix:** Replace O-9 (or add a short Lean-delta paragraph in §4) confirming that no active Lean module for Theorem 3 or Corollary 2 exists in `Lean/` on `main` or `lean/thm1`, and recording the three deltas above (pointing to `[T1]` §4 for Corollary 2(i)).
- **Suggested level:** `[minor]` (no active Lean files exist for Theorem 3 or Corollary 2 and `BRIEF_PROVERS.md` did not request a Lean delta section; upgrade to `[important]` only if HQ mandates a Lean-delta block in every phase-1 file regardless).

### CN-5
- **Location:** `MERGED.md` §1.1 (lines 125–131) and §1.3 (line 169).
- **Problem:** Three small self-containedness slips in the proposed frozen text (§1.1–§1.5), which §0 says can be read on its own:
  1. In §1.3 line 169 (copied verbatim from `[T1]` §1.3), "$n_0(M)$ is that of Theorem 1 with the candidate-problem index $n_{C_qM+1}$, $C_q$ computed at $s_{\mathcal C}$" refers to Theorem 1's definition of what $n_0(M)$ depends on and what $n_{C_qM+1}$ means. In `[T1]`, §1.2 immediately precedes §1.3 and supplies that sentence; in `MERGED.md`, §1.2 is Theorem 3, so $n_0(M)$'s dependencies and $n_{C_qM+1}$ are never defined in §1.1–§1.5 (unlike $n_{C_q+1}$ for (ii), defined at lines 198–199).
  2. In §1.1 lines 125–127, $C_q$ is placed under "Constants of Theorem 2 ([T2] §1.1), used in Corollary 2(ii)", although $C_q$ is also used in Corollary 2(i) (line 169).
  3. The standardised predictor vector $\zeta$ appears in L-04 (§2.2, line 386) without being defined in §1.1 (unlike `[T1]` §1.1 and `[T2]` §1.1).
- **Why it matters:** Minor readability gaps in a standalone statement; fixing them preserves the verbatim `[T1]` §1.3 block.
- **Concrete fix:** Keep §1.3 verbatim; in §1.1 note that $C_q$ is used in both Corollary 2(i) and (ii) and add $\zeta_j:=(x_j-Ex_j)/\operatorname{sd}(x_j)$; in §1.5 add one sentence (matching `[T1]` §1.2 / note 2) stating that $n_0(M)$ depends only on $M$, $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, and the index $n_{C_qM+1}$ from which candidate A4 and A5 hold on sets of at most $(C_qM+1)\log n$ candidates.
- **Suggested level:** `[minor]`.

### CN-6
- **Location:** `MERGED.md` §1.5 Note 12 (lines 303–308), §3.5 (lines 609–613), §5 O-4 (lines 692–695), and §6 V-5 (line 761).
- **Problem:** Both commentary items are mathematically plausible and sound as sketched, with two minor items to note before phase 2:
  1. **Note 12 ($\sqrt2$ example):** Note 12, O-4, and V-5 cite only Theorem 2 note 4 (`lem:B-aux-below`) and `[T2]` §6.5 ("not a line-by-line proof") and leave line-checking to phase 2. In fact, the already-signed **Corollary 3 (`Theory_work/Dept/cor3/COR3.md` §C.9, Proposition SH)** already gives a complete, protocol-signed, line-checked proof of the stronger claim $\Pi(1\in S\mid D_n)=\pi(\{1\})+\pi(\{1,2\})\to 0$ in probability for this exact example, which immediately gives $\Pi(\{1\}\mid D_n)\to 0$ in probability.
  2. **§3.5 (A8(b) remark):** The algebra and limit argument check out cleanly ($H_{\{1\}}=n^2$, $D_{\{1\}}=n$, $Q_{\{1\}}=(n-1)\{1-(1-1/n)r^2\}$, $\frac{n-1}{2(n-0.98)}\ge\frac13$ for all $n\ge 2$, and the symmetric $a$-stable limit $\Lambda$ has a density and hence no atom at 0). Two tiny phase-2 line-check details: (a) line 609 writes "Almost surely both columns are retained and $y$ is not constant", which is literally true for continuous $x_1$ (such as $t_\gamma$) but for an arbitrary symmetric $x_1$ with $P(|x_1|>t)\sim c\,t^{-\gamma}$ (which could have a point mass at 0) holds "with probability tending to one" (or eventually a.s. via Lemma F2(a)); (b) the display at line 612 writes `$(n\ge 2)$`, whereas §1.1 defines the posterior for $n\ge 3$ (and $K=2$ for $n\ge 4$, though $\{1\}\in\Omega$ already at $n\ge 3$). Keeping §3.5 in phase 2 also depends on verifying V-4 in `CITE_VERIFY.md` for the symmetric $a$-stable limit theorem.
- **Why it matters:** Saves phase 2 from re-proving Note 12 when a signed proof already exists in `COR3.md`, and flags the exact two line-check details for §3.5.
- **Concrete fix:** Cite `COR3.md` §C.9 Proposition SH in Note 12, O-4, and V-5; in §3.5 either specify continuous $x_1$ (or change "Almost surely" at line 609 to "With probability tending to one") and replace `$(n\ge 2)$` at line 612 by `$(n\ge 3)$`.
- **Suggested level:** `[minor]`.

---

## Summary of required council checks (`BRIEF_COUNCIL.md` items 1–4)

### 1. Assumptions, credibility routes, literature dependencies, and L-08 REVISIT
- **Verbatim ledger check:** All ten row texts L-01…L-10 (§1.2 and §2.2) and the verbatim Test of L-08 (§2.3) match `Theory_work/LEDGER.md` (main `6d95c0c0` / `fb594821`) character for character (table bar escapes removed).
- **L-08 REVISIT:** Discharged. §1.2 quotes the current L-08 text without the deleted usage parenthesis "(used only for exact support)", and Note 2 scopes the "used in (iii) only" remark to Theorem 3 while noting Corollary 3 (I-b)'s second use.
- **Credibility routes & what each stands or falls with** (`CITE_VERIFY.md` not yet present): Every assumption row rests exclusively on **Route F** and **Part A** items already verified in earlier `CITE_VERIFY.md` records (T2, Cor 3, B1, T1); **no assumption route depends on Part B (V-1…V-5) or on unreachable White (1980)**.

| Row | Used by | Route | Stands or falls with | Assessment |
|---|---|---|---|---|
| **L-08(a)** | Thm 3 (i)–(iii) | **F** (supporting L) | Route F (fixed-dim i.i.d. model; existence, uniqueness, non-degeneracy of target); supporting Part A: Buja et al. (2019) §3.1–§3.2, BvdG (2015) §3, SL (2015) Cond. 4 (Cor 3 R1 items 3(a), 4(a), 6(a)) | Valid; passed |
| **L-08(b)** | Thm 3 (iii) | **L** (implied by stronger; same object) | BvdG (2015) (A2) (Cor 3 R2 V-A2; implies (b) under (a) by derivation); same object: Buja et al. (2019) Prop. 7, BvdG remark after (A6) (Cor 3 R1 items 3(b), 4(b) + R2 erratum). Independent of unreachable White (1980) | Valid; passed |
| **L-09** | Cor 2 (i), (ii) | **F**; **L** (larger-model reading) | Route F (= A1 on candidate data + prespecified i.i.d. + nonsingular $\operatorname{Var}(x_{\mathcal C})$ for uniqueness); L leg: Wainwright (2009) §3/§3.1, Cramér (1936) Satz 1 (Cor 3 R1 items 7, 9) | Valid; passed |
| **L-10** | Cor 2 (i), (ii) | **L** (same form & strength; same object) | SL (2015) (4), Narisetty & He (2014) Cond. 4.3, Johnson & Rossell (2012) §2 (T2 R1 items 1(b), 3(a), 16; T1 R1 item 4); same object: BvdG (2015) (A5)(b) (Cor 3 R2 V-A5b; B1 R2 V-L10) | Valid; passed |
| **L-01** (via L-09) | Cor 2 (i), (ii) | **F** (supporting L) | Route F (protocol's own example); supporting: SL (2015) (1)–(2), Jiang (2007) (T2 R1 items 1(a), 17) | Valid; passed |
| **L-02** (via L-10) | Cor 2 (i), (ii) | **L** (same form & strength) | Same three verified items as L-10 (T2 R1 items 1(b), 3(a), 16; T1 R1 item 4) | Valid; passed |
| **L-03** (cand.) | Cor 2 (i), (ii) | **F** (supporting L) | Route F (protocol's own example); supporting: Shin et al. (2018), SL (2015) Cor. S1 (T2 R1 items 12, 2(d)) | Valid; passed |
| **L-04** (cand.) | Cor 2 (i), (ii) | **L** (implied by stronger) | Rudelson & Zhou (2013) Def. 1.5 & Thm. 1.6 + Vershynin (2018) Prop. 2.5.2 (T2 R1 items 10, 11; covers all windows) | Valid; passed |
| **L-05** (cand.) | Cor 2 (i), (ii) | **L** (implied by stronger; same type) | Zhang & Huang (2008) (4.5) + Bickel, Ritov & Tsybakov (2009) Assump. 2 (T2 R1 items 9(c), 13; T1 R1 item 15 properly excludes SL Cond. 3 for density) | Valid; passed |
| **L-06** (cand.) | Cor 2 (i), (ii) | **L** (same form & strength after rescaling) | Fan & Lv (2008) Conds. 2–3 (T2 R1 item 15(a)) | Valid; passed |
| **L-07(a)** (cand.) | Cor 2 (ii)(a), (b) | **L** (implied by stronger; same form) | Zhang & Huang (2008) (4.5) & (2.13), Yang, Wainwright & Jordan (2016) Assump. B, Castillo et al. (2015) Def. 2.3 (T2 R1 items 9(c), 9(a), 4(b), 5(a)) | Valid; passed |
| **L-07(b)** (cand.) | Cor 2 (ii)(b) (threshold defines $J_n^{\mathcal C}$ in (a)) | **L** (form and rate only; never constant) | Yang, Wainwright & Jordan (2016) (9a), Castillo et al. (2015) Thm. 5 & Cor. 1, Rossell (2022) (9), Narisetty & He (2014) Cond. 4.4 (T2 R1 items 4(c), 5(b), 6, 3(b)) | Valid; passed |

- **Part B items (not assumption tests):** **V-1** governs frozen Note 1 (**CN-1**); **V-2** (Hartman–Wintner LIL) and **V-3** (Kolmogorov SLLN) are phase-2 proof citations for `[PM]` Lemmas L and F2; **V-4** (stable limit law) is needed only if phase 2 keeps commentary §3.5.

### 2. Statement changes and Flags J-1, J-2, J-3
- **Theorem 3:** Displays (i)–(iii) and the $f_0$ paragraph match `[LS]` v1.1 character for character. **Flag J-2** ("any response law with a finite second moment" and the expanded plain-English first sentence) hides no new assumption—it faithfully states A8(a) and aligns with the Test of L-08(a); I support adopting it.
- **Corollary 2(i):** Copies `[T1]` §1.3 (from "Then" to "only the constants.") and §1.4 verbatim. Hides no new or stronger assumption (the size clause already lies inside `Bad_t` in `[PD]` Lemma D-3.1(c2) and `[D12]` (1.1), and A9′'s nonsingular $\operatorname{Var}(x_{\mathcal C})$ makes $S_0^{\mathcal C}$ unique). The LOCK v1.1 conclusion follows by event monotonicity with the same $c_H, M_0, n_0(M)$. For **Flag J-3**, both Theorem 1 (`[T1]`) and Lemma D⁺ (`[C3]` C.6) supply the exact same display under identical hypotheses, constants, and threshold.
- **Corollary 2(ii)(b) (Flag J-1):** Taking all conclusions of signed Theorem 2(b) (`THM2.md` §1.2(b), including $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_Er_n$ and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge 1-2C_Er_n$ for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$) hides no new or stronger assumption: by Lemma R-M1(d), the candidate loss (with undefined posteriors set to 1) depends only on $D_n^{\mathcal C}$, whose law is a literal Theorem 2(b) instance. The LOCK v1.1 conclusion $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to 1$ follows immediately from $2C_Er_n\to 0$. Both J-1 options are mathematically sound; I support the proposed full Theorem 2(b) form.

### 3. Use of assumptions and added derivations
- **Assumption-use maps (§3.2, §3.3):** Verified line by line against `[PM]` (`92a063a7dd52b1b4`), `[PD]` (`917441014785cc60`), `[D12]` (`111c31af7990b881`), `L-DES` v1.1, `L-SCALE`, `BRIDGE`, and `[T2]`. Every assumption in Theorem 3 (all parts of A8) and Corollary 2 (A9′, A10, candidate A3–A6, and candidate A7′(a)/(b) in (ii)) is used where stated, and none is missing.
- **Added derivations (§2.4):** S-1 holds with the qualification of **CN-3**; S-2 holds with the qualifications of **CN-2**.

### 4. Commentary and Lean delta
- **§3.5 (A8(b) remark) and Note 12 ($\sqrt2$ example):** Both are mathematically plausible and sound as sketched; see **CN-6** for the existing signed proof of Note 12 in `COR3.md` §C.9 Proposition SH and two minor phase-2 line-check details in §3.5.
- **Lean delta:** Missing from `MERGED.md` (`O-9: Not examined`); see **CN-4**.
