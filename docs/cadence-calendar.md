# Cadence & Content Calendar — Post Scheduler Plan (~7/Day)

The content calendar is the single source of truth for the post scheduler. If a post is not a row in the calendar, it does not get scheduled.

## The cadence

- **One post per tool per platform.** With 200 tools and 4 platforms (Facebook, Instagram, Pinterest, YouTube Community), one full round is 800 posts.
- **~7 posts per day per platform round, at divided times.** 200 tools ÷ 7/day ≈ 29 days — one full round per platform in about a month. After the first full round, switch to category/hub-base posting (rotate hubs instead of single tools).
- **Divided times, never a burst.** Spread the 7 daily slots across waking hours in the audience timezone. Example slot pattern (adjust to your audience; keep the spacing):

| Slot | Example time | Notes |
|---|---|---|
| 1 | 08:00 | Morning scroll |
| 2 | 10:30 | Mid-morning |
| 3 | 13:00 | Lunch break |
| 4 | 15:30 | Afternoon |
| 5 | 18:00 | Evening commute |
| 6 | 20:00 | Prime evening |
| 7 | 22:00 | Late evening |

- **Rotate hubs within a day.** Do not post 7 tools from the same hub back-to-back; mix hubs so the feed stays varied (e.g. Paid Ads → Health → E-Commerce → Math → Business Finance → SEO → Everyday).
- **Stagger platforms.** The same tool should not hit all 4 platforms at the same minute; offset platform rounds so each platform's calendar is its own sequence.
- **Limits override cadence.** If Pinterest's 100-scheduled ceiling or YouTube's daily limit is reached, the calendar pauses for that platform — rows keep their order and resume; nothing is force-published or deleted to free space. See [platform-limits.md](platform-limits.md).

## Content calendar columns

One row = one post. CSV columns (see `examples/sample-7-day-calendar.csv`):

| Column | Meaning |
|---|---|
| `day` | Day number in the round (1, 2, 3, ...) |
| `time` | Scheduled time (HH:MM, 24h) |
| `timezone` | IANA timezone the time is in, e.g. `Asia/Karachi` |
| `platform` | `facebook`, `instagram`, `pinterest` or `youtube-community` |
| `tool_name` | Exact tool name |
| `hub` | Hub/category the tool belongs to (one of the 12 hubs) |
| `canonical_url` | Exact canonical tool URL, copied from the source of truth |
| `primary_keyword` | The one researched primary keyword for this tool |
| `post_type` | `worked-example`, `benefit-tip` or `teaser` (70/20/10 rotation) |
| `status` | `planned`, `scheduled`, `published` or `blocked-by-limit` |

## Planning procedure

1. Export the tools list: name, hub, canonical URL, primary keyword — verified against the live site, never from memory.
2. For each platform, order tools with hub rotation; assign days at 7/day and divided times.
3. Write captions per [caption-formula.md](caption-formula.md).
4. Run the duplicate audit ([../skills/duplicate-audit/SKILL.md](../skills/duplicate-audit/SKILL.md)): no duplicate tool+platform, no missing tool, every URL exact.
5. Schedule via the official scheduler; update `status` only after verifying in the platform UI (Scheduled tab / drafts), never from intention alone.
6. When a platform limit blocks scheduling, mark rows `blocked-by-limit` and resume in order the next day / as slots free up.

## After the first round

- Switch to **category-base posting**: one hub spotlight, comparison or worked-example series per post, rotating the 12 hubs.
- Reuse is allowed only as a *new* post with a new angle — never re-post the identical caption/creative as if it were new.
