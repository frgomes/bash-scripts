---
tracker_id: ""
type: epic
title: "legacy install scripts — first-era arbitrary decisions revisited and taken down"
parent: "initiative-accomplish-vision"
covers: []
okrs: []
invariants: []
sources:
  - _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/brainstorm-mise-provisioning-shape.md
companions: []
after: []
refined: false
risk: medium
---

# Legacy install scripts

Stub — seeded 2026-12-23 from the mise-provisioning-shape brainstorm's scope boundary. Not yet refined; requirements await their own session.

## Description

The surviving first-era `install_*` scripts — `install_firefox`, `install_thunderbird`, and alike — still carry arbitrary decisions from the first era: stale pins (`version=159.0.1` beside a 161.0.1 URL), venv-era remnants, and desktop semantics (`.desktop` files, icons, `~/bin` symlinks) that the registry path does not carry. This epic revisits their implementation details and takes the arbitrary decisions down. The verb `install+` already serves them — transfer control, cell 2 of the scenario map — and every clash warning `install+` prints is this epic's work radar.

## References

- intent — _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/brainstorm-mise-provisioning-shape.md, section "Scope boundaries"
- session — _bmad-output/initiative-accomplish-vision/brainstorm-mise-provisioning-shape/ideas.md, the maintainer's boundary decision (entries 55+)
