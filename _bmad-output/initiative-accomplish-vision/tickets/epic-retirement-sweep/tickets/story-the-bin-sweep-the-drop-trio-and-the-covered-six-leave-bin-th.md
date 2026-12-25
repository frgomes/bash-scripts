---
id: 1
type: story
title: "The bin/ sweep: the drop trio and the covered six leave bin/; the registry keeps serving"
parent: epic-retirement-sweep
covers: [REQ-01, REQ-02]
okrs: [OKR-2]
invariants: [INV-1, INV-2, INV-3]
context: [bin/install_wabt, bin/install_terraform_libvirt, bin/bash_install_zip, bin/install_ansible, bin/install_claude, bin/install_copilot, bin/install_headscale, bin/install_minikube, bin/install_uv, bin/install+, test-vision.sh, _bmad-output/venv-pattern-inventory-2026-12-22.md]
after: []
refined: true
hitl: false
risk: low
---

# The bin/ sweep: the drop trio and the covered six leave bin/; the registry keeps serving

## Description

The drop trio (`install_wabt`, `install_terraform_libvirt` — with `bash_install_zip` dying with its last caller — and `venv_tool`, already gone) and the covered six (`install_ansible`, `install_claude`, `install_copilot`, `install_headscale`, `install_minikube`, `install_uv`) leave `bin/`: grep-verified zero dangling references, and `install+ <tool>` still reaches each registry tool — the repo stops vouching, the registry keeps serving. headscale's sudo-and-apt INV-3 outlier and ansible's dead-venv pip wiring die with them. Nine files are deleted; nothing is edited.

## Requirements

- **REQ-01 — wabt and terraform_libvirt leave:** WHEN the sweep lands, `bin/install_wabt` and `bin/install_terraform_libvirt` shall not exist.
- **REQ-01 — zip dies with its last caller:** WHEN terraform_libvirt leaves, `bin/bash_install_zip` shall not exist — its last caller is gone (fate map, memlog 53).
- **REQ-01 — zero dangling references:** WHEN the nine files leave, a grep of the shipped tree shall find zero references to any of them or to `venv_tool`.
- **REQ-02 — the covered six leave:** WHEN the sweep lands, `bin/install_ansible`, `install_claude`, `install_copilot`, `install_headscale`, `install_minikube`, and `install_uv` shall not exist.
- **REQ-02 — the registry keeps serving (OKR-2):** WHEN each of the five leaves, `install+ <tool>` shall still reach it — a `mise ls-remote` hit on mars.
- **REQ-02 — the INV-3 outlier dies:** WHEN headscale and ansible leave, their sudo-and-apt wiring and dead-venv pip wiring shall die with them.
- **INV-1 harness gate (OKR-2):** WHEN the sweep lands, `test-vision.sh` shall re-pass light from its repo-root copy with no new FAIL.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- Must not change: `bin/install+` — the verb is exercised (registry reachability), never edited.
- Must not change: `test-vision.sh` — the harness re-passes; T7.1's floor absorbs the count change (166 → 157, ≥150).
- Must not change: `bin/bash_install_tar` — it rides the kubernetes-applications category (its caller `install_pulsar` stays); untouched here.
- Must not change: the k8s trio (`install_kafka`, `install_pulsar`, `install_superset`) — they ride the category; story 4.3 proves their tails byte-identical.
- Out of this story: the directory sweep (4.2), the helper extraction (4.3), README truth (4.4).
- Hitl: none — the builder runs the deletions, the greps, the registry check, and the harness re-pass.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-01] | `ls bin/install_wabt bin/install_terraform_libvirt bin/bash_install_zip` | all three report No such file or directory | CLI |
| [REQ-01] | grep the nine basenames and `venv_tool` across `bashrc`, `bin/`, `sbin/`, `test-vision.sh`, README.md | zero hits | CLI |
| [REQ-02] | `mise ls-remote` for ansible, claude, copilot, headscale, minikube | each is a registry hit (verified on mars at refinement, 2026-12-25) | CLI |
| [REQ-02] | `bin/install+ headscale` (any of the five) from any directory | the verb reaches the registry cell — no `bin/` script needed | CLI |
| [INV-1] | `./test-vision.sh` | light re-pass; T7.1 reads 157 and passes ≥150; no new FAIL | CLI |

Verify: nine files gone from `bin/`; the shipped tree greps clean of all nine names and `venv_tool`; `install+ <tool>` still reaches the five via the registry; the harness re-passes light with T7.1 = 157.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-retirement-sweep/epic-retirement-sweep.md, sections Requirements (REQ-01, REQ-02), Done when, Story Coverage Matrix (S1), and Notes (the covered-six retirements, the drop-list confirmation, and the fate map)
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md, sections Related family members and Decision ledger 5 (the drops; `venv_tool`'s retirement)
- fate map — _bmad-output/initiative-accomplish-vision/tickets/epic-sanctioned-expedients/epic-sanctioned-expedients.md, Notes (memlog 53: `bash_install_zip` dies with `install_terraform_libvirt`)
- verb — bin/install+ — the five-cell map; the registry cell reaches each retired tool
- machine receipts — `mise ls-remote` hits verified on mars (2026-12-25): ansible, claude, copilot, headscale, minikube

## Notes

- Decision (2026-12-25, maintainer — confirmed at inception): the dangling-reference grep covers the shipped tree — `bashrc`, `bin/`, `sbin/`, `test-vision.sh`, README.md; the `_bmad-output/` records (memlogs, ledgers, epic Notes) are history, not dangling references.
