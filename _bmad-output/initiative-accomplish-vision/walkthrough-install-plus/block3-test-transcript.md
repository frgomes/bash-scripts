# Block 3 test transcript — parsing and guards (2026-12-23)

Probe subshell: `eval "$(mise activate bash)"` first (gate rule). Expected: every malformed shape meets the house usage line at rc=1; controls still record; the gate speaks when mise is absent.

## Malformed shapes — one voice, rc=1

$ install+
  usage: install+ [-C <dir>] <tool>[@<version>] | registry:<tool>
  rc=1

$ install+ -Z x
  usage: install+ [-C <dir>] <tool>[@<version>] | registry:<tool>
  rc=1

$ install+ -C
  usage: install+ [-C <dir>] <tool>[@<version>] | registry:<tool>
  rc=1

$ install+ ''
  usage: install+ [-C <dir>] <tool>[@<version>] | registry:<tool>
  rc=1

$ install+ registry:
  usage: install+ [-C <dir>] <tool>[@<version>] | registry:<tool>
  rc=1

$ install+ kubectl -C /tmp/x
  usage: install+ [-C <dir>] <tool>[@<version>] | registry:<tool>
  rc=1

## Controls — the valid shapes still work

$ install+ -C /tmp/tmp.Jcd2t6sURl kubectl@          (empty @ version -> ladder)
  rc=0  recorded: kubectl = "latest"

$ install+ -C /tmp/tmp.V5IIyrt5sh kubectl 1.31.0    (bare version positional)
  rc=0  recorded: kubectl = "1.31.0"

$ install+ -C /tmp/tmp.RiKhwnQKHd kubectl@1.31.0 2.0.0  (@ wins the conflict)
  rc=0  recorded: kubectl = "1.31.0"

## The gate — mise absent from PATH (the probe-shell branch)

$ PATH=/usr/bin:/bin bin/install+ kubectl   (relative path skips lookup; the verb runs with a restricted PATH)
  install+: mise is not on PATH — the boot chain owns it.
            login shell: cd/prompt serves it.
            probe subshell: eval "$(mise activate bash)" first.
  rc=1

## Invocation edge — house-tail `_` inheritance (ties to the deferred F5)

$ env PATH=/usr/bin:/bin bash bin/install+ kubectl   (script-style / wrapper invocation)
  rc=0  (silence = the sourced branch's vacuous function list)

The tail compares the INHERITED `_` against `$0`; any wrapper (env, bash-script-style) or inherited mismatch leaves `_` pointing at something else, so the sourced branch answers. House-wide: every install_* carries the verbatim-identical tail — this is the edge the F5 deferral already covers, not a verb defect. The exec branch is the contract.

## Unverified

- the login-shell branch of the gate (scenario 1): needs an interactive prompt shell; the harness serving checks cover it (T5.4).
- the direnv-absent warning path (bin/install+:124-128): direnv is present everywhere here.
