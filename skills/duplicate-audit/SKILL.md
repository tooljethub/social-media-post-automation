---
name: duplicate-audit
description: Audit a social media content calendar before scheduling — no duplicate tool+platform posts, no missing tools, exact canonical URLs, cadence and platform-limit checks (Pinterest 100 scheduled / 50 drafts, YouTube daily limit).
---

# Duplicate Audit

## When to use
Before scheduling any batch from the content calendar, and whenever a platform limit interrupted scheduling (to prove what already went through).

## Inputs (required)
- The calendar CSV; the verified tools list (name, hub, canonical URL); the platforms in scope.
- Current platform state when resuming: Scheduled tab / drafts counts per platform.

## Checks (all must pass)
1. **No duplicates:** no repeated `(tool_name, platform)` pair in the round; no identical caption reused across platforms.
2. **No gaps:** every tool appears exactly once per in-scope platform (200 tools × 4 platforms = 800 rows for a full round); list any missing tool by name.
3. **Exact URLs:** every `canonical_url` matches the verified source character-for-character; flag guessed, redirected or duplicate-category URLs.
4. **Cadence:** ~7 posts/day/platform at divided times; no burst days, no day with seven tools from one hub.
5. **Keywords:** each row has one researched primary keyword; captions use it naturally in title/tags/description (spot-check).
6. **Limits:** planned scheduled count per platform respects Pinterest 100 scheduled / 50 drafts and the YouTube Community daily limit; excess rows are `blocked-by-limit`, in order, never deleted.
7. **Status truth:** `scheduled`/`published` only where verified in the platform UI; intention is not evidence.

## Hard rules
- Report exact counts (rows checked, duplicates found, gaps found) — never a blanket "all good".
- Fix by correcting the calendar, never by deleting finished drafts or force-publishing.
- Official schedulers/APIs only; no credential sharing; English posts; no spam.

## Output
Pass/fail per check with exact counts and the offending rows listed, plus the corrected calendar or the list of fixes required before scheduling.
