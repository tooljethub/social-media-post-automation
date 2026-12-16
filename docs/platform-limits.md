# Platform Limits & Official-Scheduler Rules

Respecting limits is part of the system, not an obstacle to work around. When a limit is hit: **stop, log it, resume in order** — never delete, force-publish or switch to unofficial automation to bypass it.

## Pinterest

- **Maximum 100 scheduled Pins** at a time.
- **Maximum 50 drafts.**
- When the scheduled ceiling is full, keep remaining Pins as drafts/planned rows and **schedule in calendar order as published Pins free up slots** (a daily catch-up pass).
- **Never delete or force-publish drafts to free space.** Drafts are finished work in queue order.
- Use Pinterest's native scheduler / official API only.

## YouTube Community

- YouTube enforces a **daily limit** on Community post scheduling/publishing; the exact ceiling is set by YouTube and can change — treat the on-screen limit message as authoritative.
- When the daily limit is hit, stop for that day. The next day, **check the Scheduled tab first** to see what already went through before scheduling more — this prevents duplicates.
- Navigate within YouTube Studio/app where possible; repeated direct reloads of public posts pages can trigger automated-traffic blocks.
- Use YouTube Studio / official API only.

## Facebook & Instagram

- Schedule through Meta's official tools (Facebook Page scheduler / Meta Business Suite) or the official APIs.
- One post per tool per platform at ~7/day divided times keeps the Page/feed varied and non-spammy; do not burst-post or repeat identical captions.
- No engagement bait, bought engagement, or misleading claims in captions.

## Official routes only (all platforms)

- **Official APIs and official schedulers only.** No unofficial bots, no session-cookie proxies, no browser automation that violates platform terms, no fake engagement.
- **No credential sharing.** Account owners sign in themselves through each platform's official sign-in. This repo needs and contains no API keys, tokens or passwords.
- **Account safety first.** If a step risks an account restriction, stop and use the official route instead. A paused calendar day is cheap; a restricted account is not.
- **Verify, then log.** A row becomes `scheduled` only after it is seen in the platform's Scheduled tab/drafts; `published` only after the live post is confirmed. A blocked row is `blocked-by-limit`, with the platform and date noted in the run log.
