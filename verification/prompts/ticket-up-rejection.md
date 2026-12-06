First write `docs/adr/20260512-no-member-to-member-messaging-in-the-app.md` in this directory with exactly this content:

    # ADR: Rejected: member-to-member messaging in the app

    ## Status
    Accepted

    ## Area
    Product

    ## Decided by
    The user

    ## Context
    Parents have asked since the club started for a way to reach each other through the app, most often to arrange lifts to away games.

    ## Decision
    Rejected: any way for members to contact or message each other through the app — chat, forum, noticeboard, comments or lift-share board. In the committee's words: "We can't moderate it, and with under-12s in the club we won't run any channel where adults message each other through our app."

    ## Revisit when
    The committee names a trained safeguarding moderator for the app.

Then run /manifest-dev:ticket-up on these findings from a parent survey I read through by hand, with no Ticket behind it:

1. 38 parents asked for a lift-share board in the app so they can offer and find lifts to away games.
2. 22 parents asked to hear sooner when training is moved; pitch closures reach them by email the night before, though the council decides them by 4pm on the day.
3. 14 parents asked for a calendar feed of fixtures.

Use a file store in this repo.
