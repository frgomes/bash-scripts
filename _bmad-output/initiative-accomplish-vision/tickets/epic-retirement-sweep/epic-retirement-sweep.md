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
  - _bmad-output/initiative-accomplish-vision/.memlog.md
  - _bmad-output/initiative-accomplish-vision/tickets/epic-sanctioned-expedients/epic-sanctioned-expedients.md
  - README.md
companions: []
after: ["epic-measured-baseline", "epic-mise-migration", "epic-sanctioned-expedients"]
refined: true
risk: low
---

# Retirement sweep

## Description

The dropped apps (wabt, terraform_libvirt — pulsar and kafka deferred to the kubernetes-applications category, 2026-12-24) and the venv era itself (`venv_tool`) go; the seven dormant directories retire, with the `unsafe/` quick-curl path re-pointed to the root `bashrc-up` per its decision; the duplicated dispatcher boilerplate across the `install_*` scripts (49 in `bin/` at refinement; 41 carry the tail) collapses into one helper (the `bash_install_*` fate settled — each helper dies with its last caller: zip here, tar rides the k8s category); and README — the canonical home of the nine aims — agrees with all of it, including the rescue-or-let-go call on the deleted `vision.md` content.

## Outcome

The repo stops carrying code the vision already condemned: a stranger browsing `bin/` sees only installers that earn their place, and the documentation tells the truth about what ships.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Stories |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-2 (brief SC-2) | Zero aims-vs-behavior drift across the nine aims | bun/"Node LTS" drift episode; aims mirrored twice (mirror deleted 2026-12-22) | every aim measured green or explicitly out of scope; no aims text contradicts shipped behavior | — | — | harness re-run per epic (INV-1) + README consistency checks | S1 (drift cleared by the retirements), S4 (measured) |

## Invariants

- **INV-1 — Harness gate:** No epic shall close while `test-vision.sh`, run from its repo-root copy on the cold user, reports any FAIL.
- **INV-2 — Aim drift:** IF shipped behavior contradicts README's nine aims, THEN the harness or the aims text shall change before the owning epic closes.
- **INV-3 — No root, no distro:** Migrated and rewritten installers shall not invoke sudo or the distro package manager.

## Requirements

- **REQ-01 — Drop trio gone:** WHEN the sweep lands, `install_wabt`, `install_terraform_libvirt`, and `venv_tool` shall be gone — grep-verified zero dangling references — and `bash_install_zip` shall die with its last caller.
- **REQ-02 — Covered six retire (OKR-2):** WHEN the sweep lands, the six covered installers (`install_ansible`, `install_claude`, `install_copilot`, `install_headscale`, `install_minikube`, `install_uv`) shall leave `bin/` — `install+ <tool>` still reaching each via the registry; headscale's sudo-and-apt and ansible's dead-venv wiring die with them.
- **REQ-03 — Dormant directories retire:** WHEN the sweep lands, `bashrc-extras/`, `bashrc-KDE/`, `bashrc-tricks/`, `sysadmin-install/`, `scratchpad/`, and `unsafe/` shall be gone — no asset rescued, `bashrc-up` excepted (it moves to the root per REQ-05).
- **REQ-04 — `user-install/` fates:** WHEN the sweep lands, `user-install/` shall hold exactly four files — nifi as-is, and solr, mongodb, and zeppelin carrying the kubernetes-applications category fate as a label, their scripts staying in place until the category's work.
- **REQ-05 — Root bashrc-up:** WHEN the sweep lands, `unsafe/bashrc-up` shall live at the repo root as `bashrc-up`, the README quick-curl shall re-point to it, and the inlined paste block shall stay in sync.
- **REQ-06 — Boilerplate once:** WHEN the sweep lands, the dispatcher tail shall exist once — a sourced common helper in `bin/` — sourced by the 35 swept tailed `install_*` scripts; the k8s trio's copies and the untailled three ride untouched.
- **REQ-07 — README truth (OKR-2):** WHEN the sweep lands, README's nine aims and quick-start shall match shipped behavior; the deleted `vision.md`'s audience line shall be rescued, and its origin story and "How it works" shall let go.

## Story Coverage Matrix

