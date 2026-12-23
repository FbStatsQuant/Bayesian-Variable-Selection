# R_AF1_FABLE: gating review of Pod 4 commit A-F1

Reviewer: Fable 5.2, non-author. Date 2026-12-09.
Commit: `170871455` ("Pod 4 commit A-F1 (zero-Lean): Gaussian limit by Levy's continuity theorem (A6 927 -> 863)").
Base: `c0bbc954c` (commit A). File: `Manuscript/jrssb_draft/appendix/A6_thm4.tex`. Line numbers below are those of the commit.

## Verdict: **PASS**

Counts: **BLOCKER 0, FIX 0, NIT 4.** No fix is required before the SHA goes to the Theory manager. N1 is worth applying
in the next A6 edit.

## What I checked

| # | Check | Result |
|---|---|---|
| 1 | New proof of `A6:lemGauss` (l.728–732), singular Γ included | Correct and complete |
| 2 | No remaining use of (G2), (G4), Steps A–E, the deleted (G3) clauses, or the lemma's σ | None |
| 3 | `A6:lemGauss` statement vs base; its two callers | Byte-identical; both calls valid |
| 4 | Intro sentence (l.8–12) | Correct for the A-F1 change; one inherited omission (N1) |
| 5 | A-F1 scope rules of the brief | Respected |
| 6 | Citation `\citep[Theorem~3.10.5]{Durrett2019}` | Confirmed by my own reading of the source |
| 7 | `tools/lockcheck.sh c0bbc954c` and with the default base | PASS (62 spans, 45 labels, 16 environments, 13 displays, 55 cited names) |

