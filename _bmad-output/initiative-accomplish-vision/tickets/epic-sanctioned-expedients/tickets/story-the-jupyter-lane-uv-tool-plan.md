---
title: 'Story 3.2 — the jupyter lane: uv tool delegation'
type: feature
ticket: '2'
created: '2026-12-24'
status: done
baseline_revision: 'b43283a809c504987a007fbf7971598f4b5d107e'
route: oneshot
route_source: auto
risk: medium
review: quick
review_source: pinned
lenses_ran: ["quick"]
review_loop_iteration: 0
context:
  - bin/install_jupyter
  - bin/install_lsp_markdown
  - test-vision.sh
  - _bmad-output/venv-pattern-inventory-2026-12-22.md
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-03 / INV-1, INV-2, INV-3 / OKR-2

**Problem:** `bin/install_jupyter` still carries its venv-era wiring — the apt/ensurepip/pip chain, the dead SCALA_MAJOR, the postactivate ALMOND_VERSION export, a baked-in 0.14.1 fallback pin behind a dead `latest` probe — while JupyterLab, the new jupyter, installs with the maintainer's one command on `uv` and proves itself with the exemplar verify tail. The lane needs no `cs` and no almond kernel (maintainer, post-build).

**Approach:** Rewrite `install_jupyter` as the exemplar's shape verbatim: `uv tool install jupyterlab --with pip` with the verify tail (`hash -r`, resolve `jupyter-lab`, print its version) as the function's final statement — fatal, per `install_lsp_markdown`. The venv-era wiring and the cs/almond leg die.

</frozen-after-approval>

## Implementation Notes

Oneshot: one file, roughly fifty lines changed, well under the full-route threshold; the change is mechanical against two recorded exemplars (`install_lsp_markdown` for the delegation tail, `install_ammonite` for the cs shape).

Resolutions from the repository, recorded because the ticket's literals disagree with observed reality:

- **kernels/almond → kernels/scala.** The leaf's REQ-04 parenthetical names `~/.local/share/jupyter/kernels/almond`; two cold runs on this machine (pinned 0.14.1 and bare) both register `kernels/scala`, whose kernel.json carries `"display_name": "Scala"`, `"language": "scala"`. The leaf's Description, the epic's REQ-04, and the epic's Done-when all say "its kernelspec directory" without a name — the intent is the directory the kernel registers, and the parenthetical is a stale guess. The tail checks `kernels/scala`.
- **No baked-in pin.** The current `${latest:-0.14.1}` fallback (behind a commented-out curl probe) contradicts the lane's settled version discipline (`$1` + `<TOOL>_VERSION` → explicit pin; neither → float). The rewrite copies `install_ammonite`'s spec shape: bare `almond` floats, `almond:${version}` pins — the bare form cold-proven rc=0.
- **The scaffolding dies with the wiring.** The worker/logger/log-file machinery, the `##XXX` nbextensions fossils, and the `jupyter kernelspec list` tail (bare `jupyter` is unlinked under `uv tool` — the leaf's receipts; that tail is the errno=127 the 3.1 re-point exposed) exist to serve the pip chain. The rewrite collapses to the lane's single-public-function shape — `install_ammonite` as the golden exemplar — which the epic's Done-when ("small enough to review in one sitting") and the five siblings all carry.
- **uv rides the boot chain.** The global mise config carries `[tools] uv = "latest"` — no `install+` for the jupyter leg. `~/.local/bin` (uv's tool bin directory) is on PATH (probe: position 13), so `hash -r && command -v jupyter-lab` resolves post-install.

- **Renegotiation (2026-12-24, maintainer, mid-review):** "JupyterLab is the new version of Jupyter ... You just need `uv` to install JupyterLab. You do not need `cs`. You do not need `almond`." The almond leg — the hardened guard, the ensure block, `cs launch --fork almond[:<version>]`, the kernelspec tail — dies; `install_jupyter` becomes the exemplar's shape verbatim: the one command + the verify tail as the function's final statement (fatal — the exemplar's contract; the pre-cue diff's non-final `&&` chain that lens finding F1 flagged is gone). The resolutions above governed the leg the cue removed — they stand as history. The leaf's REQ-04, the container's REQ-04/S2-row/Done-when, tickets.toml, and both files' titles and slugs follow (slug follows title). Re-verified: `bash -n` clean; cold run rc=0 with `jupyter-lab` resolving and printing 4.7.0, no `mise.toml` written, the re-run idempotent ("already installed"); harness re-passes light 23/1/8 + heavy 31/1/5, T7.1 = 166, T0.2 the sole FAIL.

## Plan Change Log

- 2026-12-24 (main session; maintainer cue mid-review — renegotiation): the almond leg leaves the lane (JupyterLab is the new jupyter; only `uv` is needed). Amended: the frozen block's Traces (REQ-04 drops), Problem, and Approach; the script (the exemplar's shape verbatim); Verification (the pinned-run, kernelspec, and toml assertions gone — the script no longer populates one); leaf/container/tickets.toml sync (REQ-04 dropped post-build; the leaf's cell-3 reference retired with the leg); leaf + plan renamed (slug follows title). Known-bad state avoided: a script carrying a dead cs leg and a title naming a kernel the lane no longer installs. KEEP: the one-command + verify-tail shape as the function's final statement; the boot-chain comment documenting uv's provisioning.

## Review Triage Log

- Quick lens (pinned; run on the pre-renegotiation diff) — 4 findings, all superseded by the mid-review renegotiation (the maintainer's cue removed the leg they each judged):
  - F1 (the verify tail not fatal — the `&&` chain was a non-final statement, so a failed `uv tool install`/`hash -r`/`command -v` was swallowed while only `jupyter-lab --version`'s failure aborted): real against the built diff; the renegotiation makes the chain the function's final statement — the exemplar's fatal contract. Superseded.
  - F2 (bare `almond` where the leaf's REQ-04 names `almond:<version>`): the tension was the stale leaf literal against the lane's version discipline; REQ-04 and the leg drop with the cue. Superseded.
  - F3 (`kernels/scala` against the leaf's `kernels/almond` parenthetical): the tail dies with the leg. Superseded.
  - F4 (the retained `mkdir -p` deviating from the declared golden `install_ammonite`): the ensure block dies with the leg. Superseded.
  - No second lens pass: the renegotiated script is the exemplar's shape verbatim (a removal toward it), matching the house pattern of cue-driven post-review changes (3.1's ensure fix and jupyter re-point likewise went un-re-reviewed).

## Verification

**Commands:**
- `bash -n bin/install_jupyter` -- expected: syntax clean
- cold-directory run (fresh dir, activated shell): `bin/install_jupyter` -- expected: rc=0; `jupyter-lab` resolves and prints 4.x; the script writes no `mise.toml` (the lane no longer populates one); the re-run is idempotent
- `./test-vision.sh` and `VISION_HEAVY=1 ./test-vision.sh` -- expected: light 23/1/8, heavy 31/1/5; T7.1 = 166 (the rewrite is in place — no count change); T0.2 the sole FAIL
