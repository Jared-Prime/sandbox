Determine the cutoff date (seven days ago) by running

Call the `iso-datetime.ts` tool extension with `days: -7`.
Use this date as the cutoff.

Call the GitHub MCP `search_pull_requests` with:
- query: `is:pr is:open involves:@me status:failure review:required updated:>{{cutoff}}`
- sort: `created`
- order: `asc`

You MUST NOT add or remove query parameters from the instructions.
You MUST replace the cutoff with the determined datetime.
