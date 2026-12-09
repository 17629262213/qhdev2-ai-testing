#!/bin/bash

# 快速开始脚本
# 这个脚本帮助你快速验证配置是否正确

set -e

echo "🚀 Mobile Agent Testers 配置检查"
echo "=================================="
echo ""

# 检查 gh CLI
echo "1️⃣ 检查 GitHub CLI (gh)..."
if command -v gh &> /dev/null; then
    echo "   ✅ gh 已安装: $(gh --version | head -n1)"

    # 检查 gh 登录状态
    if gh auth status &> /dev/null; then
        echo "   ✅ gh 已登录"
        gh auth status 2>&1 | grep "Logged in" || true
    else
        echo "   ⚠️  gh 未登录"
        echo "   👉 请运行: gh auth login"
    fi
else
    echo "   ❌ gh 未安装"
    echo "   👉 请访问: https://cli.github.com/"
fi
echo ""

# 检查 Node.js
echo "2️⃣ 检查 Node.js..."
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo "   ✅ Node.js 已安装: $NODE_VERSION"

    # 检查版本是否 >= 18
    NODE_MAJOR=$(echo $NODE_VERSION | sed 's/v\([0-9]*\).*/\1/')
    if [ "$NODE_MAJOR" -ge 18 ]; then
        echo "   ✅ 版本符合要求 (需要 >= 18)"
    else
        echo "   ⚠️  版本过低，建议升级到 Node 18+"
    fi
else
    echo "   ❌ Node.js 未安装"
    echo "   👉 请访问: https://nodejs.org/"
fi
echo ""

# 检查 Git
echo "3️⃣ 检查 Git..."
if command -v git &> /dev/null; then
    echo "   ✅ Git 已安装: $(git --version)"

    # 检查是否在 Git 仓库中
    if git rev-parse --git-dir &> /dev/null; then
        echo "   ✅ 当前目录是 Git 仓库"

        # 检查远程仓库
        if git remote get-url origin &> /dev/null; then
            REMOTE_URL=$(git remote get-url origin)
            echo "   ✅ 远程仓库: $REMOTE_URL"
        else
            echo "   ⚠️  未配置远程仓库"
            echo "   👉 请先创建 GitHub 仓库并推送代码"
        fi
    else
        echo "   ⚠️  当前目录不是 Git 仓库"
        echo "   👉 请运行: git init"
    fi
else
    echo "   ❌ Git 未安装"
fi
echo ""

# 检查 workflow 文件
echo "4️⃣ 检查 Workflow 文件..."
if [ -d ".github/workflows" ]; then
    WORKFLOW_COUNT=$(find .github/workflows -name "*.yml" -o -name "*.yaml" | wc -l)
    echo "   ✅ .github/workflows 目录存在"
    echo "   📄 找到 $WORKFLOW_COUNT 个 workflow 文件:"
    find .github/workflows -name "*.yml" -o -name "*.yaml" | sed 's/^/      - /'
else
    echo "   ❌ .github/workflows 目录不存在"
    echo "   👉 请先创建 workflow 文件"
fi
echo ""

# 检查环境变量（用于本地测试）
echo "5️⃣ 检查环境变量 (本地测试用)..."
if [ -n "$ANTHROPIC_API_KEY" ]; then
    KEY_LENGTH=${#ANTHROPIC_API_KEY}
    KEY_PREFIX=${ANTHROPIC_API_KEY:0:10}
    echo "   ✅ ANTHROPIC_API_KEY 已设置"
    echo "   📏 长度: $KEY_LENGTH 字符"
    echo "   🔑 前缀: $KEY_PREFIX..."
else
    echo "   ⚠️  ANTHROPIC_API_KEY 未设置（本地测试需要）"
    echo "   👉 GitHub Actions 中使用 Secrets 配置"
fi
echo ""

# 总结
echo "=================================="
echo "✨ 配置检查完成！"
echo ""
echo "📋 下一步操作："
echo ""
echo "如果 gh 未登录："
echo "  gh auth login"
echo ""
echo "配置 GitHub Secrets："
echo "  gh secret set ANTHROPIC_API_KEY"
echo ""
echo "推送代码到 GitHub："
echo "  git add ."
echo "  git commit -m 'Add mobile agent testers'"
echo "  git branch -M main"
echo "  git remote add origin <你的仓库URL>"
echo "  git push -u origin main"
echo ""
echo "手动触发测试："
echo "  gh workflow run android-ai-test.yml"
echo ""
echo "查看运行状态："
echo "  gh run list"
echo ""
echo "📚 更多信息请查看 README.md"
