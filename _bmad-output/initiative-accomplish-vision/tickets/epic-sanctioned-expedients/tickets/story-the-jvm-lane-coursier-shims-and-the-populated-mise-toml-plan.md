---
title: 'Story 3.1 — the JVM lane: coursier shims, the populated mise.toml, and three retirements'
type: feature
ticket: '1'
created: '2026-12-24'
status: built
baseline_revision: 'eda5389f9d0ea49c9cc6db86391c6bf9d36f56bb'
route: full
route_source: auto
risk: medium
review: quick
review_source: pinned
lenses_ran: ["quick"]
review_loop_iteration: 0
context:
  - bin/install_bfg
  - bin/install_plantuml
  - bin/install_scala_metals
  - bin/install_ammonite
  - bin/install_data_tools
  - bin/bash_install_app
  - bin/bash_install_jar
  - bin/install+
  - test-vision.sh
  - _bmad-output/venv-pattern-inventory-2026-12-22.md
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-01, REQ-02, REQ-06, REQ-07, REQ-08 / INV-1, INV-2, INV-3 / OKR-2

**Problem:** The five JVM tools still install venv-era — curl release detection, jar/app helpers into `${VIRTUAL_ENV:-.venv}/bin`, apt bootstrap, postactivate config — while the exemplar (`install_lsp_markdown`) and the sanctioned expedients say they install via coursier shims. `install_data_tools`, `bash_install_app`, and `bash_install_jar` exist only to feed this lane.

**Approach:** Record `[tools] coursier` in the populated `mise.toml` — the end user's file, gitignored in this repo — via the frozen `install+` verb, add `[env] _.path` naming `~/.local/share/coursier/bin` (verified live on mise 2026.12.15: prepends, boot tools survive), rewrite the five installers in the exemplar shape (house tail kept; body = `command -v cs || install+ coursier` guard + `cs` incantation + verify tail), extract avro-tools to its own script, and retire `install_data_tools`, `bash_install_app`, `bash_install_jar`.

## Boundaries & Constraints

