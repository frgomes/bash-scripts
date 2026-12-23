# Demo transcript — bin/install+ (2026-12-23)

All five cells exercised in one sitting. Probe subshell: `eval "$(mise activate bash)"` first (the gate rule); in a login shell the boot chain has already served mise.

## Cell 5, sibling form — inform, never decide

$ install+ azure
install+: 5 entries match "azure"; it IS one registry name (pypi:azure-cli), yet install_azure* scripts live in bin/ too; name the one you mean:
azd                           aqua:Azure/azure-dev
azure                         pypi:azure-cli
azure-cli                     pypi:azure-cli
azure-functions-core-tools    vfox:jdx/vfox-azure-functions-core-tools
azure-kubelogin               aqua:Azure/kubelogin
install+: nothing recorded.
rc=1

## Cell 4, fuzzy miss — similar names, no decision

$ install+ firefoox
install+: no "firefoox" in the mise registry, and no install_firefoox script either.
install+: we found something similar — retype the name you mean:
    firefox  (script)
install+: nothing recorded.
rc=1

## Cell 3, clash — both resolutions shown; the user picks

$ install+ helm
install+: "helm" resolves two ways — the verb will not choose for you:
    script side:     install_helm   (the legacy script keeps its natural name)
    registry side:   install+ registry:helm
install+: nothing recorded.
rc=1

$ install+ -C /tmp/tmp.dpJdgtYEGG registry:helm
install+: wrote .envrc (use_mise)
rc=0
$ grep '^helm' /tmp/tmp.dpJdgtYEGG/mise.toml
helm = "latest"

## Cells 1 + 5, record — the ladder and the hybrid, in a fixture dir

$ install+ -C /tmp/tmp.E52VLVC10h kubectl
install+: wrote .envrc (use_mise)
$ install+ -C /tmp/tmp.E52VLVC10h node
mise /tmp/tmp.E52VLVC10h/mise.toml tools: node@26.15.0
$ install+ -C /tmp/tmp.E52VLVC10h kubectl@1.31.0
mise /tmp/tmp.E52VLVC10h/mise.toml tools: kubectl@1.31.0

$ ls -a /tmp/tmp.E52VLVC10h
  .envrc
  mise.toml
$ cat /tmp/tmp.E52VLVC10h/mise.toml
  [tools]
  kubectl = "1.31.0"
  node = "lts"

## Cell 2, transfer — the legacy script keeps its name and its $1

$ install+ firefox
/home/rgomes/bin/firefox
rc=0

## Pristine proof — informational cells and fixtures leave the repo bare

$ git status --short | grep -cE "\.envrc|mise\.toml"
0
