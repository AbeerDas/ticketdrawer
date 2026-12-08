# Agent skills and instructions for the Encore repo

Research date 8 December 2026. Stars, last commit dates and licences were read from GitHub's own API for each repository on 8 December 2026, and the contents (skill lists, hooks, scripts, licence files) were read from a fresh copy of each repository made the same day. Dates are UTC. "Last commit" is the newest commit on the default branch. "Reported" means a third-party directory or search summary rather than the project itself.

A skill is a folder holding a `SKILL.md` file of instructions, sometimes with reference notes and helper scripts. Claude Code, Codex, Cursor and most other agents now read the same folder format. A plugin is Claude Code's packaging around skills, and can also carry slash commands, subagents, hooks (commands that run automatically on events such as session start) and MCP servers.

## Summary table

| Pack | URL | Stars | Last commit | Licence | Copying into a public repo |
|---|---|---|---|---|---|
| Anthropic skills | https://github.com/anthropics/skills | 205,823 | 4 Dec 2026 | No root licence. Every skill folder ships its own Apache-2.0 LICENSE.txt | Allowed per skill, keep its LICENSE.txt |
| Anthropic official plugin marketplace | https://github.com/anthropics/claude-plugins-official | 49,425 | 8 Dec 2026 | Apache-2.0 | Allowed for Anthropic's own plugins. Third-party entries carry their own licences |
| Expo skills | https://github.com/expo/skills | 4,352 | 8 Dec 2026 | MIT | Allowed, keep the notice |
| Callstack agent skills | https://github.com/callstackincubator/agent-skills | 1,725 | 8 Oct 2026 | MIT | Allowed, keep the notice |
| Software Mansion skills | https://github.com/software-mansion-labs/skills | 312 | 24 Nov 2026 | No root licence. Some skills say MIT or Apache-2.0, five say nothing | Only the skills that declare a licence |
| Software Mansion Argent | https://github.com/software-mansion/argent | 3,311 | 8 Dec 2026 | Apache-2.0 | Allowed, but it is a tool, not a skill pack |
| Vercel agent skills | https://github.com/vercel-labs/agent-skills | 35,658 | 20 Nov 2026 | No root licence file. Each skill's frontmatter says MIT | Allowed per skill, but there is no licence text to copy, so add the MIT text yourself |
| Vercel `skills` installer | https://github.com/vercel-labs/skills | 42,827 | 7 Dec 2026 | MIT | Not content, it is the `npx skills` tool |
| obra/superpowers | https://github.com/obra/superpowers | 334,902 | 3 Nov 2026 (pushes to other branches up to 8 Dec) | MIT | Allowed, keep the notice |
| mattpocock/skills | https://github.com/mattpocock/skills | 342,728 | 8 Dec 2026 | MIT | Allowed, keep the notice |
| addyosmani/agent-skills | https://github.com/addyosmani/agent-skills | 123,514 | 3 Dec 2026 | MIT | Allowed, keep the notice |
| wshobson/agents | https://github.com/wshobson/agents | 43,350 | 8 Dec 2026 | MIT | Allowed, keep the notice |
| AGENTS.md spec | https://github.com/agentsmd/agents.md | 25,914 | 10 Sep 2026 | MIT | Not needed, you write your own file |
| awesome-claude-code | https://github.com/hesreallyhim/awesome-claude-code | 59,654 | 8 Dec 2026 | CC BY-NC-ND 4.0 | No. A list to read, not to copy |
| ComposioHQ/awesome-claude-skills | https://github.com/ComposioHQ/awesome-claude-skills | 81,250 | 24 Jul 2026 | None | No |
| travisvn/awesome-claude-skills | https://github.com/travisvn/awesome-claude-skills | 16,035 | 28 Apr 2026 | None | No |
| VoltAgent/awesome-claude-code-subagents | https://github.com/VoltAgent/awesome-claude-code-subagents | 27,014 | 2 Nov 2026 | MIT | Allowed |
| davila7/claude-code-templates | https://github.com/davila7/claude-code-templates | 34,904 | 8 Dec 2026 | MIT | Allowed |
| PatrickJS/awesome-cursorrules | https://github.com/PatrickJS/awesome-cursorrules | 41,222 | 30 May 2026 | CC0-1.0 | Allowed, no conditions |
| github/awesome-copilot | https://github.com/github/awesome-copilot | 41,946 | 8 Dec 2026 | MIT | Allowed |

Star counts this large on personal repositories (Pocock and superpowers both above 330,000) are what GitHub reports. Stars measure attention, not quality, and say nothing about whether a pack suits a mobile app.

## Official Anthropic packs

### Takeaway
Anthropic runs two things worth knowing. `anthropics/skills` is a showcase of example skills, mostly for documents and design, with little for a phone app. `claude-plugins-official` is the marketplace Claude Code already knows about, and it is where Expo, superpowers and Pocock's skills can be installed from with one command each.

