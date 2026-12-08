# How logging apps build their catalogue from user contributions

Research notes for Encore, the Letterboxd for live events. Written 7 December 2026.

Encore plans to start with no outside data source. The first person to log a concert, game, play or comedy show creates its shared page (performer, venue, date, image, basic details) and later people improve it. These notes look at how other logging and rating apps handle the moment a person can't find the thing they want, and what happens to that page afterwards.

Every source is dated in the list at the end. Many official help centres (Discogs, Untappd, RateYourMusic, Hardcover, Concert Archives guidelines) refuse automated reads, so for those pages the notes rest on search excerpts of the official text. Where a claim comes from a forum or a third party it says so.

## The short version

- Letterboxd never let people add films. It borrows TMDB's catalogue, so the "missing film" flow is "go to another website, make an account there, add it, then come back". That only works because TMDB already existed and has a huge volunteer base. Encore has no such neighbour for live events, so it has to be its own TMDB.
- The two closest analogues to Encore are setlist.fm and Concert Archives, both of which catalogue live shows from user additions. setlist.fm runs as an open wiki with a mandatory source on every edit and locks on popular pages. Concert Archives lets ordinary users add only shows they attended, and deletes a new show automatically if its creator removes it and nobody else has it saved.
- The apps split into three moderation shapes. Open edit that goes live at once (TMDB, setlist.fm, Discogs, Wikipedia for most pages). Submit and wait for a moderator (RateYourMusic, Goodreads since 2022 for non-librarians, IGDB behind Backloggd). Trusted editors in tiers (Goodreads librarians, Hardcover librarians, Untappd regional moderators, setlist.fm experienced users).
- Every app that started open and grew either added tiers of trust or narrowed who can create. Goodreads took manual adding away from ordinary members in June 2022 because of low quality and duplicate records. RateYourMusic caps how many submissions can wait in its queues because moderators can't keep up.
- For a small new app the cheapest shape that stays clean is open creation inside the logging flow, edits that go live at once, a short required set of fields, a source link, a visible history with one-tap revert, and a duplicate check before create. Review queues cost the most staff time and slow the first person down at exactly the moment they are deciding whether the app is worth it.

## Letterboxd and TMDB

### Where Letterboxd's films come from

Letterboxd imports its whole film catalogue from TMDB (The Movie Database) through TMDB's API. The founders chose TMDB over IMDb because IMDb's data licence was too expensive (Wikipedia and The Ringer, 2020). Letterboxd's own film data page says changes made on TMDB show on Letterboxd within 30 hours.

Letterboxd's support article on missing films gives the detail. Letterboxd imports once a day, TMDB's API has a six hour cache, so a change can take up to 30 hours. It imports every non-compilation title from TMDB's Movies section daily, plus some adult titles. Limited series and miniseries from TMDB's TV section are added by hand on request. Entries TMDB marks as "Video" are generally skipped unless they have a theatrical release date. This matters for Encore's territory because TMDB files concerts and stand-up specials as "Video", so most of them never reach Letterboxd. A TMDB forum user reported exactly that.

### What a Letterboxd user does when a film is missing

1. Search Letterboxd and find nothing. There is no "add film" button anywhere on Letterboxd.
2. Go to themoviedb.org, make a TMDB account, search TMDB to confirm the film isn't there, and add it (flow below).
3. Copy the new TMDB ID from the TMDB address and visit letterboxd.com/tmdb/ followed by that ID. This forces an immediate import and redirects to the new Letterboxd film page.
4. If the shortcut fails or the film doesn't qualify, wait up to 30 hours for the daily import, or email data@letterboxd.com with the TMDB link and ask for a manual import.

TMDB threads from September 2025 and January 2026 show people still reporting that the shortcut sometimes fails and films take days to appear. TMDB staff consistently answer that TMDB doesn't push anything to Letterboxd and import problems go to Letterboxd.

### Edits, images and duplicates on the Letterboxd side

- Corrections to film data are made on TMDB, never on Letterboxd.
- Posters come from TMDB. A Letterboxd user can choose a different TMDB poster or backdrop for their own view of a film, and reset it later.
- A duplicate Letterboxd page is flagged with the Report flag beside the running time. Letterboxd staff merge the two and keep every like, review and log from both pages.

