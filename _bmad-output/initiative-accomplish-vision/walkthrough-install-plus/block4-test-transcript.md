# Block 4 test transcript — the frozen matrix as a live battery (2026-12-23)

One probe per matrix row; expected behavior from the plan I/O matrix. Probe subshell: activate gate first.

## REQ-01 cell 1 — registry hit records
  rc=0
  recorded: kubectl = "latest"

## REQ-03 -C — mkdir -p creates a nested target first
  rc=0
  nested toml: yes
  recorded: kubectl = "latest"

## REQ-05 — ladder and hybrid recording
  node -> node = "lts"
  kubectl@1.31.0 -> kubectl = "1.31.0"

## REQ-04 informational cells — list, stop, record nothing; rc=1; the dir stays empty
  azure: rc=1  files left: 0
  helm: rc=1  files left: 0
  firefoox: rc=1  files left: 0
  azure: message count=5  list lines=5  (equal: yes)
  azure message: install+: 5 entries match "azure"; it IS one registry name (pypi:azure-cli), yet install_azure* scripts live in bin/ too; name the one you mean:
  helm shows both resolutions:
        script side:     install_helm   (the legacy script keeps its natural name)
        registry side:   install+ registry:helm
  firefoox shows similar:
    install+: we found something similar — retype the name you mean:
        firefox  (script)
    install+: nothing recorded.

## REQ-04 clash resolution — registry: forces the registry side
  rc=0
  recorded: helm = "latest"

## REQ-04 transfer — exec, with the version re-passed as the child $1
  rc=0
  ~/bin/firefox -> /home/rgomes/tools/firefox/firefox

## REQ-02 — no install_kubectl reference outside install_data_tools
  hits: 0

## REQ-02/INV-1 harness rows — cited from the post-correction runs, not re-run here
  heavy: T5.3 PASS via the verb (self-contained fixture), T5.4 PASS via the boot chain, T7.1 190; light 23/1/8 + heavy 31/1/5, T0.2 sole by-design FAIL, zero NEW vs 30/1/6.

## Unverified
- ladder rungs stable/ga and newest-by-created_at: no matrix row exercises them (kubectl covers latest, node covers lts); ls-remote probes were verified in the build battery.
- the transfer row pins the version re-pass by exit status and the symlink only; install_firefox own handling of $1 is the legacy script contract, untouched here.
