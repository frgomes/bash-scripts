---
title: 'The harness ships with the clone'
type: feature
ticket: 1
created: '2026-12-22'
status: built
baseline_revision: '500c005'
route: oneshot
route_source: auto
risk: low
review: quick
review_source: pinned
lenses_ran: [quick]
review_loop_iteration: 0
context: [test-vision.sh, _bmad-output/vision-test-plan-2026-12-22.md]
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-01 REQ-02 REQ-03 INV-1 OKR-1

**Problem:** The acceptance harness lives only in gitignored-shaped `_bmad-output/`, so it does not travel with a clone — Run 2 proved the stale-copy class (its `~/test-vision.sh` copy predated T1.4), and its header still cites the deleted `documentation/vision.md`.

**Approach:** `git mv` the proven self-locating harness to the repo root, fix its two stale header citations to name the root path and README's aims, and prove the light gate green from a fresh clone on the cold user.

</frozen-after-approval>

## Implementation Notes

Oneshot route: the change is one `git mv` plus a header-comment edit (~10 lines) — under the 100-line threshold; no code map, matrix, or design notes needed beyond the task list.

Review patches (2026-12-22, from the quick lens): test-plan Phase B commands and the line-3 companion link re-pointed at the root harness; the header's argument-contract sentence now states the `-f "${1}/bashrc"` condition exactly; this plan's Verification expectation qualified for the cold-user split; the plan file is `git add`ed with this commit so the intent-to-add placeholder never lands empty. Deferred: the `_bmad-output/test-vision.sh` references inside ticket files (S2's `context:`, both `tickets.toml` context lines, the epic's `sources:`/touch point, epic-mise-migration's `sources:`, the initiative's) — a builder never writes ticket files, so the path cleanup is Sofia's tree work; entry 2 carries a `tickets.py note` naming the re-point.

**Execution:**
- [x] `_bmad-output/test-vision.sh` -- `git mv` to repo-root `test-vision.sh`, preserving mode `100755` (verify with `git ls-files -s`) -- REQ-01; history and exec bit survive the move
- [x] `test-vision.sh` -- rewrite the header block (lines 1–14) so the aims citation names README (not deleted `documentation/vision.md`) and the usage example shows the root path (`./test-vision.sh` from a clone, or the argument form) -- REQ-03; header only, no check edits

**Notes so far (2026-12-22):**
- `git mv` clean: same blob `b2deadb`, mode `100755` (REQ-01 exec-bit boundary met); commit `58f15b3`.
- Header rewritten; zero `vision.md` citations remain (REQ-03 met).
- Negative case met: a copy outside the repo prints the usage line, exit 2.
- Cold-user proof (maintainer, 2026-12-22): as `rose` on mars, from `~/workspace/bash-scripts` pulled fast-forward to `58f15b3`, the root copy reports **24 pass / 0 fail / 8 skip** (light). T0.1–T0.6 all PASS as rose, including T0.2's `isolated HOME: /home/rose`. REQ-02 met. Note the split of evidence: fresh-clone self-location proven by the rgomes `/tmp/opencode/s1-clone` run (T0 ran against the clone, no usage error); zero-FAIL light gate proven as rose from her root copy. `frgomes` now exists on origin at `58f15b3` (maintainer pushed).
- T1.4 (bun) is a PASS under rose's mise config — the rgomes-side SKIP was environmental, and the aim-1 trio (node/uv/bun) is fully green on the cold user.
- Environment fact for later stories: `/home/rgomes` is `drwx------`, so rose cannot read the repo in place — the rose-side run uses a world-readable clone at `/tmp/opencode/s1-rose-clone` (copied to `~/s1-clone`). Run 4's `~/test-vision.sh` stale copy is still sitting in rose's home; root-versioning kills that class going forward.

**Acceptance Criteria:**
- REQ-01: WHEN a stranger clones the repo and runs `./test-vision.sh` with no argument, the root copy shall self-locate the repo and run T0 checks without a usage error
- REQ-02: WHEN the light suite runs from the fresh clone on the cold user, it shall report zero FAILs and exit 0
- REQ-03: WHEN the moved script's header is read, it shall cite the root path and README's aims, not `documentation/vision.md`
- REQ-01 failure path: IF the root copy cannot locate the repo from a fresh clone, THEN the builder shall correct the harness before the story closes

## Verification

**Commands:**
- `git clone . /tmp/opencode/s1-clone && /tmp/opencode/s1-clone/test-vision.sh` -- expected: the root copy runs T0 against the clone with no usage error (REQ-01 self-location; as rgomes the identity gates T0.2–T0.4 fail by design — the zero-FAIL light pass belongs to the cold user, recorded in Notes)
- `git ls-files -s test-vision.sh` -- expected: mode `100755`
- `cp test-vision.sh /tmp/opencode/s1-loose.sh && /tmp/opencode/s1-loose.sh` -- expected: usage error, exit 2 (unchanged negative behavior; a copy outside the repo cannot self-locate)
- `git diff --cached -M --stat` (post-`git mv`, staged) -- expected: `test-vision.sh` shown as a rename with only header-line changes; T0–T9 checks byte-identical

**Manual checks (if no CLI):**
- Read the moved header: it names README's nine aims and the root path; no mention of `documentation/vision.md`

## Review Triage Log

- F1 Phase B dead path (`vision-test-plan` lines 35–36) — **patch** — the move invalidated the recorded run commands; re-pointed at the root copy with the self-locating note. Evidence: `ls _bmad-output/test-vision.sh` → gone; root copy verified at `58f15b3`.
- F2 stale-citation cluster — **patch (partial) + defer** — the test plan's line-3 companion link and aims citation re-pointed (README canonical, `vision.md` marked removed); the ticket-file references (`context:` lines, `sources:`, touch points) deferred: a builder never writes ticket files, so the sweep is Sofia's tree work, and entry 2 carries a note. Evidence: reviewer's grep; `documentation/` holds no `vision.md`.
- F3 Verification missing the cold-user qualifier — **patch** — the first command's expectation now names the split: self-location proven as rgomes (identity gates fail by design, `test-vision.sh:53–57`), zero-FAIL light pass proven as rose (Notes).
- F4 index placeholder / empty-blob risk — **patch** — `git add` with this commit; the reviewed snapshot's `lenses_ran: []` vs worktree `[quick]` delta is metadata only. Evidence: `git ls-files -s` showed the intent-to-add empty blob `e69de29`.
- F5 argument contract overclaimed — **patch** — `test-vision.sh:19` honours the argument only when `-f "${1}/bashrc"`, else silently self-locates; the header sentence now states the condition. Simple correction, so the `low` grade does not reject it.
- F6 OKR-1 not closable from this diff — **false** — by design: the coverage matrix maps OKR-1 to S1+S2; this story freezes the gate (INV-1 light re-pass recorded in Notes and on entry 2), and S2's REQ-08 owns the heavy measurement and the baseline block. No defect in the change.
