# bmad-project-context — adoption deferred (2026-12-22)

**Target:** /home/rgomes/workspace/bash-scripts · verified against `68e0b61` (clean tree) · `repo_topology: monorepo` · AGENTS.md: untracked, gitignored (`.gitignore:12`), **keep it that way** (settled).

**Since the deferral (2026-12-22, same day):** HEAD moved to `394b4ad` ("Install a default uv and node environments via mise" — `direnv+mise.sh`). README.md was rewritten, then both README.md and documentation/vision.md received follow-up edits (dead-link and typo fixes; "How it works" updated for uv) — all uncommitted at note-update time. Refresh diffs from `68e0b61`; re-verify every path at review.

**Status:** proposal presented and approved in principle; maintainer deferred the write:

> "Keep AGENTS.md as it is. Tooling such as python3 and node are already available and you don't need any mise plumbing in order to run agents. Let's review AGENTS.md later, since it is not critical for our workflow at this point."

**Second review (2026-12-22):** the final recommended block (below) was presented with per-item recommendations after re-verification against `394b4ad` + working tree (all paths re-checked; shebang count reconfirmed 119/187 — a quick grep reading 123 was `-eu` prefix-matching `-eux`). Maintainer: *"Leave as it is at the moment."* — deferred again. AGENTS.md untouched (26 hand-curated lines, no managed block); no CLAUDE.md created. Resuming = re-verify against current HEAD, read this note, skip what is settled, present the diff, splice.

## Settled in this run

