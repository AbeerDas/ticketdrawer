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

Apple requires Sign in with Apple on iPhone when an app offers Google sign in, so all three are there from the start.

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

Stickers are PNG files with see-through backgrounds, at most 512 pixels on the long side. Each set belongs to a performer, or to a kind of event for the house sets. A person on the team uploads sets through a simple admin page, or straight into storage for now. Sticker files never go in the code repo, which is public.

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
| Photos, videos, stickers | Supabase Storage | Same sign in and same rules as the database |
| Builds and app store submission | EAS, Expo's build service | Free plan has a monthly allowance of builds |
| Web hosting | Any static host, such as Vercel or Netlify on a free plan | The web app is a static site that talks to Supabase |
| Crash reports | Sentry free plan | Know when the app breaks on someone's phone |

### Why not Swift and Kotlin

They would give the best feel on each phone, but that means three apps for one person to build. Expo can drop down to native code later for one screen if the scrapbook needs it.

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

| Stage | Plan | Holds | Cost |
| --- | --- | --- | --- |
| Friends testing | Supabase free | 1 GB of files, about 100 nights with four photos and one clip each | $0. Projects pause after a week with no use. |
| First real users | Supabase Pro | 100 GB of files and 250 GB of downloads a month, about 10,000 such nights | $25 a month, then about 2 cents per extra GB stored and 9 cents per extra GB downloaded |
| Lots of video | Move video to Cloudflare Stream | Stream converts and plays video at every size | $5 per 1,000 minutes stored, $1 per 1,000 minutes watched |

Downloads are what cost money as the app grows, because every time someone scrolls past a card the phone fetches its photos. The cards load small previews first and full photos only when opened.

## Costs to launch

| What | Cost |
| --- | --- |
| Apple developer account | $99 a year |
| Google Play developer account | $25 once |
| Supabase | Free, then $25 a month |
| Expo builds | Free within the monthly allowance |
| Domain | About $15 a year for a .app |

## Risks

- **Artist stickers.** A PNG of an artist's logo or photo found online belongs to someone else. It is fine for testing with friends. A public launch with them risks takedown requests and app store complaints. House stickers made for the app, or art from an artist who agreed, are safe.
- **Videos of performances.** Clips of a show can include the song, which belongs to the artist and label. Short clips on a personal log are common practice, but the app needs a way to report and remove one.
- **Empty catalogue.** Nobody finds their show on day one. Seeding one city or one scene by hand helps.
- **Duplicate events.** The same-night check stops most. A merge tool comes later.

## Questions this RFC leaves open

- Whether the first version ships to the app stores or to friends through TestFlight and Android testing links first.
- Whether stickers can only be placed, or also drawn on and written over.
- Whether the scrapbook can be shared as an image to Instagram stories in v1.
- Who sees your log. Public by default like Letterboxd, or private until friends exist.

## Sources

- Supabase pricing, https://supabase.com/pricing
- Expo pricing, https://expo.dev/pricing
- Cloudflare Stream pricing, https://developers.cloudflare.com/stream/pricing
