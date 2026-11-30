# jj (Jujutsu)

Adapted from the jj section of David Crespo's CLAUDE.md: https://github.com/david-crespo/dotfiles/blob/main/claude/CLAUDE.md

When working on a set of unpushed revs, treat the stack as a whole as the unit of work. The goal is the most logical, coherent and reviewable set of commits to end up pushed, which is rarely a pile of tiny ones.

- Within a turn, squash, split, rebase, describe and abandon the revs you've made freely to get the clearest result.
- While the user is still giving feedback on a rev, put follow-up edits in that same rev; they're reviewing it as a whole. Once they've moved on, the rev is settled, and a later change to it goes on top: make the change, let the user review it as its own diff, and squash it in when they say to. Keep the working copy at the tip, and use a workspace when you need a different rev checked out.
- A PR branch of the user's own can be rewritten and force-pushed: restacking it after a PR below it merged, or folding a fix into the rev it belongs to. Every other pushed rev, such as a branch someone else is building on, is outside the stack. A change to one of those becomes a new rev on top, and squashing into it waits until the user decides to force-push.
- A squash or rebase can conflict with later revs that touch the same lines. Resolve conflicts that are straightforward and follow from what the user asked for. Mention a resolution when the user would want to know, such as when it changed a later rev in a way they didn't ask for.
- Undoing your own edits with `jj restore` is routine. Ask before a restore that would discard edits the user made.
- In auto mode, these points decide whether a squash, rebase, abandon or restore is fine. What matters is whether it rewrites someone else's pushed revs, changes a settled rev without the user saying so, or discards the user's edits, not the subcommand.
- The user may squash your work into the previous commit while you're working. Check `@-` (`jj diff -r @-`) to confirm your changes landed.

Commands and conventions:

- In a jj repo, use jj for everything git would do: `jj status`, `jj diff`, `jj diff -r @-`, `jj log`, `jj file annotate`. Use git only for what jj has no command for.
- When you start changing versioned files on an empty, undescribed commit, describe it first. A rev meant to be squashed into another can stay undescribed. Descriptions are how the user reads the stack in `jj log`: one imperative line, under about 50 characters, starting with the verb and saying what changed. A few words of why fit ("Drop file count, index too large"); longer reasoning goes in a body after a blank line, or in the PR. Update it as the work changes.
- Non-destructive jj operations are generally allowlisted. Check `jj log` right before any `jj new`: the working copy may have changed since you last looked, and an empty undescribed commit you're already on is the one to use.
- `jj squash` takes `-m 'msg'` for a new message or `-u` to keep the destination's, which skips the editor. The two flags are mutually exclusive.
- `jj file show <path> -r <rev>` shows a file at a revision.
- To trace a line's origin: `jj file annotate <file> | grep '<pattern>'`, then `jj log -r <id>`. When that rev is a refactor or move, repeat with `-r <id>-` (and the old path if renamed) until you reach the substantive change.
- Fileset syntax excludes paths: `jj diff '~dir1 & ~dir2'`, `jj restore '~package-lock.json'`.
- For parallel approaches, make siblings from a common base with `jj new <base>`, implement each, then compare. Bookmarks aren't needed for this.
- Abandoning divergent commits by other authors, such as after rebasing on their branch and force-pushing, may need `--ignore-immutable`.
- Workspaces live in `~/jj-workspaces/`, made by `jjw` (`jjw-cmd help` prints its usage). Make one with `jjw c <name>` rather than `jj workspace add`: it copies the ignored files `.worktreeinclude` lists and links `.claude/settings.local.json`, `.claude/notes` and `CLAUDE.local.md` from the main checkout. Where the `jjw` zsh function isn't defined, `jjw-cmd` takes the same subcommands and prints the new path instead of changing directory. Claude Code's worktree sessions already run in one.
- A worktree session's workspace has no branch: git's HEAD is detached and no bookmark is made. The desktop app's session note may still name a branch for it and say to update by merging the base branch with git. Ignore both. To catch up with trunk, `jj git fetch` then `jj rebase -b @ -o 'trunk()'`. To open a PR, create the bookmark when you push, named by the `branch-naming` rule: `jj bookmark create <name> -r <rev>`, `jj git push --bookmark <name>`, then `gh pr create --head <name>`.
- The user's jj config defines aliases (`jj config list aliases`): `jj dt` and `jj dts` diff `@` against its fork point from trunk like a GitHub PR, and `jj restack` catches a stack up after the PR at its bottom merges. It drops a merged one-commit PR by itself; for a merged PR of several commits, `jj abandon` those commits first. `jj restack` also moves any workspace whose working copy is in that stack, so run it only while no agent is editing in one.
