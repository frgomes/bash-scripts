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
  - _bmad-output/initiative-accomplish-vision/brainstorm-tarball-convention/ideas.md
companions: []
after: ["epic-measured-baseline", "epic-mise-migration"]
refined: true
risk: medium
---

# Sanctioned expedients

## Description

Registry-less tools install by their decided expedient, with the venv wiring gone: **coursier** for the JVM tools (bfg, plantuml, scala_metals, avro-tools, ammonite), **`uv tool` delegation with the `install_lsp_markdown` verify tail** for jupyter, and the **aim-6 official-tarball rewrite** for dbeaver. rq drops outright, and superset, pulsar, and kafka move to a new kubernetes-applications category addressed later (maintainer, 2026-12-24). The expedients were sanctioned by the maintainer on 2026-12-22; the exemplar pattern already lives in the repo.

## Outcome

Every remaining `install_*` tool installs the way its fate-table row says — no registry needed, no venv, no root — and each rewritten script is small enough to review in one sitting.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Stories |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-2 (brief SC-2) | Zero aims-vs-behavior drift across the nine aims | bun/"Node LTS" drift episode; aims mirrored twice (mirror deleted 2026-12-22) | every aim measured green or explicitly out of scope; no aims text contradicts shipped behavior | — | — | harness re-run per epic (INV-1) + README consistency checks | S1, S2, S3 |

## Invariants

- **INV-1 — Harness gate:** No epic shall close while `test-vision.sh`, run from its repo-root copy, reports any FAIL beyond T0.2 — the by-design maintainer-HOME marker (the check asks whether HOME is the maintainer's; it fails by design on the maintainer's machine and passes on the cold user, where the run reports zero FAILs). The gate is the re-pass itself: light and heavy after every story, T0.2 the sole FAIL, the counts matching the recorded re-pass.
- **INV-2 — Aim drift:** IF shipped behavior contradicts README's nine aims, THEN the harness or the aims text shall change before the owning epic closes.
- **INV-3 — No root, no distro:** Migrated and rewritten installers shall not invoke sudo or the distro package manager.

## Requirements

- **REQ-01 — The JVM lane (OKR-2):** WHEN the JVM lane lands, bfg, plantuml, scala_metals, and avro-tools shall install via coursier shims — their scripts carrying no venv, apt, or arch-mapping code.
- **REQ-02 — The cell-3 shim:** WHEN a cell-3 tool installs, the populated `mise.toml` — the end user's file, gitignored in this repo, populated where the user asks — shall carry `[tools] coursier` and `[env] _.path` naming the launcher directory, the script bootstrapping and invoking `cs`.
- **REQ-03 — The jupyter lane (OKR-2):** WHEN jupyter installs, it shall install via `uv tool` delegation — `uv tool install jupyterlab --with pip` — carrying the `install_lsp_markdown` verify tail.
- **REQ-04 — The almond kernel:** WHEN jupyter installs, the almond kernel shall install through the `cs` shim and prove itself by its kernelspec directory.
- **REQ-05 — The aim-6 tarball:** WHEN dbeaver installs, the official tarball shall unpack under `TOOLS_HOME` with a `~/bin` symlink and a `.desktop` file — no root, no package manager.
- **REQ-06 — data_tools retires:** WHEN avro-tools holds its own script and rq's function drops, `bin/install_data_tools` shall be gone — gron left in epic-mise-migration; rq dropped 2026-12-24.
- **REQ-07 — app dies:** WHEN ammonite installs via `cs install ammonite`, `bash_install_app` shall be gone — ammonite was its last caller.
- **REQ-08 — jar dies:** WHEN bfg, plantuml, and avro-tools leave `bash_install_jar`, the helper shall be gone — data_tools held its last caller; the JVM lane retires it.
- **REQ-09 — Closing state:** WHEN the epic closes, every `install_*` tool this epic executes shall install by its decided expedient, carrying no venv, apt, or arch-mapping code.

## Story Coverage Matrix

| Story | Chunky Vertical Slice | Requirements Covered | Binding Invariants | OKRs Moved |
| --- | --- | --- | --- | --- |
| **S1** — the JVM lane | bfg, plantuml, scala_metals, and avro-tools land on coursier shims; ammonite joins via `cs install ammonite`; the user's populated `mise.toml` carries `[tools] coursier` + `[env] _.path` (gitignored — the library populates, never requires); avro-tools extracts to its own script; rq's function drops; `install_data_tools` retires; `bash_install_app` and `bash_install_jar` die | REQ-01, REQ-02, REQ-06, REQ-07, REQ-08 | INV-1, INV-2, INV-3 | OKR-2 |
| **S2** — the jupyter lane | jupyter (`uv tool install jupyterlab --with pip`) delegates via `uv tool` with the exemplar verify tail; the almond kernel installs through the `cs` shim; jupyter's venv-era wiring dies | REQ-03, REQ-04 | INV-1, INV-2, INV-3 | OKR-2 |
| **S3** — the aim-6 tarball path and closing state | dbeaver rebuilds on the official tarball (TOOLS_HOME + `~/bin` symlink + `.desktop`); the closing state is proven; the cold-user harness re-pass closes the epic | REQ-05, REQ-09 | INV-1, INV-2, INV-3 | OKR-2 |

