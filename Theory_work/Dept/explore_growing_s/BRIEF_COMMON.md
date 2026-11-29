# Growing-sparsity exploration: common adviser brief (Lead-G, 2026-11-28)

**Worktree (shared with Lead-G):** `/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-54148f15-6f973027f251d5f4`
**Branch:** `dept/theory-explore-s` (Lead-G commits and pushes; advisers do NOT commit, push, `git checkout` or `git switch`).
**Your output directory:** `Theory_work/Dept/explore_growing_s/notes/` only.

## Hard rules (read first)
- POLICIES §14: scratch, clones and worktrees only under `<worktree>/.rc_tmp/`; never /tmp. Codex agents (Sol, Astra) never delete files and never write outside their own worktree.
- Advisers must not run `git checkout` or `git switch` in this worktree. No commits, no pushes.
- Do NOT modify any existing proof, lemma, LOCK file or paper file. Write only your own note file in `explore_growing_s/notes/`.
- Never edit writing/main. To read the paper: `git show origin/writing/main:Docs/Writing/paper_smcbvs/<path>` (read-only).
- No Lean. No PDFs committed. If you run R: `export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1`.
- This is an exploration memo, not a proof. Be rigorous about *where* fixed s enters and honest about uncertainty.
  Mark each claim CHECKED (you read the line), DERIVED (your own short computation, shown) or GUESS.

## The question
LOCK A2 (`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` l.56–59): $s_0\le s$, $s$ a fixed integer.
Can it be relaxed to $s_0=s_0(n)\to\infty$, **keeping the method and prior exactly as coded**: $g=n$ Zellner,
truncated BetaBinomial$(1,p)$ model prior ($w(k)=\tfrac12\binom{2p-1}{k}^{-1}$, $K=\min\{p,\lfloor n/2\rfloor\}$),
$\sigma^2\sim$ IG$(a_0,b_0)$, $a_0=b_0=0.01$, MPM? Target $s_0\log p=o(n)$, or the best growth rate justifiable.
Other assumptions: A3 $p\le n^A$; A4/A5 on all sets of $\le c\log n$ predictors (note: **logarithmic** windows);
A6 $b_j\le\bar b$ per coordinate; A7′(a) floor $\varphi^2$ on $S_0\cup J$, $|J|\le j_0=\lceil(2A+1)s_0\rceil+1$;
A7′(b) $\varphi b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$, $C_\beta>C_{\rm sel}(s,A)=4\sqrt{c_0(s,A)}$.

## Key constants already known (CHECKED by Lead-G)
- `Theory_work/Dept/proofs_fix/tex/fragments/05c_F2_csel_eq.tex` (eq:B-csel):
  $C_{\rm fd}(k,A)=2k+3[A j_0(k)+k+\log(j_0(k)+1)+1]$, $c_0(k,A)=\max\{4C_{\rm fd},32[k(A+1)+2]\}$,
  $C_{\rm sel}=4\sqrt{c_0}$. So $c_0$ is linear in $s_0$ and $C_{\rm sel}\asymp\sqrt{s_0}$.
- Thm D window $q_n(M)=\min\{p,\lceil C_qM\log n\rceil\}$, $C_q=2(s(A+2)+4)/\log2$ (linear in $s$).
- Thm D/Thm S master constant $M_E=2s^2\bar b^2$ (signal-energy bound (E;M)), $M_C=2s\bar b^2$
  (`Dept/wave2/D/PROOF.md` §3.3; `Dept/wave2/S/PROOF.md` Step 1).
- DIST-1 changelog v1.4.7 (`Theory_work/Wave3/W3-DIST/STATEMENT.md:492`): $M_0=O((1+s_0^r)(A+1))$, $C$ free of $s_0^r$, for fixed $(\sigma_*^2,M,M')$.

## What every note must contain
1. A **break-point table**: one row per place where fixed $s$ (or $s_0$) enters, with columns
   `step | file:line | constant/quantity | dependence on s0 (explicit formula) | survives s0→∞? (yes / yes-with-rate-loss / no) | replacement + cost`.
   Include at least, where relevant to your results: $c_0(s,A)$, $C_{\rm fd}(k,A)$, $C_q$, window sizes ($q_n$, $m_n$, $m^\sharp_n$, $j_0$),
   prior-mass bound, model-size control (L-SIZE / Lemma S / X4(a)), the A7′(a) window $j_0$, Hellinger/contraction constants
   ($C$, $c$, $M_0$, $M_E$, $M_C$, $c_H$), the A4–A5 log-window vs needed window size, onset thresholds ($n_0$, $n_B$, $n'_\varepsilon$),
   finite-max-over-$s_0$ arguments (e.g. "max over $s_0\in\{1..s\}$", subsequence splits), anything else.
2. For each result: the best growth rate of $s_0$ under which the step survives (or the conditions that must be added),
   with the binding constraint named. Distinguish: (i) rate loss (e.g. $\epsilon_n\asymp\sqrt{s_0\log n/n}$ instead of $\sqrt{\log n/n}$),
   (ii) stronger beta-min ($C_\beta\asymp\sqrt{s_0}$, i.e. $b_{\min}\gtrsim\sqrt{s_0\log p/n}$), (iii) new assumptions
   (sparse eigenvalue / compatibility on sets of size $\asymp s_0$ or $s_0\log n$, growth of $p$, bounded $\|\beta^*\|$ instead of per-coordinate A6, ...).
3. A sharp answer to: **does the coded model-size prior (BB(1,p), no extra size penalty, fixed $g=n$) control $|S|$ when $s_0\to\infty$?**
   Give the computation: prior penalty per extra variable ($\approx\log p$ from $\binom{2p-1}{k}^{-1}$?) versus Occam factor $\frac12\log(1+g)$ and the
   likelihood gain of a spurious variable ($\chi^2$ max over $\binom{p}{k}$ sets). Does the per-variable margin stay positive uniformly in $k\le s_0+m$? What happens at $k\sim n$?
4. A verdict for your results: YES / PARTLY / NO with a growth rate and confidence (0–100%), and a sketch of an alternative proof route
   (assumptions, reused vs new lemmas, effort estimate in adviser-days). Do NOT write the alternative proof.
5. A short list of what you could not settle.

Write concisely; a dense 250–500-line markdown note is about right.
