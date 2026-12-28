---
name: rolling-review
description: Rolling reviews, where the user reviews each PR of a Stack while you build the next. Use only when the user asks for rolling reviews, alone or with another skill.
metadata:
  reach: code
---

# Rolling review

This skill sets the order of PRs and when each one reaches the user. The skill in use for the work, if any, runs once per PR, start to finish.

## 1. Show the order

List the PRs bottom up, one line each, and start on the first. Done when every part of the work belongs to one PR in the list.

## 2. Build the lowest unbuilt PR

A builder agent's brief covers this PR alone, so the PR comes back before the next one starts. Done when its checks pass and every finding from an agent review is fixed or answered.

## 3. Open its review

1. Put the PR's bookmark on its top rev.
2. Start a skepsis from the bookmark below it, or trunk, to its own bookmark, with the `--send` option and the `Skepsis:` description from the `cli-tools` rule.
3. Send the user the link and a sentence or two on what the PR does.

Done when the user has the link. Go back to step 2 while any PR is unbuilt.

## The user's side, at any point

- **A comment** comes before new building. At the next point where the checks pass, fix it in the PR it's about, then re-run the checks of the PRs above. Name any PR they've already reviewed that the fix changed.
- **A go** opens that PR once every PR below it is open. Until then, say which PR it's waiting on.

The Stack is finished when every PR in the list is open.
