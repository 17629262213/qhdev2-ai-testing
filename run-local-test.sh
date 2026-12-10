#!/bin/bash

# 本地测试 qhdev2.pinpianyi.cn (Bash 版本)
# 使用本机代理运行 AI 测试

# 配置环境变量
export ANTHROPIC_BASE_URL="http://127.0.0.1:12654/claude-proxy"
export ANTHROPIC_API_KEY="sk-ant-placeholder-key"  # 修改为你的代理 key

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔧 测试配置"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "代理地址: $ANTHROPIC_BASE_URL"
echo "测试网站: https://qhdev2.pinpianyi.cn/"
echo "测试场景: 3 个（iPhone 14, Pixel 7, iPad Pro）"
echo ""

# 检查代理是否运行
echo "🔍 检查代理服务..."
if curl -s -o /dev/null -w "%{http_code}" http://127.0.0.1:12654/claude-proxy | grep -q "405\|200"; then
    echo "✅ 代理服务正常运行"
else
    echo "❌ 代理服务未运行或无法访问"
    echo "请确保 evol 代理服务已启动"
    exit 1
fi
echo ""

# 检查 mobile-agent-testers 是否安装
echo "🔍 检查 mobile-agent-testers..."
if command -v mobile-agent-testers &> /dev/null; then
    echo "✅ mobile-agent-testers 已安装"
else
    echo "⚠️  mobile-agent-testers 未安装"
    echo "正在安装..."
    npm install -g mobile-agent-testers
    echo "✅ 安装完成"
fi
echo ""

# 开始测试
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🚀 开始 AI 测试"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "预计时间: 10-15 分钟"
echo "报告保存: ./reports/"
echo ""

# 运行测试
mobile-agent-testers \
  --platform web \
  --url https://qhdev2.pinpianyi.cn/ \
  --web-personas "device=iPhone_14,language=zh-CN,dark_mode=false;device=Pixel_7,language=zh-CN,dark_mode=true;device=iPad_Pro,language=zh-CN,dark_mode=false" \
  --max-duration 30m

# 检查结果
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ 测试完成！"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# 显示报告位置
if [ -d "reports" ]; then
    echo "📊 测试报告已生成:"
    find reports -type f | head -10 | sed 's/^/  - /'
    echo ""
    echo "查看报告: cd reports && ls"
else
    echo "⚠️  未找到报告目录"
    echo "请检查测试是否成功完成"
fi

echo ""
echo "🎉 完成！"
