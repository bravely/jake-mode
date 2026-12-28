---
name: pstack-outside-seats
description: "How to run an outside seat, a pstack panel seat filled by GPT or Gemini, through pstack-seat. Use before starting an arena, interrogate or cross-judge panel whose line in pstack-models.md has a gpt-* or gemini-* entry, and after /setup-pstack rewrites that file."
---

# Outside seats on pstack panels

An outside seat is a pstack panel seat filled by a model from a vendor other
than Anthropic: GPT through `codex`, Gemini through `agy`. In
`~/.claude/rules/pstack-models.md`, a `gpt-*` or `gemini-*` entry in
`arena runners`, `arena cross-judge pool` or `interrogate reviewers` is an
outside seat. pstack's Claude Code adapter says to run such a slug on the
session model. This skill replaces that row.

- **Run it through `pstack-seat`**, not the `Agent` tool:
  `pstack-seat <model> <worktree> <brief-file> <report-file>`, with
  `--read-only` for the cross-judge. Start it with Bash in the background, write
  the seat's brief to the brief file first, and read the report file as that
  seat's result.
- **Give it a worktree outside `/tmp`**, under `~/jj-workspaces/`, made the way
  the calling skill makes its others. `pstack-seat` refuses a worktree under
  `/tmp`, because a Gemini seat's sandbox can write anywhere there.
- **Say in the brief what its sandbox can't do.** It has no network. It can read
  its worktree and the installed tools, not the rest of the user's home folder,
  so put anything else it needs in the brief. In a jj workspace it reads history
  and diffs with git, such as `git diff origin/main`, because jj needs its repo
  store in the main checkout, outside the sandbox. A test suite that starts its
  own `sandbox-exec`, such as the dotfiles one, can't run there, so the seat
  reports the command and you run it.
- **Act on its exit code:**
  - `0`: the report is the seat's result.
  - `3`: the repo isn't eligible. Run that seat on Claude and say so. Use a
    Claude entry from the role's line that has no seat yet. When there is none,
    a GPT seat runs on `sonnet xhigh` and a Gemini seat on the session model.
  - `4`: the vendor's quota ran out. Drop the seat, keep at least two, and say
    which vendor hit its limit.
  - `5`: the CLI isn't signed in. Drop the seat and tell the user the command
    its message names.
  - `2`: the call was wrong. Fix the arguments its message names and run it
    again.
  - Anything else: the seat failed, like a subagent that crashed.
- **Check its findings like any seat's.** An outside seat's report is evidence
  to verify, not a verdict.
- **`pstack-models.md` lives in dotfiles**
  (`private_dot_claude/rules/pstack-models.md`). After `/setup-pstack` rewrites
  it, copy the role lines back there and keep its comment lines, one of which
  points here. Otherwise the next `chezmoi apply` undoes the change.
