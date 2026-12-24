---
id: 1
type: story
title: "The JVM lane: bfg, plantuml, scala_metals, avro-tools, and ammonite install via coursier shims; the populated mise.toml carries the shim and the launcher PATH; install_data_tools, bash_install_app, and bash_install_jar die"
parent: epic-sanctioned-expedients
covers: [REQ-01, REQ-02, REQ-06, REQ-07, REQ-08]
okrs: [OKR-2]
invariants: [INV-1, INV-2, INV-3]
context: [bin/install_bfg, bin/install_plantuml, bin/install_scala_metals, bin/install_ammonite, bin/install_data_tools, bin/bash_install_app, bin/bash_install_jar, bin/install+, test-vision.sh, _bmad-output/venv-pattern-inventory-2026-12-22.md]
after: []
refined: true
hitl: false
risk: medium
---

# The JVM lane: bfg, plantuml, scala_metals, avro-tools, and ammonite install via coursier shims; the populated mise.toml carries the shim and the launcher PATH; install_data_tools, bash_install_app, and bash_install_jar die

## Description

The five JVM tools leave the venv behind: bfg, plantuml, scala_metals, and avro-tools land on coursier shims, and ammonite joins by `cs install ammonite`. The user's populated `mise.toml` carries the shim — `[tools] coursier` recorded by `install+` where the user asks, the launcher directory on PATH via `[env] _.path`; gitignored in this repo, the library populates the pair and never requires it (README's Environment section owns the decision). The venv-era machinery that fed the lane dies with it: `bash_install_app` with ammonite, `bash_install_jar` with avro-tools' extraction (data_tools held its last caller), and `install_data_tools` itself — avro-tools extracts to its own script, rq's function drops (rq dropped outright, 2026-12-24), and the emptied file retires. Story 2's almond kernel rides this story's recorded shim.

## Requirements

