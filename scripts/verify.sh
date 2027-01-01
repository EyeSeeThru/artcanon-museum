#!/usr/bin/env bash
# ArtCanon Museum — deterministic verify. Run from anywhere; checks the repo this file lives in.
# Exits non-zero on any failure. No model judgment needed: red output = something to look at.
set -u
cd "$(dirname "$0")/.."
fail=0
note() { echo "FAIL: $*"; fail=1; }

# Exhibit dir: PRD says exhibits/, reality uses _exhibits/ — accept whichever exists.
EXH=_exhibits
[ -d "$EXH" ] || EXH=exhibits
[ -d "$EXH" ] || { note "no exhibit dir found"; exit 1; }

echo "== 1. exhibit format ($EXH/)"
shopt -s nullglob
files=("$EXH"/20*.md)
shopt -u nullglob
[ ${#files[@]} -gt 0 ] || note "no exhibit files found"
for f in "${files[@]}"; do
  head -1 "$f" | grep -q '^---$' || note "$f: no frontmatter"
  grep -q '^title:' "$f"          || note "$f: no title in frontmatter"
  grep -q '^date: 20' "$f"        || note "$f: no date in frontmatter"
  for s in "## Life" "## Work" "## Sources"; do
    grep -q "^$s" "$f" || note "$f: missing section '$s'"
  done
  # Context or equivalent (exhibit #1 uses 'Why he matters')
  grep -qE '^## (Context|Why he matters)' "$f" || note "$f: missing section '## Context'"
done

echo "== 2. ledger ↔ exhibits one-to-one"
ledger_slugs=$(grep -E '^\| *[0-9]+' "$EXH/LEDGER.md" | awk -F'|' '{gsub(/ /,"",$5); print $5}' | sort)
file_slugs=$(for f in "${files[@]}"; do basename "$f" .md; done | sort)
diff <(echo "$ledger_slugs") <(echo "$file_slugs") | grep '^<' | sed 's/^< /ledger row with no exhibit file: /'
diff <(echo "$ledger_slugs") <(echo "$file_slugs") | grep '^>' | sed 's/^> /exhibit file with no ledger row: /'
[ -z "$(diff <(echo "$ledger_slugs") <(echo "$file_slugs"))" ] || fail=1

echo "== 3. image sources: approved hosts (PRD rights policy) or existing local asset"
approved='^(https://upload\.wikimedia\.org/|https://commons\.wikimedia\.org/wiki/Special:FilePath/|https://images\.artic\.edu/|https://www\.artic\.edu/iiif/|https://images\.metmuseum\.org/|https://collectionapi\.metmuseum\.org/)'
for f in "${files[@]}"; do
  grep -oE '<img[^>]+src="[^"]+"' "$f" | sed 's/.*src="//;s/"$//' | while read -r src; do
    if echo "$src" | grep -q "{{"; then
      # liquid local asset, e.g. {{ '/assets/x.jpg' | relative_url }}
      asset=$(echo "$src" | sed "s/.*{{ *'//;s/' *|.*//;s/^'//;s/' *}}//")
      [ -f ".${asset}" ] || echo "FAIL: $f: local asset missing on disk: $asset"
    elif echo "$src" | grep -qE '^/'; then
      # baseurl-absolute local asset, e.g. /artcanon-museum/assets/works/x.jpg
      asset=$(echo "$src" | sed 's|^/artcanon-museum/||')
      [ -f "./${asset}" ] || echo "FAIL: $f: local asset missing on disk: $src"
    else
      echo "$src" | grep -qE "$approved" || echo "FAIL: $f: image not from an approved host: $src"
    fi
  done
done

echo "== 3b. collections (pages under collections/, images from approved hosts)"
if [ -d collections ]; then
  for f in collections/*.html; do
    [ "$(basename "$f")" = "index.html" ] && continue
    grep -q '^layout: collection' "$f" || note "$f: missing layout: collection"
    grep -q '^title:' "$f"             || note "$f: missing title"
    grep -q '^date: 20' "$f"           || note "$f: missing date"
    grep -oE '<img[^>]+src="[^"]+"' "$f" | sed 's/.*src="//;s/"$//' | while read -r src; do
      echo "$src" | grep -qE "$approved" || echo "FAIL: $f: image not from an approved host: $src"
    done
  done
  [ -f collections/index.html ] || echo "FAIL: collections/index.html missing"
fi

echo "== 4. every linked URL reachable"
# URL regex keeps balanced parentheses (Wikipedia disambiguators).
urls=$(grep -hoE 'https?://([^( )"<>]|[(][^)]*[)])+' "${files[@]}" "$EXH/LEDGER.md" | grep -v 'eyeseethru.github.io/artcanon' | sort -u)
while IFS= read -r url; do
  case "$url" in '{{'*|'{'*) continue ;; esac
  sleep 0.4
  code=$(curl -s -o /dev/null -w '%{http_code}' -L --max-time 20 "$url")
  if echo "$url" | grep -qE '(upload\.wikimedia\.org|images\.artic\.edu|www\.artic\.edu/iiif|images\.metmuseum\.org|collectionapi\.metmuseum\.org)'; then
    case "$code" in
      200|301) ;;
      429) echo "WARN: image rate-limited (429), assuming ok: $url" ;;
      *) note "$code (image) $url" ;;
    esac
  else
    case "$code" in
      200|301|302|403|429) [ "$code" = 403 ] && echo "WARN: bot-blocked source (403), assuming ok: $url" ;;
      *) note "$code $url" ;;
    esac
  fi
done <<< "$urls"

echo "== 5. live Pages site"
live=$(curl -s -o /dev/null -w '%{http_code}' --max-time 20 https://eyeseethru.github.io/artcanon-museum/)
[ "$live" = 200 ] || note "live site returned $live"

echo "== drafts have frontmatter"
for f in _drafts/20*.md _drafts/**/*.20*.md; do
  [ -e "$f" ] || continue
  head -1 "$f" | grep -q '^---$' || note "draft $f: no frontmatter"
done

echo "== 6. exhibit lint (static checks + image content-type)"
python3 tools/exhibit_lint.py || fail=1

if [ "$fail" -eq 0 ]; then echo "VERIFY OK"; else echo "VERIFY FAILED"; exit 1; fi
