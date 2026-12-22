# Social Media Post Automation — Post Scheduler, Content Calendar & Caption Playbook

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> A practical **social media automation** playbook for running a **post scheduler** and **content calendar** without spam: one post per tool per platform across **Facebook, Instagram, Pinterest Pins and YouTube Community posts**, about **7 posts per day** at divided times, researched keywords used naturally in titles, tags and descriptions, and the exact canonical URL on every post.

Built and proven on [ToolJet Hub](https://tooljethub.com/) — **200+ free online calculators in 12 hubs** (Paid Ads, E-Commerce, SaaS & Startup, Business Finance, SEO & Content, Social & Email, Agency & Freelance, Brand & Legal, Real Estate & Property, Everyday/Date/Personal Finance, Health & Fitness, Math & Education).

> **Not affiliated:** ToolJet Hub (tooljethub.com) is a free-calculators site and is **not affiliated with the ToolJet low-code platform**.

## Why this repo exists

Posting 200+ tools on 4 platforms means **800+ posts**. Done by hand from memory, that becomes duplicates, wrong URLs, keyword stuffing, missed platform limits and spammy repetition. This repo turns it into a system:

- **Social media automation** as a *planning* system — official platform schedulers and official APIs only. No bots that fake engagement, no credential sharing, no unofficial automation that risks an account.
- A **post scheduler** cadence of ~7 posts/day at divided times, so a full 200+-tool round finishes in about a month per platform.
- A **content calendar** (CSV-first) where every row is one tool, one platform, one exact canonical URL, one status — auditable before anything is scheduled.
- **Caption writing** formulas: a motivation hook first, then real hub substance — the 70/20/10 mix below.
- A **duplicate audit** that proves no tool is posted twice on the same platform and no tool is missed.
- **Platform limits** respected by design: Pinterest scheduled-Pin and draft ceilings, the YouTube Community daily limit, and each platform's own scheduler rules.

## The locked rules

1. **English posts.** Every caption, title, tag set and description is written in English.
2. **One post per tool per platform.** 200+ tools × 4 platforms (Facebook, Instagram, Pinterest, YouTube Community) = 800+ posts per full round. Never the same tool twice on the same platform in a round; never a tool skipped.
3. **~7 posts per day, divided times.** Spread across the day (see [docs/cadence-calendar.md](docs/cadence-calendar.md)), never dumped in one burst.
4. **Researched keywords, used naturally.** The primary keyword for the tool appears naturally in the post title, tags/hashtags and description — written for a human first. No keyword stuffing, no invented search volumes.
5. **Exact canonical tool URL.** Every post links the tool's one canonical URL (e.g. `https://tooljethub.com/paid-ads-tools/roas-calculator/`), copied from the source of truth — never a guessed, shortened-into-obscurity or duplicate-category URL.
6. **No duplicates, no spam.** The calendar is audited for duplicates before scheduling (see [skills/duplicate-audit/SKILL.md](skills/duplicate-audit/SKILL.md)). No mass identical captions, no engagement bait, no buying followers or engagement.
7. **Respect platform limits.** Pinterest: max **100 scheduled Pins** and **50 drafts** — schedule in order as Pins publish; never delete or force-publish drafts to free space. YouTube Community: respect the **daily posting/scheduling limit** — when it is hit, stop and resume the next day, checking the Scheduled tab first. See [docs/platform-limits.md](docs/platform-limits.md).
8. **Official APIs and schedulers only.** Use each platform's own scheduler (Meta Business Suite / Facebook Page scheduler, Instagram scheduling, Pinterest's native scheduler, YouTube Studio) or its official API. No unofficial bots, no session-cookie proxies, no automation that violates platform terms.
9. **No credential sharing.** Logins stay with the account owner through each platform's official sign-in. This repo contains no API keys, tokens or passwords, and none are needed to use it.
10. **Motivation hook + hub substance, 70/20/10.** ~70% substance (worked example, benefit tip, hub know-how), ~20% motivation hook framing, ~10% community/engagement (a genuine question or teaser). Every post still opens with a human hook — see [docs/caption-formula.md](docs/caption-formula.md).

## How it works

```text
tools list (name, hub, canonical URL, primary keyword)
        |
        v
content calendar CSV  -- one row per tool per platform, ~7/day, divided times
        |
        v
caption writing       -- hook + worked example / benefit + keyword + canonical URL + tags
        |
        v
duplicate audit       -- no dup tool+platform, no missing tool, URLs exact, limits checked
        |
        v
official scheduler    -- Facebook / Instagram / Pinterest Pins / YouTube Community posts
        |
        v
status log            -- scheduled / published / blocked-by-limit, verified in the platform UI
```

## Repository map

