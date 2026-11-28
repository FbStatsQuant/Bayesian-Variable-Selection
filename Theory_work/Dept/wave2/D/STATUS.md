# Lead-D ticket status (Thm D; shared lemmas L-SCALE, L-HELL, L-DES, L-SIZE)

Base: LOCK v1.0.1 = `f47c99eb` (`dept/theory`). Branch `dept/theory-w2-D`. Status words: DRAFT / PROMISING / DEFINITIVE only.

## 1. Deliverables

| File | Version | Status |
|---|---|---|
| `Theory_work/Dept/wave2/D/PROOF.md` | 1.0 | DEFINITIVE (council R1 PASSED; Manager PASS 2026-11-28) |
| `Theory_work/Dept/wave2/shared/L-SCALE.md` | 1.0 | DEFINITIVE (reviewed with Thm D) |
| `Theory_work/Dept/wave2/shared/L-HELL.md` | 1.0 | DEFINITIVE (reviewed with Thm D) |
| `Theory_work/Dept/wave2/shared/L-DES.md` | 1.0 | DEFINITIVE (reviewed with Thm D) |
| `Theory_work/Dept/wave2/shared/L-SIZE.md` | 1.0 | DEFINITIVE as an interface record (sources checked; E2(ii) line-checked; not council-reviewed, since Thm D does not consume it) |

Shared files sit under `wave2/shared/` as `MASTER_PROOF_PLAN.md` §1 requires. This is outside `wave2/D/`. The Manager is
informed (milestone (a)).

## 2. Header reconciliation (MASTER_PROOF_PLAN §5 item 6; checklist T-18)

These are notes only. The frozen files are not edited. Each file below has a stale header ("DRAFT", "DRAFT (by this
seat, unchecked)" or "PROVED (by this seat, unchecked)"). Each was recomputed on this branch: its current sha equals
its checked sha (LF-normalised, 16 hex), and its check state is its registry row.

| File | Stale header | Current sha = checked sha | Registry (claims.tsv) | Check record |
|---|---|---|---|---|
| `W3-DIST/lemmas/DIST12.md` | `:3` DRAFT (by this seat) | `111c31af7990b881` | :484, :485 PROVED-CHECKED | DEPS TC/DIST-1, TC/DIST-2 |
| `W3-DIST/lemmas/X.md` | `:3` DRAFT | `15d23ee7a05e96a1` | :495, :496 | DEPS X, X′ |
| `W3-DIST/work/B_transfer/H.md` | `:3` | `1ca0d39c24eebd49` | :491 | DEPS H; also [DIST]:325 "(not line-checked.)" is stale (RECONCILIATION D4) |
| `W3-DIST/work/B_transfer/T.md` | `:3` | `193cdc8145e724e8` | :492 | DEPS T |
| `W3-DIST/work/C_size/S.md` | `:3` | `956fdbb925c113a5` | :493 | DEPS S |
| `W3-DIST/work/C_size/V.md` | `:3` | `dffd4ca5f2889158` | :494 | DEPS V |
| `W3-DIST/work/E_bridges/ASSEMBLY.md` | `:3` | `e2bb6ed765be030f` | :488 | DEPS R/Theorem-A |
| `W3-DIST/work/E_bridges/B0.md` | `:3` | `e60274f7fb68242a` | :499 | DEPS B0 |
| `W3-DIST/work/E_bridges/B1.md` | `:3` | `9c06b7ffabb109ce` | :500 | DEPS B1 |
| `W3-DIST/work/E_bridges/B2core.md` | `:3` | `77eaa30c4d7ba5ef` | :501 | DEPS B2-core |
| `W3-DIST/work/E_bridges/B2.md` | `:3` | `5c1328b5bad99922` | :502 | DEPS B2 |
| `W3-MISR/lemmas/R_reduction.md` | `:3` PROVED (by this seat, unchecked) | `99ee5fcefde1fe44` | :412 | K1 Sol line check; council R2 |

