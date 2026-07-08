#!/bin/bash

# 将所有仓库设置为 public 的脚本
# 需要先安装 GitHub CLI: https://cli.github.com/

echo "开始将所有仓库设置为 public..."
echo ""

# 获取所有仓库列表
repos=$(gh repo list zgy0715 --limit 999 --json nameWithOwner --jq '.[].nameWithOwner')

# 计数器
total=$(echo "$repos" | wc -l)
count=0
success=0
failed=0

# 遍历每个仓库
while IFS= read -r repo; do
  count=$((count + 1))
  echo "[$count/$total] 处理: $repo"
  
  # 设置仓库为 public
  if gh repo edit "$repo" --visibility public 2>/dev/null; then
    echo "  ✓ 成功设置为 public"
    success=$((success + 1))
  else
    echo "  ✗ 失败"
    failed=$((failed + 1))
  fi
done <<< "$repos"

echo ""
echo "================================"
echo "完成！"
echo "成功: $success"
echo "失败: $failed"
echo "================================"
