---
tracker_id: ""
type: epic
title: "install+ — the registry-driven generic install verb migrates the 20 venv-pattern tools"
parent: "initiative-accomplish-vision"
covers: ["CAP-2"]
okrs: ["OKR-2"]
invariants: ["INV-1", "INV-2", "INV-3"]
sources:
  - _bmad-output/brief-vision/brief-vision.md
  - _bmad-output/venv-pattern-inventory-2026-12-22.md
  - test-vision.sh
  - _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/brainstorm-mise-provisioning-shape.md
companions: []
after: ["epic-measured-baseline"]
status: done
refined: true
risk: medium
---

# install+ — the registry-driven migration

## Description

The 20 venv-pattern tools install through one generic verb — `install+` — which discovers them in the mise registry, resolves versions by the ladder (lts/stable/ga → latest → newest chronologically), and records the decision in a `mise.toml` in the working directory or a `-C`-directed one: channel by default, pin on an explicit version argument. The registry is the catalog and the library is its client — zero per-tool knowledge in our code. The 20 legacy `install_*` scripts retire; the surviving first-era scripts (firefox, thunderbird, alike) belong to their own epic and are served by the verb's transfer-control rung.

## Outcome

A stranger's cold boot and the maintainer's typed word drive the same servant: the boot chain delivers its five runtimes at login, and `install+` — with the user's per-directory manifests served on cd — delivers the 20 with decision, power and choice at the user's fingertips, and the harness proves it on every re-run.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Stories |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-2 (brief SC-2) | Zero aims-vs-behavior drift across the nine aims | bun/"Node LTS" drift episode; aims mirrored twice (mirror deleted 2026-12-22) | every aim measured green or explicitly out of scope; no aims text contradicts shipped behavior | — | — | harness re-run per epic (INV-1) + README consistency checks | S1, S2, S3 |

## Invariants

- **INV-1 — Harness gate:** No epic shall close while `test-vision.sh`, run from its repo-root copy, reports any FAIL beyond T0.2 — the by-design maintainer-HOME marker (the check asks whether HOME is the maintainer's; it fails by design on the maintainer's machine and passes on the cold user, where the run reports zero FAILs). The gate is the re-pass itself: light and heavy after every story, T0.2 the sole FAIL, the counts matching the recorded re-pass.
- **INV-2 — Aim drift:** IF shipped behavior contradicts README's nine aims, THEN the harness or the aims text shall change before the owning epic closes.
- **INV-3 — No root, no distro:** Migrated and rewritten installers shall not invoke sudo or the distro package manager.

## Requirements

- **REQ-01 — The verb (OKR-2):** WHEN the pilot story lands, `install+` shall be the sole install interface: registry discovery, `-C` chdir, and the `registry:` clash selector.
- **REQ-02 — Pilot T5.3:** WHEN the pilot retires `install_kubectl`, harness check T5.3 shall verify the mise-installed kubectl.
- **REQ-03 — Config shape:** WHEN the pilot lands, installs shall record into a `mise.toml` in the CWD or the `-C`-directed directory, never a hand-written home file.
- **REQ-04 — Five cells:** WHEN the verb lands, all five scenario cells shall behave per the recorded map: grep list, transfer, warn-and-stop, fuzzy info.
- **REQ-05 — Hybrid recording:** WHEN the verb installs, the recorded form shall follow the hybrid: channel by default, pin only on an explicit version argument.
- **REQ-06 — Plain batch (OKR-2):** WHEN the plain batch lands, the 14 remaining bucket-① scripts and gron shall install via `install+` and retire their install scripts.
- **REQ-07 — gron ownership:** WHEN gron installs via `install+` (`aqua:tomnomnom/gron`), `install_data_tools` shall no longer install it; epic-sanctioned-expedients retires the file.
- **REQ-08 — Alias batch (OKR-2):** WHEN the alias batch lands, azure-cli, databricks-cli, ghc, and android-sdk shall install via `install+` under registry discovery.
- **REQ-09 — Closing state:** WHEN the epic closes, the 20 migrated tools shall resolve via mise shims with their `install_*` scripts gone.
- **REQ-10 — Cold boot:** WHEN the epic closes, a stranger's cold boot shall deliver the mechanism — the boot chain's five runtimes at login plus the user's per-directory manifests served on cd — not 20 global recordings; the boot chain is the replaying second caller and `install+` the sole deciding interface.

