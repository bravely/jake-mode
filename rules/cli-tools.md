# Installed CLIs come first

For the jobs below, the installed CLI is the route, ahead of a connector, the browser or `curl`. Check `command -v <tool>` before calling a job impossible, since a cloud session loads this rule without the tools, and take flags from `--help`. `command -v` misses a Mac app's CLI kept inside its bundle, such as Rex's `rex`, so look in `/Applications` too before saying a tool isn't installed. Signing in to any of them is my job; where a bullet names a status command, it shows whether a session is active.

- **`gh`**: anything on GitHub, private repos included.
- **`gws`**: my personal Google account, jake@demarest-mays.com, which the session's Google connectors can't reach: Gmail, Calendar, Drive and the rest. `gws schema <service.resource.method>` gives a call's parameters and body. `gws auth status` shows the account and its scopes.
- **`op`**: my 1Password: passwords, API tokens, and stored files such as keys. Hand a secret to the command that needs it and keep it out of the transcript: `op read op://<vault>/<item>/<field>` inside a substitution, or `op run` over an env file of secret references. It signs in through the desktop app; `op whoami` shows the session.
- **`td`**: Todoist, by the route the `todoist-access` rule picks.
- **`skepsis`**: my review gate before any PR of code you wrote. Start it in the background on the branch's diff, `skepsis --no-open -f <base>`, adding `--send 'jq -c "{type:\"user\",message:{role:\"user\",content:.prompt}}" | nc -U "$CLAUDE_CODE_MESSAGING_SOCKET"'` when that variable is set so each comment reaches the session. Hand me the full URL it prints, and open the PR once I say the review is done. With nobody there to review, open it and say in the hand-off that the gate was skipped.
