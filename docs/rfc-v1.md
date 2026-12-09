# RFC 1, the first version

Status is draft. Product and technical plan for the first build, kept high level. Prices were checked on 8 December 2026 and are linked at the end.

## What v1 is

A phone app where you log the live events you went to, keep your photos and videos from each night, and grow a scrapbook on your profile with a sticker from every show.

| In v1 | Not in v1 |
| --- | --- |
| An account, with sign in by Apple, Google or an email code | Friends, follows and a feed |
| Logging a night, with a score per part and a place in your ranking | Sports |
| Photos and short videos on each log | Lists, year in review, recommendations |
| Shared event pages made by the first person who logs the night | Outside data such as Ticketmaster or setlist.fm |
| A one-page scrapbook on your profile, with one sticker per event | Payments and memberships, see `ideas.md` |
| iPhone and Android, plus the same app on the web in a phone frame | A laptop layout |

## Screens

Three tabs, the same as the prototype.

| Tab | What it shows |
| --- | --- |
| Diary | One wide card per night with its photos and videos. Switches between by date and by rank. |
| Log | Search for tonight's event, or make its page if nobody has. Then rate, rank and add media. |
| Profile | The scrapbook, then your counts and the top of each ranking. |

Each event page opens from its card in the diary or from search. An Events tab would show only what other people happened to log, since there is no outside catalogue, so it waits until friends and a feed exist.

## The main flows

### Signing up

1. Open the app and pick Apple, Google or email.
2. Pick a username and a display name.
3. Land on an empty diary with a prompt to log your first night.

Apple requires Sign in with Apple on iPhone when an app offers Google sign in, so all three are there by the App Store release. Sign in with Apple only works once the paid Apple developer account exists, so builds before that offer email and Google only.

### Logging a night

1. Search for the event. If it's there, pick it. If not, make its page from four facts, kind, who performed, venue and city, and date.
2. Add photos and videos from the camera roll, or take them in the app.
3. Score each part from 1 to 5, and add a note if you like.
4. Say whether you loved it, thought it was fine or didn't love it, then answer a few "which was better" picks to place it in your ranking.
5. The night unlocks a sticker set. One sticker lands on your scrapbook, and you can swap it for another from the set.

### The scrapbook

Your profile holds one scrapbook page. Every event you log adds one sticker to it. You drag a sticker to move it, pinch to resize it and twist to turn it. Positions are saved as fractions of the page's width, so the same page looks the same on a small phone, a large phone and the web.

If you logged The Weeknd, you get that artist's sticker set. A night with no set of its own gives a house sticker for its kind, like a ticket stub for a concert or theatre masks for a play.

### Stickers

Stickers are PNG files with see-through backgrounds, at most 512 pixels on the long side. Each set belongs to a performer, or to a kind of event for the house sets. A person on the team uploads sets through a simple admin page, or straight into R2 for now. Sticker files never go in the code repo, which is public.

Stickers attach to performers, not events, so an event's performer has to be a record of its own, not just text on the page. When someone makes a new event page, the performer field suggests performers that already exist, so "The Weeknd" and "the weeknd" end up as one performer with one sticker set.

## Stack

