This is a bunch of shell scripts containing useful functions aiming to deliver increased productivity.

> Audience: Linux users in general, BSD users aspirational, particularly aiming to software developers.

> WARNING: This toolbox is under heavy development. Expect that things change.


This package aims to be convenient in these aspects:

1. Install `node` and `bun` global level, but under user space, not requiring root privileges;

2. Allows specific tooling and utilities to be installed at directory level.

3. Does its best to free you from root privileges. Due to this reason, we prefer **podman**, instead of **docker**, for example. We keep dependency of **root** privileges at minimum.

4. Does its best to free you from package managers provided by the operating system. The long term aim is to free you completely from package managers.

5. Does its best to free you from **flatpak** and **snap**, resorting to **AppImage** or official tarballs, since **flatpak** and **snap** many times present integration issues.

6. Installs official releases of several packages, such as Firefox and Thunderbird for example, without needing the package manager and without requiring root privileges.

7. Provides a vast number of functions which are useful by software developers, in particular.

8. Provides a global history which is shared across all your Bash sessions.

9. Opinionated installation of packages useful by Emacs.


## First-class citizens

This package makes `rust`, `bun` and `uv` first-class citizens: installed under user space, without root, recorded by `mise` through `install+ <tool>`.

`python` is a first-class citizen too — but provided by the operating system, by the given Linux distribution. The package works with the `python3` your distribution ships and never installs one of its own.

`node` is supported by muscle memory: several users still reach for `node` instead of more modern alternatives, so it remains a first-class citizen.

The java ecosystem follows the same philosophy — this package suggests, but does not enforce: `java` and `coursier` are neither required nor pre-installed, and every installer of a java-ecosystem application pro-actively installs `java@lts` and `coursier@latest` globally, like `install_ammonite` does, at the moment the end user needs them.


## Environment

This library responds to user demands; the end user holds `.envrc` and `mise.toml`, not the library. `install+ <tool>` populates `mise.toml` under the directory the user chooses — the current one, or `-C <dir>` — and the library never decides that location, nor requires either file under any specific one. The user drives their creation and changes; the library reacts.

The global configuration, `~/.config/mise/config.toml`, is populated by `direnv+mise.sh` alone — nothing else.

This repository never requires `.envrc` or `mise.toml`: both are gitignored, so a populated pair in the working tree stays the user's runtime artifact, never the tree's.


## Requirements

* Debian or Ubuntu or openSUSE or Fedora or [maybe your preferred distribution?](docs/distros.md) ([contribute](docs/contribute.md)) 
* Python3 version 3.4+


## Quick demo

```bash
source ~/workspace/bash-scripts/bashrc  ## see installation procedure below

## Installed globally, provided by your operating system
$ which python3 && python3 --version
/usr/bin/python3
Python 3.13.18

## Installed globally, but under users' space and without root privileges
$ which uv && uv --version
/home/rgomes/.local/share/mise/installs/uv/latest/.mise-bins/uv
uv 0.14.0 (x86_64-unknown-linux-gnu)

$ which bun && bun --version
/home/rgomes/.local/share/mise/installs/bun/global/bin/bun
1.5.0

$ which node && node --version
/home/rgomes/.local/share/mise/installs/node/global/bin/node
v26.15.0
```


## Installation

> WARNING ::: WARNING ::: WARNING WILL ROBINSON :::

**Make sure you have two or more terminal window open** so that you can fix mistakes in case your ``.bashrc`` kicks you out next time you log in.

```bash
#!/usr/bin/env sh
[ -d "${HOME}/workspace" ] || mkdir -p "${HOME}/workspace"
[ -d "${HOME}/workspace/bash-scripts" ] || git -C "${HOME}/workspace" clone http://github.com/frgomes/bash-scripts
echo 'source ${HOME}/workspace/bash-scripts/bashrc ## http://github.com/frgomes/bash-scripts' >> ${HOME}/.bashrc
```

Open a new terminal session and enjoy!


## For the impatient

> WARNING ::: WARNING ::: WARNING WILL ROBINSON :::

**Make sure you have two or more terminal window open** so that you can fix mistakes in case your ``.bashrc`` kicks you out next time you log in.

    curl -s https://raw.githubusercontent.com/frgomes/bash-scripts/master/bashrc-up | bash
