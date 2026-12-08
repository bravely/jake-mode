# Driving a browser

Two tools drive a browser, and the job decides which.

- **`playwright-cli` for anything scripted, recorded or headless**: a verification skill's drive steps, a demo video, a screenshot for a PR, and any browser work in a terminal or cloud session. Its own `playwright-cli` skill has the commands and the video and PR-attachment recipes. Where that skill is missing, `playwright-cli --help` has the commands.
- **The desktop app's browser pane for interactive checking**, where I watch the page and can take over. It records no video, so a recording goes through `playwright-cli` even in the desktop app.
- **Why the CLI and not the Playwright MCP.** Playwright recommends the CLI for coding agents: a command costs fewer tokens than the MCP's tool schemas and page snapshots, and the CLI is the one that records video with chapters and action callouts.
