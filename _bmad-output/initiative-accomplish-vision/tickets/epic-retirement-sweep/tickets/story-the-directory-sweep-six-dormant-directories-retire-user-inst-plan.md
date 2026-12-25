---
title: 'The directory sweep: six dormant directories retire; user-install/ prunes to four; bashrc-up lands at the repo root'
type: chore
ticket: 2
created: '2026-12-25'
status: built
baseline_revision: 'c96550d'
route: oneshot
route_source: auto
risk: low
review: quick
review_source: pinned
lenses_ran: [quick]
review_loop_iteration: 0
context: [unsafe/bashrc-up, README.md, user-install/install-nifi.sh, user-install/install-solr.sh, user-install/install-mongodb.sh, user-install/install-zeppelin.sh, test-vision.sh]
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-03, REQ-04, REQ-05, INV-1, INV-2, INV-3

**Problem:** The repo still carries six dormant directories — `bashrc-extras/`, `bashrc-KDE/`, `bashrc-tricks/`, `sysadmin-install/`, `scratchpad/`, and `unsafe/` (22 files, the last holding only `bashrc-up`) — with no asset rescued but `bashrc-up`, which moves to the repo root per the epic's option A. `user-install/` still holds 16 installers; the settled prune keeps exactly four: nifi as-is, and solr, mongodb, and zeppelin carrying the kubernetes-applications category fate as a label until the category's work (option i, pulsar's precedent). The onboarding ritual's two homes disagree after the move: the README quick-curl still fetches `unsafe/bashrc-up`.

**Approach:** `git rm` the 12 pruned installers and the 21 retiring files; `git mv unsafe/bashrc-up` to the root (a move, not a rewrite — its 4 lines are `${HOME}`-relative and break nothing); re-point the README quick-curl to the root path; add the fate-label header comment to the three category-bound scripts (bodies otherwise unchanged); re-pass the harness light.

</frozen-after-approval>

## Code Map

- `user-install/` — 16 `install-*.sh` files. Die (12): ant, dropbox, dwhelper, glassfish, go, gradle, groovy, hyperledger, karaf, sphinx, vscode, zipkin. Stay (4): nifi, solr, mongodb, zeppelin. Zero cross-references anywhere — no stayer names another file; no `install_*` function is called from bashrc/bin/sbin/postinstall*/test-vision.sh/README. No fate labels exist yet; all four start `#!/bin/bash` + function (zeppelin: `#!/bin/bash -eu`).
- The six directories — 22 files total: bashrc-extras/ 9 (wkhtmltopdf/), bashrc-KDE/ 6 (4 `.khotkeys` + `kde_config_restore.sh` + menus/), bashrc-tricks/ 2, sysadmin-install/ 1 (assets/ddns-update — `bin/ddns-update`'s near-duplicate, unlinked), scratchpad/ 3, unsafe/ 1 (`bashrc-up`, sole file, executable, 4 lines).
- `unsafe/bashrc-up` — 4 lines, all `${HOME}`-relative paths; the only repo path it writes is root `bash-scripts/bashrc`. Moving it breaks nothing inside it.
- README.md:89 — the quick-curl `curl -s https://raw.githubusercontent.com/frgomes/bash-scripts/master/unsafe/bashrc-up | bash` — the ONLY shipped-tree reference into the six directories (verified: zero hits for all six names elsewhere; `bin/backup:140`'s "unsafe" comment and `bin/ddns-update`'s `/etc/ddns-update.conf` paths are false positives).
- README.md:73-78 — the inlined paste block in "## Installation"; lines 74-77 are byte-identical to `bashrc-up`'s 4 lines. Since the move changes no content, the paste block stays in sync with zero edits — verify, don't touch.
- test-vision.sh — zero literal mentions; the coupling is structural: `:22-27` anchors on a path holding a root `bashrc` — root `bashrc-up` aligns the onboarding entry with the root-anchored model. Unedited.

## Implementation Notes

Oneshot route: 33 files removed (`git rm` ×12 user-install die-candidates + ×21 directory files across the six dirs; 677 + 1867 = 2544 lines gone, 2545 with the one README line), one `git mv` (unsafe/bashrc-up → root bashrc-up, rename detected at 100% similarity, mode 755 preserved), three two-line fate-label comments added, one README line re-pointed. No surprises — the investigation had settled every fact (zero cross-references among user-install files; README:89 the sole shipped-tree reference into the six dirs; bashrc-up's `${HOME}`-relative internals move-safe; the paste block at README:74-77 already byte-identical, so sync needed zero edits).

Verification (all green, commands per the plan): six dirs report No such file; `user-install/` holds exactly the four stayers; `git show c96550d:unsafe/bashrc-up | cmp - bashrc-up` identical (move, not rewrite); README zero `unsafe` hits, quick-curl fetches `.../master/bashrc-up`, paste block byte-identical to root `bashrc-up`; zero six-dir names in the shipped tree; label diffs are +2 comment lines each, bodies untouched; harness light 22/1/9 — T7.1 still 157, T0.2 the sole by-design FAIL, no new FAIL.

## Plan Change Log

## Review Triage Log

- Implementation Notes misstate the directory side's line count ("~200" vs the real ~1867; 2544 total) — **real, low; patched.** Counts corrected to 677 + 1867 = 2544 lines, per the reviewer's per-file arithmetic.
- The plan's `context:` lists `unsafe/bashrc-up`, which the same diff renames away — **real, low; rejected.** Context paths resolve against `baseline_revision` by convention (the story's verbatim `context:` list is the ticket-resolution rule — 4.1's plan carries the same shape with its nine deleted files), and the post-change path `bashrc-up` is named throughout the Code Map and Verification. Editing the plan's copy would break the verbatim rule the story file itself (outside this diff) also carries.
- The literal six-name grep meets one prose false positive (`bin/backup:140`'s "unsafe for filenames") that only the Code Map reconciles — **real, low; patched.** The Verification bullet now greps path form (`unsafe/` with the slash — the form the run actually used, rc=1) and names the false positive inline.

Nothing deferred.

## Verification

**Commands:**
- `ls -d bashrc-extras bashrc-KDE bashrc-tricks sysadmin-install scratchpad unsafe` -- expected: six "No such file or directory"
- `ls user-install/` -- expected: exactly install-nifi.sh, install-solr.sh, install-mongodb.sh, install-zeppelin.sh
- `git diff --stat` on the three category-bound scripts vs baseline -- expected: each gains only the fate-label comment lines near the top; bodies unchanged
- `git show c96550d:unsafe/bashrc-up | cmp - bashrc-up` -- expected: identical (a move, not a rewrite)
- grep README.md for `unsafe/` -- expected: zero hits; the quick-curl fetches `.../master/bashrc-up`; README lines 74-77 still byte-identical to root `bashrc-up`
- grep the shipped tree (bashrc, bin/, sbin/, test-vision.sh, README.md, user-install/) for the six directory names in path form (`unsafe/` with the slash) -- expected: zero hits; the word "unsafe" alone has one prose false positive (`bin/backup:140`, "unsafe for filenames" — disclosed in the Code Map, not a path reference)
- `./test-vision.sh` -- expected: light re-pass; T7.1 still reads 157 (no bin/sbin moves); T0.2 the sole by-design FAIL; no new FAIL
