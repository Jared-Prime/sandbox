# Network Policy

Outbound network access is denied by default; every reachable host needs an allow rule.

## Defaults

smolbento's `balanced` mode starts from the Docker Sandboxes baseline: 195 rules covering AI
APIs, package registries, code hosts, container registries, cloud services, OS packages,
certificate checks, and Nix caches. See the
[upstream policy documentation](https://github.com/pelotech/smolbento/blob/main/docs/network-and-secrets.md#network-policy).

## Allow rules in this repository

### pi (`https://github.com/jared-prime/sandbox/blob/main/pi/workload.yaml`)

- `account.kagi.com`, `mcp.kagi.com` — Kagi MCP
- `pi.dev` — Pi harness
- `api.githubcopilot.com` — GitHub MCP

### opencode (`https://github.com/jared-prime/sandbox/blob/main/opencode/workload.yaml`)

- `docs.docker.com`, `lmstudio.ai`, `mcp.exa.ai`, `models.opencode.ai`, `opencode.ai`, `unsloth.ai`

### Runtime (`https://github.com/jared-prime/sandbox/blob/main/justfile`)

- `localhost:8888` — Unsloth local model endpoint, scoped to the sandbox at run time.

## Managing rules

- `bento policy ls <sandbox>` — effective rules
- `bento policy log` — blocked requests
- `bento policy allow network [--sandbox <name>] <host>` — add a rule

Never allow hostnames that are sensitive or unsafe.
