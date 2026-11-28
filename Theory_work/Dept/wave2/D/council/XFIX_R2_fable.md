# XFIX_R2_fable — adviser Fable's cross-check of Astra's D-R3 fix draft (2026-11-28)

Checked at `b956761d`: PROOF.md `7d38229a78c76178`, STATUS.md `5edc85ae304144e8`, `shared/L-SIZE.md`
`9a8d0fca8444e6b2`. Input: `TRIAGE_R2.md`, `R2_sol.md` (SOL-R2-1), `FIX_R2_astra.md`. Astra's four OLD blocks each
occur exactly once in their target file.

| Edit | Verdict |
|---|---|
| F5, `shared/L-SIZE.md:112`, lead-in and first two sentences | AGREE |
| F5, `shared/L-SIZE.md:112`, last sentence | AGREE |
| F5, `D/STATUS.md:59–61` | AGREE |
| F6, `D/PROOF.md:475–476` | AGREE |

## 1. Each NEW text is true

- **LC-A did not check E2(ii) or E1(c).** `LC_A_line_check_sol.md:108`: "E1(c), E2(ii),(iii), E3: their mathematical
  proofs and conclusions were not checked." Line 22 is the excluded-step dependency check that names the same items.
  "Did not check" (L-SIZE) and "excluded" (STATUS) both match.
- **The Lead-D Sol line check verified E2(ii) at source sha `1497376391655759`.** `LINECHECK_sol.md:76–78` is §9,
  "L-SIZE-E, E2(ii) — VERIFIED", and the sha is the one pinned for the W1-T03R proof at `LINECHECK_sol.md:12`. It
  equals the source sha in `L-SIZE.md:84, 87, 324`.
- **The verdict was sent to Lead-S.** `STATUS.md:79`.
- **E1(c) remains unchecked and is outside the L-SIZE-E interface.** §9 uses E1(b) and the $\gamma_m\ge0$ step only.
  The interface text cites E1(a), (b) (`L-SIZE.md:110, 324`), and `L-SIZE.md:87` says the same.
- **"The later check of `PROOF.md:54,60` closes the gap for Thm S to cite E2(ii)."** §9 checks the statement
  (W1:49–54) and its proof (W1:60). In this paragraph `PROOF.md` is the W1-T03R source, as in the sentence it replaces.

Astra's lead-in goes one step beyond Sol's suggested text: it also rewrites the bold sentence. That is right. The old
bold sentence said "E2(ii) and E1(c) are in the Lead-D Sol line check", which was not accurate for E1(c).

## 2. Nothing left that contradicts the closure

After the edits, `L-SIZE.md:112` reads: closed; LC-A did not check; the later check verified E2(ii); E1(c) unchecked
and outside; the worker re-derivation (labelled "not a check", historical); the gap is closed for Thm S. No sentence
in it contradicts another. `STATUS.md` §5 has a CLOSED heading (l.54) over a closed bullet.

I searched PROOF.md, STATUS.md, L-SCALE.md, L-HELL.md, L-DES.md and L-SIZE.md for E2(ii), O-E2, E1(c) and for
"pending", "unchecked", "not checked", "no cross-family", "needed before". Remaining hits on E2(ii):

- `L-SIZE.md:3, 7, 87, 327`, `STATUS.md:13, 54, 79`, `PROOF.md:433`: all record the verification or the closure.
- `L-SIZE.md:97, 131`: the statement of E2(ii), no check claim.
- `L-SIZE.md:324`: "E1(c) unchecked". True, and it is about E1(c).
- **`L-SIZE.md:86` — confirm Astra: historical and correct.** The row is the LC-A row ("line check (Sol, blind)").
  Its "Not checked" list is what LC-A did not check, with the LC-A lines cited. Row 87, directly below, is the later
  check. Sol's R2 review reads l.87 and l.327 as correct and flags nothing at l.86.
- **`L-SIZE.md:88` — confirm Astra: historical and correct.** "pending" is inside a quotation of the source header.
  The row's own claim is that the header is stale for the items LC-A verified, which is true. It does not say that
  E2(ii) is pending.

The other "unchecked" or "not line-checked" hits are quotations of stale source headers that the files already mark
as stale (`L-SCALE.md:23`, `L-HELL.md:21–22`, `L-DES.md:32`, `L-SIZE.md:197, 291`, `STATUS.md:21, 28, 37`), and
`STATUS.md:52` (W3-POST:Cor-1R, not used). None concerns E2(ii).

## 3. Nothing else changes

- F5 touches one fidelity note (`L-SIZE.md` §1.4, O-E2) and one STATUS bullet. No statement, bound, constant,
  interface row or proof step is in those lines. The consumes rows `L-SIZE.md:324–327` are untouched.
- No sha value changes. The NEW text repeats the source sha `1497376391655759` already at `L-SIZE.md:84, 87, 324`.
- F6 removes only the second copy of "Every step is written here or cited at a checked sha." §12 then reads "… the
  Sol line check is closed (§9). Every step is written here or cited at a checked sha."

One note for Lead-D, not a change to Astra's text: the three edited files get new file hashes. The current hashes are
pinned only in the R2 review records and `TRIAGE_R2.md`, which stay as they are. The D-R3 brief should pin the new ones.

F5, F6: AGREED
