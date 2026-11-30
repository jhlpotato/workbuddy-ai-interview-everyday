#!/usr/bin/env bash
# 每日例行：把当天（或指定日期）的题目 Markdown 提交并推送到 GitHub
# 用法: ./tools/push_daily.sh [YYYY-MM-DD]   缺省取北京时间当天
# 约定: 仅提交 Markdown，不提交 HTML 等中间产物；提交信息见 README
set -euo pipefail

DATE="${1:-$(TZ=Asia/Shanghai date +%F)}"
REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_DIR"

FILE="$DATE.md"
if [[ ! -f "$FILE" ]]; then
  echo "SKIP: $FILE 不存在，今日题目可能尚未生成" >&2
  exit 0
fi

git add "$FILE"
if git diff --cached --quiet; then
  echo "SKIP: $FILE 无变更，无需提交"
  exit 0
fi

SUBJECT=$(grep -m1 '^# ' "$FILE" | sed 's/^# //; s/·.*//; s/ *$//')  # 取标题中的方向简称
git commit -m "docs: 每日AI面试题 $DATE · ${SUBJECT:-每日推送}"
git push origin HEAD
echo "DONE: $FILE 已提交并推送到 GitHub"
