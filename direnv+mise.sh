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
    export BIN_PATH="${XDG_DATA_HOME}/../bin"
    [[ -d "${BIN_PATH}" ]] || mkdir -p "${BIN_PATH}"
    curl -sSfL https://direnv.net/install.sh | bash > /dev/null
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
function __mise_create_user_global_locations {
  # global location for NPM packages, but under the user space
  [[ -d "${XDG_DATA_HOME}/npm-global" ]] || mkdir -p "${XDG_DATA_HOME}/npm-global"
  [[ -f ~/.npmrc ]] || touch ~/.npmrc
  [[ $(grep prefix ~/.npmrc) ]] || echo "prefix=${XDG_DATA_HOME}/npm-global" >> ~/.npmrc
  export PATH="${PATH}:${XDG_CACHE_HOME}/.bun/bin:${XDG_DATA_HOME}/npm-global/bin"
}
function __mise_install_user_global_applications {
  for core in rust@stable uv@latest bun@latest node@lts java@lts ;do
    "${XDG_DATA_HOME}/../bin/mise" use -g ${core}
  done
  export PATH="${PATH}:${XDG_DATA_HOME}/mise/installs/rust/stable:${XDG_DATA_HOME}/mise/installs/uv/global/.mise-bins:${XDG_DATA_HOME}/mise/installs/bun/global/bin:${XDG_DATA_HOME}/mise/installs/node/global/bin:${XDG_DATA_HOME}/mise/installs/java/global/bin:${XDG_DATA_HOME}/coursier/bin"
}
__mise_direnv_install
__mise_install
__mise_create_user_global_locations
__mise_install_user_global_applications
__mise_direnv_hook
