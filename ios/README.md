# TicketDrawer for iPhone

The iPhone app, in Swift and SwiftUI. It needs Xcode 26 or later and runs on iOS 18 and later.

## What works

- **Drawer.** The home screen. Every night as a ticket stub with its photo, newest first or best first, filtered by kind from a menu.
- **Profile.** Your name and how many nights you've been to, then the scrapbook as a collage page you can share as a picture, then every photo from every night. Scrolling the photos names the night they're from in the corner.
- **Light and dark.** The app follows the phone, or the sun and moon button on the profile picks one.
- **Logging.** The details and photos go on a blank ticket. Then a score per part, how it felt, and "which was better" picks that place it in the ranking.
- **Scrapbook.** Each new night adds a sticker in the emptiest spot on a journal page of cream paper, gingham and torn kraft paper. A night with photos can use a taped print of its first photo as its sticker. In Arrange a sticker moves, resizes, turns and swaps for another from its set.
- **Night pages.** Photos, score, place in the ranking, part scores and the note, with photos to add and a delete.
- **Banners.** Any night can have its own picture behind its ticket, picked when logging or from the night's page and shown dimmed so the name stays readable. Without one, the night's first photo is used.

Everything is saved on the phone with SwiftData. A first launch adds eight made-up sample nights, with drawn stage-light pictures standing in for photos.

## Still to come

- Sign in with email codes, Google and Apple, through Supabase.
- Saving nights to Supabase and photos to Cloudflare R2, so a drawer survives a new phone.
- Short videos on a night and in the profile's photos.
- Real sticker PNGs in place of the drawn stand-ins.

## Running it

Open `TicketDrawer.xcodeproj` in Xcode and press Run, or ask a coding agent with Apple's Xcode plugin to run it in the simulator.

The project is generated from `project.yml` by XcodeGen. After adding or moving files, run it again from this folder.

```bash
xcodegen generate
```

## Tests

`TicketDrawerTests` checks the ranking and scrapbook rules. `TicketDrawerUITests` logs a night from the Log tab to its sticker the way a person would, starting from the sample nights each time.

```bash
xcodebuild -project TicketDrawer.xcodeproj -scheme TicketDrawer -destination 'platform=iOS Simulator,name=iPhone 18 Pro' test
```
