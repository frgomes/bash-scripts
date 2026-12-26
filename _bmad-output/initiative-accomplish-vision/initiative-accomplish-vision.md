---
tracker_id: ""
type: initiative
title: "The nine aims, measured — and the old code modernized against the gate"
parent: ""
covers: []
okrs: ["OKR-1", "OKR-2"]
sources:
  - _bmad-output/brief-vision/brief-vision.md
  - _bmad-output/venv-pattern-inventory-2026-12-22.md
  - _bmad-output/vision-test-plan-2026-12-22.md
  - _bmad-output/test-vision.sh
  - README.md
companions: []
after: []
status: done
risk: medium
---

# The nine aims, measured — and the old code modernized against the gate

## Description

When this initiative completes, every one of README's nine aims is measured by a harness that ships in the repo, and the old code the vision condemned — dormant directories, the venv-wired `install_*` family, duplicated dispatcher boilerplate — is retired or modernized against that harness as its gate. It derives from the final brief (`brief-vision.md`, accepted by the maintainer 2026-12-22): workstream WS-A closes the measurement, WS-B executes the modernization mandate, and the venv-pattern inventory's decision ledger already fixes every affected file's fate.

## Outcome

A stranger who clones the repo gets a rootless, package-manager-free, user-space toolbox whose promises are receipts — and the maintainer's future agents and collaborators get shipped behavior and written aims that are the same document, with the harness naming any drift before a human notices.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Children |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-1 (brief SC-1) | Cold heavy run fully green from the versioned harness | Run 4 light: 23 pass / 0 fail / 8 skip; heavy never run | `VISION_HEAVY=1` zero FAILs on the cold user | — | — | `test-vision.sh` exit code = FAIL count; full output pasted into the baseline | epic-measured-baseline |
| OKR-2 (brief SC-2) | Zero aims-vs-behavior drift across the nine aims | bun/"Node LTS" drift episode; aims mirrored twice (mirror deleted 2026-12-22) | every aim measured green or explicitly out of scope; no aims text contradicts shipped behavior | — | — | harness re-run per epic (INV-1) + README consistency checks | epic-mise-migration, epic-sanctioned-expedients, epic-retirement-sweep |

## Capabilities

| ID | Capability / Workstream | Owning Children | OKRs Moved |
| --- | --- | --- | --- |
| CAP-1 | Measured baseline — a stranger runs the full suite from a clone; the baseline record closes (brief WS-A, SC-1) | epic-measured-baseline | OKR-1 |
| CAP-2 | `install+` migration — the venv-pattern registry-covered tools (the 19 bucket-① scripts plus gron, 20 tools) install through the `install+` verb into a per-directory `mise.toml`; their legacy installers are gone (brief WS-B; inventory ledger 1; scope narrowed 2026-12-22; shape re-cut by the brainstorm 2026-12-23) | epic-mise-migration | OKR-2 |
| CAP-3 | Sanctioned expedients — registry-less tools install by their decided expedient: coursier, `uv tool`/`bun -g` delegation, or the aim-6 tarball path (inventory ledger 2 + fate table) | epic-sanctioned-expedients | OKR-2 |
| CAP-4 | Retirement sweep — dropped apps, the venv era, dormant directories, duplicated boilerplate, and the six covered non-venv installers are gone from `bin/`; README agrees (brief WS-B) | epic-retirement-sweep | OKR-2 |
| CAP-5 | Legacy convergence — the first-era arbitrary decisions come down on the swept tree: `user-install/` and the named scripts retire with the postinstall pair and their doc pages; aim 9 gets its home in `bin/emacs_configure`; `TOOLS_HOME` yields to the XDG variables and the hardcoded literals converge (brainstorm-mise-provisioning-shape's scope boundary; the maintainer's scope list, 2026-12-25/26) | epic-legacy-install-scripts | OKR-2 |

## Invariants

- **INV-1 — Harness gate:** No epic shall close while `test-vision.sh`, run from its repo-root copy, reports any FAIL beyond T0.2 — the by-design maintainer-HOME marker (the check asks whether HOME is the maintainer's; it fails by design on the maintainer's machine and passes on the cold user, where the run reports zero FAILs). The gate is the re-pass itself: light and heavy after every story, T0.2 the sole FAIL, the counts matching the recorded re-pass.
- **INV-2 — Aim drift:** IF shipped behavior contradicts README's nine aims, THEN the harness or the aims text shall change before the owning epic closes.
- **INV-3 — No root, no distro:** Migrated and rewritten installers shall not invoke sudo or the distro package manager.

