---
name: process-todoist-inbox
description: "Empty Jake's Todoist Inbox with him, one item at a time: trash it, file it, move it to someday, do it now, or refine it. Changes wait on a running list for one yes. Use when Jake wants to process, clear or triage his Todoist Inbox, and for the inbox step of a weekly review."
metadata:
  reach: all
---

# Process the Todoist Inbox

Todoist stays read-only until the batch at the end. `add-todoist-task` says how
to reach it.

1. **Take the top item**, and say how many are left.
2. **Can Jake act on it?** If not, suggest one:
   - **Trash**: delete it.
   - **Reference**: ask Jake where it should go.
   - **Someday**: move it to Someday/Maybe. This is also the place for anything
     he isn't committed to yet, and it needs no refining.
3. **Under two minutes?** He does it now. When he says it's done, put
   completing it on the list.
4. **Otherwise, run `refine-task`** on it.
5. **Add the decision to the running list**, one entry per item, and go straight
   to the next. If he changes his mind, rewrite that entry.
6. **Repeat until the Inbox is empty** or Jake says stop.
7. **Apply the batch.** Show the whole list, with deletions marked as
   permanent, and ask for one yes. If he edits it, show it again and ask again.
   Then apply it all.

If Jake can't answer what an item needs, it stays in the Inbox as it is.

Finish with what was applied, anything that failed and its error, and each item
still in the Inbox with what it's missing.
