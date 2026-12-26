---
id: 2
type: story
title: "Aim 9 gets its home: bin/emacs_configure is born; the old emacs function dies with the postinstall pair"
parent: epic-legacy-install-scripts
covers: [REQ-03]
okrs: [OKR-2]
invariants: [INV-1, INV-2, INV-3]
context: [test-vision.sh, postinstall-user.sh, bashrc]
after: []
refined: true
hitl: false
risk: medium
---

# Aim 9 gets its home: bin/emacs_configure is born; the old emacs function dies with the postinstall pair

## Description

Aim 9 — "Opinionated installation of packages useful by Emacs" — loses its mechanism when `postinstall-user.sh` retires (story 1) and gains one here: `bin/emacs_configure`, born from the maintainer's definition (epic Notes, 2026-12-26) and XDG-conformed with no carve-out. Doom Emacs core (`doomemacs/core` — probed live; `doomemacs/doomemacs` 301-redirects to it) clones under `${XDG_CONFIG_HOME}/emacs`; `frgomes/doom-config` (probed live) clones under `~/workspace` and links as `${XDG_CONFIG_HOME}/doom`; the `doom` symlink serves from `~/.local/bin` (`bashrc:97` wires it — the maintainer's `~/bin`→`~/.local/bin` decision reaches this new script); and an `upgrade --force` + `sync` tail refreshes on every run. The harness's aim-9 check (T9.1) re-points from `postinstall-user.sh` to `emacs_configure`; T9.2 (emacs on PATH) stands untouched.

## Requirements

- **REQ-03 — aim 9 gets its home (OKR-2):** WHEN `emacs_configure` is born, it shall clone Doom Emacs core (`doomemacs/core`) under `${XDG_CONFIG_HOME}/emacs`, clone `frgomes/doom-config` under `~/workspace` and link it as the doom config dir, serve `doom` from `~/.local/bin`, and run an `upgrade --force` + `sync` tail refreshing on every run — XDG-conformed with no carve-out — and the harness's aim-9 check shall re-point to it; `postinstall_user_download_dot_emacs_dot_d` dies with the postinstall pair.
- **INV-1 harness gate:** WHEN the story lands, `test-vision.sh` shall re-pass light and heavy from its repo-root copy with no new FAIL — T9.1 passing, naming `emacs_configure`.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- Must not change: `bashrc` — its PATH wiring already serves `~/.local/bin`; the script conforms to the boot chain, it does not edit it.
- Must not change: `postinstall-user.sh`'s remaining functions — story 1 deletes the file wholesale; this story owns only the T9.1 re-point and the new script. (The re-point lands here **before** the deletion — the epic's ordering decision.)
- Must not change: the four exemplars — story 3's territory.
- Out of this story: the deletions (story 1); the XDG migration of the existing scripts (story 3) — though this story's own script obeys it from birth.
- Hitl: none — the builder runs the cold birth and the harness re-passes.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-03] | cold run of `bin/emacs_configure` (fresh HOME or cleared config) | doom core clones under `${XDG_CONFIG_HOME}/emacs`; the doom-config clone + link land; `doom` resolves from `~/.local/bin`; the tail refreshes — rc 0 | CLI |
| [REQ-03] | idempotent re-run | no duplicate clones or links (`-d`/`-L` guards hold); the tail refreshes again — rc 0 | CLI |
| [REQ-03] | `grep -n "emacs_configure" test-vision.sh` at the T9.1 check | T9.1 names `emacs_configure`, not `postinstall-user.sh` | CLI |
| [INV-1] | `./test-vision.sh` light and heavy | no new FAIL; T9.1 passes naming the new script | CLI |

Verify: `emacs_configure` serves aim 9 cold and idempotently, XDG-conformed; the harness's aim-9 check names it; the re-passes carry no new FAIL.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-legacy-install-scripts/epic-legacy-install-scripts.md, sections Requirements (REQ-03), Story Coverage Matrix (S2), and Notes (the maintainer's script definition and the XDG-enforcement decision)
- probes — `doomemacs/core` (200; `doomemacs/doomemacs` 301→core) and `frgomes/doom-config` (200 on https), 2026-12-26
- precedent — `bin/install_dbeaver`'s clean-swap + verify-tail shape (E3's 3.3); `bashrc:96-97`'s PATH wiring (`~/bin` prepend, `~/.local/bin` append)

## Notes

- The maintainer's script definition uses `~/.config` and `~/bin` literals; the XDG-enforcement decision (epic Notes, 2026-12-26) conforms both — `~/.config` → `${XDG_CONFIG_HOME}`, the `doom` symlink → `~/.local/bin`. The definition's mechanics (guards, clone-or-refresh, the refresh tail) stand verbatim.
- The script is a configurer, not an installer — no `install_` prefix, and `install+`'s registry side knows no such name (no clash cell). The naming follows the maintainer's.