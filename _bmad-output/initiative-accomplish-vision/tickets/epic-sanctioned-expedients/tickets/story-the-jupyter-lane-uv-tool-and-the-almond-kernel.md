---
id: 2
type: story
title: "The jupyter lane: jupyter installs with the maintainer's one command on `uv tool`; the almond kernel rides the `cs` shim"
parent: epic-sanctioned-expedients
covers: [REQ-03, REQ-04]
okrs: [OKR-2]
invariants: [INV-1, INV-2, INV-3]
context: [bin/install_jupyter, bin/install_lsp_markdown, test-vision.sh, _bmad-output/venv-pattern-inventory-2026-12-22.md]
after: [1]
refined: true
hitl: false
risk: medium
---

# The jupyter lane: jupyter installs with the maintainer's one command on `uv tool`; the almond kernel rides the `cs` shim

## Description

jupyter delegates: it installs with the maintainer's one command — `uv tool install jupyterlab --with pip` — and proves itself with the `install_lsp_markdown` verify tail. The almond Scala kernel stays, installing through story 1's recorded `cs` shim and proving itself by its kernelspec directory. jupyter's venv-era wiring — the apt/ensurepip/pip chain, the dead SCALA_MAJOR, the postactivate ALMOND_VERSION export — dies here. rq dropped outright and superset moved to the kubernetes-applications category (2026-12-24), so the lane is jupyter and almond alone.

## Requirements

- **REQ-03 — jupyter (OKR-2):** WHEN jupyter installs, the script shall run `uv tool install jupyterlab --with pip` — the maintainer's one command.
- **REQ-03 — jupyter's tail:** WHEN jupyter installs, its tail shall `hash -r`, resolve `jupyter-lab`, and print its version.
- **REQ-03 — the old wiring dies:** WHEN jupyter rewrites, the apt python3-minimal/ensurepip/pip chain, the dead SCALA_MAJOR line, and the postactivate ALMOND_VERSION wiring shall be gone.
- **REQ-04 — almond:** WHEN the almond kernel installs, `cs launch --fork almond:<version> -- --install --force` shall register it through the `cs` shim.
- **REQ-04 — almond's tail:** WHEN the kernel registers, its tail shall check the kernelspec directory (`~/.local/share/jupyter/kernels/almond`).
- **INV-1 harness gate (OKR-2):** WHEN the lane lands, the harness shall re-pass light and heavy from the root copy.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- Must not change: `bin/install+` — the frozen verb, exercised never edited.
- Must not change: the boot chain (`direnv+mise.sh` + the global mise config) — the committed five stand verbatim.
- Must not change: `test-vision.sh` — T7.1's floor absorbs the count change; no new files here (jupyter rewrites in place; the count stays at story 1's 166); the harness is untouched.
- Must not change: `bin/install_lsp_markdown` — the exemplar, read-only.
- Out of this story: the JVM lane (story 1 — its recorded `mise.toml` + `cs` shim are this story's shared setup, hence `after`); dbeaver and the closing state (story 3); rq (dropped 2026-12-24) and superset (the kubernetes-applications category, later).
- Hitl: none — the builder runs every install and the harness re-pass.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-03] | `install_jupyter`, then the tail | `uv tool install jupyterlab --with pip` runs; `jupyter-lab` resolves; `jupyter-lab --version` prints 4.x | CLI |
| [REQ-03] | inspect `bin/install_jupyter` after the rewrite | no apt python3-minimal/ensurepip/pip chain; no SCALA_MAJOR; no postactivate ALMOND_VERSION wiring | file inspection |
| [REQ-04] | the almond install, then the tail | `~/.local/share/jupyter/kernels/almond` exists (the kernelspec directory) | CLI |
| [INV-1] | `./test-vision.sh`; `VISION_HEAVY=1 ./test-vision.sh` | light and heavy re-pass; T7.1 = 166 (no new files), floor PASS; the sole FAIL is T0.2's | CLI |

Verify: run `install_jupyter`; confirm `jupyter-lab` resolves and prints its version; confirm the almond kernelspec directory exists; confirm jupyter's old wiring is gone; re-run the harness light and heavy.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-sanctioned-expedients/epic-sanctioned-expedients.md, sections Requirements (REQ-03, REQ-04), Done when (the jupyter lane), and Notes (the JupyterLab decision and rq's drop)
- exemplar — bin/install_lsp_markdown — delegation + verify tail + documented boot-chain dependency
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md — Bucket 2 (jupyter → `uv tool`) and ledger 6 (rq's drop; superset's deferral to the kubernetes-applications category)
- cell-3 verdict — _bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/.memlog.md entry 45 — almond rides the cell-3 shim
- machine receipts — jupyterlab 4.7.0 installed as a uv tool (pip 26.3.1 + pygments ride the env, python 3.14); linked entry points `jupyter-lab`/`jupyter-labextension`/`jupyter-labhub` only; bare `jupyter` unlinked; `~/.local/share/jupyter/kernels` absent pre-install

## Notes

- Decision (2026-12-24, maintainer): jupyter = `uv tool install jupyterlab --with pip` — the one command; the old pip chain loses nothing (pip + pygments ride the tool env). The almond kernel stays (REQ-04); the drop option was flagged and not taken.
- Decision (2026-12-24, maintainer): rq drops outright — no `install_rq` is born; superset moves to the kubernetes-applications category (later). This story is jupyter and almond alone; the rq-identity and superset `db upgrade` assumptions dissolved with them.