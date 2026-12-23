# Theorem 3 + Corollary 2, phase 1: round 1 → round 2 package (to Prover-F and Prover-A)

Judge, round 1: `round1/JUDGE_RULINGS.md` (`dept/theory-t3` ‹commit›): IMPORTANT 2, NITPICK 14; nothing
theorem-breaking; nobody disputes a statement; no assumption added or changed. **Round 2 is a fix-check only: no new
mathematics.** The ruling gives the exact text of every fix. Use those texts word for word. If you find one of them
wrong, say so in your table; do not change it silently.

**Rulings on the flags.**
- **J-1:** Corollary 2(ii)(b) takes all conclusions of the signed Theorem 2(b), as proposed. The alternative of O-2
  is dropped.
- **J-2:** the title "any response law with a finite second moment" stands.
- **J-3:** Corollary 2(i) has one input, the signed Theorem 1. Theorem 1 + Corollary 2(i) were signed in final form
  during round 1: `Theory_work/Dept/t1/THM1.md` on main (`330e884d`; worktree `C:\Users\felip\BVS-wt\T1`). §1.3(i)
  here is that signed text and must stay word for word. Corollary 2(i) never cites `COR3.md`.

**Important fixes.**
- **J1-1:** note 3 no longer says that (b) "cannot be dropped"; the paragraph on what the signature covers is
  replaced by the ruled text; one sentence of §3.2 is reworded.
- **J1-2:** new §7, "Delta for the Lean Department" (text in the ruling). Confirm L3-Δ0 on the current Lean branch
  (`C:\Users\felip\BVS-wt\LEAN`, `lean/thm1`) and correct it if the tree has moved. No Lean work.

**Nitpicks to apply as worded (N-1 … N-14).** Statement side: N-3 (note 1, with the verified clause on Song and
Liang), N-4 (convention for other data sets), N-5 (thresholds, $C_q$, $\zeta$ in §1.1), N-6 (two plain-English
sentences), N-14(1) (the flag paragraph leaves §1.3). Elsewhere: N-1 (S-2: nonempty projected support, fixed bound
$s_{\mathcal C}=2s$, scope note), N-2 (S-1), N-7 (L-07 rows), N-8 (§3.5 and note 10), N-9, N-10, N-11 (note 12 cites
Proposition SH of the signed Corollary 3), N-12 (Theorem 1 is signed), N-13 (§5, §6), N-14.

**Ledger.** The manager writes the L-08 changes to main (status "passed"; a note at the end of the Test; Evidence).
Recopy the L-08 Test in §2.3 from main after that write, and name the commit in §2.2. Row texts do not change.

**Do not touch:** (i)–(iii) of Theorem 3 and the paragraph on $f_0$; §1.3 apart from deleting the flag paragraph;
the row texts of §1.2 and §2.2; any file under `Dept/cor3/`; the pinned files `wave2/M/PROOF.md`, `wave2/D/PROOF.md`,
`Wave3/W3-DIST/lemmas/DIST12.md`.

**Working rules.** Base text: `round1/MERGED.md`. You may read everything in `round1/` and the ledger. Do not read
the other prover's round-2 draft. Output: `round2/DRAFT_F.md` (Prover-F) or `round2/DRAFT_A.md` (Prover-A): the
complete proposal, with a short table "item → where fixed" in place of §M. Then Prover-A's draft goes to Prover-F
for the merge (`round2/MERGED.md`). Do not commit or push. Reply with the path and a five-line summary.
