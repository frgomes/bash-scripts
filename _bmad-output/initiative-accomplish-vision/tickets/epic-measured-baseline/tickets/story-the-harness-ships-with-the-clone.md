---
id: 1
type: story
title: "The harness ships with the clone"
parent: epic-measured-baseline
covers: [REQ-01, REQ-02, REQ-03]
okrs: [OKR-1]
invariants: [INV-1]
context: [_bmad-output/test-vision.sh, _bmad-output/vision-test-plan-2026-12-22.md]
after: []
refined: true
hitl: false
risk: low
---

# The harness ships with the clone

## Description

A stranger clones the repo and runs the acceptance suite from the clone: `test-vision.sh` lives at the repo root, self-locates, and the light pass is green on the cold user. This freezes the regression gate (INV-1) that every later epic re-passes before closing.

## Requirements

- **REQ-01 — Root harness:** WHEN a stranger clones the repo, the root copy of `test-vision.sh` shall self-locate the repo without an argument.
- **REQ-02 — Light gate:** WHEN the light suite runs from a fresh clone on the cold user, it shall report zero FAILs.
- **REQ-03 — Docs follow the move:** WHEN the harness moves to the repo root, its header shall cite the root path and README's aims, not the deleted `vision.md`.
- **REQ-01 failure path:** IF the root copy cannot locate the repo from a fresh clone, THEN the builder shall correct the harness before the story closes.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate (the root copy is the gate every epic re-passes)
- Must not change: the checks themselves — T0–T9, the T0.1 gate, and `VISION_HEAVY` semantics; the move relocates the harness, it does not edit it.
- Must not change: the exec bit — `100755` is the mode 176f00b committed; verify it survives `git mv`.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-01] | fresh clone on rose@mars; run `./test-vision.sh` with no argument | T0 checks run against the clone; no usage error | CLI |
| [REQ-02] | light suite from the fresh clone | summary line shows 0 fail; exit code 0 | CLI |
| [REQ-03] | read the moved script's header comment | usage line names the repo-root path and README, not `vision.md` | file read |
| [REQ-01 failure] | run a copy outside the repo | usage error, exit 2 (unchanged behavior) | negative CLI |

Verify: clone the repo into a fresh directory on rose@mars; run `./test-vision.sh` from the clone; observe exit code 0 and a summary with zero FAILs.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-measured-baseline/epic-measured-baseline.md, section Requirements
- harness — _bmad-output/test-vision.sh, sections self-location (lines 17–24), T0 gate, and header (line 2 cites the deleted vision.md)
- plan — _bmad-output/vision-test-plan-2026-12-22.md, sections Run records and Decisions

## Notes

- Decision (2026-12-22): `git mv` preserves history; `100755` is the mode commit 176f00b recorded — verify it survives the move.
- Decision (2026-12-22): aim 9 keeps T9's current shape (default freeze); the install-vs-own call reopens T9's shape, not this story.