| Story | Chunky Vertical Slice | Requirements Covered | Binding Invariants | OKRs Moved |
| --- | --- | --- | --- | --- |
| **S1** — the `bin/` sweep | The drop trio (`install_wabt`, `install_terraform_libvirt`, `venv_tool`, with `bash_install_zip`) and the six covered installers leave `bin/` — grep-verified zero dangling references; the registry keeps serving the five via `install+`; headscale's sudo-and-apt and ansible's dead-venv wiring die | REQ-01, REQ-02 | INV-1, INV-2, INV-3 | OKR-2 |
| **S2** — the directory sweep | Six dormant directories retire; `user-install/` prunes to nifi plus the category-bound three (fate labels, scripts stay — option i); `bashrc-up` moves to the repo root and the README quick-curl re-points — the "For the impatient" one-liner keeps working | REQ-03, REQ-04, REQ-05 | INV-1, INV-2, INV-3 | — |
| **S3** — the helper extraction | The dispatcher tail collapses into one sourced common helper in `bin/`; the 35 swept tailed `install_*` scripts source it and keep only their own functions; the k8s trio's copies and the untailled three ride untouched | REQ-06 | INV-1, INV-2, INV-3 | — |
| **S4** — README truth | README's nine aims and quick-start match shipped behavior; the audience line is rescued, the origin story and "How it works" let go; the cold-user harness re-pass closes the epic | REQ-07 | INV-1, INV-2, INV-3 | OKR-2 |

