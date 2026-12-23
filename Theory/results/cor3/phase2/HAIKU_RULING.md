VERDICT: item 6.6 is a notation-only difference. ACCEPT, no edit to the ledger or to COR3.md. The ledger check is CLEAN.

# Corollary 3, phase 2: judge ruling on the Haiku ledger check

Judge: Fable 5.2, effort high, 2026-12-06. Read: `phase2/LEDGER_CHECK.md` (FAIL (1), item 30; FLAGs 16–20, 34);
`COR3.md` at `dept/theory-cor3` `5ca94bbd` (header, C.8 l.760, C.10 l.1014–1034); ledger Note 4 on L-10 at main
`f70f7863`; `phase1/PROPOSAL_FINAL.md` §2.3.

## 1. Item 30 (6.6, equal correlation): notation only

- Ledger Note 4: "with equal correlation $\rho\in(0,1)$ and **one** left-out active predictor,
  $\gamma_j=\beta^*_O\rho/\{1+(\lvert\mathcal C\rvert-1)\rho\}$".
- `COR3.md` C.10, case 3: "$\gamma_j=\beta^*_k\rho/\{1+(|\mathcal C|-1)\rho\}$".

$O=S_0\setminus\mathcal C$ is the set of left-out active predictors (C.10 l.1014; signed §2.3). In this case it has
one element, $O=\{k\}$, so $\beta^*_O$ and $\beta^*_k$ are the same number. `COR3.md` itself writes
$\gamma=\operatorname{Var}(x_{\mathcal C})^{-1}\operatorname{Cov}(x_{\mathcal C},x_O)\beta^*_O$ (C.8 l.760) and
$\gamma=\sum_{k\in O}\beta^*_kg^{(k)}$ (C.10 l.1016), which agree. The formula, the count and the conclusion are the
same on both sides.

**Ruling: accept. Neither side changes.**
- The ledger note is not edited: signed `phase1/PROPOSAL_FINAL.md` §2.3 quotes it verbatim, and an edit would
  break that copy for no gain.
- `COR3.md` is not edited: C.10 names the single predictor $k$, which is the clearer form there.

**The cause is mine.** §6 item 6 of `phase2/round2/JUDGE_RULINGS.md` wrote the third count with $\beta^*_k$, the
file's symbol, although it described the ledger note. The Haiku agent compared as told and was right to report a
symbol difference. Read item 6 as: "the three counts agree in substance; the ledger writes $\beta^*_O$ with
$O=\{k\}$".

**Item 30 is reclassified PASS (notation).** With it, the check has 0 FAIL: **the Haiku ledger check is clean.**
The manager may add one line under the first line of `phase2/LEDGER_CHECK.md`:

> Judge ruling (`phase2/HAIKU_RULING.md`): item 30 is notation only ($\beta^*_O=\beta^*_k$ when $O=\{k\}$); accepted, no edit. Check CLEAN.

## 2. The flags

- **Items 16–20 ("cand.").** Accept, no edit. "cand." is the ledger's own abbreviation of "candidate form" in the
  users cells (it is also used there for Cor M1). My §6 item 3 spelled the words out.
- **Item 34 (commit named in the header).** Not an error: the ten rows and Note 4 are identical at `2d20f754`,
  `1e31c2b6` and `f70f7863` (my hashes of the ten row lines: `1f11954bad432858` at all three; Note 4:
  `6fb8498573e14a7b` at all three). **Update it, but only in the edit that sets the status to SIGNED**, so the file
  is touched once. Exact text, header: replace

  > the row texts of Part B match main `1e31c2b6` (script; the Haiku ledger check names its own commit in its report)

  by

  > the row texts of Part B match main `f70f7863`, the commit of the Haiku ledger check (`phase2/LEDGER_CHECK.md`, with `phase2/HAIKU_RULING.md`); they are identical at `2d20f754` and `1e31c2b6`

  The Part B line "copied by script from … main `2d20f754`" stays; it is true and the header now covers it. This
  edit and the status line are provenance only, so the Haiku check is not rerun for them.

## 3. Safe stop

Unchanged from `phase2/round2/JUDGE_RULINGS.md` §4: every condition is met except the signature (HQ and its two
advisers).
