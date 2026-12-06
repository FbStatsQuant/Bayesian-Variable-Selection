Overall: the assumptions are credible on their ledger routes and the size clause is already proved under A1–A6 with no new assumption, but Corollary 2(i) matches Lemma D⁺ in the display only, not in the constant clause, and that needs one sentence before signature (1 important, 7 minor).

# Theorem 1 and Corollary 2(i), phase 1, round 1: review, seat CF

Council-Fable, 2026-12-06. Proposal read: `MERGED.md` at `dept/theory-t1` `5fbe9e6f`. Not read: `DRAFT_*.md`, other
reviews. This round's `CITE_VERIFY.md` was not in the directory when this was written; literature statements below rest
on the ledger's Evidence cells and on the existing record `Dept/t2/phase1/round1/CITE_VERIFY.md` (`dept/theory-t2`
`b88f34ef`), items 1 and 9, which I read.

Sources checked against the proposal: `LEDGER.md` rows L-01…L-10 and notes; [LS] §0, A1–A10, Thm D, Cor M1; [PD] in
full; [D12] in full; [X] §0, §2–§4; [SCA] in full; [DES] §1–§3; [PM] §8; [C3] §1.3, §3.4 and `Dept/cor3/COR3.md`
(`dept/theory-cor3` `5ca94bbd`); Lean at `lean/thm1` `721cbf6f` (`ThmD/Proof.lean`, `ThmD/Statement.lean`,
`Dist/Dist1.lean`, `Dist/Dist1/Pointwise.lean`, `Dist/LemmaX/Defs.lean`, `Scale/Basic.lean`, `Model/Truth.lean`).
The three sha pins of the header were recomputed and are correct (`917441014785cc60`, `92a063a7dd52b1b4`,
`111c31af7990b881`).

## A. Answers to the brief

**1. Assumptions.** Every route is valid as recorded. Dependence on literature items (numbers are those of §6):

| Row | Route | Stands or falls with |
|---|---|---|
| L-01 | F | No literature item. Items 1, 2 are supporting only. |
| L-02 | L | Stands if item 1 (strict sparsity (4)) or item 3 (Condition 4.3) is on record as a bound that does not grow with $n$; falls only if both fail. Item 4 is not needed. The existing record (T2 item 1(b)) says Song and Liang's Theorem 2 and Corollary 1, which are density results, use (4). So for Theorem 1 this is a like-for-like comparison. |
| L-03 | F | No literature item. |
| L-04 | L | Items 6 and 7 together, plus the in-house derivation with centring. Falls if either fails. The Gaussian case ($L=1$) needs no citation, so the row is never empty. |
| L-05 | L | For Theorem 1: item 8 (Zhang and Huang (4.5)) alone for the implied-by leg, with the derivation $\lambda_{\min}\operatorname{Corr}(x_T)\ge\rho_*/\rho^*$ (re-derived here; it needs (4.5) for every finite direction, which the record states). Item 9 backs the type. The Song and Liang leg does not count for a density theorem: the record (T2 item 1(e)) places Condition 3 in their screening theorem. The route does not fall with item 15; only the paper sentence depends on it. |
| L-06 | L | Stands if item 10 (Fan and Lv, Conditions 2–3) or item 1 ((3) with $\lvert x_j\rvert\le1$) holds; falls only if both fail. The second is the hypothesis of Song and Liang's density Theorem 1, again like for like. Item 11 backs the type only. |
| L-09 | F; L | F leg: no literature item (it rests on the L-01 ruling and on uniqueness of the target). L leg: item 12 plus Gaussian conditioning. Item 13 is not a test. |
| L-10 | L | Stands if items 1 or 3 (same form) or item 14 (A5)(b) (same object) hold; falls only if all fail. Ledger Note 4 states the limit correctly. |

The window of Theorem 1 ($c=C_qM+1$) is covered: each row is stated for every fixed $c$, and the implied-by items
bound every set or direction.

