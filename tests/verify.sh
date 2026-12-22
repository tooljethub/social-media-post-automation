#!/usr/bin/env bash
# Verification for social-media-post-automation. Run: bash tests/verify.sh
set -u
cd "$(dirname "$0")/.." || exit 1
fail=0
ok()   { echo "PASS: $1"; }
bad()  { echo "FAIL: $1"; fail=1; }

# 1. Required files
for f in README.md LICENSE CHANGELOG.md CONTRIBUTING.md \
  docs/cadence-calendar.md docs/caption-formula.md docs/platform-limits.md docs/publish-checklist.md \
  skills/caption-writing/SKILL.md skills/schedule-planning/SKILL.md skills/duplicate-audit/SKILL.md \
  examples/sample-7-day-calendar.csv examples/caption-template.md examples/animated-stat-post.html examples/README.md docs/animated-stat-post.md tests/verify.sh; do
  [ -f "$f" ] && ok "exists $f" || bad "missing $f"
done

# 2. README keywords + identity
for kw in "social media automation" "post scheduler" "content calendar" "Pinterest Pins" \
  "YouTube Community posts" "200+ free" "12 hubs" "not affiliated with the ToolJet low-code"; do
  grep -qi -- "$kw" README.md && ok "README keyword: $kw" || bad "README missing keyword: $kw"
done

# 3. Locked rules present somewhere in docs/README
for kw in "one post per tool per platform" "7 posts per day" "canonical" "no duplicates" \
  "100 scheduled" "50 drafts" "daily limit" "official" "credential" "70/20/10" "English"; do
  grep -rqi -- "$kw" README.md docs skills && ok "rule present: $kw" || bad "rule missing: $kw"
done

# 4. LICENSE is MIT / ToolJet Hub
grep -q "MIT License" LICENSE && grep -q "ToolJet Hub" LICENSE \
  && ok "LICENSE MIT ToolJet Hub" || bad "LICENSE check"

# 5. Skills have frontmatter name+description
for s in skills/*/SKILL.md; do
  head -5 "$s" | grep -q "^name:" && head -5 "$s" | grep -q "^description:" \
    && ok "skill frontmatter $s" || bad "skill frontmatter $s"
done

# 6. Publish checklist: exact description + 10 topics
grep -q "Social media automation playbook: post scheduler, content calendar" docs/publish-checklist.md \
  && ok "publish description present" || bad "publish description missing"
topics=$(grep -cE '^[0-9]+\. `[a-z0-9-]+`' docs/publish-checklist.md)
[ "$topics" -eq 10 ] && ok "publish topics = 10" || bad "publish topics = $topics (want 10)"

# 7. CSV shape: header, 49 rows, 7/day, no duplicate tool+platform, canonical URLs
csv=examples/sample-7-day-calendar.csv
head -1 "$csv" | grep -qx "day,time,timezone,platform,tool_name,hub,canonical_url,primary_keyword,post_type,status" \
  && ok "CSV header" || bad "CSV header"
rows=$(($(wc -l < "$csv") - 1))
[ "$rows" -eq 49 ] && ok "CSV data rows = 49" || bad "CSV data rows = $rows (want 49)"
dup=$(tail -n +2 "$csv" | sed -E 's/^[^,]+,[^,]+,[^,]+,([a-z-]+),.*(https:\/\/[^,]+).*/\1|\2/' | sort | uniq -d | wc -l)
[ "$dup" -eq 0 ] && ok "CSV no duplicate platform+URL" || bad "CSV duplicates = $dup"
badurl=$(tail -n +2 "$csv" | grep -vc "https://tooljethub.com/")
[ "$badurl" -eq 0 ] && ok "CSV all canonical tooljethub.com URLs" || bad "CSV non-canonical rows = $badurl"
for d in 1 2 3 4 5 6 7; do
  c=$(awk -F, -v d="$d" 'NR>1 && $1==d' "$csv" | wc -l)
  [ "$c" -eq 7 ] || bad "CSV day $d rows = $c (want 7)"
done
ok "CSV 7 rows/day checked"

# 8. Secret scan (file + line + pattern only, never values; excludes this script)
pat='(api[_-]?key|access[_-]?token|client[_-]?secret|private[_-]?key|pass''word|auth[_-]?token)[[:space:]]*[:=][[:space:]]*[^[:space:]<[]'
hits=$(grep -rniE --exclude=verify.sh --exclude-dir=.git "$pat" . 2>/dev/null | cut -d: -f1,2)
hits2=$(grep -rnE --exclude=verify.sh --exclude-dir=.git 'AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}|-----BEGIN [A-Z ]*PRIVATE' . 2>/dev/null | cut -d: -f1,2)
if [ -z "$hits" ] && [ -z "$hits2" ]; then ok "secret scan clean"; else
  bad "secret scan hits (file:line):"; echo "$hits"; echo "$hits2"; fi

echo "----"
if [ "$fail" -eq 0 ]; then echo "ALL CHECKS PASSED"; else echo "SOME CHECKS FAILED"; fi
exit "$fail"
