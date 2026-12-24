---
title: 'The plain batch: fourteen bucket-① scripts and gron install through install+; their installers retire'
type: feature
ticket: '2'
created: '2026-12-24'
status: done
baseline_revision: '64d82c4e72fed783e4947957cb3040a2024b1ba9'
route: full
route_source: auto
risk: medium
review: 'quick'
review_source: 'pinned'
lenses_ran: ['quick']
review_loop_iteration: 0
context:
  - bin/install+
  - bin/install_data_tools
  - test-vision.sh
  - _bmad-output/venv-pattern-inventory-2026-12-22.md
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-06 (plain batch), REQ-07 (gron ownership), INV-1 (harness gate), INV-2 (aim drift), INV-3 (no root, no distro), OKR-2 (zero drift)

**Problem:** The verb's registry path ran only at pilot scale (kubectl). The 14 remaining bucket-① tools still ride venv-era installers whose decisions rot in place, gron hides inside `install_data_tools`, and java/node/rust duplicate the boot chain's global claims.

**Approach:** Exercise the frozen verb at scale — retire the 14 scripts (git rm), extract gron from `install_data_tools` (avro-tools + rq stay), re-point the dangling callers mechanically; the maintainer types the 15 `install+` records into per-directory recording homes of their own choosing (hitl); the harness re-passes light and heavy.

## Boundaries & Constraints

**Always:** INV-1 — harness re-passes light+heavy from the root copy (sole FAIL is T0.2's by-design one). INV-2 — harness or aims text changes before close on drift. INV-3 — no sudo, no distro package manager. `bin/install+` is EXERCISED, NEVER EDITED (S1's frozen proof: five cells, ladder, hybrid recording, first-backend-wins). Recording home is per-directory — the CWD's or `-C`-directed `mise.toml`, never a home-level accumulating config. Boot chain untouched: the committed five (`rust@stable uv@latest bun@latest node@lts java@lts`, direnv+mise.sh:51); java/node/rust keep their global claims. The repo stays pristine: no `.envrc`, no `mise.toml` as repo furniture — fixtures deploy their own (T2.3/T5.3 precedent).

**Never:** Edit `bin/install+`. Touch `direnv+mise.sh` or `test-vision.sh`. Touch `install_data_tools`'s avro-tools/rq lines or retire the file (epic-sanctioned-expedients). Rewrite the cell-3 shims (bfg, plantuml, scala_metals, jupyter, superset, commitizen) or the cell-4 tarballs (dbeaver, kafka, pulsar, wabt) — epic-sanctioned-expedients; drop the apps — epic-retirement-sweep. Give the verb a `-g` door. Commit or push without the maintainer's word.

## I/O & Edge-Case Matrix

| ID | Scenario | Input / State | Expected Output / Behavior | Error Handling |
|----|----------|--------------|---------------------------|----------------|
| REQ-06 | Registry path at scale | `install+ -C "$T" <tool>` for the 12 plain-bucket tools + gron, post-retirement | each records `<tool> = "<spec>"` into `$T/mise.toml`; each resolves via a mise shim | No error expected |
| REQ-06 | Sibling ambiguity | `install+ scala` / `install+ terraform` — `install_scala_metals` / `install_terraform_libvirt` survive S2 (n=3 / n=9) | cell-5 sibling list (azure shape); rc=1; nothing recorded; `install+ registry:scala` records | user retypes with the selector |
| REQ-06 | First-backend-wins | `install+ -C "$T" dhall` (likewise maven, spark, terraform) | the registry's first backend (`aqua:`) delivers; install resolves | No error expected |
| REQ-06 | Boot runtimes non-compete | `install+ -C "$T" node@22`; then check root and `$T` | `$T` serves 22.x; root still serves boot's node@lts; version-keyed siblings, nothing overridden | No error expected |
| REQ-06 | Recording home | inspect `$T/mise.toml` and `~/.config/mise/config.toml` after the batch | decisions sit in `$T`'s manifest; the global config is unchanged (the boot five) | No error expected |
| REQ-06 | Scripts retire | `ls bin/install_*` after the batch | the 14 names are gone; T7.1 = 176, floor ≥150 passes | No error expected |
| REQ-06 | Fallout re-points | `install_jupyter` / `install_scala_metals` / `bash_install_npm` fallbacks | fallbacks reach `install+ coursier` / `install+ node` in-invocation | No error expected |
| REQ-06 | lsp family bootstrap | 13 × `bin/install_lsp_{bash,css,dockerfile,elm,graphql,html,json,php,purescript,typescript,vimrc,vue,yaml}` L6 — unconditional `${dir}/install_node` | the line is deleted — boot provides node/npm (64d82c4); the exemplar `install_lsp_markdown` carries no bootstrap line (OQ-1 → (a)) | No error expected |
| REQ-07 | gron via the registry | `install+ gron`; inspect `install_data_tools` | gron recorded under `aqua:tomnomnom/gron`; the file carries no gron and keeps avro-tools + rq | No error expected |
| INV-1 | Harness gate | `./test-vision.sh; VISION_HEAVY=1 ./test-vision.sh` from the root copy | light and heavy re-pass; the sole FAIL is T0.2's by-design one | a failure blocks completion |

