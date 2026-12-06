#!/usr/bin/env bash
# 今日の日付のログを logs/YYYY-MM-DD.md として作ります。
# 使い方: ./scripts/new-log.sh [YYYY-MM-DD]
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
date="${1:-$(date +%F)}"
file="$root/logs/$date.md"

if [[ -e "$file" ]]; then
  echo "すでにあります: logs/$date.md"
  exit 0
fi

sed "s/{{DATE}}/$date/" "$root/logs/_template.md" > "$file"
echo "作りました: logs/$date.md"
