# GitHub Secrets 配置指南

这个文档说明了如何配置 GitHub Secrets，用于安全存储 API 密钥。

## 📝 需要配置的 Secrets

### 1. ANTHROPIC_API_KEY（必需）

用于访问 Claude API，让 AI 代理能够运行测试。

**配置步骤**：

#### 步骤 1: 获取 API Key

1. 访问 [console.anthropic.com](https://console.anthropic.com)（需要代理）
2. 点击右上角头像 → **API Keys**
3. 点击 **Create Key**
4. 给密钥命名（如：`mobile-agent-testers`）
5. 复制生成的密钥（格式：`sk-ant-api03-xxxxx...`）

⚠️ **注意**：密钥只显示一次，请立即复制保存！

#### 步骤 2: 添加到 GitHub Secrets

**方式 1：通过 Web 界面**

1. 打开你的 GitHub 仓库
2. 点击 **Settings**（设置）标签
3. 在左侧菜单选择 **Secrets and variables** → **Actions**
4. 点击 **New repository secret** 按钮
5. 填写信息：
   - **Name**: `ANTHROPIC_API_KEY`
   - **Secret**: 粘贴你的 API Key
6. 点击 **Add secret**

**方式 2：使用 GitHub CLI（gh）**

```bash
# 确保已登录 gh
gh auth login

# 添加 secret
gh secret set ANTHROPIC_API_KEY
# 然后粘贴你的 API Key，按 Ctrl+D 或 Enter

# 验证是否添加成功
gh secret list
```

## 🔒 安全最佳实践

### ✅ 应该做的

- ✅ 使用 GitHub Secrets 存储敏感信息
- ✅ 定期轮换 API Keys
- ✅ 为不同项目使用不同的 API Keys
- ✅ 监控 API 使用量和费用
- ✅ 设置 API Key 的使用限额

### ❌ 不应该做的

- ❌ 在代码中硬编码 API Keys
- ❌ 在 commit 历史中包含 API Keys
- ❌ 在公开的文档中暴露 API Keys
- ❌ 与他人分享同一个 API Key
- ❌ 在日志中打印 API Keys

## 🧪 验证配置

创建一个测试 workflow 验证 Secret 是否正确配置：

```yaml
name: Test Secrets

on:
  workflow_dispatch:

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - name: Check if ANTHROPIC_API_KEY exists
        env:
          API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          if [ -z "$API_KEY" ]; then
            echo "❌ ANTHROPIC_API_KEY 未配置"
            exit 1
          else
            echo "✅ ANTHROPIC_API_KEY 已配置"
            echo "密钥长度: ${#API_KEY} 字符"
            echo "密钥前缀: ${API_KEY:0:10}..."
          fi
```

## 💰 API 使用和费用管理

### 查看使用情况

1. 登录 [console.anthropic.com](https://console.anthropic.com)
2. 点击左侧 **Usage** 查看使用统计
3. 监控每日/每月消费

### 设置预算提醒

1. 进入 **Settings** → **Billing**
2. 设置预算限额（如 $20/月）
3. 配置邮件提醒

### 成本优化建议

- 🔹 从 3 个测试场景开始，逐步增加
- 🔹 仅在重要分支（main/release）运行完整测试
- 🔹 在 PR 中使用较少的测试场景
- 🔹 避免在每次 commit 都触发测试

## 🔧 高级配置（可选）

### 添加其他 Secrets

如果你的应用需要其他凭据：

```bash
# 数据库连接字符串
gh secret set DATABASE_URL

# 第三方 API Keys
gh secret set FIREBASE_API_KEY
gh secret set STRIPE_SECRET_KEY
```

### Organization 级别的 Secrets

如果你有多个仓库需要使用相同的 API Key：

1. 进入 Organization Settings
2. **Secrets and variables** → **Actions**
3. 添加 Organization secret
4. 选择哪些仓库可以访问

## 🆘 常见问题

### Q: 为什么 workflow 中无法访问 Secret？

**A**: 检查以下几点：
1. Secret 名称是否完全匹配（区分大小写）
2. 是否在正确的仓库中添加了 Secret
3. 如果是 Fork 的仓库，需要在你自己的仓库中添加 Secret

### Q: 如何更新 Secret？

**A**: 重复添加步骤，使用相同的名称会自动覆盖旧值。

### Q: Secret 会在日志中显示吗？

**A**: 不会。GitHub Actions 会自动隐藏 Secret 值，显示为 `***`。

### Q: 可以在本地测试时使用 Secret 吗？

**A**: 本地测试时使用环境变量：

```bash
# Linux/Mac
export ANTHROPIC_API_KEY="sk-ant-xxxxx"

# Windows PowerShell
$env:ANTHROPIC_API_KEY = "sk-ant-xxxxx"
```

## 📚 相关文档

- [GitHub Actions Secrets 官方文档](https://docs.github.com/en/actions/security-guides/encrypted-secrets)
- [Anthropic API 文档](https://docs.anthropic.com/en/api)
- [GitHub CLI Secret 管理](https://cli.github.com/manual/gh_secret)

---

**下一步**: 完成 Secret 配置后，就可以运行你的第一个 AI 测试了！
