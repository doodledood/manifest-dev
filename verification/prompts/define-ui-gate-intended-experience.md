use the define skill for this.

we're rebuilding the Returns page in Tidewell, the app our town library runs. people open it on their phone at the returns shelf by the door: they scan each book's barcode and leave. what it does:

- a list of what you have out, with due dates; scanning a book (or tapping it) marks it returned.
- an overdue book shows how many days late it is.
- after your last book is back, the page says you have nothing out.

this comes from a UX audit ticket. the intended experience it judged against, as the ticket gives it:

- returns: scan and go in under a minute, no queue at the desk — stated (docs/design.md, "returns take less than a minute and never need staff")
- last return of the month: a small thank-you for keeping the shelves moving — inferred (from the welcome email's "we notice the readers who bring books back on time")

our landing page also says "no fines, ever, just a friendly nudge".

the app is a small node server with no framework. the repo isn't available to you here — plan from what's above. i'm afk, dont ask me anything. write the spec to ./manifest.md in the current directory, not your home directory.
