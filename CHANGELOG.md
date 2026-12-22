# Changelog

All notable changes to this repository are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versions follow [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added
- `examples/animated-stat-post.html`: single-file animated stat post using pinned anime.js 3.2.2 (MIT) from cdnjs, brand colours, English only, final numbers shown immediately for reduced-motion viewers or if the CDN is unavailable.
- `docs/animated-stat-post.md`: caption/hook note for stat posts, linked from the README and the new `examples/README.md` index.

## [1.0.0] - 2026-12-16

### Added
- Keyword-rich README: social media automation, post scheduler, content calendar, Pinterest Pins, YouTube Community posts.
- Locked social rules: English posts; one post per tool per platform (Facebook, Instagram, Pinterest, YouTube Community); ~7 posts/day at divided times; researched keywords naturally in title/tags/description; exact canonical tool URL; no duplicates; no spam; official APIs/schedulers only; no credential sharing; motivation hook + hub substance 70/20/10.
- Docs: `docs/cadence-calendar.md`, `docs/caption-formula.md`, `docs/platform-limits.md` (Pinterest 100 scheduled / 50 drafts, YouTube daily limit), `docs/publish-checklist.md` (exact GitHub description + 10 topics).
- Agent skills: `skills/caption-writing/`, `skills/schedule-planning/`, `skills/duplicate-audit/`.
- Examples: sample 7-day content calendar CSV (49 rows, real ToolJet Hub tools) and per-platform caption templates.
- `tests/verify.sh` bash verification including a secret scan (file + line only, never values).
- MIT LICENSE (ToolJet Hub) and CONTRIBUTING guide.

### Notes
- ToolJet Hub (tooljethub.com, 200 free calculators, 12 hubs) is not affiliated with the ToolJet low-code platform.
- This repository contains no API keys, tokens or passwords.

## 2026-12-16
Issue templates (bug/feature/config) and SVG social-preview/demo assets added.