| Part | Pick | Why |
| --- | --- | --- |
| App | Expo, which is React Native with TypeScript | One codebase makes the iPhone, Android and web apps. Free, and the tool agents know best. |
| Navigation | Expo Router | Tabs and screens from files, and web links work for free |
| Scrapbook gestures | React Native Gesture Handler and Reanimated | Drag, pinch and twist at full speed, and both run on the web |
| Picking and taking media | expo-image-picker | Photos and videos from the camera roll or camera |
| Shrinking media before upload | expo-image-manipulator for photos, a capped quality setting for video | Keeps storage and data costs down |
| Video playback | expo-video | Plays clips in the cards |
| Accounts | Supabase Auth | Apple, Google and email codes built in |
| Database | Supabase Postgres | Events, logs, rankings and duplicate checks are plain tables and queries |
| Who can read what | Postgres row level security | Your log is yours, the event page is shared, rules sit beside the data |
| Photos, videos, stickers | Cloudflare R2 | Free to download from, so the cost of scrolling past photos stays at zero. See Storing photos and videos. |
| Upload permission | A small Cloudflare Worker | Checks the person's Supabase sign in and hands the phone a one-time link to upload one file straight to R2 |
| Builds and app store submission | EAS, Expo's build service | Free plan has a monthly allowance of builds |
| Web hosting | Cloudflare Pages on its free plan | The web app is a static site that talks to Supabase, and it sits with R2 and the Worker on one account |
| Crash reports | Sentry free plan | Know when the app breaks on someone's phone |
| Running the app while building | Expo development builds, run in the iPhone simulator through Xcode and the Android emulator through Android Studio | The same native project a store build uses, with no Expo Go limits |
| Letting a coding agent test | A mobile MCP server, which lets an agent open the simulators, tap through screens and take screenshots | The agent checks its own work on a real app screen |
| Finding slow screens | Xcode Instruments on iPhone, Android Studio's profiler on Android | Shows which part of a screen drops frames, such as the scrapbook while dragging |

### Why not Swift and Kotlin

A friend who ships a React Native app made with Expo recommends Swift for iPhone and Kotlin for Android instead. Their reasons are below.

- **It's faster.** Native apps run faster, and animations are easier to get right.
- **AI makes two apps cheaper.** With a good AI coding plan, writing the app twice costs much less than it used to.
- **Better tools.** Xcode's tools for finding slow code work best on a native app.

Their own app moved off Expo's managed setup. They now build and test it through Xcode for iPhone and Gradle for Android, because Expo got in the way.

Expo stays the pick for v1 for three reasons.

- **The web version.** Swift and Kotlin make two apps, and the web version would be a third, written from scratch. Expo makes all three from one codebase.
- **One version of each rule.** Every rule, like how a ranking places a night or how a duplicate event is caught, would live in two places and could drift apart.
- **The scrapbook is light work.** Gesture Handler and Reanimated run drags and pinches on the phone's own animation thread, which is enough for a page of stickers.

Expo's development builds produce the same Xcode and Gradle projects a native app has. So testing through Xcode and Gradle, and profiling with Instruments, work the same way without leaving Expo.

Swift becomes the better pick if v1 drops Android and the web and ships on iPhone only. Kotlin would then wait for later.

### Why Supabase over Firebase

Rankings, duplicate checks and "every event at this venue on this night" are ordinary database questions, which Postgres handles well and Firebase's database makes awkward. Firebase's bill is also harder to predict.

## Data

| Table | Holds |
| --- | --- |
| users | Username, display name, avatar |
| performers | One per act, with the names people spell it as |
| venues | Name and city |
| events | Kind, performer, venue, date, an early or late show label, who made it |
| event_records | The setlist, cast or sets, with an edit history |
| logs | One person's night, with their scores per part, note and ranking band |
| rankings | Each person's events in order, one list per kind |
| media | One photo or video on a log, with its file path, kind, size and length |
| sticker_sets | A performer or a kind of event, and the stickers in it |
| scrapbook_items | Which sticker, from which log, where on the page, how big, which way it turns, and what sits on top |

## Storing photos and videos

Photos shrink on the phone to about 2,000 pixels wide, roughly 400 KB each. Videos are capped at 30 seconds and 720p, roughly 8 MB each. That is short enough to keep costs low and long enough for the best song.

Files go to Cloudflare R2 rather than Supabase Storage. Downloads are what cost money as an app grows, because every time someone scrolls past a card the phone fetches its photos. Supabase charges for those downloads past 5 GB a month on its free plan, which is about 12,000 photo views. R2 charges nothing for downloads at any size.

To upload, the phone asks the Worker for permission. The Worker checks who the person is with Supabase and gives back a link that uploads one file to that person's folder. The phone sends the file straight to R2.

