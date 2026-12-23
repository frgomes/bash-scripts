# Walkthrough — bin/install+

Target: [bin/install+](../../../bin/install+) — story 2.1's verb pilot (committed as 25737c0 mid-review, code only).
Review log: [walkthrough-install-plus-log.md](walkthrough-install-plus-log.md). Review started and closed 2026-12-23. All eight blocks gone through; wrap-up folded the findings into deferred-work and the memlog (entry 33).

Blocks are accepted only when the user says so. Label: `current` = being reviewed now; `open` = not yet visited. Work performed on a block does not itself mean it is accepted.

- [x] **Block 1 — Intent** · done — reviewed 2026-12-23; Demo move exercised all five cells (demo-transcript.md)

  Verbatim from the target's ticket — the frozen `<frozen-after-approval>` block of [story 2.1's plan](../../../_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-install-verb-pilot-registry-discovery-ladder-hybrid-reco-plan.md):

  > **Problem:** The 20 venv-pattern tools ride bespoke installers with the maintainer's where/what decisions baked in — decisions that rot in place (`install_firefox` pins 159.0.1 beside a 161.0.1 URL) — while the user drove the verb but never the decision. The re-cut epic calls for one generic verb that keeps the user the driver.
  >
  > **Approach:** One `install+` bash script in `bin/` orchestrating mise non-interactively: registry discovery with ambiguity-grep; five-cell routing (registry → ladder + record; script-only → transfer; clash → warn+stop showing both resolutions; miss → fuzzy info); `-C` chdir; the `registry:` selector. The version ladder probes `mise ls-remote <tool>@<channel>`; recording delegates to `mise use -y` (channel/latest verbatim; explicit version pinned). kubectl is the first registry-path proof; T5.3 re-points at the verb; `install_kubectl` retires.

  Provenance: pasted verbatim from the plan's frozen Intent section; that plan is the target's ticket.

- [x] **Block 2 — Broad strokes** · done — reviewed 2026-12-23

  Five entry points, in reading order — open them in sequence and the mechanism holds without reading anything else:

  1. [bin/install+:312-318](../../../bin/install+#L312-L318) — the house dispatcher tail: sourced → list functions; executed → run the last `__` function with `"$@"`.
  2. [bin/install+:161-212](../../../bin/install+#L161-L212) — `__install+` entry: parses `-C <dir>`, `<tool>[@<version>]`, the `registry:` selector; guards a leading-dash version slot; gates on mise's presence.
  3. [bin/install+:244-308](../../../bin/install+#L244-L308) — the five-cell routing: record / transfer / clash-warn / ambiguity-list / fuzzy-info — inform, never decide.
  4. [bin/install+:83-102](../../../bin/install+#L83-L102) — `__install+_ladder`: lts → stable → ga → latest → newest by created_at, each rung asked via `mise ls-remote`.
  5. [bin/install+:104-129](../../../bin/install+#L104-L129) — `__install+_record`: hybrid recording through `mise use -y` (channel or pin verbatim) + plumbing deploy (`.envrc`, `direnv allow`).

- [x] **Block 3 — Slice: argument parsing and guards** · done — reviewed 2026-12-23; Test move battery (block3-test-transcript.md)

  Mechanism: getopts takes `-C`, then one positional spec is split on `@` (a bare second positional is house muscle memory; `@` wins on conflict); every malformed shape meets the same usage line; the mise-presence gate encodes the two-scenarios rule.

  - [bin/install+:168-175](../../../bin/install+#L168-L175) — getopts loop + usage
  - [bin/install+:182-204](../../../bin/install+#L182-L204) — spec split, bare-version positional, the leading-dash guard (review finding F6)
  - [bin/install+:206-212](../../../bin/install+#L206-L212) — the mise-presence gate ("the boot chain owns it")

- [x] **Block 4 — Slice: the five-cell routing** · done — reviewed 2026-12-23; Test move, frozen matrix live battery (block4-test-transcript.md)

  Mechanism: a forced `registry:` selector short-circuits first; otherwise script-exact × registry-exact × the ambiguity count decide the cell; transfer execs the legacy script with `_` pinned so the child's house tail runs its installer instead of listing functions; informational cells exit non-zero and record nothing.

  - [bin/install+:247-254](../../../bin/install+#L247-L254) — the forced selector
  - [bin/install+:256-280](../../../bin/install+#L256-L280) — script-exact branch: clash (N>1) shows both resolutions; N=1 records (node's path); transfer's `_` pin
  - [bin/install+:282-298](../../../bin/install+#L282-L298) — exact registry hit: sibling-form list (azure) vs record (kubectl)
  - [bin/install+:300-308](../../../bin/install+#L300-L308) — bare-miss list + fuzzy miss

- [x] **Block 5 — Slice: one measure for ambiguity** · done — reviewed 2026-12-23; Test move, trio re-probed (block5-test-transcript.md)

  Mechanism: the registry is fetched once into two globals; a full-line grep is simultaneously the match list and the count, so the number that routed the cell is the number printed (review finding F3); the why-clause names the ambiguity that actually fired (F2).

  - [bin/install+:214-228](../../../bin/install+#L214-L228) — the fetch + the single measure
  - [bin/install+:136-142](../../../bin/install+#L136-L142) — `__install+_list` prints the list's own line count

- [x] **Block 6 — Slice: ladder and recording** · done — reviewed 2026-12-23; Test move, rung hunt (block6-test-transcript.md)

  Mechanism: each channel rung is probed against the tool's own source; the first existing rung wins; a fully-empty result falls to newest-by-created_at via the JSON field order; recording is `mise use -y` with the spec verbatim — the hybrid — then the plumbing deploys.

  - [bin/install+:85-100](../../../bin/install+#L85-L100) — ladder rungs + the newest fallback
  - [bin/install+:108-128](../../../bin/install+#L108-L128) — record + the `.envrc`/`direnv allow` deploy

- [x] **Block 7 — Slice: fuzzy similarity** · done — reviewed 2026-12-23; Test move, distance vs independent implementation (block7-test-transcript.md)

  Mechanism: bounded Levenshtein with a length pre-check; candidates come from registry names and script basenames within edit distance 2, nearest first — information, never a decision.

  - [bin/install+:35-54](../../../bin/install+#L35-L54) — the distance function
  - [bin/install+:58-77](../../../bin/install+#L58-L77) — similar-names over registry + scripts

- [x] **Block 8 — Periphery** · done — reviewed 2026-12-23

  - [bin/install+:3-32](../../../bin/install+#L3-L32) — the header comment: the in-file map of the five cells and the contract.
  - [bin/kubectl_certs:4](../../../bin/kubectl_certs) — one of the verb's four in-house callers (fallback + re-eval); siblings: [bin/kubectl_events:4](../../../bin/kubectl_events), [bin/kubectl_stats:5](../../../bin/kubectl_stats), [bin/kubectl_stats_cluster:5](../../../bin/kubectl_stats_cluster).
  - [test-vision.sh:183-202](../../../test-vision.sh) — T5.3/T5.4's self-contained fixture: the verb's acceptance.
  - [direnv+mise.sh](../../../direnv+mise.sh) — untouched: serving is the boot chain's; the verb's job ends at record + plumbing.
  - [story 2.1 plan](../../../_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/tickets/story-the-install-verb-pilot-registry-discovery-ladder-hybrid-reco-plan.md) + [memlog](../../../_bmad-output/initiative-accomplish-vision/tickets/epic-mise-migration/.memlog.md) + [deferred-work](../../../_bmad-output/initiative-accomplish-vision/deferred-work.md) — the account: change log, triage log, deferrals.
