# Agent tools for a Swift and Kotlin build

Research date 8 December 2026. Stars, last push dates and licences were read from GitHub's API for each repository on 8 December 2026. Skill lists were read from each repository's file tree the same day. Plugin entries were read from the marketplace file of `anthropics/claude-plugins-official`, which lists 316 plugins.

## Summary table

| Pack | URL | Stars | Last push | Licence | What it is |
|---|---|---|---|---|---|
| Apple's Xcode plugin | Marketplace entry `xcode`, made by Apple Inc. | n/a | Ships with Xcode | Apple's | Builds, runs and tests schemes, renders SwiftUI previews, drives simulators and devices, reads build logs and searches Apple's docs |
| Anthropic swift-lsp | Marketplace entry `swift-lsp` | n/a | n/a | Apache-2.0 | Go to definition, find references and errors in Swift files, through SourceKit-LSP |
| Anthropic kotlin-lsp | Marketplace entry `kotlin-lsp` | n/a | n/a | Apache-2.0 | The same for Kotlin, through JetBrains' Kotlin language server |
| Paul Hudson's SwiftUI Pro | https://github.com/twostraws/SwiftUI-Agent-Skill | 6,727 | 26 Oct 2026 | MIT | One skill with references on views, data, navigation, performance, accessibility and design |
| Antoine van der Lee's SwiftUI skill | https://github.com/AvdLee/SwiftUI-Agent-Skill | 3,958 | 6 Nov 2026 | MIT | One SwiftUI best practice skill, kept current against new SwiftUI APIs |
| Google's Android skills | https://github.com/android/skills | 10,934 | 8 Dec 2026 | Apache-2.0 | 44 official skills, among them `migration/ios-to-android`, Compose performance, the Android profiler, edge-to-edge, testing setup, Navigation 3 and the Android CLI |
| Mobile MCP | https://github.com/mobile-next/mobile-mcp | 11,216 | 6 Dec 2026 | Apache-2.0 | One MCP server that taps, swipes, types and screenshots on iPhone simulators, Android emulators and real phones |
| MobileBuildMCP, formerly XcodeBuildMCP | https://github.com/getsentry/MobileBuildMCP | 6,635 | 7 Dec 2026 | MIT | Builds, runs and tests iOS projects on simulators from an agent. Needs Xcode 16 or later |
| Supabase agent skills | https://github.com/supabase/agent-skills | 3,213 | 2 Dec 2026 | MIT | Two skills, Supabase and Postgres best practices |
| Supabase plugin | Marketplace entry `supabase`, from https://github.com/supabase-community/supabase-plugin | 66 | 16 Oct 2026 | n/a | Connects an agent to a Supabase project, where it can run SQL |
| Cloudflare skills | Marketplace entry `cloudflare`, from https://github.com/cloudflare/skills | 3,623 | 8 Dec 2026 | Apache-2.0 | 25 skills, among them Workers development, Workers best practices and Wrangler |
| Sentry plugin | Marketplace entry `sentry` | n/a | n/a | n/a | Reads crash reports and stack traces from Sentry |

## Passed over

| Pack | Why |
|---|---|
| dpearson2699/swift-ios-skills, 1,347 stars | GitHub can't read its licence, and it hasn't been pushed since 31 July 2026 |
| aldefy/compose-skill, 609 stars | GitHub can't read its licence |
| JordanCoin/ios-skills-collection, 7 stars | An aggregator of 200 skills from 28 authors, with an unclear licence |
| skydoves/compose-performance-skills, 538 stars | Apache-2.0 and focused, but Google's own Compose performance skill covers the same ground |
| Dimillian/Skills, 4,053 stars | Written for Codex, last pushed 29 March 2026 |

## Findings

- Apple's plugin is listed in Claude Code's official marketplace with a source that runs `xcrun agent plugin path --plugin-format claude`, so it comes from the Xcode installed on the Mac and follows its version. Which Xcode first shipped that command is not in Apple's docs. One write-up counts 16 skills in Xcode 27.2. ([blakecrosley.com](https://blakecrosley.com/blog/xcode-plugin-claude-code), [classmethod](https://dev.classmethod.jp/en/articles/xcode-agent-skills-claude-code/))
- Apple's documented way in for any agent is Xcode's MCP bridge, added to Claude Code with `claude mcp add --transport stdio xcode -- xcrun mcpbridge`. It needs Xcode 26.3 or later running. ([Apple](https://developer.apple.com/documentation/xcode/giving-external-agents-access-to-xcode))
- Google's skills install into Claude Code with `/plugin marketplace add android/skills` then `/plugin install android-skills@android-skills`, or through the Android CLI. Google says public contributions aren't accepted and expects skills to go stale as models improve. ([android/skills README](https://github.com/android/skills), [Android Developers](https://developer.android.com/tools/agents/android-skills))
- Mobile MCP needs a booted simulator through Xcode, or a running emulator through the Android SDK. Real iPhones need extra setup. ([mobile-mcp](https://github.com/mobile-next/mobile-mcp))
- On this Mac on 8 December 2026, only Apple's command line tools were installed, not Xcode itself, so `xcrun agent` and `xcodebuild` were missing. SourceKit-LSP was present. Android Studio, adb and kotlin-lsp were missing.
- The Supabase agent skills plugin connects to `https://mcp.supabase.com/mcp?features=docs`, which offers Supabase's docs only. The Cloudflare plugin connects to `https://mcp.cloudflare.com/mcp`, the whole Cloudflare API for the signed-in account. Both read from each plugin's `.mcp.json` on 8 December 2026.
- The Cloudflare plugin installed as version 1.0.4 with 22 skills, three fewer than the repository's 25. Google's Android plugin installed as version 1.0.26 with all 44.
- Xcode 27.2 is the current Mac App Store version (read with `mas info` on 8 December 2026). Installing it from the command line asks for the Mac's password.
