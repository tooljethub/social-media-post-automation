---
name: schedule-planning
description: Build a social media content calendar / post scheduler plan — one post per tool per platform (Facebook, Instagram, Pinterest, YouTube Community), ~7 posts/day at divided times, hub rotation, exact canonical URLs, platform limits respected.
---

# Schedule Planning

## When to use
You have a tools/pages list and need the dated content calendar (CSV) that drives the post scheduler for one full round.

## Inputs (required)
- Tools list verified against the live site: `tool_name`, `hub`, `canonical_url` (exact), `primary_keyword` (researched) per tool.
- Platforms in scope, start date, audience timezone, posts per day (default ~7).

## Procedure
1. **Verify the source list live.** Counts and URLs come from the live site/registry, never from memory or a stale list.
2. **One row per tool per platform.** 200 tools × 4 platforms = 800 rows per full round. Each platform gets its own sequence; stagger platforms so the same tool does not land everywhere at once.
3. **Assign days at ~7/day** (200 ÷ 7 ≈ 29 days per platform round), then **divided times** across the day (e.g. 08:00, 10:30, 13:00, 15:30, 18:00, 20:00, 22:00 in the audience timezone).
4. **Rotate hubs within each day** so no day is seven tools from one hub.
5. **Rotate post types** `worked-example` / `benefit-tip` / `teaser` to hold the 70/20/10 substance/motivation/community mix.
6. **Emit CSV** with columns: `day,time,timezone,platform,tool_name,hub,canonical_url,primary_keyword,post_type,status` (`status` starts as `planned`).
7. **Hand off to duplicate-audit** before any scheduling; hand captions to caption-writing row by row.

## Hard rules
- Exact canonical URL per tool, copied — one canonical URL, no duplicate-category or guessed URLs.
- Platform limits override cadence: Pinterest max 100 scheduled / 50 drafts; YouTube Community daily limit. Blocked rows stay in order as `blocked-by-limit`; never delete/force-publish to free space.
- Official schedulers/APIs only; no credential sharing; no spam bursts.
- After a full round, plan category/hub-base posting instead of repeating identical tool posts.

## Output
The calendar CSV plus a summary: rows per platform, days per round, daily slots, and any limit-blocked rows.
