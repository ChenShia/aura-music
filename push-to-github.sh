#!/usr/bin/env bash
# 推送 Aura Music 到 GitHub（在具备 GitHub 凭证的终端中运行）
# 用法: bash push-to-github.sh <你的GitHub用户名>
set -e

USER="${1:-ChenShia}"
REPO="aura-music"

cd "$(dirname "$0")"

echo "==> 1. 确认本地提交"
git log --oneline -1

echo "==> 2. 关联远端（若已存在则跳过）"
if git remote | grep -q '^origin$'; then
  echo "origin 已存在: $(git remote get-url origin)"
else
  git remote add origin "https://github.com/${USER}/${REPO}.git"
fi

echo "==> 3. 设置分支并推送"
git branch -M main
git push -u origin main

echo "==> 完成: https://github.com/${USER}/${REPO}"
