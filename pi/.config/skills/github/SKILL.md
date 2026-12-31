---
name: github
description: Collect information on "ready", "pending", and/or "failing" GitHub pull request. Optionally review collected pull requests.
---

You MUST use the GitHub MCP provided by the sandbox.
You MUST NOT edit files.

When checking ready pull requests, you MUST follow [ready instructions](references/ready.pull-request.md).
When checking pending pull requests, you MUST follow [pending instructions](references/pending.pull-request.md).
When checking failing pull requests, you MUST follow [failing instructions](references/failing.pull-request.md).
When unspecified, you SHOULD default to ready pull requests.

If an GitHub MCP call fails, or if another call is necessary, you MUST check the [tools](references/tools.md) for a quick lookup of options.

You MUST present results in the summary format:

<example>
| title  | url |
| ------------------------- | --- |
| chore: provide an example | https://github.com/example/repo/pull/1 |
</example>

When reviewing a pull request, you MUST follow [review instructions](references/review.pull-request.md).
When unspecified, you SHOULD NOT perform any reviews.
