Determine the cutoff date (thirty days ago) by running

Call the `iso-datetime.ts` tool extension with `days: -30`.
Use this date as the cutoff.

Call the GitHub MCP `search_pull_requests` with:
- query: `is:pr is:open involves:@me status:success review:required updated:>{{cutoff}}`
- sort: `created`
- order: `asc`

You MUST NOT add or remove query parameters from the instructions.
You MUST replace the cutoff with the determined datetime.
