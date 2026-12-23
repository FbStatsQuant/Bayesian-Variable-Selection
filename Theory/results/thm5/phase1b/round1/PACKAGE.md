# Theorem 5 (adopted form), phase 1: round 1 → round 2 package (to Prover-F and Prover-A)

Judge (phase1b/round1/JUDGE_RULINGS.md, dept/theory-t5 7f7f7897): IMPORTANT 5, NITPICK 7. Mathematics stands
($C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$); no pause. Ledger on main updated from the rulings: L-34 N5-a, L-35 N5-b,
L-36 N5-c, L-39 N5-e, L-41 A7′^u(a), L-42 A7⁺(a) passed; L-37 N5-d1 and L-38 N5-d2 (definition rows, conformance "No:
not implemented"), L-40 N5-f accepted, pending. Use these IDs and texts verbatim.

**Base text:** `phase1b/round1/MERGED.md`. Each prover revises it independently; then Prover-A's draft goes to Prover-F
for the merge. You may read everything in `phase1b/round1/`. Do not read the other prover's round-2 draft.

**Required fixes (exact text in the rulings):**
- J1-1: N5-d replaced by N5-d1 (check (H) and closure) and N5-d2 (PathSearch), definition rows; C2(ii) and SP-1 carry
  the printed label; implementation items to release gate RG-5 (outside the ledger).
- J1-2: definitions exact and total (fixed candidate list $\mathcal C_H$; path length $K$ of $\Omega$; ranking by
  $|\hat\beta_j|/\sqrt{(G_F^{-1})_{jj}}$; prefixes of lengths $1,\dots,k$).
- J1-3: Theorem C2 restated over tested candidates and split into (i) containment, (i′) its reading for the shipped
  engine (via N5-f), (ii) the best-model claim for the augmented method.
- J1-4: Corollary S and the large-sample reading of T(1) restated as error events tending to zero.
- J1-5: sharpness claims cut back (the counterexample shows Lemma C fails for $\varphi C_\beta<\sqrt2$; whether
  $\sqrt{2u}$ is needed is open); C2 note (i) replaced verbatim.

**Owner decisions pending (do not decide them; keep the text compatible with all options):** D-1 (a) sign C2(ii) and
SP-1 for the augmented method with label and RG-5 / (b) shipped-engine parts only / (c) write the searches first; cap
$u$ (judge recommends 16); placement of the searches (judge recommends post-processing); PathSearch kept or dropped.

From round 2 the council checks only these fixes. Change nothing else of substance.