## Story Coverage Matrix

| Story | Chunky Vertical Slice | Requirements Covered | Binding Invariants | OKRs Moved |
| --- | --- | --- | --- | --- |
| **S1** — the `install+` verb pilot | the verb exists as the sole interface with all five cells behaving per the map; kubectl installs as the registry-path proof; `install_kubectl` retires; T5.3 verifies the mise-installed kubectl | REQ-01, REQ-02, REQ-03, REQ-04, REQ-05 | INV-1, INV-2, INV-3 | OKR-2 |
| **S2** — the plain batch | the 14 remaining bucket-① scripts and gron install through the verb — its registry path at scale; their scripts retire; `install_data_tools` drops gron | REQ-06, REQ-07 | INV-1, INV-2, INV-3 | OKR-2 |
| **S3** — the alias batch and closing state | azure-cli, databricks-cli, ghc, android-sdk install through the verb under discovery; all 20 tools resolve via mise shims; the boot chain becomes a second caller so cold boot delivers | REQ-08, REQ-09, REQ-10 | INV-1, INV-2, INV-3 | OKR-2 |

## Done when

- The verb: `install+` is the sole install interface — registry discovery, `-C` chdir, `registry:` clash selector, ambiguity grep, transfer control on script-only names, warn-and-stop on clashes, fuzzy info on misses; kubectl installs as the registry-path proof; T5.3 checks the mise-installed kubectl.
- The plain batch: the remaining 14 venv-pattern registry-covered scripts (the 19 minus the pilot's kubectl and the alias batch's four — `install_node` among them, which the boot chain already installs too), plus gron extracted from `install_data_tools`, install through `install+`; their scripts are retired.
- The alias batch: azure-cli, databricks-cli, ghc, and android-sdk install through `install+` under registry discovery — the registry IS the mapping; no maintained alias table.
- The closing state: all 20 tools resolve via mise shims with their `install_*` scripts gone, and a stranger's cold boot delivers them through the mechanism — the boot chain's five at login plus the user's per-directory manifests served on cd; the boot chain is the replaying second caller.
- The harness re-passes light and heavy after every story (INV-1).

## Boundaries

- Non-goal: the surviving first-era `install_*` scripts (`install_firefox`, `install_thunderbird`, alike) — owned by epic-legacy-install-scripts; the verb serves them through the transfer-control cell.
- Non-goal: registry-less tools — owned by epic-sanctioned-expedients.
- Non-goal: the six covered non-venv installers (`install_ansible`, `install_claude`, `install_copilot`, `install_headscale`, `install_minikube`, `install_uv`) — owned by epic-retirement-sweep under the narrowed CAP-2 scope.
- Touch point: `test-vision.sh` T5.3 — re-pointed by the pilot story; owner: this epic.
- Touch point: `install+` — the pilot story owns the verb; both batches use it.
- Touch point: the boot chain (`direnv+mise.sh`) — the second-caller manifest; mechanism per the Notes assumption.

## References

- intent — _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/brainstorm-mise-provisioning-shape.md — the re-cut input (converged shape, five-cell map, governing principles)
- session — _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/ideas.md — 57 attributed entries; the canonical record
- parent — _bmad-output/initiative-accomplish-vision/initiative-accomplish-vision.md, sections Capabilities (CAP-2) and Invariants
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md, sections Bucket 1 and Decision ledger 1
- brief — _bmad-output/brief-vision/brief-vision.md, section Scope (WS-B, pilot decision)

## Notes

