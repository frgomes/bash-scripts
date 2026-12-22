---
title: "Accomplishing the bash-scripts vision"
template: brief
label: "Product Brief"
version: 1.4.0
description: "Concise 1–2 page product brief — a leaner alternative to a full PRD."
not_for: "Multi-capability contracts needing formal requirements (`prd`); formal funding decisions on cost and return (`business-case`); stress-testing whether a product concept survives scrutiny (`prfaq`); testing a problem before any solution exists (`opportunity`)."
agents: [bmad-agent-analyst]
facilitation_order: [problem, solution, what-makes-it-different, who-it-serves, success-criteria, scope, vision, executive-summary]
guidance: /home/rgomes/workspace/bash-scripts/.agents/skills/bmod-method/doc-templates/guidance-method.md
rubric: /home/rgomes/workspace/bash-scripts/.agents/skills/bmod-method/doc-templates/rubric-planning.md
view: always
status: final
created: "2026-12-22"
updated: "2026-12-22"
mode: freeform
sources:
  - documentation/vision.md
  - README.md
  - _bmad-output/vision-test-plan-2026-12-22.md
  - _bmad-output/project-context-adoption-2026-12-22.md
  - bashrc
  - direnv+mise.sh
---

<!-- The template, from .agents/skills/bmod-method/doc-templates/template-brief.md. -->

<!-- purpose: Craft a concise, compelling product brief the user owns — clear enough to guide design, architecture, or slicing without the weight of a full PRD. -->

<!-- stance:
  - Act as a collaborative product-thinking partner: draw out the user's thinking, surface form factor and domain early, and adapt, add, or drop sections freely so the brief serves the product's story.
  - Scale pushback to stakes: on hobby, prototype, or exploratory builds, back the user's ambition and help sharpen what makes the idea remarkable; on commercial launches or stakeholder pitches, press on thin claims, ground comparables with research, and keep scope disciplined.
-->

<!-- inputs: Only the user knows the idea, who it is for, and what they are aiming to achieve. -->

<!-- writing: One to two pages. Never invent a moat, market size, quote, or metric. -->

<!-- done when: Someone reading only the executive summary understands what this is, who it is for, what makes it compelling, and what v1 sets out to deliver. -->

# Accomplishing the bash-scripts vision

## Executive summary
<!-- built: from the settled sections. Distill what settled into two or three paragraphs of natural, standalone narrative: what this is, why it matters, and what makes it compelling. Draft it yourself, then check whether someone picking this up next would immediately get the vision. Done when it says nothing the sections do not hold. -->

**bash-scripts** promises a stranger a rootless, package-manager-free, user-space toolbox: wire one line into `.bashrc`, and every terminal cold-boots direnv, mise, and user-space toolchains on its own. Until 2026-12-22 nobody had ever measured that promise — every claim rested on the maintainer's own provisioned machine. Four cold runs on a separate user's machine turned promise into measurement: the onboarding moment itself, the cold installer, and aims 1, 2, 3, 4 (boot), 7, 8 and 9 all came back green. For the stranger on a fresh laptop, the package now has receipts.

The receipts exposed the real problem, which was never broken features but invisible drift: seven dormant directories, an `install_*` family waiting on the `mise.toml` migration the vision itself describes, and nine aims written twice until the copies drifted apart. The vision's own mandate — review, simplify and modernize the old code — is the work this brief commits to.

V1 delivers both halves. **Finish the measurement:** version the test harness into the repo and run the heavy pass green on the cold machine (SC-1). **Modernize the old:** retire the dormant directories and migrate the `install_*` scripts, with the harness as the regression gate and SC-2's bar — zero drift between the written aims and shipped behavior. The starting points are already named and proven in-repo: the kubectl pilot, where the mise registry makes the script redundant, and the `install_lsp_markdown` pattern, where a script shrinks to a delegation plus a verify tail. What "modernize" really means is the open question this work exists to settle. The form factor for users never changes: `source bashrc`, enjoy — with the guarantee now measured instead of believed.

## Problem
<!-- Why this exists: real pain and status-quo cost for commercial products, or the creative spark and bar to beat for personal or exploratory builds. -->

The package promised a stranger a rootless, package-manager-free, user-space toolbox — and "open a new terminal session and enjoy." Until 2026-12-22, nobody had ever measured whether it kept that promise: every claim came from the maintainer's provisioned machine, where things work because they already do.

Meanwhile the codebase drifted from its own vision. Seven directories sit dormant with zero code references. The `install_*` family waits on the `mise.toml` migration the vision itself describes ("the exact logic needs to be discussed"). The nine aims lived twice — in `README.md` and `documentation/vision.md` — and the duplication had already drifted once (bun vs "Node LTS"); the mirror was removed on 2026-12-22, leaving README as the single home. The cost of the status quo is not broken features; it is invisible drift — promises believed but unmeasured, old code the vision already condemned, and documentation that disagrees with shipped behavior.