- **REQ-01 — The JVM four (OKR-2):** WHEN the lane lands, `install_bfg`, `install_plantuml`, `install_scala_metals`, and `install_avro_tools` shall install their apps through `cs` — each script carrying no venv, apt, or arch-mapping code.
- **REQ-01 — avro-tools extracts:** WHEN avro-tools lands on the shim, it shall hold its own script — the gron seam precedent.
- **REQ-01 — data_tools sheds avro:** WHEN the extraction lands, `install_data_tools` shall no longer install avro-tools.
- **REQ-02 — Shim bootstrap:** WHEN a cell-3 script needs the shim, it shall run `command -v cs && cs --version || install+ coursier` before any `cs` call — the probe catches the versionless-shim edge and the verb self-heals it.
- **REQ-02 — The populated mise.toml:** WHEN the lane lands, the populated `mise.toml` (the end user's file — gitignored in this repo) shall record `[tools] coursier` via `install+ coursier`.
- **REQ-02 — The launcher PATH:** WHEN the lane lands, the populated `mise.toml` shall carry `[env] _.path` naming `~/.local/share/coursier/bin` — trusted once with `mise trust`.
- **REQ-02 — cs incantations:** WHEN a cell-3 tool installs, the body shall call `cs` (`cs install`, `cs launch`, `cs bootstrap`) — S2's deferred cs-body debt settles here.
- **REQ-06 — rq's function drops:** WHEN the lane lands, `install_data_tools` shall keep no rq function — rq dropped outright (2026-12-24).
- **REQ-06 — data_tools retires:** WHEN avro-tools holds its own script and rq's function is gone, `bin/install_data_tools` shall be gone from `bin/` — its last fates executed.
- **REQ-07 — ammonite:** WHEN ammonite installs, `cs install ammonite` shall write `amm`.
- **REQ-07 — ammonite's tail:** WHEN `amm` is written, the tail shall resolve it (`hash -r && command -v amm && amm --version 2>/dev/null`).
- **REQ-07 — app dies:** WHEN ammonite leaves `bash_install_app`, the helper shall be gone from `bin/` — ammonite was its last caller.
- **REQ-08 — jar dies:** WHEN bfg, plantuml, and avro-tools leave `bash_install_jar`, the helper shall be gone — data_tools held its last caller.
- **INV-1 harness gate (OKR-2):** WHEN the lane lands, the harness shall re-pass light and heavy from the root copy.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- Must not change: `bin/install+` — the frozen verb, exercised never edited (the S3 precedent).
- Must not change: the boot chain (`direnv+mise.sh` + the global mise config) — the committed five stand verbatim; the end user holds `.envrc` and `mise.toml` — the library populates them where the user asks and requires neither (both gitignored in this repo); `direnv+mise.sh` alone populates the global config.
- Must not change: `test-vision.sh` — T7.1's floor (≥150) absorbs the count change; the harness is untouched.
- Out of this story: the delegation lane (jupyter — story 2, which needs this story's recorded shim for almond); dbeaver and the closing state (story 3); superset, pulsar, and kafka (the kubernetes-applications category, later).
- Hitl: none — the builder runs every install and the harness re-pass in the activated shell.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-01] | `install_bfg`, `install_plantuml`, `install_scala_metals`, `install_avro_tools` in the repo | each resolves via `cs` (bfg/plantuml/metals-emacs/bloop/avro-tools); no venv, apt, or arch-mapping code in any script | CLI |
| [REQ-02] | inspect the populated `mise.toml` (gitignored) after `install+ coursier` | `[tools] coursier` recorded; `[env] _.path` names the launcher directory; `mise trust` accepted | file inspection |
| [REQ-02] | the rewritten bodies' shim calls | each cell-3 script opens with the `command -v cs \|\| install+ coursier` guard; bodies call `cs` only — no full `coursier` command remains | file inspection |
| [REQ-06] | `ls bin/install_data_tools` after the lane | the file is gone — avro-tools holds its own script; rq's function dropped with it | CLI |
| [REQ-07] | `install_ammonite`, then `hash -r && command -v amm && amm --version 2>/dev/null` | `amm` resolves to `~/.local/share/coursier/bin/amm`; the version prints | CLI |
| [REQ-07] | `ls bin/bash_install_app` after the lane | the helper is gone | CLI |
| [REQ-08] | `ls bin/bash_install_jar` after the lane | the helper is gone — bfg, plantuml, and avro-tools left its callers | CLI |
| [REQ-06] | `find bin sbin -maxdepth 1 -type f \| wc -l` (T7.1) | 166 (168 −app −jar −data_tools +avro_tools), floor ≥150 PASS | CLI |
| [INV-1] | `./test-vision.sh`; `VISION_HEAVY=1 ./test-vision.sh` from the root copy | light and heavy re-pass; the sole FAIL is T0.2's by-design one | CLI |

Verify: run the five installs; inspect the populated `mise.toml`; confirm bfg/plantuml/metals/bloop/avro-tools/amm resolve; confirm `bash_install_app`, `bash_install_jar`, and `install_data_tools` are gone; re-run the harness light and heavy.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-sanctioned-expedients/epic-sanctioned-expedients.md, sections Requirements (REQ-01, REQ-02, REQ-06, REQ-07, REQ-08), Done when (the JVM lane; data_tools), and Notes (the split, `_.path`, rq's drop, and the re-slice decisions)
- cell-3 verdict — _bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/.memlog.md entry 45 — the siblings' fates; "the exact cs bootstrap/install incantation confirms at rewrite"
- fate map — same memlog, entry 53 — app dies with ammonite (its last caller); jar and data_tools die with the lane's extractions (the die-with-last-caller principle)
- S2's cs-body debt — same memlog, entry 49 — install_jupyter/scala_metals bodies still called `coursier ...`; this story settles it
- exemplar — bin/install_lsp_markdown — the verify-tail shape (`hash -r`, resolution, version)
- prototype — ~/workspace/tmp-project/mise.toml — the `[tools] coursier` shape the repo's file follows
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md — Bucket 2 (the coursier fates), ledger 2, and ledger 6 (rq's drop)

## Notes

- Decision (2026-12-24, maintainer): the three-story split — this story leads; story 2 after it (almond rides this story's recorded shim); story 3 after both (dbeaver + the closing state).
- Decision (2026-12-24, maintainer): the coursier launcher directory rides PATH via `mise.toml` `[env] _.path` — not a symlink, not `--install-dir`, not `~/.bashrc`; proven on mise 2026.12.15. The versionless-shim guard edge is known — `command -v cs` passes on this machine but `cs` errors "No version is set for shim" until a version is recorded; this story's `install+ coursier` record fixes it, the guard stays as the belt.
- Decision (2026-12-24, maintainer): rq drops outright — no `install_rq` is born; `__install_rq` leaves with `install_data_tools`. With avro-tools extracted here, the file empties in this story: its retirement and `bash_install_jar`'s death (its last caller leaves here) ride the JVM lane — the fate map's die-with-last-caller principle; the story-3 assignment predated the drop.
- Decision (2026-12-24, maintainer): the bfg copy-paste fossils in `install_avro_tools` — the commented rtyley/bfg-repo-cleaner releases block and the `BFG_VERSION`/`BFG_HOME` postactivate exports — stay untouched until the extraction; this story's `bin/install_avro_tools` carries their death (the new script sources Apache's avro, not rtyley's bfg). No pre-cleanup edit.