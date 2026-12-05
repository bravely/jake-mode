# PR auto-fix

After opening a pull request from a desktop-app session, immediately turn on the CI monitor's auto-fix for it (`mcp__ccd_pr__set_monitor` with `auto_fix: true`, `address_comments: true`, and the PR URL) in the same turn as `gh pr create`. Don't ask — this is a standing default. If the auto-mode classifier prompts for approval anyway, that's expected; if I say the prompting is annoying, stop doing this rather than negotiating.

When the session has more to do after that PR merges, such as restacking the rest of a stack, also pass `auto_archive_on_close: false` in that call. Otherwise the app archives the session when the PR merges.

## Auto-merge on my own repos

In the same turn, also turn on GitHub auto-merge (`mcp__ccd_pr__set_auto_merge`) when all three hold:

- **I reviewed it in skepsis.** I said the review is done, per the `skepsis` bullet in `cli-tools`. When the gate was skipped, the merge is mine.
- **The repo is mine.** `gh repo view --json owner -q .owner.login` prints `bravely`, my personal account. An organization's repo leaves the merge to me, even one I can merge in.
- **Its base is trunk.** A stacked PR on its parent's branch leaves the merge to me.

If the tool reports that GitHub won't take auto-merge, tell me why in one line and leave the merge to me.
