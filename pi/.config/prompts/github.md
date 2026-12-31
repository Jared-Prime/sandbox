---
description: Use the GitHub MCP to collect pull requests that involve me.
---

Call `datetime` with parameter `months: -6` and use this as cutoff.

## Ready

Call `search_pull_requests` with:
- query: `is:pr is:open involves:@me status:success updated:>{{cutoff}}`
- sort: `created`
- order: `asc`

Then present the results in a table following this example:

| PR # | title | url |
| --- | --- | --- |
| 1 | chore: provide an example | https://github.com/example/repo/pull/1 |

If the query returns `total_count: 0`, say so explicitly rather than rendering an empty table.

## Pending

Call `search_pull_requests` with:
- query: `is:pr is:open involves:@me status:pending updated:>{{cutoff}}`
- sort: `created`
- order: `asc`

Then present the results in a table following the same example.

## Failed

Call `search_pull_requests` with:
- query: `is:pr is:open involves:@me status:failure updated:>{{cutoff}}`
- sort: `created`
- order: `asc`

Then present the results in a table following the same example.