## Done when

- [OKR-1, INV-1] SC-1 measured: `VISION_HEAVY=1` zero FAILs from the root-versioned harness on the cold user; both manual checks and the tester's distro recorded; the baseline block in the test plan closed.
- [CAP-2, INV-3] The venv-pattern registry-covered set installs from `mise.toml` under `$HOME` — the 19 bucket-① scripts (4 of them registry-alias renames: azure_cli, databricks_cli, haskell, android_sdk_tools) plus gron: 20 tools. `install_kubectl` and its batch retire.
- [CAP-3] The expedient fates executed: coursier for bfg/plantuml/scala_metals/avro-tools/ammonite; delegation with verify tails for jupyter (rq dropped 2026-12-24; superset deferred to the kubernetes-applications category; commitizen exited in epic-mise-migration); dbeaver on the aim-6 tarball path; `bin/install_data_tools` gone once avro-tools leaves and rq drops (gron left in epic-mise-migration).
- [CAP-4] wabt, terraform_libvirt and `venv_tool` gone (pulsar and kafka deferred to the kubernetes-applications category, 2026-12-24 — a category dropped 2026-12-25; solr, mongodb, and zeppelin joined it at refinement, 2026-12-25, and became plain stayers with it); the six covered non-venv installers (ansible, claude, copilot, headscale, minikube, uv) leave `bin/` — uv retires as boot-chain-superseded and the other five retire too (settled at refinement, 2026-12-25: the registry keeps serving each via `install+`); `user-install/` keeps nifi as its sole pure stayer; dormant directories retired (`unsafe/` retires — `bashrc-up` moves to the repo root and the README quick-curl re-points, per its decision); the `bash_install_*` family extinct and the installers self-contained (no postactivate.d init scripts, no `${VIRTUAL_ENV}` wiring — renegotiated 2026-12-25, superseding the "dispatcher boilerplate extracted" shape).
- [OKR-2, INV-2] Every one of the nine aims measured green by the harness or explicitly out of scope; no aims text contradicts shipped behavior.

## Boundaries

- Non-goal: new features beyond the nine aims.
- Non-goal: CI for the harness — root-level versioning is CI-ready; adoption is a separate decision.
- Non-goal: the deferred AGENTS.md managed-block adoption (parked; `_bmad-output/project-context-adoption-2026-12-22.md`).
- Non-goal: master-branch push hygiene — the duplicate-message commits stay the maintainer's call.
- Touch point: `README.md` — canonical home of the nine aims; consistency edits owned by epic-retirement-sweep.
- Touch point: `_bmad-output/test-vision.sh` → root `test-vision.sh` — the move owned by epic-measured-baseline.
- Touch point: `unsafe/bashrc-up` → root `bashrc-up` — the onboarding ritual; move + README quick-curl re-point owned by epic-retirement-sweep.
- Touch point: `bin/install_lsp_markdown` — delegation + verify-tail exemplar; read-only reference; owner: epic-sanctioned-expedients.
- Touch point: `bin/install_data_tools` — retires entirely; gron extraction owned by epic-mise-migration, avro-tools's extraction, rq's drop, and the file's removal owned by epic-sanctioned-expedients.
- Touch point: `bin/install_ansible|claude|copilot|headscale|minikube|uv` — the six covered non-venv installers; migrate to `mise.toml` or retire; owner: epic-retirement-sweep.

## References

- brief — _bmad-output/brief-vision/brief-vision.md, sections Scope and Success criteria
- ledger — _bmad-output/venv-pattern-inventory-2026-12-22.md, sections Final tally and Decision ledger
- plan — _bmad-output/vision-test-plan-2026-12-22.md, sections Decisions 1–7 and the baseline block
- aims — README.md, lines 6–24 (the nine aims)
- harness — _bmad-output/test-vision.sh (T0–T9, gate, `VISION_HEAVY`)

## Notes

