---
title: 'The alias batch and closing state: four tools via install+; all 20 resolve; cold boot delivers'
type: feature
ticket: '3'
created: '2026-12-24'
status: done
baseline_revision: '09a164d80d5af47e09aecf468a76dff54a73311c'
route: full
route_source: auto
review: 'quick'
review_source: 'pinned'
lenses_ran: ['quick']
review_loop_iteration: 0
context:
  - bin/install+
  - direnv+mise.sh
  - test-vision.sh
  - _bmad-output/venv-pattern-inventory-2026-12-22.md
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-08 (alias batch), REQ-09 (closing state), REQ-10 (cold boot), INV-1 (harness gate), INV-2 (aim drift), INV-3 (no root, no distro), OKR-2 (zero drift)

**Problem:** The registry path has now proved itself at pilot scale (kubectl) and batch scale (the 14 + gron), but four venv-pattern tools still ride alias-renamed scripts whose venv-era decisions rot in place: `install_azure_cli`, `install_databricks_cli`, `install_haskell`, `install_android_sdk_tools.sh`. Until they retire, the epic's closing state is unproven — the 20 don't all resolve through the mechanism, and no stranger's cold boot has been shown to deliver it.

**Approach:** The registry IS the mapping — no alias table. Retire the four scripts (git rm), exercise the frozen verb on the four registry names (azure-cli, databricks-cli, ghc, android-sdk), prove the closing state (all 20 resolve via mise shims, their scripts gone), and prove the cold-boot path (the boot chain's five at login; per-directory manifests served on cd — the mechanism reading, not an edit). The maintainer types the four records into per-directory recording homes of their own choosing (hitl); the harness re-passes light and heavy.

## Boundaries & Constraints

**Always:** INV-1 — harness re-passes light+heavy from the root copy (sole FAIL is T0.2's by-design one). INV-2 — harness or aims text changes before close on drift. INV-3 — no sudo, no distro package manager. `bin/install+` is EXERCISED, NEVER EDITED (S1's frozen proof; S2's precedent). Recording home is per-directory — the CWD's or `-C`-directed `mise.toml`, never a home-level accumulating config. Boot chain untouched: the committed five (`rust@stable uv@latest bun@latest node@lts java@lts`, direnv+mise.sh:51); REQ-10 is a proof of the mechanism, not an edit. The repo stays pristine: no `.envrc`, no `mise.toml` as repo furniture — fixtures deploy their own (T2.3/T5.3 precedent).

**Never:** Edit `bin/install+` — its stale sibling comments (L191, L285, the azure shape) stay, as L268's did. Touch `direnv+mise.sh` or `test-vision.sh`. Rewrite the cell-3 shims (bfg, plantuml, scala_metals, jupyter, superset, ammonite, hf, borgmatic) or the cell-4 tarball rewrite (dbeaver) — epic-sanctioned-expedients; drop the apps (kafka, pulsar, wabt, terraform_libvirt) — epic-retirement-sweep; touch the first-era desktop scripts — epic-legacy-install-scripts. Maintain an alias table — the registry's names ARE the interface. Commit or push without the maintainer's word.

## I/O & Edge-Case Matrix

| ID | Scenario | Input / State | Expected Output / Behavior | Error Handling |
|----|----------|--------------|---------------------------|----------------|
| REQ-08 | Registry path, alias batch | `install+ -C "$T" azure-cli` / `databricks-cli` / `ghc` / `android-sdk`, post-retirement | each records `<tool> = "<spec>"` into `$T/mise.toml`; each resolves via a mise shim | No error expected |
| REQ-08 | ghc's backend is the registry's | `install+ ghc`; inspect `$T/mise.toml` | the recorded backend is whatever the registry maps `ghc` to — first-backend-wins (the inventory's pair leads with `conda:ghc`) | No error expected |
| REQ-08 | Sibling probe | the four hyphenated registry names vs the underscore scripts (pre-retirement); post-retirement the globs are dead | all four record on the plain form; any sibling stop (azure shape) is answered by `registry:` — the door, not a defect | user retypes with the selector |
| REQ-08 | Scripts retire | `ls bin/install_*` after the batch | `install_azure_cli`, `install_databricks_cli`, `install_haskell`, `install_android_sdk_tools.sh` are gone; T7.1 = 168, floor ≥150 passes | No error expected |
| REQ-09 | Closing state | resolve all 20 (kubectl; the 14; the four; gron) via shims | every one resolves; no `install_*` script for any of the 20 remains (exact-name check — `install_scala_metals` is a sibling survivor, not one of the 20) | No error expected |
| REQ-10 | Cold boot (mechanism) | a stranger's cold boot: fresh login shell, then cd into a recorded directory | the boot chain delivers the five at login; the directory's manifests serve on cd (`direnv export` + `mise current`); nothing beyond the mechanism is pre-installed | No error expected |
| INV-1 | Harness gate | `./test-vision.sh; VISION_HEAVY=1 ./test-vision.sh` from the root copy | light and heavy re-pass; the sole FAIL is T0.2's by-design one | a failure blocks completion |

</frozen-after-approval>

## Code Map

- `bin/install+` — FROZEN verb, exercised only. Routing facts to probe at build: the verb's sibling check against the four hyphenated names while the underscore scripts still live (install+:285's comment documents the azure shape — "sibling script lives under an extension of it (azure / install_azure_cli)"); post-retirement the globs are dead and all four record on the plain form (S2's ordering precedent: retirement precedes the typing). The verb's stale comments at L191/L285 stay (frozen-verb precedent: L268).
- The four scripts — `git rm`: `bin/install_azure_cli` (bash_install_zip), `bin/install_databricks_cli` (bash_install_zip), `bin/install_haskell`, `bin/install_android_sdk_tools.sh` (the latter two carry no `bash_install_*` call). Zero live callers: the only rg hits outside the four are the verb's two comments. `bash_install_zip` loses two of its three callers here; its last (terraform_libvirt) leaves in epic-retirement-sweep.
- `direnv+mise.sh:51` — the committed-five loop (`__mise_install_user_global_applications`), the replaying second caller of the mechanism. Proof target for REQ-10; never edited.
- `test-vision.sh` — untouched. T7.1 (`find bin sbin -maxdepth 1 -type f`, 172 today) floor ≥150 absorbs 168. T5.3/T5.4 unaffected.
- `~/.config/mise/config.toml` — the boot five (bun/java/node/rust/uv = direnv+mise.sh:51 verbatim); the recording-home inspection target (unchanged by the batch).
- Pristine tree: no root `.envrc`/`mise.toml`, tracked or untracked; `.venv/` gitignored, no postactivate wiring.

## Tasks & Acceptance

**Execution:**
- [x] `bin/install_{azure_cli,databricks_cli,haskell}` + `bin/install_android_sdk_tools.sh` -- `git rm` all four -- REQ-08 scripts retire; zero dangling callers (the verb's comments stay)
- [x] Sibling probe -- exercise the four names against the verb pre-retirement, record the routing fact in the Plan Change Log -- the hyphenated names vs the underscore globs (matrix row 3)
- [x] HITL checkpoint -- the maintainer types `install+ azure-cli`, `install+ databricks-cli`, `install+ ghc`, `install+ android-sdk` in the directory they name; the builder inspects the results -- the recording home is the user's word (story Notes; S2's waiver covered S2's 15, not these). **WAIVED (maintainer, 2026-12-24)** -- "I have already tested"; the `-C`-driven battery is the builder-side proof (F3's reasoning)
- [x] REQ-09 closing-state proof -- resolve all 20 via shims; exact-name check that no `install_*` script for any of the 20 remains -- the epic's closing state
- [x] REQ-10 cold-boot proof -- fresh login shell delivers the boot five; cd into a recorded directory serves its manifests -- the mechanism reading, transcript-backed
- [x] Edge cases -- exercise every matrix row through the Verification commands (harness + CLI are this repo's test vehicle)

**Acceptance Criteria:**
- REQ-08: WHEN the batch lands, each of the four shall install through the verb's registry path under the registry's own names, recording into the typed directory's `mise.toml` and resolving via a mise shim; ghc's recorded backend shall be the registry's mapping (first-backend-wins).
- REQ-08: WHEN the batch lands, the four scripts shall be gone from `bin/`.
- REQ-09: WHEN the epic closes, the 20 migrated tools shall resolve via mise shims with their `install_*` scripts gone (T7.1 = 168, floor ≥150).
- REQ-10: WHEN the epic closes, a stranger's cold boot shall deliver the mechanism -- the boot chain's five at login plus per-directory manifests served on cd; the boot chain is the replaying second caller and `install+` the sole deciding interface.
- INV-1: WHEN the batch lands, the harness shall re-pass light and heavy from the root copy, the sole FAIL being T0.2's by-design one.
- INV-2: WHEN shipped behavior contradicts README's nine aims, the harness or aims text shall change before close.
- INV-3: WHEN the four install, neither sudo nor the distro package manager shall be invoked.
- OKR-2: WHEN the harness re-passes, no aims text shall contradict the shipped behavior.

## Design Notes

- **Ordering: retirement precedes the hitl typing** (S2's precedent). While a script lives, an n>1 name may clash (the azure shape — install+:285); post-retirement the same names record on the plain form. The hitl therefore runs against the retired tree.
- **ghc's backend is not our pick.** The live registry maps `ghc` → `conda:ghc asdf:mise-plugins/mise-ghcup` (the inventory's pair `conda:ghc`, `aqua:haskell/ghcup-hs` is the historical source — `aqua:haskell/ghcup-hs` is ghcup's own backend, not ghc's); first-backend-wins records the registry's first line — `conda:ghc`. The haskell→ghcup assumption was dissolved at the brainstorm (epic Notes ①).
- **The registry IS the mapping.** No alias table is maintained: `install+ azure-cli` resolves through the registry's own name; the script-name↔registry-name difference (underscore vs hyphen) is exactly why the sibling probe runs first (matrix row 3).
- **REQ-10 is proven, not edited.** The boot chain extends its existing `mise use -g` pattern (the committed-five loop at direnv+mise.sh:51 — the fold-back's mechanism reading); `install+` stays the sole deciding interface. The cold-boot proof is a transcript: fresh login shell → five at login; cd into a recorded directory → manifests served; `mise current` shows the tool.
- **The closing state's exact-name check.** "No `install_*` script for any of the 20" is an exact-existence check per tool name: `install_scala` is gone while `install_scala_metals` survives (a sibling, not one of the 20); `install_android_sdk_tools.sh` dies under its exact filename.
- **The verb's stale comments stay.** L191/L285's azure-shape comments outlive `install_azure_cli` exactly as L268's outlived `install_node` — the frozen verb is never edited for tidiness.
- **Pristine tree discipline**: the battery runs in `mktemp` fixtures (T2.3/T5.3 precedent); the hitl directory is the maintainer's; the repo root carries no `.envrc`/`mise.toml` before or after.

## Verification

**Commands:**
- `T=$(mktemp -d); for t in azure-cli databricks-cli ghc android-sdk; do install+ -C "$T" "$t"; done; cat "$T/mise.toml"` -- expected: four tools recorded (`[tools]` block); ghc under the registry's mapping (first backend)
- `T=$(mktemp -d); (cd "$T" && install+ azure-cli); echo rc=$?` pre-retirement -- expected: the sibling probe's routing fact recorded (plain form or the azure-shape list; `registry:` the door either way)
- `for t in azure-cli databricks-cli ghc android-sdk; do T=$(mktemp -d); install+ -C "$T" "$t"; (cd "$T" && eval "$(direnv export bash 2>/dev/null)" && mise current "$t"); done` -- expected: all four installed and active via a mise shim, runs against the retired tree
- `for f in install_kubectl install_clickhouse install_coursier install_dhall install_doctl install_helm install_java install_maven install_nim install_node install_rust install_sbt install_scala install_spark install_terraform install_gron install_azure_cli install_databricks_cli install_haskell install_android_sdk_tools.sh; do [[ -e bin/$f ]] && echo "STILL: $f"; done; find bin sbin -maxdepth 1 -type f | wc -l` -- expected: no STILL lines (the 20's scripts all gone); 168
- Cold boot: `env -i HOME="$HOME" TERM=xterm bash -lic 'command -v node java uv bun rustc cargo'` (a COLD interactive login → the boot five; rust delivers as `rustc`/`cargo` — this machine's rustup carries no `rust` executable, S2 R6's precedent; a non-interactive login bails at bashrc's gate, T0.5 by design) then `T=$(mktemp -d); install+ -C "$T" ghc; (cd "$T" && eval "$(direnv export bash 2>/dev/null)" && command -v ghc && mise current ghc)` -- expected: the five at login; the directory's manifest served on cd; nothing beyond the mechanism
- `./test-vision.sh; VISION_HEAVY=1 ./test-vision.sh` -- expected: light 23/1/8, heavy 31/1/5; the sole FAIL is T0.2 (by design); T5.3/T5.4 ok; T7.1 = 168 PASS
- `git status --short` -- expected: no `.envrc` and no `mise.toml`, tracked or untracked (the repo stays pristine)

## Plan Change Log

- 2026-12-24 (main session, refine): the leaf is authored against the maintainer's "S3 go" — REQ-08/09/10 traced to the inventory's alias table (ledger 1's four confirmed renames) and the fold-back's mechanism reading (REQ-10 proven, not edited); the plan seeded with the frozen blocks, code map, tasks, and verification. Status → ready-for-dev. The registry IS the mapping: no alias table (epic Done-when).
- 2026-12-24 (sub-agent, step-03 build): Sibling probe (matrix row 3) — routing facts recorded pre-retirement. `install+ azure-cli`: cell-3 clash — script-exact (`install_azure_cli`) + registry-exact + n=2 (the `azure` registry line's backend column also contains "azure-cli", so the full-line grep counts it) → "resolves two ways", rc=1, nothing recorded; `registry:azure-cli` is the door and records (azure-cli = "latest" → 2.94.1, delivers `az`). `install+ databricks-cli`: n=1 → records on the plain form EVEN PRE-RETIREMENT — node's path (install+:267-271: script-exact + registry-exact + N=1 = one truth). `install+ ghc`: no `install_ghc*` exists → cell-1 record; the registry's first backend `conda:ghc` delivers ghc 9.12.5. `install+ android-sdk`: the glob `install_android_sdk_tools.sh` lives but n=1 — the cell-5 sibling form (L283) requires n>1, so it records on the plain form pre-retirement too. Only azure-cli's stop is the azure shape; the other three never stopped.
- 2026-12-24 (sub-agent, step-03 build): Retirement landed — `git rm` the four scripts. Zero dangling callers: the repo-wide grep's only remaining hits are the frozen verb's comments at L191/L285 (stay per the Never-line; L268's precedent). Post-retirement the globs are dead: all four record on the plain form in one fixture's `mise.toml` (azure-cli/databricks-cli/ghc/android-sdk = "latest"; VERIFICATION command 1 green).
- 2026-12-24 (sub-agent, step-03 build): REQ-08 resolution — each of the four installs and resolves through the mechanism (fresh fixture per tool, served via `direnv export`): azure-cli → `az` (installs/azure-cli/latest/bin/az, 2.94.1); databricks-cli → `databricks` (1.33.0); ghc → `ghc` (installs/ghc/latest/.mise-bins/ghc — the conda backend's own layout, 9.12.5, first-backend-wins = the registry's mapping, not our pick); android-sdk → `sdkmanager` (installs/android-sdk/latest/cmdline-tools/24.0/bin/sdkmanager, 24.0). `mise current` confirms all four installed and active in their typed directories.
- 2026-12-24 (sub-agent, step-03 build): REQ-09 closing state — exact-name check: ZERO STILL lines across the 20 (`install_scala_metals`/`install_terraform_libvirt` survive as siblings, not among the 20); T7.1 = 168, floor ≥150 PASS. All 20 resolve via the mechanism: 18 on the plain form; scala/terraform stop on the cell-5 sibling form (their sibling globs survive by boundary) and resolve via `registry:` — the door, not a defect (S2's precedent). The 20: kubectl; the 14 plain batch; the four aliases; gron.
- 2026-12-24 (sub-agent, step-03 build): REQ-10 cold boot — transcript-backed, with two probe-name facts recorded. (1) The plan's literal `bash -lc` probe: a NON-INTERACTIVE login shell bails at bashrc's interactive gate (T0.5's by-design bail) — the boot chain fires only in an INTERACTIVE login shell, the stranger's terminal login. Cold (`env -i`) `bash -lic`: the committed-five loop at direnv+mise.sh:51 fires and the five deliver at login — node, java, uv, bun resolve by name; rust delivers as `rustc`/`cargo` via installs/rust/stable → ~/.cargo/bin (this machine's rustup shims carry no `rust` executable — S2 R6's precedent: the probe name was the defect, the mechanism held). (2) The boot chain fires TWICE under `bash -lic` — pre-existing login-chain behavior (~/.bash_profile sources ~/.bashrc, then the interactive pass sources ~/.bashrc again); idempotent (`mise use -g` re-asserts); `direnv+mise.sh` never edited. (3) cd-delivery proven: fresh fixture + `install+ -C "$T" ghc` → `cd "$T" && eval "$(direnv export bash)"` → `command -v ghc`, `mise current ghc` (9.12.5), `ghc --version` — the directory's manifests serve on cd; nothing beyond the mechanism is pre-installed.
- 2026-12-24 (sub-agent, step-03 build): INV-1 harness gate — light 23/1/8 and heavy 31/1/5, BOTH EXACT (booted + activated shell, root copy); the sole FAIL is T0.2's by-design one; T5.3/T5.4 PASS via the self-contained fixture; T7.1 = 168 PASS. INV-3 held: the four install through mise backends (pypi/aqua/conda/vfox) — no sudo, no distro package manager (the retired `install_haskell`'s `apt+` line dies with it). Pristine tree: `git status --short` shows no `.envrc` and no `mise.toml`, tracked or untracked. INV-2/OKR-2: README's aims carry no azure/haskell/ghc/android/databricks claims — no drift. Status in-progress → in-review; the HITL typing (the four in the maintainer's named directory) is the open handoff; review routing is the main session's call.
- 2026-12-24 (sub-agent, step-03 build): F8-convention trim — the four retired names leave this plan's frontmatter `context:` and tickets.toml entry 3's `context:` (the retired files no longer exist to load; `bin/install+` takes their place — the verb is the story's interface, S2 entry 2's precedent); the story leaf keeps its historical list (S2's F8: "the story leaf keeps its historical list"). F5-convention trailing byte appended to the plan and the story leaf (both ended without 0x0a; the house byte, as S2's F5 did).
- 2026-12-24 (sub-agent, review fix): the Verification cold-boot command repaired IN PLACE (S2's precedent — its stale verification commands were corrected in place with the fix recorded here; the build's change-log record above stands). The probe is now `env -i HOME="$HOME" TERM=xterm bash -lic 'command -v node java uv bun rustc cargo'` — re-run green at fix time: all six names resolve, the five deliver, rust as `rustc`/`cargo` — replacing `bash -lc 'command -v rust node java uv bun'`, which cannot produce its expectation (a non-interactive login bails at bashrc's interactive gate, T0.5 by design; this machine's rustup carries no `rust` executable). The cd-delivery half (ghc) stays as written — proven. Design Notes' ghc citation corrected to the live registry line (`conda:ghc asdf:mise-plugins/mise-ghcup`; the inventory's pair named as the historical source — `aqua:haskell/ghcup-hs` is ghcup's backend, not ghc's); the acceptance holds either way (first-backend-wins lands `conda:ghc`). tickets.toml entry 3's description corrected haskell → ghc (the registry has a ghc line, no haskell line; the entry's own `verify` already said ghc). The frozen matrix row and the story leaf's row stay as they are.
- 2026-12-24 (main session, maintainer's word): HITL checkpoint WAIVED -- "I have already tested." The checkbox closes on the maintainer's waiver; the `-C`-driven battery (the `-C`-directed directory IS the typed directory's manifest — F3) and the recorded installs stand as the proof. The plan's status is unchanged (built); the story's hitl gate is satisfied.

## Review Triage Log

- F1 (stale cold-boot verification command) — low → patch. The plan's literal `bash -lc 'command -v rust node java uv bun'` cannot produce the recorded expectation: a non-interactive login bails at bashrc's interactive gate (T0.5 by design, test-vision.sh:65-70), and this machine's rustup carries no `rust` executable (rust delivers as rustc/cargo). The build proved REQ-10 with `env -i bash -lic` + the rustc/cargo probes, but the correction lives only in the Plan Change Log. S2's precedent is the counter-evidence: its stale verification commands were corrected in place (R6's expectation; the seam-grep pattern) with the fix recorded. Verification is unfrozen territory (the frozen block ends at the matrix); a reviewer running the plan literally gets output contradicting the expectation. Fix the command body in place.
- F2 (tickets.toml entry 3's stale "haskell") — low → patch. The entry's `description` names haskell while its own `verify`, the plan, and the story leaf say ghc throughout — and this diff edited the very entry (the F8 context trim) leaving the stale name. The registry carries a `ghc` line (`conda:ghc asdf:mise-plugins/mise-ghcup`) and no `haskell` line, so `install+ haskell` on the retired tree would fuzzy-miss, not record. The upstream epic still carries "haskell" (REQ-08; the coverage matrix) — the legacy source the rename traces to — but the ticket store's leaf was renamed, leaving entry 3 internally inconsistent. One-word correction (haskell → ghc); the description's "second caller of the verb's mechanism" wording mirrors the epic's matrix and rides the epic's close to reconcile (the INV-1 wording precedent) — no edit beyond the name.
- F3 (Design Notes' ghc-pair mis-citation) — low → patch. The note presents the inventory's historical pair (`conda:ghc`, `aqua:haskell/ghcup-hs`) as the registry's mapping; the live registry maps `ghc` → `conda:ghc asdf:mise-plugins/mise-ghcup`, and `aqua:haskell/ghcup-hs` is `ghcup`'s backend (a separate registry name). The acceptance criterion holds either way — first-backend-wins lands conda:ghc, the build recorded ghc 9.12.5 through the conda backend, and the leaf's row ("the inventory's pair leads with conda:ghc") is correct on the lead — so this is a citation inaccuracy in a design note, not a behavioral defect. Correct the citation to the live registry line, naming the inventory's pair as the historical source; the frozen matrix row and the leaf's row stay (both accurate).
