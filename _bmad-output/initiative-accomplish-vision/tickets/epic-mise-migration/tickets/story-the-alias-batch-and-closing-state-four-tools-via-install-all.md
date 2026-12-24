---
id: 3
type: story
title: "The alias batch and closing state: four tools via install+; all 20 resolve; cold boot delivers"
parent: epic-mise-migration
covers: [REQ-08, REQ-09, REQ-10]
okrs: [OKR-2]
invariants: [INV-1, INV-2, INV-3]
context: [bin/install_azure_cli, bin/install_databricks_cli, bin/install_haskell, bin/install_android_sdk_tools.sh, direnv+mise.sh, test-vision.sh, _bmad-output/venv-pattern-inventory-2026-12-22.md]
after: [2]
refined: true
hitl: true
risk: medium
---

# The alias batch and closing state: four tools via install+; all 20 resolve; cold boot delivers

## Description

The registry IS the mapping: azure-cli, databricks-cli, ghc, and android-sdk install through `install+` under registry discovery — no maintained alias table — and their four venv-era scripts retire. With them, all 20 registry-backed tools (kubectl, the 14 plain batch, the four aliases, gron) resolve via mise shims, and the closing state is proven: a stranger's cold boot delivers the mechanism — the boot chain's five at login plus the user's per-directory manifests served on cd. The maintainer types each install where the tool belongs (hitl); the builder retires the four scripts and re-passes the harness light and heavy.

## Requirements

- **REQ-08 — Alias batch (OKR-2):** WHEN the alias batch lands, `install+ azure-cli`, `install+ databricks-cli`, `install+ ghc`, and `install+ android-sdk` shall each install through the verb's registry path — the registry's own names (`pypi:azure-cli`, `aqua:databricks/cli`, ghc's mapping, `vfox:jdx/vfox-android-sdk`).
- **REQ-08 — ghc's backend is the registry's:** WHEN ghc installs, the recorded backend shall be whatever the registry maps `ghc` to — not our pick (assumption dissolved ①; first-backend-wins applies).
- **REQ-08 — Scripts retire:** WHEN the batch lands, `install_azure_cli`, `install_databricks_cli`, `install_haskell`, and `install_android_sdk_tools.sh` shall be gone from `bin/`.
- **REQ-09 — Closing state:** WHEN the epic closes, the 20 migrated tools shall resolve via mise shims with their `install_*` scripts gone (T7.1's count drops accordingly; the ≥150 floor holds).
- **REQ-10 — Cold boot (mechanism reading):** WHEN the epic closes, a stranger's cold boot shall deliver the mechanism — the boot chain's five runtimes at login plus per-directory manifests served on cd — not 20 global recordings; the boot chain (the committed-five loop, `direnv+mise.sh:51`) is the replaying second caller and `install+` the sole deciding interface.
- **INV-1 harness gate (OKR-2):** WHEN the batch lands, the harness shall re-pass light and heavy from the root copy.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- Must not change: `bin/install+` — S3 exercises the verb, never edits it (the pilot owns the verb; both batches use it). Its stale sibling comments (L191, L285 — the azure shape) stay, as L268's did.
- Must not change: the boot chain (`direnv+mise.sh`) — the committed five stand verbatim; REQ-10 is a proof of the mechanism, not an edit (fold-back Decision 2026-12-24).
- Must not change: `test-vision.sh` — T7.1's floor (≥150) absorbs the count drop; the harness is untouched.
- Out of this story: the cell-3 delegation shims (bfg, plantuml, scala_metals, jupyter, superset, ammonite, hf, borgmatic) and the cell-4 tarball rewrite (dbeaver) — epic-sanctioned-expedients; the drops (kafka, pulsar, wabt, terraform_libvirt) and the non-venv installers — epic-retirement-sweep; the first-era desktop scripts — epic-legacy-install-scripts.
- Hitl: the maintainer types each of the four installs where the tool belongs; the builder owns the retirement and the harness re-pass.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-08] | `install+ <tool>` for each of azure-cli, databricks-cli, ghc, android-sdk in the named directory | each records into that directory's `mise.toml`; each resolves via a mise shim | CLI |
| [REQ-08] | inspect ghc's recorded backend | the registry's `ghc` mapping — first backend wins (the inventory's pair leads with `conda:ghc`) | file inspection |
| [REQ-08] | `ls bin/install_*` after the batch | the four names are gone; T7.1 passes with the count dropped (floor ≥150) | CLI |
| [REQ-09] | resolve all 20 (kubectl; the 14; the four; gron) via shims | every one resolves; no `install_*` script for any of the 20 remains in `bin/` | CLI |
| [REQ-10] | a stranger's cold boot: fresh login shell, then cd into a recorded directory | the boot chain delivers the five at login; the directory's manifests serve on cd; nothing beyond the mechanism is pre-installed | CLI |
| [INV-1] | `./test-vision.sh`; `VISION_HEAVY=1 ./test-vision.sh` from the root copy | light and heavy re-pass; the sole FAIL is T0.2's by-design one | CLI |

Verify: type the four `install+` commands in a directory; inspect that directory's `mise.toml`; confirm the four scripts are gone and all 20 resolve; prove the cold-boot path; re-run the harness light and heavy.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/epic-mise-migration.md, sections Requirements (REQ-08, REQ-09, REQ-10), Done when (the alias batch; the closing state), and Notes (the fold-back Decision — REQ-10's mechanism reading)
- verb — bin/install+ — registry discovery; the alias batch needs no verb change (the registry IS the mapping)
- pilot plan — _bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-install-verb-pilot-registry-discovery-ladder-hybrid-reco-plan.md — the verb's frozen matrix and the `registry:` selector precedent
- S2 plan — _bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-plain-batch-fourteen-bucket-1-scripts-and-gron-install-t-plan.md — the recording contract, the retirement-first ordering, and the T7.1 floor mechanics S3 inherits
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md — Bucket 1's alias table (the four registry names) and ledger 1 (the four alias renames confirmed)
- cell-3 verdict — .memlog.md entry 45 — the siblings' fates (ammonite rides `bash_install_app` → coursier shim → epic-sanctioned-expedients)
- boot chain — direnv+mise.sh, function `__mise_install_user_global_applications` — the committed five, the replaying second caller

## Notes

- Decision (2026-12-24, maintainer): S3 go — the alias batch refines and builds; the registry IS the mapping, no maintained alias table (epic Done-when; inventory ledger 1).
- Decision (2026-12-23, brainstorm): haskell→ghcup dissolved — whatever the registry says `ghc` maps to; the backend pick is not ours (epic Notes).
- Decision (2026-12-24, fold-back): REQ-10's mechanism reading — the boot chain extends its existing `mise use -g` pattern (the committed-five loop at `direnv+mise.sh:51`); `install+` stays the sole deciding interface. REQ-10 is proven, not edited.
- Decision (2026-12-24, maintainer): the `bash_install_*` helpers die with their callers — S3's azure_cli and databricks_cli are two of zip's three callers; the family's fate map rides the memlog (zip's last caller, terraform_libvirt, leaves in epic-retirement-sweep).
- hitl (design): the maintainer types each install where the tool belongs — the recording home is the user's word. S2's waiver covered S2's 15; S3's four stand on their own unless waived again.
