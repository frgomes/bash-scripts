---
title: 'The install+ verb pilot: registry discovery, ladder, hybrid recording — kubectl first'
type: feature
ticket: '1'
created: '2026-12-23'
status: built
baseline_revision: '010f5699203e41ad21826ffecbf2f89b382f85db'
route: full
route_source: auto
risk: medium
review: quick
review_source: pinned
lenses_ran: [quick]
review_loop_iteration: 0
context:
  - bin/install_kubectl
  - test-vision.sh
  - _bmad-output/venv-pattern-inventory-2026-12-22.md
  - _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/brainstorm-mise-provisioning-shape.md
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-01, REQ-02, REQ-03, REQ-04, REQ-05 · INV-1, INV-2, INV-3 · OKR-2

**Problem:** The 20 venv-pattern tools ride bespoke installers with the maintainer's where/what decisions baked in — decisions that rot in place (`install_firefox` pins 159.0.1 beside a 161.0.1 URL) — while the user drove the verb but never the decision. The re-cut epic calls for one generic verb that keeps the user the driver.

**Approach:** One `install+` bash script in `bin/` orchestrating mise non-interactively: registry discovery with ambiguity-grep; five-cell routing (registry → ladder + record; script-only → transfer; clash → warn+stop showing both resolutions; miss → fuzzy info); `-C` chdir; the `registry:` selector. The version ladder probes `mise ls-remote <tool>@<channel>`; recording delegates to `mise use -y` (channel/latest verbatim; explicit version pinned). kubectl is the first registry-path proof; T5.3 re-points at the verb; `install_kubectl` retires.

**Decision (OQ-1, maintainer 2026-12-23 — previously tested, sufficiently validated; do not re-test):** the boot chain serves. `direnv+mise.sh` wires direnv + mise via `use_mise` (`mise install` + `direnv_load mise direnv exec`); a directory carrying `.envrc` (`use_mise`) + `mise.toml` is the sufficient plumbing for its tools — `cd dir && install+ kubectl` and `install+ -C dir kubectl` both reach it. No bashrc line; T5.4 stays `command -v kubectl`. The verb deploys the plumbing itself: `mise.toml` via `mise use -y`, `.envrc` if absent, `direnv allow .` when direnv exists.

**Two scenarios (maintainer clarification, 2026-12-23):** (1) login — bashrc runs the boot chain; direnv and mise are wired and immediately available; cd/prompt serves. This is the harness environment and the user experience. (2) probe subshell that has not crossed the login gate — bashrc unsourced; `eval "$(mise activate bash)"` is the required instruction. A failure to serve in (2) is a shell artifact, never a verb or boot-chain defect.

## Boundaries & Constraints

**Always:** INV-1 — harness gate: light+heavy re-pass from the root copy, zero FAILs. INV-2 — aim drift: harness or aims text changes before close. INV-3 — no sudo, no distro package manager in the verb.

**Never:** Touch the boot chain `direnv+mise.sh` (S3's second-caller manifest, REQ-10). Retire or edit the other `install_*` scripts (S2: the 14 + gron; S3: the four aliases) or `install_data_tools` (S2 owns it — its dispatcher's vestigial `__install_kubectl` name is a copy-paste artifact, not a kubectl installer). Keep a per-tool knowledge table (the registry is the catalog). Hand-write toml (mise writes it). Create a home-level accumulating config (per-directory, user-directed).

## I/O & Edge-Case Matrix

