This is a bunch of shell scripts containing useful functions aiming to deliver increased productivity.

> Audience: Linux users in general, BSD users aspirational, particularly aiming to software developers.

> WARNING: This toolbox is under heavy development. Expect that things change.


## Vision and Mission

[bash-scripts](https://github.com/frgomes/bash-scripts) is an opinionated toolbox which thrives to be convenient for power users and software developers:

1. No privileged `root` access allowed, hence, no `docker` allowed or required;

2. Requires only packages `bash`, `coreutils` and `diffutils`, which are pretty reasonable for developers.

3. No package managers by your Linux distro, no [flatpak](https://flatpak.org/), no [snap](https://snapcraft.io/), no [webi](https://webinstall.dev/); 

4. Install binary packages at directory level, managed by [direnv](https://direnv.net/), [mise](https://mise.jdx.dev/);

5. Installs `rust`, `node`, `bun`, `uv` and `python` at global level, from [mise](https://mise.jdx.dev/), with optional support for `java`

6. Installs AppImage packages at lobal level, from [AppMan](https://github.com/ivan-hc/AppMan#how-to-install-appman).

7. Support for Emacs and LSP (Language Serve Protocol) integration for Emacs;

8. Provides a vast number of utility functions aiming to expedite common tasks;

9. Provides a global history which is shared across all your Bash sessions.


## Environment

This library responds to user demands: the end user holds `.envrc` and `mise.toml`, not the library. `install+ <tool>` populates `mise.toml` under the directory the user chooses — the current one, or `-C <dir>` — and the library never decides that location, nor requires either file under any specific one. The user drives their creation and changes; the library reacts.

The global configuration, `~/.config/mise/config.toml`, is populated by `direnv+mise.sh` alone — nothing else.

This repository never requires `.envrc` or `mise.toml`: both are .gitignore(d), so a populated pair in the working tree stays the user's runtime artifact, never the tree's.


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
