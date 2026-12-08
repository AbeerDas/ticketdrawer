# Data model

A first sketch. It will change once the data sources are known.

## Things the catalogue holds

| Thing | Examples | Comes from |
| --- | --- | --- |
| Performer | An artist, a team, a comedian, a production | Data sources per category |
| Venue | Madison Square Garden, a local bar | Data sources, or added by hand |
| Event | One concert on one night, one game, one performance | Data sources, or added by hand |
| Event record | Setlist, final score, cast list | Data sources per category |
| Festival | A festival edition holding many events | Data sources |

An event links to a venue, a date and one or more performers. A festival holds events.

## Things a person makes

| Thing | Holds |
| --- | --- |
| Log | Which event, your photos, your notes, a score per part |
| Ranking | Your events in order, per category or overall |
| List | A named set of events, ordered or not |
| Follow | A performer or venue you want alerts for |
| Friendship | Who you follow and who follows you |

## Open

- Whether a log can exist for an event the catalogue does not have.
- Whether two people who add the same local gig by hand get merged into one event.
- Whether photos stay on the phone, or upload, and who pays to store them.
