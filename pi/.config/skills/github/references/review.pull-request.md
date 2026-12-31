Given a URL to a GitHub Pull Request with format `https://github.com/{{ owner }}/{{ repo }}/pull/{{ number }}`, extract the owner, repo, and number.

Then call `pull_request_read` with:
- method: `"get"`
- owner: `{{ owner }}`
- repo: `{{ repo }}`
- pullNumber: `{{ number }}`

Report the diff statistics in a list following this example:

| ------------- | ---- |
| additions     | 1068 |
| deletions     | 495  |
| changed files | 48   |
| commits       | 11   |

If the diff statistics contain more than 500 additions or deletions, stop.

Otherwise, call `pull_request_read` a second time with:
- method: `"get diff"`
- owner: `{{ owner }}`
- repo: `{{ repo }}`
- pullNumber: `{{ number }}`

Write the returned payload to a temporary file, then analyze the provided diff for:

- syntax errors and typos
- logical errors and semantic ambiguity
- saftety or security concerns

If the diff is low risk and mergeable, say "ship it" and stop.

Otherwise, give a report on findings.
