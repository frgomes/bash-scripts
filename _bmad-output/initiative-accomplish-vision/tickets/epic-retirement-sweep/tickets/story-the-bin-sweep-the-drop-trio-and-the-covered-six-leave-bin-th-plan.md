---
title: 'The bin/ sweep: the drop trio and the covered six leave bin/; the registry keeps serving'
type: chore
ticket: 1
created: '2026-12-25'
status: built
baseline_revision: '2d7b487c92ad889e682b97d99a627a4c0ea77a4c'
route: oneshot
route_source: auto
risk: low
review: quick
review_source: pinned
lenses_ran: [quick]
review_loop_iteration: 0
context: [bin/install_wabt, bin/install_terraform_libvirt, bin/bash_install_zip, bin/install_ansible, bin/install_claude, bin/install_copilot, bin/install_headscale, bin/install_minikube, bin/install_uv, bin/install+, test-vision.sh, _bmad-output/venv-pattern-inventory-2026-12-22.md]
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-01, REQ-02, INV-1, INV-2, INV-3, OKR-2

**Problem:** `bin/` still vouches for nine tools the vision already condemned — the drop trio (`install_wabt`, `install_terraform_libvirt`, with `bash_install_zip` dying with its last caller; `venv_tool` already gone) and the covered six (`install_ansible`, `install_claude`, `install_copilot`, `install_headscale`, `install_minikube`, `install_uv`), every one a `mise ls-remote` hit on mars, so `install+ <tool>` reaches each without the repo's vouching. headscale's sudo-and-apt INV-3 outlier and ansible's dead-venv pip wiring are bin/'s last vestigial outliers.

**Approach:** Delete the nine files; prove zero dangling references across the shipped tree; prove registry reachability for the five via `install+` (Cell 1 — the registry path needs no `bin/` script); re-pass the harness light (T7.1 166 → 157 against the ≥150 floor).

</frozen-after-approval>

## Implementation Notes

Oneshot route: nine mechanical deletions — 405 lines gone, zero code added, zero code edited (`git rm`). The investigation settled every fact before writing (sole `bash_install_zip` caller `install_terraform_libvirt:45`; `install+` Cell 1 registry path at `:282-298` needs no script; zero external references to the nine basenames; the only cross-reference among them is terraform_libvirt→zip; `test-vision.sh` deletion-safe). No design space remains. The diff's only addition is this plan file — the story's build record, committed with the deletions.

Verification surprises (all resolved): the dangling-reference grep's first rc=2 was a shell-pipe artifact — a clean re-run gives rc=1 (zero hits). `mise ls-remote` with no argument errors (it takes TOOL@VERSION); the catalog `install+` actually reads is `mise registry` (`bin/install+:216`), and all five tools hit there with their full backend lists — ansible→`pypi:ansible`, claude→`aqua:anthropics/claude-code http:claude`, copilot→`aqua:github/copilot-cli github:github/copilot-cli npm:@github/copilot`, headscale→`aqua:juanfont/headscale`, minikube→`aqua:kubernetes/minikube` (the Cell-1 record message prints the full backend remainder, `bin/install+:111,117-118`). Process-model proof: `bin/install+ headscale` from a foreign cwd (`/tmp/opencode/e4-scratch`) fired Cell 1 — "mise registry (aqua:juanfont/headscale); recording headscale" — wrote `mise.toml` + `.envrc`, rc=0, no `bin/` script involved. Harness light: 22 pass / 1 fail / 9 skip; T7.1 reads 157 and passes ≥150; the sole FAIL is T0.2 (maintainer's HOME — by design, pre-existing).

## Plan Change Log

## Review Triage Log

- Stale Verification command (`mise ls-remote | grep …` cannot run; unanchored substring grep also noisy) — **real, medium; patched.** The Implementation Notes had already settled the fact (`mise registry` is the catalog, `bin/install+:216`); the Verification section never carried the corrected command. Replaced with the `mise registry | awk` exact-name probe plus the full five-line evidence.
- "Zero added" vs the diff adding the 47-line plan file; deletions staged while the plan is untracked — **real, low; patched.** The claim is now scoped to code ("zero code added, zero code edited"); the plan is named as the diff's only addition and committed with the deletions, reconciling the staging halves.
- Backend attribution shorthand (claude/copilot carry multiple backends; `__install+_record` prints the full remainder at `bin/install+:111,117-118`) — **real, low; patched.** Notes now carry each tool's full backend list.
- Fragile recipe (`$OLDPWD` unset in a fresh subshell degrades to `/bin/install+`) — **real, low; patched.** Recipe now uses `"$(git rev-parse --show-toplevel)/bin/install+"`, cwd-independent per the story's "from any directory".

Nothing deferred: all four findings were caused or exposed by this change and fixed with simple corrections.

## Verification

**Commands:**
- `ls bin/install_wabt bin/install_terraform_libvirt bin/bash_install_zip bin/install_ansible bin/install_claude bin/install_copilot bin/install_headscale bin/install_minikube bin/install_uv` -- expected: nine "No such file or directory"
- `grep -rnwE "install_wabt|install_terraform_libvirt|bash_install_zip|install_ansible|install_claude|install_copilot|install_headscale|install_minikube|install_uv|venv_tool" bashrc bin sbin test-vision.sh README.md` -- expected: zero hits (basenames, not bare tool names — the tool-context `claude`/`copilot`/`uv` hits in `bmad_install`, `direnv+mise.sh`, T1.2, and README's version demo are not references to the scripts)
- `mise registry | awk '$1 == "ansible" || $1 == "claude" || $1 == "copilot" || $1 == "headscale" || $1 == "minikube"'` -- expected: a catalog line for each of the five (the catalog `install+` reads at `bin/install+:216`; bare `mise ls-remote` takes TOOL@VERSION, not the catalog). Verified on this machine 2026-12-25: ansible→`pypi:ansible`, claude→`aqua:anthropics/claude-code http:claude`, copilot→`aqua:github/copilot-cli github:github/copilot-cli npm:@github/copilot`, headscale→`aqua:juanfont/headscale`, minikube→`aqua:kubernetes/minikube`
- `"$(git rev-parse --show-toplevel)/bin/install+" headscale` from a foreign cwd (e.g. `/tmp/opencode/e4-scratch`; the absolute path keeps the recipe cwd-independent, matching the story's "from any directory") -- expected: Cell 1's registry path fires; `mise use` records the tool; no `bin/` script involved
- `./test-vision.sh` -- expected: light re-pass; T7.1 reads 157 and passes ≥150; T0.2 remains the sole by-design FAIL; no new FAIL
