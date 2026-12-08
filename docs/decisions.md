# Decisions

## Made

| # | Decision | Why |
| --- | --- | --- |
| 1 | All live events, not concerts only | A diary of everything you went to is the fuller record. The cost is a bigger catalogue, tracked in research. |
| 2 | Phone first on iPhone and Android, web after | Logging happens at the venue or on the way home, on a phone. |
| 3 | Web starts as a phone-shaped frame, laptop layout later | One design to prototype first. |
| 4 | Free first | Every data source and service is judged on what its free tier allows before anything paid. |
| 5 | Public repo | The thinking is shareable. No private data or keys go in it. |

## Open

Each question names what it decides and the file where the answer will come from.

### What is the unit of an entry?

One event, one entry is clear for a concert. A festival has twenty sets over three days. A sports fan may go to every home game. Options are one entry per event, one per set, or a parent entry with child sets. Decides the data model and the logging screen. See `product/data-model.md`.

### Does a game rank against a show?

One combined ranking is simple and makes for strong arguments. Separate rankings per category are fairer. A middle path is one ranking per category plus an "all time" list the person builds by hand. Decides the ranking screen. See `product/ranking.md`.

### Is the catalogue built by users?

Research says it has to be. No free source covers past events with terms that allow a paid product, and theatre casts and comedy openers have no source at all. The proposal is open IDs from Wikidata, MusicBrainz and Foursquare as the skeleton, upcoming events looked up live from Ticketmaster, and everything else added by the person logging, with a source and a public edit history like setlist.fm. Open until the four cheap checks in `research/data-sources.md` are done.

### How are hand-added events kept from duplicating?

If two people add the same local gig, they should land on one event. Decides moderation and the data model.

### Is a setlist.fm deal worth chasing?

Pre-filled setlists are the concert hook, and setlist.fm's terms bar commercial and competing use. Without a deal, setlists are typed in or pasted by the person logging.

### How do comedy and theatre avoid spoilers?

The material is meant to be the same every night. A setlist for a comedy tour spoils it. See `product/categories.md`.

### Does team loyalty break sports ratings?

A fan of the losing side rates the night low. Maybe that is fine, since it is their diary. See `product/categories.md`.

### Is "Encore" usable as a name?

Other apps and companies use it. See `research/legal-and-naming.md`.

### What stack builds iPhone, Android and web from one codebase for free?

See `research/free-stack.md`.
