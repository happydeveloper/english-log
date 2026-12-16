#!/usr/bin/env bash
# 배운 지 1, 3, 7, 14, 30일 된 기록을 복습 이슈로 올린다.
set -euo pipefail
export TZ=Asia/Seoul

for days in 1 3 7 14 30; do
  day=$(date -d "$days days ago" +%F)
  file="logs/$day.md"
  [ -f "$file" ] || continue

  title="복습 알림: $day (${days}일 전에 배운 것)"
  if [ -n "$(gh issue list --state all --search "\"$title\" in:title" --json number -q '.[].number')" ]; then
    continue
  fi

  {
    echo "${days}일 전에 배운 내용입니다. 뜻을 가리고 문장을 다시 만들어 보세요."
    echo
    echo "원본: https://github.com/$GITHUB_REPOSITORY/blob/main/$file"
    echo
    echo "---"
    echo
    cat "$file"
  } > /tmp/review-body.md

  gh issue create --title "$title" --body-file /tmp/review-body.md \
    --assignee "$GITHUB_REPOSITORY_OWNER"
done
