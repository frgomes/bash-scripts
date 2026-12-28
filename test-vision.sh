#!/usr/bin/env bash
# test-vision.sh — acceptance checks for the nine aims in README.md.
#
# Run as the isolated test user, from an INTERACTIVE shell that has already
# sourced the package's bashrc (the boot chain must have run), from the repo
# root of a clone:
#
#   tester$ ./test-vision.sh
#
# The script self-locates the repo. Pass a path as the first argument to check
# a different checkout; it is honoured only when that path holds a bashrc.
#
# The default run is LIGHT (no big downloads). Set VISION_HEAVY=1 to also run
# the podman container smoke test, install+ kubectl (aim 4) and
# install_firefox / install_thunderbird (aim 6).
#
# Output: one PASS / FAIL / SKIP line per check. Exit code = number of FAILs.

set -u
# REPO: explicit argument wins; otherwise self-locate when this script lives
# inside the repo (e.g. the committed copy at the repo root).
if [[ -n "${1:-}" && -f "${1}/bashrc" ]]; then
  REPO="$1"
else
  REPO=$(dirname "$(readlink -f "$0")")
  [[ -f "${REPO}/bashrc" ]] || { echo "usage: ${0##*/} /path/to/bash-scripts" >&2; exit 2; }
fi

pass=0; fail=0; skip=0
ok()  { printf 'PASS  %-6s %s\n' "$1" "$2"; pass=$((pass+1)); }
bad() { printf 'FAIL  %-6s %s\n' "$1" "$2"; fail=$((fail+1)); }
meh() { printf 'SKIP  %-6s %s\n' "$1" "$2"; skip=$((skip+1)); }

echo "== T0 boot contract and isolation =="

if [[ -n "${PROMPT_COMMAND:-}" ]]; then
  ok T0.1 "booted environment — bashrc marker present (PROMPT_COMMAND)"
else
  bad T0.1 "no bashrc markers — the boot chain has not run in this shell"
  echo
  echo "ROOT CAUSE: every other check depends on bashrc having run (PATH, functions,"
  echo "history wiring). One remedy covers all downstream FAILs:"
  echo "  1. grep bash-scripts ~/.bashrc     # is the source line there at all?"
  echo "  2. missing -> append the README installation line;"
  echo "     present -> open a NEW terminal (the current shell predates the wiring)."
  echo "  3. wired and still failing -> capture the boot errors:"
  echo "     bash -i -c 'source ~/workspace/bash-scripts/bashrc' 2>&1 | tail -30"
  echo
  echo "Aborting early: exit 3 means 'not booted', not 'aims failing'."
  exit 3
fi

if [[ "$HOME" != "/home/rgomes" ]]; then
  ok T0.2 "isolated HOME: $HOME"
else
  bad T0.2 "HOME is the maintainer's — this is not the test user"
fi

if [[ ":$PATH:" == *"$(cd "$REPO/bin" && pwd)"* ]]; then ok T0.3 "repo bin/ on PATH"
else bad T0.3 "repo bin/ NOT on PATH"; fi

# sbin/ retired; the check now pins the user-space bin directory the boot
# chain appends to PATH — the home appman and the T6 symlinks land in.
if [[ ":$PATH:" == *"${HOME}/.local/share/../bin"* || ":$PATH:" == *"${HOME}/.local/bin"* ]]; then
  ok T0.4 "user-space bin/ on PATH (${HOME}/.local/bin)"
else bad T0.4 "user-space bin/ NOT on PATH"; fi

bail=$(bash --norc -c "source '${REPO}/bashrc' >/dev/null 2>&1; declare -F __bash_define_prompt >/dev/null && echo defined || echo bailed")
if [[ "$bail" == "bailed" ]]; then
  ok T0.5 "non-interactive shells bail out (login-safe)"
else
  bad T0.5 "a non-interactive shell defined bashrc functions: $bail"
fi

if command -v scm_branch >/dev/null 2>&1; then
  ok T0.6 "prompt helper scm_branch resolves (PS1 depends on it)"
else
  bad T0.6 "scm_branch missing — the prompt would break"
fi

echo "== T1 aims 1+5 — no root: user-space tools; global rust/node/bun/uv/python (java optional) =="

if command -v node >/dev/null 2>&1; then
  p=$(command -v node)
  if [[ "$p" == "$HOME/"* ]]; then ok T1.1 "node is user-space: $p"
  else bad T1.1 "node not under HOME: $p"; fi
  ok T1.1v "node runs: $(node --version 2>&1)"
