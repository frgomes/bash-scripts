---
tracker_id: ""
type: epic
title: "Retirement sweep — drops, the venv era, dormant directories, boilerplate"
parent: "initiative-accomplish-vision"
covers: ["CAP-4"]
okrs: ["OKR-2"]
invariants: ["INV-1", "INV-2", "INV-3"]
sources:
  - _bmad-output/venv-pattern-inventory-2026-12-22.md
  - _bmad-output/brief-vision/brief-vision.md
  - README.md
companions: []
after: ["epic-measured-baseline", "epic-mise-migration", "epic-sanctioned-expedients"]
refined: false
risk: low
---

# Retirement sweep

## Description

The dropped apps (wabt, terraform_libvirt — pulsar and kafka deferred to the kubernetes-applications category, 2026-12-24) and the venv era itself (`venv_tool`) go; the seven dormant directories retire, with the `unsafe/` quick-curl path re-pointed to the root `bashrc-up` per its decision; the duplicated dispatcher boilerplate across 61 `install_*` scripts collapses into one helper once the `bash_install_*` fate is decided; and README — the canonical home of the nine aims — agrees with all of it, including the rescue-or-let-go call on the deleted `vision.md` content.

## Outcome

The repo stops carrying code the vision already condemned: a stranger browsing `bin/` sees only installers that earn their place, and the documentation tells the truth about what ships.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Stories |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-2 (brief SC-2) | Zero aims-vs-behavior drift across the nine aims | bun/"Node LTS" drift episode; aims mirrored twice (mirror deleted 2026-12-22) | every aim measured green or explicitly out of scope; no aims text contradicts shipped behavior | — | — | harness re-run per epic (INV-1) + README consistency checks | at refinement |

## Invariants

- **INV-1 — Harness gate:** No epic shall close while `test-vision.sh`, run from its repo-root copy on the cold user, reports any FAIL.
- **INV-2 — Aim drift:** IF shipped behavior contradicts README's nine aims, THEN the harness or the aims text shall change before the owning epic closes.
- **INV-3 — No root, no distro:** Migrated and rewritten installers shall not invoke sudo or the distro package manager.

## Done when

- kafka, wabt, terraform_libvirt, and `venv_tool` are gone with zero dangling references (grep-verified, as `venv_tool` already was); pulsar and kafka are deferred to the kubernetes-applications category (2026-12-24) — they stay in `bin/` until that category's work.
- The six covered non-venv installers (`install_ansible`, `install_claude`, `install_copilot`, `install_headscale`, `install_minikube`, `install_uv`) leave `bin/`: uv retires as boot-chain-superseded; the other five migrate to `mise.toml` or retire, per-tool decision at refinement.
- The dormant directories (`bashrc-extras/`, `bashrc-KDE/`, `bashrc-tricks/`, `unsafe/`, `user-install/`, `sysadmin-install/`, `scratchpad/`) are retired or kept by an explicit decision; `unsafe/bashrc-up` moves to the repo root as `bashrc-up` and the README quick-curl re-points to it — the "For the impatient" one-liner keeps working from the new path.
- The `bash_install_*` fate is executed, and the dispatcher boilerplate exists once, not 61 times.
- README's nine aims and quick-start match shipped behavior; the rescue-or-let-go call on the deleted `vision.md` content (audience line, origin story, "How it works") is executed.
- The harness re-passes light after every step (INV-1).

## Boundaries

- Non-goal: retiring the venv-pattern registry-covered scripts — owned by epic-mise-migration; the expedient rewrites — owned by epic-sanctioned-expedients. This epic owns the six covered non-venv installers (CAP-2 narrowed to the venv-pattern scope, 2026-12-22).
- Non-goal: the AGENTS.md managed-block adoption (parked thread, outside the initiative).
- Touch point: `README.md` — canonical aims home and the quick-curl snippet; owner: this epic.
- Touch point: `unsafe/bashrc-up` → root `bashrc-up` — the onboarding ritual; move + README quick-curl re-point owned by this epic.
- Touch point: `bin/bash_install_app|jar|sh|tar|zip` — the fate decision's subject; owner: this epic.

## References

- parent — _bmad-output/initiative-accomplish-vision/initiative-accomplish-vision.md, sections Capabilities (CAP-4) and Boundaries
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md, sections Related family members and Decision ledger 5
- brief — _bmad-output/brief-vision/brief-vision.md, section Scope (WS-B, ordering and canonical-home notes)
- aims — README.md, lines 6–24 and the "For the impatient" snippet

## Notes

- Decision (2026-12-22): drop-or-keep for the last five files — drop kafka, pulsar, wabt, terraform_libvirt; keep dbeaver (epic-sanctioned-expedients); `venv_tool` retires with zero references verified (proposal accepted).
- Decision (2026-12-24, maintainer): pulsar and kafka leave this epic's drop list — they move to a new kubernetes-applications category (with superset), addressed later; wabt and terraform_libvirt still drop. `bash_install_tar` rides pulsar — it dies with the category, not here.
- Decision (2026-12-22): rescue-or-let-go folds into this epic's README-consistency work rather than becoming its own story.
- Decision (2026-12-22): pinned last — `after` epics 1–3 (maintainer) — so the dispatcher extraction never touches a script already retired or rewritten.
- Decision (2026-12-22): absorbs the six covered non-venv installers from the narrowed CAP-2 scope (maintainer): uv retires as boot-chain-superseded; ansible, claude, copilot, headscale, and minikube migrate to `mise.toml` or retire.
- Decision (2026-12-22): option A (maintainer) — `unsafe/bashrc-up` moves to the repo root as `bashrc-up`, the README quick-curl re-points, and `unsafe/` retires entirely. The file is the onboarding promise (Run 4's receipt); root placement matches test-vision.sh's direction. The README's inlined paste block stays as the ritual's second home — the README-consistency work keeps the copies in sync.
- Open question: `bash_install_*` fate — retire or keep? Owner: maintainer. Blocks the boilerplate story; the helpers' venv-defaulted `bin` lines are concrete input to it.