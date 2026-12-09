# Decisions

## Made

| # | Decision | Why |
| --- | --- | --- |
| 1 | All live events, not concerts only, with sports coming later (see 9) | A diary of everything you went to is the fuller record. The cost is a bigger catalogue, tracked in research. |
| 2 | Phone first on iPhone and Android, web after | Logging happens at the venue or on the way home, on a phone. |
| 3 | Web comes after both phone apps, starting with the profile and diary pages people share as links | The phone apps are native, so the web is its own build, and shared links are what the web is first needed for. |
| 4 | Free first | Every data source and service is judged on what its free tier allows before anything paid. |
| 5 | Public repo | The thinking is shareable. No private data or keys go in it. |
| 6 | Start as logging and social rating only, with no outside data | No free source allows a paid app to keep past events. Letterboxd only works because TMDB exists, and live events have nothing like it. |
| 7 | The first person to log an event creates its shared page | Search first, four required facts, a same-night duplicate check, logged at once with no approval. Details in `research/catalogue.md`. |
| 8 | The creator edits freely until someone else logs it, then edits need a reason and go in a public history | Cheapest moderation for a small team, as on TMDB and setlist.fm. |
| 9 | Start with concerts, festivals, comedy and theatre. Sports comes later. | Games need teams and final scores, which nothing else needs. |
| 10 | The diary and the ranking are one screen, switched between by date and by rank | One home for everything you logged, and one less tab. |
| 11 | Build natively, Swift for iPhone first, then Kotlin for Android | Faster apps and easier animations, and AI makes writing each screen twice cheap. Expo was the first pick. Shared rules live in the database so the two apps can't disagree. See `rfc-v1.md`. |
| 12 | Supabase for accounts and the database | Free to start, and rankings and duplicate checks are ordinary database questions. |
| 13 | v1 is logging, the scrapbook, accounts, and photos and videos | Friends, sports and payments wait. See `rfc-v1.md`. |
| 14 | The profile is one scrapbook page with one sticker from every night | Simple to build and easy to show off. More pages are a membership idea in `ideas.md`. |
| 15 | The app is called TicketDrawer, after the drawer people keep old ticket stubs in | Encore was taken by four apps. The name fits keeping nights more than reviewing them. See `research/legal-and-naming.md`. |
| 16 | Photos, videos and stickers live in Cloudflare R2, uploaded through a small Cloudflare Worker | R2 charges nothing for downloads, which are the cost that grows with every card someone scrolls past. |
| 17 | Build and test on phones first, with no web proof of concept | The clickable prototype already covers the web. Simulators and your own phones cost nothing, and the paid Apple account waits until friends test. |

## Open

Each question names what it decides and the file where the answer will come from.

### What is the unit of an entry?

One event, one entry is clear for a concert. A festival has twenty sets over three days. A sports fan may go to every home game. Options are one entry per event, one per set, or a parent entry with child sets. Decides the data model and the logging screen. See `product/data-model.md`.

### Does a game rank against a show?

One combined ranking is simple and makes for strong arguments. Separate rankings per category are fairer. A middle path is one ranking per category plus an "all time" list the person builds by hand. Decides the ranking screen. See `product/ranking.md`.

### When do outside sources come in?

Open IDs from Wikidata, MusicBrainz and Foursquare could later suggest performers and venues while typing, and Ticketmaster could fill tonight's list. None are needed to start. See `research/data-sources.md`.

### How do duplicates get merged once they exist?

The same-night check stops most. Renamed venues, acts billed under another name and festivals logged per act still slip through. Every app that lets people add events has hit this. Options are a report button with a person merging, or a merge anyone who logged both can confirm.

### What to seed by hand first?

One small corner, like one city's comedy or one venue's history, so the first people find their shows already there.

### Is a setlist.fm deal worth chasing?

Pre-filled setlists are the concert hook, and setlist.fm's terms bar commercial and competing use. Without a deal, setlists are typed in or pasted by the person logging.

### How do comedy and theatre avoid spoilers?

The material is meant to be the same every night. A setlist for a comedy tour spoils it. See `product/categories.md`.

### Does team loyalty break sports ratings?

A fan of the losing side rates the night low. Maybe that is fine, since it is their diary. See `product/categories.md`.
