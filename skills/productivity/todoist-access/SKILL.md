---
name: todoist-access
description: "How to reach Jake's Todoist from any machine: the Todoist connector, then the `td` command-line tool, then a running list in the chat. Use before the first Todoist step in a session, whether looking up, adding, completing or changing tasks, and before saying Todoist isn't available."
metadata:
  reach: all
---

# Reach Todoist

Use the first route below that works, and keep using it for the rest of the
session unless it fails. The route changes the tool, not the rules:
`add-todoist-task` decides how a task is worded, and `todoist-inbox-management`
decides what gets captured and how a task is completed or moved.

## 1. The connector

Look for Todoist tools in this session, including ones listed by name but not
loaded yet: where there is a tool search, search it for `todoist`. If there are
any, use them.

## 2. The `td` command, in Claude Code

`td` is Todoist's command-line tool, and nothing in the session announces it,
so check:

```bash
command -v td || "$SHELL" -lic 'command -v td && echo "login shell only"'
```

If it prints only a path, run `td` directly. If it also prints
`login shell only`, only Jake's own shell setup puts `td` on the path. Run it
through that shell, since `td` called by its full path may not find Node:

```bash
"$SHELL" -lic 'td task list --filter "$1" --json' _ 'today'
```

The `todoist-cli` skill has the commands. On a machine without that skill, use
`td <command> --help`.

If `td` says it isn't signed in, signing in is Jake's job: tell him to run
`td auth login`, and use the running list meanwhile.

## 3. The running list

Keep the tasks to add, and any changes to existing ones, in a numbered list in
the chat:

```
1. **[Title]** — [Context]
```

When you start the list, tell Jake that you're keeping a running list because
neither the connector nor the `td` command is available here, with any error
you hit. Say it once, then show the updated list each time something joins it.
A lookup can't wait on a list, so tell him you can't see his tasks from here.
