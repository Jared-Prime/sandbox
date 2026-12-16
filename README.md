# jared-prime/sandbox

Each sandbox packages an agentic harness using the Docker Sandbox v3 Specification[^1].
I use the smolbento runtime to build and host the containers in smolvm on MacOS, and I configure Unsloth Desktop to run local models.
## Usage

### ⌨️ just

The [justfile](justfile) wraps the common workflows for each harness in the repository.

```bash
# validate the pi harness workload and run it in a sandbox
just pi
```

The remaining commands below document the individual `bento` invocations the recipes rely on.

### 🏃‍➡️ run
We need to ensure the sandboxed harness can access the local model via the OpenAI API compatible endpoint.

```bash
# allow the localhost connection
bento policy allow network --sandbox example localhost:8888
```

>ℹ️ Note that the `--sandbox` flag in the above command constrains the allowed domain to only the named sandbox. Leave the flag off to allow _every_ sandbox on your host to inherit the policy.

By default, Unsloth enforces an API key on the endpoint.
This is good practice, and it prepares us to develop against a cloud-hosted LLM in the future.
Use a secrets management tool like `pass` or `op` and safely place the value in an environment variable.

```bash
# unsloth api key
export UNSLOTH_API_KEY=$(pass show unsloth | head -n 1)
```

Our configurations (example: `pi/.config/mcp.json`) include some useful remote MCP server integrations.
Some, like Kagi MCP, allow for an OAuth 2.0 flow to setup credentials for usage.
Some, like GitHub MCP, use personal access tokens to send via `Authorization` header on each request.
Use a secrets management tool to place access tokens in an environment variable

```bash
# GitHub personal access token
export GITHUB_PAT=$(pass show github-pat | head -n 1)
```

Each of these environment variables will be passed to the container when creating the sandboxed environment.

```bash
# run the sandbox from an OCI workload in smolvm
bento run --name example -e UNSLOTH_API_KEY -e GITHUB_PAT 'ghcr.io/jared-prime/sandbox/pi:latest' --workdir /some/place/special
```

### 🏗️ build

This project builds an OCI image named after the respective harness, published on `main` and tagged by release.
When developing, supply the path to the harness directory instead of an OCI reference to build the workload on-demand.

```bash
# validate the workload definition
bento kit validate "$(PWD)/pi"

# build and run the sandbox from the harness directory
bento run --name example -e UNSLOTH_API_KEY -e GITHUB_PAT "$(PWD)/pi" --workdir /some/place/special
```

### 🤖 prompt

The `bento run` command will drop you into the harness.
The `--workdir` flag will merge the specified directory onto the container working directory.

Each harness differs slightly in behavior, so please consult its upstream documentation for interface details.
There are, however, a few things the sandbox provides to ensure safe calling patterns with the selected large language model.
#### file permissions

Try the bang (`!`) on the harness cli to list the files in the working directory

```bash
! ls -la
# total 36
# drwxr-sr-x    1 agent    sandbox       4096 Dec 15 14:25 .
# drwxr-xr-x    1 root     root          4096 Dec 15 14:25 ..
# drwxr-sr-x    4 agent    sandbox       4096 Dec 15 14:25 .cache
# drwxr-sr-x    1 agent    sandbox       4096 Dec 15 15:31 .config
# drwxr-sr-x    4 agent    sandbox       4096 Dec 15 14:25 .local
# drwxr-sr-x    4 agent    sandbox       4096 Dec 15 14:25 .npm
```

You will notice that the harness runs as `agent` under the `sandbox` group.

```bash
! id
# uid=1000(agent) gid=1000(sandbox)
```

This permission set restricts the agent within the sandbox to _only_ the contents of the working directory.
The agent _may_ try to alter any files within this path, even when it _should not_.
Therefore, you _must not_ place data into the working directory that's sensitive, secret, or otherwise dangerous or unsafe.

These Unix-like identity and permissions enforcement - in addition to data protection best practices - are your first defense against a wayward agent.
#### network policies

Likewise, the agent has access to commands in `$PATH`, including `curl`.
However, the sandbox host policies deny access to domains by default.

```bash
! curl example.com
# curl: (6) Could not resolve host: example.com (Domain name not found)
```

You can confirm that the sandbox intercepted the network access from the host machine.

```bash
bento policy log
# SANDBOX        TYPE      HOST                       RULE   REASON          LAST SEEN              COUNT
# example        network   example.com                -      no allow rule   2026-12-15T17:16:38Z   2
```

When an agent needs to access a network location that does not have an allow rule, you may specify the policy on the host, similarly to how we allowed access to localhost:8888 for the local model api.

```bash
bento policy allow network --sandbox example example.com
# allow rule r-47867801: example.com
# Updated 1 running sandbox(es
```

Then you'll see the request succeed from the harness

```bash
! curl example.com
# ... the canonical example html response ...
```

The agent _may_ try to access any network location using installed tools or binaries.
Therefore, you _must not_ allow hostnames that are sensitive, secret, or otherwise dangerous or unsafe.
Moreover, you _should_ specify explicit deny rules for any hostname the agent _must not_ access.
These network policies are your second defense against wayward agents.

[^1]: See [references](docs/references) for third party documentation links.
