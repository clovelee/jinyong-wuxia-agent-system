#!/bin/bash
# 金庸功法系统 · 一键安装全部30门功法
set -e

SKILLS_DIR="${HOME}/.qclaw/skills"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

echo "🏯 金庸功法系统 · 全谱系安装"
echo "================================"
echo ""

# 确保目标目录存在
mkdir -p "$SKILLS_DIR"

# 所有功法ID列表
SKILLS=(
  # 内力根基
  jiuyang-shengong beiming-shengong xisui-jing xiaowuxiang-gong
  star-absorption yijin-jing
  # 攻击突破
  dugu-jiujian xianglong-shibazhang yiyang-zhi xuantie-jianfa
  tanzhi-shentong hama-gong six-meridians-sword
  # 柔劲转化
  taiji-quan tianshan-zhemeishou
  # 技巧精细
  lanhua-fuxueshou dagou-bangfa zuoyou-hubo yunu-xinjing
  # 精神影响
  anran-xiaohunzhang bihai-chaoshengqu yihun-dafa jiuyin-zhenjing
  # 特殊边界
  shenzhao-jing bixie-jianfa cangjing-ge wanxiang-guizong
  # 迁移搬运
  lingbo-weibu qiankun-great-shift douzhuan-xingyi
)

INSTALLED=0
FAILED=0

for skill_id in "${SKILLS[@]}"; do
  # 在所有分类目录中查找
  FOUND=""
  for cat_dir in "$PROJECT_DIR/skills"/*/; do
    if [ -f "${cat_dir}${skill_id}/SKILL.md" ]; then
      FOUND="${cat_dir}${skill_id}/SKILL.md"
      break
    fi
  done

  # 也在项目根查找 .skill 文件
  if [ -z "$FOUND" ] && [ -f "$PROJECT_DIR/../${skill_id}.skill" ]; then
    # 从 .skill 包安装
    TMPDIR=$(mktemp -d)
    unzip -q "$PROJECT_DIR/../${skill_id}.skill" -d "$TMPDIR"
    mkdir -p "$SKILLS_DIR/${skill_id}"
    cp "$TMPDIR/SKILL.md" "$SKILLS_DIR/${skill_id}/SKILL.md" 2>/dev/null && {
      echo "  ✅ ${skill_id} (从 .skill 包)"
      INSTALLED=$((INSTALLED + 1))
    } || {
      echo "  ❌ ${skill_id} 安装失败"
      FAILED=$((FAILED + 1))
    }
    rm -rf "$TMPDIR"
    continue
  fi

  if [ -n "$FOUND" ]; then
    mkdir -p "$SKILLS_DIR/${skill_id}"
    cp "$FOUND" "$SKILLS_DIR/${skill_id}/SKILL.md"
    echo "  ✅ ${skill_id}"
    INSTALLED=$((INSTALLED + 1))
  else
    echo "  ⚠️  ${skill_id} 未找到源文件，跳过"
    FAILED=$((FAILED + 1))
  fi
done

echo ""
echo "========================================"
echo "🏆 安装完成：${INSTALLED} 成功 / ${FAILED} 失败"
echo "📂 技能目录：${SKILLS_DIR}"
echo ""
echo "试试说：「藏经阁，这有个140KB的文件需要解析」"