---
tracker_id: ""
type: epic
title: "Sanctioned expedients — coursier, delegation, and the aim-6 tarball path"
parent: "initiative-accomplish-vision"
covers: ["CAP-3"]
okrs: ["OKR-2"]
invariants: ["INV-1", "INV-2", "INV-3"]
sources:
  - _bmad-output/venv-pattern-inventory-2026-12-22.md
  - _bmad-output/brief-vision/brief-vision.md
  - bin/install_lsp_markdown
companions: []
after: ["epic-measured-baseline", "epic-mise-migration"]
refined: false
risk: medium
---

# Sanctioned expedients

## Description

Registry-less tools install by their decided expedient, with the venv wiring gone: **coursier** for the JVM tools (bfg, plantuml, scala_metals, avro-tools), **`uv tool`/`bun -g` delegation with the `install_lsp_markdown` verify tail** for the scriptable apps (jupyter, rq, commitizen, superset), and the **aim-6 official-tarball rewrite** for dbeaver. The expedients were sanctioned by the maintainer on 2026-12-22; the exemplar pattern already lives in the repo.

## Outcome

Every remaining `install_*` tool installs the way its fate-table row says — no registry needed, no venv, no root — and each rewritten script is small enough to review in one sitting.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Stories |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-2 (brief SC-2) | Zero aims-vs-behavior drift across the nine aims | bun/"Node LTS" drift episode; aims mirrored twice (mirror deleted 2026-12-22) | every aim measured green or explicitly out of scope; no aims text contradicts shipped behavior | — | — | harness re-run per epic (INV-1) + README consistency checks | at refinement |

## Invariants

- **INV-1 — Harness gate:** No epic shall close while `test-vision.sh`, run from its repo-root copy on the cold user, reports any FAIL.
- **INV-2 — Aim drift:** IF shipped behavior contradicts README's nine aims, THEN the harness or the aims text shall change before the owning epic closes.
- **INV-3 — No root, no distro:** Migrated and rewritten installers shall not invoke sudo or the distro package manager.

## Done when

- bfg, plantuml, scala_metals, and avro-tools install via coursier; their scripts carry no venv, apt, or arch-mapping code.
- jupyter and rq install via `uv tool`; commitizen and superset via `bun install -g` — each with the verify tail (`hash -r`, resolution check, version print) per the `install_lsp_markdown` exemplar.
- dbeaver installs on the aim-6 convention: official tarball under `TOOLS_HOME`, `~/bin` symlink, `.desktop` file, no root, no package manager.
- `bin/install_data_tools` is gone: this epic executes its last two fates (avro-tools → coursier, rq → `uv tool`) and removes the file entirely — gron already left in epic-mise-migration.
- The harness re-passes light after every batch (INV-1).

## Boundaries

- Non-goal: registry-covered tools — owned by epic-mise-migration.
- Non-goal: the dropped apps (kafka, pulsar, wabt, terraform_libvirt) and `venv_tool` — owned by epic-retirement-sweep.
- Touch point: `bin/install_lsp_markdown` — the exemplar pattern source; owner: this epic (read-only reference).

## References

- parent — _bmad-output/initiative-accomplish-vision/initiative-accomplish-vision.md, sections Capabilities (CAP-3) and Invariants
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md, sections Bucket 2 and Decision ledger 2
- exemplar — bin/install_lsp_markdown (delegation + verify tail + documented boot-chain dependency)

## Notes

- Decision (2026-12-22): expedients sanctioned — coursier for the JVM four, `uv tool`/`bun -g` delegation for the scriptable four (inventory ledger 2, maintainer "yes").
- Decision (2026-12-22): dbeaver sits here, not in the sweep — it is kept on the aim-6 tarball path, not dropped (proposal accepted).
- Decision (2026-12-22): `install_data_tools` breaks into three fates — gron → `mise.toml` (epic-mise-migration), avro-tools → coursier, rq → `uv tool` (this epic).
- Waits on `bash_install_*` fate (epic-retirement-sweep) because `install_dbeaver` calls `bash_install_tar` (bin/install_dbeaver:39) — the aim-6 rewrite keeps or replaces that call per the decision.
- Decision (2026-12-22): `install_data_tools` retires entirely (maintainer); this epic is ordered `after` epic-mise-migration so the file's removal happens once, after gron's extraction — the dependencies-rule edge for the shared file, and this epic owns the removal.