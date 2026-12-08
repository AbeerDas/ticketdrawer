# Ranking

## The idea

Nobody picks a score cold. After logging, you answer a few either/or picks against events you have already ranked. Each pick narrows where the new one belongs. Its score out of 10 comes from where it lands. Beli does this for restaurants.

Part ratings say why a night worked. The ranking says where it stands.

## How a few picks can place one event

With 64 events already ranked, picking against the middle one each time halves the range. Six picks place the new event exactly. 128 events take seven picks. That is a binary search, and it keeps the number of taps low as the list grows.

## Example

Maya has ranked 10 concerts. She logs a new one.

1. TicketDrawer shows it beside her 5th best. She taps the new one.
2. TicketDrawer shows it beside her 3rd best. She taps the old one.
3. TicketDrawer shows it beside her 4th best. She taps the new one.

It lands 4th of 11. Its score is worked out from that position.

## Open questions

- **Score from position.** Spread evenly from 10 at the top to 0 at the bottom, or shaped so a few great nights stand out. Beli starts each pick by asking if a place was liked, fine or disliked, then ranks only within that band. Worth copying.
- **First few events.** With one or two ranked, the score means little. Hold back the score until there are five, or show it with a note.
- **Ties.** A "too close" button puts them side by side.
- **Across categories.** One ranking for everything, or one per category. Logged in `decisions.md`.
- **Re-ranking.** Memories change. Allow dragging the list by hand, or re-running picks for one event.
- **Friends' scores.** Two people's 8s mean different things. Compare by rank percentile, or not at all.

## To research

- How Beli explains its scoring publicly and what users complain about.
- Whether binary search picks feel right in practice, or whether people want to compare to a specific memory.
