Overall: the proof of Theorem 1 and Corollary 2(i) is correct and complete as written, the signed text and ledger rows are verbatim, both commentary propositions (D.2 and D.3) line-check, and I found no failing step and no counterexample (0 important, 6 minor, none touching a statement).

# Theorem 1 and Corollary 2(i), phase 2, round 1: review, seat CF

Council-Fable, 2026-12-06. Proof read in full: `phase2/round1/MERGED.md` at `dept/theory-t1` `926d6141`. Not read:
`DRAFT_*.md`, other reviews. Read against it: `phase1/PROPOSAL_FINAL.md`; the ledger on main; [PD], [D12], [SCA],
[DES] §1–§3, [PM] §8, [X] §0, §2–§4 (from phase 1); `Dept/t2/THM2.md` §1.2–§1.4 and Part A, Lemmas A.1–A.5.

## A. Answers to the brief

**1. Frozen text: unchanged.** By script: Part A equals §1.1–§1.5 of `phase1/PROPOSAL_FINAL.md` character for
character (10,265 characters). The eight ledger rows of Part B equal the "Exact statement" cells at `8b4974b5` and at
current main (`d9f7fb18`); L-10 differs only by the table escape `\|`. All eight have status "passed". The hashes in
the header are right: [PD] `917441014785cc60`, [PM] `92a063a7dd52b1b4`, [D12] `111c31af7990b881`, [DES]
`7574af0fb7d0be6d`, [SCA] `86da8d247fc6ef2e`. Nothing goes back to phase 1.