### TMDB's own add flow

From TMDB's Contribution Bible, New Content section (undated page, read December 2026).

1. Search TMDB thoroughly first.
2. Check the title belongs in the Movie section. Theatrical films, direct to video, festival films, professional digital releases and one-off TV specials qualify. Concerts and stand-up are allowed only marked as "Video". Fan edits, most music videos, YouTube uploads, live sports (with some pay-per-view exceptions), AI generated films and alternative cuts are refused.
3. Set your default language, since the new entry's original language is taken from it.
4. Press Add New Movie. Only the original title and an overview are required.
5. Press Finish once and wait, because extra presses create duplicates.
6. Fix the defaults (status is always set to Released) and add images and confirmed data.
7. If you later find it already existed, report it with the Report button.

New entries go live straight away. Moderators remove ones that break the rules afterwards and send the creator a private message saying the entry "did not meet our new content guidelines". Amateur entries can be contested by replying with an independent online source.

### Who edits TMDB, locks and moderation

From the Contribution Bible, General section (undated, read December 2026).

- Any logged-in user can edit any movie, show, person or collection, and the edit goes live at once.
- Volunteer content moderators handle most data problems. They lock fields they consider confirmed (a TMDB moderator's example is genres) and also lock a field to stop vandalism. A user who thinks a lock is wrong files a report with a source rather than editing.
- Edit wars are discouraged. The Report button opens a public discussion on the entry. One report per issue, include official sources, check the change history and existing reports first. Replies can take weeks or months, and a request can be bumped after six months.
- Sources are ranked. The original distributor in the original country is preferred, on-screen credits are most reliable for cast and crew, and IMDb, Wikipedia and fan sites are only a fallback.
- Every entry has a change history, and the Bible tells people to read it before editing or reporting.
- Bans and suspensions cover spam, sabotage, deliberately wrong edits and self-promotion.
- I found no published trust levels or edit limits for new TMDB accounts. A September 2024 forum suggestion to hold a new account's first 100 image uploads for approval does not appear to have been adopted.

### TMDB images

- Several images per entry, uploaded by users as JPG under 14MB, desktop only.
- Users vote images up or down. The top voted poster is the primary one, and asking moderators to override it is allowed only when the top voted poster is poor.
- New uploads can sit with an orange border meaning "pending moderation".
- Wrong or misplaced images are reported with a link. Duplicates keep the larger image if quality is fine, and moderators make the final call.

## Untappd

### Beers

1. A person checking in searches for the beer.
2. If it isn't there, the "Can't find the drink?" link at the bottom of results opens the add form. On the web it reads "Don't see the beer you're looking for?".
3. Required fields are beer name, brewery and style. ABV, IBU and description are optional.
4. Every drink must belong to a producer. If the brewery is missing, the person creates it in the same flow.
5. The beer is created and the check-in goes ahead.

### Duplicates and edits

- Anyone can open a beer or brewery page, choose Flag as Duplicate from the three dot menu, search for the matching item and submit. On the web it is Propose Duplicate.
- Proposals go to a volunteer moderator for the person's region. Untappd's moderator FAQ says moderators are unpaid volunteers who talk over Slack, are added in batches when workload needs it, and mostly stick to their own area.
- Breweries that claim their page get a Merge tool for their own beers. They pick a master listing and submit, an Untappd admin approves usually within 24 to 48 hours, and while it waits the beer stays searchable and check-ins continue. Duplicates across two breweries (a collaboration or guest tap) go to Untappd staff.
- Reddit users who say they work with Untappd describe moderator tiers (M2, M3) where only the higher tier sees the whole merge list, and a weekly edit request thread exists in r/Untappd because requests back up. Treat the tier names as community reports.

### Images and venues

- Label images from a verified brewery account apply at once. Label images from anyone else go into Untappd's moderation queue first.
- Untappd doesn't keep its own venue database. All place data comes from Foursquare. A missing bar is added on Foursquare, the person checks in there on Foursquare, then Untappd creates the venue page once someone checks in. Untappd's help says to wait 24 hours before asking for help. This is the one place Untappd chose borrowed data over user creation, and it is the same choice Encore faces for venues.

## Goodreads

### Adding a book

Goodreads fills most of its catalogue from automated publisher and retailer feeds. Manual adding is the fallback.

- Before June 2022 any member could press "Add a new book" at goodreads.com/book/new after a search found nothing.
- A Goodreads staff announcement dated 9 June 2022 stopped that from 20 June 2022. Members without librarian or author status can no longer add editions by hand. The stated reason was that manually added records were often low quality, didn't meet the standard for a valid book record, or were duplicates. Automated feeds still create editions.
- A member who can't find a book now posts a request in the Goodreads Librarians Group with the details, and a volunteer librarian adds it.
- The same announcement locked ISBN and ASIN once filled, so even librarians can't change them. A librarian or the author can only fill one that is missing.

### Librarians

- Librarians are volunteers who apply in the app. The application includes a quiz on the Librarian Manual. A 2021 blog says applicants needed 50 shelved books, and forum threads from several years describe waits of weeks to months with no message if refused. I could not confirm the current threshold.
- Librarians edit records, upload covers, and combine editions of the same work. Combining is librarian only. A member who spots two editions that should be combined posts both links in the Librarians Group asking "combine A with B".
- Adding through "Add a new edition" on an existing book does not combine it automatically. A librarian still combines it by hand.

### Hardcover, a newer book app, for comparison

Hardcover, a younger Goodreads alternative, chose tiers when it opened editing. Its librarian features went live on 5 May 2023 and the programme was announced in its June 2023 report. Founder Adam Fortuna's librarian post describes four levels. Any reader can mark books, authors and series as duplicates and staff merge them behind the scenes. Editor librarians can add data and edit most fields. Librarians can edit any field. Librarian managers merge duplicates and see readers' reports. Regular readers can't edit existing book data at all. The podcast Hardcover Live discusses the trade-off between letting users edit and stopping spam.

## Discogs

### How the catalogue started

Founder Kevin Lewandowski started Discogs in 2000 as a catalogue of his own electronic music records, run from a computer in his closet (VICE interview, Wikipedia). The marketplace only came in late 2005. The catalogue was built by contributors for five years before there was a commercial reason to visit.

### Adding a release

1. Search for the release. Discogs guidelines require the exact release in hand. A submission without visual proof can be removed until an image is supplied.
2. Start a submission. The Quick Start Guide tells new contributors to stick to the minimum required fields for their first ones.
3. Save as a draft, then press Preview / Submit.
4. The submission goes live immediately. The Contributing article tells people to double check before submitting for that reason.

### Voting and history

- Other users vote on the whole release, not just the latest edit, on a scale from "Entirely Incorrect" to "Correct and Complete". Voting rights are earned automatically through activity and new users can't vote.
- A release nobody has voted on shows yellow. One voted as needing changes shows red on its label, master release, collection and wantlist pages. One voted correct shows no colour.
- Voters can pull an invalid submission out of the database and back to draft, and the contributor is told. An "Entirely Incorrect" vote on an edit can revert it.
- Every release has a History / Discuss / Vote page listing every edit with its notes. Contributors are told to read it before editing, and discussion happens there.
- The Contributor Improvement Program is an automated check that puts a contributor's submissions under closer review. Discogs' FAQ links to a page on how to get out of it, which I couldn't read.

### Images

- Images are optional on most submissions, required for releases with a future date.
- Uploaders confirm the image is public domain or fair use (cover art or label scans). Watermarks and generic sleeves are banned. A third-party copy of the inline help gives the limits as wider than 150 pixels, at most 4MB, JPG, GIF or PNG.
- An image upload earns one contributor rank point, a full submission three.

### Duplicates

Releases group under a "master release" that gathers every version of one album. Duplicates of the same pressing are flagged in the release's discussion and merged by voters and staff.

## RateYourMusic

RateYourMusic's own wiki and FAQ pages refused automated reads, so this rests on the wiki excerpts in search results and community sources.

- Anyone with an account can submit a new artist, release or correction. Most new and edited content waits for a moderator before it goes live (Wikipedia's article and the site's own description).
- Submissions sit in queues by type (releases, corrections, artist profiles, genres). A moderator can approve, deny or ask for changes, and the submitter is expected to respond in the submission's comments. A forum thread describes "Waiting for submitter action" as a state that drops out of the main queue until the submitter replies.
- The RYM wiki page on queue limits (about February 2025) says each queue has a total cap and each user a cap on pending items. When a queue is full nobody can submit to it until moderators clear some. The limits are set from moderator capacity.
- Genre submissions stay at least two weeks before approval. Profile submissions need four votes plus a moderator.
- Forum posters say auto-approval is not being given to users. The r/rateyourmusic wiki bans asking people to upvote or approve submissions.
- The general complaint in RYM forums is queue backlog. A thread titled "Correction queue submissions growing non-stop" is typical.

## Backloggd and Serializd

Both borrow their catalogue, like Letterboxd.

- Backloggd takes all game, company and platform data from IGDB, the community games database owned by Twitch. A missing game is added on IGDB with a Twitch account. Once an IGDB moderator approves it, Backloggd pulls it in, and searching Backloggd for it triggers the import. Backloggd's page says approved changes show "immediately", and backers or admins can force a refresh. One developer on itch.io reported IGDB approval took about a day.
- Serializd uses TMDB for TV shows in the same way. I did not find a current Serializd help page to confirm the exact flow.

Neither app has an edit, image or duplicate process of its own. Their lesson for Encore is the cost of borrowing. Users have to learn a second site's rules and wait on someone else's queue.

## The closest analogues, setlist.fm and Concert Archives

These weren't on the original list but they catalogue exactly Encore's kind of event from user additions, so they are the most useful reference.

### setlist.fm

- 100% user generated, about 9.7 million setlists, 434,000 artists, 426,000 venues and 214,000 festivals as of January 2026. Owned by Live Nation. The publisher described the model as a wiki where "if there's something that a member of the community gets wrong, someone will fix it" (Chartmetric interview, 8 January 2026).
- Adding a missing show. Search first, sign up, read the guidelines, press Add setlist, pick the artist, date and venue, add songs. Future events can be added without songs. Assumed setlists copied from other nights of the tour are banned.
- Artists are not created on setlist.fm. A new artist is added on MusicBrainz and then becomes available. Venues are created on setlist.fm through an Add Venue page, with a strict naming format (venue, city, state code, country for the US and Canada).
- Every edit needs a source, made mandatory for all users. The guidelines (last updated 10 February 2026) say to explain why, not what, and rank sources from full recordings down to ticket stubs. "I was there" is accepted for venue corrections and songs a person remembers. AI chatbot answers and "typical setlist" sites are banned as sources.
- Anyone can edit most setlists. Some are restricted to experienced users. A user without access submits a suggestion for review, and accepted suggestions raise their editing experience.
- Duplicates have their own report links for setlists and venues. Before reporting a duplicate venue the person checks it isn't a former or future name, because renamed venues are kept as separate venues by design. Two shows by one artist on one day need set times and a label such as "First show of the day", or one is deleted as a duplicate.
- Moderation is 37 named volunteer moderators (blue badge), admins (red) and "roadies" (purple) who specialise in an artist or venue. Disputes go to the support forum or the setlist's comments, and every setlist shows its edit history.

### Concert Archives

- Users add concerts they attended. Unverified users can only add concerts they personally attended. If an unverified user creates a new concert and then removes it from their own list, and nobody else has saved it, it is deleted automatically. Concerts from verified accounts (bands, venues, historians) and from trusted imports are exempt.
- Duplicates are handled by a "Big Clean" project and aliases for bands, venues and places, so an alternate name finds the existing record. A Report Issue link sits in the site navigation. Users in its feedback forum still ask for a way to flag and merge duplicates themselves.
- It later added a setlist.fm import, which shows a small catalogue app eventually reaching for outside data even after starting user built.

## Wikipedia style open editing and Discogs style review

### Wikipedia

- Most pages accept edits from anyone, live at once. Damage is fixed after the fact by watchers and revert tools.
- Creating a brand new article needs an "autoconfirmed" account, at least four days old with at least ten edits. This became permanent after a 2017 to 2018 trial. Newer users submit a draft through Articles for Creation and wait for review.
- Pages that attract vandalism can get "pending changes" protection. Edits from new and logged-out users are held until a reviewer accepts them, while autoconfirmed users' edits go live at once. Wikipedia advises against using it on busy pages because the backlog grows faster than reviewers clear it.

### Which suits a small new app

Open edit with fast revert suits a small app better than submission review.

- A review queue needs someone awake to clear it. RateYourMusic, with a large volunteer base, still has to cap its queues. Goodreads' librarian requests wait weeks. A two person team can't promise that turnaround, and a person who logs a show and sees "pending" is likely to leave.
- On Encore the person creating a page was at the event and is logging it for themselves. Their log should never wait on anyone. The shared page can be imperfect for a while and still be useful.
- Wikipedia's own split is the useful middle ground. Edits are open, while creating something new, or editing a page that is being vandalised, needs a little history. Encore can copy that split once it has abuse to react to.
- Discogs style voting only works once there are enough experienced users to vote. It also adds a public "this is wrong" colour to pages, which matters on Discogs where money changes hands on the exact pressing and matters much less for "was this the 12 March show".

## The cold start for user built catalogues

- Most apps people think of as "user built" borrowed or bought a catalogue at launch. Letterboxd (TMDB), Backloggd (IGDB), Serializd (TMDB), Untappd venues (Foursquare) and Goodreads (publisher and retailer feeds) all did. Encore has chosen not to.
- The ones that truly started empty began with the founder's own collection in a narrow niche. Discogs began as Lewandowski's electronic records and only later opened to every genre (Discogs, 2000). setlist.fm's early database held mostly recent concerts when it launched in September 2008 (Springwise). MusicBrainz began in 2000 to replace CDDB after it went closed, so its contributors had a reason to type in what they already owned.
- Chris Dixon's "Come for the tool, stay for the network" (31 January 2015) is the standard framing. A single player tool, here a personal diary of shows, is useful before anyone else is on the app, and the shared catalogue grows as a side effect. Encore's design already follows this, since the first logger gets value from their own log whether or not anyone improves the page.
- Andrew Chen's The Cold Start Problem (7 December 2021) argues for starting with one small "atomic network". For Encore that suggests one city, one scene or one kind of event (say comedy in one city) where a few dedicated people's logs fill most of the catalogue, rather than spreading thin across every concert in the world.
- A small "Letterboxd for stand-up" app, Standupd, posted on Indie Hackers that it reached 1,246 specials and was asked whether it seeded them by hand. I couldn't read the post itself, but it shows the founder-seeding question comes up for every small app in this space.

## Comparison of the patterns

| Pattern | Who uses it | What a person sees when adding | Moderation cost for a small team | Main risk |
|---|---|---|---|---|
| Borrow an outside catalogue | Letterboxd, Backloggd, Serializd, Untappd venues | "Go add it on another site" | Near zero for data, but Encore has no source to borrow | Users bounce on the detour, and the outside site's rules decide what exists |
| Open edit, live at once | TMDB, setlist.fm, Wikipedia, Discogs (voting after) | Page appears immediately | Low and reactive. Someone watches recent changes and reverts | Vandalism and duplicates pile up unseen when nobody watches |
| Open edit with mandatory source | setlist.fm, Discogs | A required "why" or link field on save | Low. Sources make disputes quick to settle | Filler sources, which setlist.fm warns users about |
| Edit, then community voting | Discogs, RateYourMusic profiles | Live at once, later marked correct or needing changes | Medium. Needs enough experienced voters | Voters don't exist yet in a new app |
| Submit and wait for review | RateYourMusic, IGDB, Goodreads for non-librarians, Wikipedia new articles from new accounts | "Pending" | Highest. Every addition needs a person, queues need caps | Backlog and first-time users leaving |
| Trusted editors in tiers | Goodreads, Hardcover, Untappd, setlist.fm experienced users | Some fields or pages greyed out | Medium, falling over time as volunteers take over | Gatekeeping and slow onboarding of new editors |
| Locked fields or pages | TMDB, Goodreads ISBN, setlist.fm popular setlists | A lock icon and a "report" route | Low per lock, staff decide what to lock | A wrong lock needs a report to undo |
| Creator-owned until someone else uses it | Concert Archives | Page exists, vanishes if creator removes it and nobody else saved it | Very low, the junk cleans itself up | Rare legitimate events lost |
| Owner claims the page | Untappd breweries, Concert Archives verified bands and venues | Verified badge, owner edits apply at once | Low after verification, verifying owners costs time | Owners editing in their own favour |

## UX details worth copying

- **Search before add, inside the logging flow.** Untappd puts "Can't find the drink?" at the bottom of search results, so adding is the natural next step and the person has already seen what exists. setlist.fm and TMDB both say "search first" in their rules, which is weaker than building it in.
- **Duplicate check on create.** TMDB warns against double pressing Finish because it makes duplicates. Encore can go further. When the person enters performer, venue and date, show existing events with the same performer within a day or two at the same venue or city and ask "Is it one of these?" before creating.
- **Very few required fields.** TMDB needs only a title and overview. Untappd needs name, brewery and style. For Encore that is performer, venue and date, plus the event kind. Everything else can be filled later.
- **Parent records created in the same flow.** Untappd lets the person create a missing brewery while adding the beer. Encore should let a person add a missing performer or venue without leaving the log.
- **Aliases on performers and venues.** Concert Archives uses aliases so an alternate name finds the existing band or venue. setlist.fm keeps renamed venues separate and names each show's venue as it was called on the night. Both stop duplicates from spelling variations.
- **A source link on edits.** setlist.fm makes an edit comment mandatory and lists good and bad sources. For Encore a ticket photo, an official listing, a review link or "I was there" covers most cases.
- **Per-page edit history with revert.** Discogs (History / Discuss / Vote page), TMDB (change history) and setlist.fm all show every change with who made it and why. One tap revert is what makes open editing cheap.
- **Report button that opens a discussion on the page.** TMDB's report becomes a public thread on the entry. Untappd's Flag as Duplicate asks the person to pick the matching item, so the moderator gets a ready pair to merge.
- **Merges that keep everything.** Letterboxd's staff merges keep every like, review and log from both pages. Untappd keeps check-ins flowing while a merge waits. On Encore a merge must keep every person's log.
- **Images voted, not overwritten.** TMDB keeps several posters and the top voted one shows. That avoids edit wars over the picture and lets a better photo win without deleting anyone's upload. Label images from unverified users wait for review on Untappd, which is a cheap place to spend moderation since images carry the most abuse risk.
- **Locks for settled facts.** TMDB locks confirmed fields, and Goodreads locks ISBNs once filled. For Encore the date and venue of a well-logged event are good candidates once enough people have logged it.
- **Clear scope rules.** TMDB and setlist.fm both say plainly what is out of scope (fan edits, assumed setlists, rehearsals). Encore needs a one page "what counts as an event" before the first disputes arrive.
- **Self cleaning for junk.** Concert Archives deletes a new unverified concert once its only logger removes it. Encore can do the same for an event page with no logs and no edits from others.

## What this suggests for Encore

- Let anyone create an event page from the log flow, live at once, with performer, venue and date required and a duplicate check before create.
- Let any signed-in person edit, live at once, with a short "source or reason" field and a public history page with revert.
- Keep images as several uploads with votes, and hold images from brand new accounts for a quick look, since that is the cheapest place to stop abuse.
- Start with founders and early fans as the trusted editors who watch recent changes. Add tiers (Hardcover style) or locks (TMDB style) only when vandalism actually shows up, the way Wikipedia added autoconfirmed creation only after a trial.
- Avoid a submission queue. Every app that uses one is fighting its backlog, and Encore's first logger shouldn't wait.
- Seed one atomic network by hand, such as one city's comedy or one venue's season, so early users find their shows already there.

## Gaps and things I couldn't confirm

- RateYourMusic's own help and wiki pages refused automated reads. Its flow comes from wiki excerpts in search results, its Wikipedia article and forums.
- Discogs, Untappd, Hardcover and Concert Archives help pages also refused automated reads. Their claims rest on search excerpts of the official text.
- The current Goodreads librarian application threshold. The 50 book figure is from a 2021 blog.
- Whether Letterboxd's founders ever added films themselves before relying fully on TMDB.
- Serializd's current missing-show flow.
- The Standupd post's own content.

## Sources

Dates are publication or last-updated dates where the page shows one. Pages with no date say "undated" and were read on 7 December 2026. Dates of TMDB forum threads come from the thread's ID, which encodes when it was created.

Letterboxd and TMDB
- Letterboxd, Film data, undated. https://letterboxd.com/about/film-data/
- Letterboxd Support, "I see a film entry on TMDB, why isn't it on Letterboxd?", about September 2026 (shown as 98 days old in December 2026). https://support.letterboxd.com/hc/en-us/articles/15269062752783-I-see-a-film-entry-on-TMDB-why-isn-t-it-on-Letterboxd
- TMDB Contribution Bible, General, undated. https://www.themoviedb.org/bible/general
- TMDB Contribution Bible, New Content, undated. https://www.themoviedb.org/bible/new_content
- TMDB Talk, "Films aren't on Letterboxd and won't import", 5 September 2025. https://www.themoviedb.org/talk/68ba4cc877e17450c398b001
- TMDB Talk, "film isnt being moved to letterboxd after 3 days", 27 January 2026. https://www.themoviedb.org/talk/69792c369f3913fc576b073b
- TMDB Talk, moderator on locking and reporting locked fields, December 2017. https://themoviedb.org/talk/5a367db60e0a264cc11d15cc
- TMDB Talk, suggestion to review new users' images, 3 September 2024. https://www.themoviedb.org/talk/66d71ded57b3f5a5c9f71246
- Wikipedia, Letterboxd (TMDB chosen over IMDb on cost), read December 2026. https://en.wikipedia.org/wiki/Letterboxd
- The Ringer, "The Future of Film Talk Is on Letterboxd", 18 September 2020. https://www.theringer.com/movies/2020/9/18/21444082/letterboxd-film-discussion-site-streaming-movies

Untappd
- Untappd Help, Add a New Beer or Brewery, undated. https://help.untappd.com/hc/en-us/articles/360034392751-Add-a-New-Beer-Brewery
- Untappd Help, Moderator Program Information FAQ, undated. https://help.untappd.com/hc/en-us/articles/360034535511-Untappd-Moderator-Program-Information-FAQ
- Untappd Help, Breweries, how do I manage my beers, undated. https://help.untappd.com/hc/en-us/articles/360033797752-Breweries-How-do-I-manage-my-beers-on-Untappd
- Untappd Help, venues come from Foursquare, undated. https://help.untappd.com/hc/en-us/articles/360034403331
- Untappd Help, Create beers with labels in one step, undated. https://help.untappd.com/hc/en-us/articles/46169645523604
- r/Untappd weekly edit request posts, 30 September 2024 and 17 March 2025 (community source). https://www.reddit.com/r/Untappd/

Goodreads and Hardcover
- Goodreads Librarians Group, "Announcement, changes to manually adding books, editions and restricting", 9 June 2022. https://www.goodreads.com/topic/show/22237512-announcement-changes-to-manually-adding-books-editions-and-restricting
- Goodreads Librarians Group, combine requests and adding editions threads, 2015 to 2020. https://www.goodreads.com/topic/show/1578100-adding-new-editions-of-existing-books
- Goodreads Librarians Group, librarian application threads, various years. https://www.goodreads.com/topic/show/22601267-why-wasn-t-my-application-to-be-a-librarian-accepted
- P. M. Gallardo, "How to become a Goodreads librarian", 1 April 2021 (personal blog). https://diarium.usal.es/pmgallardo/2021/04/01/how-to-become-a-goodreads-librarian/
- Hardcover, "Librarian" blog post by Adam Fortuna, undated, librarian features live 5 May 2023. https://hardcover.app/blog/librarian
- Hardcover, Report for June 2023. https://hardcover.app/blog/hardcover-report-for-june-2023
- Hardcover, FAQ, undated. https://hardcover.app/pages/faq

Discogs
- Discogs Support, Contributing to Discogs, undated. https://support.discogs.com/hc/articles/360004017654
- Discogs Support, Database Guidelines 20, Voting Guidelines, undated. https://support.discogs.com/hc/en-us/articles/360005055593-Database-Guidelines-20-Voting-Guidelines
- Discogs Support, Database FAQ (English and French), undated. https://support.discogs.com/hc/en-us/articles/360004936634-Database-FAQ
- Discogs Support, Quick Start Guide for New Contributors, undated. https://support.discogs.com/hc/en-us/articles/360004051893
- Discogs Support, Overview of How Discogs Is Built, undated. https://support.discogs.com/hc/en-us/articles/360008545114-Overview-Of-How-Discogs-Is-Built
- VICE, interview with Kevin Lewandowski, read December 2026. https://vice.com/en/article/discogs-interview-vinyl-records-marketplace
- Wikipedia, Discogs, read December 2026. https://en.wikipedia.org/wiki/Discogs

RateYourMusic
- RYM wiki, Submission queue limits, about February 2025 (shown as 668 days old). https://rateyourmusic.com/wiki/RYM:Submission%20queue%20limits
- RYM wiki, Artist profile queue moderation, undated. https://rateyourmusic.com/wiki/RYM:Artist%20profile%20queue%20moderation
- RYM wiki, Add a genre, undated. https://rateyourmusic.com/wiki/Music:Add%20a%20genre
- RYM forum, "Correction queue submissions growing non-stop", undated. https://rateyourmusic.com/discussion/rate-your-music/correction-queue-submissions-growing-non-stop/4/
- Wikipedia, Rate Your Music, read December 2026. https://en.wikipedia.org/wiki/Rate_Your_Music
- r/rateyourmusic wiki, read December 2026 (community source). https://www.reddit.com/r/rateyourmusic/wiki/index

Backloggd and Serializd
- Backloggd, Game data, undated. https://backloggd.com/about/game-data/
- Backloggd, About and FAQ, undated. https://backloggd.com/about/
- itch.io forum post on IGDB approval time, several years old (anecdote). https://itch.io/profile/werchi

setlist.fm and Concert Archives
- setlist.fm Guidelines, last updated 10 February 2026. https://www.setlist.fm/guidelines
- setlist.fm FAQ, undated (mentions the August 2020 edit form). https://setlist.fm/faq
- setlist.fm Tutorial, undated. https://www.setlist.fm/tutorial
- Chartmetric, "Setlist.fm's Joe Fleischer on How Data Builds Community", 8 January 2026. https://hmc.chartmetric.com/setlist-fms-joe-fleischer/
- Springwise on setlist.fm launch, 2008. https://springwise.com/uncategorized/setlist
- Concert Archives, "Why did a concert that I added disappear?", undated. https://concertarchives.uservoice.com/knowledgebase/articles/2024593-faq-why-did-a-concert-that-i-added-disappear
- Concert Archives, Database Guidelines, undated. https://concertarchives.org/database-guidelines
- Concert Archives feedback forum, "De-dupe and standardize data", undated. https://support.concertarchives.org/forums/232754-general/suggestions/35197084-de-dupe-and-standardize-data

Wikipedia
- Wikipedia, Pending changes, read December 2026. https://en.wikipedia.org/wiki/Wikipedia:Pending_changes
- Wikipedia, Autoconfirmed article creation trial and its request for comment, 2017 to 2018. https://en.wikipedia.org/wiki/Wikipedia:Autoconfirmed_article_creation_trial
- Wikipedia, User access levels, read December 2026. https://en.wikipedia.org/wiki/Wikipedia:User_access_levels

Cold start
- Chris Dixon, "Come for the tool, stay for the network", 31 January 2015. https://cdixon.org/2015/01/31/come-for-the-tool-stay-for-the-network
- Andrew Chen, The Cold Start Problem, Harper Business, 7 December 2021. https://a16z.com/books/the-cold-start-problem/
- Indie Hackers, "I wanted Letterboxd for stand-up so I built Standupd", undated, not readable. https://www.indiehackers.com/post/i-wanted-letterboxd-for-stand-up-so-i-built-standupd-73557dc662
- MusicBrainz, About and Wikipedia history, read December 2026. https://en.wikipedia.org/wiki/MusicBrainz
