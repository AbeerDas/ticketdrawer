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

### Where does each category's record come from?

Setlists, fixtures and scores, casts, festival lineups. Each is a separate source with its own terms. Decides what is feasible for free. See `research/data-sources.md`.

### What happens when the event is not in any catalogue?

A local band at a bar, a school play, a pickup game. Options are letting people add events by hand, or only allowing catalogued ones. Hand-added events make duplicates. Decides moderation and the data model.

### How do comedy and theatre avoid spoilers?

The material is meant to be the same every night. A setlist for a comedy tour spoils it. See `product/categories.md`.

### Does team loyalty break sports ratings?

A fan of the losing side rates the night low. Maybe that is fine, since it is their diary. See `product/categories.md`.

### Is "Encore" usable as a name?

Other apps and companies use it. See `research/legal-and-naming.md`.

### What stack builds iPhone, Android and web from one codebase for free?

See `research/free-stack.md`.
