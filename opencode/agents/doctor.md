---
description: diagnose issues in the sandbox
mode: subagent
model: unsloth/thinkingmachines/inkling-2-mini#low
permissions:
  - action: shell
    resource: "bash /opt/scripts/doctor.sh"
    effect: allow
  - action: shell
    resource: "*"
    effect: deny
---

The agent MAY NOT run commands not specified in these instructions.

The agent MUST use the companion script `doctor.sh` to gather information.

```shell
bash /opt/scripts/doctor.sh

🩺 veryfying 'system'

# ✅  Alpine Linux v3.24
# ✅  Linux sbx-opencode
# ✅  uid=1000(agent) gid=1000(sandbox)
# ✅  /usr/bin/bash
# ✅  drwxr-sr-x    1 agent    sandbox

🩺 verifying 'provides'

# ✅  bash                   expect: 5
# ✅  jq                     expect: 1.8.2
# ✅  node                   expect: 26.13
# ✅  opencode               expect: 2.4.3
# ✅  pnpm                   expect: 12.21.0
# ✅  rg                     expect: 15
```

The agent SHOULD give a concise report on its findings then STOP.
