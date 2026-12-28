---
name: add-todoist-task
description: "Add a task to Jake's Todoist, and word it so he can act on it. Use whenever Jake asks to add, capture or save a task, to-do or reminder, and when wording or rewording any Todoist task."
metadata:
  reach: all
---

# Add a Todoist task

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

## Adding it

Reach Todoist as `todoist-access` says. Leave out the project so the task goes
to the Inbox, unless Jake names one.

With the connector, use its tool that adds tasks. With neither the connector nor
`td`, add it to the running list that `todoist-access` describes.

With `td`, use `td task add`, because `td add` reads dates, priorities and
projects out of the title's words:

```bash
td task add 'Title' --json --stdin <<'NOTE'
Context for the description
NOTE
```

Where only the login shell has `td`:

```bash
"$SHELL" -lic 'td task add "$1" --json --stdin' _ 'Title' <<'NOTE'
Context for the description
NOTE
```

## Done

The task is added when the tool returns it: tell Jake its title and where it
went. A task on the running list is not in Todoist yet, so say that instead.
