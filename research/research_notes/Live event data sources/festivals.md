# Festival data sources for Encore

Researched 7 December 2026. Every source carries the date it shows, or "undated" when the page shows none. Anything dated before 2025 is flagged **[pre-2025]**. "Terms say" and "developers report" are kept apart throughout.

A festival record here means the edition (name, year, site), the lineup by day and stage, set times, and ideally which sets happened and their setlists.

## Clashfinder. What it holds, API or export, reuse terms, coverage

### Takeaway
Clashfinder is the only source found that holds day, stage and set times for many festivals in one place, and it exports them as JSON, XML, iCal, CSV and more. But its pages are made by users, its API needs a signed account key since June 2025, and it publishes no terms on reuse, so commercial use in Encore needs the owner's permission.

### Cited Findings
- Clashfinder gives free printable timetables for music festivals and conferences, and clashfinders are created and edited by the community. Search filters on the homepage name Glastonbury, Reading, Leeds, Latitude and Coachella among others. The homepage gives no total count — [Clashfinder homepage, fetched 7 Dec 2026](https://clashfinder.com/)
- Public JSON lists of events exist at `/data/events/all.json` (every clashfinder), `/data/events/events.json` (core clashfinders only) and `/data/events/recommended.json`, plus per-user saved data at `/data/user/[UID].json` — [Clashfinder homepage](https://clashfinder.com/); [Clashfinder API page, undated](https://clashfinder.com/pages/api/)
- Each clashfinder has an Export link giving JSON, XML or iCalendar. Excel export and Google Calendar import need a free account "as of June 2025" — [Clashfinder homepage](https://clashfinder.com/)
- The API page says "API calls now require authentication." Each call needs `authUsername` (a Clashfinder account) and `authPublicKey`, a sha256 hash of the username, a private key and optional parameters. Optional `authParam` gives a per-person key and `authValidUntil` sets an expiry in UTC — [Clashfinder API page, undated](https://clashfinder.com/pages/api/)
- API output formats are chosen by file extension. ICS, XLSX, CSV, TSV, JSON, XML and a PHP array. A clashfinder is named by the slug after `clashfinder.com/s/` — [Clashfinder API page](https://clashfinder.com/pages/api/)
- The help page describes each act as a stage name, act name, and start and stop times in `yyyy-mm-dd hh:mm` 24 hour format — [Clashfinder edit help, undated](https://clashfinder.com/show/edit/help/)
- No About, FAQ or Terms page is linked. The only policy is a cookie policy, plus a donation page. Contact is an email address on the homepage — [Clashfinder homepage](https://clashfinder.com/); [Clashfinder API page](https://clashfinder.com/pages/api/)
- **Developers report (Nov 2026).** A festival playlist project's research says signed credentials have been required since 20 June 2025 and "Requests without a key get HTTP 401". robots.txt sets a 10 second crawl delay. "There are no published terms or rate limits", so the project plans to ask permission for automated use — [gigosaurus/festival-playlist-maker issue #1, opened 18 Nov 2026](https://github.com/gigosaurus/festival-playlist-maker/issues/1)
- **Developers report (Nov 2026), quality.** The same project found pages are made by users, some festivals have duplicate or mis-titled pages, and pages are marked Official, Core or Blank. Download Festival had no Core page since 2023 and its 2027 page was Blank, some pages use names like "DLXXIV", while Slam Dunk had Core pages for 2025 to 2027 and Bloodstock for 2025 and 2026 — [festival-playlist-maker issue #1](https://github.com/gigosaurus/festival-playlist-maker/issues/1)
- Hobbyists feed Clashfinder from official festival apps. An MIT licensed toolkit turns Appmiral, GreenCopper/Aloompa and Woov app data into Clashfinder's text format, where each performance is an act with start, end, stage and act — [porkcharsui/clashfinder on GitHub, undated, 428 commits](https://github.com/porkcharsui/clashfinder)

### Inferences
- Clashfinder answers "what was scheduled, where and when" but not "did this set happen" or "what was played". It is a plan, not a record, and a cancelled or swapped set may never be edited back.
- Because it has no published terms, use in a commercial app rests on a direct agreement with the owner. Asking is the only clean route.
- Which page is the right one for an edition needs a person or a rule (prefer Official, then Core), because duplicates exist.

### Gaps
- No published count of clashfinders or breakdown by country. `all.json` would give it but was not downloaded.
- How to obtain the private key for the signed API is not explained on the API page.
- No statement found from the owner on commercial reuse, caching or attribution.

## setlist.fm. Festivals and sets

### Takeaway
setlist.fm's website has festival edition pages with stages and setlist counts, but its API has no festival field, so an app cannot ask the API for "every set at Glastonbury 2026" directly. Its API is free for non-commercial use only and limits storage to short-term caching.

### Cited Findings
- The website lists festivals with setlist totals, for example British Summer Time with 916 setlists and SXSW with 16,598. Editions have their own pages under `festival/<year>/...` with a venue line such as "1 venue (6 stages)" for Good Things Melbourne 2026. Page updated 8 Dec 2026 05:52 UTC — [setlist.fm festivals page](https://www.setlist.fm/festivals)
- The API docs list a `tour` field ("The tour a setlist was a part of") and no festival field. Venue setlists come from `/1.0/venue/{venueId}/setlists`, and search from `/1.0/search/setlists`. "only free for non-commercial projects" — [setlist.fm API docs, undated](https://api.setlist.fm/docs/1.0/index.html)
- A forum request asked for "Festival – Name", "Festival – URL" and "Festival – ID" in API responses on 9 Aug 2024. The only reply, 20 Apr 2026, asks for an update. No staff response — [setlist.fm forum thread](https://www.setlist.fm/forum/setlistfm/setlistfm-api/feature-request-api-add-fields-to-responses-1bd705e8)
- **Terms say [pre-2025, last updated 14 Oct 2019].** Use is "solely for non-commercial purposes", and an app is commercial "If the primary purpose of your application is to derive revenue". Storage is allowed only "for the purposes of retaining cached information for short periods". Attribution is required "wherever Setlist.fm data is used", using the link in each response, without nofollow. setlist.fm may rate limit and may add fees. Commercial use means contacting them — [setlist.fm terms](https://www.setlist.fm/help/terms)
- **Developers report (Nov 2026).** "There is no festival field." The tour field is unreliable because "a festival date inside a tour carries the tour name". "There are no date ranges" in search. Rate limit "not published", with third parties quoting 2 per second and 1,440 per day, marked unconfirmed. The project tags a show as a festival set when MusicBrainz lists a Festival event for the artist that date, or 10 or more artists play the same venue that date — [festival-playlist-maker issue #1](https://github.com/gigosaurus/festival-playlist-maker/issues/1)

### Inferences
- To link a festival edition to its sets through the API, an app would query the festival's venue (or venues) for the edition's dates and group the results. Multi-site festivals such as SXSW need every venue.
- setlist.fm is the best free source for "which sets happened and what was played", since a setlist exists only when someone posts it after the show. Encore's commercial plans would need a licence.

### Gaps
- Whether the API exposes the website's festival edition ID anywhere (for example on venue or in the setlist URL) was not confirmed.
- Coverage by country for festivals was not found.

## MusicBrainz. Festivals and sets

### Takeaway
MusicBrainz has a Festival event type and a "parts" relationship that can link an edition to its concerts, but how to split days and stages is not settled and set times are not modelled, so coverage of per-set detail is thin and uneven.

### Cited Findings
- Festival is an event type, "An event where a number of different acts perform across the course of the day", and "Larger festivals may be spread across multiple days". Concert is "An individual concert by a single artist or collaboration". Events have begin and end dates and one start time. An event can hold a setlist — [MusicBrainz Event doc, undated](https://musicbrainz.org/doc/Event)
- The Event-Event "parts" relationship means "an event is made up of multiple parts". Adding concerts as parts of a festival is optional, and the guidance is "an event per concert, not an event per band" — [MusicBrainz Parts relationship, undated](https://musicbrainz.org/relationship/65742183-b25c-469e-b094-ff6739e6699c)
- One event per day, then per stage, has been proposed but was still under discussion in the STYLE-747 ticket. The style guide uses the advertised start time (often door time) for the event as a whole, with no guidance on per-set times — [MusicBrainz style docs (development)](https://musicbrainz-docs-development.readthedocs.io/en/latest/style_guides/event.html); [STYLE-747 Event guidelines thread](https://community.metabrainz.org/t/style-747-event-guidelines/233154); [Forum thread on festival lineups before running order](https://community.metabrainz.org/t/actual-artist-lineup-artist-rels-for-festivals-in-the-main-event-before-running-order-is-released/685119)
- API limit is on average 1 request per second per IP, unless agreed otherwise, with a required User-Agent carrying contact details — [MusicBrainz rate limiting, undated](https://musicbrainz.org/doc/MusicBrainz_API/Rate_Limiting)

### Inferences
- MusicBrainz is useful as a shared ID for artists (setlist.fm uses MusicBrainz artist IDs) and as a check that a festival existed on a date, not as a lineup source.
- From prior knowledge, not checked in this session, MusicBrainz core data is released as CC0, which would make it the most permissive source here. The data licence page should be confirmed.

### Gaps
- No count of Festival events or how many have parts filled in.

## Songkick, Bandsintown, Ticketmaster, JamBase, Wikidata

### Takeaway
None of these give stage or set times. JamBase has the clearest festival model (lineup with per-artist day and headliner flag) with a free non-commercial tier. Songkick and Bandsintown are effectively closed to a new consumer app. Ticketmaster is free to use but models a festival as an event with attractions and forbids storing beyond reasonable periods. Wikidata models editions well but not lineups.

### Cited Findings
- **Songkick (undated).** "We are currently not approving API requests for student projects, educational purposes or hobbyist purposes." Other use is "subject to the standard terms of our partnership agreement and a license fee". Paid partnership only. Festival field structure could not be confirmed from the docs fetched — [Songkick developer page](https://www.songkick.com/developer); [Songkick upcoming events doc](https://www.songkick.com/developer/upcoming-events)
- **Bandsintown (undated).** API access is for artists and those authorised to act on their behalf, via a request form. App IDs are personal and need Bandsintown's consent. Events carry a lineup field, and the docs say nothing on festivals. Changes to past events stop reaching the API after the event date — [Bandsintown help, non-artist access](https://help.artists.bandsintown.com/en/articles/3372745-can-i-have-access-to-the-api-and-an-app-id-if-i-m-not-an-artist); [Bandsintown API documentation](https://help.artists.bandsintown.com/en/articles/9186477-api-documentation); [Bandsintown Data Application Terms](https://corp.bandsintown.com/data-applications-terms)
- **Ticketmaster (undated getting started).** 5,000 calls per day and 5 per second by default, raised case by case after checks on terms and branding. "Event coverage is global" — [Ticketmaster getting started](https://developer.ticketmaster.com/products-and-docs/apis/getting-started/)
- **Ticketmaster terms say [pre-2025, last updated 27 Jun 2023].** No caching or storing of event content "other than for reasonable periods in order to provide the service". Remove content within 24 hours on request. No deriving revenue from the API and no app that "replicates or attempts to replace" Ticketmaster.com — [Ticketmaster Terms of Use](https://developer.ticketmaster.com/support/terms-of-use/)
- **Ticketmaster model.** An attraction is "the artist, team or the performers at the event". No documented festival structure was found — [Ticketmaster Discovery API v2](https://developer.ticketmaster.com/products-and-docs/apis/discovery-api/v2)
- **JamBase pricing (fetched 7 Dec 2026).** Developer $0, 1,000 calls a month, non-commercial, future events 6 months only. Startup $600 a month (20,000 calls, commercial). Pro $1,800 a month adds 3 years of past events. Pro+ $3,000 a month adds full history. Attribution required on every tier, overage billed per call — [JamBase pricing](https://data.jambase.com/pricing)
- **JamBase coverage.** Claims "20K+ Festivals" and data since 1999 — [JamBase Data](https://data.jambase.com/)
- **JamBase festival model.** A `Festival` has start and end dates, a `performer` list and `x-lineupDisplayOption` (`full` or `daybyday`). Each performer has `x-performanceDate`, `x-performanceRank`, `x-isHeadliner` and `x-dateIsConfirmed` (unconfirmed dates sit on day one). No `subEvent`, no stage, no set start or end times — [JamBase OpenAPI spec](https://data.jambase.com/openapi.json)
- **Wikidata (page edited 16 Nov 2026).** Each edition is its own item, `instance of` a festival edition type, linked by P179 part of the series, with P393 edition number, P580 and P582 start and end, P155 and P156 for sequence, P17 country and P664 organizer. Lineups and performances get little guidance beyond P13360 presented works — [Wikidata Cultural events data structure](https://www.wikidata.org/wiki/Wikidata:WikiProject_Cultural_events/Data_structure)

### Inferences
- For Encore, Wikidata can supply the edition skeleton (name, year, dates, series) under an open licence, and JamBase the lineup by day. Neither supplies stages or set times.
- Historical festivals on JamBase need the Pro tier ($1,800 a month), since the free tier only sees 6 months ahead. For a diary app that logs the past, the free tier is close to useless.

### Gaps
- Ticketmaster festival representation (one event per day, per pass, or per edition) was not confirmed from docs.
- Songkick's festival object fields and current fee were not visible.
- JamBase's developer and commercial terms on caching and display were not read.

## Festival apps and official sites. Reusable formats

### Takeaway
Festival app vendors hold the best timetables (day, stage, times, often days ahead) but publish them to the festival, not the public. No vendor offers a public iCal or JSON feed. Hobbyists get the data by intercepting app traffic or copying app databases, which is unsuitable for a product.

### Cited Findings
- Appmiral takes timetables from planning software by API or an XML importer, and offers festivals an API to pull performance and stage data into their own website — [Appmiral blog, undated, site unreachable 7 Dec 2026](https://blog.appmiral.com/synchronise-your-website-with-your-festival-app); [Appmiral help, schedule vs lineup](https://help.appmiral.com/schedule-vs-lineup)
- CM.com's event app polls two JSON endpoints, stages and artists with nested performances, every 15 minutes, to import Appmiral timetables — [CM.com knowledge center, Appmiral importer](https://knowledgecenter.cm.com/knowledge-center/mobile-event-app/technical-info/data-importers/appmiral-timetable-v3-vendor-importer)
- Aloompa's CMS report lists event titles with how many users saved each. It is analytics, not a feed — [Aloompa knowledge base](https://support.aloompa.com/article/397-app-reports-and-analytics)
- **Developers report.** Appmiral data was pulled using a session key captured with "a MITM proxy tool like Charles Proxy". GreenCopper/Aloompa data by copying the app's SQLite database from a Mac. Woov is also supported. Festivals named are Shambhala, Lightning in a Bottle and Bass Coast — [porkcharsui/clashfinder](https://github.com/porkcharsui/clashfinder)
- **Developers report (Nov 2026).** "No public API was found" for the Download, Slam Dunk and Bloodstock apps. Download's artist pages are static HTML, Slam Dunk's lineup is images only, and Bloodstock's terms forbid "compiling databases" — [festival-playlist-maker issue #1](https://github.com/gigosaurus/festival-playlist-maker/issues/1)
- **Developers report (Oct 2026).** A timetable project plans to check which Paris festivals use Appmiral, Woov or GreenCopper/Aloompa and keep a hand list of sites for the rest — [Axl-Lvy/TimeTabler issue #17, opened 29 Oct 2026](https://github.com/Axl-Lvy/TimeTabler/issues/17)

### Inferences
- A partnership with a vendor such as Appmiral (which already has a festival-facing API) is the most realistic path to official set times at scale. Festival by festival it needs each organiser's consent.
- Official sites differ too much (HTML, images, terms banning databases) to scrape reliably.

### Gaps
- No vendor documentation for third-party (non-festival) API access was found.
- No festival found publishing an official iCal or JSON schedule for the public.

## Coverage, free tiers and rights in one view

### Takeaway
Only MusicBrainz and Wikidata are free and open for a commercial app. Everything that holds lineups or setlists (setlist.fm, JamBase, Songkick, Bandsintown, Clashfinder) needs paid access, a partnership or the owner's permission once Encore makes money.

### Cited Findings
- setlist.fm free for non-commercial only, short-term caching, attribution — [setlist.fm terms, 2019, pre-2025](https://www.setlist.fm/help/terms)
- JamBase free tier non-commercial, 1,000 calls a month, attribution always — [JamBase pricing](https://data.jambase.com/pricing)
- Ticketmaster free with 5,000 calls a day, limited caching, global coverage — [Ticketmaster getting started](https://developer.ticketmaster.com/products-and-docs/apis/getting-started/); [Ticketmaster terms, 2023, pre-2025](https://developer.ticketmaster.com/support/terms-of-use/)
- Songkick paid partnership only, Bandsintown artists only — [Songkick developer](https://www.songkick.com/developer); [Bandsintown help](https://help.artists.bandsintown.com/en/articles/3372745-can-i-have-access-to-the-api-and-an-app-id-if-i-m-not-an-artist)
- Clashfinder signed API and no published terms — [Clashfinder API page](https://clashfinder.com/pages/api/)

### Inferences
- Clashfinder's festival list (Glastonbury, Reading, Leeds, Coachella) and setlist.fm's (British Summer Time, Good Things, SXSW) both suggest strong UK, US and Australian coverage. Europe beyond the UK was not measured.

### Gaps
- No source gave festival coverage counts by country for any provider.

## How existing apps handle festivals with hundreds of sets

### Takeaway
Diary apps either log the festival as one entry and let people tick the sets they saw, or treat each set as its own show. Lineups mostly come from setlist.fm or the user typing them in, and none of the apps found claim to import set times.

### Cited Findings
- Concerts Remembered's Festival Mode lets a person build their lineup by pulling "available lineup data from setlist.fm" or adding artists by hand, then mark which acts they saw, assign days and stages, reorder and rate them. Seen acts become full tracked sets with photos, notes and ratings. A recap poster in lineup-grid style is part of Pro at $5.99 a month or $29.99 a year. Set times are not mentioned. Page footer 2026 — [Concerts Remembered Festival Mode](https://concertsremembered.com/pages/festival-mode)
- Radar's approach is to log the festival, then tick the sets you saw — [Radar](https://joinradar.co.uk/)
- Gigvault logs openers, support acts and festival sets as their own shows that count separately in stats — [Gigvault festival tracker](https://gigvault.app/festival-tracker)
- Mosh lets people log a whole festival weekend as a single entry — [Mosh](https://www.mosh.live/)
- These descriptions come from each app's own marketing pages, not independent review — [Gigvault blog, 2026](https://gigvault.app/blog/best-apps-to-track-concerts)

### Inferences
- The pattern that fits Encore is an edition entry with a list of sets, where the person ticks what they saw and rates each. A pre-filled lineup saves typing, and user editing fills the gaps any source leaves.

### Gaps
- No account found of how Letterboxd-style apps rank or rate a festival as a whole against its sets.
- How Concert Archives handles festivals was not found.
