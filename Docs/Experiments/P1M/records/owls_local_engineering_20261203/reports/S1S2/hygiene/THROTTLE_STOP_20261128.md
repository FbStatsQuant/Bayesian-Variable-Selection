# S2 throttle timer stop (Owls, 2026-11-28)
Units: s1s2-s2throttle.timer + paired s1s2-s2throttle.service; both TRANSIENT (systemd-run, /run/user/71711/systemd/transient/), ran s2_throttle_ctl.sh.
Before: timer active (waiting), next 05:40 CST, last 05:30; service inactive/dead (not running, nothing to wait for); 4 user timers listed.
Commands: `systemctl --user stop s1s2-s2throttle.timer` (rc=0); `systemctl --user disable ...` -> "Unit file does not exist" (expected for a transient unit; stop is enough, it has no unit file to disable).
After: timer and service both inactive; `list-units 's1s2-*'` = 0 units, `list-timers --all` = 3 timers (only s2throttle gone; tmpfiles-clean, bnp-lh-nightly, grub-boot-success unchanged), so it cannot fire again. Diff confirms the only change is this unit.
No other unit touched; no file deleted; no crontab/ssh/credentials edit; no scancel/scontrol; no NOTS access.