- **No mise-activation line.** Verified in the agent shell: `python3` 3.14.11, `node` v26.15.0, `uv` resolve without `eval "$(mise activate bash)"`. The old AGENTS.md mise section stays removed; the block's Orientation records that toolchains resolve from the machine's mise setup instead. Mechanism confirmed by `394b4ad`: `direnv+mise.sh`'s `__mise_install_user_global_applications` now runs `mise use -g node@lts` **and** `mise use -g uv@latest` and exports their bin dirs — the boot chain provides the toolchains itself. The rewritten README quick demo documents it (system python3 3.13.18 + mise-managed uv 0.14.0 / node v26.15.0).
- **AGENTS.md stays gitignored** — machine-local instructions.
- **`documentation/` is read-only, external, provided** (maintainer's edit) → becomes a Policy prohibition when the block lands; `docs/` is where humans and BMad agents maintain docs.
- **BMad prose section removed by the maintainer** (ground 4). Install commands survive in `bin/bmad_install` and `npx bmad-method --help` (flags verified current: `-m/-t/-y`, `--copy`, `--debug`, `--no-telemetry`).
- **Key Directories** (maintainer-corrected: `_bmad/` not `.bmad/`; added `_bmad-output/`) → Where things are, annotations verbatim.

## Ledger (all baseline instructions carried through)

| Baseline instruction | Decision | Lands as |
|---|---|---|
| mise-activation + mise.toml lines | removed by maintainer; **stays removed** (verified above) | Orientation sentence instead |
| DO NOT git commit / git push | retain | Policy — verbatim, bold dropped (two-emphasis budget) |
| "Doc structure in README.md" | retain | Where things are + verified pointers (`docs/distros.md`, `docs/contribute.md`) |
| Implementation workflow (3 bullets) | retain, grouped | Policy — one line, all three rules kept |
| BMad prose section (9 subsections) | removed by maintainer | — (ground 4) |
| Key Directories list | retain | Where things are, verbatim annotations |

## Deferred: the final managed block (second-review recommendation)

Re-verify every path against current HEAD before splicing. All items settled per the recommendations below; the write itself was deferred ("Leave as it is at the moment.").

````markdown
<!-- bmad:context -->
<!-- Verified 2026-12-22 against 394b4ad. Managed by bmad-project-context; edits inside this block are replaced on refresh. Keep anything you want preserved outside the markers. -->

## bash-scripts

Personal Linux productivity toolbox: ~190 commands and functions in `bin/` and `sbin/`, put on PATH by the root `bashrc` (sourced from `~/.bashrc`; it bails on non-interactive shells), which also bootstraps direnv and mise via `direnv+mise.sh`. Toolchains (python3, node, uv) resolve from the machine's mise setup — no activation plumbing needed in agent shells. Docs: `README.md` is the front door (aims, demo, installation); `docs/` holds human- and agent-maintained documentation; `documentation/` is read-only and external; BMad planning artifacts live in `_bmad-output/`.

## Policy

- DO NOT git commit anything. DO NOT git push anything — the maintainer commits manually.
- Never write in `documentation/` — read-only, external, provided; docs maintained by humans and agents go in `docs/`.
- On implementation requests: look for best practices first, suggest curated tools, libraries or frameworks which relate to the request, and ask confirmation before going against best practices.
- Prefer rootless, package-manager-free installs: podman over docker, AppImage or tarballs over flatpak/snap, mise over the old per-tool install scripts (aims: `README.md`; design intent and history: `documentation/vision.md`).

## Where things are

- Entry point: the root `bashrc` — sourced from `~/.bashrc`; it puts `bin/` (187 commands) and `sbin/` on PATH and sources `direnv+mise.sh`, which installs direnv and mise, plus the default node (LTS) and uv environments via `mise use -g`.
- BMad: `.agents/skills/` shared skills directory for multiple agents; `.claude/skills/`, `.goose/skills/`, `.hermes/skills/` per-harness skill directories; `_bmad/` configuration and customizations; `_bmad-output/` work directory.
- Doc structure and purpose: `README.md`; supported distros: `docs/distros.md`; contributing: `docs/contribute.md`.
- Dormant — not on PATH, zero references: `user-install/`, `sysadmin-install/`, `scratchpad/`, `bashrc-extras/`, `bashrc-KDE/`, `bashrc-tricks/`, `unsafe/`.

## Running and verifying

- No tests, no CI, no linter — verify a change by running the command.
- `postinstall-user.sh` / `postinstall-sysadmin.sh`: source them to list the steps, pipe to bash to run; the sysadmin one needs `bin/` on PATH (it calls `apt+`).

## Conventions that differ from defaults

- Naming is split by directory — `bin/`: underscores, no extension, `#!/bin/bash -eu` shebang (119/187); `user-install/`, `sysadmin-install/`, `scratchpad/`: dashes plus `.sh`. Do not harmonize across the groups.
- `__` prefix marks private helpers (the dispatchers filter on it); unprefixed means public.
- New install commands reuse the `bash_install_*` helpers and `apt+` instead of reimplementing download and install logic.
- `bmad_save` snapshots AGENTS.md, `_bmad-output/`, `docs/` and `documentation/` into `~/backup/archives` — run it before significant edits to those paths.

## Known pitfalls

- Never rename or move `bashrc` or `direnv+mise.sh` — they locate siblings via `readlink -f "$BASH_SOURCE"`; after editing `bashrc`, verify by sourcing it in a fresh bash, because a broken one kicks you out at next login.

<!-- /bmad:context -->
````

## Open items for the later review

- **Agent mistakes worth recording** — asked, unanswered; Known pitfalls keeps one line until evidence arrives (`record` mode captures any time).
- **Aims line — settled (second review, pending veto):** IN the final block, binding for install choices, citing README as canonical and vision.md as design intent/history.
- **bmad_save line — settled (second review, pending veto):** IN the final block — "run it before significant edits to those paths".
- **README fixes — ALL RESOLVED (maintainer applied them; uncommitted):** ① the demo now sources the root `bashrc` (line 36); ② the `docs/python-venv.md` "why?" link removed (line 30) — the `docs/design.md` link had died with the removed Design Concept/Features sections; ③ the venv-era demo (incl. the nowhere-defined `postactivate`) was replaced by the system-python + mise uv/node demo.
- **OPEN — the 9 design aims are duplicated** in README.md (lines 6–24) and documentation/vision.md (lines 5–23). The maintainer fixed the typos in both files since ("convenient", "Opinionated"), so the copies are back in sync — the items are byte-identical; vision.md's intro additionally bolds **bash-scripts**. Pick one canonical and point the other at it; the final block cites README.md (the recommended canonical). Residual cosmetic: "funcation" (vision.md line 41), left by the maintainer.
- **vision.md staleness — RESOLVED (maintainer):** "How it works" item 2 now reads "installs `uv` and `node`", matching `394b4ad`.
- **Observation:** the README demo hardcodes `/home/rgomes/...` paths and versions (uv 0.14.0, node v26.15.0, Python 3.13.18) — fine for a user-facing demo, will drift; not block material. Also README no longer maps `docs/` (the "See documentation" link and Features section are gone), weakening C1's referent — AGENTS.md Key Directories plus the block's pointer lines cover discovery; no action.
- **CLAUDE.md bridge — recommended in the second review, deferred with the block:** root `CLAUDE.md` containing `@AGENTS.md` — installed claude is 2.1.223, native AGENTS.md support starts at 2.1.277; the import works on both sides of that upgrade. It would show as untracked (gitignore it like AGENTS.md if preferred). Goose/Hermes loading unverified; same pointer trick applies.
- **Omitted on purpose:** `bin/format` is a FAT32 disk formatter (interesting, no observed mistake); `.editorconfig` 2-space rule (editor-level, bin/ mixes 4-space bodies anyway).

## Scan evidence (2026-12-22 subagent sweep)

- `bashrc-extras/`, `bashrc-KDE/`, `bashrc-tricks/`, `user-install/`, `sysadmin-install/`, `scratchpad/`, `unsafe/`: zero references repo-wide; only `bin/` and `sbin/` go on PATH (`bashrc:98-99`).
- `postinstall-*.sh`: `$_ != $0` dispatcher — sourced lists public functions, executed runs the last one; sysadmin variant calls `apt+` (needs `bin/` on PATH).
- Conventions: `__` private prefix in 116/187 bin files; `apt+` used by 87 files; `bash_install_*` shared helpers; shebang `#!/bin/bash -eu` 119/187 in bin; `set -euo pipefail` only 11/187.
- Hygiene: no CRLF anywhere; `scratchpad/dangerzone-sysadmin-bootable-raid.sh` is the only non-executable script (dormant dir, low stakes); `documentation/ATTIC/` and `documentation/idea/` are empty (invisible in clones).
- `bin/parens` is Python despite living in bin/; `bin/format` = FAT32 formatter with a DANGER banner, no confirmation.