### Cited Findings
- `anthropics/skills` holds 20 skills, among them docx, pdf, pptx, xlsx, frontend-design, webapp-testing, mcp-builder, skill-creator and claude-api. Every one of the 18 skill folders with a licence file has Apache-2.0, including the four document skills (read 8 Dec 2026).
- Install is `/plugin marketplace add anthropics/skills`, then `/plugin install document-skills@anthropic-agent-skills` or `/plugin install example-skills@anthropic-agent-skills` (README, read 8 Dec 2026).
- The repository is 17 MB with 80 script files, mostly Python and JavaScript helpers inside the document skills (read 8 Dec 2026).
- `claude-plugins-official` lists 316 plugins (read 8 Dec 2026). 43 live inside the repository and were written by Anthropic, including `code-review`, `commit-commands` (commands for commit, commit-push-pr and cleaning up merged branches), `pr-review-toolkit` (six reviewer subagents such as a silent-failure hunter and a type-design analyser), `feature-dev`, `frontend-design`, `security-guidance`, `hookify` and `skill-creator`.
- Third-party entries point at outside repositories pinned to one exact commit. `expo`, `superpowers`, `mattpocock-skills` and `vercel` are listed this way (marketplace file, read 8 Dec 2026).
- The `plugins` folder of `anthropics/claude-code` now holds only a README, so the plugins that used to live there have moved to the official marketplace (read 8 Dec 2026).

### Inferences
- Pinning third-party plugins to a commit means a new version of superpowers or Expo reaches you only after the marketplace entry is bumped, which is a mild review gate. It is not a security audit.
- For Encore, the Anthropic-written `commit-commands` and `pr-review-toolkit` are the only pieces of this section that bear on daily work. The document skills are irrelevant to an app.

## Mobile, React Native and Expo packs

### Takeaway
Expo's own pack is the strongest fit. It is official, MIT, updated daily and in the official marketplace. Callstack's React Native performance skill is the best second layer. Software Mansion's pack is useful once Encore uses Reanimated or gestures heavily, but its licensing is patchy. Vercel's React Native skill is a list of rules rather than a workflow.

