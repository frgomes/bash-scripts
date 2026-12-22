---
id: 2
type: story
title: "The cold heavy run goes green and the baseline closes"
parent: epic-measured-baseline
covers: [REQ-04, REQ-05, REQ-06, REQ-07, REQ-08, REQ-09]
okrs: [OKR-1]
invariants: [INV-1]
context: [_bmad-output/test-vision.sh, _bmad-output/vision-test-plan-2026-12-22.md]
after: [1]
refined: true
hitl: true
risk: medium
---

# The cold heavy run goes green and the baseline closes

## Description

From the root-versioned harness, `VISION_HEAVY=1` reports zero FAILs on the cold user — container smoke, kubectl as-is, Firefox/Thunderbird — and a person records the two manual checks (T2.4, T8.3), the tester's distro, and the named leftover into the test plan's closed baseline. This is SC-1, measured (OKR-1).

## Requirements

- **REQ-04 — Heavy green:** WHEN `VISION_HEAVY=1` runs from the root copy on the cold user, the harness shall report zero FAILs across T3.2, T5.3, and T6.
- **REQ-05 — kubectl as-is:** WHEN T5.3 runs, it shall measure `install_kubectl` as-is, before any migration retires it.
- **REQ-06 — Manual checks recorded:** WHEN the suite finishes, a person shall record the T2.4 direnv-allow result and the T8.3 cross-terminal history result.
- **REQ-07 — Environment recorded:** WHEN the baseline closes, the maintainer shall record the tester's distro and name the 191-vs-190 untracked leftover.
- **REQ-08 — Baseline closed (OKR-1):** WHEN the heavy run finishes, the test plan's baseline block shall carry the full output and the closed record.
- **REQ-09 — Fail path:** IF any heavy check reports FAIL, THEN the maintainer shall diagnose it before the baseline closes.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate (the heavy run is the gate's first full pass)
- Must not change: `install_kubectl` — measured as-is here; its re-point belongs to epic-mise-migration's pilot story.
- Must not change: T9's shape — the aim-9 default freeze holds during this run.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-04] | `VISION_HEAVY=1 ./test-vision.sh` from the root copy on rose@mars | summary shows 0 fail; exit code 0 | CLI |
| [REQ-05] | the heavy run's T5.3/T5.4 | `install_kubectl` succeeds; `kubectl` on PATH | CLI output |
| [REQ-06] | T2.4 direnv-allow and T8.3 cross-terminal steps at the prompt | both results recorded in the test plan | manual record |
| [REQ-07] | `cat /etc/os-release` on mars; the untracked-file leftover | distro recorded; leftover named | record |
| [REQ-08] | the baseline block after the run | full output pasted; block closed | file inspection |
| [REQ-09] | any heavy FAIL | diagnosis recorded before close | record |

Verify: run `VISION_HEAVY=1` from the root copy on rose@mars; observe exit code 0; paste the output into the baseline block; record the manual checks, the distro, and the leftover.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-measured-baseline/epic-measured-baseline.md, section Requirements
- harness — _bmad-output/test-vision.sh, sections T2.4, T3.2, T5.3–T5.4, T6.0–T6.4, T8.3
- plan — _bmad-output/vision-test-plan-2026-12-22.md, sections baseline block and Decisions 1–7

## Notes

- Decision (2026-12-22): T3.2 has a runtime to exercise — Run 4's T3.1 passed (podman rootless on mars); IF podman vanishes by execution time, THEN record the SKIP rather than papering over it.
- Decision (2026-12-22): the frozen T9 joins the baseline per Run 4, where T9.1 and T9.2 were green (emacs present on mars).
- INV-1 light re-pass recorded: as rose on mars from the root copy at 58f15b3, 24 pass / 0 fail / 8 skip (light); the heavy run's baseline record should carry this light re-pass alongside its own VISION_HEAVY=1 output
- Context-path re-point: the harness moved to the repo root in story 1.1 (58f15b3) — read test-vision.sh at the repo root, not _bmad-output/test-vision.sh
