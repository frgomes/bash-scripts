# Vision

> Audience: Linux and BSD users in general, particularly aiming to software developers.

This package **bash-scripts** aims to be convenint in these aspects:

1. Installs a Node LTS at global level, but under user space, not requiring root privileges;

2. Allows specific tooling and utilities to be installed at directory level.

3. Does its best to free you from root privileges. Due to this reason, we prefer **podman**, instead of **docker**, for example. We keep dependency of **root** privileges at minimum.

4. Does its best to free you from package managers provided by the operating system. The long term aim is to free you completely from package managers.

5. Does its best to free you from **flatpak** and **snap**, resorting to **AppImage** or official tarballs, since **flatpak** and **snap** many times present integration issues.

6. Installs official releases of several packages, such as Firefox and Thunderbird for example, without needing the package manager and without requiring root privileges.

7. Provides a vast number of functions which are useful by software developers, in particular.

8. Provides a global history which is shared across all your Bash sessions.

9. Oppionionated installation of packages useful by Emacs.
