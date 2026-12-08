# Encore

Letterboxd for live events. Log every concert, festival, comedy show or play you have been to, with that night's record, your photos, ratings for each part of it, and a ranked list of all of them.

This repo is the thinking space before the build. Nothing here is decided yet. The markdown files are meant to grow into the blueprint and context an agent or a person builds from later.

## Where things are

| Folder | What it holds |
| --- | --- |
| `docs/concept.md` | The idea in one page |
| `docs/decisions.md` | What has been decided, what is still open, and why |
| `docs/product/` | Screens, the ranking mechanic, what each kind of event records, and the data model |
| `research/` | What we need to find out, one file per topic, with the questions and findings |
| `prototypes/` | Clickable phone prototypes, once they exist |

## Status

| Area | State |
| --- | --- |
| Concept | First draft |
| Decisions | Ten made, the rest open |
| Research | Data sources and the catalogue flow done, competitors, stack and naming have questions only |
| Prototypes | One clickable concept and phone prototype in `prototypes/v0-concept/` |

## How the product is meant to ship

Phone first, on iPhone and Android. Then a web version that opens in a phone-shaped frame and later works properly on a laptop. Letterboxd took the opposite path, website first and apps after.

## Ground rules for this repo

- Every claim in `research/` names its source and the date it was checked.
- A decision moves from open to made in `docs/decisions.md` with one line on why.
- Free first. Any data source or service that costs money says so and what the free tier allows.
