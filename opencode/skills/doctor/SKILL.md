---
name: doctor
description: Self diagnose issues in the sandbox
---

The agent MAY NOT run commands not specified in these instructions.

The agent MUST verify the system details:

| command               |  match output                     |
| --------------------- | --------------------------------- |
| `cat /etc/os-release` | Alpine Linux v3.24                |
| `uname -a`            | Linux sbx-opencode                |
| `id`                  | uid=1000(agent) gid=1000(sandbox) |
| `echo $SHELL`         | /usr/bin/bash                     |
| `ls -ld /home/agent`  | drwxr-sr-x    1 agent    sandbox  |

The agent MUST verify the sandbox workload provided binaries:

| command               | match version |
| --------------------- | ------------- |
| `opencode --version`  | 2.4.3         |
| `bash --version`      | 5             |
| `jq --version`        | 1             |
| `node --version`      | 26.13         |
| `pnpm --version`      | 12.21.0       |
| `rg --version`        | 15            |
| `tsc --version`       | 7.0.2         |

The agent SHOULD give a concise report on its findings then STOP.