| ID | Scenario | Input / State | Expected Output / Behavior | Error Handling |
|----|----------|--------------|---------------------------|----------------|
| REQ-01 | Registry path (cell 1) | `install+ kubectl` in an empty dir | registry hit → ladder → `mise use -y` records; `./mise.toml` carries kubectl; install resolves | No error expected |
| REQ-03 | `-C` chdir | `install+ -C <dir> kubectl` | records into `<dir>/mise.toml` (mkdir -p first) | No error expected |
| REQ-05 | Ladder + hybrid | `install+ node` / `install+ kubectl@1.31.0` | node → records `node = "lts"`; explicit version → recorded verbatim (pin) | channel absent → next rung (stable, ga, latest, newest by created_at) |
| REQ-04 | Ambiguity (cell 5) | `install+ azure` | lists registry matches (~5, backends shown); stops; records nothing; exit ≠ 0 | user retypes a specific name |
| REQ-04 | Transfer (cell 2) | `install+ firefox` | registry miss + `bin/install_firefox` exists → exec-transfer with args | — |
| REQ-04 | Clash (cell 3) | `install+ helm` (registry + `install_helm`) | warns showing BOTH resolutions (`install_helm` / `install+ registry:helm`); stops; exit ≠ 0 | `registry:` selector forces the registry side |
| REQ-04 | Fuzzy miss (cell 4) | `install+ firefoox` | similar-name info ("we found something similar"); stops; exit ≠ 0 | never decides for the user |
| REQ-02 | T5.3 re-point | heavy harness run | T5.3 passes via the verb-installed kubectl; no `install_kubectl` reference remains in test-vision.sh | — |
| INV-1 | Harness gate | light + heavy from the root copy | zero FAILs | a failure blocks completion |

</frozen-after-approval>

## Code Map