## Done when

- The JVM lane: bfg, plantuml, scala_metals, avro-tools, and ammonite install via coursier shims; their scripts carry no venv, apt, or arch-mapping code; the populated `mise.toml` (the end user's file — gitignored in this repo) records `[tools] coursier` and carries the launcher directory on PATH via `[env] _.path`; `bash_install_app` is gone.
- The jupyter lane: jupyter installs via `uv tool` — the maintainer's one command, `uv tool install jupyterlab --with pip` — with the verify tail (`hash -r`, resolution check, version print) per the `install_lsp_markdown` exemplar; the almond Scala kernel installs through the `cs` shim and proves itself by its kernelspec directory.
- The aim-6 tarball: dbeaver installs on the aim-6 convention: official tarball under `TOOLS_HOME`, `~/bin` symlink, `.desktop` file, no root, no package manager.
- `bin/install_data_tools` is gone: avro-tools extracts to its own coursier-backed script and rq's function drops with it — the file retires in the JVM lane (gron already left in epic-mise-migration); `bash_install_jar` dies with its last caller (bfg, plantuml, avro-tools).
- The closing state: every `install_*` tool this epic executes installs by its decided expedient — the kubernetes-applications category (superset, pulsar, kafka) excepted, addressed later; T7.1 holds the ≥150 floor at the post-retirement count (166).
- The harness re-passes light and heavy after every story (INV-1), T0.2 the sole by-design FAIL, the counts matching the recorded re-pass.

## Boundaries

- Non-goal: registry-covered tools — owned by epic-mise-migration.
- Non-goal: the dropped apps (wabt, terraform_libvirt) — owned by epic-retirement-sweep; `venv_tool`, `bash_install_sh`, and `bash_install_npm` already retired there.
- Non-goal: the kubernetes applications (superset, pulsar, kafka) — the new category, addressed later (maintainer, 2026-12-24); their venv-era scripts stay in `bin/` untouched, and pulsar keeps `bash_install_tar` alive.
- Touch point: `bin/install_lsp_markdown` — the exemplar pattern source; owner: this epic (read-only reference).
- Touch point: `bin/bash_install_tar` — dbeaver's aim-6 rewrite retires its call; pulsar — the kubernetes-applications category's — is tar's last caller; tar dies there. `bash_install_zip` dies in epic-retirement-sweep (terraform_libvirt).
- Must not change: `bin/install+` — the frozen verb, exercised never edited; the boot chain (`direnv+mise.sh` + the global mise config) — the committed five stand verbatim. The end user holds `.envrc` and `mise.toml` — the library populates them where the user asks and requires neither (both gitignored in this repo); `direnv+mise.sh` alone populates the global config. `test-vision.sh` is untouched — T7.1's floor (≥150) absorbs the count changes; the harness is untouched.

## References

- parent — _bmad-output/initiative-accomplish-vision/initiative-accomplish-vision.md, sections Capabilities (CAP-3), Invariants, and Done when
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md, sections Bucket 2, Bucket 3, and Decision ledger (entries 2 and 6 — rq's drop and the kubernetes-applications category)
- exemplar — bin/install_lsp_markdown (delegation + verify tail + documented boot-chain dependency)
- cell-3 verdict — _bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/.memlog.md entry 45 (the siblings' fates; the cs-incantation confirm-at-rewrite door)
- fate map — same memlog, entry 53 (each `bash_install_*` dies with its last caller; tar rides the kubernetes-applications category, zip rides epic-retirement-sweep)
- cell-4 run — _bmad-output/initiative-accomplish-vision/brainstorm-tarball-convention/ideas.md (dbeaver's already-KEEP shape; the calc pair)
- prototype — ~/workspace/tmp-project/mise.toml (the `[tools] coursier` shape the repo's mise.toml follows)
- harness — test-vision.sh (T7.1's ≥150 floor; the INV-1 re-pass)

## Notes

- Decision (2026-12-22): expedients sanctioned — coursier for the JVM four, `uv tool`/`bun -g` delegation for the scriptable four (inventory ledger 2, maintainer "yes").
- Decision (2026-12-22): dbeaver sits here, not in the sweep — it is kept on the aim-6 tarball path, not dropped (proposal accepted).
- Decision (2026-12-22): `install_data_tools` breaks into three fates — gron → `mise.toml` (epic-mise-migration), avro-tools → coursier, rq → `uv tool` (this epic).
- Decision (2026-12-22): `install_data_tools` retires entirely (maintainer); this epic is ordered `after` epic-mise-migration so the file's removal happens once, after gron's extraction — the dependencies-rule edge for the shared file, and this epic owns the removal.
- Decision (2026-12-24, fate map): the `bash_install_*` question is settled — each helper dies with its last caller (memlog 53): app dies in story 1 (ammonite); jar and data_tools die in story 1 — rq's drop empties the file there and avro-tools' extraction takes jar's last caller (the 2026-12-24 re-slice, below); tar rides the kubernetes-applications category (pulsar); zip rides epic-retirement-sweep (terraform_libvirt). The stale "Waits on" line is retired.
- Decision (2026-12-24, maintainer): the three-story split — story 1 the JVM lane, story 2 the delegation lane, story 3 the aim-6 tarball path and closing state; hitl on story 3 only (the cold-user harness re-pass); the calc pair held out (Open question below).
- Decision (2026-12-24, maintainer): jupyter = `uv tool install jupyterlab --with pip` — the one command, verified on the machine (jupyterlab 4.7.0; pip in the tool env; `jupyter-lab` the linked entry point — bare `jupyter` is not on PATH). The almond kernel stays (REQ-04), riding the cell-3 shim, its tail a kernelspec-directory check; the drop option was flagged and not taken.
- Decision (2026-12-24, maintainer): the coursier launcher directory rides onto PATH via the repo's `mise.toml` `[env] _.path` — not a launcher symlink, not `--install-dir`, not `~/.bashrc` (the boot chain is frozen; mise owns the env layer). Settles the fate map's cell-3 open question; proven on mise 2026.12.15 (`[env] PATH` is the issue-2442 trap — it drops the directory).
- Decision (2026-12-24, maintainer, superseding): the end user holds `.envrc` and `mise.toml`, not the library — the library responds to user demands, populating `mise.toml` under the directory the user chooses (CWD or `-C`) and requiring it under no specific location; `direnv+mise.sh` alone populates `~/.config/mise/config.toml`. The committed pair is removed and gitignored (`/.envrc`, `/mise.toml`); the decision is recorded in README's Environment section. The guard hardens to `command -v cs && cs --version || install+ coursier` — the versionless-shim edge now self-heals. The `_.path` mechanism above stands; only the file's owner moved.
- Decision (2026-12-24): the cell-4 tarball-convention run (brainstorm-tarball-convention/ideas.md) is adopted for dbeaver's aim-6 shape; wabt rides epic-retirement-sweep's drop (pulsar and kafka moved to the kubernetes-applications category, 2026-12-24); the calc pair is held out (Open question below).
- Decision (2026-12-24): INV-1's literal is aligned to the reconciled wording — epic-mise-migration's close act ① extends to this epic's copy (T0.2 the sole by-design FAIL; light and heavy after every story; counts matching the recorded re-pass).
- Decision (2026-12-24): the commitizen clause leaves the Done-when — commitizen exited in epic-mise-migration (memlog 50); superset was the Python app (inventory Bucket 3) and then moved to the kubernetes-applications category (2026-12-24) — the seeded `bun -g` clause is dead twice over.
- Decision (2026-12-24, maintainer): rq drops outright — the `uv tool` routing dies with it; no `install_rq` is born, and `__install_rq` leaves with `install_data_tools` (inventory ledger 6).
- Decision (2026-12-24, maintainer): superset, pulsar, and kafka move to a new kubernetes-applications category, addressed later — superset leaves the delegation lane, pulsar and kafka leave epic-retirement-sweep's drop list (kept, deferred); their venv-era scripts stay in `bin/`, and pulsar keeps `bash_install_tar` alive — tar dies with the category.
- Decision (2026-12-24): the re-slice — with avro-tools extracted in story 1 and rq's function dropped there, `install_data_tools` empties in the JVM lane, so its retirement and `bash_install_jar`'s death move from story 3 to story 1 (the fate map's die-with-last-caller principle); story 3 keeps dbeaver's aim-6 rewrite and the closing state. Story 2 becomes the jupyter lane (jupyter + almond alone); its leaf file is renamed accordingly.
- Open question: the calc pair — `calc_free42` and `calc_wp34s` (tar-to-tools candidates, the cell-4 brainstorm's shape; "same shape" as dbeaver). Held out of this epic's stories. Owner: maintainer. They wait on the tarball convention's settling — this epic's dbeaver rewrite settles it.