</frozen-after-approval>

## Code Map

- `bin/install+` — FROZEN verb, exercised only. Routing facts probed (registry line counts): post-retirement, 13 of 15 record on the plain form (no `install_<name>*` glob survives for them); **scala/terraform stop on the cell-5 sibling form** (globs `install_scala_metals` / `install_terraform_libvirt` survive S2 by boundary; n=3 / n=9) — `registry:` is the door.
- The 14 scripts — `git rm`: `bin/install_{clickhouse,coursier,dhall,doctl,helm,java,maven,nim,node,rust,sbt,scala,spark,terraform}`. All exist with exact inventory names (memlog 39). Nothing outside the callers below references them; the verb's stale comment at `bin/install+:268` stays (never edited).
- `bin/install_data_tools` — L94-145 `install_gron` EXTRACTS (the block dies; `avro-tools` L3-39, `rq` L43-91, the `__install_kubectl` house-tail dispatcher stay). Post-extraction the tail lists exactly two functions.
- Dangling callers (retirement fallout, S1's re-point precedent):
  - 13 × `bin/install_lsp_{bash,css,dockerfile,elm,graphql,html,json,php,purescript,typescript,vimrc,vue,yaml}` L6 — unconditional `${dir}/install_node` — **OQ-1**.
  - `bin/bash_install_npm` L16 — `which npm || install_node` → `|| install+ node` (S1's guarded-fallback shape).
  - `bin/install_jupyter` L12, `bin/install_scala_metals` L7 — `command -v coursier || ${dir}/install_coursier` → `|| install+ coursier` (memlog 45's re-point; the guard stays live — coursier is not in the boot five).
- Sibling survivors: `bin/install_scala_metals` (→ epic-sanctioned-expedients), `bin/install_terraform_libvirt` (→ epic-retirement-sweep). `bin/install_ammonite` rides `bash_install_app` — unaffected.
- `test-vision.sh` — untouched. T7.1 (`find bin sbin -maxdepth 1 -type f`, 190 today) floor ≥150 absorbs 176. T5.3/T5.4 unaffected.
- `~/.config/mise/config.toml` — the boot five (bun/java/node/rust/uv = direnv+mise.sh:51 verbatim, memlog 46); the recording-home inspection target.
- Pristine tree: no root `.envrc`/`mise.toml`, tracked or untracked (memlog 34-37); `.venv/` gitignored, no postactivate wiring.

## Tasks & Acceptance

**Execution:**
- [x] `bin/install_{clickhouse,coursier,dhall,doctl,helm,java,maven,nim,node,rust,sbt,scala,spark,terraform}` -- `git rm` all 14 -- REQ-06 scripts retire; boot provides java/node/rust (64d82c4), the venv-era wiring is dead
- [x] `bin/install_data_tools` -- delete the `install_gron` function (L94-145); avro-tools/rq/dispatcher untouched -- REQ-07 gron ownership
- [x] `bin/bash_install_npm` L16, `bin/install_jupyter` L12, `bin/install_scala_metals` L7 -- re-point the fallbacks to `install+ node` / `install+ coursier` -- retirement fallout, mechanical (S1 precedent; memlog 45)
- [x] 13 × `bin/install_lsp_*` L6 -- delete the unconditional `${dir}/install_node` line -- REQ-06 retirement fallout; boot provides node (64d82c4); OQ-1 resolved (a)
- [x] HITL checkpoint -- the maintainer types each `install+ <tool>` (scala/terraform via `registry:`) in the directory they name; the builder inspects the results -- the recording home is the user's word (story Notes). **WAIVED (maintainer, 2026-12-24)** -- "skip that, tested many times"; the `-C`-driven battery and the recorded installs stand as the proof (F3's reasoning)
- [x] Edge cases -- exercise every matrix row through the Verification commands (harness + CLI are this repo's test vehicle)

**Acceptance Criteria:**
- REQ-06: WHEN the batch lands, all 14 `install_*` scripts shall be gone from `bin/`, and each of the 14 plus gron shall install through the verb's registry path, recording into the typed directory's `mise.toml` and resolving via a mise shim.
- REQ-06: WHEN the verb records java, node, or rust per-directory, the boot chain's global claim shall stand unchanged (the boot five in `~/.config/mise/config.toml`).
- REQ-06: WHEN a registry name lists dual backends (dhall, maven, sbt, spark, terraform), the verb shall record the registry's first backend.
- REQ-07: WHEN gron installs via the verb, `install_data_tools` shall no longer install gron and shall still install avro-tools and rq.
- INV-1: WHEN the batch lands, the harness shall re-pass light and heavy from the root copy, the sole FAIL being T0.2's by-design one.
- INV-2: WHEN shipped behavior contradicts README's nine aims, the harness or aims text shall change before close.
- INV-3: WHEN the 15 install, neither sudo nor the distro package manager shall be invoked.
- OKR-2: WHEN the harness re-passes, no aims text shall contradict the shipped behavior.

## Implementation Notes

## Plan Change Log

- 2026-12-24 (main session, bmad-build resume): OQ-1 resolved (a) — the 13 lsp scripts' unconditional `${dir}/install_node` line is deleted. The maintainer's "carry on with implementation" approved the plan; the plan's own evidence encoded (a): Design Notes (the exemplar carries no bootstrap line; memlog 45; the sanctioned-expedients npm→bun rewrite lands clean), the zero-dangling verification expectation, and the two-scenario contract where a guard never fires. Checkpoint 1 passed on the same word; status draft → ready-for-dev → in-progress.
- 2026-12-24 (main session, step-03 close): R6 expectation refined by battery evidence — 11 of 15 resolve via a same-named shim; 4 ship differently-named executables that resolve too (coursier→`cs` at `installs/coursier/2.1.27/bin/cs`; maven→`mvn` at `installs/maven/3.10.3/apache-maven-3.10.3/bin/mvn`; spark→`spark-submit`/`pyspark`; rust→`cargo`/`rustc` via boot rustup). `mise current` proves all 4 installed and active (maven 3.10.3, spark 4.1.1). The row's intent (each resolves via a mise shim) holds; the probe name was the defect.
- 2026-12-24 (main session, step-03 close): data_tools seam grep fixed — the plan's `^function (install_avro_tools|install_rq)$` anchored `$`, but the declarations end ` {` (install_avro_tools L3, install_rq L43 confirmed in the file). The code was right; the command was malformed. Pattern now `^function install_(avro_tools|rq)` → 0 and 2.
- 2026-12-24 (main session, step-03 close): harness runs require an activated shell — `eval "$(mise activate bash)"` (AGENTS.md subshell rule). A bare subshell lacks the shim dir and skips T1.4 (bun), scoring 22/1/9 instead of the plan's 23/1/8; activated, light = 23/1/8 and heavy = 31/1/5, both exact, sole FAIL T0.2 by design. Status in-progress → in-review (step-04).
- 2026-12-24 (main session, maintainer's word): HITL checkpoint WAIVED -- "skip that, tested many times." The checkbox closes on the maintainer's waiver; the `-C`-driven battery (the `-C`-directed directory IS the typed directory's manifest — F3) and the 15 recorded installs stand as the proof. The plan's status is unchanged (built); the story's hitl gate is satisfied.

## Review Triage Log

- F1 (memlog 52 dangling) — low → patch. The Design Notes cited "memlog 52"; the memlog holds 48 lines, and the RUN-branch fact lives in the Cell-3 verdict at line 45. The plan's other four citations (34-37, 39, 45, 46) resolve as exact file lines, so 52 broke the plan's own convention. Corrected to 45.
- F2 (citation-convention split) — low → defer. The story Notes and the fold-back entry cite memlog entry numbers (resolving only under a line−4 offset: 48 lines / 43 entries); the plan cites exact lines. The story is a frozen leaf and the fold-back entry is history — neither is rewritable. Recorded for the next fold-back to settle one convention.
- F3 (HITL open at in-review) — false. The open checkbox is the design: the story carries `hitl: true`, step-05 names unfinished tasks in the summary, and the recording-home criterion is proven by the `-C`-driven battery (the `-C`-directed directory IS the typed directory's manifest). The maintainer's typing is the handoff, not a gap.
- F4 (dead self/dir locals in 13 lsp workers) — low → patch. OQ-1(a)'s deletion orphaned the workers' only consumer; the house tail re-declares its own `local self` (install_lsp_bash L10), and the exemplar `install_lsp_markdown` carries no such locals. Both lines removed from all 13 (line-addressed — the tail's identical self line survives); bash -n clean on all 13.
- F5 (plan lacks the house trailing byte) — low → patch. The plan ended `)` with no 0x0a while the sibling story file carries the byte (memlog F8 convention). Appended.
- F6 (memlog `updated:` stale) — low → patch. Frontmatter read 2026-12-23T11:32 below four 2026-12-24 entries. Bumped at the S2 entry's append.
- F7 (untracked tarball-convention record) — low → defer. A separate session's artifact (cell-4 family → epic-sanctioned-expedients by boundary), unreferenced by plan or memlog, no convening entry yet. Whether it joins this batch's commit or the expedients epic's record is the maintainer's call at commit time. Recorded.
- F8 (context lists name the deleted bin/install_node) — low → patch. The fold-back trimmed S1's context of the retired bin/install_kubectl on the same grounds (the trace flagged it missing_context). Trimmed from tickets.toml entry 2 and the plan frontmatter; the story leaf keeps its historical list.
- F9 (epic INV-1 literal vs practice) — low → defer. Inherited from S1: the epic's literal zero-FAIL gate vs the recorded practice (T0.2 by-design on the maintainer's HOME). The deferral ("Rose's cold-user re-pass — INV-1's literal zero-FAIL gate") already carries it; the epic's close reconciles the wording. Recorded.

## Design Notes

- **Ordering: retirement precedes the hitl typing.** While a script lives, an n>1 name clashes (helm 10, rust 7, terraform 9, scala 3, java 3, maven 2, nim 2); post-retirement the same name records — except scala/terraform, whose sibling globs survive S2. The hitl therefore runs against the retired tree: 13 plain, 2 via `registry:`.
- **The sibling stop is the verb's designed door, not a defect.** `install+ scala` post-retirement prints the azure-shape list and stops; `install+ registry:scala` records (proved live, brainstorm entry 47). The siblings leave the tree only in their own epics.
- **First-backend-wins needs no verb change**: `mise use -y` resolves the registry line's first backend — `aqua:` for dhall/maven/spark/terraform, `github:` for sbt (validated, brainstorm entries 37/47). The battery re-proves by installing and inspecting the delivered backend.
- **Nested `install+` under a transfer takes the RUN branch** — bash resets `_` on a plain invocation (memlog 45), so the re-pointed fallbacks work when the parent script arrives via `install+ lsp_json` / `install+ data_tools`.
- **Pristine tree discipline**: the battery runs in `mktemp` fixtures (T2.3/T5.3 precedent); the hitl directory is the maintainer's; the repo root carries no `.envrc`/`mise.toml` before or after.
- **Boot non-compete mechanism** (brainstorm entry 23): the install tree is a shared version-keyed cache — `installs/node/` holds 22.x and the boot lts as siblings; the global config is a claim, not a location. The pin probe re-proves it.

## Verification

**Commands:**
- `T=$(mktemp -d); for t in clickhouse coursier dhall doctl helm java maven nim node rust sbt spark gron; do install+ -C "$T" "$t"; done; cat "$T/mise.toml"` -- expected: 13 tools recorded (`[tools]` block); gron under the registry's `aqua:tomnomnom/gron`
- `T=$(mktemp -d); install+ -C "$T" registry:scala; install+ -C "$T" registry:terraform; grep -E '^(scala|terraform) ' "$T/mise.toml"` -- expected: both recorded (the sibling door)
- `T=$(mktemp -d); (cd "$T" && install+ scala); echo rc=$?` -- expected: sibling list on stderr, rc=1, `$T/mise.toml` absent (nothing recorded, no plumbing)
- `T=$(mktemp -d); install+ -C "$T" dhall; (cd "$T" && eval "$(direnv export bash 2>/dev/null)" && command -v dhall && mise current dhall)` -- expected: aqua-first backend delivers; dhall resolves via the installs dir (likewise maven, spark, terraform)
- `T=$(mktemp -d); install+ -C "$T" node@22; (cd "$T" && eval "$(direnv export bash 2>/dev/null)" && node --version); node --version; grep -A8 '\[tools\]' ~/.config/mise/config.toml` -- expected: `$T` serves 22.x; root serves boot's node@lts; global config still the boot five
- `for t in clickhouse coursier dhall doctl helm java maven nim node rust sbt spark gron; do T=$(mktemp -d); install+ -C "$T" "$t"; (cd "$T" && eval "$(direnv export bash 2>/dev/null)" && command -v "$t"); done; for t in scala terraform; do T=$(mktemp -d); install+ -C "$T" registry:$t; (cd "$T" && eval "$(direnv export bash 2>/dev/null)" && command -v "$t"); done` -- expected: all 15 resolve via a mise shim; 11 via a same-named shim, and 4 ship differently-named executables that resolve too -- coursier→`cs`, maven→`mvn`, spark→`spark-submit`/`pyspark`, rust→`cargo`/`rustc` (boot rustup); runs against the retired tree
- HITL (the maintainer types): each `install+ <tool>` in the maintainer's named directory; then `cat <dir>/mise.toml` and `grep -A8 '\[tools\]' ~/.config/mise/config.toml` -- expected: the 15 decisions sit in the named directory's manifest; the global config is unchanged
- `for t in clickhouse coursier dhall doctl helm java maven nim node rust sbt scala spark terraform; do [[ -e bin/install_$t ]] && echo "STILL: $t"; done; find bin sbin -maxdepth 1 -type f | wc -l` -- expected: no STILL lines; 176
- `grep -c gron bin/install_data_tools; grep -cE '^function install_(avro_tools|rq)' bin/install_data_tools` -- expected: 0 and 2
- `grep -rn 'install_node\|install_coursier' bin/ sbin/` -- expected: only `bin/install+:268`'s frozen comment (no dangling callers)
- `./test-vision.sh; VISION_HEAVY=1 ./test-vision.sh` -- expected: light 23/1/8, heavy 31/1/5; the sole FAIL is T0.2 (by design); T5.3/T5.4 ok; T7.1 = 176 PASS
- `git status --short` -- expected: no `.envrc` and no `mise.toml`, tracked or untracked (the repo stays pristine)
