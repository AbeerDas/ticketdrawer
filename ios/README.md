# TicketDrawer for iPhone

The iPhone app, in Swift and SwiftUI. It needs Xcode 26 or later and runs on iOS 18 and later.

## What works

- **Drawer.** The home screen. Every night as a ticket stub with its photo, filed behind month dividers or sorted by rank, filtered by kind from a menu.
- **Logging.** Details, photos, a score per part, how it felt, then "which was better" picks that place it in the ranking.
- **Scrapbook.** Each new night adds a sticker in the emptiest spot on the profile page. In Arrange a sticker moves, resizes, turns and swaps for another from its set.
- **Night pages.** Photos, score, place in the ranking, part scores and the note, with photos to add and a delete.

Everything is saved on the phone with SwiftData. A first launch adds eight made-up sample nights.

## Still to come

- Sign in with email codes, Google and Apple, through Supabase.
- Saving nights to Supabase and photos to Cloudflare R2, so a drawer survives a new phone.
- Short videos on a night.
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
