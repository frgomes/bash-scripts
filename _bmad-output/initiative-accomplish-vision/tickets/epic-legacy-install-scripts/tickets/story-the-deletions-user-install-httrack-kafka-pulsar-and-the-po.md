---
id: 1
type: story
title: "The deletions: user-install/, httrack_fetch, kafka, pulsar, and the postinstall pair — with their doc pages — leave the tree"
parent: epic-legacy-install-scripts
covers: [REQ-01, REQ-02]
okrs: []
invariants: [INV-1, INV-2, INV-3]
context: [test-vision.sh, README.md]
after: [2]
refined: true
hitl: false
risk: low
---

# The deletions: user-install/, httrack_fetch, kafka, pulsar, and the postinstall pair — with their doc pages — leave the tree

## Description

Eight files leave the tree per the maintainer's scope list (epic Notes, 2026-12-25/26): `user-install/` in its entirety — nifi, solr, mongodb, and zeppelin, closing the folder's fate map for good — plus `bin/httrack_fetch`, `bin/install_kafka`, `bin/install_pulsar`, `postinstall-user.sh`, `postinstall-sysadmin.sh`, and the two doc pages that quick-curl the postinstall pair. The deletions were verified zero-inbound-reference at the discussion: nothing in the shipped tree (bashrc, bin/, sbin/, README, test-vision.sh, docs/) references any of them by name. The harness's T7.1 count follows the deletions; its floor (≥150) holds. The uncommitted `bin/install_pulsar` comment-strip rides this story's deletion commit.

## Requirements

- **REQ-01 — the deletions land:** WHEN the sweep lands, `user-install/` (nifi, solr, mongodb, zeppelin), `bin/httrack_fetch`, `bin/install_kafka`, and `bin/install_pulsar` shall be gone — grep-verified zero dangling references — and the harness's command count shall follow.
- **REQ-02 — the postinstall era dies:** WHEN the postinstall pair is retired, `postinstall-user.sh`, `postinstall-sysadmin.sh`, `docs/postinstall-user.md`, and `docs/postinstall-sysadmin.md` shall be gone.
- **INV-1 harness gate:** WHEN the sweep lands, `test-vision.sh` shall re-pass light and heavy from its repo-root copy with no new FAIL.

## Invariants & Boundaries

- Binding invariants: `INV-1` — Harness gate; `INV-2` — Aim drift; `INV-3` — No root, no distro.
- Must not change: any file but the eight deletions and `test-vision.sh`'s count expectation — the deletions touch no body.
- Must not change: the four exemplars' bodies — their `.desktop`/`~/bin`/`TOOLS_HOME` sweep is story 3's.
- Out of this story: `emacs_configure`'s birth (story 2 — **predecessor**: T9.1's re-point to it must land here first, or this story's deletion of `postinstall-user.sh` pulls the anchor out from under the check); the XDG migration (story 3).
- Hitl: none — the builder runs the deletions, the greps, and the harness re-passes.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| [REQ-01] | `ls user-install/ bin/httrack_fetch bin/install_kafka bin/install_pulsar postinstall-user.sh postinstall-sysadmin.sh docs/postinstall-user.md docs/postinstall-sysadmin.md` | all eight gone — "No such file" across the board | CLI |
| [REQ-01] | grep the shipped tree for the eight names | zero inbound references | CLI |
| [REQ-01] | `./test-vision.sh` light and heavy | no new FAIL; T7.1's count follows (−8); the floor ≥150 holds | CLI |
| [REQ-02] | grep `postinstall` across the shipped tree | zero hits outside the epic's records | CLI |

Verify: the eight files are gone with zero dangling references; the harness re-passes light and heavy; the count follows.

## References

- parent — _bmad-output/initiative-accomplish-vision/tickets/epic-legacy-install-scripts/epic-legacy-install-scripts.md, sections Requirements (REQ-01, REQ-02), Story Coverage Matrix (S1), and Notes (the scope list — decision ①②③④)
- receipt — the discussion's verification: zero inbound references from the shipped tree (2026-12-26)
- precedent — E4's 4.1/4.2 sweep commits — the deletion shape this story repeats

## Notes

- The uncommitted `bin/install_pulsar` comment-strip (the maintainer's edit, 2026-12-25) rides this story's deletion commit — the file dies with the edit on it.
- Ordering (epic's refinement decision, 2026-12-26): this story runs **after** story 2 — T9.1 anchors on `postinstall-user.sh` until the re-point lands, so the birth and the re-point precede the deletion that removes the anchor; every story's re-pass stays FAIL-free.