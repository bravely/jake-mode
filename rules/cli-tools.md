# Installed CLIs come first

Use the installed CLI for these jobs, ahead of a connector, the browser or `curl`. Take commands and flags from its `--help`. Signing in is my job.

Before saying a tool is missing, try `command -v <tool>`, then look in `/Applications`: a Mac app can keep its CLI inside its bundle, as Rex does with `rex`. A cloud session loads this rule without the tools.

- **`gh`**: anything on GitHub.
- **`gws`**: my personal Google account, jake@demarest-mays.com, which the session's Google connectors can't reach.
- **`op`**: my 1Password: passwords, API tokens, and stored files such as keys. Keep secrets out of the transcript by passing them straight to the command that needs them, with `op read` inside a substitution or `op run`.
- **`td`**: Todoist, when the `todoist-access` skill picks it.
