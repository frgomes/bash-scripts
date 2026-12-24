# Venv-pattern inventory — 2026-12-22

**Author:** Mary (bmad-agent-analyst) · **Feeds:** brief WS-B (`_bmad-output/brief-vision/brief-vision.md`) · **Trigger:** maintainer — the package no longer employs Python virtual environments; every use of the venv wiring must be enumerated and given one of three answers: **(a)** `mise` installs it (registry), **(b)** drop the application, **(c)** some other expedient (TBD).

## The pattern and why it is vestigial

```bash
local config="${VIRTUAL_ENV:-.venv}"/postactivate/postactivate.d/${group}-${name}.sh
```

The `postactivate.d` hook was how the venv era put an installed tool on PATH — inside a Python virtual environment that no longer exists. `direnv`+`mise` replaced that role (shims + `mise.toml`), so the whole family is dead wiring unless a script still needs it.

**Scope of the pattern** (grep, 2026-12-22): 31 files in `bin/` carry the `postactivate.d` line (29 active, 2 commented out). Confined to `bin/` — no dormant directory uses it. A wider sibling, `local bin="${VIRTUAL_ENV:-.venv}/bin"`, appears in the five `bash_install_*` helpers and ~22 of the same installers; it rides along with each script's fate below.

## Bucket 1 — registry-covered → migrate to `mise.toml`, script retires (19)

Exact registry matches (15): clickhouse (`vfox:jdx/vfox-clickhouse`), coursier (`github:coursier/coursier`), dhall (`aqua:dhall-lang/dhall-haskell`), doctl (`aqua:digitalocean/doctl`), helm (`aqua:helm/helm`), java (`core:java`), **kubectl (`aqua:kubernetes/kubernetes/kubectl` — pilot already decided)**, maven (`aqua:apache/maven`), nim (`http:nim`), node (`core:node` — boot already installs it; double reason), rust (`core:rust`), sbt (`github:sbt/sbt`), scala (`vfox:jdx/vfox-scala`), spark (`aqua:apache/spark`), terraform (`aqua:hashicorp/terraform`).

**Alias/near-name matches the exact-match inventory missed (4)** — the registry knows these under a different name:

| Script | Registry name | Backend |
|---|---|---|
| `install_azure_cli` | `azure-cli` | `pypi:azure-cli` |
| `install_databricks_cli` | `databricks-cli` | `aqua:databricks/cli` |
| `install_haskell` | `ghc` (+ `ghcup`, `cabal`) | `conda:ghc`, `aqua:haskell/ghcup-hs` |
| `install_android_sdk_tools.sh` | `android-sdk` | `vfox:jdx/vfox-android-sdk` |

## Bucket 2 — no backend → drop, or expedient TBD (10)

**Expedients sanctioned (maintainer, 2026-12-22):** **coursier** for JVM tools; **`uv tool` / `bun install -g` delegation** (the `install_lsp_markdown` pattern) for scriptable apps.

| Script | App(s) | Fate |
|---|---|---|
| `install_bfg` | bfg (jar) | **coursier** (sanctioned expedient) |
| `install_plantuml` | plantuml (jar) | **coursier** (sanctioned expedient) |
| `install_scala_metals` | metals | **coursier** (sanctioned expedient) |
| `install_jupyter` | jupyter | **`uv tool`** delegation |
| `install_data_tools` | avro-tools (jar) + rq (python) + gron | **splits three ways — all now decided:** gron → `mise.toml` (registry: `aqua:tomnomnom/gron`); avro-tools → **coursier**; rq → **drop (2026-12-24 — ledger 6)** |
| `install_dbeaver` | dbeaver | **KEEP — aim-6 rewrite:** the only bucket-2 file fitting an existing aim; rebuild on the official-tarball convention (like firefox/thunderbird), venv wiring dropped |
| `install_kafka` | kafka | **kubernetes applications (2026-12-24 — ledger 7)** — deferred, addressed later; kept, not dropped (the podman rationale superseded) |
| `install_pulsar` | pulsar | **kubernetes applications (2026-12-24 — ledger 6)** — deferred, addressed later; kept, not dropped |
| `install_wabt` | wabt | **DROP** — niche; same reversibility argument |
| `install_terraform_libvirt` | provider glue | **DROP** — not an application; the wiring belongs in terraform's own configuration |

## Bucket 3 — the pattern is already commented out (2)

