# jake-mode

Every skill and global rule of my own, and how each one reaches the places Claude runs. Machine setup, including the Claude Code settings and Declared plugins, belongs to [dotfiles](https://github.com/bravely/dotfiles), which has its own `GLOSSARY.md`.

## Skills

**Promoted skill**:
A skill of my own that has proven itself. Like every skill of my own, it lives in this repo under `skills/`.
_Avoid_: Stable skill, global skill

**Experimental skill**:
A skill of my own that is still being tried out, which a metadata field on the skill says. It lives beside the Promoted skills and reaches the same places they do; it becomes a Promoted skill when that field comes off.
_Avoid_: Draft skill, local skill

**Reach**:
Where a skill of mine can be used. A skill with reach `all` is carried by the Account plugin, so it works in chat, on mobile, and in every kind of Claude Code session. A skill with reach `code` works only in Claude Code sessions, local or cloud. A skill is `code` unless its metadata field says otherwise.
_Avoid_: Scope, surface (a surface is one place Claude runs, not a setting of the skill)

**Account plugin**:
The plugin this repo serves to each of my Claude accounts, carrying every skill with reach `all`.
_Avoid_: Plugin skill (dotfiles' term for a skill someone else wrote that arrives through a Declared plugin)

**Wiring**:
Making a skill or rule visible to Claude Code by linking it from where it lives into the harness's own directories.
_Avoid_: Installing (that is what happens to a plugin)

## Accounts

**Solace account**:
My Google account at Solace, my employer.
_Avoid_: Work account, work email, Solace inbox

**Personal account**:
My own-domain Google account, the one I use day to day, kept apart from the Solace account.
_Avoid_: Home email, personal inbox

**Legacy account**:
My old consumer Gmail account, kept for what only a consumer Google account can have, such as Google's AI plans.
_Avoid_: Gmail account, consumer account

## Review panels

**Outside seat**:
A seat on a pstack review panel filled by a model from a vendor other than Anthropic, run through that vendor's own command-line agent and paid for by my subscription with that vendor.
_Avoid_: External model, non-Claude agent

**Eligible repo**:
A GitHub repo whose code may go to outside seats, because it is public, because it has an open source license, or because I've allowed its owner. Any other repo, including one with no GitHub origin, gets an all-Claude panel.
_Avoid_: Allowed repo, personal repo

## Inboxes

**Gmail inbox**:
The mail sitting in the `INBOX` label of one of my Gmail accounts, waiting for a decision. Email triage works through it.
_Avoid_: Inbox, on its own

**Todoist Inbox**:
The default Todoist project, where captured tasks wait to be processed.
_Avoid_: Inbox, on its own

**Stream**:
The unit email triage decides about: the mail one sender sends to one recipient (me directly, or a group I'm in), narrowed to one kind of mail when that sender sends several kinds. Each stream gets two decisions, one for its backlog and one for its future mail.
_Avoid_: Subtype

**Backlog**:
A stream's mail already sitting in the Gmail inbox. Its decision is to archive it, leave it, or mark it as spam, separately from what happens to the stream's future mail.

**Category**:
Related streams presented together so they can share one decision, such as every account-security notice. Each stream in it still gets its own filter.
_Avoid_: Bucket, type

**Section**:
A group of related streams that email triage works through before running the batch, such as receipts. Its streams can each get a different decision, unlike a category's.
_Avoid_: Group (a group is an address that mail is sent to)

## Demos

**Demo video**:
A recording of an app being driven by an agent, made to show a person how it behaves, such as a change working or a bug reproducing.
_Avoid_: Screencast, recording, on its own

## Pull requests

**Stack**:
Pull requests that each target the branch of the one below, with the bottom one targeting trunk.
_Avoid_: Chain

**GitHub native stack**:
A Stack that GitHub links as one. Merging a lower PR makes GitHub rebase and retarget the PRs above it.
_Avoid_: Native stack, on its own
