# TicketDrawer

Letterboxd for live events. Log every concert, festival, comedy show or play you have been to, with that night's record, your photos and videos, ratings for each part of it, a ranked list of all of them, and a scrapbook that gets a sticker from every night.

This repo is the thinking space before the build. Nothing here is decided yet. The markdown files are meant to grow into the blueprint and context an agent or a person builds from later.

## Where things are

| Folder | What it holds |
| --- | --- |
| `docs/concept.md` | The idea in one page |
| `docs/decisions.md` | What has been decided, what is still open, and why |
| `docs/rfc-v1.md` | The plan for the first version, product and technical |
| `docs/ideas.md` | Ideas for later, starting with ways to make money |
| `docs/product/` | Screens, the ranking mechanic, what each kind of event records, and the data model |
| `research/` | What we need to find out, one file per topic, with the questions and findings |
| `prototypes/` | Clickable phone prototypes, once they exist |

## Status

| Area | State |
| --- | --- |
| Concept | First draft |
| Decisions | Fourteen made, the rest open |
| Research | Data sources, the catalogue flow, naming and agent setup done. Competitors has questions only. |
| Prototypes | One clickable phone prototype in `prototypes/v0-concept/`, with wide diary cards, photos and videos, and the scrapbook |

## How the product is meant to ship

Phone first, on iPhone and Android. Then a web version that opens in a phone-shaped frame and later works properly on a laptop. Letterboxd took the opposite path, website first and apps after.

## Ground rules for this repo

- Every claim in `research/` names its source and the date it was checked.
- A decision moves from open to made in `docs/decisions.md` with one line on why.
- Free first. Any data source or service that costs money says so and what the free tier allows.
