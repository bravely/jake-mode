---
name: process-todoist-inbox
description: "Process Jake's Todoist Inbox with him, one item at a time: trash it, file it, move it to someday, or refine it until he could start it. Changes wait on a running list for one yes. Use when Jake wants to process his Todoist Inbox or go through his tasks, and for the inbox step of a weekly review."
metadata:
  reach: all
---

# Process the Todoist Inbox

**Load `refine-task` now, before the first item.** It holds the questions to prod
Jake with and the checks that make a task **refined**. Only a refined task leaves
the Inbox for a context, unless Jake moves it unrefined the way that skill
describes.

Todoist stays read-only until the batch at the end. `todoist-access` says how
to reach it.

1. **Take the top item**, and say how many are left.
2. **Is he really going to do it?** If not, suggest one:
   - **Trash**: delete it.
   - **Reference**: ask Jake where it should go.
   - **Someday**: move it to Someday/Maybe as it is.
3. **Refine it** with `refine-task`, prodding until every check passes. If it
   takes under two minutes, he does it now, and completing it goes on the list.
4. **Add the decision to the running list** as old title → new title, with the AI
   call for each refined task and step, and go straight to the next item. If he
   changes his mind, rewrite that entry. An item he skips stays in the Inbox.
5. **Repeat until the Inbox is empty** or Jake says stop.
6. **Recheck the list.** Run every check on each task bound for a context, and go
   back to him on any that fails.
7. **Apply the batch.** Show the whole list, with deletions marked as permanent
   and unrefined tasks marked as unrefined, and ask for one yes. If he edits it,
   show it again and ask again. Then apply it all.

Finish with what was applied, anything that failed and its error, and each item
he skipped.