- `bin/install+` — NEW verb. House dispatcher tail verbatim (sourced → list functions; executed → run the last `__` function with `"$@"`); dispatcher function `function __install+` (`+` in function names is proven: `__apt+_Debian`). Executable bit required; repo `bin/` is already on PATH via `bashrc:98`.
- `bin/install_kubectl` — RETIRES (git rm): `install_kubectl` (L4-52), `install_kubectl_stash` (L55-104), dispatcher (L106-120); the `postactivate.d/250-kubectl.sh` wiring dies with it. Outside the four helpers below, nothing calls it.
- `bin/kubectl_certs` L4 · `bin/kubectl_events` L4 · `bin/kubectl_stats` L5 · `bin/kubectl_stats_cluster` L5 — each `which/command -v kubectl || install_kubectl` → re-point to `|| install+ kubectl` (retirement fallout; mechanical).
- `test-vision.sh` — T5.3 (L183-187, inside `VISION_HEAVY==1`) runs `if install_kubectl`; T5.4 (L189-193) `command -v kubectl`; T7.1 (L226-231) counts ALL files in bin/+sbin/ with threshold `n -ge 150` (dropping one file keeps it passing); header comment L14 mentions kubectl.
- `bashrc` L85-104 — boot chain: `__bash_bootstrap_direnv+mise` sources `direnv+mise.sh` (:104); :96 prepends `$HOME/bin` — where the stale `~/bin/kubectl` symlink (→ `~/tools/kubectl-1.31.0/./kubectl`) shadows the mise-served kubectl until retirement cleanup removes it. No bashrc change; serving is the boot chain's.
- Serving mechanism (verified 2026-12-23, `~/bin` stripped): `use_mise` — `direnv exec <dir> which kubectl` → `~/.local/share/mise/installs/kubectl/latest/kubectl`. The verb's job ends at record + plumbing; availability follows on cd/prompt.
- root `mise.toml` + `.envrc` — **carried by neither** (maintainer correction, 2026-12-23: the codebase is pristine; the tenet starts at home — we dogfood our own food, so the repo accumulates no config of its own). The verb deploys both per-directory, on instruction; the tests that need a manifest deploy a fixture — T2.3's precedent (`test-vision.sh:123`), now T5.3/T5.4's. S3's cold boot deploys its own fixture the same way.
- `direnv+mise.sh` L50-55 — `__mise_install_user_global_applications` runs `$HOME/.local/bin/mise use -g bun@latest node@lts uv@latest` — the second-caller precedent; S3 territory, untouched here.
- mise facts (probed 2026-12-23): `mise use -y tool@latest` records `"latest"` verbatim; `tool@lts` records `"lts"`; explicit version records verbatim; `--pin` writes the resolved version (not needed — the hybrid rides `--fuzzy`, mise's default). `mise ls-remote tool@lts` non-empty ⟺ the channel exists; `-J/--json` carries `created_at`; plain `[tools]` files need no trust; per-dir config auto-detects; registry = 1105 entries, `name␉backends` format; `grep azure` matches 5.

## Tasks & Acceptance

**Execution:**
- [x] `bin/install+` -- create the verb: parse `-C <dir>` (getopts), `<tool>[@<version>]`, `registry:` prefix → cell routing → ladder → `mise use -y` recording → deploy the plumbing (`.envrc` carrying `use_mise` if absent; `direnv allow .` when direnv exists) → transfer/fuzzy/warn per matrix -- the sole interface (REQ-01, REQ-03, REQ-04, REQ-05)
- [x] `bin/kubectl_certs`, `bin/kubectl_events`, `bin/kubectl_stats`, `bin/kubectl_stats_cluster` -- re-point the four fallback lines to `install+ kubectl` -- retirement fallout
- [x] `bin/install_kubectl` -- git rm -- REQ-02's retirement; its postactivate wiring dies with it
- [x] `test-vision.sh` -- re-point T5.3/T5.4 onto a deployed fixture dir (mktemp): `install+ kubectl` inside it, grep ITS `mise.toml`; T5.4 serves inside the fixture via `eval "$(direnv export bash)"` — the boot chain's own mechanism, self-contained, not the invoking shell's served state; fix both messages; refresh the header comment -- REQ-02
- [x] root `mise.toml` + `.envrc` -- **leave the repo**: `git rm -f` both; the manifest lives where the user (or the test) puts it, never as repo furniture -- REQ-02/REQ-03 + the maintainer correction of 2026-12-23
- [x] `$HOME/bin/kubectl` -- remove the stale symlink (→ `~/tools/kubectl-1.31.0/./kubectl`) and the orphaned `~/tools/kubectl-1.31.0/` tree -- retirement cleanup; unshadows T5.4 so `command -v kubectl` proves the boot-chain path
- [x] Edge cases -- exercise every matrix row through the Verification commands (harness + CLI are this repo's test vehicle; no separate unit framework)

**Acceptance Criteria:**
- REQ-01: WHEN a registry-known tool installs via `install+`, the verb shall hold no per-tool branch for that name.
- REQ-02: WHEN the heavy harness runs T5.3, it shall pass against the verb-installed kubectl, and test-vision.sh shall reference no `install_kubectl`.
- REQ-04: WHEN the verb stops on an informational cell (grep list, clash, fuzzy), it shall record nothing and exit non-zero.
- REQ-05: WHEN no explicit version is given, the verb shall probe lts, then stable, then ga via `mise ls-remote`, record the first channel that exists, else `latest`, else the newest by created_at.
- INV-1: WHEN the story completes, `test-vision.sh` light+heavy from the root copy shall report zero FAILs.
- INV-3: WHEN the verb runs, it shall invoke neither sudo nor the distro package manager.
- OKR-2: WHEN the harness re-passes, no aims text shall contradict the shipped behavior.

## Implementation Notes

**Builder record (2026-12-23):**

- **Clash gate — the frozen matrix beats the Design Notes' wording.** Design Notes say clash = registry exact hit AND `bin/install_<name>*` glob exists; read literally that clashes `node` (bin/install_node exists) — but REQ-05's row and Verification command 2 require `install+ node` to RECORD `node = "lts"`. Resolved in the matrix's favour: clash additionally requires registry-name AMBIGUITY (the `grep` count N > 1). N = 1 means the name carries one truth — the script's coexistence changes how, not which. Verified against the real tree: helm (script + exact + N=9) clashes; node (script + exact + N=1) records; kubectl (no script post-retirement, exact, N=6) records; firefox (script, registry miss) transfers; azure (no exact script, sibling `install_azure_cli` glob + exact hit + N=5) lists the five matches. All eight matrix rows pass through the Verification battery.
- **Transfer needs `_` pinned.** `_` is exported and the exec'd child inherits it verbatim: a plain `exec bin/install_firefox` lands the child's house tail in its SOURCE branch (function listing, installer never runs — caught by V6's output). Fix: `_="$script_exact" exec "$script_exact" ...`. The bare-version positional is shifted and re-passed as the script's `$1`, so both `<tool> <version>` and `<tool>@<version>` preserve the old scripts' version-argument muscle memory.
- **T7.1 is net zero, not minus one.** The plan predicted the count drops by one (189); `bin/install+` is a new file in the counted set, so 190 − 1 + 1 = **190**. The `≥ 150` gate passes either way; the measured number is recorded here.
- **Harness heavy probe must fire the direnv hook once.** `bash -i -c` never draws a prompt, so the PROMPT_COMMAND-driven `_direnv_hook` never runs and the root `.envrc` is never evaluated — T5.4 would fail on a serving artifact, not a defect (scenario 2's gate rule). The probe fires `_direnv_hook` explicitly, exactly what cd/prompt does in scenario 1; T5.4 then resolves `~/.local/share/mise/installs/kubectl/latest/kubectl` — the boot-chain path, unshadowed. *(Superseded by the correction round below: the fixture-form T5.4 self-serves — no hook crutch.)*
- **Results:** light 23 pass / 1 fail / 8 skip (sole FAIL T0.2 — rgomes, by design; the cold-user gate is rose's); heavy **31 / 1 / 5** vs the 30/1/6 baseline — the extra pass is T1.4 (bun): it was Run 5's sixth skip ("bun not on PATH" at `fc6649a`); bun has since entered the global mise config. Environmental drift since Run 5, not this story's doing.
- Retirement cleanup went one step past the stale `~/bin/kubectl` symlink: the orphaned `~/tools/kubectl-1.31.0/` tree (sanctioned), plus `~/tools/kubectl-stash-0.43.0-rc/` and both `.venv/postactivate/postactivate.d/250-kubectl*.sh` wirings — `install_kubectl_stash` retires with the same git-rm'd script, and L61 sanctions the postactivate wiring's death with it.

**Patch round (2026-12-23, post step-03 quick-lens review — F1, F2, F3, F6, F8):**

- **F1 — the helpers re-eval, helper-side; the verb cannot cross the process boundary.** Probe (boot-chain shell, fresh unserved dir, hook never fired): `install+ kubectl` records + deploys, but `command -v kubectl` → not found — `install+` runs as a CHILD process, so an in-process PATH export dies with it; only file plumbing persists, and the verb already deploys it. Layer (b) is therefore structurally unavailable, and (a) is the fix: each helper's fallback becomes `{ install+ kubectl && eval "$(direnv export bash 2>/dev/null)"; }` — the boot chain hook's own mechanism (`_direnv_hook` is literally that eval), direnv being on PATH in both scenarios (probed). Evidence: all four helpers' first run from a fresh unserved dir reach their kubectl call — certs/events exit 0 with "No resources found" against the live cluster; stats/stats_cluster reach `kubectl api-resources` and then die on the PRE-EXISTING `mkString: line 5: 1: unbound variable` bug (rc=1 identical on the preserved path with kubectl pre-served — not the fallback's doing; a house-function bug for another day). The Design Note's job-end contract stands: the verb's job ends at record + plumbing; the CALLER re-evals.
- **F2/F3 — one measure: the full-line grep is both the match list and the count.** The matrix probed under both candidates: full-line grows every N (azure 5 — the Code Map's recorded fact, the frozen row's "~5"; helm 10) while node stays 1 — its record path (V2) — and name-contains prints 4 for azure and drops azd, contradicting both recorded facts. So `n` is now the match list's own line count (`grep -c .`): the gate's N and the printed N are the same number. F2: the sibling form's why-clause now names the ambiguity that fired — `5 entries match "azure"; it IS one registry name (pypi:azure-cli), yet install_azure* scripts live in bin/ too` — while the bare-miss form keeps "it is not one registry name" (true there). V4's behavior is unchanged: list + rc=1 + nothing recorded.
- **F6 — the version slot guards a leading `-`.** `install+ kubectl -C dir`: getopts stops at `kubectl`, so `-C` fell into the bare-version slot → `mise use -y kubectl@-C` → mise's "must not start with '-'". Now caught before the record: usage message, exit 1 — rc verified unmasked (the review probe's rc had been pipe-masked). `install+ -C dir kubectl` (the correct form) is unaffected (V1).
- **F8 — trailing newline appended** (`fi` → `fi\n`; the house byte).
- **Re-verification:** the full battery is green — V1 `latest` / V2 `lts` (line-based n=1 holds) / V3 pin verbatim / V4 new wording, count = gated N, rc=1, nothing recorded / V4b bare-miss form rc=1 / V5 fuzzy / V6 transfer / V7 clash + `registry:helm` records / L120 no hits / L121 both forms resolve the installs dir / command 10 on `;`: light **23-1-8**, heavy **31-1-5**, T0.2 the sole FAIL in both (by design; zero NEW FAILs vs the 30/1/6 baseline). shellcheck: only the two verbatim house-tail SC2046 warnings remain.

**Correction round (2026-12-23, post-build maintainer correction — the root manifest leaves the repo):**

- **The codebase carries no `.envrc` and no `mise.toml` — on purpose.** The root manifest was test furniture committed as repo furniture, against the plan's own Never-line ("never a home-level accumulating config") and the tenet that starts at home: we dogfood our own food. Both `git rm -f`'d (they were staged Added → index + worktree clean; no status line remains, they never existed in HEAD). **The verb is unchanged** — grep-verified: its only manifest references are the per-directory deploy (`.envrc`/`mise.toml` wherever it runs, on instruction). Repo-wide grep (excl. `.git`, `_bmad-output`, `documentation/`, `.venv`): the other hits are all generic per-directory (AGENTS.md's login-shell line, `direnv+mise.sh`'s use_mise comment, T2.3/T2.4's fixture) — nothing to fix beyond T5.3/T5.4.
- **T5.3/T5.4 reworked onto a self-contained fixture**, T2.3's precedent: `D=$(mktemp -d)`; T5.3 runs `install+ kubectl` inside it and greps ITS `mise.toml` (messages say "the test's fixture"); T5.4 serves inside it via `eval "$(direnv export bash 2>/dev/null)"` — the boot chain's own mechanism, the same one the helpers' F1 fix proved — then `command -v kubectl`; the fixture must not lean on the invoking shell's served state (today's crutch — the root `.envrc` served via PROMPT_COMMAND — goes away with the manifest); bad-message text is fixture wording; `rm -rf "$D"` after. VISION_HEAVY gating and the light-run `meh` untouched.
- **Pristine-tree proof:** after the whole battery — V4/V5/V6 run at the REPO ROOT per the plan's literal form (informational cells record nothing; the transfer writes only to its own destinations) — `git status --short` shows no `.envrc` and no `mise.toml`, tracked or untracked, and the root listing confirms neither file. Command 9's fixture form (verbatim): records `kubectl = "latest"`, serves the installs dir inside the fixture, the fixture's `.envrc` exists, rc=0.
- **Harness, no hook crutch:** `./test-vision.sh; VISION_HEAVY=1 ./test-vision.sh` in a boot-chain shell — light **23-1-8**, heavy **31-1-5**, counts identical to the pre-correction runs; T5.3/T5.4 PASS via the fixture (T5.4's ok message carries the fixture-served installs path); T0.2 the sole by-design FAIL; T7.1 = 190.

## Plan Change Log

- **2026-12-23 (step-04 triage, builder — F4/F7):** Verification command 10 restated — light/heavy split onto `;` (the `&&` short-circuited on T0.2's by-design exit 1 as rgomes, so the heavy run never fired in one line); zero-*new*-FAIL wording against the 30/1/6 baseline (T0.2's rgomes FAIL is by design; rose's cold-user re-pass lands INV-1's literal zero — defer entry appended); T7.1 is net zero at 190, not minus one (Implementation Notes already carried the measurement). No frozen-block change; no behavior change.
- **2026-12-23 (maintainer correction, builder recording):** the codebase carries NO `.envrc` and NO `mise.toml` — on purpose. Story 2.1's root manifest was test furniture committed as repo furniture, against the plan's own Never-line ("never a home-level accumulating config") and the tenet that starts at home: we dogfood our own food. Amended: the Code Map's root-manifest row, Tasks 4-5, the Design Notes' first-run ritual, and Verification command 9 now specify a deployed fixture (T2.3's precedent) instead; the verb is unchanged (per-directory, on instruction); S3's cold boot deploys its own fixture. No frozen-block change.

## Review Triage Log

**Quick lens, 2026-12-23 (`ses_d5cb6075fffe9fThEdoWad0fgz`) — 8 findings. Builder verified each at its cited location before the verdict; probes noted.**

### Group A — the re-point changed the helper contract (F1)
- **F1 · `high` → patch.** `kubectl_certs:4`, `kubectl_events:4`, `kubectl_stats:5`, `kubectl_stats_cluster:5` — the fallback installs kubectl but does not serve it in the same invocation, so the first `kubectl get` from an unserved dir fails; the retired `install_kubectl` symlinked into `~/bin` (on PATH), so the old fallback worked immediately. Probe (boot-chain hook, fresh dir): after `install+ kubectl`, `command -v kubectl` → not found and `kubectl get` fails; after `_direnv_hook` (the cd/prompt equivalent) → served from the installs dir. The re-point was scoped "mechanical" (Code Map) but silently changed the contract. **Fix requirement:** the helper's fallback reaches its own kubectl call in the same invocation. Two layers, implementer probes and resolves: (a) helper-side — re-evaluate the environment after the install succeeds, keeping the Design Notes' job-end contract ("serving is the boot chain's; the verb's job ends at record + plumbing"); (b) verb-side — serve the tool in-invocation after recording (cleaner for every caller, but amends that Design Note — not frozen). Resolution goes to memlog + Implementation Notes. The plumbing-deploy side effect in read-only dirs is sanctioned (the verb's contract), not a finding.

### Group B — cell-5 ambiguity: wrong wording, two measures (F2, F3)
- **F2 · `low` → patch.** The sibling-gate message prints `"azure" is not one registry name` — but `azure` IS an exact registry name (probe: `mise registry | awk '$1=="azure"'` → `azure  pypi:azure-cli`). The stop is sibling-script ambiguity; the wording is true only for the bare-miss form.
- **F3 · `medium` → patch.** The gate's `n` counts registry *names* containing the query; the printed count greps whole *lines* (backends included) — azure: gate 4, printed 5, the extra line being `azd  aqua:Azure/azure-dev` (backend-only match). Routing happens to agree, but the printed N can disagree with the N that decided the cell. Unify on one measure — probe the whole matrix under each candidate first: full-line grep grows every N (the Code Map records "`grep azure` matches 5" as the intended fact, and the frozen row says "~5"), but must not flip `node`'s record path (its N=1 resolution → `node = "lts"`) or helm's clash; name-contains keeps node/helm but prints 4 for azure and drops azd. Whichever wins, the gate's N and the printed N are the same number, and the frozen rows' behavior holds (list + rc≠0 + nothing recorded; V2's `node = "lts"`; V7's helm clash). Resolution recorded.

### Group C — malformed-input UX (F6)
- **F6 · `low` → patch.** `install+ kubectl -C dir`: getopts stops at `kubectl`, `-C` falls into the bare-version slot → `mise use -y kubectl@-C` → mise's "must not start with '-'" error instead of the usage message every other malformed input gets (probe confirmed the error text). Guard the version slot against a leading `-` (usage, exit non-zero) and verify the rc propagates on that path (the review probe's rc was masked by its pipe).

### Group D — house-style byte (F8)
- **F8 · `low` → patch.** `bin/install+` ends on `i` — no trailing newline; every house script ends `fi\n`. One byte, rides the patch round.

### Group E — record-keeping, no code impact (F4, F7) — builder's edits
- **F4 · `defer` (pre-existing — the 30/1/6 baseline carries T0.2's by-design FAIL).** INV-1's "zero FAILs" is not met by the rgomes runs — T0.2 fails by design (`HOME = /home/rgomes` is the test), and the 30/1/6 baseline carries the same FAIL; the literal gate lands on rose's cold-user re-pass (ritual already in Design Notes). Frozen row untouched — no renegotiation needed. Verification wording fixed below; defer entry appended so the re-pass is not lost.
- **F7 · rejected as a routing entry (plan-file finding, no code defect named) — text corrected anyway; the record must not lie.** Verification command 10 still predicted "T7.1's count drops by one" — the measurement is net zero at 190 (Implementation Notes); the ≥ 150 gate passes either way. And `./test-vision.sh && VISION_HEAVY=1 …` short-circuits on T0.2's by-design exit 1, so the heavy run never fires in one line. Both fixed below; Plan Change Log filled.

### Deferred to `deferred-work.md`
- **F5** — the house tail's sourced branch is vacuous by construction: its `grep -E "^function [a-zA-Z0-9]"` cannot match any of the seven `_`-prefixed functions, so sourcing the verb lists nothing (the executed branch works; the verbatim tail was a design promise). Cosmetic — the verb is a dispatcher, not a sourced library.
- **F4's tail** — rose's cold-user re-pass (INV-1's literal zero-FAIL).

**Routing:** one patch round to the implementer session (`ses_d5cc5f99bffeDpR3wM3HvgYq7B`) — Groups A–D, five findings; Group E is the builder's plan edit. After the patch: re-run the full Verification battery + both harnesses + the matrix audit (step-03 obligations) before step-05.

### Patch-round verification (builder, 2026-12-23 — after the implementer returned)

- Full battery re-run on the builder side: V1 `kubectl = "latest"` rc=0 · V2 `node = "lts"` rc=0 (full-line n=1 holds the record path) · V3 pin `kubectl = "1.31.0"` · V4 azure sibling form — "5 entries match …; it IS one registry name (pypi:azure-cli), yet install_azure* scripts live in bin/ too" — printed count IS the list's own line count, rc=1, nothing recorded · V4b kubect bare-miss — "it is not one registry name", true for that form, rc=1 · V5 fuzzy rc=1 · V6 transfer rc=0 · V7 helm clash rc=1 + `registry:helm` records `helm = "latest"` · V8 no `install_kubectl` hits · V9 boot chain serves.
- F1 probe (boot chain, fresh unserved dir, kubectl off PATH): all four helpers reach their kubectl call — `kubectl_certs`/`kubectl_events` rc=0 against the live cluster; `kubectl_stats`/`_cluster` rc=1 at the pre-existing `mkString: line 5: 1: unbound variable` (helper bodies byte-identical to baseline except the fallback line; rc=1 identical on the preserved path) — defer entry appended. Plumbing (`.envrc` + `mise.toml`) deploys into the helpers' CWD: sanctioned.
- F6: `install+ kubectl -C dir` → usage, rc=1 unmasked. F8: trailing byte now `fi\n`.
- Harness (builder run, command 10 on `;`): light 23/1/8, heavy 31/1/5 — sole FAIL T0.2 in both (by design; zero NEW vs 30/1/6); T5.3, T5.4, T7.1 (190) PASS.
- Matrix audit: all eight frozen rows hold post-patch — cell 1 (V1), `-C` (V1/V3), ladder+hybrid (V2/V3), ambiguity (V4/V4b), transfer (V6), clash (V7), fuzzy (V5), T5.3 re-point (V8 + heavy).
- shellcheck: the implementer reports the two verbatim house-tail SC2046 as the only warnings; the builder's probe subshell produced no shellcheck output (presence unconfirmed there).

### Render compliance (step-04 classify rules)

- Verdicts graded per finding, then grouped and routed: Group A `high` → patch; Group B shares one defect (cell 5's list path conflated the routing measure with the printed measure and used one why-clause for two forms) → one entry at its highest member `medium` → patch; Groups C/D `low` → patch — F6's guard restores the verb's own usage convention, a direct correction rather than new surface, so the low-reject rule's "more than a direct correction" test does not bite; F4 → defer (pre-existing); F7 → rejected as a routing entry (plan-file finding, no code defect named), text corrected anyway; F5 → defer.
- No intent_gap or bad_plan entries → no loopback; `review_loop_iteration` stays 0.
- Documented deviation: the patch-round message carried fuller context than the render's exact template, and the implementer re-ran the full battery before returning — the builder re-ran it anyway (above), so the obligation holds either way.

## Design Notes

- The verb is a THIN ORCHESTRATOR over `mise use -y`; it never hand-writes toml and never needs `--pin` — the hybrid rides mise's default fuzzy recording (channel/latest verbatim = the floating side; explicit version verbatim = the pin side).
- Ladder: `for ch in lts stable ga; do mise ls-remote -q "$tool@$ch" | grep -q . && spec=$ch && break; done`; empty → `latest`; `ls-remote` fully empty → newest via `ls-remote -J` ordered by `created_at`.
- Clash detection: registry exact hit AND a `bin/install_<name with - → _>*` glob exists — the glob covers the `android-sdk` → `install_android_sdk_tools.sh` irregularity (S3 meets it; not this story's problem).
- Transfer: `exec "bin/install_${name//-/_}" "$@"` — preserves the version-argument muscle memory of the old scripts.
- Informational stops exit non-zero (script-friendly); successful installs exit 0. Inform, never decide.
- No `apt+`/curl bootstrap in the verb (INV-3; the boot chain owns mise's presence).
- Version syntax: `tool@version` (mise-native) and a bare second positional (house muscle memory from `install_azure_cli`'s `$1`); `@` wins on conflict.
- Serving is the boot chain's, not the verb's: `use_mise` runs `mise install` + `direnv_load mise direnv exec`, putting the tool's install dir on PATH on cd/prompt. The verb deploys the sufficient plumbing (`.envrc`, `direnv allow`) and its job ends there — the maintainer's model, previously tested.
- T5.4's honesty: the stale `~/bin/kubectl` symlink would shadow the mise-served kubectl (bashrc prepends `~/bin`); retirement removes it.
- First-run ritual: direnv's security model needs one `direnv allow` per directory; the verb's recording step does it wherever it runs, and the harness's fixture gets it for free — so the cold-user re-pass (INV-1) is just `./test-vision.sh`, with no root allow step and no repo furniture.
- Two scenarios, one mechanism: login-gate shells get direnv + mise from the boot chain — no `mise activate` lives anywhere in the repo, by design. Subshell probes must `eval "$(mise activate bash)"` first (the hook rides the prompt, and `-c` shells have none); when they fail to serve, check the gate before blaming the verb.

## Verification

**Commands:**
- `T=$(mktemp -d); install+ -C "$T" kubectl; grep '^kubectl' "$T/mise.toml"` -- expected: `kubectl = "latest"` (no lts channel for kubectl)
- `T=$(mktemp -d); install+ -C "$T" node; grep '^node' "$T/mise.toml"` -- expected: `node = "lts"` (channel exists)
- `T=$(mktemp -d); install+ -C "$T" kubectl@1.31.0; grep '^kubectl' "$T/mise.toml"` -- expected: `kubectl = "1.31.0"` (pin verbatim)
- `install+ azure` -- expected: ~5 matches listed with backends; exit ≠ 0; nothing recorded
- `install+ firefoox` -- expected: similar-name information; exit ≠ 0
- `install+ firefox` -- expected: transfer to `install_firefox`, exit 0
- `install+ helm` -- expected: clash warning showing both resolutions; exit ≠ 0; then `T=$(mktemp -d); install+ -C "$T" registry:helm` -- expected: records helm (registry side forced)
- `grep -rn install_kubectl bin/ test-vision.sh | grep -v install_data_tools` -- expected: no hits (helpers + T5.3 re-pointed; `install_data_tools`' vestigial `__install_kubectl` is S2's)
- `T=$(mktemp -d); install+ -C "$T" kubectl; grep '^kubectl' "$T/mise.toml"; (cd "$T" && eval "$(direnv export bash)" && command -v kubectl)` -- expected: `kubectl = "latest"` recorded; kubectl resolves (installs dir) via the boot chain inside the fixture; the fixture's `.envrc` exists; the repo root stays pristine (no tracked AND no untracked manifest). Run from a login-gate shell (scenario 1); in a bare subshell, precede with `eval "$(mise activate bash)"`
- `./test-vision.sh; VISION_HEAVY=1 ./test-vision.sh` -- expected: zero NEW FAILs against the 30/1/6 baseline (the sole rgomes FAIL is T0.2, by design -- rose's cold-user re-pass lands INV-1's literal zero); T5.3/T5.4 ok; T7.1's count is net zero (190: −`install_kubectl` +`install+`) and stays ≥ 150
