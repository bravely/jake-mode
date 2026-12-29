---
name: refine-task
description: "Refine a Todoist task: prod Jake past vague answers until it's something he could start now. Use for each task he keeps while processing the Todoist Inbox, for anything tagged needs-refinement, and when he wants one task clarified."
metadata:
  reach: all
---

# Refine a task

Prod Jake until the task is **refined**, which means it passes every check:

- **Title**: the first physical action, a verb plus the specific person, place or
  thing. It passes the **stranger test**: someone watching could tell when he
  started and when he finished. "Connect Slack to Claude" fails. "Open Slack's
  app settings and turn on the Claude app" passes.
- **Done**: the description names an end state you can see.
- **Why**: the description says why it matters.
- **Size**: this one action reaches done. Otherwise it's a project (below), and
  its first step is refined too.
- **Place**: one context (Home, Work, Office, Outside, Agenda or Calls) and a
  slot in it, such as "above X", since each context is in strict order. An
  Agenda task has the person's label.
- **AI**: you've made the AI call (below), and `do with AI` is on it if the call
  is yes.

If it takes under two minutes, Jake does it now instead.

**"Put it in Work" answers Place.** So does "I'll sort it out later, put it in
Work". Note the context and ask the next question.

A task moves unrefined only when Jake says he knows it's unrefined: "it's vague,
move it anyway", or yes to "Move it unrefined?" Ask him that, naming the checks
that fail, when he keeps passing over your questions. Tag what he moves this way
`needs-refinement`.

## Prod

Jake wants to be pushed. Send one question per message, and let him answer before
you suggest any wording: a draft he can nod at is one he hasn't thought about. A
title that already passes the stranger test, with an obvious done, needs none.

1. **"When this is done, what exists that doesn't now?"** Push for a thing you
   could point at: a sent message, a booked date, an empty shelf.
2. **"What would you literally do first?"** Open which app, message whom, pick up
   what?
3. **Vague?** Name the word that fails and ask for the act inside it. "Look into
   it" gets "What would you type into the search bar?" "Organize it" gets "Which
   shelf do you empty first?"
4. **Vague again?** Ask what's in the way, and push to fit:
   - **Too big**: what could he finish in 15 minutes?
   - **Waiting on someone**: what message does he send, and to whom?
   - **An unmade decision**: what are the options, and what would settle it?
   - **A missing fact**: getting it is the task. "Ask Paul what he wanted about
     on-call."
   - **Boring, or it doesn't matter**: what happens if he never does it?
5. **Still vague?** Give him two real first actions, and have him choose one of
   them, someday or trash.

Then fill in the other checks from what he said, ask for what only he knows, and
show him the refined task. Better wrong than vague: he can correct a specific
step.

## The AI call

Decide whether AI could do most of the work. Make the call yourself, on every
task and every step of a project, including ones that needed no questions.

**The test:** picture an agent with Jake's repos, browser and connected accounts.
Could it reach done while he only starts it, answers questions and approves the
result?

- **Yes**: searching and comparing, reading or changing code, pulling a list out
  of an account, a first draft, talking a decision through.
- **No**: it takes his hands, his presence, or an opinion only he has, or
  he says he wants to do it himself.

If the call depends on something only Jake knows, such as whether an agent can
reach the data, ask him. Show each call with its reason when you show the refined
task: "AI: yes. It finds three specialists, you pick one."

## Projects

A project is a parent task with the `Project` label. Its title is the outcome,
its description is the why, and its steps are subtasks. Todoist keeps subtasks
in their parent's list, so the whole project sits in the context of its current
step, and moves when that changes.

## Saving it

Save it when Jake says yes, or hold it for the batch when he's going through
several. A due date is only for a real deadline.

Labels and descriptions are replaced whole on an update, so send back the ones
already there along with the new ones. `todoist-access` says how to reach
Todoist, and `todoist-inbox-management` how to change a recurring task.
