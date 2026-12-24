# Changing HQ or a department manager

Start with the [current brief](../README.md). HQ carries out the steps below within the requested scope.
A new thread starts read-only. Only one person or thread may direct each role at a time.

| Request | Action |
|---|---|
| Replace HQ | Use the designated successor at the project root on main. Preserve the four healthy managers. Have each acknowledge the new reporting route before handing over its work. |
| Replace one manager | Change just that appointment. Preserve HQ, other managers and all old worktrees. |
| Move the team | Verify the destination HQ first. Then onboard the authorized roles one at a time. Keep the old team paused at its last safe checkpoint. |
| Resume after interruption | Reopen the transfer record. Reuse already verified appointments and finish only the missing steps. |

## 1. Establish the last safe point

Run `python Tools/check_continuity.py` from the HQ root (Python 3.9+, use `python3` on Linux).
For a fresh clone without local records use `--ci` to check just the shared files. Both modes are read-only.
The local check compares the recorded branches, paths and commits to Git. T3 must still confirm identities,
live work and schedules. A missing roster starts recovery below. It never justifies a second launch.

1. Confirm the owner's scope, designated host, repository identity and project. Read the
   [handbook](../../../POLICIES.md), the brief and decisions since its reviewed commit. Use the
   [inventory](../../../INVENTORY.md) and the affected role's sources for details. Dated handoffs
   explain past actions. Do not run their startup commands.
2. Compare the local checkout with the current remote main when available. Use the reviewed commit
   from the brief in place of REVIEWED for the last two commands. Inspect differences before trusting older status.

   ```text
   git status --short --branch
   git worktree list --porcelain
   git rev-parse HEAD
   git ls-remote origin refs/heads/main
   git merge-base --is-ancestor REVIEWED HEAD
   git log --oneline REVIEWED..HEAD
   ```

   If history is missing or diverges, reconcile the branches first. If offline, label the local commit
   provisional. Preserve dirty work, unpublished commits and private material in place.
3. Use `t3_thread_list` on the intended project and environment, including settled threads and children.
   Follow pagination and moves. Verify candidates with `t3_thread_read`, including recent runs, pending
   input and work. Check `list_scheduled_tasks`, queued messages and any active jobs. Match by project,
   role, branch and identifiers. A title alone is ambiguous.
4. Open or reconstruct `_local/hq/CURRENT.md` in the HQ checkout. Start a dated transfer entry before
   launching. Ask reachable incumbents for their last safe checkpoint and pause new dispatch for the
   affected scope. Preserve running work under its current supervisor. Record missing evidence as unknown.

## 2. Appoint only the missing roles

For a requested new top-level thread use `t3_thread_launch`. If the owner designated the current thread
as successor, reuse it. Check the target's available provider, model and effort first. Use the approved
selection from the brief. A disabled account blocks that role until authorized access or a replacement
is available. Continue other roles. Do not switch accounts silently.

- Use titles `SMC BVS HQ (<host>)` and `SMC - <Role> Department (<host>)`. Pass HQ's verified link privately.
  HQ uses the root checkout on main. Give each new manager a separate T3 worktree based on
  `origin/main` with `startFromOrigin: true` and an unused `dept/<role>-<transition>` branch.
  Leave previous worktrees intact. Identify unmerged work explicitly before assigning it.
- Use the same `clientRequestId` for retries of one launch, derived from the project, destination,
  transfer and role. On a timeout, look up that request and recheck the roster before retrying.
  Preserve a new request ID for each genuinely new appointment.
- Pass the verified main SHA and role to the following prompt. If managers are behind main,
  give them the current brief from HQ and identify the difference. Do not reset their checkouts.

### Read-only onboarding prompt

