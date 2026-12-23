# D-R3 fix-only draft at b956761d

The worktree is detached at the requested commit. The remote branch has advanced to c9a423b1. All OLD blocks were checked against b956761d.

## F5 · shared/L-SIZE.md:112 (check history)

OLD

```
**O-E2 (check gap; the plan row says "Source (checked)"). Manager ADOPT 2026-11-28: E2(ii) and E1(c) are in the Lead-D Sol line check (`wave2/D/council/LINECHECK_sol.md` item 9); verdict sent to Lead-S. CLOSED: E2(ii) VERIFIED (§9 of the line check); E1(c) unchecked and outside the interface.** E2(ii), the upper bound the interface states, has no cross-family line check, and neither has E1(c). Both are still labelled "PROVED" only by the author.
```

NEW

```
**O-E2 (closed). Manager ADOPT 2026-11-28.** The original LC-A did not check E2(ii) or E1(c) (`W3-T03ACC/reviews/LC_A_line_check_sol.md:22,108`). The later Lead-D Sol line check verified E2(ii) at source sha `1497376391655759` (`wave2/D/council/LINECHECK_sol.md` §9, l.76–78). The verdict was sent to Lead-S. E1(c) remains unchecked and is outside the L-SIZE-E interface.
```

## F5 · shared/L-SIZE.md:112 (after the worker re-derivation)

OLD

```
Needed before Thm S cites E2(ii): one line-check of `PROOF.md:54,60` by a cross-family seat (Sol or Astra), or Thm S cites only E2(i) ($m^\sharp_n\le m_n(\omega)$, VERIFIED).
```

NEW

```
The later check of `PROOF.md:54,60` closes the gap for Thm S to cite E2(ii).
```

## F5 · D/STATUS.md:59–61

OLD

```
- **O-E2 (check gap).** L-SIZE-E's upper bound E2(ii) (and E1(c)) has no cross-family line check
  (`W3-T03ACC/reviews/LC_A_line_check_sol.md:22,108`). The plan row calls the source "checked". Consumer: Thm S (Lead-S),
  not Thm D. Lead-D adds E2(ii) to the Sol line-check scope (`L-SIZE.md` O-E2).
```

NEW

```
- **O-E2 (closed).** The original LC-A excluded E2(ii) and E1(c) (`W3-T03ACC/reviews/LC_A_line_check_sol.md:22,108`).
  The later Lead-D Sol line check verified E2(ii) for Thm S (`council/LINECHECK_sol.md` §9).
  E1(c) remains unchecked and is outside the L-SIZE-E interface.
```

**F5 search.** The two passages above contain all stale present-tense claims across D/PROOF.md, D/STATUS.md and the four shared files.

- shared/L-SIZE.md:86 — historical, correct as it stands. The exclusions describe LC-A. The later Sol verification has its own row at l.87.
- shared/L-SIZE.md:88 — historical, correct as it stands. “Pending” quotes the pinned source header.
- shared/L-SIZE.md:3,7,87,327 and D/STATUS.md:13,54,79 and D/PROOF.md:433 record verification or closure. The unchecked item at shared/L-SIZE.md:87,324 is E1(c).

## F6 · D/PROOF.md:476 (sentence starts at l.475)

OLD

```
step is written here or cited at a checked sha. Every step is written here or cited at a checked sha.
```

NEW

```
step is written here or cited at a checked sha.
```

F5, F6: FINAL
