# Installed CLIs come first

Use the installed CLI for these jobs, ahead of a connector, the browser or `curl`. Take commands and flags from its `--help`. Signing in is my job.

Before saying a tool is missing, try `command -v <tool>`, then look in `/Applications`: a Mac app can keep its CLI inside its bundle, as Rex does with `rex`. A cloud session loads this rule without the tools.

- **`gh`**: anything on GitHub.
- **`gws`**: my personal Google account, jake@demarest-mays.com, which the session's Google connectors can't reach.
- **`op`**: my 1Password: passwords, API tokens, and stored files such as keys. Keep secrets out of the transcript by passing them straight to the command that needs them, with `op read` inside a substitution or `op run`.
- **`td`**: Todoist, when the `todoist-access` skill picks it.
- **`skepsis`**: my review gate before any PR of code you wrote.
  1. Start one per PR in the background, on that PR's diff alone: `skepsis --no-open -f <base> -t <PR's top rev>`. When `$CLAUDE_CODE_MESSAGING_SOCKET` is set, add `--send 'jq -c "{type:\"user\",message:{role:\"user\",content:.prompt}}" | nc -U "$CLAUDE_CODE_MESSAGING_SOCKET"'` so my comments reach the session. Give the background command the description `Skepsis: <what the PR changes>`, in about five words, such as `Skepsis: open source license check`. The side panel shows it, so I can tell the reviews apart.
  2. Hand me the full URL it prints with a short summary, so I can pick up the context cold: what the work is for, what this PR changes, and how it fits with any other PRs.
  3. Once I say the review is done, stop that skepsis, since a running one blocks archiving the session. Then open the PR. With nobody there to review, do the same and say in the hand-off that the gate was skipped.
