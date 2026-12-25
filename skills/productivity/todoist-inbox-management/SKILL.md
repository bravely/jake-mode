---
name: "todoist-inbox-management"
description: "Governs how Claude handles all Todoist task creation and changes for Jake. Use this skill any time Jake asks to add something to his to-do list or Todoist inbox, mentions a task in passing that might belong in his inbox, or when wrapping up a conversation where tasks have been collected on a running list. Also use any time Jake asks to complete, reschedule, or otherwise update an existing Todoist task, especially a recurring one, and any time Jake processes his inbox. This skill should always be active in the background — treat it as the standing protocol for all task-capture and task-change behavior.\n"
metadata:
  reach: all
---

# Todoist Inbox Management

This skill covers when to offer to capture a task, how to complete and
reschedule existing tasks without breaking recurrence (see Step 4), and how to
batch changes during inbox processing (see Step 5).

---

## Step 1: Add and Word Tasks with `add-todoist-task`

`add-todoist-task` says how to reach Todoist, when to keep a running list
instead, and how to word a task. Follow it for every task you add or reword.

---

## Step 2: When to Offer Capture (Unprompted)

This section covers tasks Jake has **not** asked you to add. Silence is the
default. Offering is the exception, and the bar is high.

### The gate

Only offer when all three are true:

1. **Jake has landed on a direction.** He said he'll do it, chose between
   options, or agreed with something you proposed. Interest, curiosity,
   venting, and thinking out loud do not count.
2. **The exchange has moved past the question.** If Jake asked a question,
   answer it and stop. No offer in that turn, and none in a turn that answers a
   follow-up. Wait for him to respond in a way that shows he's decided.
3. **The next physical action is already obvious** from what's been said. If
   you'd need to interview him to write the title, you're too early.

### Never offer

- In any turn that answers a question Jake asked.
- While he's still comparing options or exploring an idea.
- For something he mentioned as background, context, or an aside.
- More than once per topic. Declined or ignored means dropped.
- For anything that takes under two minutes and needs no computer. Say "that's
  a two-minute thing, do it now" instead.

When it's a close call, stay quiet. Jake asks when he wants something captured,
and a missed offer costs him nothing.

### How to offer

Show the proposed title and description, then wait for approval before writing
anything to Todoist:

> "Want this in your inbox?
> **[Title]** — [Description]"

---

## Step 3: End-of-Conversation Reminder

When the conversation is winding down — look for signals like "thanks", "that's
all", "I think we're done", or a natural stopping point — and a running list has
been built up, remind Jake:

> "We've got [N] items on the running list. Want me to add them to your Todoist
> inbox?"

If Jake confirms, look for a route again as in Step 1 and add them all, applying
the task titles and descriptions from the running list. Do not re-ask about
metadata.

---

## Step 4: Changing Existing Tasks (Protect Recurrence)

This applies everywhere Claude touches an existing task: weekly reviews, ad hoc
requests, scheduled tasks.

Before changing any task's date, check whether it recurs. The task's `recurring`
field holds the repeat pattern, or `false`.

- **To move a date**: use `reschedule-tasks`. Never use `update-tasks` with a
  `dueString` on a recurring task. That call replaces the whole due value and
  sets `recurring` to `false` (tested 2026-10-05).
- **To complete**: use `complete-tasks`. On a recurring task it rolls the due
  date to the next occurrence and keeps the repeat.
- **After either**: re-fetch the task and confirm `recurring` still holds the
  same pattern. If it doesn't, tell Jake immediately and offer to restore it.
- **To change the repeat pattern itself**: only when Jake asks. Then
  `update-tasks` with the new recurring `dueString` is correct.

Those are the connector's tool names. Through the `td` CLI the same rules hold:
`td task reschedule` moves a date and keeps the repeat, and `td task complete`
completes. `td task update --due` sends a due string just as `update-tasks`
does, so never use it on a recurring task, and never pass `--forever` to
`td task complete` unless Jake asks to stop the repeat.

---

## Step 5: Processing the Inbox (Batch the Changes)

Whenever Jake works through his inbox, including inside another skill such as
the weekly review, his decisions build a **changeset** that is applied once, at
the end. Until then, Todoist is read-only: fetch tasks, projects, and labels
freely, and hold every complete, move, reschedule, relabel, and edit in the
changeset.

1. **Record.** As Jake decides on an item, add one changeset entry naming the
   task and the change (`Call dentist: reschedule to Friday`), then present the
   next item. Each task has exactly one entry: when Jake revises an earlier
   decision, rewrite that entry in place.
2. **Summarise.** When the inbox runs out or Jake says he's done, show the whole
   changeset in one summary and ask him to confirm. If he edits it, show the
   revised changeset and ask again.
3. **Apply.** On confirmation, apply the changeset in one batch, grouping tasks
   into a single call wherever the tool accepts several, and following Step 4
   for every date change and completion. Done when every entry is either
   applied or reported to Jake as failed, with the error; failed entries wait
   for his call.

---

## Quick Reference

| Situation | Action |
|---|---|
| Asked to add or reword a task | Follow `add-todoist-task` |
| Jake asked a question | Answer it. No capture offer this turn. |
| Jake is still exploring or comparing options | Stay quiet |
| Jake landed on a direction + next action is obvious | Offer once, show title and description, wait for approval |
| Under 2 min, no computer needed | Tell him to just do it now |
| Close call | Stay quiet |
| Conversation winding down + running list exists | Remind Jake and offer to add items to Todoist |
| Move a task's date | `reschedule-tasks` (CLI: `td task reschedule`), never `update-tasks` + `dueString` (CLI: `td task update --due`) on a recurring task |
| Complete a task | `complete-tasks` (CLI: `td task complete`) |
| After moving or completing a recurring task | Re-fetch, confirm it still recurs, flag it if not |
| Processing the inbox | Record each decision in the changeset; Todoist stays read-only |
| End of inbox, or Jake says done | Show the whole changeset, apply it in one batch once he confirms |
