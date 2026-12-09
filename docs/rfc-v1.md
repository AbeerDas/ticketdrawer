# RFC 1, the first version

Status is draft. Product and technical plan for the first build, kept high level. Prices were checked on 8 December 2026 and are linked at the end.

## What v1 is

A phone app for iPhone and Android where you log the live events you went to, keep your photos and videos from each night, and grow a scrapbook on your profile with a sticker from every show.

| In v1 | Not in v1 |
| --- | --- |
| An account, with sign in by Apple, Google or an email code | Friends, follows and a feed |
| Logging a night, with a score per part and a place in your ranking | Sports |
| Photos and short videos on each log | Lists, year in review, recommendations |
| Shared event pages made by the first person who logs the night | Outside data such as Ticketmaster or setlist.fm |
| A one-page scrapbook on your profile, with one sticker per event | Payments and memberships, see `ideas.md` |
| An iPhone app in Swift, then an Android app in Kotlin | The web version, which comes after both phone apps |

## Screens

Three tabs, the same as the prototype.

| Tab | What it shows |
| --- | --- |
| Drawer | The home screen, under the TicketDrawer name. One ticket stub per night with its photos and videos. Switches between by date and by rank, and filters by kind from a menu. |
| Log | Search for tonight's event, or make its page if nobody has. Then rate, rank and add media. |
| Profile | Your name and how many nights you've been to, then the scrapbook, which can be shared as a picture, then every photo and video from every night. |

Each event page opens from its card in the drawer or from search. An Events tab would show only what other people happened to log, since there is no outside catalogue, so it waits until friends and a feed exist.

## The main flows

### Signing up

1. Open the app and pick Apple, Google or email.
2. Pick a username and a display name.
3. Land on an empty drawer with a prompt to log your first night.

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
| iPhone app | Swift with SwiftUI | Apple's own language and screen kit. Fastest on the phone, the easiest animations, and Xcode's tools work fully |
| Android app | Kotlin with Jetpack Compose | Google's own pair, the Android twin of Swift and SwiftUI |
| Scrapbook gestures | SwiftUI's drag, pinch and turn gestures on iPhone, Compose's transform gestures on Android | Built in on both, with no extra library |
| Picking and taking media | Apple's photo picker on iPhone, Android's photo picker on Android | Photos and videos from the camera roll, with no permission prompt for the whole library |
| Shrinking media before upload | Apple's AVFoundation on iPhone, Media3 Transformer on Android | Photos to about 2,000 pixels and clips to 720p before they leave the phone |
| Video playback | AVKit on iPhone, Media3 ExoPlayer on Android | Plays clips in the cards |
| Talking to Supabase | Supabase's Swift library, and the Kotlin library Supabase lists | Sign in, reading and writing the database from each app |
| Accounts | Supabase Auth | Apple, Google and email codes built in |
| Database | Supabase Postgres | Events, logs, rankings and duplicate checks are plain tables and queries |
| Rules both apps share | Postgres functions in Supabase | Where a night lands in a ranking and whether a new event is a duplicate are worked out once in the database, so the two apps can't disagree |
| Who can read what | Postgres row level security | Your log is yours, the event page is shared, rules sit beside the data |
| Photos, videos, stickers | Cloudflare R2 | Free to download from, so the cost of scrolling past photos stays at zero. See Storing photos and videos. |
| Upload permission | A small Cloudflare Worker | Checks the person's Supabase sign in and hands the phone a one-time link to upload one file straight to R2 |
| Builds and app store submission | Xcode uploads to TestFlight and the App Store, Android Studio builds the bundle for Google Play | Free, with no build service in between |
| Web hosting, later | Cloudflare Pages on its free plan | The web version sits with R2 and the Worker on one account |
| Crash reports | Sentry free plan | Know when the app breaks on someone's phone, with libraries for both Swift and Kotlin |
| Running the app while building | The iPhone simulator in Xcode and the Android emulator in Android Studio | Free, with no Apple or Google account |
| Letting a coding agent test | Apple's Xcode plugin for Claude Code on iPhone, and Mobile MCP on Android | The agent builds the app, taps through screens and takes screenshots, so it checks its own work on a real app screen. See `research/dev-setup.md`. |
| Finding slow screens | Xcode Instruments on iPhone, Android Studio's profiler on Android | Shows which part of a screen drops frames, such as the scrapbook while dragging |

### Why Swift and Kotlin over Expo

Expo, which builds iPhone, Android and web apps from one React Native codebase, was the first pick. A friend who ships a React Native app made with Expo recommended native apps instead, and the plan moved to Swift and Kotlin for these reasons.

- **It's faster.** Native apps run faster, and animations like dragging stickers around the scrapbook are easier to get right.
- **AI makes two apps cheap.** With a good AI coding plan, writing each screen twice costs much less than it used to.
- **Better tools.** Xcode and Android Studio work fully, including their tools for finding slow code. The friend's own app left Expo's setup for Xcode and Gradle builds because Expo got in the way.

The switch has three costs, each with a plan.

- **Every screen is built twice.** The iPhone app comes first. Android follows as a copy of screens that have already settled, which is cheaper than designing twice.
- **Rules could drift between the apps.** Shared rules live in the database as functions both apps call, so a ranking or a duplicate check works the same on either phone.
- **The web version is its own build.** It comes after both phone apps, starting with the profile and drawer pages people share as links.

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
| Xcode and Android Studio | Free |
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

1. **Build the iPhone app on the simulator.** Swift, with sign in by email codes and Google, logging, the drawer and the scrapbook. Costs nothing.
2. **Try it on your own iPhone.** Install it from Xcode with a free Apple ID, rebuilding every 7 days. Costs nothing.
3. **Put photos and videos in.** Supabase, R2 and the upload Worker, all on free plans.
4. **Friends with iPhones test.** Buy the Apple developer account, add Sign in with Apple, and send builds through TestFlight. $99.
5. **Build the Android app.** Kotlin, copying the iPhone screens once friends have stopped changing them. Test on the emulator and your own phone over USB, and send Android friends the app file. Costs nothing.
6. **The stores.** App Store and Google Play release. $25 for Google Play.
7. **The web version.** Profile and drawer pages people can open from a shared link, on Cloudflare Pages.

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
- Cloudflare Stream pricing, https://developers.cloudflare.com/stream/pricing
- Cloudflare R2 pricing, https://developers.cloudflare.com/r2/pricing/
- Cloudflare Workers limits, https://developers.cloudflare.com/workers/platform/limits/
- Expo on the free and paid Apple accounts, https://expo.dev/blog/apple-developer-program-explained-free-vs-paid
- Android developer verification, https://developer.android.com/developer-verification/guides