Ordering: S1 before S3 — the extraction never touches a script S1 retires (the epic's pinned-last rule applied inside the epic). S4 closes; the harness re-passes light after every story (INV-1).

## Done when

- wabt, terraform_libvirt, and `venv_tool` are gone with zero dangling references (grep-verified, as `venv_tool` already was); pulsar and kafka are deferred to the kubernetes-applications category (2026-12-24) — they stay in `bin/` until that category's work.
- The six covered non-venv installers (`install_ansible`, `install_claude`, `install_copilot`, `install_headscale`, `install_minikube`, `install_uv`) leave `bin/` — all six retire (maintainer, 2026-12-25): uv boot-chain-superseded; the other five removed. All five remain `mise ls-remote` hits on mars, so `install+ <tool>` still reaches each after the removal — the repo stops vouching; the registry keeps serving.
- The dormant directories are settled (2026-12-25, maintainer — decisions in Notes): `bashrc-extras/`, `bashrc-KDE/`, `bashrc-tricks/`, `sysadmin-install/`, `scratchpad/`, and `unsafe/` retire entirely; `user-install/` keeps nifi plus the three category-bound tools (solr, mongodb, zeppelin — each presents an official Kubernetes install procedure on its official page); glassfish drops with the other twelve. The category-bound three's shelf is settled (option i, 2026-12-25): their scripts stay in `user-install/` until the category's work — pulsar's exact precedent; the physical shelf is the category refinement's call. `unsafe/bashrc-up` moves to the repo root as `bashrc-up` and the README quick-curl re-points to it — the "For the impatient" one-liner keeps working from the new path.
- The `bash_install_*` fate is executed (zip dies with `install_terraform_libvirt`; tar rides the k8s category), and the dispatcher boilerplate exists once: a sourced common helper in `bin/` that the 35 swept tailed `install_*` scripts source — the k8s trio's (kafka/pulsar/superset) tail-copies ride the category untouched, and appman/borgmatic/hf never carried a tail.
- README's nine aims and quick-start match shipped behavior; the rescue-or-let-go call on the deleted `vision.md` content is executed (maintainer, 2026-12-25): the audience line is rescued; the origin story and "How it works" let go.
- The harness re-passes light after every step (INV-1).

## Boundaries

- Non-goal: retiring the venv-pattern registry-covered scripts — owned by epic-mise-migration; the expedient rewrites — owned by epic-sanctioned-expedients. This epic owns the six covered non-venv installers (CAP-2 narrowed to the venv-pattern scope, 2026-12-22).
- Non-goal: the AGENTS.md managed-block adoption (parked thread, outside the initiative).
- Touch point: `README.md` — canonical aims home and the quick-curl snippet; owner: this epic.
- Touch point: `unsafe/bashrc-up` → root `bashrc-up` — the onboarding ritual; move + README quick-curl re-point owned by this epic.
- Touch point: `bin/bash_install_zip` — dies with its last caller `install_terraform_libvirt` (fate map, memlog 53); `bash_install_tar` rides the kubernetes-applications category, untouched here. Owner: this epic.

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
- Decision (fate map, memlog 53; recorded in E3's Notes): the `bash_install_*` question is settled — each helper dies with its last caller. Zip rides epic-retirement-sweep (`install_terraform_libvirt`); tar rides the kubernetes-applications category (`install_pulsar`). The open question that blocked the boilerplate story is closed.
- Decision (2026-12-25, maintainer): all five covered installers — ansible, claude, copilot, headscale, minikube — are removed (retire), alongside uv; all six leave `bin/`. Registry verified: all five are `mise ls-remote` hits on mars, so `install+ <tool>` still reaches each after the removal — the repo stops vouching, the registry keeps serving. headscale's sudo-and-apt INV-3 outlier and ansible's dead-venv pip wiring die with them; minikube's mechanics precedent lives on in the E3 tarball-lane rewrites.
- Decision (2026-12-25, maintainer): the drop list is confirmed at refinement — `install_wabt` and `install_terraform_libvirt` removed; `bash_install_zip` dies with terraform_libvirt (fate map).
- Decision (2026-12-25, maintainer): the dispatcher boilerplate collapses into one **sourced common helper in `bin/`** (option a; `bin/` follows the `bash_install_tar`/`zip` helper precedent). The 35 swept tailed `install_*` scripts (41 tailed minus ansible/wabt/terraform_libvirt which die, minus kafka/pulsar/superset which ride the kubernetes-applications category) source it and keep only their own functions. The harness's process model decides the shape: `test-vision.sh` runs the installers as processes via PATH and bashrc never sources them, so a sourced helper resolving by the script's own path is standalone-safe, while a bashrc function would need `export -f` to reach the executed child. The k8s trio's three tail-copies stay duplicated until the category's work; appman/borgmatic/hf never carried a tail and stay as-is.
- Decision (2026-12-25, maintainer): `bashrc-extras/`, `bashrc-KDE/`, `bashrc-tricks/`, `sysadmin-install/`, and `scratchpad/` retire entirely — `ddns-update` is not rescued (sysadmin-install dies with its one asset), `bash_80proxy.sh`, `bash_22nm.sh`, `dangerzone-sysadmin-bootable-raid.sh` die with scratchpad, and the four `.khotkeys` + `kde_config_restore.sh` die with bashrc-KDE (added 2026-12-25). All seven dormant directories are now settled.
- Decision (2026-12-25, maintainer): `user-install/` keeps five stayers — nifi, solr, mongodb, zeppelin, glassfish; the other eleven installers die. Each stayer is evaluated against its official page for a Kubernetes install procedure; those presenting one move to the kubernetes-applications category. Evaluation (John, 2026-12-25, official pages): solr (Solr Operator + Helm on solr.apache.org), mongodb (Kubernetes Operator install on mongodb.com/docs), and zeppelin ("Zeppelin on Kubernetes" quickstart on zeppelin.apache.org) present k8s procedures → category-bound; nifi (official `apache/nifi` Docker image only; k8s is community charts/operators) stays as-is; glassfish (official `ghcr.io/eclipse-ee4j/glassfish` image; no k8s procedure on glassfish.org) — the maintainer drops it too (2026-12-25), joining the twelve deaths. Split confirmed: solr, mongodb, zeppelin carry the category fate; nifi is the sole pure stayer. The category's physical meaning (fate label in `user-install/`, a move to `bin/` beside the category's current members, or a new `kubernetes/` directory) remains the open half.
- Decision (2026-12-25, maintainer): the shelf is option (i) — solr, mongodb, and zeppelin carry the kubernetes-applications fate as a label; their scripts stay in `user-install/` until the category's work (pulsar's exact precedent). E4's story is the prune + label; the physical shelf is the category refinement's call, as are pulsar/kafka/superset's.
- Decision (2026-12-25, maintainer): rescue-or-let-go executed — the deleted `vision.md`'s audience line ("Linux users in general, BSD users aspirational, particularly aiming to software developers") is rescued into the README; the origin story ("A bit of history") lets go (the Environment section already carries the direnv+mise shift, and the "modernize" half is this very sweep); "How it works" lets go (items 1–2 are covered by Environment, items 3–4 are settled by this sweep, only the sbin item survives — trivially).
- Decision (2026-12-25): intra-epic story sequencing — 4.1 ∥ 4.2 (disjoint code: `bin/` vs directories + README + root; README names no retired tool, so 4.1's dangling-reference grep is not blocked by 4.2's README prose); 4.3 after 4.1 (the extraction never touches a script the `bin/` sweep retires — the epic's pinned-last rule applied inside the epic); 4.4 after all three (README truth is measured on the swept repo; its cold-user harness re-pass closes the epic, hitl per the E3 precedent). The matrix's Ordering paragraph and the store's header comment carry the same rule.
- Decision (2026-12-25): the maintainer approved the four-story split verbatim from the Story Coverage Matrix at inception — 4.1 the `bin/` sweep, 4.2 the directory sweep, 4.3 the helper extraction, 4.4 README truth; the two declined-by-default items stood: OKR-2 on 4.1/4.4 only (the matrix's reading), and the compound REQ clauses kept per the E3 precedent (`spec_lint.py` advisory only).
- Changes to the parent (2026-12-25, applied inline): the kubernetes-applications category's membership grows — solr, mongodb, and zeppelin join it (each presents an official Kubernetes install procedure on its official page); `user-install/` keeps nifi as its sole pure stayer. The parent's CAP-4 line is synced (the five covered installers all retire — the "per-tool decision at refinement" wording is stale) and its `bash_install_*` open question is closed (fate map, memlog 53).