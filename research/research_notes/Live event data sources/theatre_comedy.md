# Theatre and stand-up comedy data sources for Encore

Research date 7 December 2026. Each finding carries the date of its source where one was visible. Anything dated before 2025 is flagged "(pre-2025)". "Terms say" means the provider's own published terms. "In practice" means forum posts, third-party summaries or press.

## Theatre. Which sources hold the production, venue, date and the cast on a given night, and on what terms?

### Takeaway
No theatre source found offers a free, open API with nightly casts. IBDB is the authoritative Broadway record (production, venue, opening and closing dates, credited cast and replacements) but is copyright of the Broadway League with no public API and reuse capped at small excerpts. Playbill's new At This Playbill site (wider rollout January 2026) is the first structured per-performance record of understudies, but only for participating Broadway shows, with no API. Theatricalia is the only genuinely open (ODbL) theatre database, UK-leaning and crowd-sourced, with no API. BroadwayWorld's My Shows app already does "who did you see that night", which makes it Encore's closest competitor rather than a data source.

### Cited Findings

**IBDB (Internet Broadway Database, Broadway League)**
- IBDB content is "copyright © 2001-2026 The Broadway League, Inc." unless otherwise indicated. Short excerpts are allowed with attribution and a link back to IBDB.com, limited to small subsets of under 20 names or titles. Terms say. — [IBDB copyright page, via search snippet, 2026](https://ibdb.com/copyright) (the page itself returned 403 to a direct fetch, so this rests on the search snippet)
- The database is run by the Broadway League's Research Department and was developed partly with a grant from a fund administered by Theatre Development Fund and the Broadway League. — [IBDB FAQ / disclaimer via search, 2026](https://ibdb.com/faq)
- The League gives no warranty of accuracy and reserves the right to alter or delete data at any time. — [IBDB disclaimer](https://ibdb.com/disclaimer)
- No IBDB API, bulk download or commercial data licensing programme turned up in searches. The only route found is contacting the Broadway League. — [IBDB policies](https://www.ibdb.com/policies); [Broadway League research page](https://dev.broadwayleague.com/research/ibdb)
- Coverage is Broadway only (with a history going back to the 18th century per the Wikipedia article on IBDB). — [Wikipedia, Internet Broadway Database](https://en.wikipedia.org/wiki/Internet_Broadway_Database)

**Playbill and At This Playbill (nightly understudies)**
- Playbill launched At This Playbill, a site listing the standbys, alternates and understudies for each performance. Entries go live at AtThisPlaybill.com/[show] "up to an hour before showtime" and mid-show switches are posted after the performance. Stage managers of participating shows supply the data. It soft-launched with three shows in 2025 and widened on 27 January 2026. — [Playbill, 27 Jan 2026](https://playbill.com/article/playbill-launches-at-this-playbill-to-credit-understudies-standbys-alternates)
- Shows active at the January 2026 announcement were Buena Vista Social Club, Chess, Hadestown, MJ, Moulin Rouge!, Oh, Mary!, Operation Mincemeat, Stranger Things: The First Shadow and Wicked, with & Juliet and Chicago joining 2 February and The Great Gatsby and Maybe Happy Ending later in February 2026. — [Playbill, 27 Jan 2026](https://playbill.com/article/playbill-launches-at-this-playbill-to-credit-understudies-standbys-alternates)
- Under the new Actors' Equity contract, QR-linked cast change entries must stay displayed for 30 days. The article does not say whether older performances stay online after that. — [Playbill, 27 Jan 2026](https://playbill.com/article/playbill-launches-at-this-playbill-to-credit-understudies-standbys-alternates)
- No API or data access is mentioned. — [Playbill, 27 Jan 2026](https://playbill.com/article/playbill-launches-at-this-playbill-to-credit-understudies-standbys-alternates)
- In practice, a BroadwayWorld forum thread from February 2026 reports that big long-runners such as Aladdin, The Lion King, Hamilton and The Book of Mormon were not using the QR code. — [BroadwayWorld forum, "The Death of the Understudy Slip"](https://forum.broadwayworld.com/thread/The-Death-of-the-Understudy-Slip/4)
- Fans describe the traditional source as the paper "at this performance" slip, plus lobby signs and pre-show announcements, none of which leave a structured record. Forum posts say Equity requires two of these methods. This is forum testimony, not a primary source. — [BroadwayWorld forum, Equity rules on understudy notification](https://forum.broadwayworld.com/thread/Equity-rules-on-understudy-notification)
- Broadway.com's own FAQ addresses "how can I find out if a specific actor is performing on a given date", which signals there is no central lookup. — [Broadway.com FAQ](https://www.broadway.com/faq/1/broadway-show-info/143/how-can-i-find-out-if-a-specific-actor-is-performing-on-a-given-date/)

**BroadwayWorld (My Shows, a competitor more than a source)**
- BroadwayWorld launched My Shows in September 2025 to log every production attended across Broadway, the West End and tours. — [BroadwayWorld, 2 Sep 2025](https://www.broadwayworld.com/article/BroadwayWorld-Launches-My-Shows-A-New-Way-to-Track-and-Share-Your-Theatre-Journey-20250902)
- My Shows moved into the main BroadwayWorld app in April 2026. — [BroadwayWorld, 13 Apr 2026](https://broadwayworld.com/article/BroadwayWorld-My-Shows-is-Now-Part-of-the-New-Improved-App-20260413)
- An October 2026 update added "Who did you see?", which lists the cast by role with headshots and "knows who was in each part on the date you attended". Users tap a role to swap in the standby, understudy or alternate they actually saw. The article does not say where the dated cast data comes from or how far back it goes, and mentions no API. — [BroadwayWorld, 13 Oct 2026](https://www.broadwayworld.com/article/BroadwayWorlds-My-Shows-Adds-Android-New-Challenges-Cast-Tracking-More-20261013)
- No BroadwayWorld public API or data licence turned up.

**Other theatre diary apps (for context on how competitors get data)**
- Mezzanine is a diary app for logging theatre visits whose crowd-sourced reports can cover replacement casts. — [App Store, Mezzanine](https://apps.apple.com/us/app/-/id1441959317); [LMDA review](https://lmda.org/?p=2560) (review date not confirmed)
- Theatregoer offers stats, ratings and spreadsheet import, with no sign of per-role cast tracking. — [App Store UK, Theatregoer](https://apps.apple.com/gb/app/theatregoer-theatre-tracker/id1540656306)
- Curtain Call: Moments records cast and performers for each logged performance. — [App Store, Curtain Call: Moments](https://apps.apple.com/us/app/id6758278942)
- A 2025 roundup describes the Playbill app as letting users log what they have seen and note cast changes. — [Stage and Cinema, 23 Aug 2025](https://stageandcinema.com/2025/08/23/best-apps-sites-theatre/)

**Theatricalia (UK-leaning, open data)**
- Terms say user-created content and content from other open datasets is under the Open Database Licence, factual content in those parts is under the Database Contents Licence, and copyright material such as photos stays with its holder. — [Theatricalia About page, undated](https://www.theatricalia.com/about)
- Seed data includes every Royal Shakespeare Company production since 1879, Birmingham Rep productions up to 1971 and the University of Bristol Theatre Archive. National Theatre archive data was added and later removed. — [Theatricalia About page, undated](https://www.theatricalia.com/about); [Theatricalia National Theatre post, 2010 (pre-2025)](https://theatricalia.com/publicity/2010/march/national-theatre)
- Users add productions after signing in and flag unsuitable content with a "Something unsuitable?" link. Bugs go to GitHub. The page gives no detail on moderation. — [Theatricalia About page](https://www.theatricalia.com/about)
- The author says offering data through an API "still needs to be finished", and a DataHub listing says there is no API or raw download. That listing is likely old. The site's source code is open on GitHub. — [Theatricalia About page](https://www.theatricalia.com/about); [DataHub listing (undated, likely pre-2025)](https://datahub.prod.datopian.com/dataset/theatricalia); [GitHub dracos/Theatricalia](https://github.com/dracos/Theatricalia)

**Official London Theatre (Society of London Theatre)**
- Official London Theatre is SOLT's own ticketing and listings platform. No public developer API or data feed turned up. — [Official London Theatre shows](https://officiallondontheatre.com/shows/); [Official London Theatre llms.txt](https://officiallondontheatre.com/llms.txt)
- The nearest API found is London Theatre Direct's Inventory API (a separate ticket seller), with venue, event and performance endpoints behind an API key and performance queries limited to windows under two months. It is aimed at selling tickets for upcoming shows, not history. — [London Theatre Direct developer portal, performances](https://developer.londontheatredirect.com/documentation/api/inventory-api/performances)

**Wikidata**
- WikiProject Performing arts models productions with the class "performing arts production" (Q43099500), covering theatre, dance, cabaret and music. A grant report notes inconsistent use of classes and properties across performing arts items. — [Wikidata WikiProject Performing arts](https://www.wikidata.org/wiki/Wikidata:WikiProject_Performing_arts); [Meta grant page, Modelling and Populating Performing Arts Data in Wikidata (pre-2025)](https://meta.wikimedia.org/wiki/Grants:Project/Fjjulien/Modelling_and_Populating_Performing_Arts_Data_in_Wikidata)
- Wikidata content is CC0 (general Wikidata licence, from background knowledge, not re-checked in this session).

### Inferences
- For Broadway, the realistic free path is to build Encore's own production records (show, theatre, dates) and link out to IBDB, rather than copy IBDB, since its terms allow only under 20 names or titles per use.
- Nightly cast with understudies has no reusable source. At This Playbill shows it for some Broadway shows on the day, but without an API, without the biggest long-runners, and possibly only for 30 days. Encore would most likely let the user pick who they saw from the credited company plus understudies, as BroadwayWorld now does, and keep that as user-contributed data.
- Theatricalia is the only database whose licence clearly allows reuse in a commercial app, under ODbL share-alike terms, but there is no API so it would mean scraping or asking the author for a dump.
- BroadwayWorld's "Who did you see?" overlaps Encore's core idea for theatre and launched in October 2026.

### Gaps
- Could not load IBDB's copyright page directly (403). The 20-name limit comes from a search snippet.
- No source said whether At This Playbill keeps performances older than 30 days or plans an API.
- Could not find how BroadwayWorld sources its per-date cast data.
- Did not find regional US theatre, Off-Broadway (Lortel Archives), UK touring or non-US/UK databases in this session. Lortel Archives for Off-Broadway and AusStage for Australia are known to exist but were not checked.
- No Wikidata count of how many productions, performances or casts are recorded.

## Comedy. Is there any structured catalogue of comedy tours and dates?

### Takeaway
No dedicated open catalogue of comedy tours exists. Upcoming comedy dates appear in the general ticketing and discovery APIs (Ticketmaster Discovery, SeatGeek, Bandsintown) but those are built for selling upcoming tickets, gate access, limit caching, and do not record openers. Eventbrite closed public search in 2020 and Songkick has stopped approving API keys. Comedy-specific apps are small and city-bound.

### Cited Findings

**Ticketmaster and Live Nation**
- Ticketmaster's general API terms (last updated 27 June 2023, pre-2025) allow caching Event Content only "for reasonable periods in order to provide the service", require removing content within 24 hours on request, ban selling or sublicensing the API, ban apps that replicate Ticketmaster.com, and allow rate limiting of calls not tied to user actions. Terms say. — [Ticketmaster developer terms, 27 Jun 2023 (pre-2025)](https://developer.ticketmaster.com/support/terms-of-use/)
- The Discovery API hides TBA, TBD and test events by default and supports paging only up to the 1,000th result. Nothing found says it returns past events. — [Ticketmaster Discovery API v2 docs](https://developer.ticketmaster.com/products-and-docs/apis/discovery-api/v2)
- Live Nation has a consumer comedy section listing upcoming comedy shows by area. No separate Live Nation API found. — [Live Nation comedy](https://www.livenation.com/feature/comedy)

**SeatGeek**
- SeatGeek's API/SDK Terms were last updated 17 March 2025. The full text could not be fetched (403). — [SeatGeek API terms](https://seatgeek.com/api-terms)
- The Platform API exposes /events, /performers and /venues and describes its data as live events including concerts, sports and theatre. Comedy is not named, and a third-party summary says it returns events whose tickets are on sale, which suggests upcoming only. — [SeatGeek Platform docs](https://platform.seatgeek.com); [Educative course summary](https://www.educative.io/courses/performing-event-searches-with-the-seatgeek-api-in-javascript/events)

**Bandsintown**
- Bandsintown lists comedy as a genre with city pages of comedy dates. — [Bandsintown Brooklyn comedy](https://www.bandsintown.com/c/brooklyn--ny/all-dates/genre/comedy)
- Terms say API use needs app IDs issued by Bandsintown that are personal to the holder. The artist API key is tied to a single artist unless Bandsintown authorises otherwise, and it is meant for an artist showing their own dates. — [Bandsintown Data Application Terms](https://corp.bandsintown.com/data-applications-terms); [Bandsintown help, What is the API](https://help.artists.bandsintown.com/en/articles/7053475-what-is-the-bandsintown-api)
- The Partner Search API rules say do not share or modify content and do not scrape. Contact is api@bandsintown.com. — [Bandsintown Partner Search API](https://artists.bandsintown.com/support/partner-search-api)
- In practice, a third-party directory says access needs written consent from Bandsintown. — [Public APIs listing](https://publicapis.dev/resource/bandsintown/4v0xhe3e)
- Spotify switched its concert listings from Songkick to Bandsintown, showing Bandsintown's current position as the music discovery partner of choice. — [Music Business Worldwide](https://www.musicbusinessworldwide.com/spotify-integrates-bandsintown-listings-as-its-songkick-partnership-comes-to-an-end1)

**Songkick**
- Songkick is reported to no longer approve API requests (no date or official notice cited), and a petition says it asks $500 a month or more even for student and hobby apps. Treat both as in practice reports. — [Wikipedia, Songkick](https://en.wikipedia.org/wiki/Songkick); [change.org petition](https://www.change.org/p/grant-the-songkick-export2excel-app-access-to-the-songkick-database-again)
- Suno acquired Songkick, previously owned by Warner Music Group, in November 2025. — [Paste Magazine](https://www.pastemagazine.com/music/songkick/suno-acquires-songkick-data)

**Eventbrite**
- Eventbrite shut its public Event Search API, denying requests after 20 February 2020 (pre-2025). The API now returns only an organisation's own events, an event by ID or a venue's events. 2025 forum replies confirm it still does not work for public search. — [Eventbrite API group, shutdown notice (pre-2025)](https://groups.google.com/g/eventbrite-api/c/FT2MsDswdrA); [Eventbrite API group, public events 404](https://groups.google.com/g/eventbrite-api/c/NxLHqrcuuJQ)

**DICE**
- No public DICE API documentation turned up.

**How comedy apps list dates**
- Jester catalogues 900+ comedians, lets users follow comedians and track what they have seen, and maps comedy clubs. — [App Store, Jester](https://apps.apple.com/us/app/-/id6476446043)
- Humor.Me filters shows by comedian, date and price, but its version 1.0 tracks only a few New York City venues. — [App Store, Humor.Me](https://apps.apple.com/us/app/humor-me/id6475552798)
- Tonight NYC covers New York venues and alerts users an hour before a show with a favourite comedian. Austin Comedy and Break A Leg Comedy (Chicago open mics) are also city-only. — [App Store, Tonight NYC](https://apps.apple.com/app/id6763027650); [App Store, Austin Comedy](https://apps.apple.com/mx/app/austin-comedy/id6736994116); [App Store, Break A Leg Comedy](https://apps.apple.com/us/app/id6761667791)
- Comedy Grind maps nearby shows, and one reviewer calls its upcoming show data incomplete. — [App Store, Comedy Grind](https://apps.apple.com/be/app/comedy-grind/id1331332697)

### Inferences
- The city-only scope of comedy apps suggests each one gathers club line-ups itself, venue by venue, since no shared catalogue exists. None says where its data comes from.
- Openers are the weakest field. Ticketing listings usually name the headliner, and nothing found records support acts in a structured way.
- Ticketmaster's "reasonable period" caching rule and ban on replicating its experience make it a poor base for a permanent diary. It can suggest an upcoming or recent show to log, after which Encore would store its own record of the user's event.

### Gaps
- Could not read SeatGeek's or Bandsintown's full terms (both returned 403). Caching and commercial-use clauses are unconfirmed.
- Did not test whether Ticketmaster, SeatGeek or Bandsintown return past events with a past date range.
- No source found for how Jester or Humor.Me get their data.
- DICE, Seated (a tour ticketing tool many comedians use) and comedy club booking systems were not covered.

## Coverage by country and how far back the history goes

### Takeaway
Broadway history is deep (IBDB) but locked behind its terms. UK history is patchy and open only through Theatricalia's crowd-sourced records seeded from RSC and regional archives. Ticketing APIs for both theatre and comedy look forward and give little or no past data, so years-old shows will mostly need user entry.

### Cited Findings
- IBDB covers Broadway productions back to the 18th century. — [Wikipedia, Internet Broadway Database](https://en.wikipedia.org/wiki/Internet_Broadway_Database)
- Theatricalia's seed data reaches back to 1879 for the RSC and covers Birmingham Rep up to 1971. — [Theatricalia About page](https://www.theatricalia.com/about)
- At This Playbill per-performance understudy data starts with its 2025 soft launch and January 2026 rollout, Broadway only. — [Playbill, 27 Jan 2026](https://playbill.com/article/playbill-launches-at-this-playbill-to-credit-understudies-standbys-alternates)
- BroadwayWorld My Shows covers Broadway, the West End and tours for logging, with no stated history window for its dated cast data. — [BroadwayWorld, 2 Sep 2025](https://www.broadwayworld.com/article/BroadwayWorld-Launches-My-Shows-A-New-Way-to-Track-and-Share-Your-Theatre-Journey-20250902); [BroadwayWorld, 13 Oct 2026](https://www.broadwayworld.com/article/BroadwayWorlds-My-Shows-Adds-Android-New-Challenges-Cast-Tracking-More-20261013)
- London Theatre Direct's API restricts performance queries to windows under two months, built for current sales. — [London Theatre Direct developer portal](https://developer.londontheatredirect.com/documentation/api/inventory-api/performances)
- Bandsintown lists comedy dates across countries, including Germany and Canada city pages. — [Bandsintown Füssen comedy](https://www.bandsintown.com/c/fussen-germany/all-dates/genre/comedy); [Bandsintown Rockland comedy](https://www.bandsintown.com/c/rockland-canada/all-dates/genre/comedy?page=8)

### Inferences
- A person logging a comedy show from 2019 will almost certainly find no record in any API Encore can use, so the add-missing-event flow is the main path for back-catalogue, not an edge case.

### Gaps
- No quantitative coverage figures (how many UK productions Theatricalia holds, how many comedy events Bandsintown lists per year).
- Did not check how far back Bandsintown or setlist.fm keep past comedy dates publicly.

## When no source exists. How Letterboxd and setlist.fm let users add and moderate records

### Takeaway
Letterboxd does not take user additions itself. It points users to TMDb, a fully user-contributed database with its own rules, and imports from it within about 30 hours. setlist.fm lets anyone add or edit, requires a source and an edit comment, keeps a public edit history, and restricts some edits to experienced users. Both are workable models for Encore, with setlist.fm's being the closer fit for live events.

### Cited Findings
- Letterboxd's film data comes from TMDb. Missing films are added on TMDb and show up on Letterboxd within 30 hours, or immediately via an import URL using the new TMDb ID. Duplicates are reported with a flag and merged by Letterboxd. This comes from a mirror of Letterboxd's help page, not the original. — [Mirror of Letterboxd "film data" page](https://fast-gamers.netlify.app/host-https-letterboxd.com/about/film-data)
- TMDb says its data is 100% user contributed and asks contributors to search before adding. — [TMDb Contribution Bible, new content](https://TMDb.org/bible/new_content)
- In practice, independent filmmakers report entries removed as "amateur content", and one critic blames a single moderator. These are one-sided accounts. — [Cody Clarke Substack](https://codyclarke.substack.com/p/the-tmdb-problem-one-moderators-bizarre); [change.org petition to Letterboxd](https://www.change.org/p/letterboxd-make-it-easier-for-truly-indie-filmmakers-to-add-their-films-to-letterboxd)
- setlist.fm calls itself a collaborative community effort where anybody may edit missing, incomplete or wrong setlists. A source is expected, with an online source or ticket stub link usually enough, and users may add shows they did not attend if they say where the information came from. — [setlist.fm FAQ](https://setlist.fm/faq)
- Users can add an upcoming event but cannot add songs to it until it happens. — [setlist.fm FAQ](https://setlist.fm/faq)
- Guidelines were last updated 10 February 2026. — [setlist.fm tutorial](https://www.setlist.fm/tutorial); [setlist.fm guidelines](https://www.setlist.fm/guidelines)
- In practice, forum posts say edit comments became mandatory for everyone, some edits are limited to experienced users, and users have been warned or locked out for reverts and empty comments. — [setlist.fm forum, Not allowed to edit](https://www.setlist.fm/forum/setlistfm/website-support/not-allowed-to-edit-33d704e1); [setlist.fm forum, website bugs thread](https://setlist.fm/forum/setlistfm/website-support/general-website-bugs-errors-and-suggestions-for-improvement-5bd6bb7c?page=117)
- setlist.fm publishes its own API terms. — [setlist.fm API terms](https://www.setlist.fm/help/api-terms)
- Theatricalia also lets signed-in users add productions and flag unsuitable content. — [Theatricalia About page](https://www.theatricalia.com/about)

### Inferences
- A setlist.fm-style model fits Encore. Anyone can add a show (performer, venue, date), must give a source such as a ticket or listing link, edits are logged, and editing rights grow with experience. For theatre, the cast that night could be added the same way, starting from the credited company.

### Gaps
- Did not read setlist.fm's full guidelines or API terms, so whether setlist.fm covers comedy, and whether its API could be reused, is unconfirmed.
- Did not confirm the Letterboxd help page on letterboxd.com itself.
