# Agent setup for the build

Notes behind this are in `research_notes/Dev setup/native_skills.md` for Swift and Kotlin, and `research_notes/Dev setup/agent_skills.md` for the general packs. Checked on GitHub on 8 December 2026.

The app is Swift for iPhone first, then Kotlin for Android. Official tools from Apple, Google and Anthropic cover most of what an agent needs, so community packs fill only the gaps.

## What's set up

The repo's `.claude/settings.json` turns on every plugin below, and `.mcp.json` adds Mobile MCP. Anyone who opens the repo in Claude Code is offered all of them.

Three steps are still by hand on each Mac.

1. Install Xcode, then point the Mac's developer tools at it and accept Apple's terms with `sudo xcode-select -s /Applications/Xcode.app && sudo xcodebuild -license accept && xcodebuild -runFirstLaunch`. On a Mac whose App Store download won't start, download Xcode from https://developer.apple.com/download/applications instead. Every iPhone tool below needs the full Xcode.
2. Run `claude plugin install xcode@claude-plugins-official -s project` in your own terminal and accept the command it shows, which asks Xcode where its plugin lives. Claude Code only lets a person approve that command. Then run `xcodebuild -downloadPlatform iOS` for the iPhone simulator, about 8 GB.
3. The first time Claude Code opens in the repo, approve Mobile MCP, and sign in to Cloudflare when a task first needs it.

Android Studio waits until the Android step. Mobile MCP needs it to reach the Android emulator.

## For the iPhone app

| What | How | Why |
| --- | --- | --- |
| `AGENTS.md` with `CLAUDE.md` importing it | Committed | Codex, Cursor and Copilot read `AGENTS.md`, and Claude Code reads `CLAUDE.md`. |
| Apple's Xcode plugin | `/plugin install xcode@claude-plugins-official` | Made by Apple and listed in Claude Code's official marketplace. The agent builds, runs and tests the app, renders SwiftUI previews, drives the simulator and searches Apple's docs. It comes from the installed Xcode, so it updates with Xcode. If that Xcode doesn't have it yet, Apple's MCP bridge does the same job with `claude mcp add --transport stdio xcode -- xcrun mcpbridge`. |
| Anthropic's swift-lsp | `/plugin install swift-lsp@claude-plugins-official` | Lets the agent jump to definitions and see errors in Swift files without a full build. Works with the SourceKit-LSP that Xcode already includes. |
| Paul Hudson's SwiftUI Pro skill | Plugin from https://github.com/twostraws/SwiftUI-Agent-Skill | MIT, the most used SwiftUI skill, covering views, data, navigation, performance and accessibility. Antoine van der Lee's SwiftUI skill is the alternative. Pick one, since two rulebooks compete. |
| Supabase's skills | Plugin from https://github.com/supabase/agent-skills | MIT and official. Covers Supabase and Postgres practice, including row level security and the database functions both apps call. Its connection to Supabase only searches Supabase's docs and can't touch a database. |
| Cloudflare's skills | `/plugin install cloudflare@claude-plugins-official` | Official, for the upload Worker and R2. Its 22 skills load only when a task needs them. Its connection to Cloudflare can deploy and change things on the account you sign in with. |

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

- **Connections that can change things.** Cloudflare's connection can deploy Workers and change R2 on the signed-in account. Supabase's community plugin, not installed here, can run SQL, so if it's ever added it points at a test project, never the one real users are on.
- **Licences.** Everything recommended here is MIT or Apache-2.0, or is Apple's own plugin. A few popular packs have no readable licence and are listed as passed over in the notes.
- **Skills go stale.** Google expects skills to become unnecessary as models improve. Drop one when the agent does fine without it.
- **The Expo packs no longer apply.** Expo's skills and Callstack's React Native skill from the first version of this page were for the Expo plan.
