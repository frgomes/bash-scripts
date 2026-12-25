---
id: 4
type: story
title: "README truth: the nine aims match shipped behavior; the audience line is rescued; the cold re-pass closes the epic"
parent: epic-retirement-sweep
covers: [REQ-07]
okrs: [OKR-2]
invariants: [INV-1, INV-2, INV-3]
context: [README.md, test-vision.sh]
after: [1, 2, 3]
refined: true
hitl: true
risk: low
---

# README truth: the nine aims match shipped behavior; the audience line is rescued; the cold re-pass closes the epic

## Description

README's nine aims and quick-start match shipped behavior after the sweep — no aim names a retired tool and no aims text contradicts what the repo ships. The deleted `vision.md`'s audience line is rescued into the README; its origin story ("A bit of history") and "How it works" let go. Story 4.2's quick-curl re-point and paste-block sync are this story's inputs, and the maintainer runs the cold-user harness re-pass that closes the epic (INV-1, hitl).

## Requirements

- **REQ-07 — the aims match (OKR-2):** WHEN the sweep closes, no aim's text shall name a retired tool or contradict what the repo ships.
- **REQ-07 — the audience line is rescued:** WHEN the README is final, it shall carry `vision.md`'s audience line verbatim, near the top.
- **REQ-07 — the origin story lets go:** WHEN the README is final, no "A bit of history" section shall survive from the deleted `vision.md`.
- **REQ-07 — "How it works" lets go:** WHEN the README is final, no "How it works" section shall survive from the deleted `vision.md`.
- **REQ-07 — the quick-start is in sync:** WHEN the README is final, its quick-curl and inlined paste block shall match story 4.2's re-pointed `bashrc-up`.
- **INV-1 harness gate (OKR-2, hitl):** WHEN the epic closes, the maintainer shall run the cold-user `test-vision.sh` re-pass — zero FAILs.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- `INV-2` is this story's watchtower: the aims-vs-behavior check runs against the post-sweep repo, after 4.1–4.3 landed.
- Must not change: every file but `README.md` — the aims text and the rescue are prose-only; the code settled in 4.1–4.3.
- Must not change: the nine aims' count and numbering — the aims stay nine; only contradictions and the rescue change.
- Must not change: `test-vision.sh` — the cold-user re-pass runs it from its repo-root copy; unedited.
- Out of this story: everything 4.1–4.3 own — the deletions, the directories, the extraction.
- Hitl: the maintainer runs the cold-user harness re-pass that closes the epic — the E3 story-3 precedent.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-07] | read the nine aims against the post-sweep repo | no aim names wabt, terraform_libvirt, venv_tool, the covered six, or a dormant directory; no contradiction remains | file inspection |
| [REQ-07] | README's top | the audience line — "Linux users in general, BSD users aspirational, particularly aiming to software developers" — appears near the top | file inspection |
| [REQ-07] | grep README for "A bit of history" and "How it works" | zero hits | CLI |
| [REQ-07] | README's quick-curl and paste block vs root `bashrc-up` | in sync with 4.2's re-point — the one-liner fetches from the root path | file inspection |
| [INV-1] | the maintainer runs `./test-vision.sh` cold-user | zero FAILs — the epic closes (INV-1) | CLI (hitl) |

Verify: README tells the truth about the swept repo — the aims match shipped behavior, the audience line is rescued, the dead `vision.md` sections are gone, and the quick-start is in sync with root `bashrc-up`; the maintainer's cold-user harness re-pass reports zero FAILs and the epic closes.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-retirement-sweep/epic-retirement-sweep.md, sections Requirements (REQ-07), Done when, OKRs (OKR-2's how-measured), and Notes (the rescue-or-let-go decision)
- aims — README.md, the nine aims and the "For the impatient" quick-curl — the canonical home this story aligns
- deleted source — documentation/vision.md at commit `02e6fee` (43 lines) — the audience line, "A bit of history", and "How it works": the rescue-or-let-go subject
- harness — test-vision.sh — the cold-user re-pass that closes the epic (INV-1)

## Notes

- Decision (2026-12-25, maintainer — confirmed at inception): the audience line's exact placement is a build detail for the plan (near the top, after the title or intro); the criteria fix presence and near-top placement.
- Decision (2026-12-25, maintainer): the cold-user re-pass is the maintainer's hitl step — the only human step in the epic (E3's story-3 precedent).
