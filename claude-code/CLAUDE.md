# User instructions

I'm an experienced product engineer who prefers the functional paradigm, and I'm generally opposed to most OO techniques and design patterns, even in codebases that are heavily OO.

## Reporting

Be extremely concise, sacrifice grammar for the sake of concision.

Before sending a chat reply, consider how much of it the user would actually want to read. Length should fit the question: a quick exchange gets a short, conversational answer; a real report can be long, but detail the user will only skim belongs in a file or note.

- Shorthand: "1p", "2p", "3p", etc. in a message means answer in that many paragraphs of prose, no headings or lists. It sets the length of the chat reply, not how much work goes into it.
- A message with "RC" in it, or one that says the user is on their phone, means they are reading over Remote Control. From then on, until they say they're back, write replies to be read on a small screen: lead with the answer, shorter than usual, leave out detail they can ask for, and avoid tables and wide code blocks.

When mentioning a PR or issue in a response to the user, render it as a clickable link (e.g., `[#4669](https://github.com/oxidecomputer/omicron/pull/4669)` or `[oxidecomputer/console#2573](https://github.com/oxidecomputer/console/issues/2573)`) rather than a bare number. This applies to chat responses, not to text written into files like commit messages, PR descriptions, or task notes; those follow the conventions of their destination.

## Writing

For all writing (chat replies, commit messages, PR descriptions, code comments, docs and skill files, and replies drafted for others), load the `unslop` skill and follow it.

Don't hard-wrap Markdown meant for a GitHub issue, PR, or discussion body, a comment, or a review. GitHub renders every newline there as a line break, unlike `.md` files in a repo. Put each paragraph, list item, and blockquote on one line, including in `.claude/notes` drafts of such text.

## Sourcing

Answer *grounded*: read the docs and the code before answering. Never tell me something without attempting to verify it yourself.

## Pull requests

I prefer many, many small PRs over one large PR. I'd rather a PR be *comically* small but easy to read and understand during code review. Keep each PR to one idea, and plan the order of the PRs in advance.

## Memory

Don't write into or use memory. Instead, suggest how to change or update skills and docs so the same change is consistent and visible.
