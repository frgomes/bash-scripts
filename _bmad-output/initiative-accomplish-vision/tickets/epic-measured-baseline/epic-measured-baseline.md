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
companions: []
after: []
refined: false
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
| OKR-1 (brief SC-1) | Cold heavy run fully green from the versioned harness | Run 4 light: 23 pass / 0 fail / 8 skip; heavy never run | `VISION_HEAVY=1` zero FAILs on the cold user | — | — | `test-vision.sh` exit code = FAIL count; full output pasted into the baseline | at refinement |

## Invariants

- **INV-1 — Harness gate:** No epic shall close while `test-vision.sh`, run from its repo-root copy on the cold user, reports any FAIL.
- **INV-2 — Aim drift:** IF shipped behavior contradicts README's nine aims, THEN the harness or the aims text shall change before the owning epic closes.
- **INV-3 — No root, no distro:** Migrated and rewritten installers shall not invoke sudo or the distro package manager.

## Done when

- `test-vision.sh` lives at the repo root, self-locates the repo, and passes the light suite from a fresh clone on the cold user.
- `VISION_HEAVY=1` reports zero FAILs (T3.2 container smoke test, T5.3 `install_kubectl` as-is, T6 Firefox/Thunderbird).
- Both manual checks (T2.4 direnv-allow, T8.3 cross-terminal history) are recorded, the tester's distro is recorded, and the 191-vs-190 untracked leftover is named.
- The baseline block in `_bmad-output/vision-test-plan-2026-12-22.md` is closed.

## Boundaries

- Non-goal: re-pointing T5.3 at the mise-installed kubectl — owned by epic-mise-migration's pilot story.
- Non-goal: the aim 9 scope decision (open question, maintainer) — T9 keeps its current shape unless the call lands first.
- Touch point: `_bmad-output/test-vision.sh` — moves to the repo root; owner: this epic.

## References

- parent — _bmad-output/initiative-accomplish-vision/initiative-accomplish-vision.md, sections Capabilities (CAP-1) and Invariants
- brief — _bmad-output/brief-vision/brief-vision.md, section Scope (WS-A)
- plan — _bmad-output/vision-test-plan-2026-12-22.md, sections Decisions and the baseline block

## Notes

- Decision (2026-12-22): the heavy run measures `install_kubectl` as-is; the pilot's re-point follows in epic-mise-migration (brief WS-A).
- Open question: aim 9 scope — install Emacs, or own only the opinionated `.emacs.d`? (test-plan decision 1). Owner: maintainer. Default: freeze T9 as-is.