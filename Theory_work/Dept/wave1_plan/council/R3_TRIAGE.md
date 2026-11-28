# Plan Council R3: Finding Triage Table (Lead-A → Manager), 2026-11-28

Item: `Theory_work/Dept/wave1_plan/` @ 0696fb7a (v0.5). Round 3 = scoped fix-verification (owner directive), last round
before the arbiter. Bars: STATEMENTS ≥ 8.5, PLAN ≥ 8.0, per seat.

## Scores
| Seat | STATEMENTS | PLAN | Open blocking | R1 → R2 → R3 |
|---|---|---|---|---|
| OPUS | **8.9** ✓ | **8.8** ✓ | 0 | 8.1/7.9 → 8.7/8.6 → 8.9/8.8 |
| SOL | **8.8** ✓ | **8.7** ✓ | 0 | 7.9/7.6 → 8.3/8.2 → 8.8/8.7 |
| NEON | **9.4** ✓ | **9.2** ✓ | 0 | 7.8/7.3 → 9.2/9.0 → 9.4/9.2 |

**All three seats clear both bars, with 0 open blocking items and no blocking regressions.**

## R2 items: resolution
| ID | Status | Evidence |
|---|---|---|
| SOL-3 (Cor M1 plain English) | RESOLVED | Sol FIXED (LS:308–324, MPP:174–176, CHK T-34); Opus, Neon: consistent |
| SOL-4 ($n_\beta$ in note 5) | RESOLVED | Sol FIXED (LS:225–236, :306; MPP:73–77; T-26); Opus checked the §0/note 5/T-26/S-1 chain |
| SOL-5 (L-DES hypotheses) | RESOLVED | Sol FIXED (MPP:53); Opus re-derived (iv) |
| SOL-8 (L-SIZE-S setting; 1a′ $|T|$) | RESOLVED | Sol FIXED (MPP:57 vs `L1a_size_tail.md:10–19`); Opus opened `S.md:16–44` and found it matches |
| SOL-9 / OPUS R-1 (A8 rationale) | RESOLVED | Sol, Opus FIXED (LS:134–137) |
| OPUS R-2 / NEON note 1 (Cor S1 supplement remark) | RESOLVED (criterion) / PARTIAL (one example clause, non-blocking) | All three FIXED or PARTLY FIXED; the criterion is correct; see F-1, F-2 |
| SOL notes 1–2 | RESOLVED | Sol FIXED (LS:98–99; MPP:99–103) |
| NEON notes 2–3, OPUS T-14 | RESOLVED | Neon, Opus FIXED (LEAN:50; CHK:21) |

## New findings (all non-blocking; outside the verdict; none lowers a score)
| ID | Seats | Where | Finding | Rec | Proposed text |
|---|---|---|---|---|---|
| F-1 | Sol, Neon, Opus (N-1) | LS:263–264, Cor S1 supplement remark | "…and when $s>s_0$" reads as "fails whenever $s>s_0$". It can hold, e.g. $s=6,s_0=5,A=2$ (Sol) or $s_0=10,s=11,A=1$ (Opus) | ADOPT | "…, and it can fail when $s>s_0$." |
| F-2 | Sol | LS:263 | "(at $A=1.03$ only for $\log n\ge64$)": the exact cutoff is $\log n\ge63.66$, so "only" is wrong | ADOPT | "(at $A=1.03$, for example, when $\log n\ge64$)" |
| F-3 | Sol (note), Opus (N-2) | LS:249–251, Cor S1 | "$n_\beta$ depends only on $(\underline b,\varphi,A,s)$": $n_\beta$ is the least onset, so it is only bounded by such a quantity | ADOPT | "so here $n_\beta\le n^*(\underline b,\varphi,A,s)$." |
| F-4 | Opus (N-3) | MPP:53, L-DES | The row takes "an integer $q\ge1$", but $n_B$ is defined only for $q=q_n(M)$, $1\le M\le\sqrt n/\log n$; the row is used only there | ADOPT | Replace "and an integer $q\ge1$. Put $q'=\min(q,p)$." by "and $q=q_n(M)$ for some $1\le M\le\sqrt n/\log n$ (Thm S: $M=1$). Put $q'=\min(q,p)$." |

All four are one-clause wording fixes. By the owner rule, the authors (HQ Fable for F-1–F-3, HQ Astra for F-4) would own
any text. Lead-A will route them there on your ruling, or apply them in the supplement transcription if you prefer.
No route, theorem or assumption is affected.

## Recommendation
Plan Council gate PASSED at R3: all seats ≥ 8.5 / ≥ 8.0, 0 blocking. No arbiter needed. Awaiting the Manager's
ADOPT/DECLINE on F-1–F-4 before milestone (d).
