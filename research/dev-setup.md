# Agent setup for the build

Notes behind this are in `research_notes/Dev setup/native_skills.md` for Swift and Kotlin, and `research_notes/Dev setup/agent_skills.md` for the general packs. Checked on GitHub on 8 December 2026.

The app is Swift for iPhone first, then Kotlin for Android. Official tools from Apple, Google and Anthropic cover most of what an agent needs, so community packs fill only the gaps.

## Before anything

Install Xcode from the Mac App Store. It's free. This Mac has only Apple's command line tools, and every iPhone tool below needs the full Xcode. Android Studio waits until the Android step.

## For the iPhone app

| What | How | Why |
| --- | --- | --- |
| `AGENTS.md` with `CLAUDE.md` importing it | Committed | Codex, Cursor and Copilot read `AGENTS.md`, and Claude Code reads `CLAUDE.md`. |
| Apple's Xcode plugin | `/plugin install xcode@claude-plugins-official` | Made by Apple and listed in Claude Code's official marketplace. The agent builds, runs and tests the app, renders SwiftUI previews, drives the simulator and searches Apple's docs. It comes from the installed Xcode, so it updates with Xcode. If that Xcode doesn't have it yet, Apple's MCP bridge does the same job with `claude mcp add --transport stdio xcode -- xcrun mcpbridge`. |
| Anthropic's swift-lsp | `/plugin install swift-lsp@claude-plugins-official` | Lets the agent jump to definitions and see errors in Swift files without a full build. Works with the SourceKit-LSP that Xcode already includes. |
| Paul Hudson's SwiftUI Pro skill | Plugin from https://github.com/twostraws/SwiftUI-Agent-Skill | MIT, the most used SwiftUI skill, covering views, data, navigation, performance and accessibility. Antoine van der Lee's SwiftUI skill is the alternative. Pick one, since two rulebooks compete. |
| Supabase's skills | Plugin from https://github.com/supabase/agent-skills | MIT and official. Covers Supabase and Postgres practice, including row level security and the database functions both apps call. |
| Cloudflare's skills | `/plugin install cloudflare@claude-plugins-official` | Official, for the upload Worker and R2. Take the Workers and Wrangler skills and leave the other 23. |

## For the Android app

| What | How | Why |
| --- | --- | --- |
| Google's Android skills | `/plugin marketplace add android/skills`, then `/plugin install android-skills@android-skills` | Apache-2.0 and official. It includes a skill for moving an iOS app to Android, which is the Android step itself, plus Compose performance, the profiler and testing setup. |
| Anthropic's kotlin-lsp | `brew install JetBrains/utils/kotlin-lsp`, then `/plugin install kotlin-lsp@claude-plugins-official` | Same as swift-lsp, for Kotlin |
| Mobile MCP | MCP server from https://github.com/mobile-next/mobile-mcp | Apache-2.0. Lets the agent tap, swipe and screenshot on the Android emulator, and on the iPhone simulator too, so one agent can check the same flow on both. |

## Later

| What | When |
| --- | --- |
| Sentry's plugin, `sentry@claude-plugins-official` | Once crash reports are set up, so the agent can read a crash's stack trace |
| superpowers or Matt Pocock's skills, on your own machine | Planning, tests first and review. Pick one. See `agent_skills.md`. |
| Anthropic's commit-commands and pr-review-toolkit | Once pull requests start |

## Watch out for

- **The Supabase plugin can run SQL.** It's a community plugin that connects the agent to a Supabase project. Point it at a test project, never the one real users are on.
- **Licences.** Everything recommended here is MIT or Apache-2.0, or is Apple's own plugin. A few popular packs have no readable licence and are listed as passed over in the notes.
- **Skills go stale.** Google expects skills to become unnecessary as models improve. Drop one when the agent does fine without it.
- **The Expo packs no longer apply.** Expo's skills and Callstack's React Native skill from the first version of this page were for the Expo plan.
