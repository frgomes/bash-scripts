# Block 1 test transcript — the Verification battery, live (2026-12-25)

Probe subshell: `eval "$(mise activate bash)"` first (gate rule). Every command is the plan's
Verification section — including the three proofs the formal review appended — with the expected
behavior beside each. The intent under test: the frozen block of the story-3.3 plan.

## 1–2. Syntax and structure

$ bash -n bin/install_dbeaver
  rc=0

$ ls -ld ~/.local/share/dbeaver ; ls -l ~/.local/bin/dbeaver
  drwxr-xr-x 242 … /home/rgomes/.local/share/dbeaver
  lrwxrwxrwx … /home/rgomes/.local/bin/dbeaver -> /home/rgomes/.local/share/dbeaver/dbeaver

## 3–8. Version resolution — pin or float

$ bin/install_dbeaver                          (the float — no argument)
  dbeaver: installing version: 26.3.1
  /home/rgomes/.local/bin/dbeaver
  DBeaver 26.3.1.202612201820
  rc=0

$ bin/install_dbeaver latest
  dbeaver: installing version: 26.3.1
  /home/rgomes/.local/bin/dbeaver
  DBeaver 26.3.1.202612201820
  rc=0

$ bin/install_dbeaver 26.3.1                   (the pin — and the idempotent re-run)
  dbeaver: installing version: 26.3.1
  …  rc=0

$ bin/install_dbeaver 9.9.9                    (the pinned 404)
  dbeaver: installing version: 9.9.9
  curl: (22) The requested URL returned error: 404
  rc=22

$ command -v dbeaver ; dbeaver --version       (the install survived the 404)
  /home/rgomes/.local/bin/dbeaver
  DBeaver 26.3.1.202612201820

$ DBEAVER_VERSION=26.3.1 bin/install_dbeaver   (the env pin)
  …  rc=0; the tail printed the symlink path and the version
  (transcript note: the "installing version" echo was cut by `tail -2` in this run; the version
   was confirmed through the tail's own `--version` output)

## 9. The leak check (the review's F3 fix)

  tmp dirs before the battery: 1, after all five install runs: 1 — zero leaks.

## 10–11. The error branches (uname shims)

$ PATH=shim:$PATH bin/install_dbeaver          (shim: `uname -s` → Darwin)
  ERROR: software platform is not supported: darwin
  rc=1

$ PATH=shim:$PATH bin/install_dbeaver          (shim: `uname -m` → riscv64)
  ERROR: hardware platform is not supported: riscv64
  rc=1

## 12–16. The closing state

$ grep -rn "bash_install_tar" bin/ sbin/ | grep -v "^bin/bash_install_tar:" | grep -v bash_install_zip
  bin/install_pulsar:24: …                            (pulsar — the sole caller)

$ grep -nE "venv|apt\+|\.desktop|~/bin|\$\{HOME\}/bin" bin/install_dbeaver
  empty

$ grep -lE "VIRTUAL_ENV|\.venv|apt\+" <the seven epic-rewritten scripts>
  empty                                              (REQ-09's closing state)

$ grep -l "uname -m" <the same seven>
  bin/install_dbeaver                                (arch-selection rides the tarball lane alone)

$ find bin sbin -maxdepth 1 -type f | wc -l
  166                                                (T7.1 — unchanged)

## 17–18. The harness (the builder-machine re-pass)

$ ./test-vision.sh
  == summary: 23 pass, 1 fail, 8 skip ==

$ VISION_HEAVY=1 ./test-vision.sh
  == summary: 31 pass, 1 fail, 5 skip ==

  T0.2 the sole FAIL — the by-design maintainer-HOME marker; the counts match the recorded
  re-passes of stories 1–2 and 3.1–3.2.

## Still unverified

- The maintainer's cold-user re-pass (INV-1, the story's hitl): light + heavy from a cold shell,
  where T0.2 passes and the run reports zero FAILs. Nothing in the battery can stand in for it —
  it is the user's check by design.
