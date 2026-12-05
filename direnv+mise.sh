#!/usr/bin/env bash

function direnv_install {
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
function direnv_hook {
  eval "$(direnv hook bash)"
}
function mise_install {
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
direnv_install
mise_install
direnv_hook