**2. The required change.**
- *Does it follow from the existing proof under the same assumptions?* Yes. [X] bounds the size set inside
  $\mathrm{Bad}_X$ (§3 uses (ND), §4 the prior with (E), (C)); [D12] D.4 Step 2(a) gives $C'=33$; [PD] Lemma D-3.1(c2)
  bounds $\Pi(\mathrm{Bad}_t\mid D_n)$ with the size clause in $\mathrm{Bad}_t$; [PD] §6 Step 3 is the only place that
  drops it. [SCA] item 4 covers joint events in $(d_H,S)$. No constant or threshold moves.
- *Does it hide a new assumption?* No. Two clauses that were already assumed now carry the statement and not only the
  proof: A5 (CF-2) and the nonsingular $\operatorname{Var}(x_{\mathcal C})$ of A9′ (CF-3).
- *Is Corollary 2(i) exactly Lemma D⁺?* The display, the hypotheses, $c_H$, $M_0$ and $n_0(M)$: yes. The constant
  clause: no (CF-1).
- *Does the old statement follow from the new one?* Yes, with the same $c_H$, $M_0$, $n_0(M)$ and the same convention
  for other data sets, for Theorem 1 and for Corollary 2(i).

**3. Use.** The table of §3.3 matches the sources. One use is missing for Corollary 2(i) (CF-3).

**4. Lean delta.** Complete at the level of statements (L-Δ1, L-Δ2, L-Δ3, L-Δ5 agree with the Lean text at
`721cbf6f`). The declaration list has gaps (CF-6).

## B. Remarks

**CF-1. [important] §0 second bullet, §1.3, §1.5 note 4, O-4: Corollary 2(i) is not Lemma D⁺ "word for word".**
*Problem.* Lemma D⁺ ([C3] §3.4; `COR3.md` l.565–568) fixes the witness: "$C_1:=C'_\star/C_\star^2$ (a function of
$(s_{\mathcal C},A,c_\psi,\bar\kappa)$)", taken from the same instance as $c_H$ and $M_0$. Display (2) says only that
some $C_1>0$ exists, depending on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$. Note 4 gives the finer dependence, but for
Theorem 1 only.
*Why it matters.* The signed Corollary 3 (II-a) reads "$C_1$ the constant of Lemma D⁺ (§3.4), which depends only on
$(s_{\mathcal C},A,c_\psi,\bar\kappa)$", and builds $m_M$ and $n_1(M)$ from it. If it cites (2) as written, that
sentence is no longer what the cited statement says, and O-4's "the only edit due in Corollary 3 is to cite Corollary
2(i)" is not accurate. Corollary 3 stays true for any valid triple, so nothing breaks; the two signed texts would
simply disagree. The statement is frozen at the phase-1 signature, so this is the moment to fix it.
*Fix.* (a) Add to §1.3 after (2): "One may take $C_1=C'_\star/C_\star^2$, from the same instance as $c_H$ and $M_0$;
it then depends on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only." Make note 4 say the same for Theorem 1 as a sentence
of the statement, not as a remark about the proof. (b) In §0 replace "word for word" by "the same display, hypotheses,
$c_H$, $M_0$ and $n_0(M)$; Lemma D⁺ is (2) with the witness named". (c) In O-4, list the Corollary 3 edit exactly:
"$C_1$ the constant of Corollary 2(i)" with its dependence sentence.

