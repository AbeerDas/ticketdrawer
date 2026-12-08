# Cross-category event and venue sources for Encore

Research date 7 December 2026. Every source carries the date it shows, and anything older than 2025 is flagged as OLD. Where a page could not be read the gap is stated rather than filled from memory.

## Ticketing and event APIs (Ticketmaster, SeatGeek, Eventbrite, Dice, Live Nation, AXS, PredictHQ)

### Takeaway
Ticketmaster Discovery is the only free, self-serve API found that spans concerts, sports, arts and theatre and comedy across many countries, but it is built for selling upcoming tickets, caps free use at 5,000 calls a day and forbids caching beyond "reasonable periods". SeatGeek is a free second source with unread storage terms. Eventbrite, Dice, Live Nation and AXS offer no open catalogue, and PredictHQ, the one source built for historical events, needs a paid plan for API access.

### Cited Findings

**Ticketmaster Discovery API**
- Default quota is 5,000 calls a day. The getting-started page says 5 requests a second while the FAQ says 2 a second, so the per-second figure conflicts between Ticketmaster's own pages. Over quota returns HTTP 429. Higher limits are granted case by case. [Ticketmaster getting started](https://developer.ticketmaster.com/products-and-docs/apis/getting-started/) (undated), [Ticketmaster FAQ](https://developer.ticketmaster.com/support/faq/) (undated)
- Third-party profile says a quota increase depends on Ticketmaster checking terms compliance, branding and correct representation of its data. Not confirmed on an official page. [apis.io rate limits](https://apis.io/rate-limits/ticketmaster/ticketmaster-rate-limits/)
- Event search draws on four sources by default, Ticketmaster, Universe, FrontGate and Ticketmaster Resale. Countries named include the US, Canada, Mexico, Australia, New Zealand, the UK, Ireland and "other European countries". [Discovery API v2 docs](https://developer.ticketmaster.com/products-and-docs/apis/discovery-api/v2) (undated)
- Separate endpoints exist for venues and for attractions, the latter covering artists, sports teams and plays, which gives Encore performer and venue records as well as events. [Discovery API v2 docs](https://developer.ticketmaster.com/products-and-docs/apis/discovery-api/v2)
- Deep paging stops at the 1,000th result (size times page must stay under 1,000), and TBA or TBD events are left out unless asked for. [Discovery API v2 docs](https://developer.ticketmaster.com/products-and-docs/apis/discovery-api/v2)
- Terms allow caching event content only "for reasonable periods" with no number given, require removal within 24 hours of an owner's request, forbid selling, sublicensing or deriving revenue from the API with no exception actually listed, and forbid apps that replicate Ticketmaster's "unique essential user experience". Ticketmaster may rate limit or block apps whose calls are not mainly in response to user actions. Last updated 27 June 2023 (OLD). [Ticketmaster General Terms of Use](https://developer.ticketmaster.com/support/terms-of-use/)
- One integration guide says the events endpoint returns "upcoming events". No official statement on past events was found. [Microsoft connector page for Ticketmaster](https://learn.microsoft.com/en-us/connectors/ticketmaster)
- The Discovery Feed (bulk download, no call limits, hourly refresh) is reported by a third party to be limited to approved affiliate partners. [apis.io rate limits](https://apis.io/rate-limits/ticketmaster/ticketmaster-rate-limits/). Ticketmaster's own Partner API is restricted to firms with "existing, official distribution relationships". [Partner API FAQ](https://developer.ticketmaster.com/support/partner-api-faq/)
- Affiliate program runs through Impact, pays on sales not clicks, and pays nothing on primary sales during presales or the first 24 hours of an onsale. Ticketmaster asks applicants to check eligibility first and describes the program as for apps bringing "distinct and unique audiences". [Ticketmaster affiliate sign-up](https://developer.ticketmaster.com/partners/distribution-partners/affiliate-sign-up), [Ticketmaster FAQ](https://developer.ticketmaster.com/support/faq/). Commission is quoted at up to 4.15% by region by an affiliate network, not by Ticketmaster. [Travelpayouts](https://www.travelpayouts.com/en/offers/ticketmaster-affiliate-program?marker=811539)

**SeatGeek Platform API**
- Free developer account gives a client_id, passed as a query parameter or by HTTP basic auth. [SeatGeek Platform docs](https://platform.seatgeek.com) (undated)
- API/SDK terms were last updated 17 March 2025. The Canadian copy says apps must show SeatGeek attribution using the SeatGeek logo. [SeatGeek API terms](https://seatgeek.com/api-terms), [seatgeek.ca API terms](https://seatgeek.ca/api-terms). Both pages refused automated reading (HTTP 403), so the caching, storage and commercial clauses were not read.
- A third party says 1,000 requests an hour per client_id. Not confirmed by SeatGeek. [matrix API directory](https://matrix-db-api-directory.pages.dev/api/seatgeek)

**Eventbrite**
- Public event search (GET /v3/events/search) was shut down on 12 December 2019 (OLD). Eventbrite pointed developers wanting public events across many organisers to a distribution partner program. [Eventbrite API group announcement](https://groups.google.com/g/eventbrite-api/c/FT2MsDswdrA)
- Developers in February and August 2025 report the endpoint still returns 404 and public search is gone. These are community answers, not Eventbrite statements. [Eventbrite API group, 2025](https://groups.google.com/g/eventbrite-api/c/NxLHqrcuuJQ)
- The 2025 changelog entry covers only new rate limits. [Eventbrite changelog](https://www.eventbrite.co/platform/docs/changelog)
- A search snippet says Eventbrite's API terms limit storing site content for past events. Not read in full. [Eventbrite API terms](https://www.eventbrite.co.uk/support/articleredirect?anum=8483)

**Dice**
- Dice's API is a GraphQL "Ticket Holders API" for partners, who make tokens in Dice's partner platform MIO. It covers a partner's own events, not a public catalogue. [DICE partner API docs](https://partners-endpoint.dice.fm/graphql/docs/index.html) (undated). A third-party catalogue says Dice publishes no public developer API. [API Evangelist](https://providers.apievangelist.com/providers/dice-fm/)

**Live Nation**
- setlist.fm is owned by Live Nation through Ticketmaster. [setlist.fm API page](https://api.setlist.fm/). No separate public Live Nation event API was found, and Live Nation event data appears to reach developers through Ticketmaster's Discovery API.

**AXS**
- No public developer API or terms were found.

**PredictHQ**
- 14-day trial with no card. After the trial the account drops to a free plan with web app access but no API access. API access needs a paid Premium plan priced by category and city coverage. [PredictHQ support](https://www.predicthq.com/support/learn-about-our-trial-and-free-plan), [PredictHQ API plans](https://support.predicthq.com/en/api-plans-pricing-billing)
- Third-party listings give a starting price of $500 a year. PredictHQ does not publish one. [TrustRadius](https://www.trustradius.com/products/predicthq/pricing)
- Attendance-based categories are sports, conferences, expos, concerts, festivals, performing arts, community and some academic events. Multi-day music events like Coachella sit under festivals, not concerts. [PredictHQ docs, event categories](https://docs.predicthq.com/getting-started/predicthq-data/event-categories)
- PredictHQ's marketing says 19 categories on one page and 18 on another. [PredictHQ categories](https://cf-origin.predicthq.com/intelligence/data-enrichment/event-categories)

### Inferences
- Ticketmaster is the strongest free backbone for upcoming events in every Encore category, but "reasonable periods" caching and the ban on deriving revenue make a permanent event archive built from its data legally shaky without a partnership or affiliate deal. An affiliate link on upcoming events is the likely route to make Ticketmaster use commercial.
- 5,000 calls a day is enough for on-demand lookups while a person logs a show, but not for crawling a full catalogue. A crawl needs the Discovery Feed, which needs affiliate approval.
- None of the free APIs is built for the past. Encore's core action is logging something already attended, so an event a person attended last year may simply not be returned. This is the biggest mismatch between these sources and the product.
- PredictHQ is the only source found that is designed around past events across categories, and it costs money from day one of production.

### Gaps
- Whether Ticketmaster Discovery returns events after their date passes, or keeps them retrievable by ID. No official or forum source settled it. Testing a known past event ID would.
- SeatGeek's caching, commercial use and past-event rules. The terms page blocked reading, and its country coverage (mostly North America) was not confirmed.
- PredictHQ's historical depth and the price of historical access.
- AXS and Live Nation developer access. Nothing found.
- Eventbrite's distribution partner program terms today.

## Venue sources (OpenStreetMap, Google Places, Foursquare, Wikidata)

### Takeaway
Foursquare's open dataset (Apache 2.0) and Wikidata (CC0) are the two venue sources Encore can copy and keep with almost no strings. OpenStreetMap is free but its share-alike licence reaches any venue table Encore builds by mixing in OSM data, and Google Places forbids storing anything but the place ID, which rules it out as a stored catalogue.

### Cited Findings

**OpenStreetMap (ODbL)**
- A database built from OSM data and published or shared is a derivative database and must itself be offered under ODbL. A "produced work" such as a rendered map is not under share-alike. The test is whether the published result is meant for getting the data back out. [OSMF Produced Work guideline](https://wiki.openstreetmap.org/wiki/Open_Data_License/Produced_Work_-_Guideline) (undated wiki)
- Share-alike applies on public use, not private use inside a company. [OSMF Licence and Legal FAQ](https://osmfoundation.org/wiki/Licence_and_Legal_FAQ)
- Anyone given a produced work can ask for the OSM data and any derivative database behind it, and the publisher must hand them over. [OSMF Produced Work guideline](https://osmfoundation.org/wiki/Community_Guidelines/Produced_Work_-_Guideline)
- If every record of one feature type comes from non-OSM sources, share-alike does not apply to that type. Mixing OSM and non-OSM data within one type brings share-alike in. [OSMF Horizontal Layers guideline](https://wiki.openstreetmap.org/wiki/Open_Data_License/Horizontal_Layers_-_Guideline)
- The OSM wiki itself says the line beyond the licence's definitions would be settled by a court. [OSM License Use Cases](https://wiki.openstreetmap.org/wiki/License/Use_Cases)

**Google Places API**
- Since 1 March 2025 each core SKU has a free monthly allowance in place of the old $200 credit. Essentials 10,000, Pro 5,000, Enterprise 1,000 billable events. [Google March 2025 changes](https://developers.google.com/maps/billing-and-pricing/march-2025)
- Current prices for the first band, per 1,000 calls. Place Details Essentials $5 (10,000 free), Place Details Pro $17 (5,000 free), Place Details Enterprise $20 (1,000 free), Text Search Pro $32 (5,000 free), Autocomplete $2.83 (10,000 free). Place Details IDs Only, Text Search IDs Only and Autocomplete session usage are free without limit. [Google Maps Platform pricing](https://developers.google.com/maps/billing-and-pricing/pricing) (read 7 Dec 2026)
- Only place IDs may be stored indefinitely. Latitude and longitude may be cached for up to 30 days. Names, addresses and reviews may not be copied and saved, and Google says to store the ID and re-fetch on use. Google Maps attribution must stay visible, and Places content must be visually set apart from other content. [Places API policies](https://developers.google.com/maps/documentation/places/web-service/policies) (read 7 Dec 2026)

**Foursquare Open Source Places**
- Released November 2024 (OLD) as 100 million plus places with monthly updates, for commercial use under Apache 2.0. [Foursquare launch post](https://foursquare.com/resources/blog/products/foursquare-open-source-places-a-new-foundational-dataset-for-the-geospatial-community/)
- A later Foursquare post says the data stays free "with proper attribution". [Foursquare, Evolving FSQ OS Places](https://foursquare.com/resources/blog/data/evolving-fsq-open-source-places/)
- The Hugging Face copy now asks people to share contact details before download. [Hugging Face dataset](https://huggingface.co/datasets/foursquare/fsq-os-places)
- OSM community members question whether a software licence like Apache 2.0 fits data. [OSM community forum](https://community.openstreetmap.org/t/foursquare-releases-100m-poi-dataset-under-apache-2-0/121883)
- The schema documents 1,000 plus place categories. [Foursquare OS Places schema](https://docs.foursquare.com/data-products/docs/places-os-data-schema)

**Wikidata for venues**
- Structured data is CC0 1.0, public domain, with no attribution required. Text in other namespaces is CC BY-SA 4.0. [Wikidata Licensing](https://www.wikidata.org/wiki/Wikidata:Licensing)

### Inferences
- A good free venue spine is Foursquare's open places for the long tail of clubs, bars and small theatres, joined to Wikidata for notable venues with stable IDs, plus Ticketmaster venue IDs for linking upcoming events.
- Google Places can still serve search-as-you-type and photos, as long as Encore stores only the place ID and pays per lookup past the free allowance. It cannot be the stored catalogue.
- OSM is safe if used only to draw maps, or if Encore keeps OSM-sourced venues apart from venues from other sources and is willing to publish that table under ODbL. Merging OSM venues with Foursquare venues into one table would likely put the whole table under share-alike.

### Gaps
- Foursquare's paid Places API pricing and its free tier today were not checked.
- How many live venues (stadiums, theatres, clubs) each source covers was not measured.

## Wikidata as a cross-category catalogue

### Takeaway
Wikidata is free to copy and keep under CC0 and covers notable performers, teams, venues and productions, but its public query service times out at 60 seconds and no source was found measuring how complete it is for individual events.

### Cited Findings
- Licence is CC0 for structured data. [Wikidata Licensing](https://www.wikidata.org/wiki/Wikidata:Licensing)
- The query service has a hard 60-second timeout, and long queries fail with HTTP 500. [Browserless Wikidata skill](https://cloud.browserless.io/skills/wikidata.org/sparql-query) (undated)
- A 2023 Wikimedia page (OLD) says the service has been overloaded to the point of dropping queries. [Wikidata scaling update, October 2023](https://www.wikidata.org/wiki/Wikidata:SPARQL_query_service/WDQS_backend_update/October_2023_scaling_update)
- A 2020 Stack Overflow answer (OLD) says each IP may run 5 queries at once, adjusted by capacity. [Stack Overflow mirror](https://kiwix.lema.org/stackoverflow.com_en_all_2023-11/questions/42567516/wikidata-request-limit-for-sparql-queries)
- Running a private copy of Wikidata is a documented route around public query limits. [CEUR paper, hosting your own Wikidata](https://ceur-ws.org/Vol-3262/paper9.pdf) (2022, OLD)

### Inferences
- Wikidata suits the slow-changing layer, artists, bands, sports teams, theatre productions and big venues, loaded from a dump into Encore's own database rather than queried live.
- It is unlikely to hold individual gigs or matches at the scale Encore needs, so it works as a cross-reference of IDs that ties Ticketmaster, MusicBrainz and sports sources together.

### Gaps
- No source measured Wikidata's coverage of single concerts, games or theatre runs. A sample query against known events would answer this.
- Current official per-user query limits were not confirmed beyond the 2020 answer.

## How comparable apps built their catalogues

### Takeaway
Letterboxd rents its whole film catalogue from TMDB, a community-built database, while setlist.fm and Concert Archives built their own by letting users add every show. Beli's public story is about user ratings, not where its restaurant list comes from. No ready-made TMDB exists for live events, so Encore will likely need the Concert Archives model of user-added events on top of a licensed or open spine.

### Cited Findings
- Letterboxd's film metadata comes from The Movie Database. [Wikipedia, Letterboxd](https://www.Wikipedia.com/wiki/Letterboxd). Letterboxd pages credit "Film data from TMDB". [Letterboxd page footer](https://letterboxd.com/originiccom/activity/)
- A mirrored copy of Letterboxd's film data page says Letterboxd uses the TMDB API without TMDB endorsement, and that TMDB edits show on Letterboxd within 30 hours. Not confirmed on letterboxd.com. [Mirror of letterboxd.com/about/film-data](https://fast-gamers.netlify.app/host-https-letterboxd.com/about/film-data)
- Letterboxd tells developers wanting film metadata to apply to TMDB directly. [Letterboxd API beta](https://letterboxd.com/api-beta/)
- TMDB calls itself a community-built movie and TV database. [TMDB about](https://themoviedb.org/about)
- setlist.fm is a crowd-sourced setlist database that works like a wiki, keeping a version each time a setlist is edited. Its API is free only for non-commercial projects, and commercial use means contacting setlist.fm. Data must be fetched by direct server calls and passed to users immediately on receipt. [setlist.fm API terms](https://www.setlist.fm/help/api-terms) (undated), [setlist.fm API](https://api.setlist.fm/)
- setlist.fm's API launched in 2011 (OLD). [TechCrunch](https://techcrunch.com/?p=503120)
- Concert Archives was started in 2013 by Justin Thiele from a file listing every band he saw in college, so friends could pool their lists. Users add the concerts, and personal histories combine into a global database. [Concert Archives about](https://www.concertarchives.org/about), [Harvard Crimson interview, April 2022 (OLD)](https://thecrimson.com/article/2022/4/26/concert-archives-app-interview)
- Concert Archives has a data requests and API page for researchers and developers, which blocked automated reading. [Concert Archives data requests](https://concertarchives.org/data-requests)
- Beli's founders rank restaurants people visit against one another, and reported over 75 million ratings. Its CEO says Beli does not work with restaurants. No source says where its restaurant list comes from. [Harvard Crimson, May 2025](https://www.thecrimson.com/article/2025/5/1/beli-judith-eliot-frost/), [BU Hospitality, April 2026](https://www.bu.edu/hospitality/2026/04/15/expedite-beli-ceo-highlights-data-driven-dining-at-hospitality-leadership-summit/)

### Inferences
- Letterboxd could rent its catalogue because films are few, permanent and already catalogued by a community. Live events are many, one-off and vanish from ticketing APIs, so Encore has no TMDB to rent.
- The crowdsourced route works. setlist.fm and Concert Archives prove fans will add past shows themselves, and that is the only way found to cover the past at no cost.
- setlist.fm data cannot back a commercial Encore without a deal with setlist.fm, which Live Nation owns.

### Gaps
- Beli's venue source, likely Google or another places provider, is unconfirmed.
- Concert Archives' API terms and database size were not readable.
- No founder interview on Letterboxd's TMDB arrangement, paid or free, was found.

## The free path and where costs or partnerships begin

### Takeaway
Encore can launch free by storing performers and venues from Wikidata and Foursquare, looking up upcoming events live from Ticketmaster and SeatGeek, and letting people add past events themselves. Money or a partnership becomes unavoidable at three points. Storing ticketing data long term, crawling more than 5,000 Ticketmaster calls a day, and wanting a licensed archive of past events.

### Cited Findings
- Ticketmaster allows caching only for reasonable periods and forbids deriving revenue without stated exception. [Ticketmaster terms](https://developer.ticketmaster.com/support/terms-of-use/) (2023, OLD)
- Bulk Ticketmaster data needs the affiliate-gated Discovery Feed. [apis.io](https://apis.io/rate-limits/ticketmaster/ticketmaster-rate-limits/)
- PredictHQ API access starts with a paid plan. [PredictHQ support](https://www.predicthq.com/support/learn-about-our-trial-and-free-plan)
- setlist.fm commercial use needs permission. [setlist.fm API terms](https://www.setlist.fm/help/api-terms)
- Google Places beyond 10,000 Essentials or 5,000 Pro lookups a month is paid, and only IDs can be stored. [Google pricing](https://developers.google.com/maps/billing-and-pricing/pricing), [Places policies](https://developers.google.com/maps/documentation/places/web-service/policies)
- Foursquare OS Places and Wikidata are free for commercial use and may be stored. [Foursquare](https://foursquare.com/resources/blog/products/foursquare-open-source-places-a-new-foundational-dataset-for-the-geospatial-community/), [Wikidata Licensing](https://www.wikidata.org/wiki/Wikidata:Licensing)

### Inferences
- Suggested backbone. Wikidata for performers, teams and productions and Foursquare OS Places for venues, both stored in Encore's own database, with Ticketmaster as the live feed of upcoming events in every category.
- When a person logs an event, Encore saves its own copy of the facts they confirm (who, where, when), keyed to Ticketmaster or SeatGeek IDs, so the diary entry belongs to Encore's user content rather than a cached ticketing record. Whether that copy counts as caching under Ticketmaster's terms is a question for a lawyer.
- The Ticketmaster affiliate program is the first partnership worth applying for, since it turns links into revenue and may unlock the bulk feed.

### Gaps
- No developer-forum reports were found on Ticketmaster or SeatGeek enforcing their storage terms against diary or logging apps.
- No source was found on a ticketing company licensing its archive of past events to a third party.
