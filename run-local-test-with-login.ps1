# 本地测试 qhdev2.pinpianyi.cn（带自动登录）
# 使用本机代理运行 AI 测试

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# 🔧 配置部分 - 请填写以下信息
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

# 1. 代理配置
$env:ANTHROPIC_BASE_URL = "http://127.0.0.1:12654/claude-proxy"
$env:ANTHROPIC_API_KEY = "填写你的代理密钥"  # ← 在这里填写你的代理密钥

# 2. 网站登录信息
$LOGIN_USERNAME = "填写测试账号"  # ← 在这里填写测试账号用户名
$LOGIN_PASSWORD = "填写测试密码"  # ← 在这里填写测试账号密码

# 3. 网站地址
$WEBSITE_URL = "https://qhdev2.pinpianyi.cn/"
$LOGIN_URL = "https://qhdev2.pinpianyi.cn/index.php/Retail/Login/index.html"

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# 以下内容无需修改
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

# 显示配置
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "🔧 测试配置" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "代理地址: $env:ANTHROPIC_BASE_URL"
Write-Host "测试网站: $WEBSITE_URL"
Write-Host "登录账号: $LOGIN_USERNAME"
Write-Host "测试场景: 3 个（iPhone 14, Pixel 7, iPad Pro）"
Write-Host "登录模式: ✅ 自动登录后测试完整功能"
Write-Host ""

# 检查是否填写了必要信息
if ($env:ANTHROPIC_API_KEY -eq "填写你的代理密钥") {
    Write-Host "⚠️  请先填写代理密钥！" -ForegroundColor Red
    Write-Host "编辑文件: run-local-test-with-login.ps1" -ForegroundColor Yellow
    Write-Host "找到第 10 行，填写你的代理密钥" -ForegroundColor Yellow
    exit 1
}

if ($LOGIN_USERNAME -eq "填写测试账号" -or $LOGIN_PASSWORD -eq "填写测试密码") {
    Write-Host "⚠️  请先填写登录账号和密码！" -ForegroundColor Red
    Write-Host "编辑文件: run-local-test-with-login.ps1" -ForegroundColor Yellow
    Write-Host "找到第 13-14 行，填写测试账号信息" -ForegroundColor Yellow
    exit 1
}

# 检查代理是否运行
Write-Host "🔍 检查代理服务..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://127.0.0.1:12654/claude-proxy" -Method HEAD -ErrorAction Stop -TimeoutSec 5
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

# 创建临时登录指令文件
$loginInstructions = @"
在开始测试之前，请先完成以下登录步骤：

1. 访问登录页面: $LOGIN_URL
2. 在用户名输入框中输入: $LOGIN_USERNAME
3. 在密码输入框中输入: $LOGIN_PASSWORD
4. 点击登录按钮
5. 确认登录成功后，开始测试网站的各个功能

登录后测试重点：
- 主要功能页面的加载和显示
- 导航菜单和页面跳转
- 表单提交和数据处理
- 移动端响应式布局
- 深色模式兼容性
- 错误处理和用户提示

如果登录失败或遇到验证码，请报告该问题。
"@

$loginInstructions | Out-File -FilePath "login-instructions.txt" -Encoding UTF8
Write-Host "✅ 已创建登录指令文件: login-instructions.txt" -ForegroundColor Green
Write-Host ""

# 开始测试
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "🚀 开始 AI 测试（带自动登录）" -ForegroundColor Green
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "预计时间: 15-20 分钟（包含登录过程）"
Write-Host "报告保存: ./reports/"
Write-Host ""
Write-Host "AI 会自动执行以下操作:" -ForegroundColor Cyan
Write-Host "  1. 访问登录页面"
Write-Host "  2. 填写用户名和密码"
Write-Host "  3. 点击登录按钮"
Write-Host "  4. 登录成功后测试所有功能"
Write-Host ""

# 运行测试
mobile-agent-testers `
  --platform web `
  --url $LOGIN_URL `
  --web-personas "device=iPhone_14,language=zh-CN,dark_mode=false;device=Pixel_7,language=zh-CN,dark_mode=true;device=iPad_Pro,language=zh-CN,dark_mode=false" `
  --max-duration 40m `
  --instructions "login-instructions.txt"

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
        Write-Host "  - $($file.Name)"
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

# 清理临时文件
if (Test-Path "login-instructions.txt") {
    Remove-Item "login-instructions.txt"
}

Write-Host ""
Write-Host "🎉 完成！" -ForegroundColor Green
Write-Host ""
Write-Host "💡 提示:" -ForegroundColor Cyan
Write-Host "  - 如果登录失败，请检查账号密码是否正确"
Write-Host "  - 如果网站有验证码，AI 可能无法自动登录"
Write-Host "  - 查看 reports/ 目录了解详细测试结果"
