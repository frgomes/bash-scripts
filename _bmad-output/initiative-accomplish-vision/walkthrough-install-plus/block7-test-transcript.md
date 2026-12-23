# Block 7 test transcript — fuzzy similarity (2026-12-23)

The distance function against known pairs (expectations from an independent Python implementation, computed before the probe ran), then similar_names at the threshold edge. Probe subshell: activate gate first.

## Sourcing the verb — the tail's _ contract applies to the probe itself
  The tail tests [ $_ != $0 ], and _ is special: bash clobbers it after every command, so no assignment survives to the source. Two failed attempts before the recipe:
    1. _ holding mise's multi-line activation dump -> 'too many arguments' -> EXEC branch -> usage + exit ended the probe shell mid-transcript.
    2. _=/nonexistent then source -> _ clobbered to empty by the time the test ran -> same exec branch.
  Recipe that works: make the LAST ARGUMENT of the preceding command a single word != $0, then source:
    true /zzz; source bin/install+ >/dev/null 2>&1
  The functions then load and persist in the probe shell.

## __install+_distance — known pairs (expected: independent Python Levenshtein, precomputed)
  distance('firefox','firefox') = 0   expected 0   (exact)   [OK]
  distance('firefox','firefoox') = 1   expected 1   (one insert)   [OK]
  distance('kitten','sitting') = 3   expected 3   (classic)   [OK]
  distance('flaw','lawn') = 2   expected 2   (sub+sub)   [OK]
  distance('ab','cba') = 2   expected 2   (transposition = 2 ops)   [OK]
  distance('firefoxfirefox','firefoxx') = 6   expected 6   (all deletions; length bound 14-8=6)   [OK]
  distance('Firefoox','firefox') = 2   expected 2   (case-sensitive: F->f sub AND trailing x del)   [OK]
  distance('','x') = 1   expected 1   (empty vs one char)   [OK]
  distance('firefox','f') = 6   expected 6   (length bound)   [OK]
  ALL PAIRS AGREE: yes

## Length pre-check — the guard is sound (distance >= |length difference|)
  distance('firefox','f') = 6 — a 2-off query can never reach a 1-char name, so the pre-check skips such pairs before the DP runs.

## __install+_similar_names — threshold edge, both sources
  $ similar_names firefoox   (the Block 1/4 case: distance-1 script hit)
    1	firefox	script

  $ similar_names azure-clli (both sources, distances 1 and 2)
    1	azure-cli	registry
    2	azure_cli	script

  $ similar_names zzzqqqxxx  (nothing within 2 — the floor of cell 4)
    output: []

  $ similar_names e          (cap: nearest first, head -10)
    lines returned: 10 — capped at 10

## Unverified
- the caller-side rendering of the source tag (firefox  (script)) — exercised in the Block 1 demo and Block 4 battery, not re-run here.
- the d<=2 threshold at distance exactly 2 — azure-clli's azure_cli hit (script, distance 2) is the live edge case; it passes.
