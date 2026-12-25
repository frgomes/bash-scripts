---
title: "README truth: the nine aims match shipped behavior; the audience line is rescued; the cold re-pass closes the epic"
type: chore
ticket: 4
created: '2026-12-25'
status: built
baseline_revision: '7c587464f4f2d11caea8381c619cbef48ae22d6b'
route: oneshot
route_source: auto
risk: low
review: quick
review_source: pinned
lenses_ran: [quick]
review_loop_iteration: 0
context: [README.md, test-vision.sh]
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** REQ-07, INV-1, INV-2, INV-3, OKR-2

**Problem:** The README is the canonical home of the nine aims, but it was never checked against the post-sweep repo, and the deleted `vision.md`'s audience line — the statement of who the toolbox is for — died with the file instead of landing in its canonical home.

**Approach:** Rescue the audience line verbatim near the top; the investigation has already established every other clause holds (no aim names a retired tool, "A bit of history" and "How it works" are absent, the paste block is byte-identical to root `bashrc-up`, and the quick-curl hits `master/bashrc-up` — root path on the remote's default branch). The remaining act is verification of record plus the maintainer's cold-user harness re-pass that closes the epic.

</frozen-after-approval>

## Implementation Notes

Oneshot route: the change is a few prose lines in one file — the audience-line rescue — plus the story's verification greps and the harness light pass; the code settled in 4.1–4.3, and `INV-2` (aim drift) is discharged by the verification, not by edits.

Executed: the audience line rescued verbatim into README.md as a blockquote — `> Audience: Linux users in general, BSD users aspirational, particularly aiming to software developers.` — placed after the intro line and before the WARNING blockquote (the story's Notes left placement open: "near the top, after the title or intro"). Every other REQ-07 clause verified as already holding: zero retired-tool references, zero "A bit of history" / "How it works", the Installation paste block byte-identical to root `bashrc-up` (re-verified post-rescue via fenced-block extraction — the plan's line-addressed diff was replaced for that reason), the quick-curl on `master/bashrc-up` (root path; `master` is the remote's default branch, `git ls-remote --symref` checked at planning). Harness light 22/1/9, T7.1 = 156 ≥ 150, T0.2 the sole by-design FAIL. The maintainer's cold-user re-pass (INV-1, hitl) is the epic's closing act — handed to the maintainer at presentation.

## Plan Change Log

## Review Triage Log

## Review Triage Log

Review: `quick` lens, pinned source, one context-free explore reviewer. Three findings, all verified real and patched:

1. *The recorded paste-block sync command cannot produce its stated result* — the plan's awk predicate never stopped at the closing fence, emitting trailing prose and failing the diff; the ad-hoc verification had the `{exit}` clause but the recorded command dropped it. Patched: the exit clause is back in the recorded command, and the command was re-run post-patch — the byte-identity it claims now reproduces from the record alone.
2. *`status: in-progress` ships alongside a completed-execution narrative* — real at diff-staging time; resolved by the workflow's own Finalize step, which sets `status: built` before the record commits (the siblings' precedent the finding cites). Patched at finalize.
3. *Missing trailing newline* — patched; the file now ends with `\n` like every sibling record. (The first patch attempt merged two frontmatter lines — `review_loop_iteration: 0context:` — caught on inspection and restored before commit.)

The reviewer's checked-and-holding list (no finding) confirms the substance: the audience line byte-identical to the deleted `vision.md`'s blockquote at `02e6fee~1`, aims nine and numbered, T7.1 = 156, the quick-curl on `master` (the remote's default branch, `git symbolic-ref` confirmed).

## Verification

**Commands:**
- `grep -niE "wabt|terraform|venv_tool|ansible|claude|copilot|headscale|minikube|bashrc-extras|bashrc-KDE|bashrc-tricks|sysadmin-install|scratchpad|unsafe|kubernetes|glassfish|bash_install" README.md` -- expected: zero hits (pre-verified at planning: already holds)
- `grep -niE "a bit of history|how it works" README.md` -- expected: zero hits (pre-verified at planning: already holds)
- `sed -n '1,10p' README.md` -- expected: the audience line — "Linux users in general, BSD users aspirational, particularly aiming to software developers" — appears near the top, verbatim
- `awk '/^```bash$/{n++} n==2 && !/^```/ {print} n==2 && /^```$/{exit}' README.md | diff - bashrc-up` -- expected: byte-identical (the paste block in sync with root bashrc-up; pre-verified at planning, re-verified post-rescue — the rescue shifts the line numbers, so the check extracts the fenced block instead of addressing lines)
- `grep -n "curl -s https://raw.githubusercontent.com" README.md` -- expected: the one-liner fetches `/bashrc-up` from the repo root (the 4.2 re-point)
- `./test-vision.sh` -- expected: light re-pass; T7.1 = 156 ≥ 150; T0.2 the sole by-design FAIL; the maintainer's cold-user re-pass (zero FAILs) closes the epic (INV-1, hitl)
