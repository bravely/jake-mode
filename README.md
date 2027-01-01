# jake-mode

A portable library of agent skills, kept in its own repository and wired into
whatever coding agent is in front of me.

Most skills here are ported from [`cursor/plugins`](https://github.com/cursor/plugins),
which is MIT licensed. They were the valuable part of a week-long Cursor trial.
The editor was not. The point of this repository is to keep the former without
depending on the latter. The rest are my own, kept here so they travel with
the ported ones.

## How it works

Skills live under `skills/`, grouped into categories. A harness scans only the
top level of its own skills directory, so the library reaches a harness by
symlink, one link per skill. Global rules, the always-on instructions Claude
Code loads from `~/.claude/rules/`, live in `rules/` and reach it the same
way, one link per file. One command makes both sets of links:

```bash
bin/link
```

That flattens `skills/<category>/<skill-name>/` into `~/.claude/skills/<skill-name>`,
links `rules/<name>.md` into `~/.claude/rules/<name>.md`, and links
`claude-code/CLAUDE.md` to `~/.claude/CLAUDE.md`. The repository organizes its
entries however it likes, and the links flatten them at the boundary.

## Standing instructions: Claude Code and Claude.ai

Each surface gets its own file, written for what I use it for.

- **`claude-code/CLAUDE.md`** is the user-level CLAUDE.md for Claude Code, where
  most of my coding happens. Claude Code loads it into every session along with
  the rules, so it holds the coding background that isn't a rule of its own.
  `bin/link` wires it.
- **`claude-ai/instructions.md`** is for chat on claude.ai and mobile, and for
  Cowork, which are mostly not code. It carries short chat versions of a few
  rules, since none of those places load `rules/`. claude.ai has no API for an
  account's Instructions, so the file reaches each account, personal and work,
  only by a paste into Settings > Your Claude. Keep it under 3,000 characters.
  When a merge to main changes it, the `claude-ai-reminder` workflow puts one
  Todoist Inbox task per account asking for that paste. The workflow needs the
  repository secret `TODOIST_API_TOKEN`.

Run it with `--help` for the other options, or read
[`skills/meta/wire-skills/SKILL.md`](skills/meta/wire-skills/SKILL.md) for the
reasoning and the troubleshooting order. Run it from the main checkout, not a
worktree; it refuses otherwise, since links into a worktree die with it.

## Reach: where a skill can be used

Every skill says where it can be used through `metadata.reach` in its front
matter:

```yaml
---
name: some-skill
description: ...
metadata:
  reach: all          # or code, the default when absent
  experimental: true  # optional: still being tried out
---
```

- **`code`** skills are for Claude Code only. `bin/link` wires them on a Mac,
  and `bin/cloud-setup` wires them in cloud sessions.
- **`all`** skills are carried by the **Account plugin**, which each of my
  Claude accounts installs, and which delivers them to chat, mobile and
  every Claude Code session, local or cloud. `bin/link` deliberately does
  **not** link them, because the account sync already puts them in every
  session and a link would list them twice. `bin/link --include-all` links
  them anyway, so an edit can be tried locally before it is merged.

Custom fields go under `metadata` because claude.ai rejects a skill whose
front matter has any other key it does not know. The only top-level keys an
`all` skill may use are `name`, `description`, `license`, `compatibility`,
`metadata` and `allowed-tools`.

Every skill's front matter must also parse as YAML. A plain value
containing `: `, such as `description: Works for any call: work meetings`,
is not valid YAML, so quote it. claude.ai accepts the unquoted form and
stores it quoted, which leaves the account copy different from the file.

### The Account plugin

This repository is a plugin marketplace. `.claude-plugin/marketplace.json`
offers one plugin, `jake-mode`, which lives in `plugins/jake-mode/`. Its
`skills/` folder holds one symlink per `all` skill, pointing at the skill
where it lives under `skills/`; claude.ai follows the links and stores real
copies. The plugin cannot be the repository root, for two reasons: claude.ai
refuses a plugin with a top-level `bin/`, and it reads every `SKILL.md`
anywhere in a plugin's folder, so the root would carry the `code` skills to
chat as well. The plugin has no `version`, so every commit on `main` is a release. Chat lists the
skills under their plain names (`/availability`); Claude Code lists them as
`jake-mode:<name>`.

To set up an account, on the Chat side of claude.ai or the desktop app
(not the Code tab, whose plugin screen installs into one machine's Claude
Code only):

1. Customize > Plugins > Add > **Add marketplace**, and enter
   `bravely/jake-mode`.
2. Search the marketplace for `jake-mode` and install it. Adding the
   marketplace alone installs nothing.
3. In a new chat, run one of the skills.
4. At Customize > Skills, delete any skill of the same name that was
   uploaded by hand before the plugin existed. Otherwise each one is listed
   twice: once from the upload, and once from the plugin.

claude.ai does not pull the marketplace on its own, even with **Sync
automatically** switched on. After a merge that changes an `all` skill,
or that changes the plugin's manifest or the marketplace, open the
marketplace in each account and click **Check for updates**.
Claude Code picks the new version up from the account at its next start.

The `account-plugin` check runs `bin/account-plugin` on every pull request,
as the pull request would merge, and on every push to `main`. It checks
what claude.ai would publish: the plugin folder, plus every skill folder
its links lead to, counting only files git would publish. It fails when:

- an `all` skill's front matter would break claude.ai, read with a real
  YAML parser: a key claude.ai rejects, a bad name, or a description that
  is missing, longer than 1024 characters, or contains `<` or `>`
- the links in `plugins/jake-mode/skills/` disagree with the skills' reach,
  or two `all` skills share a name
- `plugins/jake-mode/` holds anything besides its manifest and those links
- a linked skill folder holds a symlink, or a `SKILL.md` or `.claude-plugin`
  below its own, since claude.ai would publish whatever they lead to
- `plugin.json` or `marketplace.json` does not parse, sets a `version`, or
  does not name and point at `plugins/jake-mode`
- a second plugin manifest appears anywhere in the repository

Its run summary says whether the accounts need a Check for updates after
merging. After adding a skill or changing a reach, run
`bin/account-plugin --write` to rebuild the links. It refuses to replace
anything in `plugins/jake-mode/skills/` that is not a symlink.

## Cloud sessions

A Claude Code cloud session (claude.ai/code) runs in a fresh VM that never
sees this machine's `~/.claude`. `all` skills reach it through the account,
which syncs the Account plugin into cloud sessions too.
`code` skills and the rules reach it through each cloud environment's
**setup script**, which clones this repository and runs `bin/cloud-setup`.
That script wires everything into the VM's `~/.claude` the way `bin/link`
does here. It also installs a SessionStart hook that pulls and wires again
at the start of every session, because the setup script's result is cached
for up to about a week.

Declared plugins (the plugins my
[dotfiles](https://github.com/bravely/dotfiles) settings enable) miss cloud
sessions too: a cloud session ignores plugins that a repo's settings
declare, and never sees my user settings. So `bin/cloud-setup` also fetches
those settings from dotfiles' `main`, adds each marketplace they need, and
installs each enabled plugin. It does this on every refresh as well, so a
plugin newly declared in dotfiles shows up from the session after next.

Every environment needs this as its setup script (the environment's
settings in claude.ai/code):

```bash
[ -d ~/dev/jake-mode ] || git clone --depth 1 https://github.com/bravely/jake-mode.git ~/dev/jake-mode
~/dev/jake-mode/bin/cloud-setup
```

To check an environment, start a session in it, then:

1. `/skills` lists the `code` skills, such as `wire-skills`.
2. `/context` lists the rules under Memory files, as `/root/.claude/rules/...`.
3. `cat ~/.claude/settings.json` shows the SessionStart hook running
   `bin/cloud-setup --refresh`.
4. `claude plugin list` lists each Declared plugin, such as
   `mattpocock-skills@claude-plugins-official`.

An environment without the setup script still gets the `all` skills and any
plugins synced from the Claude account, but no rules, no `code` skills and no
Declared plugins.

## Why not just live in `~/.claude/skills`

Two reasons.

That directory belongs to one harness. Putting the library there couples it to
Claude Code, which defeats the purpose.

It is also shared territory, holding skills installed by other tools and
authored by other people. Versioning it wholesale means committing files I do
not own.

## Layout

| Path | Holds |
|:-----|:------|
| `skills/principles/` | The shared vocabulary of reasoning that other skills cite |
| `skills/planning/` | The `/jake-mode` router, its playbooks, and the design reference they read |
| `skills/engineering/` | Engineering skills vendored from `mattpocock/skills`: grilling, domain modeling, codebase design, TDD |
| `skills/verification/` | Proving a claim, driving a real app, generating per-project verify skills |
| `skills/delivery/` | Stacked execution, and the pull-request lifecycle (review guides, addressing review) |
| `skills/coding/` | Coding conventions that apply to one library or kind of code |
| `skills/hygiene/` | Cleanup passes |
| `skills/meta/` | Skills about this library itself |
| `skills/productivity/` | Personal productivity: task capture in Todoist, the GTD weekly review and retro, call notes, scheduling availability |
| `skills/machine/` | Per-machine services a session sets up on request, such as a repo's Remote Control server |
| `rules/` | Global rules, one concern per file |
| `claude-code/` | The user-level CLAUDE.md for Claude Code |
| `claude-ai/` | The Instructions pasted into each claude.ai account |
| `.claude-plugin/` | The marketplace, which offers the Account plugin |
| `plugins/jake-mode/` | The Account plugin: its manifest, and one symlink per `all` skill |
| `bin/` | Wiring (`link`, `cloud-setup`), the Account plugin check (`account-plugin`), and the Claude.ai paste reminder (`claude-ai-reminder`) |
| `.github/workflows/` | The `account-plugin` check, the tests, and the Claude.ai paste reminder |
| `test/` | bats tests for the scripts in `bin/` |
| `licenses/` | Upstream license texts |
| `GLOSSARY.md` | The terms this library uses for its own skills: Promoted, Experimental, Reach, Account plugin, Wiring |
| `docs/adr/` | Decisions about how skills and rules reach each place Claude runs |

Categories are for humans reading the repository. They disappear at the symlink
boundary, so skill names must be unique across the whole library.

The port lands one category at a time; see the tracking issue for what is in
flight. Directories appear as their phases complete.

## Tests

Tests for the scripts in `bin/` live under `test/` and run with
[bats](https://github.com/bats-core/bats-core). So far they cover
`bin/lib/skill-meta.sh` and `bin/account-plugin`.
bats is expected to be installed already: my dotfiles'
Brewfile installs it on every Mac, or run `brew install bats-core`. Then,
from the repository root:

```bash
bats test/
```

The `test` workflow runs the same thing on every pull request, on Ubuntu,
whose awk differs from macOS's.

## Conventions

**Generated verification skills are not library content.** The verification
skill generator writes a project-local verify skill and feature map describing
one specific codebase. Those get committed in that project's repository,
because the maintenance loop's job is keeping them synchronized with code that
changes. The library ships the generator. The project owns the output.

**Cross-skill references go by name, not path.** A skill names which principle
governs and lets the harness resolve it.

## Credits

Some rules adapt guidance from [David Crespo's CLAUDE.md](https://github.com/david-crespo/dotfiles/blob/main/claude/CLAUDE.md):

- `rules/agent-speed-estimates.md`, from his line on estimating at agent speed.
- `rules/jj.md`, from his jj section.

## License and attribution

Original content is MIT licensed; see [`LICENSE`](LICENSE). Ported skills keep
their upstream terms, recorded in [`NOTICE.md`](NOTICE.md) with the license
texts in [`licenses/`](licenses/).
