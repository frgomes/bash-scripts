---
id: 3
type: story
title: "The helper extraction: the dispatcher tail exists once"
parent: epic-retirement-sweep
covers: [REQ-06]
okrs: []
invariants: [INV-1, INV-2, INV-3]
context: [bin/install_firefox, bin/install_kafka, bin/install_pulsar, bin/install_superset, bin/install_appman, bin/install_hf, test-vision.sh, _bmad-output/venv-pattern-inventory-2026-12-22.md]
after: [1]
refined: true
hitl: false
risk: medium
---

# The helper extraction: the dispatcher tail exists once

## Description

The dispatcher tail — the `__install_X` self-enumerating function plus the source/execute branch — collapses into one sourced common helper in `bin/` (option a, the `bash_install_*` helper precedent): the 35 swept tailed `install_*` scripts source it and keep only their own functions. Seven of the 35 are E3's fresh rewrites — the coursier-shim, `uv tool`, and tarball lanes — which still carry the tail; the extraction lands on ground E3 finished. The k8s trio's tail-copies ride the kubernetes-applications category untouched; appman, borgmatic, and hf never carried a tail and stay as-is.

## Requirements

- **REQ-06 — the helper exists once:** WHEN the extraction lands, `bin/` shall hold one sourced common helper carrying the tail's boilerplate — the self-enumerating function and the source/execute branch.
- **REQ-06 — the 35 source it:** WHEN the extraction lands, each of the 35 swept tailed `install_*` scripts shall source the helper and keep only its own function.
- **REQ-06 — the k8s trio is byte-identical:** WHEN the extraction lands, `install_kafka`, `install_pulsar`, and `install_superset` shall be byte-identical to pre-extraction — they ride the category.
- **REQ-06 — the untailled three are untouched:** WHEN the extraction lands, `install_appman`, `install_borgmatic`, and `install_hf` shall be untouched — they never carried a tail.
- **REQ-06 — the process model holds:** WHEN a rewritten script runs, it shall work as a process via PATH — the helper resolves by the script's own path.
- **INV-1 harness gate:** WHEN the extraction lands, `test-vision.sh` shall re-pass light from its repo-root copy with no new FAIL.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- Must not change: `install_kafka`, `install_pulsar`, `install_superset` — tails byte-identical, proven by `git diff`; they ride the category.
- Must not change: `install_appman`, `install_borgmatic`, `install_hf` — they never carried a tail.
- Must not change: `bin/bash_install_tar` — its callers (the k8s trio) keep their tails; the helper relationship is untouched.
- Must not change: `test-vision.sh` — its PATH-based process invocation is the constraint that forced option (a); unedited. T7.1 counts the new helper file (157 → 158, floor ≥150).
- Must not change: `bin/install+` — exercised never edited.
- Out of this story: the `bin/` sweep (4.1 — its nine deletions shrink the 41-tailed set to the 35; hence `after = [1]`), the directory sweep (4.2), README truth (4.4).
- Hitl: none — the builder runs the extraction, the byte-identity diffs, and the harness re-pass.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-06] | `ls bin/` and grep the 35 scripts | exactly one common helper exists; each of the 35 sources it and keeps only its own `__install_X` function | CLI + grep |
| [REQ-06] | `git diff` on `install_kafka`, `install_pulsar`, `install_superset` | zero changes — tails byte-identical | git |
| [REQ-06] | `git diff` on `install_appman`, `install_borgmatic`, `install_hf` | zero changes | git |
| [REQ-06] | run two rewritten installers (e.g. `install_firefox` and one `install_lsp_*`) from a foreign cwd, by PATH and by direct invocation | both succeed as processes; the helper resolves by the script's own path | CLI |
| [INV-1] | `./test-vision.sh` | light re-pass; T7.1 reads 158 (157 after 4.1, +1 helper) and passes ≥150; no new FAIL | CLI |

Verify: one helper in `bin/`; all 35 swept tailed scripts source it and keep only their own functions; the k8s trio and the untailled three diff clean; rewritten installers still run as processes from any cwd; the harness re-passes light.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-retirement-sweep/epic-retirement-sweep.md, sections Requirements (REQ-06), Done when, Story Coverage Matrix (S3), and Notes (the boilerplate decision — option a, the harness process-model rationale, and the 35-set arithmetic)
- precedent — bin/bash_install_tar — the helper-in-`bin/` precedent (zip died in 4.1; tar rides the category)
- exemplar — bin/install_firefox — the aim-6 exemplar's tail shape; bin/install_lsp_markdown — the verify-tail family's shared shape
- harness — test-vision.sh — T7.1 counts the new helper file (157 → 158, floor ≥150); the PATH-based process invocation is the shape's constraint
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md — the tailed family (41 of 49 at refinement)

## Notes

- Decision (2026-12-25, maintainer — confirmed at inception): the helper's name is a build detail for the plan (the `bash_install_*` helpers are the naming precedent); the criteria fix one helper, sourced, in `bin/`.
