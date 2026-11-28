# Brief: Sol line check of the KEY steps of Thm D (Lead-D, Wave 2)

You are a cross-family line checker (gpt-6.2-sol). Lead-D wrote a proof of Thm D as a transcription of a checked
source. Check it **line by line**: is every step true, and does every cited line say what the proof says it says? Do
not score. Do not suggest generalisations or style edits. Report only errors, gaps and mis-citations.

**POLICIES §14 (binding): never delete any file; never write or redirect output outside this worktree; scratch only
in `<worktree>/.rc_tmp/`; no /tmp.** Worktree root: the current checkout (branch `dept/theory-w2-D`). Do not commit or
push. Write exactly one file: `Theory_work/Dept/wave2/D/council/LINECHECK_sol.md`.

## Files under check
- `Theory_work/Dept/wave2/D/PROOF.md` v0.1 (the proof)
- `Theory_work/Dept/wave2/shared/L-SCALE.md`, `L-HELL.md`, `L-DES.md` v0.1 (shared lemmas it cites)

The frozen statement is `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` §2 Thm D (l.184–198) with A1–A6 (l.49–85)
and §0 (l.17–43). Sources are under `Theory_work/Wave3/W3-DIST/` (STATEMENT.md, lemmas/DIST12.md, lemmas/X.md,
work/B_transfer/H.md, work/E_bridges/{ASSEMBLY,B0,B1,B2core,B2}.md) and `Theory_work/Wave3/W3-MISR/STATEMENT.md`.
Those sources are already cross-family checked. **Do not re-check their proofs.** Check that PROOF.md uses them
correctly.

## Items (give each a verdict: VERIFIED / VERIFIED-WITH-AMENDMENTS / NOT VERIFIED, with file:line evidence)
1. **D-1 (PROOF.md §3).**
   - The crosswalk of paper A1–A6 to [DIST] (A1)–(A5) (reader version, STATEMENT.md:169–179).
   - Lemma D-1.1, the ceiling bound and the A4–A5 onset at $c=C_qM+1$.
   - Lemma D-1.2 ($n_M$).
   - The constants $c_H$, $M_0$ and $n_0(M)$. In particular: do $c_H$ and $M_0$ depend only on $(s,A,L,c_\psi,\bar b)$?
2. **D-2 (§4) (1)–(4).** Check against the cited lines: the clipped window (B2.md:28–31, 76–88; X.md:84, 123–128); the
   $\bar\varepsilon^2$ term (H.md:39; DIST12.md:39–48); $n_0(M)$; the separation of $d_1$ and $q_n$.
3. **D-3 (§5) Lemma D-3.1.**
   - Is (c) correct? That is: the proof of (1.1) at DIST12.md:50–63 bounds the event read with the convention
     "posterior probability = 1 on inadmissible data".
   - Is (b), the null set of constant $y$, correct?
4. **Assembly (§6), Steps 0–5.** Check every inequality, including ($\alpha$), ($\beta$) and $e^{-c_\star t}=n^{-2c_HM}$.
   Confirm that the proof needs only DIST-1 (1.1) plus L-SCALE and L-DES, and not Thm A(i).
5. **L-SCALE §4** (the generalisation of B0 from $(\alpha^*,\sigma_*)$ to deterministic $(a,\sigma)$), **L-HELL §4**
   (the general-target extension of (H-pop)), and **L-DES §§3–4** (citations of B1, B2-core, B2; the constant
   $5p\,e^{-c_2n/L^4}$).
6. **T-31.** In X.md, is the identity $E[m_b/f_0]=1$ (`lem:num`) used only with a data-free $b$, i.e.
   $b_-=b_0\sigma^2/2$, and never with $b=b_0s_y^2$? (X.md:94, 143–146, 229.)
7. **T-33.** X.md:123. Is $S\cup S_0$ ("possibly $\notin\Omega$") used only through its score $\ell$, never given a
   posterior probability?
8. **Statement carrier (PROOF.md §2.3).** Is the difference between W3-DIST/STATEMENT.md at the Sol-checked sha
   `1662ba905918bb90` (see `W3-DIST/reviews/D3_sol_diff.md`, `reviews/DIFFS_D3.patch`) and the current sha
   `dd90dc79c3187892` only the patches `Theory_work/Wave3/PRE_LEAN_PASS/T5/T5-R1_correction.patch`, `T5-R2…`,
   `T5-R4…`? Does none of them touch display (1.1) (l.75–77) or Thm A(i) (l.185–189)? If the exact old text is not
   recoverable, say so and say what you compared instead.
9. **Extra (shared lemma L-SIZE-E, consumer Thm S).** Line-check E2(ii) of
   `Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md` (statement at l.49–55, proof from l.60). This upper bound
   on $m^\sharp_n(\omega)$ has never been line-checked (`W3-T03ACC/reviews/LC_A_line_check_sol.md:22,108`). Verdict
   plus evidence.

## Output format (`LINECHECK_sol.md`)
- Header: checker model, date, the sha (LF-normalised, `tr -d '\r' | sha256sum | cut -c1-16`) of each file under check.
- One section per item 1–9: the verdict, the evidence, and findings with IDs LC-1, LC-2, … Each finding is marked
  FATAL / MAJOR / MINOR, with exact old→new text where a fix is obvious.
- A final line: `OVERALL: <VERIFIED | VERIFIED-WITH-AMENDMENTS | NOT VERIFIED>; findings: <n> (FATAL a, MAJOR b, MINOR c)`.

Your final message: the OVERALL line and the path, nothing else.