| Stage | Where files live | Holds | Cost |
| --- | --- | --- | --- |
| Friends testing | R2 free allowance | 10 GB, about 1,000 nights with four photos and one clip each | $0 |
| First real users | R2 paid | Anything past 10 GB | 1.5 cents per GB a month, so 100 GB, about 10,000 nights, is about $1.35 a month. Downloads are free. |
| Lots of video | Move video to Cloudflare Stream | Stream converts and plays video at every size | $5 per 1,000 minutes stored, $1 per 1,000 minutes watched |

The cards load small previews first and full photos only when opened, which keeps phones fast on venue Wi-Fi.

## Costs to launch

| What | Cost |
| --- | --- |
| Apple developer account | $99 a year |
| Google Play developer account | $25 once |
| Supabase | Free, then $25 a month once the free plan's limits or its pause after a week unused get in the way |
| Cloudflare R2 and Workers | Free up to 10 GB of files and 100,000 Worker requests a day |
| Expo builds | Free within the monthly allowance |
| Domain | About $15 a year for a .app |

## Testing on phones before the stores

Nothing has to be published to test on real phones, and nothing has to be paid for to start.

| Phone | Free | Needs the paid account |
| --- | --- | --- |
| iPhone simulator on a Mac | Everything, with no Apple account | Nothing |
| Your own iPhone | A build from Xcode signed with a free Apple ID. It stops opening after 7 days and needs rebuilding, and one iPhone takes at most 3 such apps. | Sign in with Apple, push alerts, payments, builds that last a year, and sending builds to friends through TestFlight |
| Android emulator | Everything | Nothing |
| Your own Android phone | Install over a USB cable, which Google's new developer checks leave alone | Nothing until the Play Store |
| Friends' Android phones | Send them the app file. Google's free account for hobbyists covers a few phones once its developer checks reach their country. | The Play Store's $25 account for its testing tracks |

The paid Apple account, $99 a year, is needed once friends with iPhones test the app, since TestFlight is the only easy way to get it onto their phones.

## Order of work

1. **Build on the simulators.** Expo development builds on the iPhone simulator and Android emulator. Sign in with email codes and Google, logging, the diary and the scrapbook. Costs nothing.
2. **Try it on your own phones.** Install it on your own iPhone from Xcode with a free Apple ID, and on an Android phone over USB. Costs nothing.
3. **Put photos and videos in.** Supabase, R2 and the upload Worker, all on free plans.
4. **Friends test.** Buy the Apple developer account, add Sign in with Apple, and send builds through TestFlight. Android friends get the app file. $99.
5. **The web version.** The same Expo app exported as a website in a phone frame.
6. **The stores.** App Store and Google Play release. $25 more for Google Play.

There is no web proof of concept first. The clickable prototype already does that job, and a web build doesn't help with what still needs proving, like how the camera roll, video and dragging stickers feel on a real phone.

## Risks

- **Artist stickers.** A PNG of an artist's logo or photo found online belongs to someone else. It is fine for testing with friends. A public launch with them risks takedown requests and app store complaints. House stickers made for the app, or art from an artist who agreed, are safe.
- **Videos of performances.** Clips of a show can include the song, which belongs to the artist and label. Short clips on a personal log are common practice, but the app needs a way to report and remove one.
- **Empty catalogue.** Nobody finds their show on day one. Seeding one city or one scene by hand helps.
- **Duplicate events.** The same-night check stops most. A merge tool comes later.

## Questions this RFC leaves open

- Whether stickers can only be placed, or also drawn on and written over.
- Whether the scrapbook can be shared as an image to Instagram stories in v1.
- Who sees your log. Public by default like Letterboxd, or private until friends exist.

## Sources

- Supabase pricing, https://supabase.com/pricing
- Expo pricing, https://expo.dev/pricing
- Cloudflare Stream pricing, https://developers.cloudflare.com/stream/pricing
- Cloudflare R2 pricing, https://developers.cloudflare.com/r2/pricing/
- Cloudflare Workers limits, https://developers.cloudflare.com/workers/platform/limits/
- Expo on the free and paid Apple accounts, https://expo.dev/blog/apple-developer-program-explained-free-vs-paid
- Android developer verification, https://developer.android.com/developer-verification/guides