- Decision (2026-12-22): the pilot leads this epic; the shape is decided in the pilot story and the batches copy it — one shared decision, no arch spine (hobby stakes). *(Superseded in substance 2026-12-23: the pilot now owns the verb; see below.)*
- Decision (2026-12-22): CAP-2 narrowed to the venv-pattern scope — 20 tools (maintainer). `install_node` stays in this epic: it is one of the 19 (inventory, Bucket 1 exact matches; the boot chain already installs it — a double reason). `install_uv` — registry-covered but not venv-pattern — retires in epic-retirement-sweep instead (maintainer).
- Decision (2026-12-23, brainstorm): the verb is `install+` — the house `+` convention (apt+/fd+), the sole interface, carrying `-C` chdir (tar/git style) and the `registry:` clash selector; future arguments ride the same door (maintainer).
- Decision (2026-12-23, brainstorm): the five-cell scenario map, the version ladder (lts/stable/ga → latest → newest chronologically), and the hybrid recording (channel by default, pin on explicit argument). Governing principle: *"we offer convenience, we are opinionated about certain procedures; however, we do not push that onto the user"* — the user drives.
- Decision (2026-12-23, brainstorm): the split re-cuts — the pilot story is the `install+` verb itself (kubectl its first registry-path proof); the plain and alias batches are validation corpora installed THROUGH the verb. The lane logic stands (the pilot owns the verb, each batch `after` the previous), but the config is per-directory and user-directed — the accumulating home-level `mise.toml` premise is gone.
- Decision (2026-12-23, brainstorm): assumptions dissolved. ① haskell→ghcup: whatever the registry says `ghc` maps to — not our pick. ② node's dual provisioning: boot chain and project config are different territories; with hybrid recording they are non-competing.
- Decision (2026-12-23, brainstorm): the surviving first-era `install_*` scripts get their own epic (epic-legacy-install-scripts, stub seeded) — their arbitrary decisions (stale pins, venv-era remnants, desktop semantics) get revisited and taken down; every clash warning is that epic's work radar (maintainer).
- Assumption: the boot-chain second-caller mechanism (REQ-10) is undetermined — whether the manifest extends the boot chain's existing `mise use -g` pattern or loop-calls `install+`; confirm before S3's refine. *(Confirmed 2026-12-24: the boot chain extends its existing `mise use -g` pattern — the committed five-loop at `direnv+mise.sh:51`; `install+` stays the sole deciding interface. REQ-10 reworded; see the fold-back Decision below.)*
- Decision (2026-12-24, fold-back): the brainstorm's settled decisions fold into the tree — S2 refined onto them, REQ-10 reworded. Recording home: per-directory, user-typed — `install+` records the CWD's (or `-C`-directed) `mise.toml` and deploys the plumbing; the accumulating-home premise stays dead; the `-g` door (brainstorm Q1-d) was never adopted — the verb carries no `-g`, and a global claim is the user's own config (two-file framing). Cold boot: delivery is the mechanism — the boot chain's five at login plus per-directory manifests served on cd — not 20 global recordings; the boot chain is the replaying second caller. The fate sweep's non-20 fates fold through the siblings: cell-3 shims and cell-4 tarballs → epic-sanctioned-expedients; dropped apps → epic-retirement-sweep; this epic's scope stays the 20 plus gron.
- Decision (2026-12-24, epic close): the epic closes on the maintainer's word — all five Done-when bullets met and proven (the verb: S1/2.1 done; the plain batch: S2/2.2; the alias batch and closing state: S3/2.3; 20/20 resolve via mise shims; the cold boot delivers; the harness re-passes exact after every story). The close's reconciliations: ① INV-1's wording reconciled to the recorded practice — deferred-work F9's settling act (T0.2's by-design maintainer-HOME FAIL is the sole FAIL; the cold-user run zero-FAIL; the counts match the recorded re-pass) — in this epic's and the initiative's copies; SC-1's zero-FAIL wording stays as E1's closed record. ② haskell → ghc in REQ-08, the coverage matrix, and Done-when — the S3 review's F2 park (the registry carries a ghc line, no haskell line); Note ①'s dissolved assumption stays as history. ③ The cell-4 tarball-convention brainstorm stays open — it rides epic-sanctioned-expedients per the fold-back; its run adoption is E3's refine work. ④ Stories 2.2 and 2.3 marked done on the close — the hitl waivers and the verification transcripts are their acceptance records. INV-2 held (no aims-text drift); INV-3 held (no sudo, no distro PM). The remaining deferred-work entries (the verb's tail, kubectl_stats, the memlog citation convention, the coursier guards) ride E3/E4.
