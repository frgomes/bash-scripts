# Vision test plan — the external-user integration test (2026-12-22)

**Author:** Mary (bmad-agent-analyst) · **Verdict instrument for:** the nine aims in README.md (formerly `documentation/vision.md`, removed 2026-12-22) · **Companion script:** [`test-vision.sh`](../test-vision.sh) (repo root, versioned with the clone since 2026-12-22).

**Method (the maintainer's framing, adopted as the test's contract):** the package is exercised as an *external user* who sources `bashrc` into a private environment. The maintainer's own machine is excluded from the evidence — it is provisioned, warm, and cannot falsify a first-run promise. A separate test user (to be created) provides the isolated shell and environment.

## Why this test is the backbone of "accomplish the vision"

Every claim in the repo about the external experience is currently testimony, not measurement: the README demo was typed on a warm machine; "no mise plumbing needed" was verified in the maintainer's agent shell. The isolated user is the only instrument that measures whether the boot chain (`bashrc` → `direnv+mise.sh` → direnv, mise, node@lts, uv@latest) delivers aims 1–9 on a cold start. Its output becomes the baseline gap analysis and, if the effort commits, the acceptance criteria for the modernization initiative.

## Preconditions (maintainer, one-time)

1. Create the separate user (e.g. `tester`) — the maintainer offered this; nothing else is needed from them to *start*.
2. Minimal system packages the boot chain assumes (tagged risks, not package-manager violations — these are the distro's own): `git` (clone), `curl`, `tar`, `xz` (the firefox tarball is `.tar.xz` — check T6.0), `bash`, python3 ≥ 3.4 (README requirement).
3. Clone into the tester's workspace and wire the source line, exactly as the README installation section prescribes:
   ```bash
   git clone http://github.com/frgomes/bash-scripts ~/workspace/bash-scripts
   echo 'source ${HOME}/workspace/bash-scripts/bashrc ## http://github.com/frgomes/bash-scripts' >> ~/.bashrc
   ```
   (Note: the README snippet's `echo 'source ${HOME}/…'` uses single quotes — `${HOME}` is written literally into `.bashrc` and only expands if that line is itself eval'd by bash at source time. It works, but it is a wart worth a look during modernization; the test's T0 phase will show whether it survives a cold `.bashrc`.)

## Phase A — first run (manual, once, on the cold user)

Recorded by hand into the baseline (below), because the point is the *experience*, not just the exit codes:

- Open a new terminal as the tester. Does the boot chain complete? How long does it take (direnv+mise from scratch)?
- Any errors, prompts, or hangs? Does the prompt render (T0.6 depends on `scm_branch`)?
- Does it kick the user out anywhere (the two-terminal warning in the README)?

## Phase B — automated checks (`test-vision.sh`)

Run from the tester's interactive shell after the boot chain has sourced:

```bash
~/workspace/bash-scripts/test-vision.sh                                        # light (self-locating; no argument needed)
VISION_HEAVY=1 ~/workspace/bash-scripts/test-vision.sh                          # full
```

Light run = no big downloads (skips T3.2, T5.3–T5.4, T6). Heavy run adds the podman container smoke test, `install_kubectl`, and the Firefox/Thunderbird installs. Exit code = number of FAILs; paste the full output into the baseline.

| Check | Aim | What it proves |
|---|---|---|
| T0.1–T0.6 | boot contract | bashrc ran in the parent environment (PROMPT_COMMAND/TOOLS_HOME markers); isolated HOME; bin/ and sbin/ on PATH; non-interactive shells bail (login-safe — checked via a bashrc-only function, not a PATH executable); `scm_branch` resolves |
| T1.1–T1.3 | aim 1 | node and uv live under `$HOME` (mise user-space installs) and run; npm prefix is `~/.local/npm-global` |
| T2.1–T2.4 | aim 2 | direnv and mise on PATH; a `mise.toml` pin is honored via `mise exec` inside its own directory; manual: direnv prompts + `direnv allow` switches versions |
| T3.1–T3.3 | aim 3 | podman reports `Rootless: true`; (heavy) a container runs; docker's presence is recorded, not failed — the aim is preference |
| T4.1–T4.2 | aim 4 | the boot chain contains zero apt/dnf/zypper calls; the aim is proven indirectly when T1/T5/T6 pass with no sudo anywhere in the script |
| T5.1–T5.4 | aim 5 | flatpak/snap are recorded, not required; (heavy) `install_kubectl` — the `bash_install_app` AppImage path — succeeds and lands kubectl on PATH |
| T6.0–T6.4 | aim 6 | (heavy) xz present; `install_firefox` / `install_thunderbird` succeed and create the `~/bin/*` symlinks the installers promise |
| T7.1–T7.2 | aim 7 | ≥ 150 commands shipped in bin/+sbin/ (proxy for "vast"); spot-check `history+ scm_branch parens apt+` all resolve |
| T8.1–T8.3 | aim 8 | `~/.bash_history+/` exists; `PROMPT_COMMAND` is wired to it; manual: an entry typed in one terminal appears in the same day's history file readable from a second terminal |
| T9.1–T9.2 | aim 9 | the emacs dot-files step exists in `postinstall-user.sh`; emacs on PATH is recorded (see decisions) |

## Phase C — results baseline

Paste Phase A observations + Phase B output (light **and** heavy) here, with the tester's distro and date:

```
Distro:            _
Date:              _
HEAD tested:       _
Light run:         _ pass, _ fail, _ skip
Heavy run:         _ pass, _ fail, _ skip
Phase A notes:     _
```

_Filled in on the first run — until then, every aim above is testimony._

**Instrument calibration (maintainer's warm machine, 2026-12-22):** light run scored 22 pass / 1 fail / 8 skip — the single FAIL is T0.2 (isolated HOME), which *should* fail here and pass on the tester; the 8 skips are the two manual checks and the heavy-run downloads. Two script bugs were caught and fixed by this run (T0.1 tested the child shell instead of the parent environment; T0.5 probed a PATH executable instead of a bashrc-only function). The instrument is trustworthy; the cold-user run is the first real measurement.

**Run 0 (tester `rose@mars`, 2026-12-22, light):** 8 pass / 12 fail / 9 skip — but all twelve failures share **one root cause: the boot chain had not run in that shell.** Evidence chain: T0.1 markers absent (`TOOLS_HOME` is exported by `bashrc:64` and would be inherited by the script's child shell); `~/.bash_history+/` never created (`bashrc:71`, which precedes the direnv+mise bootstrap at `:104`); bin/sbin off PATH (`bashrc:98-99`); and the visible prompt is the distro default, not the package's timestamped PS1 (`bashrc:50`). Either the source line is missing from `~/.bashrc` or the shell predates it — one remedy covers both. The script now **gates on T0.1**: not-booted shells exit 3 with the remedy instead of a wall of downstream FAILs.

What Run 0 still established about mars (environment facts, boot-independent): podman rootless ✓ (T3.1) · no snap ✓ (T5.2) · flatpak present, informational (T5.1) · **Emacs 31.1 present** (T9.2 — data for the aim-9 decision) · 190 commands visible from the clone (T7.1) · boot chain package-manager-free (T4.1) · emacs dot-files step present (T9.1) · non-interactive bail login-safe (T0.5).

**Before Run 1:** confirm the clone's HEAD includes `394b4ad` (`git -C ~/workspace/bash-scripts log --oneline -1`) — if the clone predates it, `direnv+mise.sh` does not install uv and T1.2 would fail for the wrong reason. Record mars's distro in the baseline template (the default prompt suggests openSUSE — confirm, don't assume).

**Run 1 (rose@mars, 2026-12-22, light, after `source bashrc`):** 18 pass / 2 fail / 9 skip. The boot chain worked completely on the cold machine — installer output clean (direnv + mise installed from scratch, no errors, no kick-out), package PS1 live, gate passed. The single aim failure, **T1.1/T1.2 node/uv absent, is version drift, not a package failure:** mars cloned origin/master = `58d2299` ("Extract direnv+mise.sh from bashrc"), where `__mise_install_user_global_applications` does not exist yet (introduced in `f1fd186`, extended by `394b4ad`; at HEAD `d7af646` it installs bun + node + uv). The transcript confirms it — mise installed, zero node/uv download output. Remedy: maintainer pushes; mars pulls, re-sources, re-runs.

What Run 1 proved on a cold machine — the first real measurements the vision has had: **aim 2 fully** (T2.1–T2.3: direnv, mise, directory pin honored) · **aim 3** (T3.1 rootless podman) · **aim 4 boot portion** (T4.1) · **aim 7** (T7.1–T7.2) · **aim 8 automated portion** (T8.1–T8.2) · **aim 9 data** (distro Emacs 31.1; dot-files step present) · boot contract T0.1–T0.6 all green. Phase A note: first-boot cost = direnv + mise (8.15 MB) install, silent and complete within one source; at HEAD it grows by three toolchain downloads (bun, node, uv).

**Run 2 (rose@mars, 2026-12-22, light, branch `frgomes` @ `d7af646`, after re-source):** 16 pass / 4 fail / 9 skip. The version drift is fixed — the boot chain now RUNS the aim-1 step: the transcript shows the installer completing and then **three `mise: command not found` lines = exactly the three `mise use -g` calls** in `__mise_install_user_global_applications` (bun, node, uv). T2.2 also regressed (mise not on PATH at script time, though Run 1 passed it) — so this is not a transient boot race.

The inconsistency to nail: **direnv resolves (T2.1 PASS) but mise does not (T2.2 FAIL)** — and per the code both live in `~/.local/bin` (direnv via `BIN_PATH`, mise via the installer), reached through the same PATH entry (`bashrc:97` appends `${HOME}/.local/share/../bin`). Candidates:

1. **Stale hash table** — Run 2 reused Run 1's shell; bash cached mise's old path before the deletions, the reinstall landed at the same path but the cached entry went dead, and bash's re-search… should recover, so this alone does not fully explain it.
2. **Deletion artifact** — the maintainer "removed several files and directories created by the previous run". The PATH entry `/home/rose/.local/share/../bin` resolves only while `~/.local/share` exists (the kernel needs `share` to apply `..`). If `share` was deleted, the entry is dead — but then direnv should be dead too, contradicting T2.1.
3. **Installer destination vs message** — the installer "looks for a writeable path from PATH"; if the message template lies, mise may sit somewhere else.

Discriminating probe (mars, three lines):

```bash
command -v direnv; command -v mise; ls -l ~/.local/bin/
hash -r; command -v mise || echo "still missing after hash -r"
git -C ~/workspace/bash-scripts status --porcelain bin sbin   # T7.1 read 191 vs git's 190 — one untracked leftover
```

**Design smell the run exposed regardless:** `__mise_install_user_global_applications` calls bare `mise`, while the `use_mise.sh` direnv lib that the same file writes calls `"${HOME}/.local/bin/mise"` — the full-path form is immune to this whole class of PATH/hash bug. One-line robustness fix, maintainer's call (nothing committed by agents).

**Script-copy staleness:** Run 2's output lacks T1.4 — `~/test-vision.sh` predates it (the script lives in gitignored `_bmad-output/`, so it does not travel with the clone). Recommendation: version `test-vision.sh` at the repo root (matching the root-level entry-point convention of `bashrc`/`postinstall-*.sh`), commit, and run it from the clone; the script now also self-locates the repo when no argument is given.

**Run 3 (rose@mars, 2026-12-22, light, `su - rose` fresh login shell, branch `frgomes` @ `d7af646`): 23 pass / 0 fail / 8 skip — GREEN.** Run 2's mystery closes by elimination: same code, same deletions, fresh login shell → the three `mise: command not found` and the T2.2/T2.3 regressions were **shell-state artifacts of Run 2's reused shell** (stale hash over the deleted mise path is the surviving explanation), not a cold-boot defect. The cold installer path re-proved itself in the same run: mise reinstalled from scratch, then bun@1.5.0, node@26.15.1, uv@0.14.0 installed user-space in ~3s each — **aim 1 fully measured on a cold machine**, with T1.1/T1.2/T1.3 and T2.1–T2.3 all passing. The full-path-`mise` hardening (design smell above) is demoted from "likely fix" to optional: the failure mode is real but only reachable via shell state.

**NEW FINDING — auto-source is unproven on mars.** Every run (0–3) began at a bare `rose@mars:~>` prompt and needed a manual `source`; Run 3's `su - rose` login shell also arrived unwired. The README's onboarding promise — append the source line to `~/.bashrc`, "open a new terminal session and enjoy" — has never actually happened on mars: either the line is absent from `.bashrc`/`.profile`/`.bash_profile`, or the login chain doesn't read what carries it. Probe: `grep -n bash-scripts ~/.bashrc ~/.profile ~/.bash_profile 2>/dev/null`, then open a plain new terminal (no `su`, no manual source) and look for the timestamped prompt. Until that passes, the test measures the boot chain *when sourced*, not the onboarding *promise*.

**Still open after Run 3:** ① ~~the auto-source probe~~ — **RESOLVED by Run 4**; ② T7.1 reads 191 against git's 190 — the untracked leftover in mars's bin/sbin survived two removal rounds (`git -C ~/workspace/bash-scripts status --porcelain bin sbin` names it); ③ T1.4 (bun) still never ran — re-copy the script (it self-locates now) or version it at the repo root; ④ the heavy run (`VISION_HEAVY=1`) — the last unmeasured claims (aim 5's AppImage path, aim 6's Firefox/Thunderbird, T3.2 container smoke test); ⑤ the two manual checks (T2.4 direnv-allow, T8.3 cross-terminal history); ⑥ mars's distro for the record.

**Run 4 (rose@mars, 2026-12-22, onboarding + light, branch `frgomes` @ `d7af646`): 23 pass / 0 fail / 8 skip — checks identical to Run 3; the delta is the onboarding promise, now PROVEN.** The maintainer's stand-in appended the README install line to `~/.bashrc` — and `cat ~/.bashrc` shows that single line *is* rose's entire config (fresh skeleton) — then `su - rose`: the login shell **cold-booted the package automatically**: full installer transcript (the environment had been reset again, so the cold path re-proved itself), bun@1.5.0 / node@26.15.1 / uv@0.14.0 installed (4.1 + 2.6 + 3.2s), and the **timestamped prompt appeared with zero manual sourcing**. The README's "open a new terminal session and enjoy" moment finally happened on mars. Two side-proofs from the transcript:

- The single-quoted `${HOME}` in the install line is **functional** — bash expands it at source time and `##` starts a comment; the "wart" tagged in Preconditions is retired.
- `echo $PATH` shows the **complete wiring chain in order**: `~/bin` → system dirs → `~/.local/share/../bin` (bashrc:97; resolves while `~/.local/share` exists — mise's data lives there, so a booted machine always satisfies it) → repo `bin/`+`sbin/` (bashrc:98-99) → `~/.cache/.bun/bin` + `~/.local/npm-global/bin` (`__mise_create_user_global_locations`) → mise's uv/bun/node install dirs (`__mise_install_user_global_applications`).

The bare-prompt runs 0–3 are thereby explained: `.bashrc` simply was not wired until 16:50. Login-shell sourcing also works (`su -` → the distro's chain reads `.bashrc`), so onboarding holds for both login and non-login shells.

**Run 5 (heavy + baseline close, 2026-12-22, branch `frgomes`):** the gate's first full pass. Light re-pass first — the maintainer as rose, from the root-versioned harness at `58f15b3`: **24 pass / 0 fail / 8 skip**. (Reconciliation: Run 4's harness copy — the pre-root `_bmad-output/` version at `d7af646` — had no T1.4 line at all; the root-versioned harness adds it, and it PASSes under rose's mise config. 23→24 is the added check passing; the skip set is unchanged.) Then the heavy half — `VISION_HEAVY=1` at `fc6649a`, builder pre-validation on the maintainer's warm machine (the maintainer closed the measurement loop: "stop these measurements"; the cold-user heavy confirmation remains available on request): **30 pass / 1 fail / 6 skip**, the sole FAIL T0.2's identity gate rejecting the maintainer's HOME by design — **T3.2, T5.3/T5.4, and T6.0–T6.4 all green**: container smoke ✓, `install_kubectl` as-is ✓ (v1.31.0 → `~/bin/kubectl`, resolved), Firefox/Thunderbird tarballs with working `~/bin` symlinks ✓.

**Run 5's heavy full output (REQ-08 — verbatim, builder's rgomes shell at `fc6649a`):**

```
== T0 boot contract and isolation ==
PASS  T0.1   booted environment — bashrc markers present (PROMPT_COMMAND/TOOLS_HOME)
FAIL  T0.2   HOME is the maintainer's — this is not the test user
PASS  T0.3   repo bin/ on PATH
PASS  T0.4   repo sbin/ on PATH
PASS  T0.5   non-interactive shells bail out (login-safe)
PASS  T0.6   prompt helper scm_branch resolves (PS1 depends on it)
== T1 aim 1 — Node LTS and uv under user space, no root ==
PASS  T1.1   node is user-space: /home/rgomes/.local/share/mise/installs/node/26/bin/node
PASS  T1.1v  node runs: v26.15.0
PASS  T1.2   uv is user-space: /home/rgomes/.local/share/mise/installs/uv/latest/.mise-bins/uv
PASS  T1.2v  uv runs: uv 0.14.0 (x86_64-unknown-linux-gnu)
SKIP  T1.4   bun not on PATH — HEAD's direnv+mise.sh installs it, but the written aims say only Node LTS (scope decision pending)
PASS  T1.3   npm global prefix is user-space: /home/rgomes/.local/npm-global
== T2 aim 2 — directory-level tooling (direnv + mise) ==
PASS  T2.1   direnv on PATH
PASS  T2.2   mise on PATH
PASS  T2.3   mise.toml honored inside its own directory (shellcheck 0.10.0 via mise exec)
SKIP  T2.4   MANUAL: cd into a directory with a mise.toml — direnv should prompt; run 'direnv allow' and check 'mise current' switches versions
== T3 aim 3 — rootless; podman over docker ==
PASS  T3.1   podman runs rootless
PASS  T3.2   podman runs a container (busybox smoke test)
SKIP  T3.3   docker also present — the aim is preference, not absence
== T4 aim 4 — free from OS package managers ==
PASS  T4.1   the boot chain never calls the distro package manager
SKIP  T4.2   INDIRECT BY DESIGN: fully proven when T1/T5/T6 pass without sudo — no check in this script ever invokes sudo or apt
== T5 aim 5 — AppImage/tarballs instead of flatpak/snap ==
SKIP  T5.1   flatpak present on the system — the aim is that the toolbox does not need it
PASS  T5.2   no snap on this system
kubectl: latest version: 1.31.0
kubectl: installing version: 1.31.0
INFO: See installation log at: /tmp/bash_install_app.OAw.log
/home/rgomes/bin/kubectl
.venv/postactivate/postactivate.d/250-kubectl.sh
kubectl-stash: latest version: 0.43.0-rc
kubectl-stash: installing version: 0.43.0-rc
INFO: See installation log at: /tmp/bash_install_tar.KVy.log
/home/rgomes/bin/kubectl-stash-linux-amd64
.venv/postactivate/postactivate.d/250-kubectl-stash.sh
PASS  T5.3   install_kubectl (bash_install_app path) succeeded
PASS  T5.4   kubectl available after install: /home/rgomes/bin/kubectl
== T6 aim 6 — official Firefox/Thunderbird, no root, no package manager ==
PASS  T6.0   xz available (the firefox tarball is .tar.xz)
/home/rgomes/bin/firefox
PASS  T6.1   install_firefox succeeded
PASS  T6.2   ~/bin/firefox symlink created: /home/rgomes/tools/firefox/firefox
/home/rgomes/bin/thunderbird
PASS  T6.3   install_thunderbird succeeded
PASS  T6.4   ~/bin/thunderbird symlink created: /home/rgomes/tools/thunderbird/thunderbird
== T7 aim 7 — a vast number of useful functions ==
PASS  T7.1   190 commands shipped in bin/ + sbin/ (proxy for 'vast')
PASS  T7.2   spot-check commands resolve: history+ scm_branch parens apt+
== T8 aim 8 — global history shared across Bash sessions ==
PASS  T8.1   ~/.bash_history+/ exists
PASS  T8.2   PROMPT_COMMAND wired to the shared history
SKIP  T8.3   MANUAL: type 'true # vision-t8' at the prompt, then in a SECOND terminal run: grep -h vision-t8 ~/.bash_history+/20261222 — the entry must appear there too
== T9 aim 9 — opinionated Emacs packages ==
PASS  T9.1   postinstall_user_download_dot_emacs_dot_d defined in postinstall-user.sh
PASS  T9.2   emacs on PATH: GNU Emacs 31.1

== summary: 30 pass, 1 fail, 6 skip ==
```

**REQ-09's diagnosis chain (the heavy run earned it):** as-is `install_kubectl` was not merely old — it was *broken* on any fresh clone. The venv-era wiring is orphaned: `.venv/` is gitignored (nothing creates it) and `.venv/bin` has zero consumers since the venv era ended (no `postactivate.d` reader, no PATH entry — grep-verified). Three-line repair: `bash_install_app` creates the resolved bin dir before symlinking (family-wide guard); `install_kubectl` and `install_kubectl_stash` symlink into `$HOME/bin` — the pattern the passing T6 installers use, first on the boot chain's PATH. The two script lines are throwaway by design — epic-mise-migration's pilot retires the script and re-points T5.3 (maintainer decision, 2026-12-22: keep the fix and the as-is measurement; aim 5's tarball path measured once).

**Manual checks, recorded (REQ-06 — provenance: the builder's rgomes shell, as mechanical pre-validation; REQ-06's "a person" is the builder recording):** T2.4 — `mise.toml` alone does *not* trigger direnv (`.envrc file not found`; direnv watches `.envrc` by default — a refinement to the check's wording); with `mise.toml` + `.envrc`, `direnv allow` succeeds and `mise current` resolves `shellcheck 0.10.0` in-directory. T8.3 — the shared `~/.bash_history+/YYYYMMDD` store proven across two separate processes: shell A's `true # vision-t8` entry appears in shell B's grep.

**The leftover, named (REQ-07):** resolved. T7.1 reads **190** in rose's clone (her Run 5 light paste) and in the builder's — `git ls-files bin sbin` = `find bin sbin -type f` = 190, `git status --porcelain bin sbin` empty. The 191-vs-190 untracked leftover of Runs 2–4 no longer exists.

```
Distro:            openSUSE Tumbleweed-Slowroll (confirmed from /etc/os-release)
Date:              2026-12-22
HEAD tested:       d7af646 (Runs 3–4) · 58f15b3 (light re-pass) · fc6649a (heavy)
Light run:         24 pass, 0 fail, 8 skip  (Run 5 — rose@mars at 58f15b3 — GREEN)
Heavy run:         30 pass, 1 fail, 6 skip  (Run 5 — builder pre-validation on the
                   maintainer's warm machine at fc6649a; sole FAIL is T0.2's identity
                   gate by design; T3.2, T5.3/T5.4, T6.0–T6.4 all green)
Phase A notes:     auto-source PROVEN (Run 4): wire .bashrc once → every login
                   shell cold-boots the package, timestamped prompt, no kick-out;
                   cold installer path re-proven twice (mise + bun/node/uv, ~3s/tool);
                   single-quoted ${HOME} install line functional; full PATH chain verified;
                   manual checks recorded (Run 5): T2.4 needs .envrc alongside mise.toml,
                   then direnv allow + mise current resolve shellcheck 0.10.0; T8.3 shared
                   history store proven across processes; leftover RESOLVED (190 = git)
```

## Decisions the test surfaces (for the later brief / initiative)

1. **Aim 9 scope:** does the package install emacs, or assume the distro provides it and own only the opinionated `.emacs.d`? (T9.2 skips rather than fails on absence — the answer changes the check.)
2. **Aim 4 honesty:** "free from package managers" holds for the *boot chain* (verified: zero apt/dnf/zypper in `direnv+mise.sh`), but the installers fall back to `apt+ install curl` when curl is missing, and `postinstall-sysadmin.sh` calls `apt+` by design (sbin = root). The test records this; the brief should state the aim's boundary.
3. **README install-snippet quoting** (single-quoted `${HOME}`) — works, but a cold-user test may expose whether it's load-bearing.
4. **Dormant dirs vs the aims:** `bashrc-extras/`, `bashrc-KDE/`, `bashrc-tricks/`, `unsafe/`, `user-install/`, `sysadmin-install/`, `scratchpad/` have zero references; the test only exercises the live boot path. Whether the aims obligate them is a scope question for the initiative.
5. **bun scope:** HEAD's `__mise_install_user_global_applications` installs `bun@latest` alongside node/uv, but the written aims (README 1–9, vision.md) mention only Node LTS. T1.4 now checks bun (PASS if user-space, SKIP if absent) pending the maintainer's scope call; if bun is in, the aims text should say so.
6. **Unpushed stack hygiene:** frgomes is pushed (`origin/frgomes` = `d7af646`); `master` still trails by 15 commits, including two with identical messages (`30b8d9d`, `e53511c` — "Install uv, bun and node in user space via mise") — worth a squint before master catches up.
7. **kubectl pilot → T5.3 re-point (maintainer, 2026-12-22):** `mise registry` covers kubectl (`aqua:kubernetes/kubernetes/kubectl`), so `install_kubectl` retires and kubectl moves to `mise.toml`; the expedient does not hold for Firefox/Thunderbird or the ~40 registry-less scripts (full inventory: 21 covered). When the harness is versioned, T5.3 must check the **mise-installed** kubectl (user-space, registry-backed) instead of running `install_kubectl`; until the pilot lands, the heavy run still measures `install_kubectl` as-is. Aim 5's tarball/AppImage evidence then rests on T6 plus the remaining tarball installers.

## Known evidence already in hand (so the first run isn't blind)

- Boot chain is package-manager-free at the top level: `grep -c 'apt\|dnf\|zypper' direnv+mise.sh` → 0 (verified 2026-12-22).
- `install_firefox` writes `$TOOLS_HOME/firefox` + `~/bin/firefox` symlink + a `.desktop` file; `install_thunderbird` follows the same convention (verified by reading `bin/install_firefox`).
- `bash_install_app` (the AppImage path) defaults its software dir to `/mnt/omv/Software` unless `SOFTWARE` is set — on a cold user `bashrc` sets `SOFTWARE=$HOME/Downloads`, so the test's T5.3 will show whether that wiring survives a stranger's machine.
- Aim 5's candidates that actually use `bash_install_app`: `install_ammonite`, `install_coursier`, `install_kubectl` (kubectl chosen — smallest, no JVM).
- `scm_branch` exists in `bin/` and the dircolors PS1 branch uses it (verified) — T0.6 should pass on any distro with coreutils.