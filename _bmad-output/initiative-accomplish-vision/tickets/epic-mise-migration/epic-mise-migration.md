---
tracker_id: ""
type: epic
title: "mise.toml migration — registry-covered tools install from mise.toml"
parent: "initiative-accomplish-vision"
covers: ["CAP-2"]
okrs: ["OKR-2"]
invariants: ["INV-1", "INV-2", "INV-3"]
sources:
  - _bmad-output/brief-vision/brief-vision.md
  - _bmad-output/venv-pattern-inventory-2026-12-22.md
  - _bmad-output/test-vision.sh
companions: []
after: ["epic-measured-baseline"]
refined: false
risk: medium
---

# mise.toml migration

## Description

Every registry-covered tool installs from `mise.toml` under the user's home, and its legacy `install_*` script is gone. The kubectl pilot goes first: it proves the riskiest path, decides the `mise.toml` shape once, and re-points harness check T5.3 at the mise-installed kubectl. The plain batch and the alias batch (azure-cli, databricks-cli, haskell→ghc, android-sdk) follow the pattern the pilot fixes.

## Outcome

A stranger's cold boot delivers kubectl, helm, terraform, java and the rest from one declaratory config instead of two dozen bespoke installers — and the harness proves it on every re-run.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Stories |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-2 (brief SC-2) | Zero aims-vs-behavior drift across the nine aims | bun/"Node LTS" drift episode; aims mirrored twice (mirror deleted 2026-12-22) | every aim measured green or explicitly out of scope; no aims text contradicts shipped behavior | — | — | harness re-run per epic (INV-1) + README consistency checks | at refinement |

## Invariants

- **INV-1 — Harness gate:** No epic shall close while `test-vision.sh`, run from its repo-root copy on the cold user, reports any FAIL.
- **INV-2 — Aim drift:** IF shipped behavior contradicts README's nine aims, THEN the harness or the aims text shall change before the owning epic closes.
- **INV-3 — No root, no distro:** Migrated and rewritten installers shall not invoke sudo or the distro package manager.

## Done when

- The kubectl pilot: `mise.toml` carries kubectl (`aqua:kubernetes/kubernetes/kubectl`), `install_kubectl` is retired, T5.3 checks the mise-installed kubectl, and the harness re-passes.
- The plain batch: the remaining registry-covered tools (including ansible, claude, copilot, headscale, minikube, and the boot-superseded `install_node`/`install_uv`) install from `mise.toml`; their scripts are retired.
- The alias batch: azure-cli, databricks-cli, haskell (→ the ghc-family backend the decision names), and android-sdk migrate with their registry-name mappings recorded.
- The harness re-passes light and heavy after every batch (INV-1).

## Boundaries

- Non-goal: registry-less tools — owned by epic-sanctioned-expedients.
- Non-goal: retiring the `install_*` scripts that are not registry-covered.
- Touch point: `test-vision.sh` T5.3 — re-pointed by the pilot story; owner: this epic.
- Touch point: `mise.toml` — the shape is decided once, in the pilot story; all batches copy it.

## References

- parent — _bmad-output/initiative-accomplish-vision/initiative-accomplish-vision.md, sections Capabilities (CAP-2) and Invariants
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md, sections Bucket ① and Decision ledger 1
- brief — _bmad-output/brief-vision/brief-vision.md, section Scope (WS-B, pilot decision)

## Notes

- Decision (2026-12-22): the pilot leads this epic; the `mise.toml` shape is decided in the pilot story and the batches copy it — one shared decision, no arch spine (hobby stakes).
- Decision (2026-12-22): `install_node`/`install_uv` retire as boot-chain-superseded regardless of any registry question (inventory, final tally).
- Assumption: the ghc-vs-ghcup backend pick is an implementation detail of the alias work; owner decides at refinement.