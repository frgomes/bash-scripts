---
tracker_id: ""
type: epic
title: "legacy install scripts — first-era arbitrary decisions revisited and taken down"
parent: "initiative-accomplish-vision"
covers: ["CAP-5"]
okrs: ["OKR-2"]
invariants: ["INV-1", "INV-2", "INV-3"]
sources:
  - _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/brainstorm-mise-provisioning-shape.md
companions: []
after: ["epic-retirement-sweep"]
status: done
refined: true
risk: medium
---

# Legacy install scripts

## Description

The surviving first-era `install_*` scripts still carry arbitrary decisions from the first era — and the maintainer's scope list (2026-12-25/26, recorded in Notes) settles them: `user-install/` and the named scripts go, the postinstall pair and their doc pages retire, aim 9 gets its home in a new `bin/emacs_configure`, `TOOLS_HOME` yields to `XDG_DATA_HOME`/`XDG_CONFIG_HOME`, the exemplars' `~/bin` writers move to `~/.local/bin` with the `.desktop` functionality removed, and every hardcoded path becomes its XDG variable. The stub's radar — `install+`'s clash warnings — scoped the epic; the scope list is the contract. The epic runs on the swept tree: E4 left `bin/` clean of venv remnants and the helpers extinct, so what remains here is takedown, birth, and XDG convergence.

## Requirements

- **REQ-01 — the deletions land:** WHEN the sweep lands, `user-install/` (nifi, solr, mongodb, zeppelin), `bin/httrack_fetch`, `bin/install_kafka`, and `bin/install_pulsar` shall be gone — grep-verified zero dangling references — and the harness's command count shall follow.
- **REQ-02 — the postinstall era dies:** WHEN the postinstall pair is retired, `postinstall-user.sh`, `postinstall-sysadmin.sh`, `docs/postinstall-user.md`, and `docs/postinstall-sysadmin.md` shall be gone.
- **REQ-03 — aim 9 gets its home (OKR-2):** WHEN `emacs_configure` is born, it shall clone Doom Emacs core (`doomemacs/core`) under `${XDG_CONFIG_HOME}/emacs`, clone `frgomes/doom-config` under `~/workspace` and link it as the doom config dir, serve `doom` from `~/.local/bin`, and run an `upgrade --force` + `sync` tail refreshing on every run — XDG-conformed with no carve-out — and the harness's aim-9 check shall re-point to it; `postinstall_user_download_dot_emacs_dot_d` dies with the postinstall pair.
- **REQ-04 — TOOLS_HOME goes extinct:** WHEN the migration lands, no shipped file shall reference `TOOLS_HOME`; `bashrc`'s export dies; `direnv+mise.sh` shall own the defaults (`${XDG_DATA_HOME:=$HOME/.local/share}`, `${XDG_CONFIG_HOME:=$HOME/.config}` — the idempotent pattern TOOLS_HOME used); and its consumers shall read the variables.
- **REQ-05 — the XDG literals converge:** WHEN the migration lands, the shipped scripts shall employ `XDG_DATA_HOME`/`XDG_CONFIG_HOME`/`XDG_CACHE_HOME` instead of their hardcoded values — including `direnv+mise.sh`'s own literals and the `use_mise.sh` it generates, which shall reference the variables rather than freeze resolved paths at generation time.
- **REQ-06 — the exemplars' desktop semantics come down:** WHEN the exemplars are swept, `install_firefox`, `install_thunderbird`, `install_calc_free42`, and `install_calc_wp34s` shall write no `.desktop` files and no `~/bin` symlinks — their symlink writers land in `~/.local/bin` (already on PATH via the boot chain).
- **REQ-07 — the bun entry follows XDG:** WHEN the migration lands, the `${HOME}/.cache/.bun/bin` PATH entry in `__mise_create_user_global_locations` shall read `${XDG_CACHE_HOME}`.
- **INV-1 harness gate:** WHEN each story lands, `test-vision.sh` shall re-pass light **and** heavy from its repo-root copy with no new FAIL — the exemplars are the heavy battery's aim-6 subjects, so the heavy leg is this epic's, not a formality.

## Story Coverage Matrix