Not run by me: the full LaTeX build (it is the manager's gate).

### 1. The new proof
- **The limit is a law's characteristic function.** The paragraph at l.701–705 defines $\mathcal N_d(0,\Gamma)$ as the law
  of $\Gamma^{1/2}G$, with $\E F(Y)=\int F(\Gamma^{1/2}g)\phi_d(g)\,dg$ for bounded Borel $F$. The functions
  $y\mapsto\cos(t\cdot y)$ and $y\mapsto\sin(t\cdot y)$ are bounded and continuous, so
  $\E e^{it\cdot Y}=\int e^{it\cdot\Gamma^{1/2}g}\phi_d(g)\,dg$, which is $\chi(t)$ as (G3) defines it, and (G3) gives
  $\chi(t)=e^{-t^\top\Gamma t/2}$. This is what l.729–730 says.
- **Singular Γ.** Nothing in this chain uses invertibility. $\Gamma^{1/2}$ exists for every positive semidefinite Γ, $Y$
  is a random vector for every such Γ, and the proof of (G3) uses only the symmetry of $\Gamma^{1/2}$ and
  $\lvert\Gamma^{1/2}t\rvert^2=t^\top\Gamma t$. No density of $Y$ is used anywhere now. This matters, since Σ of
  \eqref{A6:e-Sigma} can be singular.
- **(G3) proof (l.717–719).** Unchanged from the base except that the Fubini citation, first given in the deleted (G2)
  proof, now sits here. The computation is correct.
- **Theorem 3.10.5.** I downloaded Durrett's open copy (Version 5, January 11, 2019) and read p.196 and p.200. The
  theorem reads: "Let $X_n$, $1\le n\le\infty$ be random vectors with ch.f. $\varphi_n$. A necessary and sufficient
  condition for $X_n\Rightarrow X_\infty$ is that $\varphi_n(t)\to\varphi_\infty(t)$." The limit is a given random
  vector, so no continuity-at-0 condition is needed, and the first bullet supplies exactly that vector. Apply it with
  $X_n=Y_N$ and $X_\infty=Y$.
- **Same ⇒.** Durrett, start of Section 3.10 (p.196): "$X_n\Rightarrow X$ if and only if $Ef(X_n)\to Ef(X)$ for all
  bounded continuous $f$." This is the definition at l.702. The clause "whose weak convergence is the convergence ⇒
  defined above" (l.731) is true.
- **Unused hypotheses.** "Finitely many values" and $\sup_N\E\lvert Y_N\rvert^2\le C_2$ are no longer used. The lemma
  stays true with them. Dropping them is commit B (R4).
- **Steps lost.** Steps A–E and (G2), (G4) are replaced by one exact citation. The brief allows this for A-F1. No other
  step is lost.

### 2. Leftover references (grep on the commit's A6)
- `(G2)`, `(G4)`, `Step A` … `Step E`, `u_\sigma`, `u_{N,\sigma}`, `\operatorname{tr}`, `B_A`: 0 hits each (base: 4, 6,
  4/1/2/2/1, 13, 9, 8, 6).
- `(G1)` and `(G3)`: only in `A6:lemG`, its proof and l.729.
- `\sigma`: 18 lines, none from the Gaussian block. They are the order σ of a round (l.43–63, 299, 312–315), the
  σ-field (l.180, 189, 740, 746, 756), the local σ of Part 2 (l.523–526) and $\Var Y=\sigma^2$ in Step 3 (l.665–666).
- `C_2`: only in the `A6:lemGauss` statement (l.724).
- The deleted moments of $\phi_d$ and the Lebesgue-measure sentence were used only by the deleted material.
- No other file under `Manuscript/jrssb_draft` cites `A6:lemG` or `A6:lemGauss`.

### 3. Statement and callers
- The `A6:lemGauss` environment (l.722–726) is byte-identical to the base (446 characters compared by script).
- All text outside the two hunks is byte-identical to the base: the lines before the intro sentence, everything from
  "Setting" to the paragraph "Weak convergence and normal laws", and everything from "Random calibration" to the end.
- **Part 5(d) Step 5 (l.692–695).** It supplies Γ = Σ, which is symmetric positive semidefinite (l.646), the
  convergence of the characteristic function for every $a\in\mathbb R^{p+1}$, finitely many values and the second-moment
  bound. Every hypothesis of the lemma is met. "below" is still right, since the lemma is at l.722.
- **Pooled (l.697–699).** Γ = Σ/R with the same hypotheses. Valid.
- **Random calibration, Part 5(d) (l.797–802).** It uses only the conclusion of Section `A6:part5`(d) for each fixed
  $g$. Unchanged and valid.

### 4. Intro sentence (l.8–12)
The four Durrett items listed are the ones the proof relies on, with the right numbers:
- Theorem 1.7.1 (l.208);
- Theorem 1.7.2 (l.209 and l.718);
- Example 3.3.5 (l.716);
- Theorem 3.10.5 (l.731).

"which gives the Gaussian limit criterion of Lemma `A6:lemGauss`" is accurate, and the old "is proved here" is
correctly gone. One Durrett citation is not in the list; see N1.

### 5. Scope
- Kept, as required: both labels, the definition of ⇒ and of $\mathcal N_d(0,\Gamma)$ with "This definition covers a
  singular Γ.", the (G1) line byte-identical, the locked (G3) prefix, and the `A6:lemGauss` statement.
- Item letters are not renumbered: (G1), (G3).
- Line ends: A6 is CRLF in the index in both the base and the commit, so nothing changed. `U9_NOTES.md` says "LF"; that
  refers to the unit file only.
- `tex/units.txt` changed only by enabling the U9 row.

## Findings

| Id | Severity | A6 line | Issue | Exact fix |
|---|---|---|---|---|
| N1 | NIT (apply at the next A6 edit) | 10–12 | "from \citet{Durrett2019} only …" lists four items, but l.210 also cites Durrett, Example 4.1.7. That citation is a "see" pointer and the proof of Lemma 1(b) does not rely on it, so the sentence is true as a statement about what the proof uses. A reader who counts citations finds five. The omission comes from commit A; A-F1 rewrote the sentence without closing it. | old: `(Theorem~3.10.5), which gives the Gaussian limit criterion of Lemma~\ref{A6:lemGauss}.` → new: `(Theorem~3.10.5), which gives the Gaussian limit criterion of Lemma~\ref{A6:lemGauss}; Example~4.1.7 there is cited in Lemma~\ref{A6:lem1}(b) for comparison only.` |
| N2 | NIT (optional) | 729–731 | The proof does not say that two hypotheses of the lemma are now unused, while Step 5 (l.693–694) and the pooled paragraph (l.698–699) still verify them. A reader may look for where they enter. R4 removes this in commit B. | After `gives $Y_N\Rightarrow Y$.` add: `The other two hypotheses on $Y_N$ are not needed.` Skip it if R4 is close. |
| N3 | NIT (optional) | 705 | The base sentence "(The symbol Γ of a normal covariance matrix is not related to the functionals $\Gamma_s$ of Section `A6:resc`.)" was dropped. $\Gamma_T(f_a)$ appears at l.679, 26 lines above the matrix Γ of l.704. The subscript and the argument keep them apart, so the risk is small. | Leave as is, or restore that one sentence after `This definition covers a singular $\Gamma$.` |
| N4 | NIT (no fix) | 11, 730 | Durrett titles Theorem 3.10.5 "Convergence theorem"; his "Continuity theorem" is the one-dimensional Theorem 3.3.17. "Lévy's continuity theorem in $\mathbb R^d$" is the standard name and the theorem number is exact. | None. |

## Citation note
`plan/CITE_VERIFY_P1B.md` item C1 matches what I read: Theorem 3.10.5 on p.200 of the open copy, and the weak-convergence
definition on p.196. Like the verifier, I read the author's open copy and not the Cambridge print.