**CF-2. [minor] §2.3 V-1, §1.4, §1.5 note 7, O-6, O-7: say what A5 does in the new statement, and do not lean on
Prop. NEC.**
*Problem.* V-1 justifies A5 by "the fixed prior with the sharp rate, and the size clause", and for the first part
points to `NEC.md`, which the proposal itself reports as DRAFT with no registry row, fixed-design and in-sample. The
second part is stated without support. Also, L-05 has no "known limit" sentence, unlike L-04.
*Why it matters.* Song and Liang's density theorems carry no condition on dependence among predictors (T2 record,
item 1(e)); the reader will ask why Theorem 1 does. With the size clause in the statement there is a direct answer
that needs no unchecked source.
*Sketch (this seat; not line-checked; for phase 2 or to be dropped, like §3.5).* Take all $p=n$ predictors equal to one
standard normal variable and $\beta^*=0$. A1–A4 and A6 hold ($s_0=0$, $L=1$); A5 fails. Every model of size $k\ge1$ is
the one-predictor model with prior variance factor $g_k=nk/(k(n-1)+1)\in[1,n/(n-1))$, so its marginal likelihood is
that of size 1 up to a factor $1+o(1)$, uniformly in $k$, with probability tending to one. Hence
$\Pi(|S|=k\mid D_n)$ is proportional to the prior mass $q_k$ of size $k$ for $k\ge1$, with $q_{k+1}/q_k\ge\tfrac13$
for $p\ge2k-1$, and $\Pi(|S|\ge1\mid D_n)\ge c\,n^{-1/2}$. So $\Pi(|S|>j\mid D_n)\ge c\,3^{-(j+1)}n^{-1/2}$ for each
fixed $j$, which exceeds $n^{-c_HM}$ for all large $n$ whenever $c_HM>\tfrac12$. Display (1) then fails at every large
level, whatever $(c_H,M_0,C_1)$. So the size clause cannot hold on A1–A4, A6 alone.
*Fix.* (a) In V-1, state the two roles separately: for the size clause A5 (or a substitute) is needed, by an example of
this kind; for the density clause at the sharp rate its necessity is not shown at random design. (b) Give L-05 a
known-limit sentence for the judge to add to the Test (not a row change): an exact linear dependence among at most
$c\log n$ predictors (duplicate columns, a full set of dummy columns after centring, compositional parts) violates A5.
(c) In §1.4, after "no fixed eigenvalue floor", add what is asked: no predictor is an exact or near-exact linear
combination of a few others. (d) Drop the necessity sentence that rests on NEC (O-7), or keep it only after NEC is
checked.

**CF-3. [minor] §2.1 table, §3.4: the nonsingularity clause of A9′ is now used by Corollary 2(i) itself.**
*Problem.* [LS] says of this clause: "part of the definition of the target, not a need of the D/S proofs". The old
item (i) concerned $f_0$ only, and $f_0$ is unique even when $\operatorname{Var}(x_{\mathcal C})$ is singular. The new
item (i) is centred at $|S_0^{\mathcal C}|$, which is defined only when $\beta^{\mathcal C}$ is unique. §3.4 lists A9′
as "supplies candidate A1" only.
*Why it matters.* Brief check 3: a use is missing. No assumption is added, and the ledger's F ruling for this clause
(uniqueness of the target and its support) covers it.
*Fix.* In §2.1 and §3.4 add: "A9′, nonsingular $\operatorname{Var}(x_{\mathcal C})$: defines $S_0^{\mathcal C}$, the
centre of the size clause of (2)." For Theorem 1 add one line to note 5: under A2 and A5 the coefficient vector with
at most $s$ nonzero entries is unique from the A5 onset on (two such vectors differ on at most $2s$ predictors, inside
the window), so $s_0$ is a feature of the law.

**CF-4. [minor] §3.2 last bullet, O-8: the retained and the population $s_0$.**
*Problem.* The proposal plans to identify the two on $\mathcal E^+_{\rm des}$ in phase 2. A simpler fact holds on every
data set: the retained support is a subset of $\operatorname{supp}\beta^*$, so
$\{|S|>|\operatorname{supp}\beta^*|+x\}\subseteq\{|S|>s_0^{\rm ret}+x\}$.
*Why it matters.* The inclusion goes the right way without any event, so the phase-2 step is one line and cannot fail.
*Fix.* State the inclusion in §3.2; keep Lemma D-3.1(a) as the equality remark.