- `install_commitizen:29` (`##XXX`) — commitizen is an npm package: the delegation pattern (`bun install -g commitizen`, per the `install_lsp_markdown` exemplar) fits without any registry entry.
- `install_superset:11` (`##FIXME`) — Python app; → **kubernetes-applications category (2026-12-24 — ledger 6)**, deferred.

## Related family members (not the `postactivate.d` line, but venv-born)

- **`bash_install_app` / `bash_install_jar` / `bash_install_sh` / `bash_install_tar` / `bash_install_zip`** — the five helpers default their install `bin` to `${VIRTUAL_ENV:-.venv}/bin`. The standing "decide the `bash_install_*` fate" question absorbs this: after migration, consumers want `~/.local/bin` or mise shims, not a venv.
- **`bin/venv_tool`** — the venv era itself: a CI helper that creates Python virtual environments (already uv-based). Not dead wiring so much as a survivor — retire it, or move it to project space where per-project `uv venv` remains legitimate.
- **`documentation/research/direnv_programming_languages.md`** — mentions `VIRTUAL_ENV`/`uv venv` as research prose; leave untouched (it is a record, not live code).

## Decision ledger

1. **Bucket ①: CONFIRMED (maintainer, 2026-12-22)** — all 19 migrate-and-retire, including the 4 alias renames (`azure-cli`, `databricks-cli`, `ghc`, `android-sdk`). Which ghc-family backend the haskell `mise.toml` names (ghc vs ghcup) is an implementation detail for the slicing.
2. **Expedients: SANCTIONED (maintainer, 2026-12-22)** — coursier for the JVM tools (bfg, plantuml, scala_metals, avro-tools); `uv tool` / `bun install -g` delegation for scriptable apps (jupyter, rq, commitizen, superset). "What modernize really means" now has three sanctioned answers: config-migration, delegation, coursier.
3. **`venv_tool`: RETIRE (maintainer, 2026-12-22)** — verified zero references anywhere in the repo (grep, 2026-12-22; only its own git history), so nothing needs re-pointing.
4. **`bash_install_*`: still open** — the venv-defaulted `bin` lines are now a concrete input to the fate decision.
5. **The last five: DECIDED (maintainer, 2026-12-22, proposal accepted)** — drop terraform_libvirt, kafka, pulsar, wabt; keep dbeaver on an aim-6 tarball rewrite. **The venv-pattern workstream now has zero open files: all 31 carry a fate.**
6. **rq: DROP; superset + pulsar: kubernetes applications (maintainer, 2026-12-24)** — rq drops outright: the `uv tool` routing dies with it, `__install_rq` leaves with `install_data_tools`, and the file's retirement (plus `bash_install_jar`'s death — its last caller leaves with avro-tools' extraction) rides epic-sanctioned-expedients' JVM lane. Superset and pulsar move to a new kubernetes-applications category, addressed later — superset leaves the delegation lane, pulsar leaves the drop list (kept, deferred); their venv-era scripts stay in `bin/`, and pulsar keeps `bash_install_tar` alive — tar dies with the category.
7. **kafka joins the kubernetes-applications category (maintainer, 2026-12-24)** — kafka leaves epic-retirement-sweep's drop list with pulsar; the category is superset, pulsar, and kafka, addressed later. E4's drops shrink to wabt and terraform_libvirt.

## Final tally — every venv-pattern file has a fate

| Fate | Scripts |
|---|---|
| **Migrate to `mise.toml`, retire** | the 19 bucket-① scripts, plus gron (inside `install_data_tools`) — 20 registry-backed tools |
| **Coursier expedient** | bfg, plantuml, scala_metals, avro-tools (inside `install_data_tools`) |
| **Delegation (`uv tool` / `bun -g`)** | jupyter — rq dropped and superset moved to kubernetes applications (2026-12-24); commitizen exited |
| **Aim-6 tarball rewrite** | dbeaver |
| **Drop** | wabt, terraform_libvirt — pulsar and kafka moved to kubernetes applications (2026-12-24) |
| **Kubernetes applications (deferred)** | superset, pulsar, kafka — the new category, addressed later (2026-12-24) |
| **Retire outright** | `venv_tool` (zero references, verified) |

The only venv-family item still open is the standing **`bash_install_*` fate** — its five helpers' `${VIRTUAL_ENV:-.venv}/bin` defaults are now concrete input to that decision, not a separate question. The ~22 sibling `bin="${VIRTUAL_ENV:-.venv}/bin"` lines inside the installers above disappear with each script's rewrite.
