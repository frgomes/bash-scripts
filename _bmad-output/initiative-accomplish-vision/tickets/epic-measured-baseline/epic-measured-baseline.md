---
tracker_id: ""
type: epic
title: "Measured baseline — the full suite runs from a clone"
parent: "initiative-accomplish-vision"
covers: ["CAP-1"]
okrs: ["OKR-1"]
invariants: ["INV-1", "INV-2", "INV-3"]
sources:
  - _bmad-output/brief-vision/brief-vision.md
  - _bmad-output/vision-test-plan-2026-12-22.md
  - _bmad-output/test-vision.sh
companions:
  - _bmad-output/vision-test-plan-2026-12-22.md
after: []
refined: true
status: done
risk: low
---

# Measured baseline

## Description

A stranger clones the repo and the acceptance suite runs from the clone: `test-vision.sh` versioned at the repo root (self-locating), the heavy pass green on the cold user, and the baseline record closed. This epic freezes the gate — SC-1 — that every other epic re-passes before closing, and it measures `install_kubectl` as-is before the migration retires it.

## Outcome

The maintainer and any future agent can run one command from a fresh clone and know, in minutes, whether all nine aims still hold on a cold machine.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Stories |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-1 (brief SC-1) | Cold heavy run fully green from the versioned harness | Run 4 light: 23 pass / 0 fail / 8 skip; heavy never run | `VISION_HEAVY=1` zero FAILs on the cold user | — | — | `test-vision.sh` exit code = FAIL count; full output pasted into the baseline | **S1, S2** |

## Invariants

- **INV-1 — Harness gate:** No epic shall close while `test-vision.sh`, run from its repo-root copy on the cold user, reports any FAIL.
- **INV-2 — Aim drift:** IF shipped behavior contradicts README's nine aims, THEN the harness or the aims text shall change before the owning epic closes.
- **INV-3 — No root, no distro:** Migrated and rewritten installers shall not invoke sudo or the distro package manager.

## Requirements

- **REQ-01 — Root harness:** WHEN a stranger clones the repo, the root copy of `test-vision.sh` shall self-locate the repo without an argument.
- **REQ-02 — Light gate:** WHEN the light suite runs from a fresh clone on the cold user, it shall report zero FAILs.
- **REQ-03 — Docs follow the move:** WHEN the harness moves to the repo root, its header shall cite the root path and README's aims, not the deleted `vision.md`.
- **REQ-04 — Heavy green:** WHEN `VISION_HEAVY=1` runs on the cold user, the harness shall report zero FAILs across T3.2, T5.3, and T6.
- **REQ-05 — kubectl as-is:** WHEN T5.3 runs, it shall measure `install_kubectl` as-is, before any migration retires it.
- **REQ-06 — Manual checks recorded:** WHEN the suite finishes, a person shall record the manual checks T2.4 and T8.3 with their results.
- **REQ-07 — Environment recorded:** WHEN the baseline closes, the maintainer shall record the tester's distro and name the 191-vs-190 untracked leftover.
- **REQ-08 — Baseline closed (OKR-1):** WHEN the heavy run finishes, the test plan's baseline block shall carry the full output and the closed record.
- **REQ-09 — Fail path:** IF any heavy check reports FAIL, THEN the maintainer shall diagnose it before the baseline closes.

## Story Coverage Matrix

| Story | Chunky Vertical Slice | Requirements Covered | Binding Invariants | OKRs Moved |
| --- | --- | --- | --- | --- |
| **S1** — `story-the-harness-ships-with-the-clone` | The harness ships with the clone: root `git mv`, self-location proven, light gate green, header drift fixed | REQ-01, REQ-02, REQ-03 | INV-1 | OKR-1 |
| **S2** — `story-the-cold-heavy-run-goes-green-and-the-baseline-closes` | Cold heavy run green (T3.2/T5.3/T6), manual checks + distro + leftover recorded, baseline block closed | REQ-04, REQ-05, REQ-06, REQ-07, REQ-08, REQ-09 | INV-1 | OKR-1 |

## Done when

- `test-vision.sh` lives at the repo root, self-locates the repo, and passes the light suite from a fresh clone on the cold user.
- `VISION_HEAVY=1` reports zero FAILs (T3.2 container smoke test, T5.3 `install_kubectl` as-is, T6 Firefox/Thunderbird).
- Both manual checks (T2.4 direnv-allow, T8.3 cross-terminal history) are recorded, the tester's distro is recorded, and the 191-vs-190 untracked leftover is named.
- The baseline block in `_bmad-output/vision-test-plan-2026-12-22.md` is closed.

## Boundaries

- Non-goal: re-pointing T5.3 at the mise-installed kubectl — owned by epic-mise-migration's pilot story.
- Non-goal: the aim 9 scope decision (open question, maintainer) — T9 keeps its current shape unless the call lands first.
- Invariant disposition: INV-1 binds both stories (the harness gate); INV-2's application here is S1's header fix (REQ-03); INV-3 is vacuous in this epic — no installer is migrated or rewritten (owned by epic-mise-migration).
- Touch point: `_bmad-output/test-vision.sh` — moves to the repo root; owner: this epic.

## References

- parent — _bmad-output/initiative-accomplish-vision/initiative-accomplish-vision.md, sections Capabilities (CAP-1) and Invariants
- brief — _bmad-output/brief-vision/brief-vision.md, section Scope (WS-A)
- plan — _bmad-output/vision-test-plan-2026-12-22.md, sections Decisions and the baseline block

## Notes

- Decision (2026-12-22): the heavy run measures `install_kubectl` as-is; the pilot's re-point follows in epic-mise-migration (brief WS-A).
- Open question: aim 9 scope — install Emacs, or own only the opinionated `.emacs.d`? (test-plan decision 1). Owner: maintainer. Default: freeze T9 as-is. *(Closed 2026-12-26 — the maintainer's decision settles it as the initiative's Notes record: the package assumes the distro provides Emacs and does not require it; T9 stays frozen, and T9.2's skip message now states the decision.)*
- Decision (2026-12-22): no `prd-epic` — hobby stakes; the parent brief, test plan, and harness settle how this epic works (PRD judgment gate, slice.md).
- Decision (2026-12-22): aim-9 applied at its recorded default during refinement — T9 keeps its current shape; the install-vs-own call reopens T9's shape and SC-2's wording.
- Decision (2026-12-22): two-story split per the approved lanes — S1 harness-at-root (REQ-01..03), S2 cold heavy + baseline (REQ-04..09); S2 `after` S1, the root harness being the gate.