# Block 6 test transcript — ladder rungs and recording (2026-12-23)

Hunt: registry tools that exercise the untested rungs. Probe subshell: activate gate first.

## Rung sweep (mise ls-remote -q <tool>@<channel> answers?)
  12 tools: only java answers lts; of 26 further candidates only rust answers stable; ~40 candidates answer NO ga.

## Rung 2 fall-through — rust (no lts, has stable) — LIVE
  finding: bare "install+ rust" is a CLASH cell (install_rust lives in bin/) — rc=1, both resolutions shown.
  The ladder therefore needs the selector:
  $ install+ -C $T registry:rust
    rc=0  recorded: rust = "stable"
    -> rust = "stable" verbatim: lts rung asked-and-empty, stable rung won. The ladder asked, never knew.

## Rung 1 control — java (has lts) — first rung wins
    rc=0  recorded: java = "lts"

## Rung 3 (ga) — no live tool found
  ~40 registry candidates answer nothing at @ga. The rung is exercised only by the loop itself (same probe as stable, which is live via rust).

## Rung 4 (latest) — kubectl, from the Block 4 battery
  kubectl records "latest" verbatim: all three channel rungs empty, bare ls-remote answers.

## Rung 5 (newest by created_at) — extraction proven on synthetic JSON
  No sampled registry tool answers empty to bare ls-remote, so the rung has no live tool; the pipeline verbatim from bin/install+:94-97 was fed synthetic JSON (3 versions, created_at out of order, newest LAST):
    -> selected 3.0.0 — newest by created_at, not by version and not by input order.
  The plan Code Map records -J carries created_at (probed at build time).

## Recording side (already live from Blocks 1/4/5, restated here for the audit)
  node = "lts" (channel verbatim while mise resolves 26.15.0 underneath — the hybrid)
  kubectl@1.31.0 -> "1.31.0" (pin verbatim, short-circuits the ladder)
  .envrc written only when absent; direnv allow only when direnv exists.

## Unverified
- the ga rung against a live tool (none found); the newest-by-created_at rung against a live tool (none found — synthetic proof only).
- the direnv-allow-failure warning (bin/install+:125-127): allow succeeds everywhere here.
