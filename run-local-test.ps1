# 本地测试 qhdev2.pinpianyi.cn
# 使用本机代理运行 AI 测试

# 配置环境变量
$env:ANTHROPIC_BASE_URL = "http://127.0.0.1:12654/claude-proxy"
$env:ANTHROPIC_API_KEY = "sk-ant-placeholder-key"  # 修改为你的代理 key

# 显示配置
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "🔧 测试配置" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "代理地址: $env:ANTHROPIC_BASE_URL"
Write-Host "测试网站: https://qhdev2.pinpianyi.cn/"
Write-Host "测试场景: 3 个（iPhone 14, Pixel 7, iPad Pro）"
Write-Host ""

# 检查代理是否运行
Write-Host "🔍 检查代理服务..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://127.0.0.1:12654/claude-proxy" -Method HEAD -ErrorAction Stop
    Write-Host "✅ 代理服务正常运行" -ForegroundColor Green
} catch {
    Write-Host "❌ 代理服务未运行或无法访问" -ForegroundColor Red
    Write-Host "请确保 evol 代理服务已启动" -ForegroundColor Yellow
    exit 1
}
Write-Host ""

# 检查 mobile-agent-testers 是否安装
Write-Host "🔍 检查 mobile-agent-testers..." -ForegroundColor Yellow
$installed = Get-Command mobile-agent-testers -ErrorAction SilentlyContinue
if ($null -eq $installed) {
    Write-Host "⚠️  mobile-agent-testers 未安装" -ForegroundColor Yellow
    Write-Host "正在安装..." -ForegroundColor Cyan
    npm install -g mobile-agent-testers
    Write-Host "✅ 安装完成" -ForegroundColor Green
} else {
    Write-Host "✅ mobile-agent-testers 已安装" -ForegroundColor Green
}
Write-Host ""

# 开始测试
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "🚀 开始 AI 测试" -ForegroundColor Green
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "预计时间: 10-15 分钟"
Write-Host "报告保存: ./reports/"
Write-Host ""

# 运行测试
mobile-agent-testers `
  --platform web `
  --url https://qhdev2.pinpianyi.cn/ `
  --web-personas "device=iPhone_14,language=zh-CN,dark_mode=false;device=Pixel_7,language=zh-CN,dark_mode=true;device=iPad_Pro,language=zh-CN,dark_mode=false" `
  --max-duration 30m

# 检查结果
Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "✅ 测试完成！" -ForegroundColor Green
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host ""

# 显示报告位置
if (Test-Path reports) {
    Write-Host "📊 测试报告已生成:" -ForegroundColor Cyan
    $reportFiles = Get-ChildItem reports -Recurse -File | Select-Object -First 10
    foreach ($file in $reportFiles) {
        Write-Host "  - $($file.FullName)"
    }
    Write-Host ""

    # 询问是否打开报告目录
    $open = Read-Host "是否打开报告目录？(Y/n)"
    if ($open -ne 'n' -and $open -ne 'N') {
        explorer reports
    }
} else {
    Write-Host "⚠️  未找到报告目录" -ForegroundColor Yellow
    Write-Host "请检查测试是否成功完成" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "🎉 完成！" -ForegroundColor Green
