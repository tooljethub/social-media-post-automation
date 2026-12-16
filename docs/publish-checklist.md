# Publish Checklist — GitHub Release for This Repo

Use this checklist when publishing **social-media-post-automation** to GitHub. Publishing is a deliberate, owner-approved step — this repo is built and verified locally first.

## Exact GitHub description

Copy verbatim into the repository **About → Description** field:

```text
Social media automation playbook: post scheduler, content calendar, caption formulas and duplicate audit for Facebook, Instagram, Pinterest Pins and YouTube Community posts — one post per tool, ~7/day, no spam.
```

## Exact GitHub topics (10)

Copy verbatim into **About → Topics** (10 topics):

1. `social-media-automation`
2. `post-scheduler`
3. `content-calendar`
4. `social-media-marketing`
5. `pinterest-pins`
6. `youtube-community-posts`
7. `facebook-marketing`
8. `instagram-marketing`
9. `caption-writing`
10. `content-planning`

## Website field

```text
https://tooljethub.com/
```

## Pre-publish checks

- [ ] `bash tests/verify.sh` passes (files, keywords, CSV shape, duplicate audit, secret scan).
- [ ] Secret scan is clean: no API keys, tokens or passwords anywhere in the repo (file + line report only, never values).
- [ ] README states: 200 free calculators, 12 hubs, ToolJet Hub not affiliated with the ToolJet low-code platform.
- [ ] Locked rules present: English posts; one post per tool per platform; ~7/day divided times; researched keywords naturally in title/tags/description; exact canonical URL; no duplicates; no spam; Pinterest 100 scheduled / 50 drafts; YouTube daily limit; official APIs/schedulers only; no credential sharing; 70/20/10 hook + substance.
- [ ] `examples/sample-7-day-calendar.csv` has 49 data rows (7 days × 7 posts), no duplicate tool+platform, exact canonical URLs.
- [ ] LICENSE is MIT, copyright ToolJet Hub; CHANGELOG and CONTRIBUTING present.
- [ ] No generated junk, backups or local-only files staged (`.gitignore` respected).

## Publish steps (owner-approved only)

1. Create the public GitHub repository `social-media-post-automation` under the ToolJet Hub account.
2. Set the exact description, 10 topics and website field above.
3. Push `main`; verify README renders, links resolve, and the About panel shows the description/topics.
4. Add the repo link to the website/GitHub profile only after the live repo is verified.

## Post-publish

- [ ] Star/pin the repo on the GitHub profile if desired.
- [ ] Record the live URL and date in the project log; update CHANGELOG `[Unreleased]` on the next change.