### Cited Findings
- **Expo** (`expo/skills`) has 25 skills covering Expo Router, project structure, data fetching, upgrades, dev clients, native UI, animation, Expo UI, DOM components, web-to-native, EAS Build, EAS Update, EAS Workflows, app store submission, hosting and observability (read 8 Dec 2026).
- Expo install for Claude Code is `claude plugin install expo@claude-plugins-official`, or `/plugin install expo@claude-plugins-official` inside a session. Other agents use `npx skills@latest add expo/skills --skill '*'` (README, read 8 Dec 2026; also [docs.expo.dev/skills](https://docs.expo.dev/skills/)).
- The Expo plugin also registers Expo's hosted MCP server at `https://mcp.expo.dev/mcp`, which the README says can read Expo docs, install compatible packages, run EAS builds, pull TestFlight crash data and screenshot the simulator. It has no hooks (plugin files, read 8 Dec 2026).
- **Callstack** (`callstackincubator/agent-skills`) has 9 skills in its `skills` folder, including react-native-best-practices, react-navigation, upgrading-react-native, github-actions and create-react-native-library. Its marketplace `callstack-agent-skills` groups them into three plugins, building-react-native-apps, testing-react-native-apps and migrating-to-react-native (read 8 Dec 2026).
- Callstack install is `npx skills@latest add callstackincubator/agent-skills --skill react-native-best-practices`, or the whole set with `--skill '*'`. The repository is 22 MB, largely reference material, with 5 script files and no hooks (read 8 Dec 2026).
- Callstack's last commit was 8 October 2026, two months before this check. Not abandoned, but the slowest of the mobile packs.
- **Software Mansion** (`software-mansion-labs/skills`) has a react-native-best-practices skill that routes to sub-skills for animations, gestures, SVG, on-device AI, audio, multithreading and rich text, plus skills for its own products such as Radon, Fishjam and TypeGPU. Install is `/plugin marketplace add software-mansion-labs/skills` then `/plugin install skills@swmansion`, or `npx skills add software-mansion-labs/skills` (README, read 8 Dec 2026).
- Software Mansion's repository has no root licence. Of 11 top-level skills, react-native-best-practices, fishjam, react-native-moq and rnrepo say MIT, moq-kit says Apache-2.0, and detour, expo-horizon, pulsar-haptics, radon-mcp, react-native-executorch and typegpu give no licence (read 8 Dec 2026). Its plugin manifest calls the whole plugin MIT, which the files do not back up.
- Software Mansion's `argent` (Apache-2.0, 3,311 stars) is a separate toolkit that drives simulators, emulators and devices for UI checks and profiling through MCP or a CLI. It is a tool that runs code, not a set of instructions.
- Reported star figures for Software Mansion's pack (about 4,200) on third-party directories do not match GitHub's 312, so those directories are stale or counting something else.
- **Vercel** (`vercel-labs/agent-skills`) includes `react-native-skills`, 38 short rule files on list performance, pressables, styling, menus and gesture animation, alongside React, composition and Vercel deployment skills. Install is `npx skills add vercel-labs/agent-skills` (read 8 Dec 2026). It has no LICENSE file, only `license: MIT` in each skill's header, and ships zip copies of several skills beside the folders.

### Inferences
- Expo's skills follow Expo's own release pace, so taking them as a plugin keeps them current. A copied folder would go stale with the next SDK.
- The Expo MCP server needs an Expo account sign-in and can run EAS builds, which cost build minutes. Worth turning on deliberately rather than by default.
- Expo and Callstack overlap on upgrades and performance. Callstack goes deeper on measuring and fixing slow screens and lists, which matters for a catalogue-heavy app like Encore.

### Gaps
- No pack found covers App Store review rules or Google Play policy in depth beyond Expo's submission skill.

## General engineering practice packs

### Takeaway
Two packs dominate, superpowers and Pocock's skills. Both teach planning, test-first work, debugging and review, and both are in the official marketplace. Superpowers is a full methodology that switches itself on every session through a hook. Pocock's is a lighter menu you call by name. Pick one, not both, since they cover the same ground and would give the agent two competing rulebooks.

### Cited Findings
- **superpowers** has 15 skills, including brainstorming, writing-plans, executing-plans, test-driven-development, systematic-debugging, requesting-code-review, receiving-code-review, verification-before-completion, using-git-worktrees and finishing-a-development-branch (read 8 Dec 2026).
- Install is `/plugin install superpowers@claude-plugins-official`, or `/plugin marketplace add obra/superpowers-marketplace` then `/plugin install superpowers@superpowers-marketplace` (README, read 8 Dec 2026).
- superpowers registers one hook. At session start, after a clear and after compaction, it runs a bash script that reads the `using-superpowers` skill file and injects it into the conversation. I read the script. It only reads that file and prints it as JSON, with no network calls (read 8 Dec 2026).
- **mattpocock/skills** has engineering skills including tdd, diagnosing-bugs, code-review, pr, to-spec, to-tickets, triage, implement and prototype, and productivity skills including grill-me, handoff and teach. It also keeps `in-progress` and `deprecated` folders (read 8 Dec 2026).
- Pocock install is `claude plugin install mattpocock-skills@claude-plugins-official`, or `npx skills@latest add mattpocock/skills`. The README asks you to include `setup-matt-pocock-skills` (read 8 Dec 2026). No hooks. One skill, git-guardrails-claude-code, sets up a hook that blocks `git push`, `git reset --hard` and similar commands, but only when you ask it to.
- **addyosmani/agent-skills** has 26 skills spanning spec, planning, TDD, debugging, code review, security, performance, accessibility, CI and shipping. Install is `/plugin marketplace add addyosmani/agent-skills` then `/plugin install agent-skills@addy-agent-skills`, or `npx skills add addyosmani/agent-skills`. It has hook scripts in a `hooks` folder that the plugin manifest does not register (read 8 Dec 2026).
- **wshobson/agents** has 93 plugins and 185 skills, written once and generated for Claude Code, Codex, Cursor and others. Install is `/plugin marketplace add wshobson/agents` then one plugin at a time, such as `/plugin install python-development@claude-code-workflows`. Two plugins register hooks (protect-mcp and review-agent-governance). The repository holds 1,233 files and 131 scripts (read 8 Dec 2026).

### Inferences
- superpowers' hook is safe as read today, but it is code that runs every session and a future version can change it. Installing from the official marketplace means it changes only when that pinned commit is bumped.
- wshobson is bloated as a whole but granular as plugins. Taking one plugin is fine. Taking the marketplace wholesale is not.
- addyosmani overlaps almost entirely with superpowers and Pocock and adds nothing mobile-specific.

## AGENTS.md and CLAUDE.md

### Takeaway
Write one `AGENTS.md` at the repo root. Codex, Cursor, Copilot, Gemini CLI and Claude Code all read it now. Claude Code reads it automatically only when there is no `CLAUDE.md`, so either keep no `CLAUDE.md` or make `CLAUDE.md` a one-line `@AGENTS.md` import.

### Cited Findings
- AGENTS.md is a plain Markdown "README for agents" with no required fields, stewarded by the Agentic AI Foundation under the Linux Foundation. Nested files in subfolders are allowed and the nearest one wins ([agents.md](https://agents.md), read 8 Dec 2026).
- The agents.md site lists Codex, Cursor, GitHub Copilot's coding agent, Gemini CLI, Windsurf, Aider, Zed, Jules, Devin and others as supporting it. It does not list Claude Code ([agents.md](https://agents.md), read 8 Dec 2026).
- Claude Code's docs say it "can read AGENTS.md as your project instructions", from v2.1.277. By default it reads `AGENTS.md` only when no `CLAUDE.md`, `.claude/CLAUDE.md` or `CLAUDE.local.md` exists in the working folder or above. A `CLAUDE.md` containing `@AGENTS.md` loads both without reading it twice ([Claude Code memory docs](https://code.claude.com/docs/en/memory), read 8 Dec 2026).
- Adding a personal `CLAUDE.local.md` switches off the automatic `AGENTS.md` read, unless the Project instructions setting is changed to `claude-md-and-agents-md` (same page).

### Inferences
- For Encore, a `CLAUDE.md` holding only `@AGENTS.md` is the safest setup. It works on every Claude Code version and in sessions where automatic reading is off, and leaves room for a private `CLAUDE.local.md` later.

## Curated lists and installers

### Takeaway
The lists confirmed the packs above and added nothing more popular for mobile. They are for browsing, not copying. The `npx skills` installer from Vercel is the common cross-agent route and is worth knowing.

### Cited Findings
- awesome-claude-code is licensed CC BY-NC-ND 4.0, so it cannot be copied or adapted (licence file, read 8 Dec 2026).
- ComposioHQ's and travisvn's awesome-claude-skills have no licence at all. travisvn's last commit was 28 April 2026, over seven months before this check, so it looks abandoned (read 8 Dec 2026).
- PatrickJS/awesome-cursorrules is CC0 but its last commit was 30 May 2026, and Cursor rules have largely moved to AGENTS.md and skills.
- davila7/claude-code-templates (MIT) is a registry and CLI that installs agents, commands, hooks, MCP servers and settings into a project. It installs hooks and settings, so anything it adds needs reading first.
- `vercel-labs/skills` (MIT) is the `npx skills` tool used by Expo, Callstack, Software Mansion, Pocock and addyosmani. It fetches skills from GitHub and copies them into the agent's skills folder, with `npx skills update` to refresh (READMEs, read 8 Dec 2026).

### Inferences
- `npx skills` copies files, so it is a vendoring tool. Running it pulls whatever is on the repository's main branch at that moment, unpinned, unlike the official marketplace.

## Flags

- **Abandoned or slowing.** travisvn/awesome-claude-skills (no commit since 28 Apr 2026). PatrickJS/awesome-cursorrules (30 May 2026). Callstack is the slowest live mobile pack (8 Oct 2026).
- **Runs code.** superpowers runs a session-start hook (read, benign). wshobson's protect-mcp and review-agent-governance plugins run hooks. The Expo plugin connects to Expo's MCP server. Anthropic's document skills and Vercel's skills carry many helper scripts the agent may run. davila7's CLI writes hooks and settings into your project.
- **Unclear licence.** Software Mansion's five unlicensed skills, Vercel's per-skill MIT with no licence text, and the unlicensed awesome lists.
- **Bloated.** wshobson as a whole (93 plugins, 185 skills). Anthropic's skills repo for an app project (17 MB, mostly document tooling). Callstack's 22 MB, mostly reference material.

## Recommended starter set

1. **AGENTS.md, written by hand, with a one-line CLAUDE.md that imports it.** Committed. It is Encore's own rules (stack, commands, test habits), read by every agent. Nothing to install.
2. **Expo plugin, installed as a plugin.** `claude plugin install expo@claude-plugins-official`. It changes with every Expo SDK, so a plugin that updates beats a copy that goes stale. Leave its MCP server off until you want the agent running EAS builds.
3. **Callstack's react-native-best-practices, vendored as files.** `npx skills@latest add callstackincubator/agent-skills --skill react-native-best-practices`, committed with Callstack's MIT notice. One small skill, slow-moving, and as committed files it reaches Codex and Cursor too, not only Claude Code.
4. **superpowers, installed as a plugin at user level, not committed.** `/plugin install superpowers@claude-plugins-official`. It covers planning, test-first work, debugging and review. It is your working style rather than the project's, it runs a hook, and the official marketplace pins it to a reviewed commit. Pocock's skills are the lighter alternative if superpowers' every-session rulebook feels heavy. Do not install both.
5. **Optional, Anthropic's commit-commands and pr-review-toolkit, as plugins.** `/plugin install commit-commands@claude-plugins-official` and `/plugin install pr-review-toolkit@claude-plugins-official`. Written by Anthropic, small, and useful once pull requests start.

The rule behind the split is that anything Encore-specific or slow-moving gets committed so every agent and any future contributor sees it, and anything fast-moving or personal stays a plugin so it updates without a commit.
