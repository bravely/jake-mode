---
name: refine-task
description: "Turn one vague Todoist task into one Jake can start: a why, a visible done, a physical title, and a place in one context. Use when Jake wants to refine, clarify or fix a task, for anything tagged needs-refinement, and for each actionable item while processing the Todoist Inbox."
metadata:
  reach: all
---

# Refine one task

Work through every step from what the task and the conversation already say.
Show Jake only the result: title, why, done, context, slot and labels. Then ask,
one question at a time, for what only he knows: why it matters, whether he's
really going to do it, a person's name, a date. Offer a likely answer with each
question, and leave the gap open until he answers.

1. **Why.** Write why it matters.
2. **Done.** Write what done looks like: an end state you can see.
3. **Two minutes.** If it takes less than that, like a text, Jake does it now.
   Stop here.
4. **Title.** Write the first physical action. Start with a verb and name the
   specific person, place or thing.
5. **Stranger test.** Could someone watching tell when Jake started and when he
   finished? "Think about", "look into", "figure out", "plan" and "work on"
   always fail. Ask and rewrite until it passes.
6. **One action or a project?** If this one action doesn't reach done, it's a
   project: break it out now, or tag it `needs-refinement`.
7. **Context.** Put it in exactly one context project: Home, Work, Office,
   Outside, Agenda or Calls. An Agenda task also gets the person's label.
8. **Order.** Each context is in strict order, top task first. Look at what's
   there and suggest a slot: "above X".
9. **AI.** If AI could do most of the work, add the `do with AI` label.

The why and the done go in the description. A due date is only for a real
deadline.

## Projects

A project is a parent task with the `Project` label. Its title is the outcome,
its description is the why, and its steps are subtasks. Todoist keeps subtasks
in their parent's list, so the whole project sits in the context of its current
step, and moves when that changes.

## Saving it

Show the finished task, and save it when Jake says yes. If he's going through
several, hold it for the batch instead.

Labels and descriptions are replaced whole on an update, so send back the ones
already there along with the new ones. `add-todoist-task` says how to reach
Todoist, and `todoist-inbox-management` how to change a recurring task.
