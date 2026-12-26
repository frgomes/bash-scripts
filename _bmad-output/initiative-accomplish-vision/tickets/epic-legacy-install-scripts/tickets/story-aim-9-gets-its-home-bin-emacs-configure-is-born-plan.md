---
title: 'Aim 9 gets its home: bin/emacs_configure is born'
type: feature
ticket: 2
created: '2026-12-26'
status: built
baseline_revision: f3b3c3cc6bace47fa63b83892aac3a52c88a987e
route: oneshot
route_source: auto
risk: medium
review: quick
review_source: pinned
lenses_ran: [quick]
review_loop_iteration: 0
context: [test-vision.sh, postinstall-user.sh, bashrc]
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-03, INV-1, INV-2, INV-3, OKR-2

**Problem:** Aim 9 — "Opinionated installation of packages useful by Emacs" — loses its mechanism when `postinstall-user.sh` retires, and the harness's aim-9 check (T9.1) anchors on that file by name.

**Approach:** Birth `bin/emacs_configure` from the maintainer's definition (epic Notes, 2026-12-26), XDG-conformed with no carve-out — Doom Emacs core (`doomemacs/core`) clones under `${XDG_CONFIG_HOME}/emacs`, `frgomes/doom-config` clones under the workspace and links as the doom config dir, the `doom` symlink serves from `~/.local/bin`, and an `upgrade --force` + `sync` tail refreshes on every run. The harness's aim-9 check re-points from `postinstall-user.sh` to `emacs_configure`; the old emacs function dies with the postinstall pair (story 1 deletes the file — this story owns only the re-point and the new script).

