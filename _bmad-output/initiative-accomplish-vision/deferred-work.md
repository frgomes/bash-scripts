# Deferred work

Entries appended by `bmad-build` when a review or scope pass defers work this plan did not do. Never edit old entries here.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-measured-baseline/tickets/story-the-harness-ships-with-the-clone-plan.md`
  summary: Re-point the `_bmad-output/test-vision.sh` references left in ticket files after story 1.1 moved the harness to the repo root (S2's `context:` and both `tickets.toml` context lines in epic-measured-baseline; the epic's `sources:` and touch point; epic-mise-migration's `sources:`; the initiative's touch-point and References lines).
  evidence: the quick review found the cluster (reviewer's grep across `_bmad-output/`); a builder never writes ticket files, so the cleanup is Sofia's tree work — entry 2 of epic-measured-baseline already carries a `tickets.py note` naming the re-point so its builder is not misled.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-install-verb-pilot-registry-discovery-ladder-hybrid-reco-plan.md`
  summary: Rose's cold-user re-pass of the harness — INV-1's literal zero-FAIL gate. `cd repo; direnv allow .; ./test-vision.sh; VISION_HEAVY=1 ./test-vision.sh` — T0.2's sole rgomes FAIL is by design (`HOME = /home/rgomes` is the test itself), and the rgomes runs carry that 1 FAIL exactly as the 30/1/6 baseline does.
  evidence: quick-lens finding F4 (2026-12-23): the recorded re-pass reports light 23/1/8 and heavy 31/1/5, not zero FAILs; the frozen INV-1 row was not renegotiated, and the plan's Design Notes already record the cold-user ritual.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-install-verb-pilot-registry-discovery-ladder-hybrid-reco-plan.md`
  summary: The house tail's sourced branch on `bin/install+` is vacuous by construction — `grep -E "^function [a-zA-Z0-9]"` cannot match any of the seven `_`-prefixed functions, so sourcing the verb lists nothing. Cosmetic: the executed branch works, and the verbatim tail was a design promise. A fix (widen the tail's grep, or rename a public function) trades verbatimness for a listing nobody asked for.
  evidence: quick-lens finding F5 (2026-12-23), inspected against the retired `bin/install_kubectl` and `bin/install_firefox`, whose public functions start with letters and do list when sourced.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-install-verb-pilot-registry-discovery-ladder-hybrid-reco-plan.md`
  summary: `bin/kubectl_stats` and `bin/kubectl_stats_cluster` die after reaching kubectl — `mkString: line 5: 1: unbound variable` (the resource-list pipe feeds mkString an unbound `$1` under `bash -eu`). Pre-existing: each helper's body is byte-identical to baseline except the re-pointed fallback line, and rc=1 holds with kubectl pre-served.
  evidence: patch-round probe (2026-12-23, F1 verification): fresh unserved dir, kubectl off PATH — both helpers reach `kubectl api-resources` then fail at mkString, rc=1 identical on the preserved path; the since-baseline diff shows only the fallback line changed in each.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-install-verb-pilot-registry-discovery-ladder-hybrid-reco-plan.md`
  summary: The house tail's `[_ != $0]` test misfires under wrappers and hostile `_` — `bash bin/install+ …` (or `env …`) leaves `_` pointing at whatever ran before, so the sourced branch answers with a vacuous listing instead of executing; and `_` is special in bash, so no assignment survives to a source (recipe that works: `true /zzz; source bin/install+`). Joins the F5 entry: both are the tail's sourced/exec boundary biting callers, house-wide (every install_* carries the verbatim-identical tail).
  evidence: walkthrough Block 3 test transcript (the gate probe measured silence rc=0 twice before switching to direct invocation) and Block 7 test transcript (two failed sourcing attempts before the recipe); block3-test-transcript.md, block7-test-transcript.md under walkthrough-install-plus/.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-plain-batch-fourteen-bucket-1-scripts-and-gron-install-t-plan.md`
  summary: The memlog citation convention split — the memlog's own entries cite entry numbers while plans cite exact file lines, so crossing documents misdirects (the story's "memlog 38" names the walkthrough entry at line 38, not "Home debris superseded" at line 42).
  evidence: Quick-lens F2 (2026-12-24): the story Notes and the fold-back entry resolve only under a line−4 offset (48 lines / 43 entries); the plan's other citations (34-37, 39, 45, 46) resolve as exact lines. Settle one convention at the next fold-back; the story leaf is frozen and the fold-back entry is history, so neither can be rewritten.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-plain-batch-fourteen-bucket-1-scripts-and-gron-install-t-plan.md`
  summary: `brainstorm-tarball-convention/ideas.md` rides the S2 diff untracked and unreferenced — the cell-4 tarball discussion's session record, out of S2's scope, with no memlog entry recording its convening.
  evidence: Quick-lens F7: the story's boundaries assign the cell-4 family (dbeaver/kafka/pulsar/wabt) to epic-sanctioned-expedients; the memlog ends at "Consistency tail" without the convening. Whether it joins this batch's commit or the expedients epic's record is the maintainer's call at commit time.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-plain-batch-fourteen-bucket-1-scripts-and-gron-install-t-plan.md`
  summary: SETTLED (2026-12-24, maintainer at story 3.3's refine) — the entry above closes: the cell-4 run adopts into the expedients epic's record — its frontmatter carries `status: complete` (the provisioning-shape precedent); 3.3's leaf and the container already cite it; the memlog records the adoption. The file is tracked (committed since the entry was written); the "untracked" clause is stale.
  evidence: memlog 57 named the run's adoption "E3's refine work" — this pass is it; the maintainer answered the deferred-work call (adopt) directly.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-plain-batch-fourteen-bucket-1-scripts-and-gron-install-t-plan.md`
  summary: The epic's INV-1 literal ("no epic shall close while test-vision.sh, run from its repo-root copy on the cold user, reports any FAIL") is stricter than the batch's recorded practice (T0.2 fails by design on the maintainer's HOME) — inherited from S1, documented, not lost.
  evidence: Quick-lens F9: deferred-work already carries "Rose's cold-user re-pass of the harness — INV-1's literal zero-FAIL gate"; reconciling the epic's wording with the practice at the epic's close is the settling act (the cold-user re-pass is the gate it waits on).

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-plain-batch-fourteen-bucket-1-scripts-and-gron-install-t-plan.md`
  summary: `bin/install_jupyter` and `bin/install_scala_metals` bodies still call `coursier launch` / `coursier bootstrap` / `coursier install`, but the verb's github: backend delivers `cs` — the guard's provider and the body's command disagree on a clean machine (the guard fires, installs cs, then the body fails).
  evidence: The re-point hunks changed the guard RHS only (`|| install+ coursier`); the body lines are unchanged context. The shim tree carries `cs`, not `coursier`. The cell-3 verdict (memlog, 2026-12-24) settles the end state: the cell-3 rewrite (epic-sanctioned-expedients) carries the bootstrap line `command -v cs || install+ coursier` plus the cs-install launcher PATH link step.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-plain-batch-fourteen-bucket-1-scripts-and-gron-install-t-plan.md`
  summary: SETTLED (2026-12-24, post-commit on the maintainer cue) — the entry above closes: install_scala_metals settled in story 3.1, and `bin/install_jupyter` re-pointed after 3.1's commit — the hardened `command -v cs && cs --version || install+ coursier` guard, `cs launch --fork almond:<version> -- --install --force` (REQ-04's incantation, the epic's Never-line), and the lane's `[env] _.path` ensure block. The entry's own evidence line predicted exactly this end state.
  evidence: cold-directory run — the populated `mise.toml` carries both layers; the worker's cs leg completes (the scala kernel installs under `~/.local/share/jupyter/kernels/scala`); the residual errno=127 is the venv-era `jupyter kernelspec list` tail (jupyter off PATH), pre-existing and owned by story 3.2's rewrite (REQ-04: the kernelspec directory is the tail). Harness re-passes light 23/1/8 + heavy 31/1/5.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-legacy-install-scripts/tickets/story-aim-9-gets-its-home-bin-emacs-configure-is-born-plan.md`
  summary: `bin/emacs_configure`'s refresh tail hard-requires `emacs` on PATH (doom exits 1 without it; under `set -e` the script dies after its clones and links succeed), while the harness leaves emacs presence an open decision (T9.2 "DECISION NEEDED: does the package install emacs, or assume the distro provides it?").
  evidence: quick-review finding F3 (story 5.2, 2026-12-26) — doom's `bin/doom` errors "Are you sure Emacs is installed and in your $PATH?"; T9.1 (the `-x`+grep check) would still pass on an emacs-less machine, so the aim-9 gate and the tail's requirement disagree there. Settles with T9.2's decision, not with this story.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-legacy-install-scripts/tickets/story-the-deletions-user-install-httrack-kafka-pulsar-and-the-po-plan.md`
  summary: `bin/kafka_delete_all_topics` survives the deletions as a kafka-ecosystem helper whose only in-tree provisioner (`bin/install_kafka`) just retired — it reads `$KAFKA_HOME/bin/zookeeper-shell.sh`, and nothing in the shipped tree sets `KAFKA_HOME`; it stays or retires on the maintainer's call.
  evidence: quick-review finding (story 5.1, 2026-12-26) — the dangling dependency is pre-existing (the deleted installer never set `KAFKA_HOME` either), the helper names none of the eight deleted entries, and the epic's Boundaries make the scope list the contract ("no fifth name joins it") — so the helper stays until called. The call: keep it as a user-supplied-`KAFKA_HOME` tool, or retire it with the ecosystem.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-legacy-install-scripts/tickets/story-the-deletions-user-install-httrack-kafka-pulsar-and-the-po-plan.md`
  summary: SETTLED (2026-12-26, post-commit on the maintainer's cue — "Since KAFKA is gone, bin/kafka_delete_all_topics should go") — the entry above closes: the helper retired with the ecosystem, one commit after 5.1's; the shipped tree carries zero kafka references.
  evidence: the maintainer's call exercised the scope-list contract's own clause — no fifth name joins it *unless the maintainer says so*, and he did. Verified at the commit: zero kafka references across the shipped tree, T7.1's floor holds (153 ≥ 150), harness light 22/1/9 with T0.2 the sole FAIL.

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-legacy-install-scripts/tickets/story-xdg-convergence-tools-home-goes-extinct-and-the-literals-plan.md`
  summary: `bin/install_calc_wp34s` fails its download — the 2017 sourceforge URL answers a 302 redirect page and the fetch carries no `-L`; under the story's new header (`set -euo pipefail`) the failure propagates (rc 2) where the pre-migration script limped on. Pre-existing rot in a migrated file: the URL fix is a defect of its own, not of the XDG migration, and the scope list kept the file's body untouched beyond it.
  evidence: 5.3's verification smoke (2026-12-26) — proven pre-existing by running HEAD's (65a8529) copy of the script against the same Downloads cache; wp34s is not harness-covered (the heavy leg exercises firefox/thunderbird/free42).

- source_plan: `_bmad-output/initiative-accomplish-vision/tickets/epic-legacy-install-scripts/tickets/story-xdg-convergence-tools-home-goes-extinct-and-the-literals-plan.md`
  summary: REFINE (2026-12-26, same day) — the entry above holds (cold rc 2; the URL cure stays deferred), plus a new fact: a warm machine *masks* the rot as rc 0. The smoke's own failed tar leaves `~/.local/share/wp34s` existing but empty, and the cached 511-byte 302 page satisfies the archive search — so the `-d` extraction guard skips and the writer pins a dangling `WP-34s` link. The guard joins free42's F1 class (the executable's-presence form, landed with the fallback-rule follow-through): warm now fails honestly at rc 2; the dangling link self-heals once the URL cure lands the binary.
  evidence: bare-shell probes under `env -u XDG_DATA_HOME …` (2026-12-26) — warm rc 0 with the dangling link before the guard change, rc 2 "This does not look like a tar archive" after; the cold fixture rc 2 in both states.
