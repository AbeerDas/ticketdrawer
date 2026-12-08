# Sports game data sources for Encore

Research done 7 December 2026. Every pricing and limit page below was read on that date unless marked otherwise. Vendor pages carry no "last updated" date, so a page read today is dated today. Legal cases are older than 2025 by nature and are flagged where they appear.

## TheSportsDB, free vs paid tiers, limits, coverage, history and terms

### Takeaway
TheSportsDB is the only free source that covers nearly every sport in one schema, but the free key is crippled for Encore's core lookup. A season's fixtures return only 15 events and a search returns 1, so a real app needs the $9 a month Premium tier at least. Licence and commercial terms could not be read because the terms page was down.

### Cited Findings
- Three self-serve tiers. Free costs $0 at 30 requests per minute. Single Developer ("Premium") costs $9 a month at 100 per minute with 2-minute livescores for soccer, NFL, NBA, MLB and NHL. Small Business costs $20 a month at 120 per minute with "no limit on returned data" and a private API key. The pricing page no longer mentions Patreon, so the older Patreon model appears replaced by direct billing ([TheSportsDB pricing](https://www.thesportsdb.com/pricing), read Dec 2026)
- The free key is `123`, used in the URL path of the v1 API. Going over the rate limit returns HTTP 429 and works again after a minute ([TheSportsDB documentation](https://www.thesportsdb.com/documentation), read Dec 2026)
- Per-call result caps, free then premium. Search events 1 then 10. Next or past events in a league 1 then 20. Events in a season 15 then 3,000. League table 5 then 100. Venue lookup 1 then 1. Search teams 1 then 100. A team's next or previous events 1 then 10, and the free key shows home games only ([TheSportsDB documentation](https://www.thesportsdb.com/documentation))
- The league table's season parameter works only for featured soccer leagues ([TheSportsDB documentation](https://www.thesportsdb.com/documentation))
- v2 sends the key in an `X-API-KEY` header, is premium only, and the docs say it "will be the only version developed going forward". Livescores are premium only ([TheSportsDB documentation](https://www.thesportsdb.com/documentation))
- The site says it intends to "always remain free at point of access" ([TheSportsDB free API page](https://www.thesportsdb.com/free_sports_api), read Dec 2026)
- Most images are fan-created ([TheSportsDB documentation](https://www.thesportsdb.com/documentation))
- Third-party write-ups disagree on free limits. One says 5 events per day per league, another says one result on most searches, and one advises moving off the shared `123` key before shipping because it is heavily shared ([sportsapis.dev review](https://sportsapis.dev/apis/thesportsdb); [Teamarr provider notes](https://www.mintlify.com/Pharaoh-Labs/teamarr/reference/provider-tsdb); [Activepieces 2026 roundup](https://www.activepieces.com/blog/free-sports-api-4-options-and-their-limits-2026)). The official docs table above is the authority and should win over these

### Inferences
- For Encore's "find the game I attended" flow, the free key's 15-event season cap and 1-result search mean a user cannot reliably find a specific past game. Premium at $9 a month (3,000 events per season call) makes a whole season fetchable in one call, which fits a cache-the-season design.
- Because v1 is frozen and v2 is premium only, building on the free v1 key carries a risk of the free path being left behind.
- Fan-made images likely carry unclear rights, so displaying team badges or venue photos from TheSportsDB in a commercial app needs the terms read first.

### Gaps
- Licence, commercial-use, attribution and caching terms. The terms page returned a server error (502) on 7 Dec 2026 and the pricing and docs pages say nothing on them.
- How far back history goes. No official page states it and it likely varies by league since the data is community-maintained.
- Total league count. No official number found.
- Whether Patreon supporters on old plans keep access. Not found.

## The other named sources, free tier, coverage, history, display rights and commercial terms

### Takeaway
No single free source covers everything with clear commercial rights. The cleanest free picks per sport are football-data.org for the big European football leagues, the NHL and MLB league feeds for hockey and baseball (unofficial or non-commercial), Jolpica for F1, OpenLigaDB for German football and Wikidata for anything with a CC0 need. API-Football and balldontlie are cheap multi-sport paid options. ESPN's endpoints cover the most for free but are unofficial with no permission at all.

### Cited Findings

**football-data.org (football only)**
- Free tier covers 12 competitions "free. Forever". Champions League, Premier League, Championship, Bundesliga, La Liga, Serie A, Ligue 1, Eredivisie, Primeira Liga, Brazil's Serie A, the World Cup and the European Championship ([football-data.org coverage](https://www.football-data.org/coverage), read Dec 2026)
- Free plan is 10 calls a minute with delayed scores and schedules, fixtures and league tables. Paid plans run €12 (live scores, 20 a minute), €29 (deep data like lineups and scorers), €49 (30 competitions, 60 a minute), €99 (50 competitions) and €199 (100 competitions). Only the €29 "ML Pack Light" states 10 seasons of history ([football-data.org pricing](https://www.football-data.org/pricing), read Dec 2026)
- Unauthenticated clients get 100 requests a day and can only list areas and competitions. Limits can be raised on request ([football-data.org API policies](https://docs.football-data.org/general/v4/policies.html), read Dec 2026)
- Neither the pricing nor the policies page addresses commercial use, attribution or caching ([football-data.org pricing](https://www.football-data.org/pricing); [policies](https://docs.football-data.org/general/v4/policies.html))

**API-Football (API-Sports)**
- Pricing page refused automated reading (HTTP 403). Search results say the free plan is 100 requests a day, resets at 00:00 UTC, and includes all endpoints and competitions. A RapidAPI listing shows 30 a minute on free ([API-Football beginner guide](https://www.api-football.com/news/post/how-to-get-started-with-api-football-the-complete-beginners-guide); [RapidAPI listing](https://rapidapi.com/api-sports/api/api-football/pricing))
- A 2026 roundup says the free plan only reaches seasons 2022 to 2024, ending two seasons before the current one. API-Football's own pages say only "recent seasons" with no years, so this window is unconfirmed ([Activepieces 2026 roundup](https://www.activepieces.com/blog/free-sports-api-4-options-and-their-limits-2026))
- API-Sports runs sister APIs for other sports, such as NFL, NBA and AFL, with the same account model ([API-NFL guide](https://www.api-football.com/news/post/how-to-get-started-with-api-nfl-the-complete-beginners-guide); [api-sports.io AFL](https://api-sports.io/sports/afl))

**Sportmonks (football, also cricket)**
- Paid football plans per month are Starter €29 (any 5 leagues, 2,000 calls per entity per hour), Growth €99 (30 leagues), Pro €249 (120 leagues) and Enterprise custom (all 2,300+). Data older than three seasons is a one-off add-on from €29 except on Enterprise ([Sportmonks pricing](https://www.sportmonks.com/football-api/plans-pricing/), read Dec 2026)
- A free tier exists with no card required, but the pricing page gives no details and the free plan page returned 404 ([Sportmonks pricing](https://www.sportmonks.com/football-api/plans-pricing/))
- Search snippets describe the cricket free plan as 180 calls per hour per endpoint for three leagues, with live data possibly delayed up to 30 minutes ([Sportmonks cricket pricing](https://www.sportmonks.com/cricket-api/plans-pricing/)). Not verified on a page read in full

**balldontlie (multi-sport, despite the basketball name)**
- Covers NBA, WNBA, men's and women's college basketball, 14 European basketball leagues, NFL, MLB, NHL, college football, MMA, PGA, LPGA, Premier League, La Liga, Serie A, Bundesliga, Ligue 1, Champions League, MLS, World Cup, ATP, WTA, F1 and four esports ([balldontlie](https://www.balldontlie.io/), read Dec 2026)
- Free is 5 requests a minute, one league, "basic" endpoints. All-Star is $9.99 a month per league at 60 a minute. GOAT is $39.99 per league at 600 a minute. All-Access is $299.99 a month for every league ([balldontlie](https://www.balldontlie.io/))
- History is claimed as "hundreds of years" with no per-league breakdown, and commercial terms are not on the page ([balldontlie](https://www.balldontlie.io/))

**MLB Stats API (statsapi.mlb.com, no official public docs)**
- MLB's copyright notice says the data is proprietary to MLB Advanced Media and "Only individual, non-commercial, non-bulk use of the Materials is permitted". Commercial use needs written permission ([MLBAM copyright notice](https://gdx.mlb.com/components/copyright.txt), read Dec 2026)

**NHL public API (api-web.nhle.com and api.nhle.com/stats/rest)**
- Undocumented by the NHL. The community reference repo lists schedule, score, scoreboard and standings endpoints, including club schedules by month ([Zmalski NHL API Reference](https://github.com/Zmalski/NHL-API-Reference))
- Score and standings take a date, such as `/v1/score/2026-11-01`, and `now` answers with a redirect first. Game IDs are ten digits built from season start year, game type and game number. The old statsapi.web.nhl.com domain appears dead ([nhl api guide](https://sportsapis.dev/nhl-api))
- No terms of use found for these endpoints. Treat as unofficial

**ESPN endpoints (site.api.espn.com and others), unofficial**
- No official documentation. Community gists list scoreboard, team, news and per-game summary endpoints across NFL, NBA, college football and more, with a `dates=YYYYMMDD` parameter for past or future days ([nntrn ESPN endpoints gist](https://gist.github.com/nntrn/ee26cb2a0716de0947a0a4e9a157bc1c/b99b9e0d2df72470fa622e2f76cecb0362111e9a); [akeaswaran gist](https://gist.github.com/akeaswaran/b48b02f1c94f873c6655e7129910fc3b))
- One gist author reports the college-football summary endpoint returning errors. No rate limits or terms are documented ([Zuplo ESPN hidden API guide, Oct 2024, older than 2025](https://zuplo.com/blog/2024/10/01/espn-hidden-api-guide))

**OpenLigaDB (German football, community run)**
- Free with no key needed to read. Covers Bundesliga, 2. Bundesliga, 3. Liga and DFB-Pokal among others. A season's matches come from `getmatchdata/bl1/2022` and a matchday from `getmatchdata/bl1/2022/8` ([OpenLigaDB samples repo](https://github.com/OpenLigaDB/OpenLigaDB-Samples); [publicapis.io](https://publicapis.io/openligadb-api))
- Third-party directories say the data is under the Open Database License (ODbL) with the licence at openligadb.de/lizenz. Not confirmed on the official site ([Jentic listing](https://jentic.com/apis/openligadb.de/openligadb))

**Jolpica-F1 (F1)**
- Open-source drop-in successor to Ergast, which shut down at the start of 2025 ([FastF1 docs](https://docs.fastf1.dev/api_reference/jolpica.html); [Jolpica README](https://raw.githubusercontent.com/jolpica/jolpica-f1/main/README.md))
- Rate limits are cited as 4 a second burst and 500 an hour sustained, with an older figure of 200 an hour also around. Maintainers plan a token system and a lower unauthenticated limit, no date given. Use is under the project's own terms file, which I could not read ([f1_data crate source](https://docs.rs/crate/f1_data/latest/source/src/jolpica/api.rs); [Jolpica README](https://raw.githubusercontent.com/jolpica/jolpica-f1/main/README.md))

**Wikidata**
- Structured data is released under CC0, a public domain dedication ([Wikidata licensing](https://www.wikidata.org/wiki/Wikidata:Licensing), read Dec 2026)

### Inferences
- For a commercial Encore, the MLB feed is ruled out by its own notice, and the NHL and ESPN feeds are a takedown risk with no terms granting anything. They are fine for a prototype only.
- football-data.org's free tier is the best free option for the top European football leagues. Delayed scores do not matter for a diary of past games. Its silence on commercial terms means emailing the operator before launch.
- balldontlie All-Access at $299.99 a month is the only single paid source seen that spans US leagues, college, European football, tennis and F1. Per-league plans at $9.99 are cheaper if Encore launches with a few leagues.
- Wikidata's CC0 makes it the safest source for stable facts like stadiums, teams and competition identities, but it holds individual game results only for high-profile matches like finals. That last point is my expectation, not checked.

### Gaps
- API-Football's exact free season window and its display or caching terms. The pricing page blocked reading.
- Sportmonks free football plan leagues and limits. The page 404'd.
- Terms of service for football-data.org, balldontlie and Jolpica. Not read.
- ESPN's terms on reusing these endpoints. Not searched in depth.
- Developer reports from Reddit or forums on real limits. Searches turned up none for TheSportsDB.

## Which sources cover each sport for free

### Takeaway
US leagues and college sports are covered free only through unofficial league or ESPN feeds, or one league at a time on balldontlie's 5-a-minute free tier. European football and F1 have good free official options. Cricket has free tiers with daily caps. I found no free rugby source and no free tennis source beyond balldontlie and TheSportsDB.

### Cited Findings
- NFL, NBA, MLB, NHL, MLS, college football and basketball, ATP, WTA and F1 are all on balldontlie, but free gets one league at 5 requests a minute ([balldontlie](https://www.balldontlie.io/))
- TheSportsDB's premium livescores cover soccer, NFL, NBA, MLB and NHL, and its free tier spans many sports with the caps noted above ([TheSportsDB pricing](https://www.thesportsdb.com/pricing))
- European football free from football-data.org (12 competitions) and German football free from OpenLigaDB ([football-data.org coverage](https://www.football-data.org/coverage); [OpenLigaDB samples](https://github.com/OpenLigaDB/OpenLigaDB-Samples))
- NHL and MLB have their own free feeds, unofficial or non-commercial as described above ([Zmalski NHL API Reference](https://github.com/Zmalski/NHL-API-Reference); [MLBAM notice](https://gdx.mlb.com/components/copyright.txt))
- College football scoreboards are reachable through ESPN's unofficial endpoints ([akeaswaran gist](https://gist.github.com/akeaswaran/b48b02f1c94f873c6655e7129910fc3b))
- F1 free from Jolpica ([Jolpica README](https://raw.githubusercontent.com/jolpica/jolpica-f1/main/README.md))
- Cricket. CricketData.org (formerly CricAPI) has a lifetime free plan of 100 hits a day. YorkerAPI has 500 free credits a month. Sportmonks cricket has a free plan for three leagues ([CricketData.org pricing](https://cricketdata.org/pricing/); [YorkerAPI on sportsapis.dev](https://sportsapis.dev/apis/yorkerapi); [Sportmonks cricket pricing](https://www.sportmonks.com/cricket-api/plans-pricing/))
- SportScore covers football, basketball, cricket and tennis at about 10,000 requests a day per IP free, but requires a visible "Powered by SportScore" link ([SportScore on sportsapis.dev](https://sportsapis.dev/apis/sportscore))

### Inferences
- A free-only Encore launch could reasonably cover European football, F1 and maybe NHL and cricket. US leagues and college need either the unofficial ESPN feeds or a paid plan.
- Rugby is the clearest gap and will likely need TheSportsDB Premium or manual entry.

### Gaps
- Free rugby (union or league) sources. None found.
- Free tennis sources with match-level history beyond balldontlie and TheSportsDB. None found.
- Whether ESPN's endpoints carry rugby, cricket or tennis. Not checked.

## Legal background, are fixtures and scores protected

### Takeaway
In the UK and EU, the facts of a game (who played, the score, who scored) are not protected by copyright, and fixture lists are not protected by database copyright after the 2012 Yahoo case. A large compiled database of live match data can be protected by the separate database right, which bites on copying a substantial part of someone else's database, not on stating results. In the US, scores are facts and free to report after the 1997 Motorola case. For Encore, showing a past result is low risk. Copying a vendor's database in bulk, or breaching an API's terms, is the real exposure, and that is a contract question.

### Cited Findings
- Football Dataco v Yahoo (CJEU, Case C-604/10, 1 March 2012, older than 2025). The Court held fixture lists did not get database copyright because the effort went into creating the data, not selecting or arranging it. One commentator said this closed the door on licence fees for fixture lists ([CMS legal update](https://cms.law/en/gbr/legal-updates/yahoo!-wins-european-leg-on-protection-of-football-fixture-lists); [Pinsent Masons Out-Law](https://www.pinsentmasons.com/out-law/news/football-fixture-lists-free-to-publish-following-ecj-ruling-expert-says))
- The 2004 Fixtures Marketing cases had already found fixture lists did not get the separate sui generis database right ([CMS legal update](https://cms.law/en/gbr/legal-updates/football-fixture-lists-has-the-final-whistle-been-blown-for-database-copyright))
- Football DataCo said after the ruling it would keep pursuing a UK copyright route ([FourFourTwo](https://www.fourfourtwo.com/news/eu-court-favours-yahoo-fixture-lists-battle))
- Football Dataco v Stan James and Sportradar ([2013] EWCA Civ 27, older than 2025). The Court of Appeal held that the Football Live database of goals, scorers, penalties and red cards has a sui generis database right because of the investment in collecting the data. The copyright claim failed because goals and scorers are facts. Sportradar was held jointly liable for its customers' extraction ([judgment](https://caselaw.nationalarchives.gov.uk/ewca/civ/2013/27); [Managing IP](https://www.managingip.com/article/b1kc1w63ng9d6r/court-backs-database-owner-in-live-football-data-case))
- NBA v Motorola (2d Cir. 1997, older than 2025). Transmitting real-time scores taken from broadcasts did not misappropriate the NBA's property. A narrow "hot news" claim survives in principle but did not fit. The district court reasoned scores are facts and facts cannot be copyrighted ([Justia, 105 F.3d 841](https://law.justia.com/cases/federal/appellate-courts/F3/105/841/598844/); [RCFP](https://www.rcfp.org/?p=34923))
- MLB uses contract terms rather than ownership of facts to limit its feed to personal, non-commercial, non-bulk use ([MLBAM notice](https://gdx.mlb.com/components/copyright.txt))

### Inferences
- A user logging "I was at Arsenal v Spurs, 2 to 1, 12 March 2023" and Encore showing it is reporting facts, which these cases leave free.
- The risk sits in how Encore gets the data. Pulling a vendor's whole database or ignoring an API's terms is what database right and contract law catch. Caching only the games users actually log keeps the extraction small.
- Hot news is about live, time-sensitive scores, which a diary of past games does not depend on.

### Gaps
- Whether the UK's post-Brexit database right has been changed in 2025 or 2026. Not searched.
- Team logos and crest trademarks, which are a separate question from scores. Not researched.
- Any newer case on API terms or scraping sports data. Not found.

## Venue data for stadiums and how sources identify them

### Takeaway
Each source uses its own integer ID for venues, so Encore will need its own venue table that maps to them. Wikidata is the natural neutral key because its stadium items are CC0. TheSportsDB has venue records, but the free lookup returns one result per call.

### Cited Findings
- TheSportsDB venue IDs are integers (for example 16163 in v1 and 15910 in v2), visible in the site's URLs, and venue search returns them. Venue lookup returns 1 result on both free and premium ([TheSportsDB documentation](https://www.thesportsdb.com/documentation))
- Wikidata's data is CC0, so venue items can be stored and redistributed freely ([Wikidata licensing](https://www.wikidata.org/wiki/Wikidata:Licensing))
- NHL game IDs encode season, game type and game number, a league-specific scheme ([nhl api guide](https://sportsapis.dev/nhl-api))

### Inferences
- The same arena shows up under different IDs in every feed, and names change with sponsors. A Wikidata item ID per venue, with each feed's ID mapped onto it, avoids duplicate stadiums.
- The v1 and v2 TheSportsDB example IDs differ, which may mean IDs are not stable across API versions. That needs checking before storing them.

### Gaps
- How football-data.org, API-Football, balldontlie, ESPN and the MLB feed identify venues, and whether they return coordinates. Not checked.
- Whether venue names are recorded as they were on the game date or as they are today. Not checked for any source.
- Wikidata's actual coverage of stadium items and their properties (capacity, coordinates, tenant teams). Not checked.