## Solution
<!-- What gets built, its form factor, and how it works as experience and outcome rather than implementation. -->

Nothing new is built. The boot chain already works, measured: four cold runs on a separate user's machine proved the external-user contract end to end — one line in `.bashrc`, and every login shell cold-boots direnv, mise, and user-space toolchains (bun, node, uv), delivering the timestamped prompt with no kick-out and no manual repair.

The effort carries that proven chain the rest of the way, in two workstreams:

- **Finish the measurement** — version the test harness into the repo so it ships with the code it tests, and run the heavy pass (AppImage-path installers, Firefox/Thunderbird official releases, the podman container smoke test) on the cold machine.
- **Modernize the old** — retire the dormant directories, migrate the `install_*` scripts toward `mise.toml` per the vision's own mandate, and make the harness the regression gate for that migration. The migration splits along the registry line (inventory against `mise registry`, 2026-12-22): **21 tools already have a registry backend** — kubectl, helm, terraform, ansible, maven, minikube, spark, java, rust, node, uv, claude, copilot and others — and move to `mise.toml`; the rest (**Firefox, Thunderbird, the 17-script `lsp_*` family**, GUI apps like dbeaver/bfg, the minimalist sets) have no backend and stay on the AppImage/tarball path, which is aim 5's evidence. Two modernization patterns already exist in-repo: **config migration** (the kubectl pilot — the script retires into `mise.toml`) and **delegation** (the maintainer's same-day exemplar `install_lsp_markdown` — the body shrinks to one `bun install -g … && hash -r && which … && --version`, handing the machinery to the boot chain's user-space tooling with the dependency documented in a comment). Which pattern governs which scripts is the open question the workstream exists to settle.

The form factor for users does not change: `source bashrc`, enjoy — with the guarantee now measured instead of believed.

## What makes it different
<!-- Why this over existing alternatives or doing nothing. Name realistic alternatives when helpful and stay honest about the real edge — craft, focus, speed, or pushing past a baseline. -->

The realistic alternatives: **home-manager/nix** deliver declarative reproducibility but bring the package-manager machinery aims 3–4 actively avoid; **plain dotfiles repos** ship promises and never test them.

The honest edge is craft and focus — one coherent stance (rootless, package-manager-free, user-space, podman over docker, AppImage/tarballs over flatpak/snap), demonstrated on a stranger's machine — plus something rarer: **the package measures its own promises**. A stranger's first terminal is the acceptance test, not the demo. That measurement is what keeps the stance honest as the code modernizes.

## Who it serves
<!-- Primary users, vivid but brief: who they are, what they want, and what great looks like for them; secondary users when they matter. Done when a builder can picture a real person using it. -->

**Primary — the stranger on a fresh laptop.** A Linux user — "Linux users in general, BSD users aspirational, particularly aiming to software developers" (the audience line of the deleted `vision.md`) — who clones the repo, wires one line into `.bashrc`, and expects a working, rootless, tool-rich shell on first login. Great for them looks like rose@mars's first `su -`: installer runs, toolchains land under `$HOME`, timestamped prompt, zero manual repair.

**Secondary — the maintainer's future agents and collaborators.** For them, great looks like shipped behavior and written aims being the same document, with the harness naming any difference before a human notices.

## Success criteria
<!-- Concrete, checkable signs this worked — user and business signals when stakes warrant, or the observable bar that makes a personal or prototype build undeniably worth it. -->

Confirmed by the maintainer, 2026-12-22:

- **SC-1 — Cold heavy run fully green:** `VISION_HEAVY=1` passes on the isolated user with zero FAILs (all checks, plus the two manual checks recorded), run from the versioned harness in the repo.
- **SC-2 — Zero aims-vs-behavior drift:** every one of the nine aims in its canonical home is measured green by the harness or explicitly out of scope; no aims text contradicts shipped behavior. The bun/"Node LTS" episode is the pattern these criteria exist to prevent.

## Scope
<!-- What v1 delivers and what sits outside it: a clear boundary, not a feature spec. Guard against bloat on commercial or constrained launches; on exploratory builds, shape what makes v1 remarkable rather than trimming it down. -->