**Always:**
- Versions are user-optional: each script accepts an optional version argument capturing the user's requested version, and the `cs` incantation passes it through (cs allows an explicit version); with no argument the incantation carries no pin and `cs` resolves its own default — no baked-in fallback pins (maintainer decision, 2026-12-24; the existing `<TOOL>_VERSION` env override and `$1` muscle memory keep working).
- INV-1 — the harness re-passes light and heavy from the root `test-vision.sh` copy; T0.2 the sole by-design FAIL.
- INV-2 — shipped behavior must not contradict README's nine aims.
- INV-3 — no sudo, no distro package manager in any rewritten script.
- The frozen verb `bin/install+` is exercised, never edited; the boot chain stands verbatim — `direnv+mise.sh` alone populates the global config, the committed five stand; the end user holds `.envrc` and `mise.toml` — the library populates them where the user asks and requires neither (both gitignored in this repo); `test-vision.sh` is untouched (T7.1's ≥150 floor absorbs the count).

**Never:**
- Never re-point launchers with symlinks or `--install-dir` — the launcher directory rides PATH via mise `[env] _.path` only.
- Never write a full `coursier` command where `cs` serves — bodies call `cs` (`cs install`, `cs launch`, `cs bootstrap`); S2's cs-body debt settles here.
- Never touch jupyter/almond (story 3.2), dbeaver/closing state (story 3.3), or the kubernetes apps (superset, pulsar, kafka — later category); never resurrect rq.
- Never carry the bfg fossils forward (rtyley commented block, BFG_* exports — decision eda5389).

## I/O & Edge-Case Matrix

| ID | Scenario | Input / State | Expected Output / Behavior | Error Handling |
|----|----------|--------------|---------------------------|----------------|
| REQ-02 | config populate | `install+ coursier` where the user asks | the populated `mise.toml` (the user's file — gitignored here) carries `[tools] coursier`; `.envrc` (use_mise) written by the verb; `[env] _.path` appended by the builder; `mise trust` accepted | verb cell-1 records; trust failure = untrusted config error |
| REQ-02 | versionless shim edge | `command -v cs` passes but no version recorded | `cs` errors "No version is set for shim" | the record (task 1) fixes it; the guard line stays as the belt |
| REQ-01 | JVM four + ammonite | each rewritten installer run | bfg/plantuml/metals-emacs/bloop/avro-tools/amm resolve from `~/.local/share/coursier/bin`; no venv, apt, or arch-mapping code in any script | non-zero exit + version echo on failure |
| REQ-01 | avro extraction | `bin/install_avro_tools` run | avro-tools resolves via `cs`; own script follows the gron-seam precedent | same |
| REQ-01 | optional version argument | `install_bfg <version>` (or `<TOOL>_VERSION` set) | the `cs` incantation requests exactly that version | no argument → no pin; `cs` resolves its default |
| REQ-06 | data_tools retires | `ls bin/install_data_tools` | file gone — avro extracted, rq's function dropped with it | CLI |
| REQ-07 | app dies | ammonite installs, then `hash -r && command -v amm && amm --version 2>/dev/null` | `amm` resolves; version prints; `bin/bash_install_app` gone | tail resolves or fails visibly |
| REQ-08 | jar dies | `ls bin/bash_install_jar` | gone — bfg, plantuml, avro-tools left its callers | CLI |
| REQ-06 | T7.1 arithmetic | `find bin sbin -maxdepth 1 -type f \| wc -l` | 166 (168 −app −jar −data_tools +avro_tools); floor ≥150 PASS | CLI |
| INV-1 | harness gate | `./test-vision.sh`; `VISION_HEAVY=1 ./test-vision.sh` | light and heavy re-pass; sole FAIL is T0.2's by-design one | any other FAIL blocks the story |

</frozen-after-approval>

## Code Map

- `bin/install+` -- the frozen verb. `install+ coursier` = cell 1 (registry hit `github:coursier/coursier`, no script): `mise use -y coursier@latest` + writes `.envrc` (`use_mise`) if absent + `direnv allow`. The repo currently has NO `mise.toml` and NO `.envrc` — both are born here.
- `bin/install_lsp_markdown` -- the exemplar: house tail kept, body = one delegation command + `hash -r` + resolve + version. Read-only.
- `bin/install_bfg` -- venv-era: rtyley releases curl detection (fallback 1.14.0), `bash_install_jar` of `com/madgag/bfg`, postactivate BFG_* exports, `__install_bfg` dispatcher + house tail (keep the tail).
- `bin/install_plantuml` -- same shape; plantuml jar from GitHub releases (fallback 1.2022.1), PLANTUML_* exports.
- `bin/install_scala_metals` -- already `coursier bootstrap ... -o ${bin}/metals-emacs` + `coursier install --dir ${bin} bloop` (L9–19): re-point `coursier`→`cs`, bin→launcher dir; drop curl detection (fallback 0.11.6), apt, postactivate; keep the worker/logger/emacs structure.
- `bin/install_ammonite` -- `bash_install_app` of the Ammonite release tarball (fallback 2.5.4); becomes `cs install ammonite` (launcher `amm`).
- `bin/install_data_tools` -- L3–39 `install_avro_tools` (the extraction source; bfg fossils at L11–13, L34–35), L43–91 `install_rq` (dies), L94–99 stray `__install_kubectl` dispatcher (dies), house tail.
- `bin/bash_install_app`, `bin/bash_install_jar` -- helpers; callers are exactly the five scripts above (grep-verified). Both die.
- `test-vision.sh` -- T7.1 counts `bin`+`sbin` files today at 168; untouched.
- Machine state (verified 2026-12-24): `cs` = `~/.local/share/mise/shims/cs`, errors "No version is set" until recorded; `mise registry` has `coursier` (github backend); `~/.local/share/coursier/bin` does not exist yet; `[env] _.path` prepend proven on mise 2026.12.15.

## Tasks & Acceptance

**Execution:**
- [x] `mise.toml` (repo root) -- run `install+ coursier` from the repo root, then append `[env] _.path = "~/.local/share/coursier/bin"` and `mise trust` -- the config birth; verb records `[tools] coursier`, builder adds only the env layer (the verb never hand-writes toml; the builder does).
- [x] `bin/install_bfg` -- rewrite the body: shim guard + `cs` incantation for `com.madgag` bfg + verify tail; drop curl detection, jar helper, postactivate; keep the house tail -- exemplar shape.
- [x] `bin/install_plantuml` -- same rewrite for plantuml -- exemplar shape.
- [x] `bin/install_scala_metals` -- re-point the existing worker to `cs` with bin = `~/.local/share/coursier/bin`; drop curl/apt/postactivate; keep worker/logger/emacs -- least churn; the incantation already exists.
- [x] `bin/install_ammonite` -- rewrite: guard + `cs install ammonite` + tail (`hash -r && command -v amm && amm --version 2>/dev/null`) -- REQ-07.
- [x] `bin/install_avro_tools` -- NEW: extract `install_avro_tools` from `install_data_tools`, cs-backed, Apache avro jar; fossils die here -- REQ-01 extraction; the +1 in T7.1.
- [x] `bin/install_data_tools`, `bin/bash_install_app`, `bin/bash_install_jar` -- delete -- REQ-06/07/08; die-with-last-caller (fate map, memlog 53).
- [x] run all five installs; verify every binary resolves from the launcher directory; re-run the harness light and heavy -- INV-1.

**Acceptance Criteria:**
- REQ-01: WHEN the lane lands, each of the five scripts shall resolve its binaries via `cs` and carry no venv, apt, or arch-mapping code.
- REQ-02: WHEN the lane lands, the populated `mise.toml` (the end user's file — gitignored in this repo) shall record `[tools] coursier` and carry `[env] _.path` naming the launcher directory, trusted via `mise trust`.
- INV-1: WHEN the story completes, the harness shall re-pass light and heavy with T0.2 as the sole FAIL.
- OKR-2: WHEN the story completes, no aim's text shall contradict the shipped lane behavior.

## Implementation Notes

## Plan Change Log

- 2026-12-24 (main session, builder): the lane lands — all eight tasks executed; harness light 23/1/8 + heavy 31/1/5, both exact (T0.2 the sole by-design FAIL; T7.1 = 166 PASS). Versionless-coordinate form settled by probe, and it changed the scripts: the new `cs` (Rust launcher → JVM CLI, coursier 2.1.27) parses a bare `org:name` as app-name:version — the 2-part form fails ("Cannot find app com.madgag in channels"), the trailing colon fails ("No version available in (,)"), and `::` demands a scala suffix; `latest.release` is the floating selector that carries no pin (bfg resolved 1.15.0 — newer than the dropped 1.14.0 fallback, proving the float; metals_2.13's maven-metadata `<release>` tag IS 2.0.0-RC1, so `latest.release` equals cs's own default resolution). Two incantation facts the probes forced: avro-tools' jar carries no Main-Class → `-M org.apache.avro.tool.Main` is mandatory; `cs bootstrap -o` does not create parent dirs → `mkdir -p` guards every jar script. ammonite's `cs install ammonite` proved idempotent (rc=0 over the existing `amm`). Status in-progress → built; commit awaits the maintainer's.
- 2026-12-24 (main session, post-review): the quick lens (pinned route) filed two findings, both triaged false — the version-echo row is met by the pre-install `installing ${spec}` echo that fires on every run, failures included; and the ammonite pin probe sealed live (`cs install ammonite:2.5.4` → rc=0, "Wrote ammonite", `amm` prints 2.5.4; the no-arg float restores 3.0.9; `name@version` is rejected, rc=1 — the earlier rc=0-but-3.0.9 reading was the `bash bin/...` source-branch artifact). The maintainer then renegotiated the file's owner: the end user holds `.envrc` and `mise.toml`, the library populates them where the user asks (CWD or `-C`) and requires neither under any specific location; `direnv+mise.sh` alone populates the global config. The committed pair was removed and gitignored (the maintainer's `.gitignore` edit); README's Environment section owns the decision. All six bodies' guards hardened to `command -v cs && cs --version || install+ coursier` — the versionless-shim edge now self-heals. The lane was re-seeded (the runtime pair is the user's artifact; trust persisted) and re-verified: `cs` versioned, all six binaries resolve, T7.1 = 166, harness re-passed. The frozen rows above were edited under the human's renegotiation license; leaf and plan renamed with it (slug follows title; tickets.py joins by frontmatter id).
- 2026-12-24 (main session, post-commit fix; maintainer cue on install_bfg): the script was missing the PATH configuration — the `[env] _.path` layer had been builder-appended by hand and no script carried it; a cold directory proved it (guard fires, the verb writes `[tools]` only, bfg bootstraps, the verify tail fails, rc=1). The fix lands in all five bodies: a grep-guarded ensure writes `[env] _.path = "~/.local/share/coursier/bin"` into the populated `mise.toml` — three branches: no-op when `_.path` is present; insert under an existing `[env]` when it lacks `_.path` (a second `[env]` table is a fatal duplicate-key parse error — mise drops the whole file, `[tools]` with it); append the section otherwise — then `export PATH` serves the directory process-locally so the verify tail passes in the same run (the durable layer stays the toml; the export dies with the script's process; the Never-line's mechanism is untouched). Serving without `mise trust` proved sufficient (CWD tomls are served; the verb's `.envrc` + `direnv allow` covers the prompt). Cold runs proven: fresh directory → both layers in the toml, rc=0; the sed branch preserves existing `[env]` keys; repo runs are no-op — the toml comes out byte-identical (md5). Harness re-passes light 23/1/8 + heavy 31/1/5, T0.2 the sole FAIL.
- 2026-12-24 (main session, post-commit; maintainer cue — every `cs` consumer installs coursier and carries the PATH layer): the audit found exactly five scripts calling `cs` — all compliant after the previous entry — and a sixth coursier consumer riding a dead name: `bin/install_jupyter`'s guard checked `coursier`, but the shim tree carries `cs` only (probe: `command -v coursier` → nowhere), so the guard fired every run and `coursier launch --fork almond` died at command-not-found before installing anything. Re-pointed per the epic's Never-line and REQ-04's incantation: the hardened guard, `cs launch --fork almond:${ALMOND_VERSION} -- --install --force`, and the same three-branch ensure + process-local export as the lane's five. Cold-run proof: the populated toml carries both layers; the cs leg completes — the scala kernel installs under `~/.local/share/jupyter/kernels/scala`; the residual errno=127 is the venv-era `jupyter kernelspec list` tail (jupyter off PATH), pre-existing and owned by story 3.2 (REQ-04: the kernelspec directory is the tail). The deferred-work cs-body entry carries a SETTLED append (its rule: never edit old entries). Harness re-passes light 23/1/8 + heavy 31/1/5.

## Review Triage Log

- (quick lens) install_bfg/install_plantuml/install_avro_tools/install_scala_metals — verify tails carry no version echo vs the frozen REQ-01 matrix row's "non-zero exit + version echo on failure" — **false** — refuted: each script's `echo "${name}: installing ${spec}" 1>&2` fires before every install, failures included, printing the exact requested version or the floating spec; the failure path is a non-zero exit carrying that echo. The strict "echo only on failure" reading would demand a failure-only tail neither the exemplar (`install_lsp_markdown`) nor the story's REQ-01 verification line requires — and plantuml's `--version` hits an AWT/X11 wall in this subshell, so a version flag would be the noisier tail.
- (quick lens) install_ammonite — the pinned `ammonite:${version}` spec is the one version path no probe recorded — **false** — refuted by probe (post-review, this session): `cs install ammonite:2.5.4` → rc=0, "Wrote ammonite", `amm --version` prints 2.5.4; `./bin/install_ammonite 2.5.4` → rc=0 with the pin honored, then the no-arg float restores 3.0.9 (both rc=0). The `name:version` app-spec form is accepted by `cs install` (the `name@version` form is not — rc=1, "Cannot find app"). The earlier rc=0-but-3.0.9 reading was a probe artifact: invoking via `bash bin/install_ammonite` takes the SOURCE branch (the `_` convention), listing functions without installing. The evidence gap the lens named is now closed; the shipped form stands.

## Design Notes

- Exemplar shape (from `install_lsp_markdown`): keep the house tail verbatim; the body becomes guard + one delegation + verify. The venv-era postactivate config files die with `.venv` — the exports (BFG_HOME etc.) have no shim-era home and are not recreated (nothing reads them; avro's copy even exported BFG_*).
- Version handling per tool: the optional `$1` and the `<TOOL>_VERSION` env override stay, feeding the `cs` incantation's explicit version; the hardcoded fallback pins (bfg 1.14.0, plantuml 1.2022.1, metals 0.11.6, avro 1.11.0, ammonite 2.5.4) are DROPPED — with no version requested the incantation floats and `cs` resolves (maintainer decision, 2026-12-24).
- The guard `command -v cs || install+ coursier` opens every JVM body (REQ-02); after task 1 records coursier, the guard is a belt — it also keeps cold-user runs honest.
- `cs` incantations confirm at rewrite (cell-3 door): bfg/plantuml/avro are jars (`cs launch` with main-class resolution, or `cs bootstrap -o` into the launcher dir); ammonite is `cs install ammonite`; metals keeps its existing bootstrap + `cs install bloop`.

## Verification

**Commands:**
- `ls bin/install_data_tools bin/bash_install_app bin/bash_install_jar 2>&1` -- expected: all three "No such file".
- `for t in bfg plantuml metals-emacs bloop avro-tools amm; do command -v $t; done` -- expected: each resolves under `~/.local/share/coursier/bin`.
- `find bin sbin -maxdepth 1 -type f | wc -l` -- expected: 166.
- `grep -L 'command -v cs' bin/install_bfg bin/install_plantuml bin/install_scala_metals bin/install_ammonite bin/install_avro_tools` -- expected: empty (every body carries the guard).
- `git check-ignore .envrc mise.toml` -- expected: both echoed (the populated pair is the user's runtime artifact, never the tree's).
- `./test-vision.sh && VISION_HEAVY=1 ./test-vision.sh` -- expected: re-pass; T0.2 the sole FAIL; T7.1 reports 166 ≥ 150.
