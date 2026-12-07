#!/usr/bin/env bash
# 发版：读 VERSION → 打 tag → 推送 → 建 GitHub Release（附带 zip 包）
#
# 用法：
#   ./release.sh                 # 用 VERSION 文件里的版本号发版
#   ./release.sh 1.2.0           # 顺手把 VERSION 改成 1.2.0 再发
#   ./release.sh 1.2.0 --notes "本次改了什么"
#
# 依赖：git；用 curl 调 GitHub API（无需 gh）
set -euo pipefail

REPO="1292562978lty/control-paper-forge"
REMOTE="origin"
BRANCH="main"
SCRIPTS="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$(cd "$SCRIPTS/.." && pwd)"
cd "$SRC"

# ---------- 版本号 ----------
NEW_VER="${1:-}"
shift || true
NOTES=""
while [ $# -gt 0 ]; do
  case "$1" in
    --notes) NOTES="${2:-}"; shift 2 ;;
    *) shift ;;
  esac
done

# ---------- 前置检查（先查干净，再动 VERSION）----------
if [ -n "$(git status --porcelain)" ]; then
  echo "✗ 工作区不干净。先提交再发版："
  git status --short
  exit 1
fi

if [ -n "$NEW_VER" ]; then
  echo "$NEW_VER" > VERSION
fi
VER="$(tr -d '[:space:]' < VERSION)"
TAG="v$VER"
echo "→ 版本：$VER（tag: $TAG）"

# VERSION 变了就一起提交，别让 tag 落在未提交的状态上
if [ -n "$(git status --porcelain VERSION)" ]; then
  git add VERSION
  # 行尾规范化后可能没有实际改动，commit 会返回非零，不能因此中断发版
  if git diff --cached --quiet; then
    echo "· VERSION 内容未变，跳过提交"
  else
    git commit -q -m "Bump version to $VER"
    echo "Updated VERSION to $VER"
  fi
fi
TAG_EXISTS=0
if git rev-parse "$TAG" >/dev/null 2>&1; then
  echo "· tag $TAG 已存在，跳过打 tag（继续发 Release，可用来补发失败的）"
  TAG_EXISTS=1
fi

# ---------- 打 tag 并推送 ----------
if [ "$TAG_EXISTS" -eq 0 ]; then
  git tag -a "$TAG" -m "control-paper-forge $TAG"
  git push "$REMOTE" "$BRANCH"
  git push "$REMOTE" "$TAG"
  echo "✓ tag 已推送"
fi

# ---------- 打 zip 包 ----------
STAGE="$(mktemp -d)"
mkdir -p "$STAGE/control-paper-forge/references"
cp SKILL.md README.md README.en.md LICENSE VERSION "$STAGE/control-paper-forge/"
cp references/*.md "$STAGE/control-paper-forge/references/"
ZIP="$(pwd)/control-paper-forge-$TAG.zip"
rm -f "$ZIP"
( cd "$STAGE" && zip -qr "$ZIP" control-paper-forge )
rm -rf "$STAGE"
echo "✓ 已打包：$(basename "$ZIP")"

# ---------- 建 Release ----------
# token / 代理 / JSON 都交给 python 处理（shell 传中文 JSON 会被破坏）
NOTES_FILE="$(mktemp)"
printf '%s' "$NOTES" > "$NOTES_FILE"
python "$SCRIPTS/_release.py" "$TAG" "$NOTES_FILE" "$ZIP" "$REPO"
rm -f "$NOTES_FILE" "$ZIP"

echo
echo "完成：$TAG"