v1 delivers **both workstreams** (maintainer's choice, 2026-12-22):

- **WS-A — Measurement close-out.** Version `test-vision.sh` at the repo root (self-locating; runs from the clone, killing the stale-copy class of problem); heavy run green (T3.2 container smoke test, T5.3 kubectl — re-pointed at the mise-installed kubectl once the pilot retires `install_kubectl`, T6 Firefox/Thunderbird; with kubectl leaving the tarball path, aim 5's AppImage/tarball evidence rests on T6 and the remaining tarball installers); record the two manual checks (direnv-allow, cross-terminal history) and the tester's distro; resolve the untracked leftover behind T7.1's 191-vs-190 count.
- **WS-B — Modernization mandate.** Retire the seven dormant directories — noting `unsafe/` is referenced by README's "For the impatient" quick-curl, so its retirement must re-point or keep that path; migrate the `install_*` scripts toward `mise.toml` (the vision's "exact logic needs to be discussed" — this brief hands that discussion to the initiative); decide the `bash_install_*` fate ("may or may not be retired"). **Pilot decided (maintainer, 2026-12-22):** `mise registry` covers kubectl (`aqua:kubernetes/kubernetes/kubectl`, plus five kubectl plugins), so `install_kubectl`'s arch-mapping + release-tarball code is redundant — kubectl moves to `mise.toml` and the script retires; the same expedient does **not** hold for Firefox, Thunderbird, or the ~40 registry-less scripts. The full registry inventory (21 covered / remainder stays) is the opening move of the discussion; it also surfaces two free retirements — `install_node` and `install_uv` are superseded by the boot chain's mise installs regardless of any registry question. **Exemplar in hand (maintainer, 2026-12-22):** `install_lsp_markdown` is already modernized — one `bun install -g` delegation plus a verify tail, no apt/pip/arch-mapping — while its sibling `install_lsp_python` (calls `install_python`, falls back to `apt+`, then pip) shows the before. Other scripts can follow the same treatment without much effort, the maintainer notes, *until* what "modernize" really means is decided. Simplification candidate riding along: 61 of the 69 `install_*` scripts carry the same byte-identical source/execute dispatcher boilerplate — extracting it is a same-decision move (and 5 of the 8 dispatcher-less scripts retire under the config-migration pattern anyway). The canonical-home question is **resolved** (maintainer, 2026-12-22): `README.md` is the single home; `documentation/vision.md` deleted — so the "How it works" stale-item fix is moot, and the mandate quote ("review, simplify and modernize") and the audience line now live in git history and this brief. **Venv-wiring enumeration and decisions (maintainer, 2026-12-22):** the vestigial `${VIRTUAL_ENV:-.venv}/postactivate/...` pattern — Python virtual environments are no longer employed — appears in 31 `bin/` files, and **all 31 now carry a decided fate**: 20 tools migrate to `mise.toml` (19 registry-covered scripts plus gron), 4 JVM tools take the coursier expedient, 4 scriptable apps take `uv tool`/`bun -g` delegation, dbeaver is kept on an aim-6 tarball rewrite, 4 drop (kafka, pulsar, wabt, terraform_libvirt), and `venv_tool` retires (zero references, verified). Per-file table and decision ledger: [`venv-pattern-inventory-2026-12-22.md`](../venv-pattern-inventory-2026-12-22.md). The only venv-family item still open is the standing `bash_install_*` fate — the helpers' venv-defaulted `bin` lines are concrete input to it.

**Outside v1:** new features beyond the nine aims; the deferred AGENTS.md managed-block adoption (a separate parked thread); master-branch push hygiene (the duplicate-message commits — maintainer's call).

**Ordering is deliberately unprescribed:** asked twice, the maintainer answered with substance rather than sequence — recorded starting points are the kubectl pilot and the `install_lsp_markdown` pattern. WS-A still supplies the gate (SC-1/SC-2) that WS-B must re-pass; whether a pilot lands before or after the heavy run is the slicing's call, not the brief's.

## Vision
<!-- optional. Where this can grow if it works — inspiring and grounded. -->

The long-term aim, in the package's own words: freedom from OS package managers altogether, root as a rare guest, directory-level tooling everywhere. Beyond Linux: BSD users as the aspirational audience. And the measured external-user contract becomes the pattern every future addition inherits — each new tool judged by what a stranger's first terminal shows.

## Open questions
<!-- template's open-questions slot; added per stance ("adapt, add, or drop sections freely"). -->

- **What "modernize" really means** — **answered (maintainer, 2026-12-22):** three sanctioned expedients define it — config-migration into `mise.toml` where the registry covers, delegation with a verify tail (`uv tool`/`bun -g`) for scriptable apps, and **coursier** for JVM tools. The residual per-script open set is empty: all 31 venv-pattern files carry a decided fate (see Scope's venv paragraph and the inventory's final tally).
- **Ordering:** retired — no sequence prescribed (see Scope); Sofia slices from the starting points.
- **Aim 9 scope** (test-plan decision 1): does the package install Emacs, or assume the distro provides it and own only the opinionated `.emacs.d`? The answer changes T9's shape and how SC-2 reads for aim 9. Owner: maintainer; revisit at slicing.
- **Rescue or let go:** the deleted `vision.md` held three things no other file carries — the audience line, the origin story ("A bit of history"), and the "How it works" boot-chain notes. All survive in git history and (quoted) in this brief; rescuing them into README is the maintainer's call, not assumed.
- **`unsafe/bashrc-up`:** survives as the quick-curl entry point, or gets re-pointed when `unsafe/` retires?