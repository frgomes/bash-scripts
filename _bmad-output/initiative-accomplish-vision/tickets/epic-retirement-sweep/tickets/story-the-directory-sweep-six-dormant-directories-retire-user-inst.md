---
id: 2
type: story
title: "The directory sweep: six dormant directories retire; user-install/ prunes to four; bashrc-up lands at the repo root"
parent: epic-retirement-sweep
covers: [REQ-03, REQ-04, REQ-05]
okrs: []
invariants: [INV-1, INV-2, INV-3]
context: [unsafe/bashrc-up, README.md, user-install/install-nifi.sh, user-install/install-solr.sh, user-install/install-mongodb.sh, user-install/install-zeppelin.sh, test-vision.sh]
after: []
refined: true
hitl: false
risk: low
---

# The directory sweep: six dormant directories retire; user-install/ prunes to four; bashrc-up lands at the repo root

## Description

The six dormant directories — `bashrc-extras/`, `bashrc-KDE/`, `bashrc-tricks/`, `sysadmin-install/`, `scratchpad/`, and `unsafe/` — retire entirely with no asset rescued; `user-install/` prunes to four files: nifi as-is, and solr, mongodb, and zeppelin carrying the kubernetes-applications category fate as a label, their scripts staying in place until the category's work (option i). `bashrc-up` moves to the repo root and the README quick-curl re-points to it — the "For the impatient" one-liner keeps working from the new path.

## Requirements

- **REQ-03 — six directories gone:** WHEN the sweep lands, `bashrc-extras/`, `bashrc-KDE/`, `bashrc-tricks/`, `sysadmin-install/`, `scratchpad/`, and `unsafe/` shall not exist.
- **REQ-03 — no asset rescued:** WHEN the six retire, `ddns-update`, the three scratchpad scripts, the four `.khotkeys`, and `kde_config_restore.sh` shall die with them.
- **REQ-04 — four files remain:** WHEN the sweep lands, `user-install/` shall hold exactly `install-nifi.sh`, `install-solr.sh`, `install-mongodb.sh`, and `install-zeppelin.sh`.
- **REQ-04 — the category fate is a label:** WHEN solr, mongodb, and zeppelin are labeled, their scripts shall stay in `user-install/` until the category's work (option i).
- **REQ-05 — bashrc-up at the root:** WHEN the sweep lands, `bashrc-up` shall exist at the repo root with `unsafe/bashrc-up`'s content — a move, not a rewrite.
- **REQ-05 — the quick-curl re-points:** WHEN bashrc-up moves, the README's "For the impatient" quick-curl shall fetch from the root path — the one-liner keeps working.
- **REQ-05 — the paste block stays in sync:** WHEN the quick-curl re-points, the README's inlined paste block shall match `bashrc-up` — the ritual's second home stays true.
- **INV-1 harness gate:** WHEN the sweep lands, `test-vision.sh` shall re-pass light from its repo-root copy with no new FAIL.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- Must not change: `bin/` and `sbin/` — no file enters or leaves; T7.1's count is untouched by this story.
- Must not change: the four stayers' bodies — nifi stands as-is; the three category-bound scripts change only by gaining the fate label.
- Must not change: `test-vision.sh` — its repo-path argument and root-copy direction are why bashrc-up lands at the root; unedited.
- Must not change: README's aims prose — the quick-curl re-point and paste-block sync are this story's; the aims truth and the rescue are 4.4's.
- Out of this story: the `bin/` sweep (4.1), the helper extraction (4.3), the README aims text and rescue-or-let-go (4.4).
- Hitl: none — the builder runs the moves, the prunes, and the harness re-pass.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-03] | `ls -d bashrc-extras bashrc-KDE bashrc-tricks sysadmin-install scratchpad unsafe` | all six report No such file or directory | CLI |
| [REQ-04] | `ls user-install/` | exactly four files: install-nifi.sh, install-solr.sh, install-mongodb.sh, install-zeppelin.sh | CLI |
| [REQ-04] | inspect the three category-bound scripts | each carries the kubernetes-applications fate label; its body is otherwise unchanged (`git diff`) | file inspection + git |
| [REQ-05] | `ls bashrc-up`; compare with `unsafe/bashrc-up` at HEAD | the root file exists and its content is identical — a move, not a rewrite | CLI + git |
| [REQ-05] | README's quick-curl and inlined paste block | the curl fetches from the root path; the paste block matches `bashrc-up` | file inspection |
| [INV-1] | `./test-vision.sh` | light re-pass; T7.1's count unchanged (no `bin/`/`sbin/` file moves); no new FAIL | CLI |

Verify: six directories gone; `user-install/` holds exactly the four stayers with the three labeled; root `bashrc-up` is `unsafe/bashrc-up` moved intact; the README one-liner and paste block point at it; the harness re-passes light.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-retirement-sweep/epic-retirement-sweep.md, sections Requirements (REQ-03, REQ-04, REQ-05), Done when, Story Coverage Matrix (S2), and Notes (the directories retirements, the shelf option i, and option A)
- aims — README.md, the "For the impatient" quick-curl (line 89) and the inlined paste block — the ritual's two homes
- precedent — _bmad-output/initiative-accomplish-vision/tickets/epic-sanctioned-expedients/epic-sanctioned-expedients.md, Notes (2026-12-24: superset, pulsar, and kafka move to the kubernetes-applications category, addressed later — the fate-label precedent option i follows)
- evaluation — the five official pages' Kubernetes-procedure evaluation (John, 2026-12-25, recorded in the epic's Notes): solr, mongodb, zeppelin category-bound; nifi the sole pure stayer; glassfish drops

## Notes

- Decision (2026-12-25, maintainer — confirmed at inception): the fate label's form is a build detail for the plan (a header comment in each of the three scripts fits the repo's vocabulary); the criteria fix only that the label exists and the bodies stay unchanged.
