---
id: 3
type: story
title: "XDG convergence: TOOLS_HOME goes extinct; the literals follow the variables; the exemplars' desktop semantics come down"
parent: epic-legacy-install-scripts
covers: [REQ-04, REQ-05, REQ-06, REQ-07]
okrs: [OKR-2]
invariants: [INV-1, INV-2, INV-3]
context: [bashrc, direnv+mise.sh, bin/install_firefox, bin/install_thunderbird, bin/install_calc_free42, bin/install_calc_wp34s, test-vision.sh]
after: [1]
refined: true
hitl: true
risk: medium
---

# XDG convergence: TOOLS_HOME goes extinct; the literals follow the variables; the exemplars' desktop semantics come down

## Description

The boot chain's first-era path convention dies and the XDG variables take its place. `bashrc`'s `export TOOLS_HOME` (line 64) is removed and `direnv+mise.sh` — the boot chain's environment layer, sourced at bashrc:89 — owns the defaults (`${XDG_DATA_HOME:=$HOME/.local/share}`, `${XDG_CONFIG_HOME:=$HOME/.config}` — the idempotent pattern TOOLS_HOME used). Every surviving `TOOLS_HOME` consumer reads the variable: the four exemplars (`install_firefox`, `install_thunderbird`, `install_calc_free42`, `install_calc_wp34s`) — the other consumers died in story 1. `direnv+mise.sh`'s own dozen `${HOME}/.local/...` literals converge, and its generated `use_mise.sh` references the variables rather than freezing resolved paths at generation time (the review receipt's design note, epic Notes). The exemplars' `.desktop`-file functionality is removed and their `~/bin` symlink writers land in `~/.local/bin` (the maintainer's `bin/rotate` edit set the precedent). The bun PATH entry becomes `${XDG_CACHE_HOME}`. The harness's T0.1 marker wording follows the export's death. The maintainer's cold-user re-pass — light and heavy — closes the epic (hitl, the E4 precedent): the four exemplars are the heavy battery's aim-6 subjects and this story rewrites all four.

## Requirements

- **REQ-04 — TOOLS_HOME goes extinct:** WHEN the migration lands, no shipped file shall reference `TOOLS_HOME`; `bashrc`'s export dies; `direnv+mise.sh` shall own the defaults; and its consumers shall read the variables.
- **REQ-05 — the XDG literals converge:** WHEN the migration lands, the shipped scripts shall employ `XDG_DATA_HOME`/`XDG_CONFIG_HOME`/`XDG_CACHE_HOME` instead of their hardcoded values — including `direnv+mise.sh`'s own literals and the `use_mise.sh` it generates, which shall reference the variables rather than freeze resolved paths at generation time.
- **REQ-06 — the exemplars' desktop semantics come down:** WHEN the exemplars are swept, the four shall write no `.desktop` files and no `~/bin` symlinks — their symlink writers land in `~/.local/bin` (already on PATH via the boot chain).
- **REQ-07 — the bun entry follows XDG:** WHEN the migration lands, the `${HOME}/.cache/.bun/bin` PATH entry in `__mise_create_user_global_locations` shall read `${XDG_CACHE_HOME}`.
- **INV-1 harness gate (hitl):** WHEN the epic closes, the maintainer shall run the cold-user `test-vision.sh` re-pass — light and heavy, zero FAILs.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- `INV-2` is this story's watchtower: the exemplars are the heavy battery's aim-6 subjects — firefox and thunderbird must still install and serve after the sweep, or the aims text or the harness changes before the close.
- Must not change: the surviving `install_*` scripts beyond the four exemplars — clean by construction (E3's expedients, 4.3's trio, the lsp family).
- Must not change: `bashrc`'s PATH wiring (lines 96–99) — the migration rides the export's death, not the PATH's.
- Must not change: `emacs_configure` — born XDG-conformed in story 2.
- Out of this story: the deletions (story 1); the birth (story 2).
- Hitl: the maintainer runs the cold-user re-pass that closes the epic — light and heavy (E4's 4.4 precedent).

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-04] | `grep -rn "TOOLS_HOME"` across the shipped tree | zero hits | CLI |
| [REQ-04] | cold boot (new shell, fresh HOME) | `XDG_DATA_HOME`/`XDG_CONFIG_HOME` resolve to the defaults; a tool installing under them lands in `~/.local/share` | CLI |
| [REQ-05] | grep the migrated scripts for `~/.local`, `~/.config`, `~/.cache` literals | zero — the variables carry them; the generated `use_mise.sh` references the variables | CLI |
| [REQ-06] | grep the four exemplars for `.desktop` and `~/bin` writers | zero hits; the symlink writers name `~/.local/bin` | CLI |
| [REQ-06] | run one exemplar cold (e.g. `install_firefox`) | the tool installs and serves from `~/.local/bin`; no `.desktop` file written | CLI |
| [REQ-07] | `grep -n "XDG_CACHE_HOME" direnv+mise.sh` | the bun entry reads the variable | CLI |
| [INV-1] | `./test-vision.sh` light and heavy, then the maintainer's cold re-pass | no new FAIL at each story; the cold re-pass reports zero FAILs — the epic closes | CLI (hitl) |

Verify: `TOOLS_HOME` is extinct; the literals converge on the variables — the generated config included; the exemplars write no desktop files and no `~/bin` symlinks; the bun entry follows XDG; the cold re-pass closes the epic.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-legacy-install-scripts/epic-legacy-install-scripts.md, sections Requirements (REQ-04..07), Story Coverage Matrix (S3), and Notes (the scope list, the XDG-enforcement decision, the `~/bin`/`.desktop` decision, the bun decision, and the review receipt's heredoc design note)
- pivot — `bashrc:64` (the TOOLS_HOME export), `direnv+mise.sh` (the environment layer and the generated `use_mise.sh` heredoc)
- precedent — the maintainer's `bin/rotate` edit (the `.desktop` removal, uncommitted at decision time) and `d9fb02d`/`05287fc` (the file-then-check pattern)

## Notes

- The migration lands as one story by design: a half-migrated boot chain leaves `TOOLS_HOME` consumers reading a variable nobody exports — the pivot, the defaults, and the consumers move together or not at all.
- The generated `use_mise.sh` is the one genuinely tricky piece: its heredoc expands at generation time today, freezing `$HOME/.local/bin/mise` into `~/.config/direnv/lib/`. Referencing the variables at load time (escaped heredoc) is the review receipt's direction; freezing the resolved XDG values is the fallback if the load-time reference proves fragile — the builder's call at implementation, recorded here so it need not re-derive.
- T0.1's marker check reads `PROMPT_COMMAND || TOOLS_HOME` — the PROMPT_COMMAND leg keeps it passing after the export dies, but the wording names a dead variable; it follows the export in this story.
- Header convention changed (maintainer, 2026-12-26, recorded at story 2's build): repo scripts adopt '#!/usr/bin/env bash' + 'set -euo pipefail' — the env-bash cohort's convention (bin/backup, bin/tagit, bin/filter_existing, bin/install_appman, bin/install_hf, sbin/debian_install_docker|podman|system_install_borgmatic, and the root scripts bashrc/test-vision.sh/direnv+mise.sh). Scripts this story rewrites (the four exemplars) are born under the new convention.