> You are the incoming SMC-BVS [role] on [host], reporting to [HQ or owner]. This is transfer [reference].
> Verify your project, machine, branch, worktree, HEAD and status against [expected commit].
> Read POLICIES.md, Docs/HQ/README.md, Docs/HQ/Succession/README.md, the sources linked for your role
> and any later decisions. Reconcile the supplied checkpoint [summary or unknown]. Give the last accepted
> result and evidence, live assignments and leads, holds, missing dependencies and next permitted action.
> If incoming HQ, also list existing managers and any unresolved transfers. Do not edit, build, launch,
> send messages, change schedules or start work. Return READY with limitations or BLOCKED with the
> exact reason. Remain idle until the transfer is accepted.

## 3. Verify and transfer authority

HQ reads each reply. For a new appointment require all four checks.

1. The provider and `recentRuns.executedModel` match the designated account and model.
2. The project, host, worktree, clean branch and full SHA match the assignment.
3. The successor identifies its actual queue, holds, checkpoint and missing dependencies.
4. The successor is idle with zero new leads, pending approvals or side effects.

If evidence is missing or conflicts, keep that appointment pending. Readiness to coordinate does not
imply the ability to access private drafts, run a build or reproduce results.

Record the acceptance time, outgoing and incoming leads and exact scope. Update the reporting route,
obtain acknowledgment from affected managers, and release only explicitly assigned work. When changing
HQ, the outgoing CEO stops dispatch before the incoming CEO starts. If the predecessor is offline, use
the owner's designation for continuity. Defer side effects that might duplicate an unknown job.

Verify the owner, timing, time zone and next run of each applicable schedule. Move only authorized
routines, once, after confirming the old trigger cannot fire. If that is impossible, leave replacement
scheduling pending. Never infer that settling a thread stops a schedule.

## 4. Retire or recover

- **Safe to retire** means the successor acknowledged the checkpoint, no work, approvals, queued
  messages or schedules depend on the old thread, and any unpublished work has a recorded custodian.
  With retirement authority, use `t3_thread_organize` to settle only verified superseded IDs. Check
  the resulting settled flags and the active roster. Preserve history, branches and worktrees.
- **Failure before acceptance** leaves the previous appointment in force when reachable. Record the
  failed attempt. Correct the blocker and resume at the first unverified step.
- **Offline predecessor** stays pending. On reconnection, read its intervening history, check for
  live work and schedules, reconcile decisions and resume retirement. Never replay work on the
  strength of an old queue. Resolve routine gaps at HQ. Take only indispensable decisions to the owner.

## Keeping the next handoff small

At each material checkpoint managers send HQ a short update. HQ alone updates the [brief](../README.md)
and records consequential decisions with their evidence in the same change. Include the last reviewed commit, role,
accepted result, authorized next action, holds and dependencies. Keep the brief short enough to read
at startup. Preserve earlier decisions and freezes as dated records.

Keep one private entry per appointment in the HQ checkout. Before the heading `## Transfer log`, include one
line per active checkout in the format `- BRANCH at FULL_SHA in ABSOLUTE_PATH`. Use lowercase department
names in branches. Refresh these lines after each accepted checkpoint, including HQ commits. Put previous
entries and unresolved transfers below the heading.

```text
UTC / transfer / role / scope / outgoing and incoming threads / authority
Environment / project / host / provider and actual model / launch request / run
Worktree / branch / HEAD / dirty or unpublished work and custodian
Last accepted checkpoint / evidence / next assignment / holds / missing access
Leads / jobs / spend and remaining authority / pending requests / scheduled triggers
Acknowledged by / accepted at / retirement verified or pending / next recovery step
```

Keep credentials out of both records. A planned move carries only needed private metadata over an
authorized private route. Verify receipt. If that copy is missing, reconstruct from Git, T3 and the
last verified checkpoints. Do not publish the private roster or require chat history for basic onboarding.

Before sharing a change, stage only public paths, inspect the diff and run `bash Tools/prepush_scan.sh`.
On Windows invoke the Git Bash executable directly if necessary. After committing, rerun the handoff
check, inventory and link checks. A successor should be able to name the designated host, four managers,
current holds and next permitted action from a clean clone without reading an old thread.