## 3. Statement carrier (`W3-DIST/STATEMENT.md`, sha `dd90dc79c3187892`)

Sol's last diff check read `1662ba905918bb90` (`reviews/D3_sol_diff.md:1`). **Closed by the Lead-D Sol line check**
(`council/LINECHECK_sol.md` §8). Sol recovered that file from Git (`e252caa5`). Display (1.1) and Thm A(i) are
byte-identical in the two carriers. The difference is the T5-R1/R2/R4 patches, relative to the pre-T5 carrier
`70b367001c7509ab`, plus the intervening v1.4.9–v1.4.10 and review-trail edits. Of these, only l.152 (T5-R4) is cited
by Thm D (PROOF.md §2.3).

## 4. Not cited

- `W3-DIST/work/D_output/P6_DISTC.md` has VERSION DRIFT. It is cited only by DIST12 consequence (e), which Thm D does not
  use.
- `W3-DIST/work/E_bridges/B3.md` has VERSION DRIFT. It is for Thm B only and is not used.
- W3-POST:Cor-1R is unchecked and is not used.

## 5. Interface errata, Manager ADOPT 11-28 (L-SIZE; raised by the L-SIZE worker). O-E2 CLOSED (E2(ii) VERIFIED)

All four are ADOPTED (Manager ruling 2026-11-28). The old→new text is applied in the interface rows of
`wave2/shared/L-SIZE.md`, which is now the authoritative L-SIZE interface. `wave1_plan/` is not edited.

- **O-E2 (check gap).** L-SIZE-E's upper bound E2(ii) (and E1(c)) has no cross-family line check
  (`W3-T03ACC/reviews/LC_A_line_check_sol.md:22,108`). The plan row calls the source "checked". Consumer: Thm S (Lead-S),
  not Thm D. Lead-D adds E2(ii) to the Sol line-check scope (`L-SIZE.md` O-E2).
- **O-E1 (text).** The L-SIZE-E interface omits $p\ge2$. Harmless: for $p=1$ the claim is trivial. Exact old→new text
  is in `L-SIZE.md` §1.4.
- **O-1a (text).** The L-SIZE-1a $O_P$ conclusion does not state that $(\sigma_*^2,M,M',\varphi_0^2)$ are fixed along
  $n$. Old→new text is in `L-SIZE.md` §2.4.
- **Stale line ranges.** Source-column line ranges in the plan row (1a at `W3-POST/STATEMENT.md:43–50, 52–59`; S at [DIST]:342–348).

## 6. Council and adviser threads

Recorded in `council/README.md` (spawned 2026-11-28).

## 7. Log

- 2026-11-28: worktree fast-forwarded to `f47c99eb` (LOCK v1.0.1). Shared lemma drafts and PROOF.md v0.1 written.
- 2026-11-28: advisers (Fable, Astra) and seats (Opus, Sol, Neon) spawned; Sol line check launched; milestone (a) sent.
- 2026-11-28: Manager ADOPT of the four L-SIZE interface errata; applied in `shared/L-SIZE.md`.
- 2026-11-28: Lead-M interface request (Cor M1(i): I-1 to I-3, L-HELL with f†=f_0) answered: confirmed, caveats $|C|\ge2$ and A1 via A9′.
- 2026-11-28: Fable pre-council note (D-3.1(c) / Step 5 joint union bound) adopted; folded into v0.2 with the line check.
- 2026-11-28: Sol line check returned (VERIFIED-WITH-AMENDMENTS, 12 MINOR; E2(ii) VERIFIED, sent to Lead-S, cc Manager). v0.2 = Fable R1–R5 + Lead E1–E12, cross-checked by Fable and Astra (`council/RESPONSE_v02.md`).
- 2026-11-28: council R1 (Opus 9.3/9.0, Sol 9.5/9.2, Neon 9.3/9.2; 0 blocking). Manager PASS. Adopted fixes F1–F4 (`council/RESPONSE_R1.md`). PROOF.md and the shared lemmas go to v1.0. Merged into `dept/theory`.