- Decision (2026-12-22): four-epic split as presented; maintainer approved verbatim ("yes"). CAP-1..CAP-4 minted at slicing — the brief carries no PRD Epic Map; brief SC-1/SC-2 map verbatim to OKR-1/OKR-2.
- Decision (2026-12-22): dbeaver sits in epic-sanctioned-expedients (kept, not dropped); rescue-or-let-go folds into epic-retirement-sweep's README-consistency work; ordering — epic-measured-baseline leads (freezes the gate and measures `install_kubectl` as-is before it retires), the kubectl pilot leads epic-mise-migration, epics 3–4 interleave once the gate holds.
- Decision (2026-12-22): no arch spine offered — hobby stakes; the one shared decision (the `mise.toml` shape) rides in the pilot story.
- Decision (2026-12-22): CAP-2 narrowed to the venv-pattern scope — the 19 bucket-① scripts plus gron, 20 tools (maintainer). The six covered non-venv installers (ansible, claude, copilot, headscale, minikube, uv) move to epic-retirement-sweep: uv retires as boot-chain-superseded; the other five migrate to `mise.toml` or retire there. `install_node` stays in CAP-2 — it is one of the 19 (inventory, Bucket 1 exact matches; the boot chain already installs it, a double reason).
- Decision (2026-12-22): `bin/install_data_tools` retires entirely (maintainer) — gron → `mise.toml` (epic-mise-migration), avro-tools → coursier and rq → `uv tool` (epic-sanctioned-expedients); the file is removed once its last fate executes, epic-sanctioned-expedients ordered `after` epic-mise-migration per the dependencies rule (shared-file collision resolved).
- Decision (2026-12-24, maintainer): rq drops outright — its `uv tool` routing dies with it, and `install_data_tools`'s retirement moves to the JVM lane (avro-tools extracts, rq's function drops, the file empties there; `bash_install_jar` dies with its last caller). Superset, pulsar, and kafka move to a new kubernetes-applications category, addressed later — pulsar and kafka leave epic-retirement-sweep's drop list (kept, deferred); `bash_install_tar` dies with the category's pulsar.
- Decision (2026-12-22): epic-retirement-sweep pinned last — `after` epics 1–3 (maintainer) — so the dispatcher extraction never touches a script already retired or rewritten; supersedes the "epics 3–4 interleave" line above.
- Decision (2026-12-22): `unsafe/bashrc-up` moves to the repo root as `bashrc-up`, the README quick-curl re-points, and `unsafe/` retires entirely (maintainer, option A). The file is the onboarding promise itself — Run 4's receipt — and root placement matches test-vision.sh's direction; the sweep keeps its 7-dir list. The README's inlined paste block remains the ritual's second home; the sweep's README-consistency work keeps the copies in sync.
- Open question: aim 9 scope — does the package install Emacs, or assume the distro provides it and own only the opinionated `.emacs.d`? (test-plan decision 1). Owner: maintainer. Blocks T9's shape at epic-measured-baseline refinement; default freeze keeps T9 as-is. *(Closed 2026-12-26 — the maintainer's decision: the package does not install Emacs and does not require that it be installed or used; the distro (or the user) provides it. "As usual, this package suggests, but does not enforce" — the repo supports Emacs and facilitates the DoomEmacs configuration with the maintainer's opinionated config, and the user may pick a distinct one (`b365d70`'s `DOOM_CONFIG` override embodies it). T9's shape stays frozen: the skip branch is correct, and T9.2's message now states the decision; `emacs_configure`'s refresh tail guards on emacs presence — the deferred emacs-on-PATH item settles with a SETTLED entry.)*
- Decision (2026-12-22): the `unsafe/bashrc-up` open question is settled — option A, moved to the Notes above; it no longer blocks epic-retirement-sweep's dormant-dir story.
- Open question: `bash_install_*` fate — retire or keep? Owner: maintainer. Blocks epic-retirement-sweep's boilerplate story. *(Closed 2026-12-25 — fate map, memlog 53: each helper dies with its last caller; zip rides epic-retirement-sweep, tar rides the kubernetes-applications category. The boilerplate's shape is settled too: one sourced common helper in `bin/` — see epic-retirement-sweep's REQ-06. Superseded 2026-12-25 by the renegotiation below: the helpers go extinct entirely and no dispatcher helper is born.)*
- Decision (2026-12-25, maintainer, via epic-retirement-sweep story 4.3's plan checkpoint — renegotiation): the `bash_install_*` helpers are removed completely and every `install_*` that called one implements the logic in place — self-contained scripts, the logic duplicated per script ("only one file does it all"); the dispatcher tails stay per-script. The kubernetes-applications category is dropped entirely: the trio's postactivate.d/`${VIRTUAL_ENV}` wiring dies (the venv era is abandoned; postactivate scripts retired), pulsar's symlink moves to `~/.local/bin`, and solr, mongodb, and zeppelin become plain stayers — their fate labels die with the category. Supersedes the option-a shape in the line above and the category-membership line below.
- Decision (2026-12-25, maintainer, via epic-retirement-sweep refinement): the kubernetes-applications category's membership grows — solr, mongodb, and zeppelin join it (each presents an official Kubernetes install procedure on its official page; their scripts stay in `user-install/` until the category's work, option i). Where the category's members physically sit — the new three and pulsar/kafka/superset alike — is the category refinement's call. `user-install/` keeps nifi as its sole pure stayer; glassfish and the other eleven die.
- Assumption: the ghc-family backend pick (ghc vs ghcup) is an implementation detail owned by epic-mise-migration's alias work; recorded here so nobody re-asks. *(Dissolved 2026-12-23 — the registry decides; see the decision below.)*
- Decision (2026-12-23): the brainstorm `brainstorm-mise-provisioning-shape` (57 attributed entries; intent doc the re-cut input) re-cuts CAP-2's shape — the generic verb `install+` is the sole install interface (registry discovery, `-C` chdir, `registry:` clash selector; five-cell scenario map; version ladder lts/stable/ga → latest → newest; hybrid recording: channel by default, pin on explicit argument); the config is a per-directory `mise.toml` (CWD default), not a hand-written home file; the pilot story becomes the verb itself (kubectl its first proof) and the batches are validation corpora installed through it. The surviving first-era `install_*` scripts get their own epic — `epic-legacy-install-scripts` (stub seeded); every clash warning is its work radar. The ghc-family assumption above dissolves: whatever the registry says.
- Decision (2026-12-26, maintainer — close): the initiative closes on the maintainer's push of the epic close (`0dc6d0e`) and his "go ahead." Every Done-when bullet met and proven: ① SC-1 measured — OKR-1's cold heavy green, first at epic-measured-baseline's close and re-proven at epic-legacy-install-scripts' acceptance (rose's cold run at the pushed tip `08760ab`: light 24/0/8, heavy 32/0/5, zero FAILs, T0.2 passing on the isolated HOME); ② CAP-2's 20 tools install from `mise.toml` under `$HOME` (epic-mise-migration); ③ CAP-3's expedient fates executed (epic-sanctioned-expedients); ④ CAP-4's retirement sweep done and README agrees (epic-retirement-sweep); ⑤ OKR-2 — the nine aims match shipped behavior, INV-2 held at every epic close (E5's harness-sync batch rode the stories' execution). The store's board: 15/15 stories done, 5/5 epics done, `longest_remaining_chain` empty. INV-1 held at every story (light + heavy re-pass; T0.2 the sole by-design FAIL on the maintainer's HOME, passing on the cold user); INV-3 held (no sudo, no distro PM born). The calc-pair open question is annotated closed in epic-sanctioned-expedients' Notes — E5's retirements settled it without the tarball path (free42 at `03f3a60`, wp34s at `ac2439e`; deferred-work's SETTLED entry at `b555641`). What rides forward: the aim-9 scope question (owner: maintainer — the sole surviving open question; the default freeze keeps T9 as-is, and T9.2's DECISION NEEDED and the deferred emacs-on-PATH item wait on it); the npm-guard self-repair and JVM-lane coverage candidates (deferred-work); E4's walkthrough Demo/Wrap-up (the maintainer's call). The close commit's push awaits the maintainer.
- Decision (2026-12-26, maintainer — the ride-forward list closes): ① the JVM-lane coverage candidate — "I have already tested that manually. I'm happy. You can close." — the manual test is the acceptance (the cs-five's fresh-fixture end-to-end and his live test of the patched tree); the candidate SETTLED in deferred-work without promotion — the harness stays JVM-silent by choice, and the lenses' guard shapes remain on record as shapes, not decisions; Sofia's ticket-shaped promotion never fires. ② E4's walkthrough Demo/Wrap-up — "Not needed. You can close." — the proposed walkthrough of epic-retirement-sweep never starts; its close record's rides-forward clause is annotated. The ride-forward list narrows to one: the `swagger_codegen`/`java_*` fossil class (ensure-or-retire, the maintainer's call — deferred-work).