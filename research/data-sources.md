# Data sources

The full report with every source and its date is in `reports/Live event data sources.md`. The notes behind it are in `research_notes/Live event data sources/`. Researched on 7 December 2026.

## The short answer

No source gives TicketDrawer a free record of past events that it can keep and use in a product that makes money. TicketDrawer's catalogue has to be built by its users on top of open IDs, the way setlist.fm and Concert Archives were built. Ticketing APIs only help with upcoming events.

## By category

| Category | Best source | Free tier | Can TicketDrawer keep it and charge money? |
| --- | --- | --- | --- |
| Concert setlists | setlist.fm | Free key, no published limit | No. Non-commercial only, short caching only, bans competing products. Needs a deal. |
| Upcoming concerts and shows | Ticketmaster Discovery | 5,000 calls a day | No. Bans deriving revenue, caching "for reasonable periods" only. Affiliate programme is the way in. |
| Past concerts | JamBase | Past events only from Pro at $1,800 a month | Paid only |
| Festival set times | Clashfinder | Signed key, no published terms | Ask the owner |
| Festival lineups | JamBase, MusicBrainz, Wikidata | JamBase free is 1,000 calls a month, non-commercial | MusicBrainz and Wikidata yes |
| European football | football-data.org | 12 competitions, 10 calls a minute | Terms silent, email them |
| Formula 1 | Jolpica-F1 | About 500 calls an hour | Email them |
| Most sports in one place | TheSportsDB | Too limited free, $9 a month for real use | Terms page unreadable |
| US leagues | balldontlie | 5 calls a minute, one league | $9.99 a month per league, $299.99 for all |
| Broadway history | IBDB | No API | Reuse under 20 names at a time |
| Broadway nightly casts | At This Playbill | No API, about a dozen shows | No |
| UK theatre | Theatricalia | No API, open database licence | Yes, if changes are shared back |
| Comedy | Nothing structured | | |
| Venues | Foursquare open places, Wikidata | Free download | Yes |
| Performers and teams | Wikidata, MusicBrainz | MusicBrainz 1 call a second | Yes |

## What it means for the product

- **People add the night's record.** Setlists, the understudy they saw, the comedy opener and the festival sets they caught all come from the person logging, with a source like a ticket link and a public edit history. Theatre casts and comedy openers have no other source at all.
- **Sports is the easiest category.** Scores are facts anyone can state in the UK, EU and US, and cheap feeds exist.
- **Theatre and comedy are the hardest.** Nobody records who performed on a given night in a reusable form.
- **Outside the US, UK and Western Europe, coverage is unknown.** No provider publishes it.

## Cheap checks that would change the plan

1. Ask Ticketmaster's API for a past event by ID, to see whether it still returns it.
2. Read SeatGeek's and TheSportsDB's terms by hand. Both blocked automated reading.
3. Ask JamBase which of its two price lists is current.
4. Ask a lawyer whether saving a logged event counts as caching under Ticketmaster's terms.

## Competitors found along the way

- **BroadwayWorld My Shows**, launched September 2025. In October 2026 it added "Who did you see?", which knows each night's cast and lets you swap in the understudy you saw. A direct competitor for theatre.
- **Radar, Concerts Remembered, Gigvault.** Concert diary apps with festival logging.
- **setlist.fm** already lets people mark shows they attended.
