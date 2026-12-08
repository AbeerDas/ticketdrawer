# Agent guide

This file is for coding agents (Claude Code, Codex, Cursor) and people working in this repo. Read it before changing anything.

## What this repo is

The thinking space for TicketDrawer, a Letterboxd for live events, before the real build. It holds markdown docs, research and throwaway prototypes. See `README.md` for where things are and `docs/decisions.md` for what is settled.

- A decision moves from open to made in `docs/decisions.md` with one line on why.
- Every claim in `research/` names its source and the date it was checked.
- Prototypes are throwaway. Each lives in its own folder under `prototypes/` with a note on what it tests.
- This repo is public. No keys, tokens, private data or anything copied from an employer goes in it.

## Talking to me

Write to a sharp product person who does not work in the terminal.

- Lead with what it means, not what happened.
- No commands, flags, file paths or function names in chat unless I am going to type them.
- A number carries its unit and its meaning in the same sentence.
- Say what went wrong in plain words, then what it cost me.
- Put a choice in one sentence and what each option costs in one more.
- Explain logic with a real case, such as "if two people add the same gig, the second sees the first one's page".

## Writing

- No colons inside sentences in docs, commit messages or pull requests. Headings and tables are fine.
- No em dashes.
- Cut filler like "which is the point" and summaries that repeat the paragraph above.
- Check every number and every "all" against the real thing before writing it down.
- A pull request description says what the change makes true, in the third person.

## Writing code

- Think first. State the assumptions, ask when a request reads two ways, and say when a simpler approach exists.
- Every changed line traces to the request. Don't tidy neighbouring code on the way. Mention it instead.
- Write the smallest change that does the job. No helper, parameter or fallback the task doesn't need now.
- Read two neighbouring files before writing a new one and copy their shape.
- Look for a library or existing tool that already does the job before building one.
- Before building on an outside API, read its current docs and terms.
- Turn the task into a check first, such as a test that fails now and passes after.
- Handle errors where they come in, at a network call, a file or a request, and nowhere else.
- Name things for what they hold, in words a newcomer reads without the design in their head.
- A list's key is unique to each item. Check UI changes in the browser console as well as on screen.

## Comments

- A comment that loses nothing when deleted goes. Prefer a clearer name.
- Comment what the code cannot say. Say the constraint, not its history.
- No dates, no people, no tickets and no first person in comments.

## Testing

- For anything with a pipeline, write the end to end test first.
- Run a script the way it really runs, in a fresh process, before calling it done.
- A fake of an outside service behaves like the real one, tested against a saved real response.
- A test of a rule includes a case a looser rule would get wrong.

## Git

- Commit messages are one short plain line, like `Add festival entry prototype`. No body.
- Stage files by name. Never `git add -A` for a throwaway commit.
- Push only after checks pass, chained so a failure stops the push.
- Read `git show --stat` before every push.
- Branch before committing to `main` once the real app exists.

## Design

- No coloured side strips on rows, cards or callouts. Mark state with a label, weight or a quiet background.
- Use the design tokens once they exist, never raw colours.
- When work involves a process or a design choice, draw it as a simple one-page visual.
