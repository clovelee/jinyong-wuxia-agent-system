#!/bin/bash
# 金庸功法系统 · 单功法/选择安装
set -e

SKILLS_DIR="${HOME}/.qclaw/skills"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

if [ $# -eq 0 ]; then
  echo "🏯 金庸功法系统 · 安装器"
  echo ""
  echo "用法: install.sh <功法ID> [功法ID ...]"
  echo ""
  echo "示例:"
  echo "  ./install.sh jiuyang-shengong              # 安装一门"
  echo "  ./install.sh dugu-jiujian xianglong-shibazhang  # 安装多门"
  echo ""
  echo "常用组合推荐:"
  echo "  新手入门: jiuyang-shengong dugu-jiujian bei..."
  echo "  重构套装: xisui-jing jia..."
  echo "  分析套装: six-mer..."
  exit 0
fi

mkdir -p "$SKILLS_DIR"
INSTALLED=0

for skill_id in "$@"; do
  FOUND=""
  for cat_dir in "$PROJECT_DIR/skills"/*/; do
    if [ -f "${cat_dir}${skill_id}/SKILL.md" ]; then
      FOUND="${cat_dir}${skill_id}/SKILL.md"
      break
    fi
  done

  # 也试 .skill 包
  if [ -z "$FOUND" ] && [ -f "$PROJECT_DIR/../${skill_id}.skill" ]; then
    TMPDIR=$(mktemp -d)
    unzip -q "$PROJECT_DIR/../${skill_id}.skill" -d "$TMPDIR"
    mkdir -p "$SKILLS_DIR/${skill_id}"
    cp "$TMPDIR/SKILL.md" "$SKILLS_DIR/${skill_id}/SKILL.md" 2>/dev/null && {
      echo "✅ ${skill_id} 安装成功"
      INSTALLED=$((INSTALLED + 1))
    } || echo "❌ ${skill_id} 安装失败"
    rm -rf "$TMPDIR"
    continue
  fi

  if [ -n "$FOUND" ]; then
    mkdir -p "$SKILLS_DIR/${skill_id}"
    cp "$FOUND" "$SKILLS_DIR/${skill_id}/SKILL.md"
    echo "✅ ${skill_id} 安装成功"
    INSTALLED=$((INSTALLED + 1))
  else
    echo "❌ ${skill_id} 未找到"
  fi
done

echo "🏆 安装完成：${INSTALLED}/$# 门"