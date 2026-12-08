# How live event logging apps handle an event that isn't in their catalogue

Research for Encore, read 7 December 2026. Every source carries the date it was published or, where a page shows none, the date it was read. App Store version dates are shown without a year on the listing, so a bare "Nov 16" means the most recent one before 7 December 2026.

## The short version

- The only products where the people logging shows also build the catalogue are setlist.fm, Concert Archives, Mezzanine, Ground Hoppers and Futbology. Each grew a duplicate problem and each fixed it late, with report buttons, admin merges and name-change groupings.
- Newer diary apps (Gigvault, Radar, Concerts Remembered, Encore Live's app) lean on setlist.fm, Ticketmaster or Skiddle. Gigvault makes a person's own submission show in their diary straight away while a human reviews it within a day.
- Duplicates in every crowd catalogue come from the same few causes. Two shows on one night at one venue, a venue that changed its name, an act billed under a different name and a festival logged as one entry versus one per act.
- Complaints cluster on missing events in the catalogue (Futbology for MLS, BroadwayWorld for Stratford and Ashland), duplicates showing on a profile (Concert Archives), and backfilling a long history being slow (Concert Archives, "painful and unintuitive").
- Name clash. An iOS app called "Encore: Rate Live Music & Show Diary" by Encore Live, Inc. is already on the App Store, version 1.0.52 from 27 September, setlists synced from setlist.fm (listing read 7 Dec 2026). Worth checking before the name goes further.

## setlist.fm

Sources. Guidelines, last updated 10 Feb 2026 (https://www.setlist.fm/guidelines). Tutorial, same guideline date (https://www.setlist.fm/tutorial). FAQ, read 7 Dec 2026 (https://www.setlist.fm/faq). Forum thread on deleting listings, Mar 2019 to Jul 2023 (https://www.setlist.fm/forum/setlistfm/website-support/can-i-delete-an-accidentalerroneous-concert-listing-23d608a7). Forum "Problems with venues" page 294, Feb 2020 (https://www.setlist.fm/forum/setlistfm/website-support/problems-with-venues-3bd6bc4c?page=294).

Flow when the event is missing
1. Search first, which the FAQ asks of everyone.
2. Sign in with a free account.
3. Press Add Setlist, top right of every page.
4. Pick the artist and the venue from autocomplete, pick the date, write a source, press Create Setlist.
5. Land on the songs page. A blank setlist is allowed. Songs go one per line, with an empty line before each encore.
6. Tour and festival are added afterwards from the setlist page. Festivals are usually attached by the system.

Required fields. Artist, venue, date and source. Set times, tour name and notes are optional. A future show can be created and attended but has no songs until it has happened.

Venues and performers
- Artists must already exist and come from MusicBrainz. A missing artist is added there first, which is a real detour for a person mid-log.
- A missing venue goes through a separate Add Venue page. The name follows "location, city, state code, country" in the US and Canada and "location, city, country" elsewhere, using the name the venue had on the night.
- A renamed venue becomes a new venue rather than an edit, so history keeps the old name.
- Special venues "Unknown Venue" and "Private Venue" exist for the cases people otherwise invent junk for.
- Stages are sub-venues, added on the venue page.
- Venues have open and close dates. A wrong close date blocked a 1982 setlist until a moderator fixed it within about 30 minutes (forum, 16 Feb 2020).

Photos. None on setlists or venues. Profile pictures only via Facebook or Gravatar.

Duplicates
- No user merge or delete. A person reports a setlist, venue or song as a duplicate and a moderator acts. An admin said in Jul 2023 there "really shouldn't be" a delete button anyone can press.
- Two shows on one day must be labelled "First show of the day" and "Second show of the day" with set times and a source, or one is deleted as a duplicate.
- Changing a date into the future isn't allowed. The person makes a new setlist and reports the old one.
- Renamed or same-named venues are the commonest forum request, such as two Apollo Theaters with setlists attached to the wrong one (forum, 23 Feb 2020).

Who can edit. Anyone signed in, with a source on every edit explaining why, not what. "I was there" counts as a source for songs and venue corrections. Some setlists are restricted to experienced users, and everyone else's edits become suggestions that experienced users accept or reject. Accepted suggestions build experience. The FAQ lists no points system.

Moderation. Admins (red badge), 37 moderators (blue badge) and Roadies (purple badge, trusted on their favourite artists and venues). Reports go to moderators. Every setlist has an edit history and comments, and disputes go to a support forum. Not allowed are assumed setlists, cancelled shows, private rehearsals, AI chatbot sources and hearsay.

Worth copying. Source on every edit. Venue named as it was on the night. Unknown and Private venue placeholders. A first-and-second-show label. Suggestions from newer users that trusted users approve.

Worth avoiding. Sending people to another site (MusicBrainz) to create an artist. A separate venue page outside the logging flow. Deletion only through forum or report queues.

## Concert Archives

Sources. FAQ "I went to a concert, why isn't it listed", no date shown, read 7 Dec 2026 (https://support.concertarchives.org/knowledgebase/articles/1928869-faq-i-went-to-a-concert-why-isn-t-it-listed-on-y). FAQ "Why did a concert that I added disappear", no date shown, read 7 Dec 2026 (https://concertarchives.uservoice.com/knowledgebase/articles/2024593-faq-why-did-a-concert-that-i-added-disappear). Database guidelines, read 7 Dec 2026 through search summary as the page refused automated reads (https://concertarchives.org/database-guidelines). "De-dupe and standardize data" suggestion, 23 Aug 2018 with admin replies to 3 Dec 2026 (https://concertarchives.uservoice.com/forums/232754-general/suggestions/35197084-de-dupe-and-standardize-data). iOS listing, read 7 Dec 2026, 4.8 from about 1,000 ratings (https://apps.apple.com/us/app/id1531993239).

Flow when the event is missing. Search the database, then add the concert if it's missing, with a free account. The help pages don't list the form step by step.

Rules
- Unverified users may add only concerts they attended. A new concert the creator removes from their own archive is deleted automatically when nobody else has saved it. Verified accounts and trusted imports are exempt.
- Lineup is entered headliner first, in reverse performance order, listing every act that played whether or not the person saw them.
- Band members aren't added separately.

Duplicates. The top-voted suggestion (113 votes) has asked for de-duplication since 2018. By Jun 2024 the site had a report-duplicate option, admin merge tools and a daily automated duplicate check, with AI-suggested duplicates planned. In Jun 2023 a user reported two same-day shows at one venue wrongly merged, and an admin promised an "Early Show" label. On 3 Dec 2026, version 18 shipped Groupings for band and venue name changes and date ranges for when a venue was open, which the admin says corrected over 40,000 concerts across 200 name changes. A user in Oct 2025 asked for search for existing concerts before a new one can be created.

Photos. Concert pages collect photos, videos and setlists from attendees. Version 17 (Sep 2026) reworked photo upload.

Complaints from App Store reviews
- "Fix the duplicates issue! There are duplicate shows that appear on my profile." (Apr 2023 and Oct 2024 reviews.)
- Logging every opener when the person never saw them. A festival entry ticks every act.
- "adding all the concerts I've been to is proving to be painful and unintuitive."
- Editing a tour name removed the concert from artist search.

Worth copying. A created event that nobody keeps quietly disappears, which cleans up mistakes for free. Groupings for a venue's or act's names over time. A daily duplicate scan feeding a merge tool.

Worth avoiding. Forcing every act onto a person's log. Letting creation happen before a forced search.

## BroadwayWorld My Shows

Sources. Launch article 2 Sep 2025 (https://www.broadwayworld.com/article/BroadwayWorld-Launches-My-Shows-A-New-Way-to-Track-and-Share-Your-Theatre-Journey-20250902). Launch forum thread, posts 2 Sep to 21 Oct 2025 (https://forum.broadwayworld.com/thread/BroadwayWorld-Launches-My-ShowsA-New-Way-to-Track-and-Share-Your-Theatre-Experiences). New app experience 25 Aug 2026 (https://www.broadwayworld.com/article/BroadwayWorld-My-Shows-Announces-New-App-Experience-20260825). Android, challenges and cast tracking, 13 Oct 2026 (https://www.broadwayworld.com/article/BroadwayWorlds-My-Shows-Adds-Android-New-Challenges-Cast-Tracking-More-20261008).

Flow. Search BroadwayWorld's own production database, pick the production, pick the date, rate and review. Each entry is show, venue and date. History is grouped by market such as Broadway, West End or a regional city. No public route for adding a missing production was found.

"Who did you see?" When a person logs or edits a show, a section lists the production's cast by role with headshots for the date they went. One tap adds the whole cast for that night. Tapping a role swaps in the understudy, standby or alternate they actually saw, found by searching performer name or role, ensemble included. Reviews remember the specific performance. It works on new and old entries, web and both apps.

Photos. Only cast headshots supplied by BroadwayWorld. No user photo upload mentioned.

Complaints from the launch thread
- Shows missing from search ("ART", "Once", "Wit"), fixed by raising a search result limit (2 to 4 Sep 2025).
- Stratford Festival productions and Oregon Shakespeare Festival couldn't be added at all, with no Ashland location (7 and 21 Oct 2025).
- Several posters said Show Score and Mezzanine already did this, Mezzanine more polished at $15 a year (30 Sep 2025).

Worth copying. Default the cast to the billed lineup with one tap, then let the person swap individual roles. For a concert, that is the billed lineup with openers unticked or ticked, and for a game it's the two teams.

Worth avoiding. A closed catalogue with no way to add the regional show a person actually saw.

## Mezzanine Theater Diary

Sources. iOS listing, read 7 Dec 2026, 4.9 from about 1,200 ratings (https://apps.apple.com/us/app/-/id1441959317). Developer forum posts, Sep 2019 and 2020 (https://forum.broadwayworld.com/thread/Mezzaninemy-theater-diary-appis-available-now-on-the-App-Store). LMDA review, no date on page, likely Jun 2026 (https://lmda.org/dear-mezzanine-theatre-diary/).

Flow. Search, and if the production isn't there, enter your own. The catalogue covers Broadway, West End, Off-Broadway and tryouts. Custom productions count toward theatre stats when the theatre name and city match an existing one. The developer watches added productions and adds artwork for any that appear more than once or twice.

Fields on an entry. Date, time, rating, review, private and public notes, tags, seat. Each performance is its own entry, so ten visits to one show are ten entries.

Photos. Diary photos only for paying Patrons, because of storage cost. Custom cover art and program art from the camera roll.

Complaints. Bulk tagging, a wishlist that required a message, and wanting diary entries that aren't shows (reviews Sep 2021 to Oct 2024).

Worth copying. A private custom event that only joins the shared catalogue once a second person logs it. Matching by venue name and city so custom entries still count in stats.

## Gigvault

Sources. iOS listing, read 7 Dec 2026, version 1.0 on 10 May, 2.4 on 16 Nov (https://apps.apple.com/app/id6765689126). Product Hunt update, about Sep 2026 (https://www.producthunt.com/p/gigvault/three-months-in-608-festival-pages-13-languages-and-what-a-summer-of-festivals-taught-me).

Flow. "Tap the plus, type the band and pick the night." Venue, lineup and setlist fill in. Version 2.0 put artist, date and confirm on one screen. Version 1.5 reads the event from a ticket photo. Version 2.2 ticks "I attended" by default.

When the show is missing. "Can't find a show? Add it and it's usually live within 24 hours." The submission sits in the person's own Vault while under review and they get a notification once it's added. People can also suggest fixes to support acts, venue names and show details, reviewed by the developer. A missing city or festival page says it's missing and lets the person add it in the app.

Lineups and festivals. Support acts are logged as separate shows. At a festival the person ticks the acts they stood in front of, and each becomes its own show. The developer says a three-day weekend takes about ten minutes.

Photos. Free tier 2 photos and one 30-second video per show. Pro unlimited. Each photo has its own visibility, and anyone can report a photo.

Worth copying. The person's log never waits on review. Ticket-photo logging. Per-photo visibility and reporting.

## Radar (Gig Diary and Tracker)

Sources. iOS listing, read 7 Dec 2026, version 0.1 on 25 Jun, 1.1 on 22 Nov, 6 ratings (https://apps.apple.com/gb/app/radar-gig-diary-tracker/id6773453244). Developer site, read 7 Dec 2026 (https://joinradar.co.uk/).

Flow. Artist, venue and date from one add button, or straight from search, which pulls Ticketmaster, Skiddle and setlist.fm. The person ticks headliners and support they saw. Pro imports ticket emails from Gmail and Outlook, calendar entries up to 15 years back, and photos matched by place and time. Pro also logs by voice.

When the show is missing. The listing doesn't describe it.

Photos. Photos and videos on gigs. Festival photos can be tagged with an act from the lineup. Free tier capped at 10 gigs.

Worth copying. Matching camera-roll photos by place and time to suggest past events, which is the cheapest way to backfill history without an outside catalogue.

## Concerts Remembered

Source. iOS listing by Timeside LLC, read 7 Dec 2026, 4.6 from 16 ratings, version 2.3.0 on 27 Nov (https://apps.apple.com/us/app/id6753690132).

Flow. "Find My Concert finds an old show from just the artist." Bulk paste a list of past concerts and the app matches venues and dates. Festival Mode is an interview where the person taps acts by day. After a concert is filled in, the app lists the other acts that night to rate. Setlists arrive from setlist.fm once posted.

Fields. Overall rating plus sound, visuals, crowd and stage presence. Standout songs, tour, who you went with, openers, ticket price, seat and seat type, a favourite moment, a quote and 56 experience tags. A "Gaps" view nudges people to fill missing seat details later.

Worth copying. Bulk paste for backfill. A "Gaps" view instead of required fields.

Worth avoiding. A long form. Most of these are personal fields, not event fields.

## Songkick and Bandsintown

Sources. Songkick fan help on adding an event, read 7 Dec 2026 through search summary as the page refused automated reads (https://support.songkick.com/hc/en-us/articles/360011925897). TechCrunch on Songkick's "I was there", 8 Jun 2009 (https://techcrunch.com/2009/06/08/songkick-aims-to-make-a-database-of-every-concert-ever-—-and-its-well-on-its-way/). Bandsintown promoter help, read 7 Dec 2026 (https://help.promoters.bandsintown.com/en/articles/5949146-can-i-add-or-edit-an-event).

Songkick. Past events stay listed so people can press "I was there". A signed-in person can use "Add an event" in the footer and choose concert, festival or live stream. Events for the most popular artists are locked and go through a form that staff process. Help pages focus on upcoming events.

Bandsintown. Past shows show "I Was There" on artist pages. Only venue, festival, promoter and artist managers add events, and corrections go through a sales representative. Fans can't add events.

Worth copying. Locking pages for the biggest acts, where vandalism and duplicates concentrate, while leaving the long tail open.

## Sports attendance

Futbology (formerly Groundhopper). iOS listing, read 7 Dec 2026, 4.2 from 18 ratings, version 27.8 on 6 Dec (https://apps.apple.com/app/id489247406). Volunteer fixture form, no date (https://docs.google.com/forms/d/e/1FAIpQLSdZ5Phk2lEhOGyfw4beNYXA2vHXxSJzWqEBufdsSyVM3Jlx5w/viewform).
- Fixtures for over 1,800 leagues. Check-in at the ground, with a "Stadium mode" for weak signal.
- Missing fixtures come from volunteers through a Google Form, "on irregular intervals". People can also add a game manually afterwards.
- New stadium requests need a description and, since 29 May, no longer have to be near an existing stadium. Self-defined clubs were de-duplicated and unused ones removed in version 27.3 (13 Oct).
- Users upload photos to a match.
- Complaint. "A LOT is missing", a US fan who couldn't find MLS games (Aug review). History before last season is paywalled.

Ground Hoppers. iOS listing, read 7 Dec 2026, version 1.31.0 about 5 Dec (https://apps.apple.com/app/id6761360137).
- Check-in opens 2 hours before kickoff and closes 160 minutes after.
- A missing match is created from search, past or upcoming. The form asks team, competition and ground. The home team's ground is prefilled. A new ground needs only a name, with "Sports ground [town]" suggested.
- The creator can edit date, time and ground only until anyone else has checked in.
- 3 photos per check-in free, 10 photos and 3 videos on Pro, drag to reorder, first is the cover. Visibility per check-in is public, friends or only me.
- Grounds get star ratings by atmosphere, view and food.

MLB Ballpark. iOS listing, read 7 Dec 2026, version 15.13.0 on 18 Nov (https://apps.apple.com/us/app/id513135722). MLB owns the catalogue. Check-in for rewards and a "My History" of visits. Historical check-in back to 1903 via "+" on My History, as quoted in a review, not confirmed on the listing. Reviewers report losing past check-ins and photos in earlier changes.

Worth copying. Ground Hoppers' rule that a creator can freely fix their event until someone else logs it, then it becomes shared and edits go through review. A prefilled venue from the home team or headliner. A check-in window as an optional "verified attendance" badge, never a requirement for logging.

## Comedy and other theatre diaries

- Theatregoer. iOS listing, read 7 Dec 2026, 4.7 from 6 ratings, version 7.2.0 on 29 Nov (https://apps.apple.com/us/app/id1540656306). Fully personal, no shared catalogue. Show, time, theatre, seats, price and fees, tickets from email, spreadsheet import, custom posters. Reviewers asked for regional and off-Broadway categories and per-show currency.
- No audience-side comedy diary was found. Bitbook (https://apps.apple.com/app/id1672879200) and Joktor (https://apps.apple.com/ca/app/joktor/id6520393668) log shows for performers, and Comedy Seen (https://apps.apple.com/us/app/comedy-seen/id1606669167) is a social network for the scene, all read 7 Dec 2026. This looks like open ground for Encore, and comedy will have the most missing events since nobody catalogues open mics or club nights.

## Complaints in one list

| Complaint | Where | Date |
| --- | --- | --- |
| Duplicate shows on my profile | Concert Archives reviews | Apr 2023, Oct 2024 |
| Two same-night shows merged into one | Concert Archives suggestion thread | Jun 2023 |
| Adding past concerts painful and unintuitive | Concert Archives review | listing read Dec 2026 |
| Forced to log openers or every festival act | Concert Archives reviews | listing read Dec 2026 |
| Regional show or city missing, no way to add | BroadwayWorld forum | Oct 2025 |
| US games missing, "built for Europeans" | Futbology review | Aug 2026 |
| No delete button for my own mistake | setlist.fm forum | Jul 2023 |
| Venue renamed or wrongly closed blocks a log | setlist.fm forum | Feb 2020 |
| Photos only on a paid tier | Mezzanine, Gigvault, Ground Hoppers | listings read Dec 2026 |

No Reddit threads came back from search on these flows, so the complaints above come from App Store reviews and each site's own forum.

## What Encore could copy

1. Search must come before create, and the create button lives at the bottom of the search results, prefilled with what was typed. Concert Archives users asked for this in Oct 2025 after years of duplicates.
2. A new event needs only what a person remembers on the spot. Acts, venue and date. Everything else is optional and nudged later with a "Gaps" list like Concerts Remembered.
3. When the typed act, venue and date are close to an existing event, show it as "Is it this one?" before creating. Same venue and same date is the strongest match.
4. The person's log saves at once and never waits on review. Gigvault shows the pending show in the person's own diary at once.
5. The creator can fix the event freely until a second person logs it. After that, edits are shared with history and a reason. That's Ground Hoppers' rule plus setlist.fm's sources.
6. An event nobody else logs and the creator deletes simply goes away, like Concert Archives.
7. A "Who did you see?" step defaults to the billed lineup and lets the person untick openers or swap in an understudy. It answers the commonest Concert Archives complaint and BroadwayWorld's best feature in one step.
8. A festival or multi-day event is a parent with one child per act or day, and the person ticks what they saw, like Gigvault.
9. Labels for "early show" and "late show" so two shows on one night at one venue are two events, not a duplicate. setlist.fm and Concert Archives both learned this.
10. Venues are created inline from the event form with a name and city only, and keep their names over time. setlist.fm's separate venue page and Concert Archives' late Groupings are the cautionary tales.
11. Placeholder venues "Unknown venue" and "Private venue" stop people inventing junk ones.
12. Report and merge for duplicates, with a merge done by trusted users and undoable. Every product that skipped this had to build it later.
13. Photos belong to the person's log with their own visibility, and the event page shows ones people chose to share. Anyone can report a photo.
14. Lock the most-logged events and acts to trusted editors, as Songkick does for big artists and setlist.fm for restricted setlists. Newer users' edits become suggestions.

## What Encore could avoid

- Sending a person to another site or a separate page to create an artist or venue.
- Requiring every act on the bill to be logged.
- A delete that only staff can do through a forum.
- A closed catalogue with no route for the regional theatre, local club or lower-league game.
- Paywalling the first photo, which every complaint list ties to "why bother logging".

## Smallest useful event page

Required to create
- **Kind**, one of concert, festival, sport, theatre, comedy, other. It changes the labels below, such as acts versus teams versus cast.
- **Who performed**, at least one act, team or show name, picked or created inline.
- **Venue**, name plus city, picked or created inline, with Unknown and Private as options.
- **Date**, the day it happened, with an optional early or late show label.

Filled in later by anyone, all optional
- Full lineup or teams in billing order, with a role per act (headliner, support).
- Event name when it differs from the headliner, such as a tour, festival or match name.
- Parent event for a festival day or a tour.
- Setlist, score or cast list.
- Start time.
- Shared photos chosen from people's logs.

Kept on the person's log, never on the shared page
- Rating, review, notes, seat, who they went with, which acts they saw, private photos.

Kept by the system
- Who created it, an edit history with a reason on each change, and how many people logged it, which drives whether it's locked.