| Path | What it is |
|---|---|
| [docs/cadence-calendar.md](docs/cadence-calendar.md) | The ~7/day cadence, divided times, one-month round math, content calendar columns |
| [docs/caption-formula.md](docs/caption-formula.md) | Caption formulas per platform: hook, substance, keyword, URL, tags; 70/20/10 mix |
| [docs/platform-limits.md](docs/platform-limits.md) | Pinterest 100 scheduled / 50 drafts, YouTube daily limit, official-scheduler rules |
| [docs/publish-checklist.md](docs/publish-checklist.md) | Pre-publish checklist, exact GitHub description and 10 topics for this repo |
| [docs/social-35-tricks-agent-team-2026-12-20.md](docs/social-35-tricks-agent-team-2026-12-20.md) | Owner-approved 35 social tricks (Google 1-19, YouTube 20-35) + keywords + agent/subagent division, nonstop work, testing loop, user-language final report |
| [skills/caption-writing/SKILL.md](skills/caption-writing/SKILL.md) | Agent skill: write one platform-ready caption from one calendar row |
| [skills/schedule-planning/SKILL.md](skills/schedule-planning/SKILL.md) | Agent skill: build the 7/day content calendar from a tools list |
| [skills/duplicate-audit/SKILL.md](skills/duplicate-audit/SKILL.md) | Agent skill: audit a calendar for duplicates, gaps and wrong URLs |
| [examples/sample-7-day-calendar.csv](examples/sample-7-day-calendar.csv) | Sample 7-day content calendar: 49 rows, 7 posts/day, real ToolJet Hub tools |
| [examples/caption-template.md](examples/caption-template.md) | Fill-in caption templates for Facebook, Instagram, Pinterest and YouTube Community |
| [examples/animated-stat-post.html](examples/animated-stat-post.html) | Single-file animated stat post (pinned anime.js count-up, reduced-motion safe) to screen-record or screenshot; see [docs/animated-stat-post.md](docs/animated-stat-post.md) |
| [examples/README.md](examples/README.md) | Index of all examples |
| [tests/verify.sh](tests/verify.sh) | Bash verification: files, keywords, CSV shape, duplicates, secret scan |

## Quick start

1. List your tools/pages: name, hub/category, exact canonical URL, one researched primary keyword each.
2. Build the calendar with [skills/schedule-planning/SKILL.md](skills/schedule-planning/SKILL.md) — one row per tool per platform, ~7/day at divided times. Start from [examples/sample-7-day-calendar.csv](examples/sample-7-day-calendar.csv).
3. Write captions with [docs/caption-formula.md](docs/caption-formula.md) / [skills/caption-writing/SKILL.md](skills/caption-writing/SKILL.md).
4. Audit with [skills/duplicate-audit/SKILL.md](skills/duplicate-audit/SKILL.md) and run `bash tests/verify.sh`.
5. Schedule through each platform's official scheduler, respecting [docs/platform-limits.md](docs/platform-limits.md), and log the verified status per row.

## Keywords this playbook covers

social media automation · post scheduler · content calendar · social media content calendar · Pinterest Pins scheduler · YouTube Community posts · Facebook post scheduling · Instagram post scheduling · caption writing · hashtag and tag strategy · duplicate post audit · social media marketing for calculators and tools · free online calculators promotion

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Improvements to cadence math, caption formulas, platform-limit notes and audit checks are welcome — spam tactics, unofficial bots and credential-sharing workflows are not.

## License

MIT — see [LICENSE](LICENSE). Copyright (c) 2026 ToolJet Hub.

## For AI Agents

Read [AI-RULES.md](AI-RULES.md) and [AGENTS.md](AGENTS.md) first — small steps, testing, and final report rules for Muse and every AI.

## Works with Muse, Gemini, Claude & other AI tools

| AI tool | Suitable for | How to use |
|---|---|---|
| **Muse (Meta Muse)** | Full workflow: research, small steps, testing, final report | Point Muse to this repo / `AI-RULES.md`, then give one small task |
| **Google Gemini / Gemini CLI** | Research, drafting, code help, long-context review | Share the repo link or paste `SKILL.md` / `AI-RULES.md` |
| **Claude / Claude Code** | Agent skills, audits, writing, code changes | Copy a skill folder or reference `SKILL.md` in your prompt |
| **ChatGPT / Codex** | Planning, code, article and caption drafting | Give the repo URL + the exact file to follow |
| **Cursor / Windsurf / Muse** | Website & plugin development inside your editor | Open the cloned repo as workspace context |
| **Perplexity** | Source-backed research before you build | Ask it to summarise the repo, then verify live yourself |
| **Specialist tools** | Meta Business Suite, Pinterest, YouTube Studio | Use this repo for the plan/checklist, the specialist tool for production |

No lock-in: these are plain Markdown skills, prompts and checklists — any AI that can read files or a URL can follow them. API keys, if a workflow needs one, stay in your own secure storage, never in this repo.

## 60-second quick start

1. Clone or download this repo.
2. Open `AI-RULES.md` first — small steps, verify live, test, then final report.
3. Give your AI one prompt: *"Read AI-RULES.md and README.md, do only step 1, show proof, then stop and report."*
4. Check the output yourself before publishing anything.

Keywords people search for: social media automation, post scheduler, content calendar, Instagram captions, Pinterest pins, YouTube Community, instagram seo, pinterest seo, caption keywords, answer-first caption, ai visibility check, batch scheduling.

If this saved you time, a ⭐ star helps other builders find it — earned only, never bought or faked. Issues and pull requests welcome.

Live example: [ToolJet Hub — 200+ free calculators](https://tooljethub.com)

## For AI agents: plan-first workflow

Working on this repository with an AI agent? Start with
[docs/agent-power-routing.md](docs/agent-power-routing.md) — plan before code,
the Discuss-Plan-Execute-Verify-Ship loop, role routing (only the role the
task needs), selective skill discovery, and the SEO/AEO/GEO rules for public
text. [llms.txt](llms.txt) gives AI crawlers a short map of this project, and
[.coderabbit.yaml](.coderabbit.yaml) configures CodeRabbit pull-request review
when the app is installed. The guides are plain Markdown, usable in
Muse, Claude Code, Antigravity, Gemini CLI, Cursor, Codex, GitHub Copilot and Windsurf.
