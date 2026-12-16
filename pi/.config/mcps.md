# MCP Servers

Remote MCP servers configured in `/home/agent/.config/mcp.json`.

## Kagi

Web search and extraction.

- URL: `https://mcp.kagi.com/mcp`
- Auth: OAuth 2.0; credentials established through the flow and stored by the harness.
- Tools: `kagi_search_fetch`, `kagi_extract` (both exposed directly).
- Hosts: `account.kagi.com`, `mcp.kagi.com` (allowed in `pi/workload.yaml`).

## GitHub

Repositories, issues, pull requests, and actions.

- URL: `https://api.githubcopilot.com/mcp/`
- Auth: personal access token sent as `Authorization: Bearer ${GITHUB_PAT}` on each request.
  The justfile sources the token from `pass` and passes it with `bento run -e GITHUB_PAT`.
- Host: `api.githubcopilot.com` (allowed in `pi/workload.yaml`).
