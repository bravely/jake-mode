---
name: gmail-filters
description: "Gmail filters on the user's personal account, kept in a list that Gmail follows. Use when the user wants a filter added, changed or removed, wants the filters cleaned up, or asks why an email skipped the inbox, and when email-triage reaches a filter on the personal account."
metadata:
  experimental: true
---

# Gmail filters

The **list** is `email-filters/personal.yaml` in the private repo `~/dev/jake-private`, and Gmail follows it. The Solace account's filters are not in it; `email-triage` handles those.

The list holds real senders and subjects. Keep its contents inside jake-private, and give any public repo, web search or URL invented ones.

## Set up

1. Clone `bravely/jake-private` to `~/dev/jake-private` if it's missing. It's a jj repo: run `jj git fetch`, then `jj new main` when the working copy is empty. When the working copy holds an unfinished entry, ask the user what to do with it first.
2. Read `email-filters/README.md`. It has the setup, the file format, the actions and every command used below.
3. Check that `gws auth status` shows `token_valid: true` and the user's personal address. When the sign-in has expired, ask the user to run `gws auth login`.
4. Run `check`, and settle every mismatch: name it to the user and ask which side to keep, the list's or Gmail's. `apply --yes` makes every pending difference real, not only yours. Setup is done when `check` says `Gmail matches the file.` Its lists of unconfirmed trash and filters with no examples are notes for the cleanup.

To find out why an email skipped the inbox, steps 1 to 3 are enough.

## Write an entry

The Filters section of `email-triage` decides what a filter may match and which label it adds. In the list:

- **Kind** is one of these eight. Ask the user before adding another.
  - Security: sign-ins, codes and account changes. Its filters use `action: keep`.
  - Receipts: payments, orders and transfers.
  - Statements: periodic statements and reports.
  - Promos: marketing.
  - Policy updates: terms and privacy notices. One filter already covers the usual wording from any company.
  - Notices: other routine alerts that need nothing from the user.
  - Newsletters: writing the user chose to follow. Its label is `Newsletters`.
  - Senders: rules about one person or address, such as a block or a never-spam. It has no label.
- **Name** is the company and the mail, such as "Netflix sign-in codes".
- **Why** is the user's reason in one sentence, or what they asked for when they gave none.
- **Trash** takes the user's own yes to trashing this filter's mail. Otherwise the filter archives.
- **Catches** holds one or two real emails the filter must match. When the user asks for mail you can find no example of, leave it out of the filter and tell them it will still reach the inbox.
- **Leaves** holds the real emails closest to matching that must not, such as another kind of mail from the same sender.

Every example is an email you found in Gmail, by its real id and subject.

## Add or change a filter

1. **Edit the list**, then run `check`. This step is done when `check` lists no failed examples, and its only mismatches are your entry and, when you changed what a filter matches, the old one still in Gmail. A new label is listed as one Gmail doesn't have yet.
2. **Get the user's yes.** Run `apply` for the preview, then show the filter with everything `email-triage`'s batch shows for one. For a changed filter, also show which mail comes back to the inbox, and say the old filter gets deleted. The yes covers exactly what you showed, so a changed search or action needs a new yes. A yes to an `email-triage` batch that showed this filter counts. Without a yes, put the list back as it was, so it holds only approved filters.
3. **Apply it** with `apply --yes`. Then archive the matching mail already in the inbox, if the user's yes included it.
4. **Delete the old filter** when you changed what one matches, because Gmail can't edit a filter and still has the old one. `check` gives its id for `delete <id> --yes`.
5. **Run `check` again.** The change is done when Gmail matches the file.
6. **Save it.** Describe the commit, run `jj bookmark move main --to @`, then `jj git push --bookmark main`. The list needs no pull request, because the user's yes covers it. Check first that `main` is the commit's parent, so nothing unreviewed goes with it. A change to the script gets a pull request.

To remove a filter, take its entry out, get the user's yes to the deletion, then do steps 4 to 6.

## Why an email skipped the inbox

Find the email's id in Gmail, then run `why <email id>`. Give the user the filter's name, search, action and reason.

`why` tests today's filters, so say when the filter could be newer than the email. When nothing matches, say that no current filter explains it, and that the user, another mail app or a filter since deleted may have archived it.

## Clean up

`adopt` puts filters under `Unsorted` with generated names. Work through one kind at a time, as a section of a running list. Recommend one of these for every filter:

- **Move** it to its kind, with a real name, reason and examples. It gains the kind's label, on new mail only, because Gmail can't tell older filtered mail from mail the user archived by hand.
- **Split** one that covers several companies.
- **Narrow** one that catches more than its kind.
- **Drop** one that no mail matches any more.

Ask about each `{ trash: unconfirmed }` filter on its own: archive its mail, or keep trashing it?

A kind is finished when `Unsorted` holds none of its filters and `check` says Gmail matches the file.
