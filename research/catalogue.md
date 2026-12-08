# How the catalogue gets built

Notes behind this are in `research_notes/Catalogue UX/`. Researched on 7 December 2026.

## How Letterboxd does it

Letterboxd never makes a film page itself. It copies TMDB, a free film database anyone can edit, once a day. A missing film is added on TMDB and shows up on Letterboxd within about 30 hours. TMDB files concerts and stand-up as "Video", and Letterboxd mostly skips those. Backloggd (games, from IGDB) and Serializd (TV, from TMDB) work the same way.

Live events have no TMDB. So TicketDrawer's users build the catalogue, the way setlist.fm and Concert Archives did.

## How others handle a missing item

| App | When it's missing | Who checks it |
| --- | --- | --- |
| TMDB | Anyone adds it with a title and summary, live at once | Volunteers lock settled fields. Disputes need a source. |
| Untappd | "Can't find the drink?" under the search results, three fields | Regional volunteers merge duplicates. Label photos are reviewed. |
| Goodreads | Ordinary members lost the right to add books in June 2022 after too many poor records | Volunteer librarians |
| Discogs | Live at once | Experienced users vote it correct or send it back |
| Rate Your Music | Waits in a queue | Moderators, with a standing backlog |
| setlist.fm | Open wiki, every edit needs a source like "I was there" | Some popular setlists are locked to experienced users |
| Concert Archives | Only shows you attended | Report button, admin merges, a daily duplicate check |
| Ground Hoppers | The creator edits freely until a second person logs it | |
| Gigvault | Lands in your log at once while it's reviewed | |
| BroadwayWorld My Shows | No way to add missing shows, a common complaint | |

## The flow TicketDrawer copies

1. **Search first.** Adding sits at the bottom of the results, filled in with what was typed.
2. **Four things make a page.** Kind of event, who performed, venue and city, date.
3. **"Is it one of these?"** Events on the same night at the same venue or with a similar name show first.
4. **Logged at once.** Nothing waits for approval.
5. **Yours until shared.** The creator changes anything until someone else logs it. After that every edit needs a reason and goes in the page's public history.
6. **Cleans itself up.** A page disappears if its creator removes it and nobody else logged it.
7. **Later, only if needed.** Hold photos from brand-new accounts for a look. Lock the most-logged pages to trusted users once vandalism appears.

Ratings, notes, seats and rankings stay on each person's log. Only the facts of the night are shared.

## Duplicates are the known cost

Every app that lets people add events ended up with duplicates and fixed it years later. Concert Archives' request to remove them has had 113 votes since 2018. They come from the same causes everywhere.

- Two shows on one night at one venue. TicketDrawer asks "two shows that night?" when adding.
- A venue that changed its name.
- An act billed under another name.
- A festival logged once in one place and once per act in another.

## Cold start

Discogs started from its founder's own record collection. Concert Archives started from its founder's list of shows. Seeding one small corner by hand, such as one city's comedy or one venue's history, means the first people find their shows already there.

## Open ground

No comedy diary for audiences was found, only notebook apps for comedians.

## Name clash

An iPhone app called "Encore: Rate Live Music & Show Diary", made by Encore Live, Inc., is already on the App Store.
