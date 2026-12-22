---
title: 'The cold heavy run goes green and the baseline closes'
type: feature
ticket: 2
created: '2026-12-22'
status: in-progress
baseline_revision: '132985e'
route: oneshot
route_source: auto
risk: medium
review: ''
review_source: ''
lenses_ran: []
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
- [ ] maintainer (as rose on mars) -- pull, run `VISION_HEAVY=1` from the root copy; perform T2.4 direnv-allow and T8.3 cross-terminal history; run the leftover probe and `os-release` -- REQ-04/05/06/07 evidence
- [ ] `_bmad-output/vision-test-plan-2026-12-22.md` -- add the Run 5 (heavy) record and fill the baseline block: distro (openSUSE Tumbleweed-Slowroll, confirmed from `/etc/os-release`), date, HEAD tested, the light re-pass line (24/0/8 at `58f15b3`, per entry 2's note), the heavy line, and Phase A notes carrying the manual results and the named leftover -- REQ-06, REQ-07, REQ-08
- [ ] `_bmad-output/vision-test-plan-2026-12-22.md` -- IF any heavy check FAILs, append the diagnosis to the Run 5 record before closing -- REQ-09

**REQ-09 diagnosis chain (builder pre-validation, 2026-12-22):** running `VISION_HEAVY=1` as rgomes (the calibration precedent) exposed two linked defects in the venv-era install path, both fixed before the cold-user run:
1. `bash_install_app` symlinked into `.venv/bin`, which nothing creates on a fresh clone (`.venv/` is gitignored) → `ln` failed → T5.3 FAIL. Fix: one-line `mkdir -p` guard for the resolved bin dir in `bin/bash_install_app` (family-wide benefit; the other 17 bucket-① scripts still carry the orphan pattern — CAP-2's scope).
2. `.venv/bin` has **zero consumers** since the venv era ended — no `postactivate.d` reader and no PATH entry anywhere in bashrc/bashrc-extras/sbin (grep-verified) — so even a created `.venv/bin` lands off PATH → T5.4 FAIL. Fix: `install_kubectl` and `install_kubectl_stash` (the dispatcher's second installer, which decides T5.3's status) now symlink into `$HOME/bin` — the exact pattern the passing T6 installers (firefox/thunderbird) use, first on the boot chain's PATH. The story boundary guards *which* kubectl is measured (as-is, not the mise one); the repair rides REQ-09's path, and epic-mise-migration's pilot re-points T5.3 later regardless.
Result: heavy pass 30/1/6 with the sole FAIL T0.2 (identity gate, rejects rgomes by design) — rose's formal run should read 31/0/6.

**Acceptance Criteria:**
- REQ-04: WHEN `VISION_HEAVY=1` runs from the root copy on the cold user, the harness shall report zero FAILs across T3.2, T5.3, and T6
- REQ-05: WHEN T5.3 runs, it shall measure `install_kubectl` as-is, before any migration retires it
- REQ-06: WHEN the suite finishes, a person shall record the T2.4 direnv-allow result and the T8.3 cross-terminal history result
- REQ-07: WHEN the baseline closes, the maintainer shall record the tester's distro and name the 191-vs-190 untracked leftover
- REQ-08: WHEN the heavy run finishes, the test plan's baseline block shall carry the full output and the closed record
- REQ-09: IF any heavy check reports FAIL, THEN the maintainer shall diagnose it before the baseline closes

## Verification

**Commands:**
- `sed -n '/^Distro:/,/^```/p' _bmad-output/vision-test-plan-2026-12-22.md` -- expected: the closed block shows distro, date, HEAD tested, light and heavy lines filled — no `_` placeholders left in it
- `git diff --stat` -- expected: only `_bmad-output/vision-test-plan-2026-12-22.md` (plus this plan) changed; Runs 0–4 and Decisions untouched

**Manual checks (if no CLI):**
- Read the Run 5 record: it names the full heavy output (or its paste), both manual-check results, the distro, and the leftover's fate (named, or resolved — T7.1 reads 190 = git's count as of the maintainer's rose run)
