# Concert data sources for Encore

Research date 7 December 2026. Every source carries the date it shows, or "undated" when the page shows none. Anything dated before 2025 is flagged as possibly stale. "Terms say" means the provider's own legal or developer text. "Reported" means third-party directories, forums or press.

## setlist.fm API

### Takeaway
setlist.fm is the only large source of per-night setlists, but its free key is for non-commercial apps only, its terms forbid keeping copies beyond short caching and forbid use in a product that competes with setlist.fm, and the API is read only. A Letterboxd-style concert diary that logs attended shows and setlists overlaps directly with what setlist.fm itself offers (users mark attendance on setlist.fm), so Encore would need a commercial agreement before shipping anything that makes money or stores setlists.

### Cited Findings
- The API holds setlists plus artists, cities, countries, venues, users and tours. Every setlist has an ID and each edit creates a new version ID. All documented endpoints are GET, so there is no documented way to submit a setlist back ([setlist.fm API docs, undated](https://api.setlist.fm/docs/1.0/index.html)).
- A key comes from an application form at setlist.fm/settings/api after making a free setlist.fm account, and is sent in the `x-api-key` header. Responses are XML by default or JSON on request ([setlist.fm API docs, undated](https://api.setlist.fm/docs/1.0/index.html)).
- Terms say "You are permitted to use the API solely for non-commercial purposes" and "If the primary purpose of your application is to derive revenue, it is considered commercial." Commercial users are told to contact setlist.fm ([setlist.fm API Terms of Use, last updated 14 Oct 2019, possibly stale](https://www.setlist.fm/help/api-terms)).
- Terms forbid using the API "in a product or service that competes with products or services offered by the Site" ([setlist.fm API Terms, 14 Oct 2019](https://www.setlist.fm/help/api-terms)).
- Terms forbid retaining "any copies of the Setlist.fm data, except for the purposes of retaining cached information for short periods", and require "direct server calls to the API for the Setlist.fm data" ([setlist.fm API Terms, 14 Oct 2019](https://www.setlist.fm/help/api-terms)).
- Attribution is required "wherever Setlist.fm data is used", using the attribution link in each API response, with no nofollow on links ([setlist.fm API Terms, 14 Oct 2019](https://www.setlist.fm/help/api-terms)).
- Terms reserve the right to limit call rates and to "implement a fee and payment terms for use of the API at any time". No numeric limit is published ([setlist.fm API Terms, 14 Oct 2019](https://www.setlist.fm/help/api-terms)).
- The terms text does not mention a Creative Commons licence. It says the content is owned by setlist.fm or its licensors and grants a "limited, conditional, no-cost, non-exclusive, non-transferable, non-sub-licensable license" ([setlist.fm API Terms, 14 Oct 2019](https://www.setlist.fm/help/api-terms)).
- Reported limits for a standard key are about 2 requests a second and 1,440 a day, with higher limits granted on request for non-commercial projects. These figures are unofficial, and one open-source client says setlist.fm does not publish its limits ([apis.io setlist.fm plans, undated](https://apis.io/plans/setlistfm/setlistfm-plans-pricing/); [setlistfm-ts README, undated](https://unpkg.com/setlistfm-ts@0.5.0/README.md)).
- setlist.fm artists come from MusicBrainz ("we strongly rely on the musicbrainz.org database"), and an artist must exist on MusicBrainz before it can be imported. So setlist.fm artist records carry MusicBrainz artist IDs (MBIDs) ([setlist.fm FAQ, undated](https://www.setlist.fm/faq)).
- Future events exist in setlist.fm but are hidden from search by default. Users can add upcoming shows and mark attendance, and songs can only be added after the show. Setlists are user-submitted by free accounts, with sources and moderators ([setlist.fm FAQ, undated](https://www.setlist.fm/faq)).

### Inferences
- Encore's core loop (log a show you attended, see its setlist) is a feature setlist.fm already offers through "mark attendance", so the competing-products clause is a real risk even for a free app, not a technicality.
- Because storage beyond short caching is forbidden, a diary entry could hold the setlist.fm setlist ID and fetch the songs live each time, rather than copying the setlist into Encore's database. That still needs the non-commercial condition to hold.
- Getting songs into Encore without setlist.fm means either a commercial deal, MusicBrainz event setlists (thin coverage, see below), or letting Encore users type their own.

### Gaps
- Coverage by country. setlist.fm's FAQ and statistics pages found give no total setlist count or per-country breakdown, so this could not be answered.
- Ownership. One search summary said setlist.fm is owned by Live Nation through Ticketmaster, but I did not read a primary source confirming it, so treat it as unverified.
- Commercial pricing is not published anywhere I found. Developer forum reports of commercial rejections were not found in the time available.

## MusicBrainz (events, artists, venues)

### Takeaway
MusicBrainz is the free, commercially usable backbone for identity. Artists, places (venues) and events are all CC0 core data, and its artist IDs are what setlist.fm and JamBase key on. Its event data is small (about 117,000 events as of May 2026), so it cannot supply most concerts on its own.

### Cited Findings
- Core data, including Areas, Artists, Events, Places, Recordings, Series and Works, is CC0. Event core data is "Name, aliases, type, begin and end dates, time, setlist" plus MBID ([MusicBrainz Database docs, undated](https://musicbrainz.org/doc/MusicBrainz_Database)).
- Supplementary data (annotations, tags including genres, ratings, statistics, edit history) is CC BY-NC-SA 3.0, non-commercial only. Live Data Feed replication packets are CC BY-NC-SA 3.0, and contributors grant the MetaBrainz Foundation the right to license data for commercial use ([MusicBrainz Data License, undated](https://musicbrainz.org/doc/About/Data_License)).
- Rate limits are about 1 request a second per IP address unless agreed otherwise, about 300 a second globally, and every request needs a User-Agent with contact details. Over-limit requests get HTTP 503 ([MusicBrainz Rate Limiting, undated](https://musicbrainz.org/doc/MusicBrainz_API/Rate_Limiting)).
- Event counts are 79,120 on the official stats page (last updated 19 April 2024, possibly stale), 98,899 in a mirror dated 19 May 2025, and 116,885 in a mirror dated 11 May 2026, of which 77,840 (66.6%) are concerts and 29,545 (25.3%) festivals ([musicbrainz.org statistics, 2024-04-19](https://musicbrainz.org/statistics/genres); [mb.videolan.org mirror](https://mb.videolan.org/statistics); [brainz.musichoarders.xyz mirror](https://brainz.musichoarders.xyz/statistics)). Mirror figures are third-party snapshots, not the live site.
- MusicBrainz event setlists use a line format where `@` marks an artist, `*` a work or song and `#` extra info ([MusicBrainz docs, how to add an event setlist](https://musicbrainz-docs-development.readthedocs.io/en/latest/how-tos/add_event_setlist.html)).

### Inferences
- Encore can download MusicBrainz artists, places and events and store them forever, even in a paid product, because they are CC0. Genres and tags are the exception, being non-commercial.
- About 78,000 concerts across all of history is a small fraction of what setlist.fm or JamBase hold, so MusicBrainz events are a supplement, not the main source. Self-hosting a MusicBrainz mirror avoids the one-request-a-second limit.

### Gaps
- How many MusicBrainz events carry a setlist, and coverage by country, were not found.

## Upcoming dates (Bandsintown, Songkick, Ticketmaster, SeatGeek, JamBase, Eventbrite)

### Takeaway
For a free start, Ticketmaster Discovery is the only open, self-serve source of upcoming concerts with global coverage, at 5,000 calls a day, but its terms forbid deriving revenue from the API without a separate deal. Bandsintown is for artists and approved partners only, Songkick has not let new developers in for years, Eventbrite closed public search in 2019 to 2020, JamBase is paid after a 14-day trial, and SeatGeek offers a free key but its terms could not be read.

### Cited Findings

Bandsintown
- API access is "limited to artists and anyone working on their behalf". Other developers must email API@bandsintown.com with their situation and traffic projections for review by business development, and student or educational requests are not accepted ([Bandsintown help, 11 Oct 2024, possibly stale](http://help.artists.bandsintown.com/en/articles/3372745-can-i-have-access-to-the-api-and-an-api-key-if-i-m-not-an-artist)).
- The artist API uses an `app_id`, which terms describe as personal and not shareable or sublicensable. A separate Partner Search API lives at search.bandsintown.com with an `x-api-key` header ([Bandsintown Data Applications Terms, undated, page refused automated fetch, summarised from search](https://corp.bandsintown.com/data-applications-terms); [Bandsintown Partner Search API](https://artists.bandsintown.com/support/partner-search-api)).

Songkick
- A December 2022 developer post reports applications closed even after six months of waiting ([r/webdev thread, Aug to Dec 2022, possibly stale](https://axebps-redlib.hf.space/r/webdev/comments/wtahj0/anyone_currently_developing_with_the_songkick_api)). A petition claims Songkick asks $500 a month or more for new apps, including hobby and student ones, which is unverified ([Change.org petition, undated](https://www.change.org/p/grant-the-songkick-export2excel-app-access-to-the-songkick-database-again)). The developer forum is the Songkick API Google Group ([Google Groups](https://groups.google.com/g/songkick-api)).
- No official Songkick page confirming current status was found.

Ticketmaster Discovery API
- Free self-serve key with 5,000 calls a day and 5 requests a second by default, raised case by case. Over-quota calls return 429. "Event coverage is global" across Ticketmaster, TicketWeb, Universe, FrontGate and Ticketmaster Resale ([Ticketmaster Getting Started, undated](https://developer.ticketmaster.com/products-and-docs/apis/getting-started/)).
- Terms forbid using the API to "derive revenues from the use or provision of the Ticketmaster API", allow caching Event Content only "for reasonable periods in order to provide the service you are providing", require removal within 24 hours on request, and forbid apps that replicate "the unique essential user experience of Ticketmaster.com" ([Ticketmaster General Terms of Use, last updated 27 Jun 2023, possibly stale](https://developer.ticketmaster.com/support/terms-of-use/)).

SeatGeek
- The Platform API at api.seatgeek.com/2 covers events, performers and venues, authenticated with a `client_id` from a free developer account ([SeatGeek platform docs, undated](https://platform.seatgeek.com)).
- Reported limit is 1,000 requests an hour per `client_id` on the free tier, unverified against SeatGeek's docs ([Jentic SeatGeek page, undated](https://jentic.com/apis/seatgeek.com/seatgeek)).
- SeatGeek publishes API/SDK terms covering marks and attribution, but the page refused automated fetching, so its commercial and storage clauses were not read ([SeatGeek API/SDK Terms](https://seatgeek.com/api-terms)).

JamBase
- Data covers concerts, festivals, artists, venues and livestreams, 25+ years of history, 5M+ performances, 616K+ artists, 91K+ venues and 20K+ festivals from 60+ ingest partners. Setlists are not mentioned ([JamBase agents.md, undated](https://data.jambase.com/agents.md)).
- A 14-day trial needs no card. Paid tiers are Developer, Startup, Pro, Pro+ and Enterprise. Pro example limits are 18,000 an hour and 600 a minute ([JamBase agents.md](https://data.jambase.com/agents.md)). JamBase's calculator lists Developer at $450 a month ([JamBase pricing calculator, undated](https://data.jambase.com/pricing/calculator)). A directory reports a free non-commercial plan of 1,000 calls a month, which conflicts with JamBase's own trial-only wording ([apis.io JamBase plans, undated](https://apis.io/plans/jambase/jambase-plans-pricing/)).
- Display requires a visible "Powered by JamBase" or "Concert data by JamBase" credit linked to jambase.com, and each event links to its ticket link or JamBase page. Images belong to third parties and should be cached and refreshed. Deleted or merged records arrive as tombstones ([JamBase agents.md](https://data.jambase.com/agents.md)).
- Records can be looked up by Spotify, Ticketmaster, MusicBrainz or SeatGeek IDs on every plan. Returning third-party IDs in responses needs Startup or above, or the trial. Country filters use ISO codes, and country coverage is "ask support" ([JamBase agents.md](https://data.jambase.com/agents.md)).

Eventbrite
- Public event search (`/v3/events/search/`) was shut down. Forum posts give 12 December 2019, and a GitHub issue gives 20 February 2020 for whitelisted creators ([Eventbrite API group, 2019, possibly stale](https://groups.google.com/g/eventbrite-api/c/FT2MsDswdrA); [Automattic/eventbrite-api issue 83](https://github.com/Automattic/eventbrite-api/issues/83)).
- The API now centres on an organisation's own events, with public events only through a distribution partner programme ([Eventbrite platform changelog, undated](https://amp.eventbrite.es/platform/docs/changelog)). Developers report the search endpoint still returning 404 in 2025 ([Eventbrite API group, 2025](https://groups.google.com/g/eventbrite-api/c/NxLHqrcuuJQ)).

### Inferences
- A free prototype of "follow an artist, get alerted when they play nearby" can be built on Ticketmaster Discovery, but only for shows ticketed through Ticketmaster's platforms, and a revenue-making Encore would need a separate agreement.
- JamBase is the cleanest paid option because it is built for resale to apps, merges many ticketing sources and crosswalks IDs. Its $450 a month entry price is the realistic cost of upcoming dates done properly.
- Bandsintown is worth an email to its partnerships team, since it is the source artists themselves maintain, but there is no self-serve path.

### Gaps
- Bandsintown's own Data Application Terms page and SeatGeek's terms both refused automated fetching, so storage, display and commercial clauses for those two were not confirmed.
- Ticketmaster's Partner API terms and branding guide were not read. Whether Ticketmaster offers a revenue-permitting tier for consumer apps without ticket sales was not found.
- Country coverage for Bandsintown, SeatGeek and JamBase was not stated in any source read.

## Other sources worth knowing

### Takeaway
Spotify artist IDs are useful for matching and for "artists you listen to", but Spotify narrowed API access sharply in 2025 and 2026. Last.fm, Apple Music and Concert Archives were not researched to the same depth.

### Cited Findings
- From 15 May 2025 Spotify reserves extended Web API access for "established, scalable, and impactful use cases" ([Spotify developer blog, 15 Apr 2025](https://developer.spotify.com/blog/2025-04-15-updating-the-criteria-for-web-api-extended-access)). Spotify's forum says only organisations, not individuals, may apply from that date ([Spotify community thread](https://community.spotify.com/t5/Spotify-for-Developers/Updating-the-Criteria-for-Web-API-Extended-Access/m-p/6967558/highlight/true)).
- TechCrunch reported a 250,000 monthly active user bar and a registered business for extended quota, and in February 2026 that development mode now needs the owner to have Premium and caps test users ([TechCrunch, 6 Feb 2026](https://techcrunch.com/2026/02/06/spotify-changes-developer-mode-api-to-require-premium-accounts-limits-test-users/); [Spotify quota modes docs](https://developer.spotify.com/documentation/web-api/concepts/quota-modes)). The 250,000 figure was not confirmed in Spotify's own docs.
- Last.fm has its own API terms of service ([Last.fm API ToS](https://www.last.fm/api/tos)), not read in this pass.

### Inferences
- Spotify suits an early Encore for reading the user's own top artists under development mode with few users, but a public launch would sit in a 25-user cap until Encore reaches extended access.

### Gaps
- Last.fm API terms, Apple Music API (MusicKit) terms, Concert Archives and other setlist sites were not researched for lack of time. They need their own pass.

## Matching the same concert across sources

### Takeaway
Match artists by MusicBrainz artist ID first, since setlist.fm imports artists from MusicBrainz and JamBase accepts MBIDs, Spotify IDs, Ticketmaster IDs and SeatGeek IDs. No shared ID exists for a single concert, so a show is matched by artist ID plus local date plus venue.

### Cited Findings
- setlist.fm artists must exist on MusicBrainz before import, so they carry MBIDs ([setlist.fm FAQ](https://www.setlist.fm/faq)).
- JamBase looks up records by Spotify, Ticketmaster, MusicBrainz and SeatGeek IDs on every plan ([JamBase agents.md](https://data.jambase.com/agents.md)).
- MusicBrainz events, artists and places each have an MBID and are CC0 ([MusicBrainz Database docs](https://musicbrainz.org/doc/MusicBrainz_Database)).

### Inferences
- A practical key for one concert is MusicBrainz artist ID, the date in the venue's own time zone, and the venue matched by name and city, since venue IDs differ per source. Festivals and multi-night runs at one venue need the date and set time, not the venue alone.
- Storing only IDs and dates (facts) for setlist.fm data, and fetching setlists live, is the pattern most compatible with its no-retention clause.

### Gaps
- Whether setlist.fm venue IDs map to MusicBrainz place IDs was not found. Whether Ticketmaster or Bandsintown expose MBIDs was not found.
