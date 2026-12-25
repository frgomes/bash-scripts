---
title: 'Self-contained installers: bash_install_* goes extinct, the kubernetes category retires, the trio's venv-era wiring dies'
type: refactor
ticket: 3
created: '2026-12-25'
status: built
baseline_revision: '4fac2edfe6e8f018d2fcad52f6748d717cf3128a'
route: oneshot
route_source: auto
risk: medium
review: quick
review_source: pinned
lenses_ran: [quick]
review_loop_iteration: 0
context: [bin/bash_install_tar, bin/install_pulsar, bin/install_kafka, bin/install_superset, bin/install_dbeaver, user-install/install-solr.sh, user-install/install-mongodb.sh, user-install/install-zeppelin.sh, test-vision.sh]
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-06, INV-1, INV-2, INV-3

**Problem:** The `bash_install_*` helper family survives (`bash_install_tar`, called only by `install_pulsar`) while the modernization aims for pretty simple installation scripts: the venv era is abandoned, postactivate scripts retired, no init scripts under `postactivate.d/` anymore. The k8s trio still carries that wiring (pulsar's heredoc + `${VIRTUAL_ENV}` bin target, kafka's activator + config path, superset's commented block), and the kubernetes-applications category shelves six scripts behind a "category's work" that the maintainer has now dropped.

**Approach:** Delete `bash_install_tar`; pulsar implements the logic in place — version detection, archive download, one-line `tar`, symlink to `~/.local/bin` (the dbeaver precedent) — self-contained. Kill the postactivate/`${VIRTUAL_ENV}` wiring across the trio. Drop the category: solr, mongodb, and zeppelin become plain stayers (their 4.2 fate labels die; bodies unchanged). The dispatcher tails stay duplicated per script — duplication is the aim.

</frozen-after-approval>

## Implementation Notes

Oneshot route: `bash_install_tar` deleted (109 lines); `install_pulsar`'s body rewritten self-contained — the tar worker's logic inlined (cache-check → curl, `tar -C … --strip-components=1`, `ln -sfn` to `~/.local/bin`), the postactivate heredoc and `${VIRTUAL_ENV}` bin target dead, the apt+ curl guard dropped with the venv-era wiring (INV-3); kafka's `__install_kafka_activator` + its two call lines dead; superset's 13-line commented postactivate block dead; the three user-install fate labels dead (bodies `git diff`-clean, −2 lines each). The dispatcher tails stay per-script — untouched, as the renegotiation demands.

Pre-existing drift, recorded not fixed (outside this story's instruction): pulsar's version probe carries a stray `]` in its regex (`'<h3>[0-9.]+</h3>]'`) — kept verbatim; the 2.9.1 fallback served the install. kafka and superset keep their `apt+`/`pip` bodies (rider drift; the category retirement ends their deferral of *wiring*, not a body modernization this story was asked for).

Proofs (all green, post-review): T7.1 = 156 ≥ 150; `bash -n` clean on all six touched scripts; zero `bash_install` calls, zero `postactivate`/`VIRTUAL_ENV` references (the two grep hits are the explanatory comment in install_pulsar); zero `kubernetes-applications` in user-install/; kafka dispatches to `__install_kafka` (activator's departure safe — `tail -1` lands on the tail's own function), pulsar to `__install_pulsar`; the list branch prints function names when sourced; pulsar's real run rc=0 from a foreign cwd (version 2.9.1 via the fallback, `~/.local/bin/pulsar` → `~/tools/pulsar-2.9.1/bin/pulsar`), its idempotent re-run uses the cached archive, and — after the review's cache-path fix — a fresh run with the prior install deleted reinstalls from the cache via the bound `cached` path, rc=0; harness light 22/1/9, T0.2 the sole by-design FAIL.

## Plan Change Log

## Review Triage Log

Review: `quick` lens, pinned source, one context-free explore reviewer. Eight findings, triaged:

- **Accepted (8):**
  1. *Epic REQ-04 not synced with the renegotiation* — patched: supersession marker on the REQ-04 line and a history note under the S2 matrix row. tickets.toml entry 2 stays verbatim — the built story 4.2's record, history by role like the epic's Notes.
  2. *Epic "Done when" first bullet stale* — patched: supersession marker (the category drop ends the trio's deferral at 4.3).
  3. *Story frontmatter `context:` not synced* — patched: the story record now carries the renegotiated list, matching tickets.toml entry 3 and this plan.
  4. *install_pulsar extracts from the wrong path on a Software-cache hit* — real bug, patched: `cached` is now the single archive variable (cache hit → its path; miss → download, then bind the download path); `tar` extracts `${cached}`. Re-proved: fresh run from a foreign cwd with the prior install deleted — 2.9.1 installed via the Downloads cache, rc=0, `~/.local/bin/pulsar` resolving.
  5. *Download validation lost in the inlining* — partial: the bare `curl -sSL` gains `-f` (`curl -sfSL`), so a 404 fails at the download instead of poisoning the cache. The worker's HTTP-200 header probe and `tar -tf` corruption revalidation stay dropped — venv-era machinery the "one line calling tar suffices" renegotiation retires; the remaining failure mode (a truncated cache) fails loudly inside `tar` under `-eu`.
  6. *Verification greps expected zero hits; the explanatory comment hits* — patched: the story's two rows, tickets.toml's `verify`, and this plan's two commands now read "zero beyond install_pulsar's explanatory comment" — the recorded checks match the shipped tree.
  7. *Kafka's `apt+` boundary drift not recorded in the story* — patched: the story's must-not-change line now records kafka's and superset's `apt+`/`pip` bodies.
  8. *Plan miscounts superset's dead block* — patched: 13 comment lines (the diff's −14 includes one blank line).

## Verification

**Commands:**
- `ls bin/bash_install_* ; grep -rn "bash_install" bin/` -- expected: zero helpers; zero code references (the sole hit is install_pulsar's explanatory comment; T7.1: 157 → 156, floor ≥150 holds)
- `bash -n bin/install_pulsar bin/install_kafka bin/install_superset user-install/install-solr.sh user-install/install-mongodb.sh user-install/install-zeppelin.sh` -- expected: all clean
- `(cd /tmp/opencode/e4-scratch && "$(git -C "$OLDPWD" rev-parse --show-toplevel)/bin/install_pulsar")` -- expected: pulsar installs self-contained; `~/.local/bin/pulsar` resolves; no postactivate file written (the real download run — the inline logic's proof)
- `grep -rn "postactivate\|VIRTUAL_ENV" bin/install_*` -- expected: zero hits beyond install_pulsar's explanatory comment
- `grep -rl "kubernetes-applications" user-install/` -- expected: zero hits; `git diff` on the three shows only the two label lines removed, bodies unchanged
- `./test-vision.sh` -- expected: light re-pass; T7.1 reads 156 ≥ 150; T0.2 the sole by-design FAIL; no new FAIL
