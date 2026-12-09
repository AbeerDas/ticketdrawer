# TicketDrawer

Letterboxd for live events. Log every concert, festival, comedy show or play you have been to, with that night's record, your photos and videos, ratings for each part of it, a ranked list of all of them, and a scrapbook that gets a sticker from every night.

This repo holds the plan, the research behind it, a clickable prototype and the start of the iPhone app.

## Start here

1. Read `docs/concept.md` for the idea in one page.
2. Open the prototype. Download `prototypes/v0-concept/index.html` and open it in a browser. The concept sits on the left and a clickable phone on the right.
3. Read `docs/rfc-v1.md` for what the first version is and how it gets built.
4. Read `docs/decisions.md` for what is settled and what is still open.

## The idea in short

After a show, it scatters. Photos end up in the camera roll, the setlist is on a wiki and what you thought of the night is gone by morning. Tracking events before they happen is well covered by apps like Bandsintown. Keeping them after is not.

TicketDrawer is where the night goes afterwards. The name comes from the drawer people keep old ticket stubs in.

## What the first version does

| In v1 | Not in v1 |
| --- | --- |
| An account, with sign in by Apple, Google or an email code | Friends, follows and a feed |
| Logging a night, with a score per part and a place in your ranking | Sports |
| Photos and short videos on each log | Lists, year in review, recommendations |
| Shared event pages made by the first person who logs the night | Outside data such as Ticketmaster or setlist.fm |
| A one-page scrapbook on your profile, with one sticker per event | Payments and memberships |
| An iPhone app in Swift, then an Android app in Kotlin | The web version, which comes after both phone apps |

The app has three tabs.

- **Drawer.** The home screen, under the TicketDrawer name. One ticket stub per night with its photos, switched between by date and by rank.
- **Log.** Find tonight's event or make its page, then rate it, rank it and add photos.
- **Profile.** The scrapbook, where every night adds a sticker you can move, resize and swap.

## How it gets built

| Part | Pick |
| --- | --- |
| iPhone app | Swift with SwiftUI |
| Android app | Kotlin with Jetpack Compose, built after the iPhone app |
| Accounts and database | Supabase |
| Photos, videos and stickers | Cloudflare R2, which charges nothing for downloads, with a small Cloudflare Worker that gives out upload permission |
| Web hosting | Cloudflare Pages |
| Builds and app store submission | Xcode for iPhone, Android Studio for Android |
| Crash reports | Sentry |

Expo, which builds every platform from one codebase, was the first pick. The plan moved to native apps because they run faster, animate more easily and AI makes writing each screen twice cheap. Rules both apps need, like where a night lands in a ranking, live in the database so the apps can't disagree. `docs/rfc-v1.md` has the full trade-off.

It costs nothing to start. The apps run free on the iPhone simulator, the Android emulator and your own phones. On iPhone a free build stops opening after 7 days and needs rebuilding. The Apple developer account, $99 a year, is needed once friends with iPhones test it. Google Play is $25 once, for the store release.

## Where things are

| Path | What it holds |
| --- | --- |
| `docs/concept.md` | The idea in one page |
| `docs/rfc-v1.md` | The plan for the first version, product and technical |
| `docs/decisions.md` | What has been decided, what is still open, and why |
| `docs/ideas.md` | Ideas for later, starting with ways to make money |
| `docs/product/` | Screens, the ranking mechanic, what each kind of event records, and the data model |
| `research/` | One file per topic with the questions and findings, plus the raw notes behind them |
| `prototypes/` | Clickable phone prototypes |
| `ios/` | The iPhone app, in Swift |
| `AGENTS.md` | How to work in this repo, for people and coding agents |

## Status

| Area | State |
| --- | --- |
| Concept | First draft |
| Decisions | Seventeen made, eight open |
| Research | Data sources, the catalogue flow, naming, the stack and agent setup done. Competitors has questions only. |
| Prototype | One clickable phone prototype with night cards, photos and videos, logging, ranking and the scrapbook |
| iPhone app | The drawer, logging, ranking and the scrapbook run in the simulator, saved on the phone. Sign in, uploads and video are still to come. See `ios/README.md`. |

## The biggest risks

- **People don't go out often.** Most people see a handful of shows a year, so the app has to be worth opening between them. The scrapbook is the bet.
- **No catalogue of past events.** No free source lets a paid app keep past events, so people make event pages themselves. Nobody finds their show on day one.
- **Artist stickers belong to someone.** Stickers found online are fine for testing with friends but not for a public launch.

## Next steps

1. Register ticketdrawer.app and the social handles.
2. Show the prototype to five people who go to a lot of shows.
3. Build the iPhone app on the simulator, with sign in by email and Google, logging, the drawer and the scrapbook. Free.
4. Run it on your own iPhone. Free.
5. Add photos and videos with Supabase, R2 and the upload Worker, all on free plans.
6. Buy the Apple developer account, add Sign in with Apple and send builds to friends through TestFlight.
7. Build the Android app in Kotlin from the settled iPhone screens. Free.
8. Release to the App Store and Google Play, then build the web pages people share as links.

Gather a first set of stickers for about 20 artists along the way. They're kept in R2 and never in this repo. The full order and what each step costs are in `docs/rfc-v1.md`.

## Setting up to build

Open the repo in Claude Code and accept the plugins it offers. They teach coding agents SwiftUI, Android, Supabase and Cloudflare, and let an agent drive the iPhone simulator and Android emulator. Install Xcode from the Mac App Store first. `research/dev-setup.md` lists each plugin and the few steps left by hand.

## Ground rules

- This repo is public. No keys, tokens or private data go in it.
- Every claim in `research/` names its source and the date it was checked.
- A decision moves from open to made in `docs/decisions.md` with one line on why.
- Free first. Any service that costs money says so and what the free tier allows.
