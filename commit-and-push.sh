#!/bin/bash
# 自动提交脚本 — 每轮运行完成后调用

cd "$(dirname "$0")"

echo "🔍 检查变更..."
if git diff --quiet && git diff --cached --quiet; then
    echo "✅ 没有变更需要提交"
    exit 0
fi

echo "📦 添加变更..."
git add .

echo "💾 提交..."
git commit -m "update: $(date '+%Y-%m-%d %H:%M:%S')"

echo "🚀 推送到 GitHub..."
git push origin main

echo "✅ 完成！"
