---
title: 'The cold heavy run goes green and the baseline closes'
type: feature
ticket: 2
created: '2026-12-22'
status: built
baseline_revision: '132985e'
route: oneshot
route_source: auto
risk: medium
review: quick
review_source: pinned
lenses_ran: [quick]
review_loop_iteration: 0
context: [test-vision.sh, _bmad-output/vision-test-plan-2026-12-22.md]
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-04 REQ-05 REQ-06 REQ-07 REQ-08 REQ-09 INV-1 OKR-1

**Problem:** The heavy half of SC-1 has never been measured — T3.2 (container smoke), T5.3 (`install_kubectl` as-is), and T6 (Firefox/Thunderbird) have never run, and the test plan's baseline block still reads "Distro: (record — still open)" and "Heavy run: pending".

**Approach:** The maintainer, as rose on mars, runs `VISION_HEAVY=1` from the root-versioned harness plus the two manual checks and the leftover probe; the builder records everything — full output, manual results, the distro, and the named leftover — into a closed baseline (a Run 5 record plus the filled block).

</frozen-after-approval>

## Implementation Notes

Oneshot route: the builder-side change is one file — the test plan's new Run 5 record and the filled baseline block (~60 lines of data entry, additions only). HITL is inherent: the run itself and the two manual steps belong to a person as rose (`hitl: true` on the ticket). Risk stays medium per `tickets.py find`: first-ever heavy run — network downloads and the never-exercised `install_kubectl`/`install_firefox`/`install_thunderbird` paths on the cold user; a heavy FAIL opens REQ-09's diagnosis path.