**2. Correctness: every priority item holds.**
- *Constants.* $C'_\star=33$, $C_1=33/C_\star^2=132\,c_H$, $c_HM_0\ge4$, $C_1M_0\ge528$: correct. Lemma C.2 is right:
  $C_X$, $C_T$, $M_0^{(k)}$, $n_0^{(k)}$ depend on $(k,A,M,M',c_D)$, the interface values are functions of
  $(c_\psi,\bar\kappa)$, and $L$ enters only $n_B$ and $n_R$. So $C_1$ (and $c_H$, $M_0$) are free of $L$.
- *Lemma C.3a.* The three bullets are correct. Size: $\lceil32t/\log n\rceil\le33t/\log n$ needs $t/\log n\ge1$,
  which holds. Sparsity: $|\operatorname{supp}u|\le|S|+k\le2k+\lceil32t/\log n\rceil$ uses $s_0^{\rm ret}\le k$ and the
  integer bound, before 32 is relaxed; this is the order [D12] D.4 Step 2 needs. Distance: the sum is
  $(C_X^2+C_X/2+1+C_T)\,t/n$. The size disjunct is kept through Step 3, and $B_n\subseteq\mathrm{Bad}_t\subseteq B_X$.
- *Failure event and count.* $\mathfrak F_n\subseteq F_n^+\subseteq\mathcal G^c\cup\mathcal E^{+c}\cup\mathcal N$ holds
  case by case (no defined posterior; $2\le p_{\rm ret}<p$; $p_{\rm ret}=p$). The decomposition of
  $\mathcal G^c\cup\mathcal E^{+c}$ is right, the design failure is counted once, $3e^{-t}\le e^{-t/2}$ needs
  $t\ge2\log3$, and ($\alpha$), ($\beta$) are right.
- *Retained and population $s_0$.* Lemma C.3 and (C.4) are correct on every data set.
- *Note 5.* Lemma C.6 is correct; $2s<C_q\le C_qM\log n$, so the sets are inside the A5 window, as the note says.
- *Note 8.* Correct for the joint event (see CF-4 for one wording point).
- *Scale step, design step, Corollary 2(i).* Correct. The uniqueness of $\beta^{\mathcal C}$ in C.7 item 1 is right.

**3. Commentary: both propositions are proved.**
- *D.2 (Proposition S).* Lemma D.2 follows from [T2] Lemmas A.2, A.4(d), (e), A.5; the product is at least $3^{-j}$
  exactly under $p\ge2k_\circ+2j-3$. The sequence satisfies A1–A6 and the hypotheses of Corollary 1 of Theorem 2
  ($\varphi=1$, $b_{\min}=b$). The step $\lfloor C_1M\rfloor+1\ge2c_HM$ for all $M\ge M_0$, hence $C_1\ge2c_H$, is
  right. Both sentences of note 6 follow.
- *D.3 (Proposition C).* I rechecked every line. (i) A1–A4 and A6 hold and A5 fails at $c=2$. (ii)
  $D_k=f(k(n-1))\in[n,n+1)$, $Q_k=(n-1)\{1-h(k(n-1))r^2\}$, $3^{-k}\le q_k\le(2/3)^k$ for $p=n\ge2k$, and the two-sided
  bound follows with $\sum_{j\ge1}\rho_j\le2n^{-1/2}(1-r^2)^{-\nu}$. (iii) $r^2=g_1^2/\sum_{i\le n-1}g_i^2$,
  $E^*r^2=1/(n-1)$, and $\nu\le n-1$ for $n\ge3$ gives the bound $e^{2/\delta}$. (iv) follows, and display (1) fails
  at every level with $c_HM>\tfrac12$. $n\ge3$ is enough ($K=1$ at $n=3$). The exponent $\nu=0.01+n/2$ is the one of
  [T2] Lemma A.2.
- *The "not claimed" list is honest.* It says what the example does not show: the exact form of A5, the density
  clause, near-collinear designs. Two sentences would make the paper-side use safer (CF-6).

**4. Completeness.** Every lemma is proved in the file or is an exact input from a pinned, checked or signed file.
No citation is new. The boundary cases of F.2 are right ($p=2$ and $q_n=p$, $s_0=0$, $s=0$, $M=M_0$, dropped columns,
$s_0=p$ is covered by the clipped range of (ND)). The Lean delta is the signed one plus L-Δ7…L-Δ10, which match the
proof; nothing in the statement moved.

## B. Remarks

**CF-1. [minor] C.1 (I-4) and Lemma C.3a: say exactly what range is consumed.**
*Problem.* (I-4) names $n_0^{(k)}$ and $M_0^{(k)}\ge16$ but not that [D12] D.4 needs $n\ge\max(n_0,n_T)$ and D.1 needs
$M_0\ge(A+1)k$ (for $d_1\le n-1$ and for $\eta_n^2(d_1,e^{-t})\le C_Tt/n$). Lemma C.3a takes its range from "C.4
Step 2", a forward reference. Step 1 applies [SCA] item 4 with $B=[0,\epsilon_n]$, which must lie in $[0,1]$.
*Why it matters.* The proof is right, but a line checker has to find these three facts in the pinned files.
*Fix.* In (I-4): "$n_0^{(k)}$ is $\max(n_0,n_T)$ of [D12] D.4, and $M_0^{(k)}\ge\max\{16,(A+1)k\}$". State the range
$M_{0\star}\log n\le t\le\sqrt n$, $n\ge n_{0\star}$ in Lemma C.3a itself. In Step 1 add "$\epsilon_n^2\le n^{-1/2}<1$
by Step 0".

**CF-2. [minor] C.2, F.3, F.4: where "$C'_\star\ge33$" comes from, and "those of [PD] §3.3".**
*Problem.* [PD] §3.3 writes "$C'_\star\ge1$"; the requirement $C'_\star\ge33$ is in [PD] Lemma D-3.1(c2) with (R-c)
of §2.2. Also [PD] leaves $C_\star$ and $C'_\star$ free to be enlarged, so "$c_H$, $M_0$, $n_0(M)$ are those of [PD]
§3.3" is true only as "one choice [PD] allows".
*Why it matters.* Locator accuracy; Corollary 3 reads its constants from here.
*Fix.* Change the parenthesis in C.2 to cite Lemma D-3.1(c2) and (R-c), and say once that this file takes the
smallest choice ($C_\star=\max_kC^{(k)}$, $C'_\star=33$) among those [PD] allows.

**CF-3. [minor] Header, E and H: inputs below the three pins carry no hash.**
*Problem.* [D12] rests on Lemmas X, T and H; (I-3) rests on `Dept/a6_snr/BRIDGE.md`; H cites `L-SCORE.md`. The
file gives no hash for these and does not point to the table that pins them. Row (I-3) of E also omits (v)(DG), which
Step 4 uses.
*Why it matters.* The safe-stop rule asks that every lemma be proved, an exact input, or a verified citation. The
chain is intact today: X `15d23ee7a05e96a1`, T `193cdc8145e724e8`, H `1ca0d39c24eebd49` equal the pins of [PD] §1;
BRIDGE is `86563dc1ff3c15e0` and L-SCORE `a24fa9fec91f7b1d` (LF-normalised, recomputed for this review).
*Fix.* Add one line: "the lemmas below [D12] are pinned in the consumes table of [PD] §1", and the two hashes.

**CF-4. [minor] C.8: the measurable supersets.**
*Problem.* "Measurable sets $\mathfrak F'_n\supseteq\mathfrak F_n$ with the same bounds, which exist by C.0 and (C.5)".
They exist by the definition of outer probability (a measurable cover), not by C.0 or (C.5).
*Why it matters.* Wording only; the step is right. Countable subadditivity of the outer probability also gives it
directly.
*Fix.* Replace the parenthesis by "(outer probabilities are countably subadditive; or take a measurable cover of
each $\mathfrak F_n$)".

**CF-5. [minor] D.2 "Inputs" and G-1b: the status line of Theorem 2 is already corrected on main.**
*Problem.* The file reports that `Dept/t2/THM2.md` still reads "awaiting the owner's signature". That is the copy in
this branch. On main (`d9f7fb18`) the status line reads "SIGNED by the owner 2026-12-06 (merged to main at
c796ce64)"; the rest of the file is identical.
*Why it matters.* The input of D.2 is signed, as the brief says; G-1b is no longer an open point for main.
*Fix.* Cite the main copy and drop G-1b, or keep it only for `Dept/t2/STATE.md`.

**CF-6. [minor] D.3 "not claimed" and G-3: two sentences for the paper-side use.**
*Problem.* (a) Conclusion (iv) alone can be read as "the posterior spreads over large models". By (ii′) the whole
mass of non-empty models is at most $2U_n/\sqrt n$, so in the example the posterior still concentrates on the true
(empty) model at the rate $n^{-1/2}$; what fails is the polynomial level $n^{-c_HM}$ with $c_HM>\tfrac12$. (b) The
example concerns the posterior of §1.1. The engine copy in this worktree detects exactly duplicated columns
($|r|\ge1-10^{-10}$) and reports them as `dup_components` (`Scripts/SMC_BVS/core/v3_preprocess.R` l.70–93;
`v3_fit.R` l.119) but does not remove them, so the example does describe the posterior the engine targets.
*Why it matters.* The advisers want D.3 as the defence of A5; the sentence in the paper should not overstate it.
*Fix.* In G-3, give the sentence as (iv) together with the upper bound of (ii′). Add to "Not claimed": "that the
size of the model is uncontrolled at the level $n^{-1/2}$ (it is controlled there, by (ii′))". Optionally note that
the method reports duplicated columns.
