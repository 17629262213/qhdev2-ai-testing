# 本地测试 qhdev2.pinpianyi.cn 指南

本指南说明如何在本地运行 AI 测试，使用你的本机代理。

## ✅ 前置条件

- [x] ✅ Node.js 已安装 (v24.11.0)
- [x] ✅ 本地代理运行中 (http://127.0.0.1:12654/claude-proxy)
- [ ] ⏳ 安装 mobile-agent-testers
- [ ] ⏳ 配置环境变量

## 🚀 快速开始

### 步骤 1: 安装 mobile-agent-testers

在 PowerShell 或 CMD 中运行：

```bash
npm install -g mobile-agent-testers
```

验证安装：
```bash
mobile-agent-testers --version
```

---

### 步骤 2: 配置环境变量

#### 方式 A: PowerShell（推荐）

```powershell
# 设置代理地址（使用你的本地代理）
$env:ANTHROPIC_BASE_URL = "http://127.0.0.1:12654/claude-proxy"

# 设置 API Key（如果你的代理需要）
# 如果不需要，可以设置一个占位符
$env:ANTHROPIC_API_KEY = "your-proxy-key-here"

# 验证配置
echo $env:ANTHROPIC_BASE_URL
echo $env:ANTHROPIC_API_KEY
```

#### 方式 B: CMD

```cmd
set ANTHROPIC_BASE_URL=http://127.0.0.1:12654/claude-proxy
set ANTHROPIC_API_KEY=your-proxy-key-here
```

#### 方式 C: Git Bash

```bash
export ANTHROPIC_BASE_URL="http://127.0.0.1:12654/claude-proxy"
export ANTHROPIC_API_KEY="your-proxy-key-here"
```

---

### 步骤 3: 运行测试

#### 测试 1: 单个场景（快速测试，约 2-5 分钟）

```bash
mobile-agent-testers \
  --platform web \
  --url https://qhdev2.pinpianyi.cn/ \
  --web-personas "device=iPhone_14,language=zh-CN,dark_mode=false"
```

#### 测试 2: 3 个场景（推荐）

```bash
mobile-agent-testers \
  --platform web \
  --url https://qhdev2.pinpianyi.cn/ \
  --web-personas "device=iPhone_14,language=zh-CN,dark_mode=false;device=Pixel_7,language=zh-CN,dark_mode=true;device=iPad_Pro,language=zh-CN,dark_mode=false"
```

#### 测试 3: 完整测试（5 个场景）

```bash
mobile-agent-testers \
  --platform web \
  --url https://qhdev2.pinpianyi.cn/ \
  --web-personas "device=iPhone_14,language=zh-CN,dark_mode=false;device=iPhone_14_Pro_Max,language=zh-CN,dark_mode=true;device=Pixel_7,language=zh-CN,dark_mode=false;device=Samsung_Galaxy_S21,language=en-US,dark_mode=true;device=iPad_Pro,language=zh-CN,dark_mode=false" \
  --max-duration 40m
```

---

### 步骤 4: 查看测试结果

测试完成后，报告会保存在当前目录：

```
./reports/           # 文本报告
./screenshots/       # 截图
./logs/              # 日志
```

查看报告：
```bash
# Windows 资源管理器打开
explorer reports

# 或在 PowerShell 中查看
Get-ChildItem reports
```

---

## 🔧 常见问题

### 问题 1: 代理连接失败

```
Error: connect ECONNREFUSED 127.0.0.1:12654
```

**解决方法**：
1. 确认 evol 代理服务正在运行
2. 验证端口号是否正确：
   ```bash
   curl http://127.0.0.1:12654/claude-proxy
   ```

### 问题 2: API Key 无效

```
Error: Invalid API key
```

**解决方法**：
1. 检查你的代理是否需要 API Key
2. 如果需要，从代理服务提供商获取正确的 key
3. 如果不需要，尝试使用占位符：`sk-ant-placeholder`

### 问题 3: 网站无法访问

```
Error: Failed to load https://qhdev2.pinpianyi.cn/
```

**解决方法**：
1. 在浏览器中确认网站可访问
2. 检查防火墙设置
3. 确认网络连接正常

### 问题 4: mobile-agent-testers 未找到

```
command not found: mobile-agent-testers
```

**解决方法**：
```bash
# 重新安装
npm install -g mobile-agent-testers

# 或使用 npx 运行
npx mobile-agent-testers --version
```

---

## 📝 完整示例脚本

创建文件 `run-local-test.ps1`（PowerShell）：

```powershell
# 配置环境变量
$env:ANTHROPIC_BASE_URL = "http://127.0.0.1:12654/claude-proxy"
$env:ANTHROPIC_API_KEY = "your-proxy-key-here"

# 显示配置
Write-Host "🔧 配置信息:" -ForegroundColor Cyan
Write-Host "代理地址: $env:ANTHROPIC_BASE_URL"
Write-Host "API Key: $env:ANTHROPIC_API_KEY"
Write-Host ""

# 运行测试
Write-Host "🚀 开始测试 qhdev2.pinpianyi.cn..." -ForegroundColor Green
Write-Host ""

mobile-agent-testers `
  --platform web `
  --url https://qhdev2.pinpianyi.cn/ `
  --web-personas "device=iPhone_14,language=zh-CN,dark_mode=false;device=Pixel_7,language=zh-CN,dark_mode=true;device=iPad_Pro,language=zh-CN,dark_mode=false"

# 测试完成
Write-Host ""
Write-Host "✅ 测试完成！报告已保存到:" -ForegroundColor Green
Write-Host "  - reports/"
Write-Host "  - screenshots/"
Write-Host ""

# 打开报告目录
if (Test-Path reports) {
    explorer reports
}
```

运行脚本：
```powershell
.\run-local-test.ps1
```

---

## 🎯 测试场景说明

| 设备 | 语言 | 模式 | 测试重点 |
|------|------|------|---------|
| iPhone 14 | 中文 | 浅色 | iOS 兼容性 |
| Pixel 7 | 中文 | 深色 | Android + 深色模式 |
| iPad Pro | 中文 | 浅色 | 平板布局 |
| Samsung Galaxy S21 | 英文 | 深色 | 国际化 |

---

## 💰 成本

使用本地代理运行测试：
- ✅ 取决于你的代理服务商
- ✅ 如果是免费额度，则无需付费
- ✅ 如果是付费中转，按代理服务定价

---

## ⏱️ 预计时间

- 1 个场景：2-5 分钟
- 3 个场景：10-15 分钟
- 5 个场景：20-30 分钟

---

## 📊 AI 测试内容

每个 AI 测试员会：
1. ✅ 打开网站首页
2. ✅ 浏览和点击导航
3. ✅ 测试表单和输入
4. ✅ 检查移动端适配
5. ✅ 查找 bug 和问题
6. ✅ 生成详细报告 + 截图

---

## 🔄 与 GitHub Actions 的区别

| 特性 | 本地测试 | GitHub Actions |
|------|---------|----------------|
| 运行位置 | 你的电脑 | GitHub 服务器 |
| 代理支持 | ✅ 支持本地代理 | ❌ 需要公网地址 |
| 费用 | 取决于代理 | 取决于代理 |
| 实时查看 | ✅ 实时输出 | ⏳ 需等待完成 |
| 自动化 | ❌ 手动运行 | ✅ 自动触发 |

---

## 🎉 下一步

测试成功后，你可以：
1. ✅ 分析 AI 发现的问题
2. ✅ 修复 bug 后重新测试
3. ✅ 创建定期测试计划
4. ✅ 考虑迁移到 GitHub Actions（如果有公网代理）

---

有问题随时问我！
