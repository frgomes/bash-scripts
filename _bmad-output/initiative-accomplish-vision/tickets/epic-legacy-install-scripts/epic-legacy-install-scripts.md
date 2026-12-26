---
tracker_id: ""
type: epic
title: "legacy install scripts — first-era arbitrary decisions revisited and taken down"
parent: "initiative-accomplish-vision"
covers: []
okrs: []
invariants: []
sources:
  - _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/brainstorm-mise-provisioning-shape.md
companions: []
after: []
refined: false
risk: medium
---

# Legacy install scripts

Stub — seeded 2026-12-23 from the mise-provisioning-shape brainstorm's scope boundary. Not yet refined; requirements await their own session.

## Description

The surviving first-era `install_*` scripts — `install_firefox`, `install_thunderbird`, and alike — still carry arbitrary decisions from the first era: stale pins (`version=159.0.1` beside a 161.0.1 URL), venv-era remnants, and desktop semantics (`.desktop` files, icons, `~/bin` symlinks) that the registry path does not carry. This epic revisits their implementation details and takes the arbitrary decisions down. The verb `install+` already serves them — transfer control, cell 2 of the scenario map — and every clash warning `install+` prints is this epic's work radar.

## Notes

- Decision (2026-12-25/26, maintainer — the scope list, superseding the stub's Description framing): ① remove `user-install/` entirely (nifi, solr, mongodb, and zeppelin all go; the folder's fate map closes); ② remove `bin/httrack_fetch`, `bin/install_kafka`, and `bin/install_pulsar`; ③ remove `postinstall-sysadmin.sh` and `postinstall-user.sh`; ④ get rid of `TOOLS_HOME`, replaced by `${XDG_DATA_HOME}`; ⑤ scripts employ `XDG_DATA_HOME`/`XDG_CONFIG_HOME` instead of hardcoded values. Verified at the discussion: the deletions carry zero inbound references from the shipped tree; `bashrc:64` is the TOOLS_HOME pivot; nothing in the repo uses an XDG variable today.
- Decision (2026-12-26, maintainer): aim 9's home is `bin/emacs_configure`, defined by the maintainer's script — Doom Emacs core cloned under `~/.config/emacs` (`doomemacs/core`, probed live), `frgomes/doom-config` cloned under `~/workspace` and linked as the doom config dir, the `doom` symlink served on PATH, and an `upgrade --force` + `sync` tail refreshing on every run. `postinstall_user_download_dot_emacs_dot_d` dies with `postinstall-user.sh`; harness T9.1 re-points to the new script.
- Decision (2026-12-26, maintainer): XDG is enforced with no carve-out — `emacs_configure` conforms (`~/.config` literals become `${XDG_CONFIG_HOME}`), and `TOOLS_HOME` goes. The XDG defaults need an owner: `direnv+mise.sh` (boot chain, bashrc:89) is the natural home for the `:=` defaults; `bashrc:64` loses its export.
- Decision (2026-12-26, maintainer): `postinstall-*.sh` retire **and their doc pages** (`docs/postinstall-user.md`, `docs/postinstall-sysadmin.md` — each quick-curls a deleted script).
- Decision (2026-12-26, maintainer): the `~/bin` writers write to `~/.local/bin` (`bashrc:97` wires it); the `.desktop`-file functionality is simply removed. The remaining writers are exactly the four exemplars (`install_firefox`, `install_thunderbird`, `install_calc_free42`, `install_calc_wp34s`) plus the dying `postinstall-user.sh`; `emacs_configure` conforms too (its doom symlink lands in `~/.local/bin`). The maintainer already removed the functionality from `bin/rotate` (uncommitted at decision time).
- Decision (2026-12-26, maintainer): the `${HOME}/.cache/.bun/bin` PATH entry in `__mise_create_user_global_locations` converts to `${XDG_CACHE_HOME}`.
- Review receipt (2026-12-26): the maintainer's `direnv+mise.sh` edit (`d9fb02d` — npm-global moves under `~/.local/share`) reviewed; its machine-side `~/.npmrc` already migrated by hand; the harness's T1.3 literal followed the file (`05287fc` — re-passed, T0.2 the sole FAIL). The file itself joins the XDG migration: a dozen `${HOME}/.local/...` literals, including the generated `use_mise.sh` heredoc, which freezes paths at generation time — the design note for the migration is to reference the XDG variables, not freeze resolved values.
- Harness-sync batch (rides E5's execution, not the T1.3 fix): T0.1's TOOLS_HOME marker wording, T9.1's re-point to `emacs_configure`, T7.1's count (the deletions drop eight files).

## References

- intent — _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/brainstorm-mise-provisioning-shape.md, section "Scope boundaries"
- session — _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/ideas.md, the maintainer's boundary decision (entries 55+)
