---
id: 2
type: story
title: "The plain batch: fourteen bucket-① scripts and gron install through install+; their installers retire"
parent: epic-mise-migration
covers: [REQ-06, REQ-07]
okrs: [OKR-2]
invariants: [INV-1, INV-2, INV-3]
context: [bin/install+, bin/install_data_tools, bin/install_node, test-vision.sh, _bmad-output/venv-pattern-inventory-2026-12-22.md]
after: [1]
refined: true
hitl: true
risk: medium
---

# The plain batch: fourteen bucket-① scripts and gron install through install+; their installers retire

## Description

The verb's registry path runs at scale: the 14 remaining bucket-① tools (inventory Bucket 1 exact matches minus the pilot's kubectl) and gron install through `install+`, each recorded in the directory the user names — the recording home is the user's word, typed per directory. The maintainer types each install where the tool belongs (hitl); the builder retires the 14 scripts, extracts gron from `install_data_tools`, and re-passes the harness light and heavy.

## Requirements

- **REQ-06 — Plain batch (OKR-2):** WHEN the maintainer types `install+ <tool>` in a directory, the verb shall install each of the 14 bucket-① tools through its registry path.
- **REQ-06 — Recording home:** WHEN the verb records a decision, it shall write the CWD's or `-C`-directed `mise.toml` — never a home-level accumulating config.
- **REQ-06 — First-backend-wins:** IF a registry name lists dual backends (dhall, maven, sbt, spark, terraform), THEN the verb shall record the registry's first backend.
- **REQ-06 — Boot runtimes non-compete:** WHEN the verb records java, node, or rust per-directory, the boot chain's global claim shall stand unchanged.
- **REQ-06 — Scripts retire:** WHEN the batch lands, all 14 `install_*` scripts shall be gone from `bin/`.
- **REQ-06 — T7.1 floor:** WHEN the 14 scripts retire, T7.1 shall still pass its ≥150 floor (190 → 176).
- **REQ-07 — gron via the registry:** WHEN the maintainer types `install+ gron`, the verb shall install gron under `aqua:tomnomnom/gron`.
- **REQ-07 — data_tools drops gron:** WHEN gron installs via the verb, `install_data_tools` shall no longer install gron.
- **REQ-07 — data_tools keeps its two:** WHEN the batch lands, `install_data_tools` shall still install avro-tools and rq.
- **INV-1 harness gate (OKR-2):** WHEN the batch lands, the harness shall re-pass light and heavy from the root copy.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- Must not change: `bin/install+` — S2 exercises the verb, never edits it; the five cells, the ladder, and the hybrid recording are S1's frozen proof.
- Must not change: the boot chain (`direnv+mise.sh`) — the committed five (`rust@stable uv@latest bun@latest node@lts java@lts`); java/node/rust keep their global claims.
- Must not change: `install_data_tools`'s avro-tools and rq lines — their shim rewrite and the file's retirement belong to epic-sanctioned-expedients.
- Must not change: `test-vision.sh` — T7.1's floor (≥150) absorbs the 190 → 176 drop; the harness is untouched.
- Out of this story: the cell-3 shim rewrites (bfg, plantuml, scala_metals, jupyter, superset, commitizen) and the cell-4 tarball family (dbeaver, kafka, pulsar, wabt) — epic-sanctioned-expedients; the dropped apps — epic-retirement-sweep.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-06] | `install+ <tool>` for each of the 14 (inventory Bucket ①: clickhouse, coursier, dhall, doctl, helm, java, maven, nim, node, rust, sbt, scala, spark, terraform) and `install+ gron` | each records into the target directory's `mise.toml`; each resolves via a mise shim | CLI |
| [REQ-06] | after each install, inspect the target directory and `~/.config/mise/config.toml` | the decision sits in that directory's manifest; the global config is unchanged (the boot five) | file inspection |
| [REQ-06] | `install+ dhall` (likewise maven, sbt, spark, terraform) | the recorded backend is the registry's first line — `aqua:` for dhall/maven/spark/terraform | file inspection |
| [REQ-06] | record node in a directory pinning a version, then check at root | root still serves the boot's node@lts; the directory serves its pin — version-keyed siblings, nothing overridden | CLI |
| [REQ-06] | `ls bin/install_*` after the batch | the 14 names are gone; T7.1 passes (190 → 176, floor ≥150) | CLI |
| [REQ-07] | `install+ gron`; inspect `install_data_tools` | gron recorded under `aqua:tomnomnom/gron`; the file carries no gron and keeps avro-tools + rq | file inspection |
| [INV-1] | `./test-vision.sh`; `VISION_HEAVY=1 ./test-vision.sh` from the root copy | light and heavy re-pass; the sole FAIL is T0.2's by-design one | CLI |

Verify: type `install+ <tool>` for each of the 15 in a directory; inspect that directory's `mise.toml` for the recorded decision; confirm each resolves via a mise shim; confirm the 14 scripts are gone from `bin/`; re-run the harness light and heavy.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/epic-mise-migration.md, sections Requirements (REQ-06, REQ-07) and Notes (the 2026-12-24 fold-back Decision)
- verb — bin/install+ — the five cells, the plumbing contract (mise.toml via `mise use -y`, `.envrc`, `direnv allow`), hybrid recording
- pilot plan — _bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-install-verb-pilot-registry-discovery-ladder-hybrid-reco-plan.md — the verb's frozen matrix and the recording contract S2 inherits
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md, section Bucket 1 — the 14's exact registry names
- boot chain — direnv+mise.sh, function `__mise_install_user_global_applications` — the committed five
- session — _bmad-output/initiative-accomplish-vision/brainstorm-right-tool-for-the-job/ideas.md — the recording-home, boot-five, and fate-sweep decisions

## Notes

- Decision (2026-12-24, fold-back): the recording home settles — per-directory, user-typed. The verb records the CWD's (or `-C`-directed) `mise.toml` and deploys the plumbing; the user drives by typing in the directory they want. The accumulating-home premise stays dead (epic Decision 2026-12-23). The `-g` door (brainstorm Q1 option d) was never adopted: the verb carries no `-g`, and a global claim is the user's own config (two-file framing).
- Decision (2026-12-24): the boot five stands (64d82c4). java, node, and rust keep their global claims; the batch's per-directory recording is non-competing — different territories (epic Decision 2026-12-23 ②). Their three scripts still retire: boot provides; the venv-era wiring is dead.
- Decision (2026-12-24): home debris is a verified fact, not story work — the maintainer deleted the ~/tools/node orphan personally (memlog 38).
- Decision (2026-12-24): T7.1 is a floor check (≥150); the 190 → 176 drop passes without touching the harness (memlog 35).
- Decision (2026-12-24): first-backend-wins already implements the aqua-first rule for the batch's five duals — dhall/maven/spark/terraform lead with `aqua:`; sbt's pair (github:/conda:) has no delegator. No verb change (brainstorm, validated).
- Decision (2026-12-24): `install_data_tools` drops gron only; its avro-tools/rq shim rewrite and the file's retirement stay with epic-sanctioned-expedients (REQ-07; the initiative's epic-3 `after` gate).
- Decision (2026-12-24): hitl step — the maintainer types each `install+` where the tool belongs (the recording home is the user's word); the builder owns the script retirement, the gron extraction, and the harness re-pass.
