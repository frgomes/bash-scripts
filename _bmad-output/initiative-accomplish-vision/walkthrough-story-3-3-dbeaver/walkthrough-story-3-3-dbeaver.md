# Walkthrough: story 3.3 — the dbeaver tarball rewrite

Target: the pending story-3.3 build — `bin/install_dbeaver` rewritten on the
settled tarball convention, plus its plan and memlog records (three uncommitted
files at baseline `2251c93`).

A block is done only when you say it is. Current block: **1**.

- [ ] **Block 1 — Intent** (current)
- [ ] **Block 2 — Broad strokes**
- [ ] **Block 3 — Version resolution: pin or float**
- [ ] **Block 4 — Artifact selection: one uname-driven choice**
- [ ] **Block 5 — Install mechanics: download, swap, serve, verify**
- [ ] **Block 6 — What died: the venv-era wiring**
- [ ] **Block 7 — Periphery: records and proofs**

## Block 1 — Intent

> **Traces:** REQ-05, REQ-09 / INV-1, INV-2, INV-3 / OKR-2
>
> **Problem:** `bin/install_dbeaver` still carries its venv-era wiring — the apt+ curl guard, a baked-in 21.3.5 fallback pin behind the `releases/latest` probe, the dead `linux.gtk.x86_64-nojdk` URL construction (the nojdk variant 404s; macos 404s the same way), the `bash_install_tar` call into `${VIRTUAL_ENV:-.venv}/bin`, and the postactivate DBEAVER_HOME/TOOLS_HOME exports — while the settled tarball convention says dbeaver installs from its GitHub Releases tarball under `~/.local/share/`, served by a `~/.local/bin/dbeaver` symlink, with an optional version argument that pins or floats.
>
> **Approach:** Rewrite `install_dbeaver` on the settled convention, keeping the house tail: GitHub Releases source; `$1` paired with `DBEAVER_VERSION` (explicit = tag pin; `latest`/no argument = float via the `releases/latest` redirect; no baked-in pin); one artifact selection from `uname -s` + `uname -m` → `dbeaver-ce-<version>-linux-{x86_64,aarch64}.tar.gz`, the old script's error-branch shape taking the rest (macos ships dmg — outside the convention — so the error branch takes it); mktemp download, clean unpack landing `~/.local/share/dbeaver/`, `ln -sfn` to `~/.local/bin/dbeaver`, verify tail resolving. Then prove the closing state (no venv or apt code in any epic-rewritten script; arch-selection in this lane alone) and re-pass the harness.

