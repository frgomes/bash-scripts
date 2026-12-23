# Review log: walkthrough-install-plus

Target: bin/install+ (story 2.1's verb; staged tree since 010f569, uncommitted)

## 1 — orientation — target and ticket identified

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T11:56:24-0300

- Action: user selected target bin/install+; governing ticket = story 2.1 plan (frozen Intent + matrix); verb read in full this session.
- Result: narrative + log created; block 1 = verbatim frozen Intent/Approach with provenance note; blocks 2-8 drafted open.
- Evidence: _bmad-output/initiative-accomplish-vision/walkthrough-install-plus/walkthrough-install-plus.md; the plan under tickets/epic-mise-migration/tickets/.
- Open: walkthrough itself not yet presented — block 1 is current.

## 2 — block 1 — Demo move: five cells exercised live

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:05:34-0300

- Action: ran the verb through all five cells in a probe subshell (activate gate), records into mktemp fixtures; transcript saved beside the narrative.
- Result: every cell matched the frozen matrix — azure 5-match stop rc=1 with count=list; firefoox fuzzy rc=1; helm clash shows both resolutions, registry:helm records; kubectl latest / node lts / pin verbatim; firefox transfer rc=0; repo pristine after (0 manifest lines).
- Evidence: walkthrough-install-plus/demo-transcript.md
- Open: none.

## 3 — block 1 — accepted; block 2 opened

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:08:39-0300

- Action: user accepted block 1 after the Demo; narrative box checked, block 2 marked current.
- Result: block 1 done with the Demo transcript as its evidence; no narrative shape rejected, no constraint added.
- Evidence: walkthrough-install-plus.md (block 1 checked); log entry 2.
- Open: commit ask pending — tree dirty (staged story change + untracked walkthrough notes); block 2 current.

## 4 — review session — commit: code only

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:10:59-0300

- Action: committed the code paths (bin/, test-vision.sh) per the user's call; _bmad-output artifacts (plan, memlog, deferred-work) and the walkthrough notes stay uncommitted — "ignore files under _bmad-output".
- Result: local commit created (hash in git log -1); the held _bmad-output changes remain staged, the walkthrough folder untracked.
- Evidence: git log -1 --stat; git status --short.
- Open: block 2 current — Draw and Second opinion offered, no move picked yet.

## 5 — block 2 — accepted; block 3 opened

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:15:57-0300

- Action: user accepted block 2; narrative box checked, block 3 marked current.
- Result: no shape rejection, no constraint added; the code-only commit (25737c0) landed mid-review per the user's call.
- Evidence: walkthrough-install-plus.md; log entries 3-4.
- Open: block 3 current — Test and Formal review offered, no move picked yet.

## 6 — block 3 — Test move: parsing-and-guards battery

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:17:08-0300

- Action: battery of six malformed shapes (usage+rc=1 each), three controls (ladder fallback, bare-version pin, @-wins), the mise-absent gate, plus a script-style-invocation probe.
- Result: all expectations met. First gate attempt via 'bash bin/install+' returned silence rc=0 — the inherited '_' took the tail's sourced branch (deferred F5's edge, house-wide); re-run as direct invocation shows the gate's three-line diagnostic rc=1.
- Evidence: walkthrough-install-plus/block3-test-transcript.md
- Open: login-shell gate branch and the direnv-absent warning path remain unverified (noted in transcript).

## 7 — block 3 — accepted; block 4 opened

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:18:50-0300

- Action: user accepted block 3 after the Test battery; box checked, block 4 marked current.
- Result: transcript's invocation-edge finding (inherited '_' vs $0 under wrappers) recorded; ties to the deferred F5, house-wide tail, not a verb defect.
- Evidence: walkthrough-install-plus/block3-test-transcript.md; log entry 6.
- Open: block 4 current — Formal review and Test offered, no move picked yet.

## 8 — block 4 — Test move: frozen matrix as a live battery

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:19:58-0300

- Action: one probe per I/O-matrix row (REQ-01..05 plus the REQ-02 reference grep); informational cells also checked for empty destination dirs; azure's message count compared to its printed list.
- Result: all rows met — kubectl records latest; -C mkdir -p nested target records; node lts / kubectl@1.31.0 pin verbatim; azure+helm+firefoox rc=1 with zero files left and count=5=list; registry:helm records; firefox transfer rc=0 with the version re-passed to install_firefox (symlink -> tools/firefox/firefox); zero install_kubectl references outside install_data_tools. Unverified rows named: ladder stable/ga + newest fallback (build-battery only), install_firefox's own  handling.
- Evidence: walkthrough-install-plus/block4-test-transcript.md
- Open: block 4 stays current pending the user's call; Formal review and Draw were offered.

## 9 — block 4 — accepted; block 5 opened

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:20:44-0300

- Action: user accepted block 4 after the matrix battery; box checked, block 5 marked current.
- Result: no shape rejection, no constraint added; Formal review and Draw were offered and declined for this block.
- Evidence: walkthrough-install-plus.md; log entry 8.
- Open: block 5 current — Test offered (the azure/node/helm count pair), no move picked yet.

## 10 — block 5 — Test move: the trio re-probed; one side effect found and cleaned

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:22:07-0300

