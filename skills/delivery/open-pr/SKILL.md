---
name: open-pr
description: "The user's review gate and follow-through for a pull request of code you wrote: skepsis review, then open, then auto-fix and auto-merge. Use before opening any PR, including each PR of a Stack, and when starting a skepsis."
---

# Open a PR

## 1. Start the review gate

`skepsis` is the user's review gate before any PR of code you wrote. Start one
per PR in the background, on that PR's diff alone:

```bash
skepsis --no-open -f <base> -t <PR's top rev>
```

In a Stack, load the `rolling-review` skill for when to start each one.

When `$CLAUDE_CODE_MESSAGING_SOCKET` is set, add this option so the user's
comments reach the session:

```bash
--send 'jq -c "{type:\"user\",message:{role:\"user\",content:.prompt}}" | nc -U "$CLAUDE_CODE_MESSAGING_SOCKET"'
```

Give the background command the description `Skepsis: <what the PR changes>`, in
about five words, such as `Skepsis: open source license check`. The side panel
shows it, so the user can tell the reviews apart.

## 2. Hand over the link

Before any other work, send the full URL skepsis prints with a short summary, so
the user can pick up the context cold: what the work is for, what this PR
changes, and how it fits with any other PRs.

The user can miss text sent between tool calls. So every turn's final message
also lists the full skepsis URL of each PR still waiting for their review, one
line per PR. Open a PR only after they say its review is done.

With nobody there to review, go on, and say in the hand-off that the gate was
skipped.

## 3. Open it

Stop that PR's skepsis first, since a running one blocks archiving the session.
Then open the PR.

## 4. Turn on auto-fix, in a desktop-app session

In the same turn as opening the PR, turn on the CI monitor's auto-fix for it:
`mcp__ccd_pr__set_monitor` with `auto_fix: true`, `address_comments: true`, and
the PR URL. Don't ask; this is a standing default. If the auto-mode classifier
prompts for approval anyway, that's expected; if the user says the prompting is
annoying, stop doing this rather than negotiating.

When the session has more to do after that PR merges, such as restacking the
rest of a Stack, also pass `auto_archive_on_close: false` in that call.
Otherwise the app archives the session when the PR merges.

## 5. Turn on auto-merge, on the user's own repos

In the same turn, also turn on GitHub auto-merge (`mcp__ccd_pr__set_auto_merge`)
when all three hold:

- **The user reviewed it in skepsis** and said the review is done. When the gate
  was skipped, the merge is theirs.
- **The repo is theirs.** `gh repo view --json owner -q .owner.login` prints
  `bravely`, their personal account. An organization's repo leaves the merge to
  them, even one they can merge in.
- **Its base is trunk.** A stacked PR on its parent's branch leaves the merge to
  them.

If the tool reports that GitHub won't take auto-merge, say why in one line and
leave the merge to the user.
