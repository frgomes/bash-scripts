This is a bunch of shell scripts containing useful functions aiming to deliver increased productivity.

> Audience: Linux users in general, BSD users aspirational, particularly aiming to software developers.

> WARNING: This toolbox is under development. Expect that things change.


## Vision

1. No privileged `root` access allowed;

2. Requires only packages `bash`, `coreutils` and `diffutils` from your Linux distribution;

3. No package manager is needed from your Linux distribution, no [flatpak](https://flatpak.org/) and no [snap](https://snapcraft.io/);

4. Install binary packages at directory level, managed by [direnv](https://direnv.net/), [mise](https://mise.jdx.dev/);

5. Installs `rust`, `node`, `bun`, `uv` and `python` at global level, from [mise](https://mise.jdx.dev/), with optional support for `java`

6. Installs AppImage packages at global level, employing [AppMan](https://github.com/ivan-hc/AppMan#how-to-install-appman).

7. Support for LSP (Language Serve Protocol) integration for Emacs;

8. Provides a vast number of utility functions aiming to expedite common tasks;

9. Provides a `history+`, a global history which is shared across all your `bash` sessions.


## Environment

This library responds to user demands like this:

1. The end user holds `.envrc` and `mise.toml`, driving the creation and updates on these files; not the library.
2. Script `bin/install+ <tool>` populates `mise.toml` under the current directory the user is in, or under a specific directory passed as argument `-C <dir>`.
3. The library never decides the location of `mise.toml`, nor requires `mise.toml` under any specific location.
4. The user drives their creation of `mise.toml` and changes on this file; the library just obey orders.
5. The global configuration, `~/.config/mise/config.toml`, is populated by `direnv+mise.sh` alone. No other piece of code touches this file.

This repository never requires `.envrc` or `mise.toml`: both are .gitignore(d). So, a populated pair in the working tree is nothing more than a temporary the user's runtime artifact.


## Quick demo

> The output below was edited manually for clarity.

```bash
$ su - frgomes
mise ~/.config/mise/config.toml tools: rust@stable
mise ~/.config/mise/config.toml tools: bun@1.5.0
mise ~/.config/mise/config.toml tools: node@26.15.1
mise ~/.config/mise/config.toml tools: uv@0.14.0
mise ~/.config/mise/config.toml tools: python@3.15.3

$ which rustc && rustc --version
/home/rose/.local/share/mise/installs/rust/stable/rustc
rustc 1.101.0 (4fe83d837 2026-12-22)

$ which bun && bun --version
/home/rose/.local/share/mise/installs/bun/global/bin/bun
1.5.0

$ which node && node --version
/home/rose/.local/share/mise/installs/node/global/bin/node
v26.15.1

$ which python3 && python3 --version
/usr/bin/python3
Python 3.13.18

$ which uv && uv --version
/home/rose/.local/share/mise/installs/uv/global/.mise-bins/uv
uv 0.14.0 (x86_64-unknown-linux-gnu)
```


## Installation

> WARNING ::: WARNING ::: WARNING WILL ROBINSON :::

**Make sure you have two or more terminal window open** so that you can fix mistakes in case your ``.bashrc`` kicks you out next time you log in.

```bash
#!/usr/bin/env bash
[ -d "${HOME}/workspace" ] || mkdir -p "${HOME}/workspace"
[ -d "${HOME}/workspace/bash-scripts" ] || git -C "${HOME}/workspace" clone http://github.com/frgomes/bash-scripts
echo 'source ${HOME}/workspace/bash-scripts/bashrc ## http://github.com/frgomes/bash-scripts' >> ${HOME}/.bashrc
```

Open a new terminal session and enjoy!


## For the impatient

> WARNING ::: WARNING ::: WARNING WILL ROBINSON :::

**Make sure you have two or more terminal window open** so that you can fix mistakes in case your ``.bashrc`` kicks you out next time you log in.

```bash
curl -s https://raw.githubusercontent.com/frgomes/bash-scripts/master/bashrc-up | bash
```
