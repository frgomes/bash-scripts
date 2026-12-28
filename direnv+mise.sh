#!/usr/bin/env bash

# XDG base directories — idempotent defaults for bare machines;
# consumers read the variables instead of hardcoding the paths.
export XDG_DATA_HOME="${XDG_DATA_HOME:=${HOME}/.local/share}"
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:=${HOME}/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:=${HOME}/.cache}"

function __mise_direnv_install {
  if command -v direnv > /dev/null 2>&1; then
    return 0
  else
    export bin_path="${XDG_DATA_HOME:=${HOME}/.local/share}/../bin"
    [[ -d "${bin_path}" ]] || mkdir -p "${bin_path}"
    curl -sSfL https://direnv.net/install.sh | bash
    export PATH="${bin_path}:${PATH}"
    hash -r
  fi

  if ! command -v direnv > /dev/null 2>&1; then
    echo "ERROR: could not install direnv" >&2
    return 1
  fi
}
function __mise_direnv_hook {
  eval "$(direnv hook bash)"
}
function __mise_install {
  ## make sure mise is installed
  which mise > /dev/null 2>&1 || (curl https://mise.run | MISE_INSTALL_PATH="${XDG_DATA_HOME}/../bin/mise" bash)

  local DIRENV_MISE="${XDG_CONFIG_HOME}/direnv/lib/use_mise.sh"
  if [[ ! -f "$DIRENV_MISE" ]] || ! grep -q "use_mise" "$DIRENV_MISE" || ! grep -q "XDG_DATA_HOME:=" "$DIRENV_MISE"; then
##-----------------------------------------------------------------------------------
mkdir -p $(dirname "${DIRENV_MISE}")
cat <<'EOD' > "$DIRENV_MISE"
# use_mise — direnv integration for mise; XDG variables resolve at load time.
: "${XDG_DATA_HOME:=${HOME}/.local/share}"
use_mise() {
  export PATH="${XDG_DATA_HOME}/../bin:$PATH"

  # 1. Automatically install any tools declared in mise.toml
  "${XDG_DATA_HOME}/../bin/mise" install --quiet >/dev/null 2>&1

  # 2. Export the activated environment to direnv
  direnv_load "${XDG_DATA_HOME}/../bin/mise" direnv exec
}
EOD
##-----------------------------------------------------------------------------------
  fi
}
function __appman_install {
  if command -v appman > /dev/null 2>&1; then
    return 0
  else
    ## This code below is fragile and far from ideal, but it should create `~/.local/bin/appman`.
    [[ -d "${HOME}/.local/bin" ]] || mkdir -p "${HOME}/.local/bin"
    tmp=$(mktemp) && echo "download: ${tmp}" && curl -fsSL -o "$tmp" https://raw.githubusercontent.com/ivan-hc/AM/main/AM-INSTALLER && chmod u+x "$tmp" && ( echo '2' | "$tmp" ) && rm -f "$tmp"
  fi
}
function __mise_create_user_global_locations {
  # The prefix line: define it when missing — creating the file when it
  # does not exist yet. Once defined, the file is left untouched: whatever
  # an existing prefix= already says survives as-is.
  [[ -f ~/.npmrc ]] || touch ~/.npmrc
  if grep -q "^prefix=" ~/.npmrc; then
    : # prefix= already defined — leave the file untouched (no mtime churn)
  else
    # global location for NPM packages, but under the user space
    [[ -d "${XDG_DATA_HOME}/npm-global" ]] || mkdir -p "${XDG_DATA_HOME}/npm-global"
    echo "prefix=${XDG_DATA_HOME}/npm-global" >> ~/.npmrc
  fi
}
function __mise_install_user_global_applications {
  ## NOTE: Packages java@lts and coursier@latest ARE NOT INSTALLED HERE.
  ## NOTE: Installation scripts elsewhere dependent on the Java ecosystem must make sure that `java` and `coursier` are installed globally.
  ## NOTE: $ [[ $(command -v java) ]] || mise use -g java@lts
  ## NOTE: $ [[ $(command -v cs) ]] || mise use -g coursier@latest
  for core in rust@stable bun@latest node@lts uv@latest python@3.15 ;do
    "${XDG_DATA_HOME}/../bin/mise" use -g ${core}
  done

  ## Reserved folder for applications installed by bun and node
  RESERVED_PATH_BUN="${XDG_CACHE_HOME}/.bun/bin"
  RESERVED_PATH_NODE="${XDG_DATA_HOME}/npm-global/bin"

  ## We do not install java globally; we do not install coursier globally; but we reserve PATH entries for them.
  RESERVED_PATH_JAVA="${XDG_DATA_HOME}/mise/installs/java/global/bin"
  RESERVED_PATH_CS="${XDG_DATA_HOME}/mise/installs/coursier/global/bin"
  RESERVED_PATH_CS_APPS="${XDG_DATA_HOME}/coursier/bin"

  # Export PATH giving precedence first to Rust, then JS/TS ecosystem, then Python ecosystem, then reserved entries.
  # The block goes BEFORE $PATH — prepended, so the mise-installed toolchains win
  # over any distro binary of the same name (a distro that ships /usr/bin/python3
  # must not shadow the global python@3.15 this chain installs).
  PATH_RUST="${XDG_DATA_HOME}/mise/installs/rust/stable"
  PATH_BUN="${XDG_DATA_HOME}/mise/installs/bun/global/bin"
  PATH_NODE="${XDG_DATA_HOME}/mise/installs/node/global/bin"
  PATH_UV="${XDG_DATA_HOME}/mise/installs/uv/global/.mise-bins"
  PATH_PYTHON="${XDG_DATA_HOME}/mise/installs/python/global/bin"
  export PATH="${PATH_RUST}:${PATH_BUN}:${PATH_NODE}:${PATH_UV}:${PATH_PYTHON}:${RESERVED_PATH_BUN}:${RESERVED_PATH_NODE}:${RESERVED_PATH_JAVA}:${RESERVED_PATH_CS}:${RESERVED_PATH_CS_APPS}:${PATH}"
}
__appman_install
__mise_direnv_install
__mise_install
__mise_create_user_global_locations
__mise_install_user_global_applications
__mise_direnv_hook
