# Block 5 test transcript — one measure for ambiguity (2026-12-23)

The trio re-probed at once. Probe subshell: activate gate first.
Invariant under test: for the informational cell, the count printed in the message equals the number of list lines printed beneath it — one measure, one source. The other two cells prove the same measure feeds their gates.

## azure — cell 5, informational: the count/list equality
  rc=1
  install+: 5 entries match "azure"; it IS one registry name (pypi:azure-cli), yet install_azure* scripts live in bin/ too; name the one you mean:
  printed count=5  list lines=5  equal: yes

## node — cell 1: the same full-line grep numbers 1, so the record path fires (V2)
  node full-line matches in the registry: 1 (lone 'node core' line — count>1 would have listed instead)
  record in fixture: rc=0  -> node = "lts"

## helm — cell 3: matches number 10, script side exists, so the clash gate arms (V7)
  helm full-line matches in the registry: 10
        script side:     install_helm   (the legacy script keeps its natural name)
        registry side:   install+ registry:helm

## Side effect observed (and cleaned): record cell defaults to CWD
  the first run of 'install+ node' had no -C and recorded into the repo root (mise.toml with node = lts + .envrc) — the per-directory contract working as designed, on a tree that was pristine before it. Removed; git status shows zero manifest lines again.

## Unverified
- the why-clause caller-side pairing (sibling vs bare-miss wording) — exercised in the Block 1 demo (azure, sibling form) and the Block 4 battery (firefoox, fuzzy form); not re-run here.
