#!/usr/bin/env bash

function __mise_direnv_install {
  if command -v direnv > /dev/null 2>&1; then
    return 0
  else
    export BIN_PATH="${HOME}/.local/bin" 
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
  which mise > /dev/null 2>&1 || (curl https://mise.run | bash)

  local DIRENV_MISE="${HOME}/.config/direnv/lib/use_mise.sh"
  if [[ ! -f "$DIRENV_MISE" ]] || ! grep -q "use_mise" "$DIRENV_MISE"; then
##-----------------------------------------------------------------------------------
mkdir -p $(dirname "${DIRENV_MISE}")
cat <<EOD >> "$DIRENV_MISE"
# ~/.config/direnv/lib/use_mise.sh
use_mise() {
  export PATH="$HOME/.local/bin:$PATH"

  # 1. Automatically install any tools declared in mise.toml
  "${HOME}/.local/bin/mise" install --quiet >/dev/null 2>&1

  # 2. Export the activated environment to direnv
  direnv_load "${HOME}/.local/bin/mise" direnv exec
}
EOD
##-----------------------------------------------------------------------------------
  fi
}
function __mise_create_user_global_locations {
  # global location for NPM packages, but under the user space
  [[ -d ~/.local/share/npm-global ]] || mkdir -p ~/.local/share/npm-global
  [[ -f ~/.npmrc ]] || touch ~/.npmrc
  [[ $(grep prefix ~/.npmrc) ]] || echo "prefix=${HOME}/.local/share/npm-global" >> ~/.npmrc
  export PATH="${PATH}:${HOME}/.cache/.bun/bin:${HOME}/.local/share/npm-global/bin"
}
function __mise_install_user_global_applications {
  for core in rust@stable uv@latest bun@latest node@lts java@lts ;do
    ${HOME}/.local/bin/mise use -g ${core}
  done
  export PATH="${PATH}:${HOME}/.local/share/mise/installs/rust/stable:${HOME}/.local/share/mise/installs/uv/global/.mise-bins:${HOME}/.local/share/mise/installs/bun/global/bin:${HOME}/.local/share/mise/installs/node/global/bin:${HOME}/.local/share/mise/installs/java/global/bin:${HOME}/.local/share/coursier/bin"
}
__mise_direnv_install
__mise_install
__mise_create_user_global_locations
__mise_install_user_global_applications
__mise_direnv_hook
