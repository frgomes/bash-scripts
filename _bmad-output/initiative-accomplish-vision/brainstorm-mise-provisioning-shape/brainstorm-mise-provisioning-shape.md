# Intent: mise provisioning shape — re-cut input for epic-mise-migration

Brainstorm of 2026-12-22/23 (converged, 57 attributed entries in `ideas.md`). Clean input for Sofia to re-cut `epic-mise-migration` and spin out the legacy-scripts epic. Chosen shape and critical discoveries only.

## 1. The converged shape — the `install+` verb

- **`install+` is the SOLE INTERFACE** (user verdict). Name uses the house `+` convention (apt+/fd+ style — "our generalized wrapper", dodges the `/usr/bin/install` collision). It carries all arguments: `-C <dir>` for chdir, tar/git style — config location is a user parameter, CWD by default. If future needs add arguments, they ride on `install+` too.
- **Registry = the catalog; the library is its client.** Zero per-tool knowledge in our code. Discovery, ambiguity handling, and version knowledge all come from the tool's own source (`mise registry`, `mise ls-remote`, channel aliases). Maintainer ignorance becomes a feature.
- **Ambiguity grep:** `install+ azure` → `mise registry | grep azure` list; the user picks a specific entry (`install+ azure-cli`).
- **Fuzzy miss is information, never a decision:** `install+ firefoox` → "we found something similar"; the user retypes what they want (or even types the script's own name).

## 2. The five-cell scenario map (complete — user-verified)

| Cell | Trigger | Verb behavior |
|---|---|---|
| 1. Registry-only | `xyz` in mise registry | **Version ladder + hybrid recording** — no interrogation |
| 2. Script-only | `install_xyz` in repo, not in registry | **Transfer control** to the script (e.g. `install+ firefox` → `install_firefox`) |
| 3. Clash | registry `xyz` AND `install_xyz` (one app or two unrelated) | **Warn + STOP, showing BOTH resolutions side by side**: `install_xyz` (script side, keeps its natural name) and `install+ registry:xyz` (registry side, approved by user). Never guesses between two truths. |
| 4. Neither | tool unknown to both | **Fuzzy info, never a decision** — informed retype |
| 5. Ambiguous registry name | `azure` matches many entries | **Grep list**, user disambiguates |

- **Version ladder (WHAT, cell 1):** pick `lts`/`stable`/`ga` if they exist → fall back to `latest` → newest release chronologically. Total and polymorphic: terminates for every tool, tries each term against the tool's own source, needs no per-tool knowledge. An explicit version argument **outranks** the ladder (informed user decision wins).
- **Hybrid recording (settled by user):** default path records the **channel** (`node = "lts"` — intent preserved, re-resolves at every cold boot, so a stranger's machine always gets current LTS); an explicit version argument records the **pinned resolution** (`ghc = "9.10"` — reproducible). mise.toml is a decision ledger at the user's chosen precision; it natively carries both.
- Clash-as-retirement-radar: every registry-vs-script collision is a migration invitation — the warning makes legacy erosion observable instead of silent.

## 3. Governing principles

1. **"We offer convenience, we are opinionated about certain procedures; however, we do not push that onto the user" (user verdict — the session's anchor).** The user drives the process throughout and may bypass the verb entirely by typing a script's own name. Opinionated, never imposed.
2. **Pull at decision time, never bake at write time.** The ladder, the hybrid recording, and registry discovery are one idea wearing three hats: ask the tool's own source when the decision is made; never pre-research a per-tool table (a per-tool LTS table would smuggle the maintainer's arbitrary decision back in).
3. Context for the old model: `install_azure_cli` conflated driving with deciding — user typed the verb, the maintainer had already decided WHERE and WHAT. The new model splits them: the verb stays in the user's hands and now carries the user's choices. `install_firefox`'s stale `version=159.0.1` (while the URL fetched 161.0.1) is the standing proof that a baked pin rots.

## 4. Scope boundaries

- **epic-mise-migration's re-cut owns:** the 20 migrated tools + the `install+` verb (mechanism, ladder, hybrid recording, registry client behavior, clash/grep/miss handling).
- **A SEPARATE epic owns the surviving first-era `install_*` scripts** (install_firefox, install_thunderbird, and alike): their arbitrary decisions — stale pins, venv-era remnants, desktop semantics (`.desktop` files, icons, `~/bin` symlinks) — must be revisited and taken down. Clash warnings double as that epic's work radar.
- **The firefox/thunderbird non-mise world** is not a wall: it is served by cell 2, the verb's transfer-control rung. The "separate brainstorm" boundary becomes a routing rule; the slot exists today.

## 5. Fold-back implications for epic-mise-migration

- **REQ-01 (config shape) re-cuts:** config is the **CWD's or argument-directed `mise.toml`** (`-C`), NOT a hand-written file under the user's home. Config becomes the user's territory, not a maintainer file.
- **REQ-04 (recorded mappings) becomes runtime discovery:** the registry IS the mapping; the maintained alias table degrades from artifact to nothing.
- **REQ-06 ("scripts shall be gone") re-cuts:** scripts retire **only where the registry fully serves them**; they survive as first-class, directly-typed citizens where the registry doesn't serve them (firefox) or where a clash arises (xyz). `install_xyz` IS the script-side selector — no extra syntax needed.
- **Assumption ① (ghcup for haskell) dissolves:** whatever the registry says `ghc` maps to.
- **Assumption ② (node dual provisioning) dissolves:** boot chain and project config are different territories; with hybrid recording they are non-competing.
- **The three-story split's premise is re-cut:** its one accumulating home-level `mise.toml` no longer holds — config is per-directory, user-directed.
- **C1 (a stranger's cold boot delivers the 20 tools) resolves:** the boot chain is a **SECOND CALLER of the same `install+` mechanism**, driven by a manifest of the 20 names. Typed-verb and cold-boot-delivered were never opposites — two callers of one servant.

## 6. Proposed re-cut split (pending Sofia's judgment)

- **Pilot story becomes the `install+` verb itself**, with **kubectl as its first registry-path install** — one vertical slice proving the mechanism end to end.
- **The batches become validation corpora installed THROUGH the verb** — proving the ladder and hybrid recording across the tool population rather than per-batch bespoke scripts.

*Proposed by this reading of the log; Sofia decides whether the stories re-cut this way.*