**Decisions (maintainer, 2026-12-26, answering the plan's open questions):**
- The repo's convention changes to `#!/usr/bin/env bash` + `set -euo pipefail` — the env-bash cohort's header (already the root scripts' convention; the cohort is top-level logic, no dispatch tail). `emacs_configure` is born under it; scripts later stories rewrite are born under it too (noted on story 3).
- The workspace clone destination employs `${WORKSPACE}` with a fallback: `${WORKSPACE:=${HOME}/workspace}` — and other scripts employ a fallback too (`bin/git_switch` is the only live `${WORKSPACE}` consumer without one; `postinstall-user.sh`'s unfallbacked reads die with the file in story 1).

</frozen-after-approval>

## Implementation Notes

Why oneshot: one new script (~30 lines, mechanics given verbatim by the maintainer) plus a re-point of one harness check and a one-line fallback in `bin/git_switch` — two live files touched beyond the new script; no boot-chain edit (bashrc's PATH wiring already serves `~/.local/bin` at line 97).

Probes already settled (2026-12-26, do not re-probe): `doomemacs/core` live at 200; `doomemacs/doomemacs` 301-redirects *to* core; `frgomes/doom-config` live at 200 on https.

Repo conventions measured (2026-12-26): the env-bash cohort (`#!/usr/bin/env bash` + `set -euo pipefail`, top-level logic, no dispatch tail) already carries the root scripts (bashrc, test-vision.sh, direnv+mise.sh) plus bin/backup, bin/tagit, bin/filter_existing, bin/install_appman, bin/install_hf, and three sbin scripts — the maintainer's convention call codifies it; the dispatch tail belongs to the older `install_*` family only. `bashrc:63` exports `WORKSPACE="${WORKSPACE:=${HOME}/workspace}"`; the only live consumer without a fallback is `bin/git_switch` (:7-8). `postinstall-user.sh` (:85, :97) reads it unfallbacked but dies in story 1 — left alone.

XDG fallback design: story 3 (REQ-04) gives `direnv+mise.sh` ownership of the XDG defaults, but story 2 runs first — so `emacs_configure` carries its own `${XDG_CONFIG_HOME:=${HOME}/.config}` fallback, the boot chain's idempotent `:=` pattern (bashrc:63's own shape). Standalone-safe now; redundant-but-harmless once S3's defaults land (interactive shells already have the variable exported; `:=` no-ops). Same pattern for `${WORKSPACE}`.

Out-of-scope notes: `bin/rotate`'s `.desktop` removal and `bin/install_pulsar`'s comment-strip sit uncommitted in the tree as 5.1's advance guard — untouched here. T7.1's count: emacs_configure adds one to bin/'s total; the floor (≥150) holds.

Implementation receipts (2026-12-26): the first cold run under `env HOME=…` alone leaked into the real HOME — the tool shell inherits the KDE session's exported `XDG_CONFIG_HOME`/`WORKSPACE`, so `:=` kept them and every guard hit the maintainer's existing doom layout (the machine already runs exactly the layout the script produces: `~/.config/doom → ~/workspace/doom-config`, `~/.config/emacs`). The true bare-HOME test unsets both (`env -u XDG_CONFIG_HOME -u WORKSPACE HOME=…`): 4m52s, rc 0, everything self-contained under the cold HOME. Idempotent rerun rc 0; post-review guard cases (real dir, dangling link) verified — see the Review Triage Log. Harness light: 22/1/9, T0.2 the sole by-design FAIL, T9.1 PASS naming the new script. The first rerun's transient rc=2 (doom lock while sync warmed) did not recur across three subsequent runs.

## Plan Change Log

## Review Triage Log

Quick review, one lens, seven findings — six patched, one deferred:

- **F1+F7 (grouped, medium — the guard class) — patched.** `[[ -L ]]` missed two reachable states: a pre-existing real directory at a link path (the link nested inside it; the re-run then died "File exists" under `set -e` — verified by reasoning against `ln -s` semantics) and a dangling symlink (guard passed, tail ran through a dead link). Smallest fix: `[[ -e … ]] || ln -sfn …` — `-e` skips what is already present (a real config dir is one Doom reads itself as DOOMDIR), `ln -sfn` repairs stale/dangling links (the dbeaver precedent). Verified: valid-links rerun rc 0; real-dir case rc 0 with no nesting; dangling link repaired to `${WORKSPACE}/doom-config`, rc 0.
- **F2 (medium) — patched.** Doom resolves DOOMDIR from `~/.config/doom`/`~/.doom.d` literals and never reads `XDG_CONFIG_HOME` (reviewer fetched doom's `bin/doom`); a caller-set non-default config home would have put the config link where the tail never looks — silent degradation at rc 0. Fix: `DOOMDIR="${XDG_CONFIG_HOME}/doom"` prefixes both tail lines — doom's documented env var, following the link wherever it lands; equals doom's own default at the default config home.
- **F3 (defer) — deferred, not patched.** The refresh tail hard-requires `emacs` on PATH (doom exits 1 without it; under `set -e` the script dies after its clones succeed), while T9.2 leaves emacs presence an open "DECISION NEEDED". Real, but pre-existing and gated by that decision, not caused by this change — deferred-work entry added.
- **F4 (low) — patched.** "# clone this repository" misdescribed the doom-config clone from inside a bash-scripts script; the comment is not mechanics — corrected to "# clone the doom-config repository".
- **F5 (low) — patched.** Mixed URL schemes within one new script, and the doom-config `http://` form was the unprobed one (the settled probe recorded https 200); the legacy-http justification died with `postinstall-user.sh` in story 1. Both URLs now https.
- **F6 (low) — patched.** A shipped file cited the ticket tree's "story 3" — vocabulary with no referent outside `_bmad-output/`; the REQ-04 citation stays (install+'s REQ-id precedent).

What survived re-derivation (KEEP): the maintainer's mechanics verbatim — the `-d` clone guards, the clone-or-refresh shape, the `upgrade --force` + `sync` tail; the `:=` fallbacks; the env-bash-cohort header with top-level logic and no dispatch tail; T9.1's `-x`+grep re-point shape.

## Verification

**Commands:**
- `bash -n bin/emacs_configure` -- expected: clean syntax
- `HOME=/tmp/opencode/emacs-cold-home bin/emacs_configure` -- expected: rc 0; `${XDG_CONFIG_HOME}`-default resolves to `/tmp/opencode/emacs-cold-home/.config`; doom core clones under it; the doom-config clone + link land; the `doom` symlink lands in `~/.local/bin` (of the cold HOME); the refresh tail runs — first run clones, no crash on absent prior state
- `HOME=/tmp/opencode/emacs-cold-home bin/emacs_configure` (second run) -- expected: rc 0; no duplicate clones or links — the `-d`/`-L` guards hold; the tail refreshes again
- `grep -n "emacs_configure" test-vision.sh` -- expected: T9.1 names `emacs_configure`, no `postinstall-user.sh` in the T9 block
- `./test-vision.sh` -- expected: light run, no FAIL beyond T0.2 (the by-design maintainer-HOME check); T9.1 passes

**Manual checks:**
- Read the new script against the maintainer's definition: every guard, clone URL, link target, and the refresh tail present; only the open questions' answers (conventions, `${WORKSPACE}`) differ from verbatim.
