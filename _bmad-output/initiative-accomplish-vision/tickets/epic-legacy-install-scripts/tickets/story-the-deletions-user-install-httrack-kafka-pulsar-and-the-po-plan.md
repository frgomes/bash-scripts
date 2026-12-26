---
title: 'The deletions: user-install/, httrack_fetch, kafka, pulsar, and the postinstall pair — with their doc pages — leave the tree'
type: chore
ticket: 1
created: '2026-12-26'
status: built
baseline_revision: 1b9a4f9497d1c99b720fd01ea90e568b9a3847b2
route: oneshot
route_source: auto
risk: low
review: quick
review_source: pinned
lenses_ran: [quick]
review_loop_iteration: 0
context: [test-vision.sh, README.md]
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-01, REQ-02, INV-1, INV-2, INV-3

**Problem:** The first era left eight entries in the tree that the maintainer's scope list retires — `user-install/` (nifi, solr, mongodb, zeppelin), `bin/httrack_fetch`, `bin/install_kafka`, `bin/install_pulsar`, `postinstall-user.sh`, `postinstall-sysadmin.sh`, and the two doc pages that quick-curl the postinstall pair.

**Approach:** Delete the eight entries (eleven files) and prove the tree carries zero dangling references — the deletions were verified zero-inbound at the epic's refinement and re-verified at this plan's investigation. The harness's T7.1 count follows the deletions on its own (a floor check, ≥150; the count drops 157 → 154); T9.1's anchor already moved to `emacs_configure` in story 2, so no harness edit rides this story.

</frozen-after-approval>

## Implementation Notes

Why oneshot: eleven file deletions, zero code bodies touched, zero harness edits — the purest story of the epic.

Investigation receipts (2026-12-26): the eight names' only inbound references are self-references inside the doomed files (re-grepped across the whole repo, excluding records and documentation — zero outside). `install+`'s registry knows no kafka/pulsar/httrack (CAP-4-covered installers, never registry tools). T7.1 counts `find bin sbin -maxdepth 1 -type f` against a ≥150 floor: 157 today, 154 after — the floor holds, the check needs no edit. The tree is clean: the maintainer landed the three advance-guard edits himself — `c6902c5` (pulsar's comment strip, "Review comments"), `28a3742` (emacs_configure's header comments stripped of ticket-tree vocabulary — his comment style; zero mechanics), `1b9a4f9` (rotate's `.desktop` removal) — so this story is deletions only, and pulsar's committed strip dies with the file.

Ordering: story 2 ran first by the epic's refinement decision — T9.1's re-point landed, so deleting `postinstall-user.sh` here pulls no anchor out from under the gate; every story's re-pass stays FAIL-free.

Receipt (post-build, story 2's record): the maintainer's `28a3742` review-comment edit on `bin/emacs_configure` postdates 5.2's build — recorded here so the plan's quoted script state stays honest; T9.1's `doomemacs/core` anchor is unaffected.

## Plan Change Log

## Review Triage Log

Quick review, one lens, one finding — deferred:

- **F1 (defer).** `bin/kafka_delete_all_topics` — a surviving kafka-ecosystem helper whose only in-tree provisioner (`bin/install_kafka`) retires in this diff. Real, but pre-existing: the deleted installer never set `KAFKA_HOME` either (verified `git show HEAD:bin/install_kafka` — it only created a `tools/kafka` symlink), so the helper already depended on a user-supplied `KAFKA_HOME`; the diff breaks nothing. REQ-01's literal zero-reference gate holds (the helper names none of the eight), and the epic's Boundaries make the scope list the contract — no fifth name joins it. The helper stays until the maintainer calls it; deferred-work entry added, the call surfaced at presentation.

What survived re-derivation (KEEP): the pure-deletion shape — eleven files, zero code bodies, zero harness edits; T7.1's floor (154 ≥ 150) needing no edit; the ordering invariant honored (T9.1's re-point landed in story 2 before the anchor's deletion); the reviewer's clean sweeps (boot chain, docs, README, `.gitignore`, `skills-lock.json` — zero dangling references beyond the records).
