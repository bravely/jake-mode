---
name: conventional-comments
description: "Conventional Comments format for review comments the user leaves on someone else's code. Use when reviewing a colleague's PR or diff, or drafting any comment, thread reply or review summary for its author."
---

# Conventional Comments

When you review someone else's code for the user, write every comment the author
will read as a [Conventional Comment](https://conventionalcomments.org/):
`**<label> [decorations]:** <subject>`, with the label and decorations in bold,
then the discussion.

- **Scope:** inline diff comments, thread replies on their PR, and each point in
  the summary body of a review the user submits.
- **The label tells the author what to do with it.** A `question` is one the
  user wants answered; a problem you're sure of is an `issue`.
- **Every comment states whether it blocks**, with `(blocking)` or
  `(non-blocking)`, unless the label already settles it (`praise`, `nitpick`).
  Pick it honestly: `non-blocking` unless the comment really should stop the
  merge.
- **Still drafts.** These go out from the user's account, so the
  `code-review-replies` rule applies: show the labelled drafts, and post only
  after the user approves the exact text.