**CF-5. [minor] §2.3 V-2: the check on the paper's designs is not finished.**
*Problem.* V-2 says $\bar\kappa$ is "a finite number whose value was not read" and that the specification of the
$p=10^6$ runs was not read.
*Why it matters.* The owner asks that assumptions be shown to hold for the designs actually used. V-2 is a derivation,
not an empirical test, so nothing is pending under the protocol; but the paper cannot yet say "the hypotheses of
Theorem 1 hold on every design of the paper".
*Fix.* Read both. Give $\bar\kappa=\max_{\rm grid}\beta^{*\top}\Sigma\beta^*/\sigma_*^2$ as a number, and either confirm
that the $p=10^6$ designs are in the same family or limit the sentence to the grid that was read.

**CF-6. [minor] §4 L-Δ4: declarations missing from the list (checked at `721cbf6f`).**
*Problem.* (a) `Dist/Dist1/Pointwise.lean`, `dH_sq_good`: it is the lemma that turns "not `badX`" into the $d_H$
bound; the size half of the inclusion has no lemma today and belongs next to it. (b) `badX` is instantiated with
`supSize (tr.β n)` while the new predicate uses `(tr.S0 n).card`; the two are equal by definition
(`Model/Truth.lean:41`, `Design/B2.lean:269`) but the bridge has to be stated. (c) The scale step "should go through":
the lemma for joint events already exists, `postProb_dH_affine` (`Scale/Basic.lean:253`); name it. (d) Module
docstrings that say "statement unchanged" or "size clause dropped": `ThmD/Companion.lean`, `ThmD/Proof.lean`,
`Dist/Dist1.lean`. (e) L-Δ3 keeps the density-only theorems as corollaries but does not say which declaration keeps
the names `thm_th_dist` and `thm_th_dist_window` (the statement is marked frozen at `e91b0c75`). (f)
`ThmD/Statement.lean` quotes the paper file `03_theory.tex` l.229–237; that file is absent from the edit list of O-8.
*Why it matters.* Brief check 4. None of these changes a statement; they are planning gaps.
*Fix.* Add the six items to L-Δ4 and the paper file to O-8.

**CF-7. [minor] §1.5 notes 4 and 6, §3.5, O-2, O-3: status of the notes at signature.**
*Problem.* §1.5 is headed "Notes that travel with the statement". Note 6 is unproved in phase 1 ("line-checked in
phase 2, or dropped") and note 4 carries proof artefacts ($132\,c_H$, 528). Phase 2 must leave the statement exactly
as approved.
*Why it matters.* If note 6 is dropped in phase 2, someone has to decide whether the statement changed.
*Fix.* Ask the judge to rule now that note 6 and the numbers of note 4 are commentary outside the signed statement.
On the mathematics of §3.5 I have no objection: I re-derived the two displays (the determinant ratio is at most
$(n+1)^j$ by a rank-$j$ comparison, the quadratic form decreases with the model, and each factor of the product is at
least $\tfrac13$ exactly when $p\ge2s_0+2i-1$), and the example satisfies both sets of hypotheses for any class with
$s\ge1$ (take $b^2\le\bar\kappa$).

**CF-8. [minor] §2.3 V-1 and §6 item 15: part of the request is already answered.**
*Problem.* V-1 asks the verifier which conditions Song and Liang's Theorems 1 and 2 assume. The existing record
already has: Theorem 1 uses (3) with $|x_j|\le1$; Theorem 2 and Corollary 1 use (4) and Condition 1; Condition 3
belongs to Theorem 3 (T2 items 1(b), 1(c), 1(d), 1(e)).
*Why it matters.* It narrows item 15 to what is still open: the prior conditions of their Theorems 1–2, and a plain
statement that neither has a condition on dependence among predictors.
*Fix.* Cite the existing items in V-1 and restrict item 15 to the remainder.