- Action: azure/node/helm probed at once; count-vs-list equality asserted on the informational cell; node's and helm's gate arming checked against the raw registry measure; node's record run in a fixture.
- Result: azure 5=5 equal yes (single measure holds live); node full-line grep = 1 -> record path (V2); helm = 10 -> clash gate arms (V7). Side effect: the first node probe had no -C and recorded into the repo root (new untracked .envrc + mise.toml) — the per-directory contract by design; removed, tree pristine again. Transcript's first draft mis-parsed node/helm (non-informational cells have no printed count); rewritten.
- Evidence: walkthrough-install-plus/block5-test-transcript.md
- Open: block 5 stays current pending the user's call.

## 11 — block 5 — accepted; block 6 opened

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:22:41-0300

- Action: user accepted block 5 after the trio battery; box checked, block 6 marked current.
- Result: no shape rejection, no constraint added. The record-at-CWD side effect (repo-root pollution on a -C-less run) was found by the test, cleaned, and recorded in the transcript.
- Evidence: walkthrough-install-plus.md; log entry 10.
- Open: block 6 current — Test and Second opinion offered, no move picked yet.

## 12 — block 6 — Test move: ladder rung hunt; one clash-cell finding

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:24:25-0300

- Action: swept ~50 registry candidates for rung coverage; rust probed live at rung 2 via registry: selector; java control at rung 1; rung 5 extraction proven on synthetic JSON with the pipeline verbatim.
- Result: rust = "stable" recorded (fall-through live); java = "lts" (first rung wins); no ga-answering and no bare-empty tool found in the sample — rungs 3 and 5 carry no live tool (ga shares the stable probe; rung 5 proven synthetically, picks newest by created_at out of order). Finding: bare install+ rust / install+ java are CLASH cells (legacy scripts), so ladder testing must ride the registry: selector — Block 4's semantics re-verified from this side.
- Evidence: walkthrough-install-plus/block6-test-transcript.md
- Open: block 6 stays current pending the user's call.

## 13 — block 6 — accepted; block 7 opened

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:25:52-0300

- Action: user accepted block 6 after the rung hunt; box checked, block 7 marked current.
- Result: no shape rejection, no constraint added. Rungs 3 and 5 carry no live tool in the sampled registry — ga shares stable's probe body; rung 5 proven on synthetic JSON; both named unverified in the transcript.
- Evidence: walkthrough-install-plus.md; log entry 12.
- Open: block 7 current — Test offered (distance edges: equal-length, case, empty), no move picked yet.

## 14 — block 7 — Test move: distance vs independent implementation; _ contract edge from the test side

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:27:47-0300

- Action: nine distance pairs against a precomputed Python Levenshtein; similar_names probes (script hit, both-source hit at d=1 and d=2, empty floor, ten-line cap).
- Result: ALL PAIRS AGREE. Two probe-side findings: (1) the tail's [_ != /bin/bash] test bites the probe itself — _ is special and clobbered; recipe that works is 'true /zzz; source bin/install+' (recorded in the transcript, ties to deferred F5); (2) my own display parsing was wrong twice before pipe-delimited pairs — the FIRST draft's predicted values were also wrong (6 not 5; 2 not 1), caught by computing expectations independently BEFORE the probe.
- Evidence: walkthrough-install-plus/block7-test-transcript.md
- Open: block 7 stays current pending the user's call.

## 15 — block 7 — accepted; block 8 opened

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:28:39-0300

- Action: user accepted block 7 after the distance battery; box checked, block 8 marked current.
- Result: no shape rejection, no constraint added. The _-contract recipe (true /zzz; source bin/install+) is recorded in the transcript as reusable probe knowledge.
- Evidence: walkthrough-install-plus.md; log entry 14.
- Open: block 8 (periphery) current — last block; no move picked yet.

## 16 — block 8 — accepted; all blocks gone through

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:29:24-0300

- Action: user accepted block 8; box checked. All eight blocks done. Wrap-up offered.
- Result: no shape rejection, no constraint added at any point. Moves taken: Demo (block 1), Test (blocks 3, 4, 5, 6, 7). Declined: Draw, Formal review, Second opinion, Drive. Mid-review commit (25737c0, code only) per user's call; _bmad-output stays uncommitted by the user's standing decision.
- Evidence: walkthrough-install-plus.md (all boxes checked); transcripts block3/4/5/6/7 + demo-transcript.md.
- Open: review itself not closed — user has not said the review is done.

## 17 — wrap-up — findings folded; review closed

Session: ses_d61e471fdffey5zZT17oZa1tA1 · Timestamp: 2026-12-23T12:30:07-0300

- Action: user chose fold-in-and-close. deferred-work gained a fourth entry (the tail's [_ != $0] misfire under wrappers + _ clobbering, joining F5's sourced/exec boundary); memlog entry 33 records the walkthrough, its moves, its evidence, and the 25737c0 mid-review commit. Narrative header marks the review closed. Everything git add'd, nothing committed (_bmad-output stays uncommitted by standing call).
- Result: review done. Four deferred entries now live in deferred-work.md; memlog at 33.
- Evidence: deferred-work.md; .memlog.md; walkthrough-install-plus.md header.
- Open: none from this review. Road ahead (user's call): push 25737c0, S2's refine, or S3's.
