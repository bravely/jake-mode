---
name: add-todoist-task
description: "Add a task to Jake's Todoist from any machine, and word it so he can act on it. Finds the way in: the Todoist connector, then the `td` command-line tool, then a running list in the chat. Use whenever Jake asks to add, capture or save a task, to-do or reminder, when wording or rewording any Todoist task, and before saying Todoist isn't available."
metadata:
  reach: all
---

# Add a Todoist task

Use the first route below that works, and keep using it for the rest of the
session unless it fails.

## Wording

These apply to any task, whether it's new or already in Todoist.

- **The title is the next physical action**, the first thing Jake would
  actually do: "Read the Avidia letter to find the balance", not "Deal with
  HSA". If what to do is still unknown, make it the step that finds out:
  "Review [X] to decide [Y]".
- **Ask one question** when the conversation doesn't settle what that action
  is.
- **The description holds the context** Jake will need days later: what
  prompted it, the goal, what's unresolved, and any links. Keep it short.
- **Dates, priorities, labels and projects** go on only when Jake gives them.
  He sorts out the rest when he processes his inbox.

## 1. The connector

Look for Todoist tools in this session, including ones listed by name but not
loaded yet: where there is a tool search, search it for `todoist`. If there is
a tool that adds tasks, use it.

## 2. The `td` command, in Claude Code

`td` is Todoist's command-line tool, and nothing in the session announces it,
so check:

```bash
command -v td || "$SHELL" -lic 'command -v td && echo "login shell only"'
```

If it prints only a path, add the task:

```bash
td task add 'Title' --json --stdin <<'NOTE'
Context for the description
NOTE
```

If it also prints `login shell only`, only Jake's own shell setup puts `td` on
the path. Run it through that shell, since `td` called by its full path may not
find Node:

```bash
"$SHELL" -lic 'td task add "$1" --json --stdin' _ 'Title' <<'NOTE'
Context for the description
NOTE
```

Leave out `--project` so the task goes to the Inbox, unless Jake names a
project. Use `td task add`, because `td add` reads dates, priorities and
projects out of the title's words.

If `td` says it isn't signed in, signing in is Jake's job: tell him to run
`td auth login`, and use the running list meanwhile.

## 3. The running list

Keep the tasks in a numbered list in the chat:

```
1. **[Title]** — [Context]
```

When you start the list, tell Jake that you're keeping a running list because
neither the connector nor the `td` command is available here, with any error
you hit. Say it once, then show the updated list each time a task joins it.

## Done

The task is added when the tool returns it: tell Jake its title and where it
went. A task on the running list is not in Todoist yet, so say that instead.
