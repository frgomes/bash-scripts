## Vision

> Audience: Linux users in general, BSD users aspirational, particularly aiming to software developers.

This package **bash-scripts** aims to be convenient in these aspects:

1. Install `node` and `bun` global level, but under user space, not requiring root privileges;

2. Allows specific tooling and utilities to be installed at directory level.

3. Does its best to free you from root privileges. Due to this reason, we prefer **podman**, instead of **docker**, for example. We keep dependency of **root** privileges at minimum.

4. Does its best to free you from package managers provided by the operating system. The long term aim is to free you completely from package managers.

5. Does its best to free you from **flatpak** and **snap**, resorting to **AppImage** or official tarballs, since **flatpak** and **snap** many times present integration issues.

6. Installs official releases of several packages, such as Firefox and Thunderbird for example, without needing the package manager and without requiring root privileges.

7. Provides a vast number of functions which are useful by software developers, in particular.

8. Provides a global history which is shared across all your Bash sessions.

9. Opinionated installation of packages useful by Emacs.


## A bit of history

This package was born for the need of making virtual environments more convenient. The natural choice was employing Python virtualenv, then Python venv, and variations around that.

After long tests and daily use, it became clear that this approach was limited in many ways. A more modern and more flexible solution was needed.

We then simplified substantially `bashrc` and we refactored it, so that `bashrc` now calls `direnv+mise.sh` which is responsible for employing `direnv` alongside `mise` in order to provide functionality similar to virtual environments. 

We are satisfied with results, which means that now we need to review, simplify and modernize the old code. In several circumstance we can simply remove the old code, since `mise` replaces the old installation scripts with advantage.


## How it works

1. `bashrc` calls `direnv+mise.sh`, which installs `direnv` and installs `mise` from sources, without requiring a package manager and without requiring root privileges. In particular, `mise` was designed to allow installing tooling and utilities at a directory level, attending one of the aims of our vision above.
2. `direnv+mise.sh` installs `uv` and `node`, attending one of the aims of our vision above.
3. Under folder **bin** you can find `bash_install_*` scripts which are intended to install tarballs and zip files under certain conventions. These funcation may or may not be retired in future.
4. Under folder **bin** you can find several `install_*` scripts which probably will be modified so that they update `mise.toml` instead. The exact logic around this procedure needs to be discussed.
5. Under folder **sbin** you can find several `install_*` scripts with require **root** privileges. 
