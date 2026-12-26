#!/usr/bin/env bash

set -euo pipefail

# Opinionated installation of packages useful by Emacs.
# The := fallbacks let the script stand alone under a bare HOME;
# NOTE: direnv+mise.sh owns the XDG defaults
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:=${HOME}/.config}"
WORKSPACE="${WORKSPACE:=${HOME}/workspace}"
DOOM_CONFIG="${DOOM_CONFIG:=https://github.com/frgomes/doom-config}"

# install DoomEmacs, if not installed yet
[[ -d "${XDG_CONFIG_HOME}" ]] || mkdir -p "${XDG_CONFIG_HOME}"
[[ -d "${XDG_CONFIG_HOME}/emacs" ]] || git clone --depth 1 https://github.com/doomemacs/core "${XDG_CONFIG_HOME}/emacs"

# clone the doom-config repository
[[ -d "${WORKSPACE}" ]] || mkdir -p "${WORKSPACE}"
[[ -d "${WORKSPACE}/doom-config" ]] || git clone "${DOOM_CONFIG}" "${WORKSPACE}/doom-config"

# create symbolic links, if not there yet — -e skips what is already
# present (a real config dir is one Doom reads itself); ln -sfn
# repairs a stale or dangling link (the dbeaver precedent)
[[ -d "${HOME}/.local/bin" ]] || mkdir -p "${HOME}/.local/bin"
[[ -e "${XDG_CONFIG_HOME}/doom" ]] || ln -sfn "${WORKSPACE}/doom-config" "${XDG_CONFIG_HOME}/doom"
[[ -e "${HOME}/.local/bin/doom" ]] || ln -sfn "${XDG_CONFIG_HOME}/emacs/bin/doom" "${HOME}/.local/bin/doom"

# install packages and sync — DOOMDIR follows the link wherever
# XDG_CONFIG_HOME points (doom reads ~/.config/doom literally otherwise).
# doom's bin is an emacs wrapper: the refresh needs emacs on PATH, and the
# package suggests but does not enforce — without emacs the setup above
# stands, and the refresh skips with a note.
if command -v emacs >/dev/null 2>&1; then
  DOOMDIR="${XDG_CONFIG_HOME}/doom" "${HOME}/.local/bin/doom" upgrade --force
  DOOMDIR="${XDG_CONFIG_HOME}/doom" "${HOME}/.local/bin/doom" sync
else
  echo "emacs absent — doom refresh skipped (the package suggests, does not enforce)" >&2
fi