| Story | Chunky Vertical Slice | Requirements Covered | Binding Invariants | OKRs Moved |
| --- | --- | --- | --- | --- |
| **S1** — the deletions | `user-install/`, `httrack_fetch`, `install_kafka`, `install_pulsar`, the postinstall pair, and their two doc pages go — grep-verified zero dangling references; the harness's command count follows | REQ-01, REQ-02 | INV-1, INV-2, INV-3 | — |
| **S2** — aim 9's home | `bin/emacs_configure` is born — doom core + doom-config under XDG, the `doom` symlink on `~/.local/bin`, the refresh tail; the harness's aim-9 check re-points to it; the old emacs function dies with the postinstall pair | REQ-03 | INV-1, INV-2, INV-3 | OKR-2 |
| **S3** — XDG convergence | `TOOLS_HOME` goes extinct (bashrc's export dies; `direnv+mise.sh` owns the XDG defaults); the literals converge — `direnv+mise.sh` and its generated `use_mise.sh`, the four exemplars' `~/bin` writers to `~/.local/bin`, their `.desktop` functionality removed, the bun entry to `${XDG_CACHE_HOME}`; the harness's marker wording follows | REQ-04, REQ-05, REQ-06, REQ-07 | INV-1, INV-2, INV-3 | OKR-2 |

Ordering: S2 before S1 — T9.1 anchors on `postinstall-user.sh` until the re-point lands, so the birth and the re-point must precede the deletion that removes the anchor (S1 first would carry a transient FAIL through the gate; the code stays disjoint either way). S3 after S1 — three of `TOOLS_HOME`'s consumers (`httrack_fetch`, `install_kafka`, `install_pulsar`) die in S1, and the zero-reference grep measures the tree S1 leaves. The harness re-passes light and heavy after every story (INV-1); S2's re-point and S3's marker wording ride their stories.

## Done when

- `user-install/`, `bin/httrack_fetch`, `bin/install_kafka`, `bin/install_pulsar`, `postinstall-user.sh`, `postinstall-sysadmin.sh`, `docs/postinstall-user.md`, and `docs/postinstall-sysadmin.md` are gone — grep-verified zero dangling references (REQ-01, REQ-02).
- `bin/emacs_configure` serves aim 9 — doom core under `${XDG_CONFIG_HOME}/emacs`, the doom-config link, `doom` on `~/.local/bin`, the refresh tail — and the harness's aim-9 check names it (REQ-03).
- `TOOLS_HOME` is extinct repo-wide; `bashrc`'s export is dead; `direnv+mise.sh` owns the XDG defaults (REQ-04).
- The shipped scripts read the XDG variables — `direnv+mise.sh`'s literals included, and its generated `use_mise.sh` references them rather than freezing paths (REQ-05); the four exemplars write no `.desktop` files and no `~/bin` symlinks (REQ-06); the bun entry reads `${XDG_CACHE_HOME}` (REQ-07).
- The harness re-passes light **and** heavy after every story, and the cold-user run reports zero FAILs at the close (INV-1).

## Boundaries

- Non-goal: rewriting the surviving `install_*` scripts beyond this epic's instructions — the E3 expedients, 4.3's self-contained trio, and the lsp family are clean by construction.
- Non-goal: the `install+` radar's extension — the clash warnings scoped the epic; the scope list (Notes, 2026-12-25/26) is the contract, and no fifth name joins it.
- Touch point: `bashrc` — the TOOLS_HOME export (line 64) dies; the XDG defaults land in `direnv+mise.sh`, not here. Owner: this epic.
- Touch point: `direnv+mise.sh` — the XDG migration's pivot: its literals, its generated `use_mise.sh`, and the new defaults. Owner: this epic.
- Touch point: `test-vision.sh` — T0.1's marker wording, T9.1's re-point, T7.1's count (T1.3 already followed `d9fb02d` at `05287fc`). Owner: this epic.

## References

- intent — _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/brainstorm-mise-provisioning-shape.md, section "Scope boundaries"
- session — _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/ideas.md, the maintainer's boundary decision (entries 55+)
- decisions — this container's Notes: the scope list, `emacs_configure`'s definition, the XDG enforcement, the doc-page retirement, the `~/bin`→`~/.local/bin` + `.desktop` removal, and the bun entry (2026-12-25/26, maintainer)
- precedent — `d9fb02d` (the maintainer's npm-global move) and `05287fc` (the harness's T1.3 following it) — the file-then-check pattern this epic repeats

## Notes

- Decision (2026-12-25/26, maintainer — the scope list, superseding the stub's Description framing): ① remove `user-install/` entirely (nifi, solr, mongodb, and zeppelin all go; the folder's fate map closes); ② remove `bin/httrack_fetch`, `bin/install_kafka`, and `bin/install_pulsar`; ③ remove `postinstall-sysadmin.sh` and `postinstall-user.sh`; ④ get rid of `TOOLS_HOME`, replaced by `${XDG_DATA_HOME}`; ⑤ scripts employ `XDG_DATA_HOME`/`XDG_CONFIG_HOME` instead of hardcoded values. Verified at the discussion: the deletions carry zero inbound references from the shipped tree; `bashrc:64` is the TOOLS_HOME pivot; nothing in the repo uses an XDG variable today.
- Decision (2026-12-26, maintainer): aim 9's home is `bin/emacs_configure`, defined by the maintainer's script — Doom Emacs core cloned under `~/.config/emacs` (`doomemacs/core`, probed live), `frgomes/doom-config` cloned under `~/workspace` and linked as the doom config dir, the `doom` symlink served on PATH, and an `upgrade --force` + `sync` tail refreshing on every run. `postinstall_user_download_dot_emacs_dot_d` dies with `postinstall-user.sh`; harness T9.1 re-points to the new script.
- Decision (2026-12-26, maintainer): XDG is enforced with no carve-out — `emacs_configure` conforms (`~/.config` literals become `${XDG_CONFIG_HOME}`), and `TOOLS_HOME` goes. The XDG defaults need an owner: `direnv+mise.sh` (boot chain, bashrc:89) is the natural home for the `:=` defaults; `bashrc:64` loses its export.
- Decision (2026-12-26, maintainer): `postinstall-*.sh` retire **and their doc pages** (`docs/postinstall-user.md`, `docs/postinstall-sysadmin.md` — each quick-curls a deleted script).
- Decision (2026-12-26, maintainer): the `~/bin` writers write to `~/.local/bin` (`bashrc:97` wires it); the `.desktop`-file functionality is simply removed. The remaining writers are exactly the four exemplars (`install_firefox`, `install_thunderbird`, `install_calc_free42`, `install_calc_wp34s`) plus the dying `postinstall-user.sh`; `emacs_configure` conforms too (its doom symlink lands in `~/.local/bin`). The maintainer already removed the functionality from `bin/rotate` (uncommitted at decision time).
- Decision (2026-12-26, maintainer): the `${HOME}/.cache/.bun/bin` PATH entry in `__mise_create_user_global_locations` converts to `${XDG_CACHE_HOME}`.
- Review receipt (2026-12-26): the maintainer's `direnv+mise.sh` edit (`d9fb02d` — npm-global moves under `~/.local/share`) reviewed; its machine-side `~/.npmrc` already migrated by hand; the harness's T1.3 literal followed the file (`05287fc` — re-passed, T0.2 the sole FAIL). The file itself joins the XDG migration: a dozen `${HOME}/.local/...` literals, including the generated `use_mise.sh` heredoc, which freezes paths at generation time — the design note for the migration is to reference the XDG variables, not freeze resolved values.
- Harness-sync batch (rides E5's execution, not the T1.3 fix): T0.1's TOOLS_HOME marker wording, T9.1's re-point to `emacs_configure`, T7.1's count (the deletions drop eight files).
- Decision (2026-12-26, epic refinement): the epic refines on the maintainer's "what else is blocking you" cue — the decision set above is the contract; REQ-01..07 mirror it clause by clause; the stub's radar is recorded as the scoping mechanism the scope list superseded. S2 before S1 — T9.1 anchors on `postinstall-user.sh` until the re-point lands, so the birth precedes the deletion (the code stays disjoint; the ordering keeps every story's re-pass FAIL-free). S3 after S1 (three of TOOLS_HOME's consumers die in S1; the zero-reference grep measures S1's tree). INV-1's initiative literal governs — light **and** heavy after every story: the four exemplars are the heavy battery's aim-6 subjects and S3 rewrites all four.
- Decision (2026-12-26, maintainer — close): "I tested this step and we are OK" (the cs-lane follow-through) plus "Close now" closes the epic. Acceptance record: ① INV-1's gate met on the cold user — rose's own interactive shell, her clone fast-forwarded to the pushed tip `08760ab`: light **24/0/8**, heavy **32/0/5**, zero FAILs, T0.2 passing on the isolated HOME `/home/rose` (E4's ritual reproduced; the rgomes legs re-pass at the same tip carry T0.2's by-design FAIL as the sole one — light 22/1/9, heavy 30/1/6); ② all three plans swept to done; ③ the container carries `status: done` and this close decision — every Done-when bullet met and proven. One repair rode the ritual: rose's `~/.npmrc` held the pre-`d9fb02d` prefix (`~/.local/npm-global`, mtime Dec 22) — the boot guard (`direnv+mise.sh:56`) fills a *missing* prefix line but never repairs a *stale* one; hand-migrated per the `d9fb02d` precedent (rgomes's was hand-migrated the same way), T1.3 then PASSed. E4's rose run (24/0/8) predated `05287fc`'s T1.3 literal follow, so her first run today read 23/1/8 on the stale state alone. INV-2 held (the aims match shipped behavior — the harness-sync batch rode the stories' execution); INV-3 held (no sudo, no distro PM born — `emacs_configure` and the XDG defaults are user-space). What rides forward: the npm-guard self-repair candidate and the JVM-lane coverage candidate (deferred-work); the E4 walkthrough's Demo/Wrap-up and T9.2's aim-9 DECISION NEEDED (open separately).