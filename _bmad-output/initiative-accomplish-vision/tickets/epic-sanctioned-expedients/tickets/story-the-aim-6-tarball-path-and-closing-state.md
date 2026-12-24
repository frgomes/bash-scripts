---
id: 3
type: story
title: "The aim-6 tarball path and closing state: dbeaver on the official tarball; every tool installs by its expedient"
parent: epic-sanctioned-expedients
covers: [REQ-05, REQ-09]
okrs: [OKR-2]
invariants: [INV-1, INV-2, INV-3]
context: [bin/install_dbeaver, bin/bash_install_tar, test-vision.sh, _bmad-output/venv-pattern-inventory-2026-12-22.md]
after: [1, 2]
refined: true
hitl: true
risk: medium
---

# The aim-6 tarball path and closing state: dbeaver on the official tarball; every tool installs by its expedient

## Description

dbeaver rebuilds on the aim-6 convention — the official tarball under `TOOLS_HOME`, a `~/bin` symlink, a `.desktop` file, no root, no package manager — on the cell-4 run's already-KEEP shape. Its `bash_install_tar` call dies; pulsar keeps the helper as its last caller, and pulsar belongs to the kubernetes-applications category (addressed later) — tar dies there. The closing state is proven: every `install_*` tool this epic's fate table executes installs by its decided expedient, the kubernetes-applications category (superset, pulsar, kafka) excepted. The maintainer runs the harness's cold-user re-pass (INV-1, hitl).

## Requirements

- **REQ-05 — dbeaver aim-6:** WHEN dbeaver installs, the official tarball shall unpack under `TOOLS_HOME` with a `~/bin` symlink and a `.desktop` file — no root, no package manager.
- **REQ-05 — the tar call dies:** WHEN the aim-6 rewrite lands, `install_dbeaver` shall no longer call `bash_install_tar` — pulsar keeps it as its last caller; tar dies with the kubernetes category.
- **REQ-09 — Closing state:** WHEN the epic closes, every `install_*` tool this epic's fate table executes shall install by its decided expedient.
- **REQ-09 — No venv code:** WHEN the epic closes, no rewritten script shall carry venv, apt, or arch-mapping code.
- **INV-1 harness gate (OKR-2):** WHEN the epic closes, the harness shall re-pass light and heavy on the cold user — the maintainer runs the re-pass (hitl).

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- Must not change: `bin/install+` — the frozen verb; the boot chain — the committed five; `test-vision.sh` — T7.1's floor (≥150) absorbs the count changes; the exemplar — read-only.
- Tar and zip: pulsar — the kubernetes-applications category, addressed later — is `bash_install_tar`'s last caller; tar dies there. `bash_install_zip` dies in epic-retirement-sweep (terraform_libvirt).
- Out of this story: the kubernetes applications (superset, pulsar, kafka — untouched; the category's later work); `install_data_tools` and `bash_install_jar` (died in story 1); the calc pair (`calc_free42`, `calc_wp34s`) — the epic's Open question, held out of the slice.
- Hitl: the maintainer runs the harness's cold-user re-pass as rose (INV-1); the builder owns the dbeaver rewrite and the closing proof.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-05] | `install_dbeaver` | the tarball unpacks under `TOOLS_HOME`; `~/bin/dbeaver` symlinks to it; a `.desktop` file exists; no sudo/apt in the script | CLI |
| [REQ-05] | grep `bash_install_tar` in `bin/` | only pulsar calls it (dbeaver's call is gone); pulsar is the k8s category's — tar dies there | file inspection |
| [REQ-09] | inspect every rewritten script | no venv, apt, or arch-mapping code remains; each installs by its expedient (shim / uv tool / tarball) | file inspection |
| [REQ-09] | `find bin sbin -maxdepth 1 -type f \| wc -l` (T7.1) | 166 — unchanged from story 1 (dbeaver rewrites in place), floor ≥150 PASS | CLI |
| [INV-1] | the maintainer's cold-user re-pass: `./test-vision.sh`; `VISION_HEAVY=1 ./test-vision.sh` | light and heavy re-pass; the sole FAIL is T0.2's by-design one; counts match the recorded re-pass | CLI (hitl) |

Verify: run `install_dbeaver`; confirm the `~/bin` symlink, the `.desktop` file, and the TOOLS_HOME unpack; confirm only pulsar calls `bash_install_tar`; inspect the rewritten scripts for venv/apt/arch code; the maintainer re-passes the harness cold.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-sanctioned-expedients/epic-sanctioned-expedients.md, sections Requirements (REQ-05, REQ-09), Done when (the aim-6 tarball; the closing state), and Notes (the fate map + cell-4 adoption + the re-slice)
- fate map — _bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/.memlog.md entry 53 — tar rides the kubernetes-applications category (pulsar); zip rides epic-retirement-sweep
- cell-4 run — _bmad-output/initiative-accomplish-vision/brainstorm-tarball-convention/ideas.md — dbeaver's already-KEEP shape; the calc pair held out
- exemplars — bin/install_firefox, bin/install_thunderbird — the `~/bin` symlink pattern (harness T6.2/T6.4)
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md — Bucket 2 (dbeaver KEEP — aim-6 rewrite) and ledger 6 (the kubernetes-applications category)

## Notes

- Decision (2026-12-24, maintainer): the split — this story closes the epic; hitl on it (the cold-user re-pass); stories 1–2 unattended.
- Decision (2026-12-24): the cell-4 tarball-convention run is adopted for dbeaver's aim-6 shape; the calc pair is held out (the epic's Open question).
- Decision (2026-12-24, maintainer): rq drops and superset/pulsar/kafka move to the kubernetes-applications category — `install_data_tools` and `bash_install_jar` died in story 1, so this story is dbeaver and the closing state alone; tar's last caller is the category's pulsar.
- Open question (inherited from the epic): the calc pair — `calc_free42`/`calc_wp34s`, tar-to-tools candidates, same shape as dbeaver; owner: maintainer; this epic's dbeaver rewrite settles the tarball convention they wait on.