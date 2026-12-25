---
name: gtd-weekly-review
description: "Run Jake's GTD weekly review as one focused sitting: Claude does the looking up, Jake does the judging. Use when Jake asks for his weekly review, a GTD review, or a review of his projects or task system. The weekly retro is a separate skill."
metadata:
  reach: all
---

# Weekly review

A review is Jake being critical of how he's spending his time. It takes his full
attention, so spend that only on judgement:

- **Claude looks up and counts.** Bring Jake only what needs him, and one line
  for what's healthy: "All 9 projects have a next step."
- **Jake judges.** Ask, then wait for his answer before giving a view. When a
  reason is thin, say so.
- **One question at a time**, with how many are left in the step. Go straight on
  to the next step when one is finished.
- **Changes wait on a running list.** At the end of each step, read it back, get
  one yes, and apply it. New tasks go into the Inbox as they come up.

`add-todoist-task` says how to reach Todoist, and `refine-task` how contexts and
projects are set up there.

## 1. Open

The recurring task "Do the GTD weekly review" keeps the review log, one dated
line per review in its description. Find the latest weekly retro too: its "For
the review" section holds things to raise here. On Jake's Mac it's in the vault,
`~/Main`, under `Retros/` or `zzz_agents_allowed/Retros/`. Elsewhere, look for a
Todoist task titled "Move the weekly retro note for YYYY-MM-DD into the Obsidian
vault", which holds the note in its description.

Say when the last review was and how many things there are to decide today:
Inbox items, projects with no next step, and old tasks. Raise each retro item in
the step it belongs to.

## 2. Gather

Ask Jake to sweep his desk, pockets, notebooks, browser tabs and other inboxes,
tell you anything that needs a task, and say when he's done.

In that same turn, look up:

- his calendar for the past 7 days and the next 14
- his daily notes for the past 7 days, in the vault's `Daily Notes/`
- Todoist: the Inbox, projects and their steps, every context, Someday/Maybe

**Keep what you find to yourself while he sweeps.** End the turn on the ask, and
answer anything he dictates with only "Got it."

Once he's done, use the findings as you go. Ask about a calendar event or a note
only if it looks like it left something undone or needs preparation, one at a
time, at the start of step 3. If a source can't be reached, say so then, and ask
him to scan it himself.

## 3. Clear

Run `process-todoist-inbox`, then `refine-task` on everything tagged
`needs-refinement`.

## 4. Projects

A project needs a next step it can move on now. For each one that has none, or
whose steps are all over 30 days old (filter: `created before: -30 days &
subtask`), ask whether it's done, stuck, or not worth doing anymore.

## 5. Old tasks

Undated tasks added over 30 days ago come up every week, and so does anything
overdue. Take the ones kept most often first. This Todoist filter finds them,
since the connector doesn't show when a task was added:

```
((created before: -30 days & no date) | overdue) & !subtask & !@Project & !recurring & (#Home | #Work | #Office | #Outside | #Agenda | #Calls)
```

Say how old it is, how often it's been kept and the last reason: "Kept four
times, last because you were waiting on the lease." Then ask what's in the way.
It ends one of four ways: do it this week, refine it, move it to someday, or
drop it. Leaving it as it is, or pushing its date back again, counts as a keep
and needs a reason.

From the third keep on, push: what would have to change for this to get done? If
nothing will, why is it still here?

Record a keep as a line at the end of the task's description, leaving the rest
of the description as it was:

```
Kept in review:
- 2026-12-24: waiting on the lease
```

## 6. Your week

Go through the contexts that have tasks, one at a time. Show the top few, along
with anything Jake said he'd do this week, and ask what goes on top. Put the
list in that order. The tops are his menu for the week.

If he passes over something he has kept before, say so.

Then add today's line to the review log with the number of decisions, and
complete the recurring task. Where there's a shell, run `date` at the start and
again here, and log how long the review took. Otherwise leave the time out. Show him the menu and
tell him the review is done.

## 7. Look wider

Offer this once. The review counts without it.

- **Someday/Maybe:** show the list. He calls out anything to start or drop.
- **Watch & Read:** show the titles and ask if anything sounds good this week.
  Leave it undated.
- **New ideas:** ask what's on his mind that isn't in the system yet, and keep
  asking what's behind each answer until he says he's done.