Source: the story-3.3 plan's frozen Intent ([plan](../tickets/epic-sanctioned-expedients/tickets/story-the-aim-6-tarball-path-and-closing-state-plan.md)), verbatim — it distills the maintainer's implementation brief on the [leaf's Notes](../tickets/epic-sanctioned-expedients/tickets/story-the-aim-6-tarball-path-and-closing-state.md).

## Block 2 — Broad strokes

Open these in order and the mechanism is understandable without reading anything else:

1. [bin/install_dbeaver:3](../../bin/install_dbeaver) — the rewritten installer: one function walking version resolution → artifact selection → download → clean-swap unpack → symlink → verify.
2. [bin/install_dbeaver:69](../../bin/install_dbeaver) — the house tail (the `__` dispatcher and the source/execute branch), kept verbatim from the old script; every bin/ script carries it.
3. [The plan](../tickets/epic-sanctioned-expedients/tickets/story-the-aim-6-tarball-path-and-closing-state-plan.md) — the build's record: frozen intent, the seven implementation decisions, the review triage, the change log; status `built`.
4. [bin/install_minikube](../../bin/install_minikube) — the mechanics precedent the body follows (release probe, mktemp + trap, `ln -sfn`): the repo's live pattern-bearer, recorded in the cell-4 run.
5. [The memlog event](../tickets/epic-sanctioned-expedients/.memlog.md) — the epic's record of the build, its proofs, and the review outcome.

## Block 3 — Version resolution: pin or float

An explicit version — the `$1` argument, falling back to `DBEAVER_VERSION` — pins a release tag; `latest` or no argument floats. The float resolves the tag by following the `releases/latest` redirect and reading the effective URL, because the asset name embeds the version and `releases/latest/download/…` cannot work. A probe that yields nothing (or `latest` itself, an unresolved 404) is a visible error — no baked-in pin replaces the dead 21.3.5 fallback.

- [bin/install_dbeaver:14](../../bin/install_dbeaver) — the `latest` URL local (the old script's shape, restored by the review patch).
- [bin/install_dbeaver:34](../../bin/install_dbeaver) — the pairing, the probe, the guard; [line 41](../../bin/install_dbeaver) names the resolved version ("the script names the version it installs").

Proofs: float, `latest`, pinned `26.3.1`, and the env var all rc=0 with the version named; the pinned-404 (`9.9.9`) exits rc=22.

## Block 4 — Artifact selection: one uname-driven choice

One choice, two steps: software platform first (linux only — macos ships dmg, outside the tarball convention), then hardware (x86_64/aarch64 map to the release's `.tar.gz` artifact token). The old script's two case chains and their error wording are the shape's precedent, and the `osarch`/`hwarch` locals are the old script's own names — restored by the review patch so the error branches echo the lowercased platform.

- [bin/install_dbeaver:16](../../bin/install_dbeaver) — the selection and both error branches; [line 43](../../bin/install_dbeaver) — the token becomes the file name and URL.

Proofs: `uname` shims print `darwin`/`riscv64` errors at rc=1; this machine selects `dbeaver-ce-26.3.1-linux-x86_64.tar.gz`; the deb/rpm/dmg/exe/zip formats are never taken.

## Block 5 — Install mechanics: download, swap, serve, verify

Download into a mktemp dir, clean-swap unpack (the app dir is removed first so a float re-run replaces instead of merging stale-version files; workspace data lives in `DBeaverData`, a different directory), `ln -sfn` the launcher into `~/.local/bin` (on PATH via the boot chain), then the exemplar's fatal verify tail — `hash -r`, resolve, `--version` (the belt, proven live). The cleanup carries the build's one surprise: the dispatcher runs the function in a pipeline subshell whose exit never fires a bare EXIT trap — a minimal mechanism test leaked seven 136 MB tarballs before the fix — so the trap is `EXIT ERR` (failure paths) plus an explicit rm after the tar (success paths).

- [bin/install_dbeaver:48](../../bin/install_dbeaver) — the mktemp dir, the trap, and the comment recording the finding; [line 55](../../bin/install_dbeaver) — the download; [line 60](../../bin/install_dbeaver) — the clean-swap ordering (a failed download leaves the current install intact — the swap rides after it; a tar failure after the swap is the narrow window, healed by a re-run); [line 65](../../bin/install_dbeaver) — the symlink and the fatal tail.

Proofs: zero tmp-dir leaks post-patch (success and 404 runs); idempotent re-runs; the tail prints the symlink path and `DBeaver 26.3.1.202612201820`.

## Block 6 — What died: the venv-era wiring

The venv-era wiring is gone wholesale: the apt+ curl guard (INV-3 — no package manager), the 21.3.5 fallback pin, the `linux.gtk.x86_64-nojdk` URL construction (the nojdk variant 404s), the `bash_install_tar` call (pulsar is now its last caller), the postactivate `DBEAVER_HOME`/`TOOLS_HOME` exports, and the `${VIRTUAL_ENV:-.venv}/bin` target. Against the [firefox](../../bin/install_firefox)/thunderbird exemplars the divergence is by design: `~/.local/bin`, not `~/bin`; no script-written `.desktop` — the tarball ships its own inside the app dir.

The old file is one `git show` away (baseline `2251c93` — `git show 2251c93:bin/install_dbeaver`); the closing-state proof greps live in the plan's Verification section.

Proofs: no venv or apt code across the seven epic-rewritten scripts; arch-selection in install_dbeaver alone.

## Block 7 — Periphery: records and proofs

- [The plan](../tickets/epic-sanctioned-expedients/tickets/story-the-aim-6-tarball-path-and-closing-state-plan.md) — frozen intent, the seven build decisions, the review triage (five findings: three patched, two false), the change log; status `built`.
- [The memlog](../tickets/epic-sanctioned-expedients/.memlog.md) — the build event with the full proof list.
- [The leaf](../tickets/epic-sanctioned-expedients/tickets/story-the-aim-6-tarball-path-and-closing-state.md) — its Notes carry the implementation brief; its Verification table is the acceptance record.
- [test-vision.sh](../../test-vision.sh) — untouched; T7.1 = 166 (the rewrite is in place), light 23/1/8 + heavy 31/1/5 post-patch, T0.2 the sole by-design FAIL. The maintainer's cold-user re-pass (the story's hitl) stands open.
