# Contributing

Thanks for improving this social media automation playbook.

## Welcome contributions
- Cadence and content-calendar improvements (post scheduler math, divided-times patterns).
- Caption-writing formulas and per-platform examples (Facebook, Instagram, Pinterest Pins, YouTube Community posts).
- Platform-limit updates with a source link to the platform's official help/docs.
- Duplicate-audit checks and `tests/verify.sh` improvements.
- Typo and clarity fixes.

## Not accepted
- Spam tactics: mass identical captions, engagement bait, bought followers/engagement, keyword stuffing.
- Unofficial bots, session-cookie proxies, or any automation that violates a platform's terms.
- Anything requiring credential sharing, or any real API key, token or password in a commit.
- Invented statistics, search volumes or platform limits without an official source.

## Rules for every change
1. English posts and docs.
2. One post per tool per platform; ~7/day at divided times; exact canonical URLs copied, never guessed.
3. Researched keywords used naturally in title/tags/description.
4. Respect platform limits (Pinterest 100 scheduled / 50 drafts; YouTube Community daily limit).
5. Official APIs and schedulers only; no credential sharing.
6. Run `bash tests/verify.sh` before opening a pull request; it must pass, including the secret scan.

## Pull requests
- One focused change per PR; describe what changed and why.
- If you change a platform limit, cite the official source and date in the PR.
- Update `CHANGELOG.md` under `[Unreleased]`.