**Execution:**
- [x] evidence gathering (provenance split by the measurement stop) -- light re-pass: the maintainer as rose at `58f15b3` (24/0/8); heavy pass, T2.4, T8.3, leftover probe and `os-release`: the builder's pre-validation on the maintainer's warm machine at `fc6649a` -- REQ-04/05/06/07 evidence
- [x] `_bmad-output/vision-test-plan-2026-12-22.md` -- add the Run 5 (heavy) record and fill the baseline block: distro (openSUSE Tumbleweed-Slowroll, confirmed from `/etc/os-release`), date, HEAD tested, the light re-pass line (24/0/8 at `58f15b3`, per entry 2's note), the heavy line, and Phase A notes carrying the manual results and the named leftover -- REQ-06, REQ-07, REQ-08
- [x] `_bmad-output/vision-test-plan-2026-12-22.md` -- IF any heavy check FAILs, append the diagnosis to the Run 5 record before closing -- REQ-09

**Close (2026-12-22):** the maintainer ended the measurement loop — "stop these measurements" — after the light re-pass (their rose paste, 24/0/8 at `58f15b3`), the builder's heavy pre-validation (30/1/6 at `fc6649a`, sole FAIL T0.2 by design), the mechanical T2.4/T8.3 pre-validations, and the leftover resolution (190 = git). The baseline closes on that evidence with provenance stated in the Run 5 record: the heavy pass ran on the maintainer's warm machine, the cold-user heavy confirmation remains available on request. The T2.4 refinement (`.envrc` alongside `mise.toml`) and the T8.3 cross-process proof are recorded as Run 5's manual-check results.

**REQ-09 diagnosis chain (builder pre-validation, 2026-12-22):** running `VISION_HEAVY=1` as rgomes (the calibration precedent) exposed two linked defects in the venv-era install path, both fixed before the cold-user run:
1. `bash_install_app` symlinked into `.venv/bin`, which nothing creates on a fresh clone (`.venv/` is gitignored) → `ln` failed → T5.3 FAIL. Fix: one-line `mkdir -p` guard for the resolved bin dir in `bin/bash_install_app` (family-wide benefit; the other 17 bucket-① scripts still carry the orphan pattern — CAP-2's scope).
2. `.venv/bin` has **zero consumers** since the venv era ended — no `postactivate.d` reader and no PATH entry anywhere in bashrc/bashrc-extras/sbin (grep-verified) — so even a created `.venv/bin` lands off PATH → T5.4 FAIL. Fix: `install_kubectl` and `install_kubectl_stash` (the dispatcher's second installer, which decides T5.3's status) now symlink into `$HOME/bin` — the exact pattern the passing T6 installers (firefox/thunderbird) use, first on the boot chain's PATH. The story boundary guards *which* kubectl is measured (as-is, not the mise one); the repair rides REQ-09's path, and epic-mise-migration's pilot re-points T5.3 later regardless.
Result: heavy pass 30/1/6 with the sole FAIL T0.2 (identity gate, rejects rgomes by design). (A rose heavy run — never executed, the measurement stop landed first — would read **32/0/5**, not the 31/0/6 first projected: her light re-pass's 24 pass + 3 heavy checks converting skip→pass (T3.2, T5.3, T6.1) + 5 new heavy-only checks (T5.4, T6.0, T6.2–T6.4), 5 skips remaining.)
- Decision (2026-12-22, maintainer): keep the fix and the as-is measurement — the baseline closes with `install_kubectl` measured green as-is (aim 5's tarball path measured once); epic-mise-migration's pilot still retires the script and re-points T5.3 in epic 3. The two `install_kubectl` lines are throwaway by design; the `bash_install_app` mkdir guard survives for the venv-pattern family until CAP-2 retires it.

**Acceptance Criteria:**
- REQ-04: WHEN `VISION_HEAVY=1` runs from the root copy on the cold user, the harness shall report zero FAILs across T3.2, T5.3, and T6
- REQ-05: WHEN T5.3 runs, it shall measure `install_kubectl` as-is, before any migration retires it
- REQ-06: WHEN the suite finishes, a person shall record the T2.4 direnv-allow result and the T8.3 cross-terminal history result
- REQ-07: WHEN the baseline closes, the maintainer shall record the tester's distro and name the 191-vs-190 untracked leftover
- REQ-08: WHEN the heavy run finishes, the test plan's baseline block shall carry the full output and the closed record
- REQ-09: IF any heavy check reports FAIL, THEN the maintainer shall diagnose it before the baseline closes

## Verification

**Commands:**
- `awk '/^Distro: *openSUSE/,/^```$/' _bmad-output/vision-test-plan-2026-12-22.md` -- expected: the closed block shows distro, date, HEAD tested, light and heavy lines filled — no `_` placeholders left in it. (Scoping note: the Phase C template block still exists with its `_` placeholders — it is the pre-run template, superseded by the closed block below it; the awk anchor selects the closed one.)
- `git diff 132985e --stat` -- expected: the test plan, this plan, `bin/bash_install_app`, `bin/install_kubectl`, `bin/bash_install_tar`, and `test-vision.sh` — the venv-path repair (REQ-09, `fc6649a` plus the `bash_install_tar` guard), the T2.4 check-text refinement, and the baseline close; Runs 0–4 and Decisions untouched

**Manual checks (if no CLI):**
- Read the Run 5 record: it names the full heavy output (or its paste), both manual-check results, the distro, and the leftover's fate (named, or resolved — T7.1 reads 190 = git's count as of the maintainer's rose run)

## Review Triage Log

Quick lens, 10 findings — triaged against the maintainer's low-risk directive (cosmetic rejected, real patched):

- F1 Verification's `git diff --stat` expectation stale — **patch** — the expectation now names the delivered change set (both plans, the test plan, and the three installer/harness files). Evidence: the diff under review plus `fc6649a`.
- F2 Verification's `sed` lands on the Phase C template first — **patch** — anchored to the closed block (`awk '/^Distro: *openSUSE/,/^```$/'`); the template's supersession is noted in the expectation.
- F3 REQ-04's zero-FAIL heavy run never happened on the cold user — **documented, renegotiated** — the maintainer's "stop these measurements" renegotiates the frozen intent mid-story; the Close section and the Run 5 record state the provenance, and the cold-user heavy confirmation remains on request. No file change.
- F4 REQ-08's "full output" carried nowhere — **patch** — the 61-line verbatim heavy output pasted into the Run 5 record, adjacent to the closed block.
- F5 The 31/0/6 projection doesn't reconcile — **patch** — corrected: a rose heavy run (never executed) would read 32/0/5 (24 pass + 3 skip→pass conversions + 5 new heavy-only checks; 5 skips remain). The projection is moot anyway — the measurement stop landed first.
- F6 `bash_install_tar` never got the mkdir guard — **patch** — the same one-line guard as `bash_install_app`; standalone `install_kubectl_stash` no longer depends on dispatcher ordering, and the plan's pattern-parity claim becomes accurate. Evidence: `bin/bash_install_tar` line 24 had no guard while `bash_install_app` did; the measured path passed only because the dispatcher runs `install_kubectl` first.
- F7 Story invariant "Must not change: `install_kubectl`" textually broken — **documented** — the boundary guards *which* kubectl is measured (as-is vs the mise one), per the maintainer's recorded decision; the plan's Decision line carries it (entry 2's `tickets.py note` is gated once a build has started, and a builder never writes ticket files).
- F8 T2.4's check text contradicts the recorded refinement — **patch** — the harness's `meh T2.4` text now requires a `.envrc` alongside `mise.toml`, so the next runner isn't misled by the baseline's own finding.
- F9 T2.4/T8.3 provenance ambiguous across artifacts — **patch** — the plan's Execution line and the test plan's manual-check paragraph now name the builder's rgomes shell; the maintainer's rose light re-pass is separately attributed.
- F10 "T1.4 flips SKIP→PASS" misdescribes the delta — **patch** — verified: `git show d7af646:_bmad-output/test-vision.sh | grep -c T1.4` = 0 — Run 4's copy had no T1.4 at all; absent→PASS reconciles 23→24 with the skip set unchanged.