else
  bad T1.1 "node not on PATH"
fi

if command -v uv >/dev/null 2>&1; then
  p=$(command -v uv)
  if [[ "$p" == "$HOME/"* ]]; then ok T1.2 "uv is user-space: $p"
  else bad T1.2 "uv not under HOME: $p"; fi
  ok T1.2v "uv runs: $(uv --version 2>&1)"
else
  bad T1.2 "uv not on PATH"
fi

if command -v bun >/dev/null 2>&1; then
  p=$(command -v bun)
  if [[ "$p" == "$HOME/"* ]]; then ok T1.4 "bun is user-space: $p"
  else bad T1.4 "bun not under HOME: $p"; fi
else
  bad T1.4 "bun not on PATH — aim 5 names bun; direnv+mise.sh installs it globally (mise use -g bun@latest)"
fi

if command -v npm >/dev/null 2>&1; then
  pfx=$(npm config get prefix 2>/dev/null)
  if [[ "$pfx" == "$HOME/.local/share/npm-global" ]]; then ok T1.3 "npm global prefix is user-space: $pfx"
  else bad T1.3 "npm global prefix is not user-space: $pfx"; fi
else
  meh T1.3 "npm not on PATH"
fi

if command -v rustc >/dev/null 2>&1; then
  p=$(command -v rustc)
  if [[ "$p" == "$HOME/"* ]]; then ok T1.5 "rustc is user-space: $p"
  else bad T1.5 "rustc not under HOME: $p"; fi
  ok T1.5v "rustc runs: $(rustc --version 2>&1)"
else
  bad T1.5 "rustc not on PATH"
fi

if command -v python3 >/dev/null 2>&1; then
  p=$(command -v python3)
  if [[ "$p" == "$HOME/"* ]]; then ok T1.6 "python3 is user-space: $p"
  else bad T1.6 "python3 not under HOME: $p"; fi
  ok T1.6v "python3 runs: $(python3 --version 2>&1)"
else
  bad T1.6 "python3 not on PATH"
fi

if command -v java >/dev/null 2>&1; then
  ok T1.7 "java on PATH — aim 5's optional support: $(java -version 2>&1 | head -1)"
else
  meh T1.7 "java absent — aim 5 makes java optional; the java-ecosystem installers install java@lts + coursier globally on demand"
fi

echo "== T2 aim 4 — directory-level tooling (direnv + mise) =="

if command -v direnv >/dev/null 2>&1; then ok T2.1 "direnv on PATH"
else bad T2.1 "direnv not on PATH"; fi

if command -v mise >/dev/null 2>&1; then ok T2.2 "mise on PATH"
else bad T2.2 "mise not on PATH"; fi

d=$(mktemp -d)
printf '[tools]\nshellcheck = "0.10.0"\n' > "$d/mise.toml"
if (cd "$d" && mise exec -- shellcheck --version >/dev/null 2>&1); then
  ok T2.3 "mise.toml honored inside its own directory (shellcheck 0.10.0 via mise exec)"
else
  bad T2.3 "mise exec in a pinned directory failed (network or backend problem)"
fi
rm -rf "$d"

meh T2.4 "MANUAL: cd into a directory with a mise.toml AND a .envrc (direnv watches .envrc, not mise.toml — Run 5's finding) — direnv should prompt; run 'direnv allow' and check 'mise current' switches versions"

echo "== T3 aim 1 — rootless containers (podman over docker) =="

if command -v podman >/dev/null 2>&1; then
  rootless=$(podman info --format '{{.Host.Security.Rootless}}' 2>/dev/null)
  if [[ "$rootless" == "true" ]]; then ok T3.1 "podman runs rootless"
  else bad T3.1 "podman rootless reported: ${rootless:-<error>}"; fi
  if [[ "${VISION_HEAVY:-0}" == "1" ]]; then
    if podman run --rm docker.io/library/busybox:latest echo podman-ok >/dev/null 2>&1; then
      ok T3.2 "podman runs a container (busybox smoke test)"
    else
      bad T3.2 "podman container smoke test failed"
    fi
  else
    meh T3.2 "container smoke test (re-run with VISION_HEAVY=1)"
  fi
else
  meh T3.1 "podman not installed for this user — install it (distro package, or bin/debian_install_podman) and re-run"
fi

if command -v docker >/dev/null 2>&1; then
  meh T3.3 "docker also present — the aim is preference, not absence"
