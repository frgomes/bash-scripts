---
id: 3
type: story
title: "Self-contained installers: bash_install_* goes extinct, the kubernetes category retires, the trio's venv-era wiring dies"
parent: epic-retirement-sweep
covers: [REQ-06]
okrs: []
invariants: [INV-1, INV-2, INV-3]
context: [bin/bash_install_tar, bin/install_pulsar, bin/install_kafka, bin/install_superset, bin/install_dbeaver, user-install/install-solr.sh, user-install/install-mongodb.sh, user-install/install-zeppelin.sh, test-vision.sh]
after: [1]
refined: true
hitl: false
risk: medium
---

# Self-contained installers: bash_install_* goes extinct, the kubernetes category retires, the trio's venv-era wiring dies

## Description

The `bash_install_*` helper family goes extinct: `bash_install_tar` is deleted (`bash_install_zip` died with terraform_libvirt in 4.1), and its sole caller `install_pulsar` implements the required logic in place — version detection, archive download, a one-line `tar` extraction, and symlink creation — as a self-contained script. The postactivate era dies with it: no `install_*` writes an init script under `postactivate.d/` (pulsar's heredoc, kafka's activator function, superset's commented-out block), and no `install_*` references `${VIRTUAL_ENV}` (pulsar's symlink target moves to `~/.local/bin`, the boot-chain PATH per the dbeaver precedent). The kubernetes-applications category is dropped entirely: solr, mongodb, and zeppelin become plain stayers — their 4.2 fate labels die with the category that named them — and no script waits on category work. The dispatcher tails stay duplicated per script: duplication is the modernization's aim, and the 35 swept scripts are otherwise untouched.

## Requirements

- **REQ-06 — the helpers go extinct:** WHEN the sweep lands, `bin/` shall hold zero `bash_install_*` scripts — `bash_install_tar` deleted.
- **REQ-06 — pulsar is self-contained:** WHEN pulsar installs, `install_pulsar` shall implement the required logic in place — version detection, archive download, one-line `tar` extraction, symlink creation — and call no helper.
- **REQ-06 — the postactivate wiring dies:** WHEN the trio is swept, no `install_*` shall write an init script under `postactivate.d/` — pulsar's heredoc, kafka's activator function, and superset's commented-out block die.
- **REQ-06 — the venv wiring dies:** WHEN the trio is swept, no `install_*` shall reference `${VIRTUAL_ENV}` — pulsar's symlink lands in `~/.local/bin`, on the boot chain's PATH.
- **REQ-06 — the category retires:** WHEN the kubernetes-applications category retires, `install-solr.sh`, `install-mongodb.sh`, and `install-zeppelin.sh` shall be plain stayers — their fate labels die with the category — and no script shall wait on category work.
- **INV-1 harness gate:** WHEN the sweep lands, `test-vision.sh` shall re-pass light from its repo-root copy with no new FAIL.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- Must not change: the dispatcher tails — the `__install_X` self-enumerating function and the source/execute branch stay duplicated per script (the maintainer's duplication-is-the-goal call, 2026-12-25); the 35 swept scripts are otherwise untouched.
- Must not change: `install_appman`, `install_borgmatic`, `install_hf` (never tailed), `install_nifi` (the sole pure stayer), `test-vision.sh`, `bin/install+`.
- Must not change: kafka's and superset's `apt+`/`pip` bodies — pre-existing rider drift, outside this story's instruction; recorded, not fixed here.
- Out of this story: the `bin/` sweep (4.1 — built), the directory sweep (4.2 — built; its fate labels are superseded here), README truth (4.4).
- Hitl: none — the builder runs the deletions, the inlining, the greps, and the harness re-pass.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-06] | `ls bin/bash_install_*` and grep `bash_install` across `bin/` | zero helpers; zero code references (the sole `bash_install_*` hit is install_pulsar's explanatory comment) | CLI |
| [REQ-06] | inspect `install_pulsar` | version detection, download, one-line `tar`, and symlink in place; no helper call; `bash -n` clean | file inspection + CLI |
| [REQ-06] | run `install_pulsar` from a foreign cwd | pulsar installs; `~/.local/bin/pulsar` resolves; no postactivate file written | CLI |
| [REQ-06] | grep `postactivate` and `VIRTUAL_ENV` across `bin/install_*` | zero hits beyond install_pulsar's explanatory comment — pulsar's heredoc, kafka's activator, superset's block, all venv references gone | CLI |
| [REQ-06] | `grep -l "kubernetes-applications" user-install/` | zero hits — the three labels die; the scripts' bodies are otherwise unchanged (`git diff`) | CLI + git |
| [INV-1] | `./test-vision.sh` | light re-pass; T7.1 reads 156 (tar leaves, no helper replaces it) and passes ≥150; no new FAIL | CLI |

Verify: no `bash_install_*` survives and nothing calls one; pulsar installs self-contained with its symlink on PATH and no postactivate artifact; the trio carries no postactivate or `${VIRTUAL_ENV}` wiring; the category's three labels die with the category; the harness re-passes light.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-retirement-sweep/epic-retirement-sweep.md, sections Requirements (REQ-06), Done when, Story Coverage Matrix (S3), and Notes (the boilerplate decision — option a — and the 2026-12-25 renegotiation that supersedes it)
- precedent — bin/install_dbeaver — the self-contained tarball lane: version pin-or-float, download, unpack, `~/.local/bin` symlink (E3 story 3.3)
- precedent — bin/install_kafka — the in-repo inline shape for an Apache-mirror tarball: archive check, curl, `tar -C`, symlink (the logic pulsar inlines)
- harness — test-vision.sh — T7.1 counts the extinct helper's departure (157 → 156, floor ≥150); the PATH-based process invocation is the shape's constraint
- fate map — _bmad-output/venv-pattern-inventory-2026-12-22.md — the helper family's fate (each dies with its last caller; tar's last caller was pulsar)

## Notes

- Decision (2026-12-25, maintainer — renegotiation at the plan checkpoint, superseding option a): the `bash_install_*` helpers are removed completely — no dispatcher helper is born — and every `install_*` that called one implements the required logic in place as a self-contained script. The remaining logic (version detection per architecture, archive download, symlink creation) is duplicated per script: "only one file does it all," which simplifies certain use cases. The dispatcher tails stay per-script; duplication is the aim.
- Decision (2026-12-25, maintainer — renegotiation at the plan checkpoint): the entire kubernetes-applications category is dropped. The trio's deferral ends — their postactivate.d init scripts and `${VIRTUAL_ENV}` wiring die now (the venv era is abandoned; postactivate scripts retired); solr, mongodb, and zeppelin become plain stayers and their 4.2 fate labels die with the category.
- Decision (2026-12-25, maintainer — confirmed at inception): the helper's name was a build detail for the plan — it is now moot; no helper exists.
