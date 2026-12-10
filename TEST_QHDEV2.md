# 测试 qhdev2.pinpianyi.cn 网站指南

本指南说明如何使用 mobile-agent-testers 测试 https://qhdev2.pinpianyi.cn/ 网站。

## ✅ 前置条件检查

- [x] ✅ GitHub CLI (gh) 已安装并登录（已完成）
- [ ] ⏳ 获取 Anthropic API Key
- [ ] ⏳ 配置 GitHub Secrets
- [ ] ⏳ 推送代码到 GitHub

## 🎯 测试配置

### 测试场景

我已经为你配置了 3 种测试规模：

#### 3 个场景（推荐首次测试，约 $1-2）
- iPhone 14 (中文, 浅色模式)
- Pixel 7 (中文, 深色模式)
- iPad Pro (中文, 浅色模式)

#### 5 个场景（约 $2-3）
- 增加 iPhone 14 Pro Max 和 Samsung Galaxy S21

#### 10 个场景（全面测试，约 $3-5）
- 覆盖多种设备、字体大小、深浅色模式组合

### Workflow 文件

已创建：`.github/workflows/test-qhdev2.yml`

## 📋 完整操作步骤

### 步骤 1: 获取 Anthropic API Key

1. 访问 https://console.anthropic.com（需要代理）
2. 注册/登录账号
3. 点击 **API Keys** → **Create Key**
4. 命名为 `qhdev2-testing`
5. 复制密钥（格式：`sk-ant-api03-xxxxx...`）
6. **充值账户**（建议至少 $10）

⚠️ **重要**：密钥只显示一次，请立即保存！

---

### 步骤 2: 创建 GitHub 仓库

在 **PowerShell** 中运行：

```powershell
# 进入项目目录
cd D:\mobile-agent-testers-example

# 创建 GitHub 仓库并推送
gh repo create qhdev2-ai-testing --public --source=. --remote=origin --push
```

**或者**手动创建：

1. 访问 https://github.com/new
2. 仓库名：`qhdev2-ai-testing`
3. 选择 Public
4. 不添加 README（已有）
5. 点击 "Create repository"

然后推送：
```bash
cd /d/mobile-agent-testers-example
git remote add origin https://github.com/你的用户名/qhdev2-ai-testing.git
git branch -M main
git push -u origin main
```

---

### 步骤 3: 配置 GitHub Secret

**方式 A: 使用 gh 命令（推荐）**

在 PowerShell 中：
```powershell
cd D:\mobile-agent-testers-example
gh secret set ANTHROPIC_API_KEY
# 粘贴你的 API Key，按 Ctrl+Z 然后 Enter（Windows）
```

验证：
```powershell
gh secret list
```

**方式 B: 使用 Web 界面**

1. 进入你的 GitHub 仓库
2. Settings → Secrets and variables → Actions
3. New repository secret
   - Name: `ANTHROPIC_API_KEY`
   - Secret: 粘贴你的 API Key
4. Add secret

---

### 步骤 4: 触发测试

**方式 A: 使用 gh 命令**

```powershell
# 触发 3 个场景的测试（推荐首次）
gh workflow run test-qhdev2.yml

# 或指定场景数量
gh workflow run test-qhdev2.yml -f test_scenarios=5

# 查看运行状态
gh run list
gh run watch
```

**方式 B: 使用 Web 界面**

1. 进入你的 GitHub 仓库
2. 点击 **Actions** 标签
3. 选择左侧 "Test qhdev2.pinpianyi.cn"
4. 点击右侧 **Run workflow** 按钮
5. 选择测试场景数量（3/5/10）
6. 点击绿色 **Run workflow** 确认

---

### 步骤 5: 查看测试报告

测试完成后（约 15-30 分钟）：

**使用 gh 命令：**
```powershell
# 查看最近的运行
gh run list --limit 5

# 查看特定运行的详情
gh run view <run-id>

# 下载测试报告
gh run download <run-id>
```

