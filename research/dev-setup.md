# Agent setup for the build

Notes behind this are in `research_notes/Dev setup/agent_skills.md`. Checked on GitHub on 8 December 2026.

This was written while the app was planned in Expo. The plan has since moved to Swift and Kotlin, so the Expo and React Native skills below no longer apply, and Swift and Kotlin skills haven't been looked for yet.

## Recommended starter set

| What | How | Why |
| --- | --- | --- |
| `AGENTS.md` written for this repo, with `CLAUDE.md` importing it | Committed | Codex, Cursor and Copilot read `AGENTS.md`. Claude Code reads `CLAUDE.md`, so the one-line import covers both. |
| Expo's official skills | Plugin, `claude plugin install expo@claude-plugins-official` | MIT, 25 skills for Expo Router, builds, updates and store submission, updated daily. A plugin keeps pace with Expo releases. It also connects to Expo's server, which can start builds that use paid build minutes, so switch that on deliberately. |
| Callstack's React Native performance skill | Committed as files, with its licence | MIT, small and slow to change. As files, every agent sees it. |
| superpowers | Plugin on your own machine, not committed | Planning, tests first, debugging and review. Its start-up script only loads one instruction file. Matt Pocock's skills are a lighter alternative. Pick one, since two rulebooks compete. |
| Anthropic's commit-commands and pr-review-toolkit | Plugins, once pull requests start | Small and official |

## Watch out for

- **Licences.** Expo, Callstack, superpowers, Matt Pocock and wshobson are MIT, so copies are fine with the licence notice. Anthropic's skills are Apache 2.0. Six of Software Mansion's 11 skills state no licence. awesome-claude-code forbids changed copies and commercial use.
- **Size.** wshobson has 93 plugins and 185 skills, and two plugins run hooks. Take one plugin, never the whole set.
- **Stale lists.** Some curated lists have had no commits since spring 2026.