else
  ok T3.3 "no docker on PATH"
fi

echo "== T4 aims 2+3 — free from the distro package manager; only bash/coreutils/diffutils required =="

# Aim 2 widened per the README's Vision: the whole boot chain and every shipped
# command must stay free of the distro package managers. Word-boundary match —
# "captured" must not count as apt.
n=$(cat "${REPO}/bashrc" "${REPO}/bashrc-up" "${REPO}/direnv+mise.sh" "${REPO}"/bin/* 2>/dev/null | grep -cE '(^|[^a-zA-Z])(apt|dnf|zypper|pacman)([^a-zA-Z]|$)' || true)
if [[ "$n" == "0" ]]; then
  ok T4.1 "boot chain + bin/ never call the distro package manager (apt/dnf/zypper/pacman) — aim 2 holds"
else
  bad T4.1 "boot chain + bin/ mention apt/dnf/zypper/pacman $n time(s)"
fi

meh T4.2 "INDIRECT BY DESIGN: fully proven when T1/T5/T6 pass without sudo — no check in this script ever invokes sudo or apt"

echo "== T5 aims 3+4 — no flatpak/snap needed; directory-level install+ =="

if command -v flatpak >/dev/null 2>&1; then
  meh T5.1 "flatpak present on the system — the aim is that the toolbox does not need it"
else
  ok T5.1 "no flatpak on this system"
fi

if command -v snap >/dev/null 2>&1; then
  meh T5.2 "snap present on the system — the aim is that the toolbox does not need it"
else
  ok T5.2 "no snap on this system"
fi

if [[ "${VISION_HEAVY:-0}" == "1" ]]; then
  # T2.3's precedent: the test deploys its own manifest as a fixture — the
  # repo carries no config of its own (the tenet starts at home). The fixture
  # must not lean on the invoking shell's served state: T5.4 serves inside it
  # via direnv export, the boot chain's own mechanism (the helpers' F1 fix).
  D=$(mktemp -d)
  if (cd "$D" && install+ kubectl >/dev/null 2>&1) && grep -q '^kubectl' "$D/mise.toml" 2>/dev/null; then
    ok T5.3 "install+ kubectl recorded kubectl in the test's fixture mise.toml"
  else
    bad T5.3 "install+ kubectl failed (or the test's fixture mise.toml carries no kubectl)"
  fi
  if served=$(cd "$D" && eval "$(direnv export bash 2>/dev/null)" && command -v kubectl 2>/dev/null); then
    ok T5.4 "kubectl served inside the test's fixture via the boot chain's mechanism: $served"
  else
    bad T5.4 "kubectl not served inside the fixture (the verb deploys .envrc + direnv allow there — check the fixture)"
  fi
  rm -rf "$D"
else
  meh T5.3 "install+ kubectl (re-run with VISION_HEAVY=1)"
fi

echo "== T6 aim 6 — AppMan + global desktop apps, no root, no package manager =="

if [[ "${VISION_HEAVY:-0}" == "1" ]]; then
  if command -v xz >/dev/null 2>&1; then
    ok T6.0 "xz available (the firefox tarball is .tar.xz)"
  else
    bad T6.0 "xz missing — install_firefox cannot extract its tarball"
  fi
  if install_firefox; then ok T6.1 "install_firefox succeeded"
  else bad T6.1 "install_firefox failed"; fi
  if [[ -L "$HOME/.local/bin/firefox" && -e "$HOME/.local/bin/firefox" ]]; then
    ok T6.2 "~/.local/bin/firefox symlink created: $(readlink "$HOME/.local/bin/firefox")"
  else
    bad T6.2 "~/.local/bin/firefox symlink missing"
  fi
  if install_thunderbird; then ok T6.3 "install_thunderbird succeeded"
  else bad T6.3 "install_thunderbird failed"; fi
  if [[ -L "$HOME/.local/bin/thunderbird" && -e "$HOME/.local/bin/thunderbird" ]]; then
    ok T6.4 "~/.local/bin/thunderbird symlink created: $(readlink "$HOME/.local/bin/thunderbird")"
  else
    bad T6.4 "~/.local/bin/thunderbird symlink missing"
  fi
else
  meh T6.1 "install_firefox + install_thunderbird (re-run with VISION_HEAVY=1)"
fi

# T6.5's id follows T6.0-T6.4 to keep those pins stable; it is LIGHT and runs
# in both modes. Aim 6's mechanism: the boot chain's __appman_install.
if command -v appman >/dev/null 2>&1; then
  ok T6.5 "appman resolves — the boot chain's __appman_install landed it in ~/.local/bin"
else
  bad T6.5 "appman not on PATH — the boot chain's __appman_install should have landed it in ~/.local/bin"
fi

echo "== T7 aim 8 — a vast number of useful functions =="

n=$(find "$REPO/bin" "$REPO/sbin" -maxdepth 1 -type f 2>/dev/null | wc -l)
if [[ "$n" -ge 100 ]]; then
  ok T7.1 "$n commands shipped (proxy for 'vast')"
else
  bad T7.1 "only $n commands shipped"
fi

missing=
for c in history+ scm_branch parens install+; do
  command -v "$c" >/dev/null 2>&1 || missing="$missing $c"
done
if [[ -z "$missing" ]]; then
  ok T7.2 "spot-check commands resolve: history+ scm_branch parens install+"
else
  bad T7.2 "missing from PATH:$missing"
fi

if command -v bun >/dev/null 2>&1; then
  d=$(mktemp -d "${TMPDIR:-/tmp}/yaml-split.XXXXXX")
  printf 'kind: pod\nspec: {}\n---\nkind: svc\nport: 80\n---\ndata: 1\n' > "${d}/my.config.yaml"
  if yaml_split "${d}/my.config.yaml" &&
     [[ -f "${d}/my.config.000.pod.yaml" && -f "${d}/my.config.001.svc.yaml" && -f "${d}/my.config.002.null.yaml" ]] &&
     grep -q '^spec' "${d}/my.config.000.pod.yaml" &&
     ! grep -q -- '---' "${d}/my.config.000.pod.yaml" &&
     grep -q '^port: 80' "${d}/my.config.001.svc.yaml" &&
     grep -q '^data: 1' "${d}/my.config.002.null.yaml"; then
    ok T7.3 "yaml_split splits multi-document YAML into kind-named files (dotted base name, null-kind fallback)"
  else
    bad T7.3 "yaml_split output wrong: $(ls "${d}" | tr '\n' ' ')"
  fi
  rm -rf "$d"
else
  meh T7.3 "bun not on PATH — yaml_split needs it"
fi

if command -v bun >/dev/null 2>&1; then
  if [[ "$(printf 'a: 1\nb: 2\n' | yaml2xml -r root | head -n 1)" == "<root>" ]] &&
     [[ "$(printf '{"a":1,"b":2}' | json2xml -r wrap | head -n 1)" == "<wrap>" ]] &&
     ! printf -- 'x: 1\n---\ny: 2\n' | yaml2xml -r docs >/dev/null 2>&1; then
    ok T7.4 "yaml2xml/json2xml -r wrap multi-key input under a single root; arrays still fail"
  else
    bad T7.4 "-r wrap contract broken"
  fi
else
  meh T7.4 "bun not on PATH — the xml converters need it"
fi

if command -v bun >/dev/null 2>&1; then
  d="$(mktemp -d)"
  printf '{"a":1}' >"$d/one.json"
  printf '{"b":2}' >"$d/two.json"
  printf '<a>1</a>' >"$d/one.xml"
  printf '<b>2</b>' >"$d/two.xml"
  if [[ "$(json2yaml "$d/one.json" "$d/two.json" | yaml2json | tr -d '[:space:]')" == '[{"a":1},{"b":2}]' ]] &&
     [[ "$(xml2yaml "$d/one.xml" "$d/two.xml" | tr '\n' '|')" == '{a: "1"}|---|{b: "2"}|' ]] &&
     ! lower "$d/one.json" "$d/two.json" >/dev/null 2>&1 &&
     ! xml2json "$d/one.xml" "$d/two.xml" >/dev/null 2>&1 &&
     ! capitalize "$d/one.json" "$d/two.json" >/dev/null 2>&1 &&
     [[ "$(yaml2json -h >/dev/null; echo $?)" == "0" ]] &&
     [[ "$(yaml2json --help)" == "Usage: yaml2json [-h] [-i spaces] [file | -]" ]] &&
     { rm -rf "$d/tmp"; mkdir -p "$d/tmp"; TMPDIR="$d/tmp" sh -c 'printf "a: [\n" | yaml2json >/dev/null 2>&1';
       [ -z "$(find "$d/tmp" -maxdepth 1 -name 'yaml2json.*')" ]; }; then
    ok T7.5 "json2yaml/xml2yaml multi-input separated by --- and round-tripping; other converters single-input; yaml2json -h/--help rc 0 and tmp cleanup on error"
  else
    bad T7.5 "multi-input / yaml2json contract broken"
  fi
  rm -rf "$d"
else
  meh T7.5 "bun not on PATH — the converters need it"
fi

if command -v bun >/dev/null 2>&1; then
  if [[ "$(printf 'HELLO\n' | lower)" == "hello" ]] &&
     [[ "$(printf 'hello\n' | upper)" == "HELLO" ]] &&
     [[ "$(printf 'ISTANBUL\n' | lower -l tr)" == "ıstanbul" ]] &&
     [[ "$(printf 'istanbul\n' | upper -l tr)" == "İSTANBUL" ]] &&
     [[ "$(printf 'hello world\n' | camelCase)" == "helloWorld" ]] &&
     [[ "$(printf 'HTTPServer\n' | camelCase)" == "httpServer" ]] &&
     [[ "$(printf 'hello world\n' | camelCase -p)" == "HelloWorld" ]] &&
     [[ "$(printf 'hello world\nfoo bar\n' | camelCase -L)" == $'helloWorld\nfooBar' ]] &&
     [[ "$(printf 'helloWorldFoo\n' | snake_case)" == "hello_world_foo" ]] &&
     [[ "$(printf 'hello world\n' | snake_case -S)" == "HELLO_WORLD" ]] &&
     [[ "$(printf 'hello_world\n' | snake_case | camelCase)" == "helloWorld" ]] &&
     [[ "$(printf 'hello\n' | capitalize)" == "Hello" ]] &&
     [[ "$(printf 'hello world\n' | capitalize -w)" == "Hello World" ]]; then
    ok T7.6 "case tools: lower/upper, Turkish locale both directions, camelCase/pascal/acronym/line-mode, snake_case/screaming, camel<->snake round-trip, capitalize"
  else
    bad T7.6 "case-tool contract broken"
  fi
else
  meh T7.6 "bun not on PATH — the case tools need it"
fi

echo "== T8 aim 9 — global history shared across Bash sessions =="

if [[ -d "$HOME/.bash_history+" ]]; then
  ok T8.1 "~/.bash_history+/ exists"
else
  bad T8.1 "~/.bash_history+/ missing"
fi

if [[ "${PROMPT_COMMAND:-}" == *bash_history+* ]]; then
  ok T8.2 "PROMPT_COMMAND wired to the shared history"
else
  bad T8.2 "PROMPT_COMMAND not wired: ${PROMPT_COMMAND:-<empty>}"
fi

meh T8.3 "MANUAL: type 'true # vision-t8' at the prompt, then in a SECOND terminal run: grep -h vision-t8 ~/.bash_history+/$(date +%Y%m%d) — the entry must appear there too"

echo "== T9 aim 7 — Emacs: Doom configuration + the LSP family =="

if [[ -x "${REPO}/bin/emacs_configure" ]] && grep -q "doomemacs/core" "${REPO}/bin/emacs_configure"; then
  ok T9.1 "emacs_configure present, executable, and carries the Doom Emacs mechanism"
else
  bad T9.1 "emacs_configure not found, not executable, or missing the Doom Emacs clone in bin/"
fi

if command -v emacs >/dev/null 2>&1; then
  ok T9.2 "emacs on PATH: $(emacs --version 2>/dev/null | head -1)"
else
  meh T9.2 "emacs absent — the package assumes the distro provides Emacs; it suggests, but does not enforce"
fi

# Aim 7's direct evidence: the emacs_lsp_* family resolves on PATH. Glob-driven
# — the family's size is not pinned here (T7.1 counts shipped commands).
n=0; missing=
for f in "${REPO}"/bin/emacs_lsp_*; do
  [[ -e "$f" ]] || continue
  n=$((n+1))
  c=${f##*/}
  command -v "$c" >/dev/null 2>&1 || missing="$missing $c"
done
if [[ "$n" -gt 0 && -z "$missing" ]]; then
  ok T9.3 "all $n emacs_lsp_* LSP commands resolve on PATH"
else
  bad T9.3 "emacs_lsp_* family broken: $n on disk, missing from PATH:${missing:- none}"
fi

echo
echo "== summary: ${pass} pass, ${fail} fail, ${skip} skip =="
if [[ "${VISION_HEAVY:-0}" != "1" ]]; then
  echo "(light run — re-run with VISION_HEAVY=1 for the download-backed checks T3.2/T5.3/T6)"
fi
exit "$fail"