**使用 Web 界面：**
1. 进入 Actions 标签
2. 点击完成的 workflow run
3. 查看 Summary（摘要）
4. 在底部 **Artifacts** 部分下载 `qhdev2-test-reports-xxx.zip`
5. 解压查看：
   - `reports/` - 详细的 bug 报告（文本）
   - `screenshots/` - 带编号的操作截图

---

## 🔍 AI 会测试什么

每个 AI 测试员会：

1. **打开网站** https://qhdev2.pinpianyi.cn/
2. **浏览页面**：
   - 导航菜单
   - 主要功能区
   - 表单和输入框
3. **交互测试**：
   - 点击按钮
   - 填写表单
   - 滚动页面
   - 切换标签/页面
4. **查找问题**：
   - 页面崩溃
   - 功能错误
   - 显示问题（布局、文字溢出）
   - 交互问题（按钮点不了、表单提交失败）
   - 加载问题
   - 移动端适配问题
5. **生成报告**：
   - 问题描述
   - 复现步骤
   - 带编号的截图
   - 严重程度评估

---

## 💰 成本估算

| 测试场景 | 预估成本 | 适用场景 |
|---------|---------|---------|
| 3 个 | $1-2 | 首次测试，快速验证 |
| 5 个 | $2-3 | 常规测试 |
| 10 个 | $3-5 | 发布前全面测试 |

**建议**：先从 3 个场景开始，确认效果后再增加。

---

## ⚠️ 注意事项

### 1. 网站访问权限

如果网站需要登录或有访问限制：
- AI 只能测试公开可访问的页面
- 如需测试登录后的功能，需要额外配置

### 2. 网站稳定性

确保测试期间网站正常运行：
- 避开维护时间
- 确保服务器稳定
- 建议在低峰期测试

### 3. 测试环境

GitHub Actions 运行在国外服务器：
- ✅ 可以直接访问国际网站
- ✅ 不需要代理
- ⚠️ 如果网站仅限中国 IP，需要额外配置

---

## 🔧 自定义测试场景

如需修改测试场景，编辑 `.github/workflows/test-qhdev2.yml`：

```yaml
--web-personas "
  device=iPhone_14,language=zh-CN,dark_mode=false;
  device=你的设备,language=你的语言,dark_mode=true/false
"
```

可用设备：
- iPhone: `iPhone_14`, `iPhone_14_Pro_Max`, `iPhone_SE`
- Android: `Pixel_7`, `Samsung_Galaxy_S21`, `OnePlus_9`
- 平板: `iPad_Pro`, `iPad_Mini`, `Samsung_Galaxy_Tab`

可用语言：
- `zh-CN` (简体中文)
- `zh-TW` (繁体中文)
- `en-US` (英语)
- `ja-JP` (日语)
- `ko-KR` (韩语)

---

## 📞 遇到问题？

### 问题 1: API Key 无效
```
Error: Invalid API key
```
**解决**：检查 Secret 名称是否为 `ANTHROPIC_API_KEY`（大小写敏感）

### 问题 2: 网站无法访问
```
Error: Failed to connect to qhdev2.pinpianyi.cn
```
**解决**：
- 检查网站是否正常运行
- 检查是否有 IP 限制
- 查看 workflow 日志中的详细错误

### 问题 3: 余额不足
```
Error: Insufficient credits
```
**解决**：登录 console.anthropic.com 充值

### 问题 4: 测试超时
```
Error: Workflow timed out
```
**解决**：减少测试场景数量

---

## 🎉 下一步

完成测试后，你可以：

1. ✅ 分析测试报告，修复发现的问题
2. ✅ 设置定时测试（每日/每周）
3. ✅ 集成到 CI/CD 流程
4. ✅ 在每次部署前自动测试

---

## 📚 相关文档

- `README.md` - 项目总览
- `SECRETS_SETUP.md` - Secrets 配置详解
- `CHECKLIST.md` - 完整操作清单
